#!/usr/bin/env python3
"""
run-pilot-v2.py — Track F pilot runner driven by skill_project_routing.yaml

改进点（对标 Track-F 实验设计文档）:
  1. 覆盖 12 个 pilot 项目（plan §六），可通过 --projects 过滤
  2. 每个项目按 routing YAML 的 `core` 列表自动匹配所有 core Skill（可扩 secondary）
  3. 支持 N 次重复（不同 hash 后缀）
  4. 支持 dry-run 预览完整计划
  5. pre-flight 检查所有 SKILL.md 文件存在
  6. skip-existing：已有 eval-{hash}/ 目录则跳过
  7. 标准化 hash 命名：pilot-{project}-{C0|C1-S##}-n{seed}

用法:
  # 预览将要跑的所有条件（不执行）
  python3 run-pilot-v2.py --dry-run

  # 只跑 3 个项目，N=1
  python3 run-pilot-v2.py --projects react,nextjs,expressjs --N 1

  # 全 pilot（12 项目 × 每项目 core Skill × N=2 次）
  python3 run-pilot-v2.py --N 2

  # 扩到 secondary
  python3 run-pilot-v2.py --tiers core,secondary

  # 重跑失败的（删除对应 eval-{hash} 目录即可）
"""

from __future__ import annotations
import argparse
import json
import subprocess
import sys
import time
from datetime import datetime
from pathlib import Path

try:
    import yaml
except ImportError:
    sys.exit("Missing pyyaml. Install: pip3 install pyyaml --break-system-packages")

# ---------- 常量 ----------
# WEB_BENCH = repo root. 自动适配脚本放在 repo 根目录或 experiments/ 子目录两种情况。
# 这样无论 cwd 是哪个副本(web-bench-all / web-bench-gpt4o / Lexar 上的 web-bench),
# 报告和工作区都会写到本副本下,不会跨目录串台。
SCRIPT_DIR = Path(__file__).resolve().parent
WEB_BENCH = SCRIPT_DIR.parent if (SCRIPT_DIR / "../skills-collection").resolve().exists() else SCRIPT_DIR
SKILLS_DIR = WEB_BENCH / "skills-collection"
CONFIG_JSON5 = WEB_BENCH / "apps/eval/src/config.json5"
# routing yaml 默认在脚本同目录(experiments/ or repo root); 找不到时走 --routing 参数。
DEFAULT_ROUTING = SCRIPT_DIR / "skill_project_routing.yaml"
DEFAULT_MODEL = "claude-4-0-sonnet-latest"

# Pilot 12 项目（plan §六）— project name 不含 @web-bench/ 前缀
PILOT_PROJECTS = [
    "react", "vue", "angular", "nextjs", "expressjs",
    "redux", "tailwind", "flex", "vite", "prisma", "canvas", "form",
]

# Model name as it appears in Web-Bench's report path (apps/eval/report/{this}/...).
# NOTE: in the current evaluator, reports actually land flat at
# apps/eval/report/eval-{hash}/, so this map is only used for `print` and the
# run-results-*.json sidecar (informational, not load-bearing for finding files).
# Still kept up to date so log lines aren't misleading.
# Check apps/eval/src/model.json if a model's title changes.
MODEL_REPORT_DIRNAME = {
    "claude-4-0-sonnet-latest":          "claude-sonnet-4-20250514",
    "claude-4-0-sonnet-latest-thinking": "claude-sonnet-4-20250514-thinking",
    "claude-4-0-opus-latest":            "claude-opus-4-20250514",
    "claude-3-5-sonnet-20241022":        "claude-3-5-sonnet-20241022",
    # 2026-04 panel additions — placeholder mapping (= title), since reports
    # are flat-stored anyway and run hashes already encode the tag/model.
    "gpt-5":                             "gpt-5",
    "deepseek-v4-flash":                 "deepseek-v4-flash",
    "qwen3-coder-30b":                   "qwen3-coder-30b",
}

