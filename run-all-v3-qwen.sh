#!/usr/bin/env bash
# run-all-v3-qwen.sh
# Qwen3-Coder-30B-A3B 三段 (C0 + C1 + C2 @ N=1) 单脚本顺跑。
# 设计跑在 ~/web-bench-local (本地 SSD 副本),与 Lexar 上的 DeepSeek runner 互不干扰
# (各自独立 cwd / config.json5 / report / projects 目录)。
#
# 三段结果都留在本地 ~/web-bench-local/apps/eval/report/,等 DeepSeek C2 完事
# 再把 Lexar 整盘 web-bench 合并到本地。
#
# 用法:
#   ./run-all-v3-qwen.sh           # dry-run 看计划
#   ./run-all-v3-qwen.sh --smoke   # 单条 fastify C0,验证 qwen 端到端 + token
#   ./run-all-v3-qwen.sh --go      # 真跑三段(约 4 天,tmux 整夜)

set -euo pipefail
cd "$(dirname "$0")"
WB="$(pwd)"

DATE="20260501"
MODEL="qwen3-coder-30b"
N=1
ROUTING="$HOME/Desktop/Webdev Skills Bench论文/skills-project匹配/skill_project_routing.v2.yaml"

# C0 的 50 项目(routing v2 全集)
PROJECTS_C0="angular,bom,calculator,calculator-files,canvas,chart,color,dom,dom1,draw,esmodule,expression-editor,expressjs,fastify,fastify-react,flex,float,form,grid,jotai,less,lowdb,mobx,nextjs,nosql,nuxt,parcel,prisma,pull-loading,react,redux,sass,selector,sequelize,styled-components,stylus,survey,svelte,svg,svg-chart,svg-solar,table,tailwind,threejs,typescript,unocss,vite,vue,webpack,zustand"

# C1 的 46 项目(在 main-v2-pairs.json 里出现的项目集合)
PROJECTS_C1="angular,bom,canvas,chart,color,dom,dom1,draw,esmodule,expressjs,fastify,fastify-react,flex,float,form,grid,jotai,less,lowdb,mobx,nextjs,nosql,nuxt,parcel,prisma,react,redux,sass,selector,sequelize,styled-components,stylus,survey,svelte,svg,svg-chart,svg-solar,table,tailwind,threejs,typescript,unocss,vite,vue,webpack,zustand"

MODE="dry"
case "${1:-}" in
  --go)    MODE="go" ;;
  --smoke) MODE="smoke" ;;
  "")      MODE="dry" ;;
  *)       echo "未知参数: $1"; exit 2 ;;
esac

echo "═══════════════════════════════════════════════════"
echo "  Qwen 一脚本三段 (C0+C1+C2 @ N=1)"
echo "═══════════════════════════════════════════════════"
echo "  路径:  $WB"
echo "  date=$DATE  model=$MODEL  N=$N  mode=$MODE"
echo ""

# ── pre-checks ──────────────────────────────────────────
echo "── pre-checks"
[[ -n "${ALIYUN_API_KEY:-}" ]] || { echo "  ✗ ALIYUN_API_KEY 未设"; exit 1; }
echo "  ✓ ALIYUN_API_KEY 已设 (prefix=${ALIYUN_API_KEY:0:6}…)"
[[ -f "$WB/main-v2-pairs.json" ]] || { echo "  ✗ 缺 main-v2-pairs.json"; exit 1; }
[[ -f "$WB/c2-v1-pairs.json" ]]   || { echo "  ✗ 缺 c2-v1-pairs.json"; exit 1; }
[[ -f "$WB/apps/eval/dist/index.js" ]] || { echo "  ✗ 缺 apps/eval/dist/index.js — 先 rush build"; exit 1; }
grep -q "\"title\": \"$MODEL\"" "$WB/apps/eval/src/model.json" \
  || { echo "  ✗ model.json 没注册 $MODEL"; exit 1; }
[[ -f "$ROUTING" ]] || { echo "  ✗ 找不到 routing yaml: $ROUTING"; exit 1; }
echo "  ✓ pairs / routing / dist / model 全到位"
echo ""

# 注:此脚本不做并发拦截。
# 设计前提:Lexar 上的 DeepSeek runner 跑在 /Volumes/Lexar/web-bench,
# 用 /Volumes/Lexar/web-bench/apps/eval/src/config.json5。
# 这边跑在 $HOME/web-bench-local/apps/eval/src/config.json5 —— 不同文件,无竞态。
# 唯一禁忌:别在本地副本里同时再起一个 run-pilot-v2.py / run-c2-v1.py(那才是真冲突)。

