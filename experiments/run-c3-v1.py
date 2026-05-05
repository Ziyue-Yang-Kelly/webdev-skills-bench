#!/usr/bin/env python3
"""
run-c3-v1.py — C3 切片消融 runner(只跑 10 个正收益对)

读取 c3-slices/derived/<skill_id>/c3{a,b,c}.md 作为 systemPrompt。
变体 (b)/(c) 仅在 Skill 含相应切片(反模式 / 示例代码)时才有派生文件;
缺文件 = 该变体在此 skill 上不适用(N/A),跳过、不退化合并。
预计 10 对合计 21 个独立 run × 20 task ≈ 420 task-attempt。

hash 格式:{date}-{tag}-{project}-C3{x}-{skill_short}-{sub}-n0
  例:20260429-c3-v1-vite-C3a-S29-vite-n0

设计原则:
  * 与 main-v2 / c2-v1 不会撞 hash(tag 不同)
  * skip-existing 默认开启;同一 hash 已经跑过会自动跳过
  * 串行执行(吸取 main-v2 并跑挨揍的教训)
  * 缺切片→N/A 跳过,不再做内容去重(slice.py 已保证不生成退化文件)
  * 预检:variant 文件存在、Playwright chromium 装好、磁盘 ≥ 阈值

用法:
  ./run-c3-v1.py --dry          # 预览 plan(不真跑)
  ./run-c3-v1.py --go           # 真跑
  ./run-c3-v1.py --skill S29    # 只跑 S29
"""
from __future__ import annotations
import argparse
import hashlib
import json
import shutil
import subprocess
import sys
import time
from datetime import datetime
from pathlib import Path

# WEB_BENCH = repo root. 自动适配脚本放在 repo 根目录或 experiments/ 子目录两种情况。
# (2026-05-03 旧逻辑用 _CANDIDATES,会优先选 ~/Desktop/web-bench symlink 误把数据写到 USB)
SCRIPT_DIR = Path(__file__).resolve().parent
WEB_BENCH = SCRIPT_DIR.parent if (SCRIPT_DIR / "../skills-collection").resolve().exists() else SCRIPT_DIR
CONFIG_JSON5 = WEB_BENCH / "apps/eval/src/config.json5"
SLICES_DERIVED = WEB_BENCH / "c3-slices" / "derived"
LOGS_DIR = WEB_BENCH / "pilot-logs"

DATE = "20260503"
MODEL = "claude-4-0-sonnet-latest"

# TAG 必须带模型缩写,否则 4 模型跑会撞名(2026-05-03 修复)
_MODEL_SHORT = {
    "claude-4-0-sonnet-latest": "sonnet",
    "deepseek-v4-flash":        "ds4f",
    "qwen3-coder-30b":          "qwen",
    "gpt-5.1":                  "gpt51",
}.get(MODEL, MODEL.replace("/", "-").replace(".", ""))
TAG = f"c3-v2-{_MODEL_SHORT}"
VARIANTS = ["c3a", "c3b", "c3c", "c3d"]
# 注:v7.8 设计——加 R(外部引用)切片 + c3d 变体——
# 切片定义(2026-05-03 锁定,见 project_c3_ablation.md):
#   M = 元信息 (YAML)
#   O = 概述 (overview prose)
#   Rp = 正向规则 (imperatives,不含 reference 段)
#   Rn = 反模式 (## ... Anti-Patterns 段)
#   R  = 外部引用 (## Reference Guide / Knowledge Reference / How to Use 等
#                  纯文件路径列表,无规则内容)        ← v7.8 新增独立切片
#   X  = 示例代码 (runnable code blocks + templates)
# 变体:
#   c3a = M+O+Rp           光给规则 (no R, no Rn, no X)
#   c3b = M+O+Rp+Rn        规则 + 反模式
#   c3c = M+O+X            光给代码
#   c3d = M+O+Rp+R         规则 + 外部引用                 ← v7.8 新增
#   C1  = M+O+Rp+Rn+R+X    完整(主实验已跑)
# 主对比:c3b−c3a (Rn 边际), c3c−c3a (代码 vs 规则), c3d−c3a (R 边际,新)
# c3e (Rp+Rn+X) 仍砍:6 切片穷尽 Skill,c3e ≡ C1,与主实验重复。

# 10 个 winners(skill_id 与 c3-slices/derived/ 下的目录名一致)
# (skill_short, project, sub_marker, skill_id_in_derived)
WINNERS = [
    # v7.7 锁定:每对 ≥ 2 个 C3 条件可对比
    ("S29", "vite",          "vite",            "S29-vite"),
    ("S30", "float",         "css",             "S30-float"),
    ("S13", "svg",           "javascript-pro",  "S13-svg"),
    ("S23", "stylus",        "scss-best",       "S23-stylus"),
    ("S31", "esmodule",      "html",            "S31-esmodule"),
    ("S04", "jotai",         "composition",     "S04-jotai"),
    ("S15", "fastify",       "backend",         "S15-fastify"),
    ("S07", "fastify-react", "react-expert",    "S07-fastify-react"),
    ("S01", "unocss",        "frontend-design", "S01-unocss"),
    ("S03", "nextjs",        "react-best",      "S03-nextjs"),
]


def md5(text: str) -> str:
    return hashlib.md5(text.encode("utf-8")).hexdigest()[:8]


NA_MARKER = "<!-- C3:NA -->"