# ---------- Skill 路径推断 ----------
# SKILL.md 的实际文件夹结构（来自 Phase 1 的 skills-collection/）：
#   skills-collection/S03-react-best-practices/SKILL.md
# YAML key 形如 "S03_vercel-react-best-practices"，但真实文件夹用 S03-react-best-practices
# 所以需要一张显式映射表。
SKILL_FOLDER = {
    "S01": "S01-frontend-design",
    "S02": "S02-webapp-testing",
    "S03": "S03-react-best-practices",
    "S04": "S04-composition-patterns",
    "S05": "S05-web-design-guidelines",
    "S06": "S06-next-best-practices",
    "S07": "S07-react-expert",
    "S08": "S08-vue-expert",
    "S09": "S09-angular-architect",
    "S10": "S10-nextjs-developer",
    "S11": "S11-nestjs-expert",
    "S12": "S12-typescript-pro",
    "S13": "S13-javascript-pro",
    "S14": "S14-database-optimizer",
    "S15": "S15-backend-patterns",
    "S16": "S16-nextjs-dynamic-routes-params",
    "S17": "S17-web-quality-audit",
    "S18": "S18-performance",
    "S19": "S19-core-web-vitals",
    "S20": "S20-accessibility",
    "S21": "S21-seo",
    # S22-S31 是多-skill bundle：对同一 bundle 内不同 project 可选不同 sub-skill SKILL.md。
    # 默认单 skill 用字符串；多 skill 用 dict：{project: subdir, "_default": subdir}
    "S22": "S22-svelte-best-practices/svelte",
    "S23": {
        "less":   "S23-sass-best-practices/less-best-practices",
        "sass":   "S23-sass-best-practices/sass-best-practices",
        "stylus": "S23-sass-best-practices/scss-best-practices",  # stylus 最接近 scss
    },
    "S24": "S24-tailwindcss/tailwindcss",                         # 对 tailwind + unocss 都合适
    "S25": "S25-canvas-2d-pixijs/pixi-js",
    "S26": "S26-svg-d3",                                          # SKILL.md 在顶层
    "S27": "S27-threejs-webgpu/webgpu-threejs-tsl",
    "S28": {
        "redux":    "S28-zustand-state/redux-toolkit",
        "zustand":  "S28-zustand-state/zustand-state-management",
        "_default": "S28-zustand-state/zustand-state-management", # jotai/mobx → zustand 最接近
    },
    "S29": {
        "esmodule": "S29-vite-bundler/esbuild-bundler",
        "parcel":   "S29-vite-bundler/parcel-bundler",
        "vite":     "S29-vite-bundler/vite",
        "webpack":  "S29-vite-bundler/webpack-bundler",
    },
    "S30": "S30-css-layout/css",                                   # 对 flex/float/grid 共用 css 子 skill
    "S31": "S31-js-dom-web-components/html",                       # bom/dom/dom1/esmodule/selector 都是 DOM-related
}


def resolve_skill_folder(sid: str, project_short: str) -> str | None:
    """Look up folder for (skill, project). Returns relative dir under skills-collection/."""
    entry = SKILL_FOLDER.get(sid)
    if entry is None:
        return None
    if isinstance(entry, str):
        return entry
    # dict: per-project override
    return entry.get(project_short) or entry.get("_default")


# ---------- 计划生成 ----------
def build_plan(routing: dict, projects: list[str], n: int, tiers: list[str],
               date_prefix: str, tag: str, model: str) -> list[dict]:
    """
    hash format: {YYYYMMDD}-{tag}-{project}-{C0|C1-Sxx}-n{seed}
    e.g. 20260416-pilot-react-C1-S07-n0
    """
    plan = []
    for proj in projects:
        # C0 vanilla
        for k in range(n):
            h = f"{date_prefix}-{tag}-{proj}-C0-n{k}"
            plan.append({
                "project": f"@web-bench/{proj}",
                "project_short": proj,
                "skill_id": None,
                "skill_path": None,
                "condition": "C0",
                "seed": k,
                "hash": h,
                "model": model,
                "date": date_prefix,
                "tag": tag,
            })
        # C1 per core skill
        for skill_key, meta in routing["skills"].items():
            included = []
            for t in tiers:
                included.extend(meta.get(t, []))
            if proj not in included:
                continue
            sid = meta["id"]
            folder = resolve_skill_folder(sid, proj)
            if not folder:
                print(f"[warn] no folder for {sid} × {proj} — skipping")
                continue
            skill_rel = f"skills-collection/{folder}/SKILL.md"
            for k in range(n):
                h = f"{date_prefix}-{tag}-{proj}-C1-{sid}-n{k}"
                plan.append({
                    "project": f"@web-bench/{proj}",
                    "project_short": proj,
                    "skill_id": sid,
                    "skill_path": skill_rel,
                    "condition": f"C1-{sid}",
                    "seed": k,
                    "hash": h,
                    "model": model,
                    "date": date_prefix,
                    "tag": tag,
                })
    return plan


