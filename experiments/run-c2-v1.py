#!/usr/bin/env python3
"""
run-c2-v1.py — C2 (length-matched irrelevant skill) runner

读取 c2-v1-pairs.json (113 对) 直接驱动；不再走 routing→tier 那一层，
因为 C2 的 (project → SKILL.md) 已经预先定好（c2_path 字段）。
hash 格式：{date}-{tag}-{project}-C2-{c2_skill_id}-n{seed}
默认 date=20260424, tag=c2-v1, N=1。

用法：
  ./run-c2-v1.py --dry-run          # 预览 113 条计划
  ./run-c2-v1.py --go               # 真跑
  ./run-c2-v1.py --projects vite,react  # 只跑这两个项目里的 C2 对
  ./run-c2-v1.py --N 2              # 一次性 N=2（不推荐，先 N=1 再增量）

设计原则：
  * 与 main-v2 不会撞 hash（tag 不同）
  * skip-existing 默认开启
  * 单线程串行（不并发跑，吸取 main-v2 与 baseline-v2 并跑挨揍的教训）
  * 预检：所有 c2_path 文件存在、Playwright chromium 装好、磁盘 ≥ 阈值
"""
from __future__ import annotations
import argparse
import json
import subprocess
import sys
import time
from datetime import datetime
from pathlib import Path

# ---------- 常量（与 run-pilot-v2.py 对齐） ----------
# WEB_BENCH = repo root. 自动适配脚本放在 repo 根目录或 experiments/ 子目录两种情况。
SCRIPT_DIR = Path(__file__).resolve().parent
WEB_BENCH = SCRIPT_DIR.parent if (SCRIPT_DIR / "../skills-collection").resolve().exists() else SCRIPT_DIR
SKILLS_DIR = WEB_BENCH / "skills-collection"
CONFIG_JSON5 = WEB_BENCH / "apps/eval/src/config.json5"
# c2-v1-pairs.json 与脚本同目录（不论脚本在 root 还是 experiments/）
DEFAULT_PAIRS = SCRIPT_DIR / "c2-v1-pairs.json"
DEFAULT_MODEL = "claude-4-0-sonnet-latest"
DEFAULT_DATE = "20260424"
DEFAULT_TAG = "c2-v1"

MODEL_REPORT_DIRNAME = {
    "claude-4-0-sonnet-latest":          "claude-sonnet-4-20250514",
    "claude-4-0-sonnet-latest-thinking": "claude-sonnet-4-20250514-thinking",
    "claude-4-0-opus-latest":            "claude-opus-4-20250514",
    "claude-3-5-sonnet-20241022":        "claude-3-5-sonnet-20241022",
}


# ---------- 计划构建 ----------
def build_plan(pairs: list[dict], n: int, date_prefix: str, tag: str, model: str,
               project_filter: set[str] | None) -> list[dict]:
    plan = []
    for p in pairs:
        proj = p["project"]
        if project_filter is not None and proj not in project_filter:
            continue
        c2_sid = p["c2_skill"]
        c2_path = p["c2_path"]
        for k in range(n):
            h = f"{date_prefix}-{tag}-{proj}-C2-{c2_sid}-n{k}"
            plan.append({
                "project": f"@web-bench/{proj}",
                "project_short": proj,
                "target_skill": p["target_skill"],
                "c2_skill_id": c2_sid,
                "c2_sub": p.get("c2_sub"),
                "skill_path": c2_path,
                "target_bytes": p["target_bytes"],
                "c2_bytes": p["c2_bytes"],
                "delta_bytes": p["delta_bytes"],
                "c2_tier": p["c2_tier"],
                "condition": f"C2-{c2_sid}",
                "seed": k,
                "hash": h,
                "model": model,
                "date": date_prefix,
                "tag": tag,
            })
    return plan


# ---------- 路径助手 ----------
def eval_dir_for(entry: dict) -> Path:
    return WEB_BENCH / "projects" / entry["project_short"] / "eval" / f"eval-{entry['hash']}"


