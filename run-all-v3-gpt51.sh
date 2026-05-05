#!/usr/bin/env bash
# run-all-v3-gpt51.sh
# GPT-5.1 (via OpenRouter) 三段 (C0 + C1 + C2 @ N=1) 单脚本顺跑。
# 设计跑在 ~/Desktop/web-bench-all (本地 SSD,跨模型汇总点),与 Lexar 上 USB 的
# Sonnet/DeepSeek/Qwen runner 互不干扰(各自独立 cwd / config.json5 / report / projects)。
#
# 三段结果都直接写到 ~/Desktop/web-bench-all/apps/eval/report/(就是最终汇总位置,
# 不再二次合并)。
#
# 用法:
#   ./run-all-v3-gpt51.sh           # dry-run 看计划
#   ./run-all-v3-gpt51.sh --smoke   # 单条 fastify C0,验证 gpt-5.1 端到端 + token
#   ./run-all-v3-gpt51.sh --go      # 真跑三段(约 4 天,tmux 整夜)

set -euo pipefail
cd "$(dirname "$0")"
WB="$(pwd)"

DATE="20260503"
MODEL="gpt-5.1"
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
echo "  GPT-5.1 一脚本三段 (C0+C1+C2 @ N=1) via OpenRouter"
echo "═══════════════════════════════════════════════════"
echo "  路径:  $WB"
echo "  date=$DATE  model=$MODEL  N=$N  mode=$MODE"
echo ""

# ── pre-checks ──────────────────────────────────────────
echo "── pre-checks"
[[ -n "${OPENROUTER_API_KEY:-}" ]] || { echo "  ✗ OPENROUTER_API_KEY 未设"; exit 1; }
echo "  ✓ OPENROUTER_API_KEY 已设 (prefix=${OPENROUTER_API_KEY:0:8}…)"
[[ -f "$WB/main-v2-pairs.json" ]] || { echo "  ✗ 缺 main-v2-pairs.json"; exit 1; }
[[ -f "$WB/c2-v1-pairs.json" ]]   || { echo "  ✗ 缺 c2-v1-pairs.json"; exit 1; }
[[ -f "$WB/apps/eval/dist/index.js" ]] || { echo "  ✗ 缺 apps/eval/dist/index.js — 先 rush build"; exit 1; }
grep -q "\"title\": \"$MODEL\"" "$WB/apps/eval/src/model.json" \
  || { echo "  ✗ model.json 没注册 $MODEL"; exit 1; }
[[ -f "$ROUTING" ]] || { echo "  ✗ 找不到 routing yaml: $ROUTING"; exit 1; }
echo "  ✓ pairs / routing / dist / model 全到位"
echo ""

# 注:此脚本不做并发拦截。
# 设计前提:三 runner 各自独立 cwd 和 config.json5,互不干涉。
# 唯一禁忌:别在本副本里同时再起一个 run-pilot-v2.py / run-c2-v1.py。

# ── smoke ───────────────────────────────────────────────
if [[ "$MODE" == "smoke" ]]; then
  echo "── [SMOKE] fastify C0 N=1"
  python3 run-pilot-v2.py \
    --routing "$ROUTING" \
    --projects "fastify" \
    --only-vanilla \
    --tag "smoke-v3-gpt51" \
    --date "$DATE" \
    --N 1 \
    --model "$MODEL"

  H="$DATE-smoke-v3-gpt51-fastify-C0-n0"
  RPT_TOPLEVEL="$WB/apps/eval/report/eval-$H/Evaluation-$H.report.md"
  RPT_NESTED="$WB/apps/eval/report/$MODEL/eval-$H/Evaluation-$H.report.md"
  RPT=""
  [[ -f "$RPT_TOPLEVEL" ]] && RPT="$RPT_TOPLEVEL"
  [[ -f "$RPT_NESTED" ]] && RPT="$RPT_NESTED"
  echo ""
  if [[ -z "$RPT" ]]; then
    echo "  ✗ 没生成报告,看 pilot-logs/$H.log"; exit 1
  fi
  OV=$(grep -E "^\| overview" "$RPT" | head -1)
  echo "  报告: $OV"
  IN_TOK=$(echo "$OV" | awk -F'|' '{print $6}' | tr -d ' ')
  OUT_TOK=$(echo "$OV" | awk -F'|' '{print $7}' | tr -d ' ')
  if [[ "$IN_TOK" == "0" || "$OUT_TOK" == "0" ]]; then
    echo "  ✗ Token 是 0,别开全量。看日志:"
    echo "    tail -60 pilot-logs/$H.log"
    exit 2
  fi
  echo "  ✓ smoke 通过 (in=$IN_TOK out=$OUT_TOK)"
  exit 0