# ---------- Pre-flight 检查 ----------
def preflight(plan: list[dict]) -> list[str]:
    errors = []
    # Skill 文件存在
    skill_paths = {e["skill_path"] for e in plan if e["skill_path"]}
    for sp in skill_paths:
        full = WEB_BENCH / sp
        if not full.exists():
            errors.append(f"Skill file missing: {full}")
    # config.json5 的父目录可写
    if not CONFIG_JSON5.parent.exists():
        errors.append(f"Config dir missing: {CONFIG_JSON5.parent}")
    # web-bench 目录存在
    if not WEB_BENCH.exists():
        errors.append(f"Web-bench root missing: {WEB_BENCH}")
    # rush 可用 — warning only, since Python subprocess may not inherit shell PATH
    # but `rush eval` will still work when run with `subprocess.run(..., shell=True)` or if user has it
    try:
        r = subprocess.run(["rush", "--version"], capture_output=True, text=True, timeout=10)
        if r.returncode != 0:
            print("[preflight warning] `rush --version` returned non-zero — check Rush installation")
    except (FileNotFoundError, subprocess.TimeoutExpired):
        print("[preflight warning] `rush` not on Python's PATH (may still work via shell); "
              "if actual run fails, try: source ~/.zshrc && python3 run-pilot-v2.py")
    return errors


# ---------- 单次执行 ----------
def eval_dir_for(entry: dict) -> Path:
    """Per-task execution output dir (contains agent request/response logs)."""
    return WEB_BENCH / "projects" / entry["project_short"] / "eval" / f"eval-{entry['hash']}"


def report_dir_for(entry: dict) -> Path:
    """Aggregated report dir (contains final report.md with Pass@1/Pass@2 numbers)."""
    model_dir = MODEL_REPORT_DIRNAME.get(entry["model"], entry["model"])
    return (WEB_BENCH / "apps/eval/report" / model_dir
            / f"eval-{entry['hash']}" / entry["project_short"])