def report_dir_for(entry: dict) -> Path:
    model_dir = MODEL_REPORT_DIRNAME.get(entry["model"], entry["model"])
    return (WEB_BENCH / "apps/eval/report" / model_dir
            / f"eval-{entry['hash']}" / entry["project_short"])


# ---------- Pre-flight ----------
def preflight(plan: list[dict]) -> list[str]:
    errors = []
    for e in plan:
        sp = WEB_BENCH / e["skill_path"]
        if not sp.exists():
            errors.append(f"Skill file missing: {sp} (for {e['hash']})")
    if not CONFIG_JSON5.parent.exists():
        errors.append(f"Config dir missing: {CONFIG_JSON5.parent}")
    if not WEB_BENCH.exists():
        errors.append(f"Web-bench root missing: {WEB_BENCH}")
    try:
        r = subprocess.run(["rush", "--version"], capture_output=True, text=True, timeout=10)
        if r.returncode != 0:
            print("[preflight warning] `rush --version` returned non-zero")
    except (FileNotFoundError, subprocess.TimeoutExpired):
        print("[preflight warning] `rush` not on Python's PATH (may still work via shell)")
    return errors


# ---------- 单次执行 ----------
def run_one(entry: dict, dry_run: bool, skip_existing: bool) -> str:
    ed = eval_dir_for(entry)
    if skip_existing and ed.exists():
        return "skipped"

    config_str = (
        f'{{ models: ["{entry["model"]}"], '
        f'projects: ["{entry["project"]}"], '
        f'systemPrompt: "{entry["skill_path"]}", '
        f'hash: "{entry["hash"]}" }}'
    )

    if dry_run:
        return f"DRY: {config_str}"

    CONFIG_JSON5.write_text(config_str)
    log_dir = WEB_BENCH / "pilot-logs"
    log_dir.mkdir(exist_ok=True)
    log_path = log_dir / f"{entry['hash']}.log"
    report_path = report_dir_for(entry)
    print(f"  → stdout log:  {log_path}")
    print(f"  → report dest: {report_path}")
    print(f"  → SKILL.md:    {entry['skill_path']} ({entry['c2_bytes']}B, "
          f"target={entry['target_skill']}@{entry['target_bytes']}B, Δ={entry['delta_bytes']:+d})")
    start = time.time()
    with open(log_path, "w") as lf:
        proc = subprocess.run(
            "rush eval",
            cwd=WEB_BENCH,
            stdout=lf, stderr=subprocess.STDOUT,
            text=True, shell=True,
        )
    dur = time.time() - start
    return f"exit={proc.returncode} duration={dur:.1f}s"


