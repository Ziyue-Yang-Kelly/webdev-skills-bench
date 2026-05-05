#!/usr/bin/env bash
# run-main-v3-qwen.sh
# Qwen3-Coder-30B-A3B (qwen3-coder-flash @ Aliyun 百炼) C1 实验:
# 113 个 core-tier (skill, project) 对 @ N=1。
# 接续 baseline-v3-qwen(50 项目 × N=2 C0)。
# 对集合复用 main-v2-pairs.json(113 对,与 Sonnet main-v2 / DeepSeek main-v3-ds4f
# 同一份对清单 → 跨模型完全可比)。
#
# tag=main-v3-qwen  date=20260501  N=1
#   → hash = 20260501-main-v3-qwen-<proj>-C1-<Sxx>-n0
#   不会与 baseline-v3-qwen / Sonnet / DeepSeek / 任何 c2 tag 撞 hash。
#
# 重要:
#   * 与任何其他 runner 不可同机并发(apps/eval/src/config.json5 单文件竞态);
#     第 5 步会自动拦截。
#   * 需要 ALIYUN_API_KEY 环境变量。
#
# 用法:
#   ./run-main-v3-qwen.sh                # dry-run 看计划
#   ./run-main-v3-qwen.sh --smoke        # 单跑 1 对 (S01×chart) 验证 qwen 端到端
#   ./run-main-v3-qwen.sh --go           # 真跑 113 对 @ N=1(约 38 小时)

set -euo pipefail
cd "$(dirname "$0")"

TAG="main-v3-qwen"
DATE="20260501"
PAIRS="main-v2-pairs.json"            # 113 对,与 Sonnet/DeepSeek 完全可比
MODEL="qwen3-coder-30b"
N=1
ROUTING="$HOME/Desktop/Webdev Skills Bench论文/skills-project匹配/skill_project_routing.v2.yaml"
PW_DIR="$HOME/Library/Caches/ms-playwright"
PW_CLI="common/temp/node_modules/.pnpm/playwright@1.57.0/node_modules/playwright/cli.js"
DISK_FLOOR_GB=3
DISK_NEED_GB=40                       # 113 × ~300MB ≈ 34GB + 余量

# 46 个 project(与 Sonnet main-v2 / DeepSeek main-v3-ds4f 一致)
PROJECTS="angular,bom,canvas,chart,color,dom,dom1,draw,esmodule,expressjs,fastify,fastify-react,flex,float,form,grid,jotai,less,lowdb,mobx,nextjs,nosql,nuxt,parcel,prisma,react,redux,sass,selector,sequelize,styled-components,stylus,survey,svelte,svg,svg-chart,svg-solar,table,tailwind,threejs,typescript,unocss,vite,vue,webpack,zustand"

MODE="dry"
case "${1:-}" in
  --go)    MODE="go" ;;
  --smoke) MODE="smoke" ;;
  "")      MODE="dry" ;;
  *)       echo "未知参数: $1"; exit 2 ;;
esac

echo "═══════════════════════════════════════════════════"
echo "  main-v3-qwen — Qwen3-Coder-30B-A3B × 113 core C1 对 @ N=1"
echo "═══════════════════════════════════════════════════"
echo "  tag=$TAG  date=$DATE  model=$MODEL  N=$N  mode=$MODE"
echo ""

# ── [1/6] ALIYUN_API_KEY 检查
echo "── [1/6] ALIYUN_API_KEY"
if [[ -z "${ALIYUN_API_KEY:-}" ]]; then
  echo "  ✗ 环境变量 ALIYUN_API_KEY 没设"
  echo "    去 https://bailian.console.aliyun.com/?tab=model#/api-key 创建,然后:"
  echo "      export ALIYUN_API_KEY=\"sk-...\""
  exit 1
fi
KEY_PREFIX="${ALIYUN_API_KEY:0:6}"
echo "  ✓ ALIYUN_API_KEY 已设 (prefix=${KEY_PREFIX}…)"

# ── [2/6] model.json 注册检查
echo "── [2/6] model.json 是否注册了 $MODEL"
if ! grep -q "\"title\": \"$MODEL\"" apps/eval/src/model.json; then
  echo "  ✗ model.json 里没找到 title=\"$MODEL\""
  exit 1
fi
echo "  ✓ 已注册 (provider=aliyun, model=qwen3-coder-flash)"

# ── [3/6] Pairs file
if [[ ! -f "$PAIRS" ]]; then
  echo "  ✗ 找不到 $PAIRS"
  exit 1
fi
N_PAIRS=$(python3 -c "import json; print(len(json.load(open('$PAIRS'))))")
echo "── [3/6] $PAIRS 里有 $N_PAIRS 对(期望 113)"
[[ "$N_PAIRS" == "113" ]] || { echo "  ⚠️  数量不对,停下检查"; exit 1; }

# ── [4/6] 磁盘 + Playwright
FREE_GB=$(df -g . | awk 'NR==2 {print $4}')
echo "── [4/6] 磁盘空闲: ${FREE_GB} GB  (建议 ≥ ${DISK_NEED_GB} GB)"
if (( FREE_GB < DISK_NEED_GB )) && [[ "$MODE" == "go" ]]; then
  echo "  ⚠️  低于阈值,watchdog 会在 ${DISK_FLOOR_GB}GB 时自动 halt"