def run_one(entry: dict, dry_run: bool, skip_existing: bool) -> str:
    ed = eval_dir_for(entry)
    if skip_existing and ed.exists():
        return "skipped"

    # 写 config.json5
    # 注:此处 models[] 必须用 entry["model"](= --model 参数 / DEFAULT_MODEL),
    # 早期版本硬编码 DEFAULT_MODEL,导致 --model gpt-5 这类调用静默被忽略,
    # smoke 表面上跑通但实际还是 Sonnet 在跑。
    if entry["skill_path"]:
        config_str = (
            f'{{ models: ["{entry["model"]}"], '
            f'projects: ["{entry["project"]}"], '
            f'systemPrompt: "{entry["skill_path"]}", '
            f'hash: "{entry["hash"]}" }}'
        )
    else:
        config_str = (
            f'{{ models: ["{entry["model"]}"], '
            f'projects: ["{entry["project"]}"], '
            f'hash: "{entry["hash"]}" }}'
        )

    if dry_run:
        return f"DRY: {config_str}"

    CONFIG_JSON5.write_text(config_str)
    # Stdout capture log — co-located under web-bench for easy tracking
    log_dir = WEB_BENCH / "pilot-logs"
    log_dir.mkdir(exist_ok=True)
    log_path = log_dir / f"{entry['hash']}.log"
    report_path = report_dir_for(entry)
    print(f"  → stdout log:  {log_path}")
    print(f"  → report dest: {report_path}")
    start = time.time()
    with open(log_path, "w") as lf:
        # shell=True so user's login shell resolves `rush` on PATH (matches old run-pilot.sh)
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
    ap = argparse.ArgumentParser(description="Track-F pilot runner")
    ap.add_argument("--routing", default=str(DEFAULT_ROUTING),
                    help=f"routing YAML path (default: {DEFAULT_ROUTING})")
    ap.add_argument("--projects", default=",".join(PILOT_PROJECTS),
                    help=f"comma-list of project short names (default: 12 pilot projects)")
    ap.add_argument("--N", type=int, default=1,
                    help="repetitions per condition (default 1; raise to 3 for stat sig)")
    ap.add_argument("--tiers", default="core",
                    help="routing tiers to include: core|secondary|weak (default: core)")
    ap.add_argument("--dry-run", action="store_true",
                    help="print plan and config strings, don't execute")
    ap.add_argument("--no-skip-existing", action="store_true",
                    help="rerun even if eval-{hash}/ already exists")
    ap.add_argument("--only-vanilla", action="store_true",
                    help="skip all C1 conditions, only run C0 (useful for baseline-only sweep)")
    ap.add_argument("--pairs-file", default=None,
                    help="JSON file with list of {skill, project} pairs; "
                         "when set, plan is filtered to ONLY these C1 pairs (C0 skipped). "
                         "Used for main-vN to exclude pilot-covered pairs.")
    ap.add_argument("--tag", default="pilot",
                    help="label prepended to hash for this run session (default: pilot). "
                         "Use to distinguish e.g. pilot / main / L3 / rerun-after-fix.")
    ap.add_argument("--date", default=None,
                    help="date prefix for hash (default: today, YYYYMMDD). Override to match a previous session.")
    ap.add_argument("--model", default=DEFAULT_MODEL,
                    help=f"model ID from apps/eval/src/model.json (default: {DEFAULT_MODEL})")
    args = ap.parse_args()

    routing_path = Path(args.routing)
    if not routing_path.exists():
        sys.exit(f"Routing YAML not found: {routing_path}")
    routing = yaml.safe_load(routing_path.read_text())

    projects = [p.strip() for p in args.projects.split(",") if p.strip()]
    tiers = [t.strip() for t in args.tiers.split(",") if t.strip()]
    skip_existing = not args.no_skip_existing
    date_prefix = args.date or datetime.now().strftime("%Y%m%d")

    plan = build_plan(routing, projects, args.N, tiers,
                      date_prefix=date_prefix, tag=args.tag, model=args.model)
    if args.only_vanilla:
        plan = [e for e in plan if e["condition"] == "C0"]

    if args.pairs_file:
        pf = Path(args.pairs_file)
        if not pf.exists():
            sys.exit(f"--pairs-file not found: {pf}")
        raw = json.loads(pf.read_text())
        # accept either a plain list of pairs or the c1_gap_scan.json layout
        pairs_list = raw["missing_pairs"] if isinstance(raw, dict) and "missing_pairs" in raw else raw
        want = {(p["skill"], p["project"]) for p in pairs_list}
        before = len(plan)
        plan = [e for e in plan
                if e["condition"].startswith("C1")
                and (e["skill_id"], e["project_short"]) in want]
        have = {(e["skill_id"], e["project_short"]) for e in plan}
        missing = want - have
        print(f"[pairs-file] {pf.name}: requested {len(want)}, plan-matched {len(plan)}"
              f" (dropped {before - len(plan)} non-matching entries)")
        if missing:
            print(f"[pairs-file] WARNING: {len(missing)} requested pairs not in routing:")
            for s, p in sorted(missing):
                print(f"  - {s} × {p}")

    # 摘要
    n_c0 = sum(1 for e in plan if e["condition"] == "C0")
    n_c1 = sum(1 for e in plan if e["condition"].startswith("C1"))
    print(f"[session] date={date_prefix}  tag={args.tag}  model={args.model}")
    print(f"[plan] projects={len(projects)}  N={args.N}  tiers={tiers}  "
          f"C0={n_c0}  C1={n_c1}  total={len(plan)}")
    print(f"[plan] routing={routing_path.name}  dry_run={args.dry_run}  "
          f"skip_existing={skip_existing}")
    print(f"[plan] hash format: {date_prefix}-{args.tag}-{{project}}-{{C0|C1-Sxx}}-n{{seed}}")
    print(f"[plan] reports land in: {WEB_BENCH}/apps/eval/report/"
          f"{MODEL_REPORT_DIRNAME.get(args.model, args.model)}/eval-{date_prefix}-{args.tag}-*/")
    print()

    # Pre-flight
    errors = preflight(plan)
    if errors:
        print("[preflight] FAILED:")
        for e in errors:
            print(f"  - {e}")
        if not args.dry_run:
            sys.exit(1)
        print("[preflight] (dry-run — continuing despite errors)")
    else:
        print("[preflight] OK — all Skill files present, rush available")
    print()

    # Per-project plan summary
    from collections import defaultdict
    by_proj = defaultdict(list)
    for e in plan:
        tag = "C0" if e["condition"] == "C0" else e["skill_id"]
        by_proj[e["project_short"]].append(tag)
    print("[plan] per-project breakdown:")
    for p, tags in by_proj.items():
        uniq = []
        for t in tags:
            if t not in uniq:
                uniq.append(t)
        print(f"  {p:<12} conditions: {', '.join(uniq)}  runs: {len(tags)}")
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
            "skill_id": entry["skill_id"],
            "seed": entry["seed"],
            "report_dir": str(report_dir_for(entry)),
            "task_dir": str(eval_dir_for(entry)),
            "status": status,
        })

    # 汇总 — 命名带 date+tag 便于多次 session 并存
    summary_name = f"run-results-{date_prefix}-{args.tag}.json"
    Path(summary_name).write_text(json.dumps(results, indent=2, ensure_ascii=False))
    print(f"\n[done] wrote {summary_name} ({len(results)} entries)")
    print(f"[done] all reports under: {WEB_BENCH}/apps/eval/report/"
          f"{MODEL_REPORT_DIRNAME.get(args.model, args.model)}/")


if __name__ == "__main__":
    main()