def build_plan() -> list[dict]:
    """
    新逻辑(v7.6):每个变体只在派生文件不含 NA marker 时才进 plan。
    NA marker = skill 不含该变体所需切片 = N/A,不跑。
    (USB FUSE 不允许 unlink,所以用 marker 代替删除——见 slice.py)
    """
    plan = []
    for skill_short, project, sub, skill_id in WINNERS:
        skill_dir = SLICES_DERIVED / skill_id
        skipped = []
        for v in VARIANTS:
            f = skill_dir / f"{v}.md"
            if not f.exists():
                skipped.append(v)
                continue
            content = f.read_text()
            if content.startswith(NA_MARKER):
                skipped.append(v)
                continue
            relpath = f"c3-slices/derived/{skill_id}/{v}.md"
            run_hash = f"{DATE}-{TAG}-{project}-C3{v[2]}-{skill_short}-{sub}-n0"
            plan.append({
                "project": project,
                "skill_short": skill_short,
                "skill_id": skill_id,
                "sub": sub,
                "variant": v,
                "skill_path": relpath,
                "skill_bytes": len(content),
                "hash": run_hash,
                "model": MODEL,
            })
        if skipped:
            print(f"  [{skill_id}] N/A: {', '.join(skipped)}(skill 缺所需切片,跳过)")
    return plan


def preflight(plan: list[dict]) -> None:
    # variant 文件
    missing = []
    for e in plan:
        if not (WEB_BENCH / e["skill_path"]).exists():
            missing.append(e["skill_path"])
    if missing:
        print("❌ 缺文件:")
        for m in missing:
            print(f"  {m}")
        sys.exit(1)
    # rush
    try:
        r = subprocess.run(["rush", "--version"], capture_output=True, text=True, timeout=10)
        print(f"[preflight] rush {r.stdout.strip()}")
    except Exception as e:
        print(f"⚠️  rush 不可用 / 未在 PATH:{e}(rush eval 仍会通过 shell 调用)")
    # 磁盘
    free = shutil.disk_usage(WEB_BENCH).free / (1024**3)
    print(f"[preflight] {WEB_BENCH} 剩余 {free:.1f} GB")
    if free < 5:
        print(f"⚠️  磁盘剩余不足 5 GB,可能跑不完")
    print(f"[preflight] OK ({len(plan)} 个独立 run)\n")


def run_one(entry: dict, idx: int, total: int, dry: bool) -> int:
    h = entry["hash"]
    proj = entry["project"]
    eval_dir = WEB_BENCH / "projects" / proj / "eval" / f"eval-{h}"
    if eval_dir.exists():
        print(f"[{idx}/{total}] SKIP (已存在) {h}")
        return 0

    config_str = (
        f'{{ models: ["{entry["model"]}"], '
        f'projects: ["@web-bench/{proj}"], '
        f'systemPrompt: "{entry["skill_path"]}", '
        f'hash: "{h}" }}'
    )
    ts = datetime.now().strftime("%H:%M:%S")
    print(f"[{idx}/{total}] {ts}  {h}")
    print(f"  → {entry['skill_path']} ({entry['skill_bytes']} B,变体={entry['variant']})")

    if dry:
        print(f"  DRY: {config_str}")
        return 0

    CONFIG_JSON5.write_text(config_str)
    LOGS_DIR.mkdir(exist_ok=True)
    log = LOGS_DIR / f"{h}.log"
    print(f"  → log: {log}")
    start = time.time()
    with open(log, "w") as lf:
        r = subprocess.run("rush eval", cwd=WEB_BENCH,
                           stdout=lf, stderr=subprocess.STDOUT,
                           text=True, shell=True)
    dur = time.time() - start
    print(f"  → exit={r.returncode}  duration={dur:.1f}s\n")
    return r.returncode


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--dry", action="store_true", help="预览 plan,不执行")
    ap.add_argument("--go",  action="store_true", help="真跑")
    ap.add_argument("--skill", default="", help="只跑指定 skill_short(逗号分隔,如 S29,S07)")
    args = ap.parse_args()
    if not args.dry and not args.go:
        ap.error("必须指定 --dry 或 --go")

    plan = build_plan()
    if args.skill:
        keep = set(args.skill.split(","))
        plan = [e for e in plan if e["skill_short"] in keep]

    print(f"[c3-v1] 模型 = {MODEL}")
    print(f"[c3-v1] 总计 {len(plan)} 个独立 run({len(WINNERS)} 个正收益对,缺切片的变体已 N/A 跳过)")
    print(f"[c3-v1] hash 模式: {DATE}-{TAG}-<project>-C3<x>-<skill_short>-<sub>-n0\n")

    preflight(plan)

    # 概要展示
    print("=== Plan 概要 ===")
    by_skill: dict[str, list[dict]] = {}
    for e in plan:
        by_skill.setdefault(e["skill_short"], []).append(e)
    for sk, entries in by_skill.items():
        print(f"  {sk} × {entries[0]['project']}: {len(entries)} 独立 run")
        for e in entries:
            print(f"    {e['variant']:4s} ({e['skill_bytes']:5d} B)")
    print()

    if args.dry:
        print("[dry-run] 完成。如要真跑:./run-c3-v1.py --go")
        return

    fail = 0
    for i, e in enumerate(plan, 1):
        rc = run_one(e, i, len(plan), dry=False)
        if rc != 0:
            fail += 1
    print(f"\n[done] {len(plan) - fail}/{len(plan)} 成功,{fail} 失败")


if __name__ == "__main__":
    main()
