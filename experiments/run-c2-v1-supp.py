#!/usr/bin/env python3
"""
run-c2-v1-supp.py — 补跑 5 对被 hash-collision 误吞的 C2 pair

问题：原 run-c2-v1.py 的 hash 只用 (project, c2_skill_id)，没编 sub-skill / target_skill。
当同 project 同 c2_skill 但不同 SKILL.md 时（bundle 不同 sub），第二条被 skip-existing 吞掉。

这 5 对手动补跑，hash 加 -supp 区分：
  20260426-c2-v1-supp-{proj}-C2-{c2_skill}-{sub_marker}-n0
"""
import json, subprocess, time, sys
from pathlib import Path
from datetime import datetime

# WEB_BENCH = repo root. 自动适配脚本放在 repo 根目录或 experiments/ 子目录两种情况。
SCRIPT_DIR = Path(__file__).resolve().parent
WEB_BENCH = SCRIPT_DIR.parent if (SCRIPT_DIR / "../skills-collection").resolve().exists() else SCRIPT_DIR
CONFIG_JSON5 = WEB_BENCH / "apps/eval/src/config.json5"
DATE = "20260426"
TAG = "c2-v1-supp"
MODEL = "claude-4-0-sonnet-latest"

# 5 对补跑：(project, c2_skill_id, sub_marker, c2_path, target_skill, target_bytes, c2_bytes)
SUPP = [
    ("svg",            "S31", "csscoder",   "skills-collection/S31-js-dom-web-components/webdev-agent/css-coder/SKILL.md",        "S13", 4730, 4671),
    ("svg-chart",      "S31", "csscoder",   "skills-collection/S31-js-dom-web-components/webdev-agent/css-coder/SKILL.md",        "S13", 4730, 4671),
    ("svg-solar",      "S31", "csscoder",   "skills-collection/S31-js-dom-web-components/webdev-agent/css-coder/SKILL.md",        "S13", 4730, 4671),
    ("fastify-react",  "S29", "parcel",     "skills-collection/S29-vite-bundler/parcel-bundler/SKILL.md",                          "S11", 7590, 7856),
    ("nextjs",         "S23", "scss",       "skills-collection/S23-sass-best-practices/scss-best-practices/SKILL.md",              "S21", 11251, 11352),
]

def main():
    print(f"[supp] 补跑 {len(SUPP)} 对 hash-collision 漏跑的 C2")
    print(f"[supp] hash 格式: {DATE}-{TAG}-{{proj}}-C2-{{c2_skill}}-{{sub}}-n0")
    print(f"[supp] dry-run = {'--dry' in sys.argv}")
    print()

    # preflight
    for proj, sid, sub, path, tgt, tb, cb in SUPP:
        full = WEB_BENCH / path
        if not full.exists():
            sys.exit(f"❌ Skill file missing: {full}")
    print("[preflight] OK — 所有 5 个 SKILL.md 存在\n")

    for i, (proj, sid, sub, path, tgt, tb, cb) in enumerate(SUPP, 1):
        h = f"{DATE}-{TAG}-{proj}-C2-{sid}-{sub}-n0"
        ed = WEB_BENCH / "projects" / proj / "eval" / f"eval-{h}"
        if ed.exists():
            print(f"[{i}/5] SKIP (已存在) {h}")
            continue

        config_str = (
            f'{{ models: ["{MODEL}"], '
            f'projects: ["@web-bench/{proj}"], '
            f'systemPrompt: "{path}", '
            f'hash: "{h}" }}'
        )
        ts = datetime.now().strftime("%H:%M:%S")
        print(f"[{i}/5] {ts}  {h}")
        print(f"  → SKILL.md: {path} ({cb}B, target={tgt}@{tb}B, Δ={cb-tb:+d})")

        if "--dry" in sys.argv:
            print(f"  DRY: {config_str}")
            continue

        CONFIG_JSON5.write_text(config_str)
        log = WEB_BENCH / "pilot-logs" / f"{h}.log"
        log.parent.mkdir(exist_ok=True)
        print(f"  → log: {log}")
        start = time.time()
        with open(log, "w") as lf:
            r = subprocess.run("rush eval", cwd=WEB_BENCH,
                               stdout=lf, stderr=subprocess.STDOUT,
                               text=True, shell=True)
        print(f"  → exit={r.returncode}  duration={time.time()-start:.1f}s\n")

    print("\n[done] 补跑完成。这 5 对的报告 hash 带 -supp 后缀，分析时记得合入。")

if __name__ == "__main__":
    main()