fi

# ── dry ────────────────────────────────────────────────
if [[ "$MODE" == "dry" ]]; then
  echo "── 计划"
  echo "  阶段 1/3  C0: 50 项 vanilla     × N=1  → 50 runs   (~15h)"
  echo "  阶段 2/3  C1: 113 对 target     × N=1  → 113 runs  (~35h)"
  echo "  阶段 3/3  C2: 113 对 irrelevant × N=1  → 113 runs  (~35h)"
  echo "  合计:    276 runs ≈ 85h ≈ 3.5 天"
  echo ""
  echo "下一步:"
  echo "  ./run-all-v3-gpt51.sh --smoke   # 单条 fastify 验证"
  echo "  ./run-all-v3-gpt51.sh --go      # tmux 整夜"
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
  --tag "baseline-v3-gpt51" \
  --date "$DATE" \
  --N "$N" \
  --model "$MODEL"

C0_DONE=$( ( ls -d "$WB"/apps/eval/report/eval-"$DATE"-baseline-v3-gpt51-*-C0-n0 \
                  "$WB"/apps/eval/report/"$MODEL"/eval-"$DATE"-baseline-v3-gpt51-*-C0-n0 \
              2>/dev/null || true ) | wc -l | tr -d ' ')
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
  --tag "main-v3-gpt51" \
  --date "$DATE" \
  --N "$N" \
  --model "$MODEL"

C1_DONE=$( ( ls -d "$WB"/apps/eval/report/eval-"$DATE"-main-v3-gpt51-*-C1-*-n0 \
                  "$WB"/apps/eval/report/"$MODEL"/eval-"$DATE"-main-v3-gpt51-*-C1-*-n0 \
              2>/dev/null || true ) | wc -l | tr -d ' ')
echo ""
echo "✓ 阶段 2/3 完成: $C1_DONE / 113"
echo ""

echo "════════════════════════════════════════════════════"
echo "  阶段 3/3  C2 — 113 对 length-matched irrelevant"
echo "════════════════════════════════════════════════════"
python3 run-c2-v1.py \
  --pairs c2-v1-pairs.json \
  --tag "c2-v3-gpt51" \
  --date "$DATE" \
  --N "$N" \
  --model "$MODEL"

C2_DONE=$( ( ls -d "$WB"/apps/eval/report/eval-"$DATE"-c2-v3-gpt51-*-C2-*-n0 \
                  "$WB"/apps/eval/report/"$MODEL"/eval-"$DATE"-c2-v3-gpt51-*-C2-*-n0 \
              2>/dev/null || true ) | wc -l | tr -d ' ')
echo ""
echo "✓ 阶段 3/3 完成: $C2_DONE / 113"

END=$(date +%s)
HOURS=$(( (END - START) / 3600 ))
MINS=$(( ((END - START) % 3600) / 60 ))

echo ""
echo "═══════════════════════════════════════════════════"
echo "  GPT-5.1 全套完成 ✓"
echo "═══════════════════════════════════════════════════"
echo "  用时: ${HOURS}h ${MINS}m"
echo "  C0/C1/C2:  $C0_DONE / $C1_DONE / $C2_DONE  (期望 50 / 113 / 113)"
echo ""
echo "下一步:"
echo "  1. ~/Desktop/web-bench-all/apps/eval/report/ 已经是最终汇总位置,不需要再合并"
echo "  2. 把 USB 上 Sonnet/DeepSeek/Qwen 仍在跑的报告 rsync 进 web-bench-all"
echo "  3. 跨模型 §8 表:Sonnet / DeepSeek / Qwen / GPT-5.1 四方完整"