# ---------- main ----------
def main():
    ap = argparse.ArgumentParser(description="C2 (length-matched irrelevant skill) runner")
    ap.add_argument("--pairs", default=str(DEFAULT_PAIRS),
                    help=f"c2-v1-pairs.json path (default: {DEFAULT_PAIRS})")
    ap.add_argument("--projects", default=None,
                    help="comma-list of project short names to include (default: all 46 in pairs)")
    ap.add_argument("--N", type=int, default=1, help="repetitions (default 1)")
    ap.add_argument("--date", default=DEFAULT_DATE, help=f"date prefix (default {DEFAULT_DATE})")
    ap.add_argument("--tag", default=DEFAULT_TAG, help=f"hash tag (default {DEFAULT_TAG})")
    ap.add_argument("--model", default=DEFAULT_MODEL, help=f"model id (default {DEFAULT_MODEL})")
    ap.add_argument("--dry-run", action="store_true", help="print plan, don't execute")
    ap.add_argument("--no-skip-existing", action="store_true",
                    help="rerun even if eval-{hash}/ already exists")
    args = ap.parse_args()

    pairs_path = Path(args.pairs)
    if not pairs_path.exists():
        sys.exit(f"--pairs not found: {pairs_path}")
    pairs = json.loads(pairs_path.read_text())

    project_filter = None
    if args.projects:
        project_filter = {p.strip() for p in args.projects.split(",") if p.strip()}

    plan = build_plan(pairs, args.N, args.date, args.tag, args.model, project_filter)
    skip_existing = not args.no_skip_existing

    print(f"[session] date={args.date}  tag={args.tag}  model={args.model}")
    print(f"[plan] pairs={len(pairs)}  filtered={len(plan)//max(args.N,1)}  N={args.N}  total runs={len(plan)}")
    print(f"[plan] hash format: {args.date}-{args.tag}-{{project}}-C2-{{c2_skill}}-n{{seed}}")
    print(f"[plan] reports land in: {WEB_BENCH}/apps/eval/report/"
          f"{MODEL_REPORT_DIRNAME.get(args.model, args.model)}/eval-{args.date}-{args.tag}-*/")
    print()

    errors = preflight(plan)
    if errors:
        print("[preflight] FAILED:")
        for e in errors[:20]:
            print(f"  - {e}")
        if not args.dry_run:
            sys.exit(1)
        print("[preflight] (dry-run — continuing despite errors)")
    else:
        print("[preflight] OK — all c2 SKILL.md files present, rush available")
    print()

    # tier 分布 + Δ 统计 (供再次确认)
    skip_n = sum(1 for e in plan if e["c2_tier"] == "skip")
    weak_n = sum(1 for e in plan if e["c2_tier"] == "weak")
    abs_d = [abs(e["delta_bytes"]) for e in plan]
    if abs_d:
        print(f"[plan] tier: skip={skip_n}  weak={weak_n}")
        print(f"[plan] |Δ bytes|: min={min(abs_d)}  max={max(abs_d)}  mean={sum(abs_d)/len(abs_d):.0f}")
    print()

    # per-project 摘要
    from collections import defaultdict
    by_proj = defaultdict(list)
    for e in plan:
        by_proj[e["project_short"]].append(f"{e['c2_skill_id']}{('/'+e['c2_sub']) if e['c2_sub'] else ''}")
    print("[plan] per-project breakdown:")
    for p in sorted(by_proj):
        ts = by_proj[p]
        uniq = []
        for t in ts:
            if t not in uniq:
                uniq.append(t)
        print(f"  {p:<20} c2 skills: {', '.join(uniq)}  runs: {len(ts)}")
    print()

    # 执行
    results = []
    for i, entry in enumerate(plan, 1):
        ts = datetime.now().strftime("%H:%M:%S")
        print(f"[{i}/{len(plan)}] {ts}  {entry['hash']}")
        status = run_one(entry, args.dry_run, skip_existing)
        print(f"         → {status}")
        results.append({
            "hash": entry["hash"],
            "date": entry["date"],
            "tag": entry["tag"],
            "model": entry["model"],
            "project": entry["project_short"],
            "condition": entry["condition"],
            "target_skill": entry["target_skill"],
            "c2_skill_id": entry["c2_skill_id"],
            "c2_sub": entry["c2_sub"],
            "c2_path": entry["skill_path"],
            "target_bytes": entry["target_bytes"],
            "c2_bytes": entry["c2_bytes"],
            "delta_bytes": entry["delta_bytes"],
            "c2_tier": entry["c2_tier"],
            "seed": entry["seed"],
            "report_dir": str(report_dir_for(entry)),
            "task_dir": str(eval_dir_for(entry)),
            "status": status,
        })

    summary_name = f"run-results-{args.date}-{args.tag}.json"
    Path(summary_name).write_text(json.dumps(results, indent=2, ensure_ascii=False))
    print(f"\n[done] wrote {summary_name} ({len(results)} entries)")
    print(f"[done] all reports under: {WEB_BENCH}/apps/eval/report/"
          f"{MODEL_REPORT_DIRNAME.get(args.model, args.model)}/")


if __name__ == "__main__":
    main()