fi
if ls "$PW_DIR"/chromium* &>/dev/null 2>&1; then
  echo "  ✓ Playwright chromium 已安装"
elif [[ -f "$PW_CLI" ]]; then
  if [[ "$MODE" == "go" || "$MODE" == "smoke" ]]; then
    echo "  → 安装 chromium"; node "$PW_CLI" install chromium
  fi
else
  echo "  ⚠️  找不到 playwright CLI;先 rush update"
fi

# ── [5/6] 并发 runner 拦截 (config.json5 单文件,必须串行)
echo "── [5/6] 检查并发 runner"
RUNNING=$(pgrep -f "run-(pilot|main|baseline|c2)-v.*\.(py|sh)" 2>/dev/null | wc -l | tr -d ' ' || echo 0)
if [[ "$RUNNING" -gt 0 ]]; then
  echo "  ⚠️  发现 $RUNNING 个 runner 进程在跑:"
  pgrep -fl "run-(pilot|main|baseline|c2)-v.*\.(py|sh)" 2>/dev/null | head -5 || true
  echo "      apps/eval/src/config.json5 单文件 → 并发会污染结果"
  if [[ "$MODE" == "go" || "$MODE" == "smoke" ]]; then
    echo "  → 等当前 runner 跑完再开"
    exit 3
  fi
fi
echo "  ✓ 没有冲突 runner"

# ── [6/6] 计划摘要 + 执行
echo "── [6/6] 计划"
case "$MODE" in
  smoke)
    echo "  [SMOKE] 单条:S01×chart 一对,验证 qwen C1 端到端 + token"
    echo ""
    SMOKE_PAIRS=$(mktemp -t main-v3-qwen-smoke.XXXXXX.json)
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
    echo "── Token 检查"
    if [[ ! -f "$SMOKE_REPORT" ]]; then
      echo "  ✗ 报告没生成: $SMOKE_REPORT"; exit 1
    fi
    OV_LINE=$(grep -E "^\| overview" "$SMOKE_REPORT" | head -1)
    echo "  报告 overview: $OV_LINE"
    IN_TOK=$(echo "$OV_LINE" | awk -F'|' '{print $6}' | tr -d ' ')
    OUT_TOK=$(echo "$OV_LINE" | awk -F'|' '{print $7}' | tr -d ' ')
    echo "  inputTokens=$IN_TOK  outputTokens=$OUT_TOK"
    if [[ "$IN_TOK" == "0" ]] && [[ "$OUT_TOK" == "0" ]]; then
      echo "  ✗ Token 仍为 0 —— 别开全量"; exit 2
    fi
    echo "  ✓ smoke 通过。可以 ./run-main-v3-qwen.sh --go 开全量。"
    exit 0
    ;;
  dry)
    PLAN_TMP=$(mktemp -t main-v3-qwen-plan.XXXXXX)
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
    echo "  (plan 共 $(wc -l < "$PLAN_TMP" | tr -d ' ') 行)"
    echo ""
    echo "  [DRY] 会执行 $N_PAIRS 个 C1 run(约 38 小时)"
    echo ""
    echo "建议顺序:"
    echo "  1. 先 ./run-baseline-v3-qwen.sh --go 跑完 C0 (33h)"
    echo "  2. ./run-main-v3-qwen.sh --smoke   # S01×chart smoke"
    echo "  3. ./run-main-v3-qwen.sh --go      # 全量 (tmux 整夜跑)"
    echo ""
    echo "中途挂了重跑同条命令,run-pilot-v2.py --skip-existing 默认开。"
    exit 0
    ;;
  go)
    echo "  [GO] 真跑 $N_PAIRS 对 C1"
    ;;
esac

# 磁盘 watchdog
(
  while true; do
    FREE=$(df -g . | awk 'NR==2 {print $4}')
    if (( FREE < DISK_FLOOR_GB )); then
      echo "🛑 [disk-watchdog] 空闲 ${FREE}GB < ${DISK_FLOOR_GB}GB,发信号停 main-v3-qwen runner"
      pkill -f "run-pilot-v2.py.*--tag $TAG" || true
      exit 1
    fi
    sleep 60
  done
) &
WATCHDOG_PID=$!
trap "kill $WATCHDOG_PID 2>/dev/null || true" EXIT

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
echo "✓ main-v3-qwen 完成。"
DONE=$(ls -d apps/eval/report/eval-$DATE-$TAG-*-C1-*-n0 2>/dev/null | wc -l | tr -d ' ')
echo "  生成 C1 报告数: $DONE / $N_PAIRS (预期)"
echo ""
echo "下一步:"
echo "  1. 检查 113 份 token 都非零"
echo "  2. C2:./run-c2-v3-qwen.sh(还没写,等 C1 完了再说)"
echo "  3. 4 模型 panel 数据齐:Sonnet / GPT-5 / DeepSeek / Qwen — 跨模型 §8 数据完整"
