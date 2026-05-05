#!/usr/bin/env bash
# run-main-v3-ds4f.sh
# DeepSeek-V3.2 (deepseek-v4-flash) C1 实验：113 个 core-tier (skill, project) 对 @ N=1。
# 接续 baseline-v3-ds4f（已完成 C0 N=2 = 100 份 reports）。
# 对集合复用 main-v2-pairs.json（113 对，与 Sonnet main-v2 同一对集合 → 跨模型可比）。
#
# tag=main-v3-ds4f  date=20260429  N=1
#   → hash = 20260429-main-v3-ds4f-<proj>-C1-<Sxx>-n0
#   不会与 baseline-v3-ds4f / Sonnet main-v1/v2 / C2 任何已有 hash 冲突。
#
# 用法:
#   ./run-main-v3-ds4f.sh                # dry-run 看计划
#   ./run-main-v3-ds4f.sh --smoke        # 单跑 1 对 (S01×chart) 验证 deepseek 端到端
#   ./run-main-v3-ds4f.sh --go           # 真跑 113 对 @ N=1（约 38 小时）

set -euo pipefail
cd "$(dirname "$0")"

TAG="main-v3-ds4f"
DATE="20260429"
PAIRS="main-v2-pairs.json"            # 113 对 (skill, project)，复用 Sonnet main-v2 那份
MODEL="deepseek-v4-flash"
N=1
ROUTING="$HOME/Desktop/Webdev Skills Bench论文/skills-project匹配/skill_project_routing.v2.yaml"
PW_DIR="$HOME/Library/Caches/ms-playwright"
PW_CLI="common/temp/node_modules/.pnpm/playwright@1.57.0/node_modules/playwright/cli.js"
DISK_FLOOR_GB=3
DISK_NEED_GB=40                       # 113 × ~300MB ≈ 34GB，留点缓冲

# 46 个在 pairs 清单里的 project（与 main-v2 一致）
PROJECTS="angular,bom,canvas,chart,color,dom,dom1,draw,esmodule,expressjs,fastify,fastify-react,flex,float,form,grid,jotai,less,lowdb,mobx,nextjs,nosql,nuxt,parcel,prisma,react,redux,sass,selector,sequelize,styled-components,stylus,survey,svelte,svg,svg-chart,svg-solar,table,tailwind,threejs,typescript,unocss,vite,vue,webpack,zustand"

MODE="dry"
if [[ "${1:-}" == "--go" ]];    then MODE="go";    fi
if [[ "${1:-}" == "--smoke" ]]; then MODE="smoke"; fi

echo "═══════════════════════════════════════════════════"
echo "  main-v3-ds4f — DeepSeek-V3.2 × 113 core C1 对 @ N=1"
echo "═══════════════════════════════════════════════════"
echo "  tag=$TAG  date=$DATE  model=$MODEL  N=$N"
echo "  mode=$MODE"

# ── pre-check ─────────────────────────────────────────
echo ""
echo "── [1/5] 磁盘 pre-check (113 run × ~300MB ≈ 34 GB)"
FREE_GB=$(df -g . | awk 'NR==2 {print $4}')
echo "  当前空闲: ${FREE_GB} GB  (建议 ≥ ${DISK_NEED_GB} GB)"
if (( FREE_GB < DISK_NEED_GB )); then
  echo "  ⚠️  空闲 < ${DISK_NEED_GB} GB，途中可能撞线；runner 会在 ${DISK_FLOOR_GB}GB 时 halt"
else
  echo "  ✓ OK"
fi

echo ""
echo "── [2/5] Playwright chromium 存在性"
if ls "$PW_DIR"/chromium* &>/dev/null 2>&1; then
  echo "  ✓ chromium 已安装"
elif [[ ! -f "$PW_CLI" ]]; then
  echo "  ✗ 找不到 playwright CLI: $PW_CLI"
  echo "    先跑 rush update"
  exit 1
else
  if [[ "$MODE" != "dry" ]]; then
    echo "  → 安装 chromium: node $PW_CLI install chromium"
    node "$PW_CLI" install chromium
  else
    echo "  [DRY] 会执行: node $PW_CLI install chromium"
  fi
fi

echo ""
echo "── [3/5] Pairs file 检查"
if [[ ! -f "$PAIRS" ]]; then
  echo "  ✗ 找不到 $PAIRS"
  exit 1
fi
N_PAIRS=$(python3 -c "import json; print(len(json.load(open('$PAIRS'))))")
echo "  ✓ $PAIRS 里有 $N_PAIRS 对"
if [[ "$N_PAIRS" != "113" ]]; then
  echo "  ⚠️  期望 113 对，实际 $N_PAIRS"
fi

echo ""
echo "── [4/5] Routing YAML 检查"
if [[ ! -f "$ROUTING" ]]; then
  echo "  ✗ 找不到 $ROUTING"
  exit 1
fi
echo "  ✓ $ROUTING"