# ── smoke ───────────────────────────────────────────────
if [[ "$MODE" == "smoke" ]]; then
  echo "── [SMOKE] fastify C0 N=1"
  python3 run-pilot-v2.py \
    --routing "$ROUTING" \
    --projects "fastify" \
    --only-vanilla \
    --tag "smoke-v3-qwen" \
    --date "$DATE" \
    --N 1 \
    --model "$MODEL"

  H="$DATE-smoke-v3-qwen-fastify-C0-n0"
  RPT="$WB/apps/eval/report/eval-$H/Evaluation-$H.report.md"
  echo ""
  if [[ ! -f "$RPT" ]]; then
    echo "  ✗ 没生成报告: $RPT"; exit 1
  fi
  OV=$(grep -E "^\| overview" "$RPT" | head -1)
  echo "  报告: $OV"
  IN_TOK=$(echo "$OV" | awk -F'|' '{print $6}' | tr -d ' ')
  OUT_TOK=$(echo "$OV" | awk -F'|' '{print $7}' | tr -d ' ')
  if [[ "$IN_TOK" == "0" || "$OUT_TOK" == "0" ]]; then
    echo "  ✗ Token 是 0,别开全量。排查方向:"
    echo "    1. ALIYUN_API_KEY 对应百炼 dashscope 后台的 key"
    echo "    2. apps/eval/src/config.json5 是不是被另一个 runner 抢写了"
    echo "    3. tools/bench-agent/src/llm/aliyun.ts 是否回传 usage"
    exit 2
  fi
  echo "  ✓ smoke 通过 (in=$IN_TOK out=$OUT_TOK)"
  exit 0
fi

# ── dry ────────────────────────────────────────────────
if [[ "$MODE" == "dry" ]]; then
  echo "── 计划"
  echo "  阶段 1/3  C0: 50 项 vanilla     × N=1  → 50 runs   (~17h)"
  echo "  阶段 2/3  C1: 113 对 target     × N=1  → 113 runs  (~38h)"
  echo "  阶段 3/3  C2: 113 对 irrelevant × N=1  → 113 runs  (~38h)"
  echo "  合计:    276 runs ≈ 92h ≈ 4 天"
  echo ""
  echo "下一步:"
  echo "  ./run-all-v3-qwen.sh --smoke   # 单条 fastify 验证 qwen 端到端"
  echo "  ./run-all-v3-qwen.sh --go      # tmux 整夜跑"
  exit 0
fi

# ── 真跑 ──────────────────────────────────────────────────
START=$(date +%s)
echo "════════════════════════════════════════════════════"
echo "  阶段 1/3  C0 — 50 项 vanilla baseline"
echo "════════════════════════════════════════════════════"
python3 run-pilot-v2.py \
  --routing "$ROUTING" \
  --projects "$PROJECTS_C0" \
  --only-vanilla \
  --tag "baseline-v3-qwen" \
  --date "$DATE" \
  --N "$N" \
  --model "$MODEL"

C0_DONE=$(ls -d "$WB"/apps/eval/report/eval-"$DATE"-baseline-v3-qwen-*-C0-n0 2>/dev/null | wc -l | tr -d ' ')
echo ""
echo "✓ 阶段 1/3 完成: $C0_DONE / 50"
echo ""

echo "════════════════════════════════════════════════════"
echo "  阶段 2/3  C1 — 113 对 target skill"
echo "════════════════════════════════════════════════════"
python3 run-pilot-v2.py \
  --routing "$ROUTING" \
  --projects "$PROJECTS_C1" \
  --pairs-file main-v2-pairs.json \
  --tiers core \
  --tag "main-v3-qwen" \
  --date "$DATE" \
  --N "$N" \
  --model "$MODEL"

C1_DONE=$(ls -d "$WB"/apps/eval/report/eval-"$DATE"-main-v3-qwen-*-C1-*-n0 2>/dev/null | wc -l | tr -d ' ')
echo ""
echo "✓ 阶段 2/3 完成: $C1_DONE / 113"
echo ""

echo "════════════════════════════════════════════════════"
echo "  阶段 3/3  C2 — 113 对 length-matched irrelevant"
echo "════════════════════════════════════════════════════"
python3 run-c2-v1.py \
  --pairs c2-v1-pairs.json \
  --tag "c2-v3-qwen" \
  --date "$DATE" \
  --N "$N" \
  --model "$MODEL"

C2_DONE=$(ls -d "$WB"/apps/eval/report/eval-"$DATE"-c2-v3-qwen-*-C2-*-n0 2>/dev/null | wc -l | tr -d ' ')
echo ""
echo "✓ 阶段 3/3 完成: $C2_DONE / 113"

END=$(date +%s)
HOURS=$(( (END - START) / 3600 ))
MINS=$(( ((END - START) % 3600) / 60 ))

echo ""
echo "═══════════════════════════════════════════════════"
echo "  Qwen 全套完成 ✓"
echo "═══════════════════════════════════════════════════"
echo "  用时: ${HOURS}h ${MINS}m"
echo "  C0/C1/C2:  $C0_DONE / $C1_DONE / $C2_DONE  (期望 50 / 113 / 113)"
echo ""
echo "── 抽查 5 份 token 字段(C0 段):"
ls -d "$WB"/apps/eval/report/eval-"$DATE"-baseline-v3-qwen-*-C0-n0 2>/dev/null | head -5 | while read d; do
  H=$(basename "$d" | sed 's/^eval-//')
  rpt="$d/Evaluation-$H.report.md"
  [[ -f "$rpt" ]] && echo "  $(basename "$d"): $(grep -E '^\| overview' "$rpt" | head -1)"
done
echo ""
echo "下一步:"
echo "  1. (DeepSeek C2 完了之后) 把 /Volumes/Lexar/web-bench 整体合并进 $WB"
echo "     具体看你怎么操作 USB,常见做法是 rsync /Volumes/Lexar/web-bench/apps/eval/report/ → $WB/apps/eval/report/"
echo "  2. 跨模型 §8 表:Sonnet / DeepSeek / Qwen 三方 ΔPass@1 / Pass@N 对比"
