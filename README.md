# WebDev-Skills-Bench

A study of whether *skills* — short, structured prompt cards that bundle
domain knowledge, examples, and anti-patterns — actually help LLMs ship
working web applications. We build directly on
[bytedance/web-bench](https://github.com/bytedance/web-bench): the 50-project,
20-task benchmark stays exactly as upstream defined it. What this repo adds
is a **library of 21 skills**, a **routing matrix** that says which skills
should help which projects, and four **experimental conditions** (C0/C1/C2/
C3a–d) that let us measure both the headline lift from injecting a skill and
the contribution of each piece *inside* a skill (rules, code, anti-patterns,
external references).

> Paper: *WebDev-Skills-Bench: Are Skills Useful for Web Development?* —
> submission in preparation, target venue LNCS. Update this section with the
> arXiv link once posted.

## What's in this repo

```
.                              ← repo root (this file)
├── skills-collection/         ← 21 skills (S01..S31), the contribution
├── projects/<proj>/eval/      ← run reports (markdown + screenshots) per
│                                model × condition × project
├── c3-slices/                 ← C3 ablation: skills sliced into M/O/Rp/Rn/R/X
│                                pieces and recombined into c3a/b/c/d variants
├── run-pilot-v2.py            ← C0/C1 runner driven by routing matrix
├── run-c2-v1.py               ← C2 runner (length-matched irrelevant skill)
├── run-c2-v1-supp.py          ← C2 hash-collision supplement
├── run-c3-v1.py               ← C3 ablation runner
├── c2-v1-pairs.json           ← 113 (project, on-target, off-target) pairs
├── c2-v1-quick-summary.csv    ← C2 condensed results table
├── skill_project_routing.yaml ← which skills are core/secondary/weak/skip
│                                for each of the 50 projects
│
└── (everything below this line is the upstream Web-Bench harness, preserved)
    ├── tools/{evaluator,bench-agent,http-agent,types}/
    ├── apps/eval/             ← the eval-server pnpm app
    ├── agents/                ← agent server & per-model adapters
    ├── projects/              ← 50 project task definitions
    ├── scripts/               ← upstream shell helpers
    └── pnpm-lock.yaml, rush.json, .trae/, common/
```

The **runner scripts and JSON/CSV at the top level** can be moved into an
`experiments/` subfolder if you'd rather keep the root tidy — the path
detection in each runner auto-adjusts (`SCRIPT_DIR.parent if .../skills-collection
exists else SCRIPT_DIR`). Just `mv run-*.py c2-v1-*.{json,csv} skill_project_routing.yaml
experiments/`.

## Conditions

| Condition | What's injected into the agent's system prompt |
|----------:|------------------------------------------------|
| **C0**    | nothing — vanilla baseline                     |
| **C1**    | one skill from the routing matrix (on-target)  |
| **C2**    | one length-matched but irrelevant skill        |
| **C3a–d** | C1 with parts of the skill removed (ablation)  |

C2 controls for the "any extra context helps" effect. C3 isolates whether
rules, code examples, anti-patterns, or external references are the active
ingredient.

## Run results in this repo

Under each `projects/<proj>/eval/eval-<run-id>/` we keep only the
`report/` subfolder — that has the markdown evaluation report, per-task
screenshots, the run trace (`dev.log`), and the agent's raw request
(`agent-request.md`). Model-generated `index.html` files and `node_modules/`
folders are deliberately excluded via `.gitignore` (regenerable from the
runner). Pilot runs that didn't make it into the paper are also excluded.

## Reproduce the paper

1. **Install** following the upstream Web-Bench source instructions
   (Rush + pnpm + Playwright). See [README-upstream.md](./README-upstream.md)
   §🚀 Quick Start.

2. **Set API keys** for whichever models you want to evaluate — see
   `agents/server/` and `tools/bench-agent/src/llm/` for the supported
   providers (Anthropic, OpenRouter, Aliyun, DeepSeek, Doubao, Ollama).

3. **Pilot (C0/C1):**

   ```bash
   ./run-pilot-v2.py --dry-run             # preview the plan
   ./run-pilot-v2.py --N 1                 # run once across the routing matrix
   ```

4. **C2 (irrelevant-skill control):**

   ```bash
   ./run-c2-v1.py --dry-run
   ./run-c2-v1.py --go
   ```

5. **C3 (skill-component ablation):**

   ```bash
   python3 c3-slices/split_all.py          # build c3a/b/c/d slices from skills
   ./run-c3-v1.py --dry-run
   ./run-c3-v1.py --go
   ```

The runners are seedable; pass `--N k` to repeat a condition `k` times.
The reports land in the same `projects/<proj>/eval/` layout the upstream
harness uses.

## Add your own skill

1. Create `skills-collection/Sxx-<your-skill>/SKILL.md` following the
   shape of an existing skill (M/O/Rp/Rn/R/X sections — see
   `skills-collection/S07-react-expert/SKILL.md` for a clean example).
2. Add an entry to `skill_project_routing.yaml` listing which projects it
   should be `core` / `secondary` / `weak` / `skip` for.
3. Run `./run-pilot-v2.py --projects <one-project> --dry-run` to confirm
   it's picked up, then drop `--dry-run`.

## Citation

If you use this work, please cite both this repo and the upstream Web-Bench.

```bibtex
@misc{yang2026webdevskillsbench,
  title  = {WebDev-Skills-Bench: Measuring the Marginal Lift of Skill Cards
            for Web Code Generation},
  author = {Yang, Kelly},
  year   = {2026},
  note   = {In preparation}
}

@article{xu2025webbench,
  title   = {Web-Bench: A LLM Code Benchmark Based on Web Standards and
             Frameworks},
  author  = {Xu, Kai and Mao, YiWei and Guan, XinYi and Feng, ZiLong},
  journal = {arXiv preprint arXiv:2505.07473},
  year    = {2025}
}
```

## License

Apache 2.0 — see [LICENSE.md](./LICENSE.md). The upstream Web-Bench harness
is also Apache 2.0; modifications made for this fork are noted in the
relevant source files (search for "WEB_BENCH = repo root" comments).

## Acknowledgements

The benchmark scaffolding (`tools/`, `apps/`, `agents/`, `projects/`,
`scripts/`) is the work of the
[bytedance/web-bench](https://github.com/bytedance/web-bench) authors
(Xu et al., 2025). All credit for the underlying benchmark design,
project tasks, and evaluation harness goes to them. WebDev-Skills-Bench
contributes the skill library, routing matrix, condition design, and
analysis on top.