# ── smoke 模式：只跑 1 对 (S01 × chart) ──
if [[ "$MODE" == "smoke" ]]; then
  echo ""
  echo "── [5/5] SMOKE mode —— 跑 S01×chart 一对，验证 deepseek-v4-flash C1 端到端"
  echo ""

  # 临时单对 pairs file
  SMOKE_PAIRS=$(mktemp -t main-v3-ds4f-smoke.XXXXXX.json)
  trap "rm -f '$SMOKE_PAIRS'" EXIT
  echo '[{"skill":"S01","project":"chart"}]' > "$SMOKE_PAIRS"

  python3 run-pilot-v2.py \
    --routing "$ROUTING" \
    --projects "chart" \
    --pairs-file "$SMOKE_PAIRS" \
    --tiers core \
    --tag "$TAG" \
    --date "$DATE" \
    --N 1 \
    --model "$MODEL"

  SMOKE_HASH="$DATE-$TAG-chart-C1-S01-n0"
  SMOKE_REPORT="apps/eval/report/eval-$SMOKE_HASH/Evaluation-$SMOKE_HASH.report.md"
  echo ""
  echo "── token & 报告检查"
  if [[ ! -f "$SMOKE_REPORT" ]]; then
    echo "  ✗ 报告没生成: $SMOKE_REPORT"
    exit 1
  fi
  OV_LINE=$(grep -E "^\| overview" "$SMOKE_REPORT" | head -1)
  echo "  报告 overview: $OV_LINE"
  IN_TOK=$(echo "$OV_LINE" | awk -F'|' '{print $6}' | tr -d ' ')
  OUT_TOK=$(echo "$OV_LINE" | awk -F'|' '{print $7}' | tr -d ' ')
  echo "  inputTokens=$IN_TOK  outputTokens=$OUT_TOK"
  if [[ "$IN_TOK" == "0" ]] && [[ "$OUT_TOK" == "0" ]]; then
    echo ""
    echo "  ✗ Token 仍为 0 —— 别开全量"
    exit 2
  fi
  echo ""
  echo "  ✓ smoke 通过。可以 ./run-main-v3-ds4f.sh --go 开全量。"
  exit 0
fi

# ── dry-run：打印计划 ──
echo ""
echo "── [5/5] 生成计划"
PLAN_TMP=$(mktemp -t main-v3-ds4f-plan.XXXXXX)
trap "rm -f '$PLAN_TMP'" EXIT
python3 run-pilot-v2.py \
  --routing "$ROUTING" \
  --projects "$PROJECTS" \
  --pairs-file "$PAIRS" \
  --tiers core \
  --tag "$TAG" \
  --date "$DATE" \
  --N "$N" \
  --model "$MODEL" \
  --dry-run > "$PLAN_TMP" 2>&1
head -80 "$PLAN_TMP"
echo ""
echo "  (plan 共 $(wc -l < "$PLAN_TMP" | tr -d ' ') 行, 只显示前 80 行)"

echo ""
if [[ "$MODE" == "dry" ]]; then
  echo "  [DRY] 会执行 $N_PAIRS 个 C1 run (约 38 小时 @ ~20min/run)"
  echo ""
  echo "建议顺序："
  echo "  1. ./run-main-v3-ds4f.sh --smoke   # 先跑 S01×chart 验证 deepseek 端到端 + token 管道"
  echo "  2. ./run-main-v3-ds4f.sh --go      # 开全量（建议 tmux 里跑）"
  echo ""
  echo "失败恢复：run-pilot-v2.py 默认 --skip-existing，挂了直接重跑同条命令断点续。"
  exit 0
fi

# ── 真跑 —— 磁盘 watchdog ──
echo "  执行: python3 run-pilot-v2.py --pairs-file $PAIRS --tag $TAG --date $DATE --N $N --model $MODEL"
echo "  日志: pilot-logs/${DATE}-${TAG}-*.log (每 run 一个) + stdout"
echo ""

(
  while true; do
    FREE=$(df -g . | awk 'NR==2 {print $4}')
    if (( FREE < DISK_FLOOR_GB )); then
      echo ""
      echo "🛑 [disk-watchdog] 空闲 ${FREE}GB < ${DISK_FLOOR_GB}GB，发信号停 main-v3-ds4f runner"
      pkill -f "run-pilot-v2.py.*--tag main-v3-ds4f" || true
      exit 1
    fi
    sleep 60
  done
) &
WATCHDOG_PID=$!
trap "kill $WATCHDOG_PID 2>/dev/null || true; rm -f '$PLAN_TMP'" EXIT

python3 run-pilot-v2.py \
  --routing "$ROUTING" \
  --projects "$PROJECTS" \
  --pairs-file "$PAIRS" \
  --tiers core \
  --tag "$TAG" \
  --date "$DATE" \
  --N "$N" \
  --model "$MODEL"

echo ""
echo "✓ main-v3-ds4f 完成。"
echo ""
DONE=$(ls -d apps/eval/report/eval-$DATE-$TAG-*-C1-*-n0 2>/dev/null | wc -l | tr -d ' ')
echo "  生成 C1 报告数: $DONE / $N_PAIRS (预期)"
echo ""
echo "下一步："
echo "  1. analyze_reports.py 重算 ΔP1/ΔP2，参考集 = baseline-v3-ds4f (DeepSeek C0)"
echo "  2. 同步到 4-model 横向对比（Sonnet main-v1+v2 / GPT-5 / Qwen 已就位的部分）"
echo "  3. 若要升 N=2，再起 tag=main-v4-ds4f"
