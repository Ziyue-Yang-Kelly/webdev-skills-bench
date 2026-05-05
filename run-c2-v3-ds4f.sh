#!/usr/bin/env bash
# run-c2-v3-ds4f.sh
# DeepSeek-V4-flash C2（length-matched irrelevant skill）实验。
# 复用 c2-v1-pairs.json（113 对，与 Sonnet C2 同一对集合 → 跨模型可比）。
# 串行单线程 — 与 main-v3-ds4f / 其他 ds4f runner 不可并发（共用同一个 deepseek API key）。
#
# tag=c2-v3-ds4f  date=20260501  N=1
#   → hash = 20260501-c2-v3-ds4f-<proj>-C2-<Sxx>-n0
#   不会与 Sonnet c2-v1 / DeepSeek main-v3-ds4f / baseline-v3-ds4f 撞 hash。
#
# 用法：
#   ./run-c2-v3-ds4f.sh           # dry-run 看计划
#   ./run-c2-v3-ds4f.sh --smoke   # 单条 vite × C2 smoke（验证 deepseek 端到端 + token）
#   ./run-c2-v3-ds4f.sh --go      # 真跑 113 对（约 38 小时）

set -euo pipefail
cd "$(dirname "$0")"

TAG="c2-v3-ds4f"
DATE="20260501"
PAIRS="c2-v1-pairs.json"
MODEL="deepseek-v4-flash"
N=1
PW_DIR="$HOME/Library/Caches/ms-playwright"
PW_CLI="common/temp/node_modules/.pnpm/playwright@1.57.0/node_modules/playwright/cli.js"
DISK_FLOOR_GB=3
DISK_NEED_GB=36                       # 113 × ~300MB ≈ 34GB + 余量

MODE="dry"
case "${1:-}" in
  --go)    MODE="go" ;;
  --smoke) MODE="smoke" ;;
  "")      MODE="dry" ;;
  *)       echo "未知参数: $1"; exit 2 ;;
esac

echo "═══════════════════════════════════════════════════"
echo "  C2-v3-ds4f — DeepSeek-V4-flash × Length-matched Irrelevant Skill"
echo "═══════════════════════════════════════════════════"
echo "  tag=$TAG  date=$DATE  model=$MODEL  N=$N  mode=$MODE"
echo ""

# ── [1/5] Pairs file
if [[ ! -f "$PAIRS" ]]; then
  echo "  ✗ 找不到 $PAIRS"
  exit 1
fi
N_PAIRS=$(python3 -c "import json; print(len(json.load(open('$PAIRS'))))")
echo "── [1/5] $PAIRS 里有 $N_PAIRS 对（期望 113）"
[[ "$N_PAIRS" == "113" ]] || { echo "  ⚠️  数量不对，停下检查"; exit 1; }

# ── [2/5] 磁盘
FREE_GB=$(df -g . | awk 'NR==2 {print $4}')
echo "── [2/5] 磁盘空闲: ${FREE_GB} GB  (建议 ≥ ${DISK_NEED_GB} GB)"
if (( FREE_GB < DISK_NEED_GB )); then
  echo "  ⚠️  低于阈值，watchdog 会在 ${DISK_FLOOR_GB}GB 时自动 halt"
fi

# ── [3/5] Playwright chromium
echo "── [3/5] Playwright chromium"
if ls "$PW_DIR"/chromium* &>/dev/null 2>&1; then
  echo "  ✓ 已安装"
elif [[ -f "$PW_CLI" ]]; then
  if [[ "$MODE" == "go" || "$MODE" == "smoke" ]]; then
    echo "  → 安装 chromium"
    node "$PW_CLI" install chromium
  fi
else
  echo "  ⚠️  找不到 playwright CLI；先 rush update"
fi

# ── [4/5] 并发 runner 检查 — DeepSeek 共用 API key 必须串行
echo "── [4/5] 检查并发 runner（DeepSeek 共用 API key，必须串行）"
RUNNING=$(pgrep -f "run-(pilot|main|baseline|c2)-v.*\.(py|sh)" 2>/dev/null | wc -l | tr -d ' ' || echo 0)
if [[ "$RUNNING" -gt 0 ]]; then
  echo "  ⚠️  发现 $RUNNING 个 runner 进程在跑："
  pgrep -fl "run-(pilot|main|baseline|c2)-v.*\.(py|sh)" 2>/dev/null | head -5 || true
  echo "      DeepSeek API key 共享 → 并发会被限速拖慢 2-3×"
  if [[ "$MODE" == "go" || "$MODE" == "smoke" ]]; then
    echo "  → 等当前 runner 跑完再开；要强制绕过请手动 kill 上面的进程"
    exit 3
  fi
fi
echo "  ✓ 没有冲突 runner"

# ── [5/5] 计划摘要 + 执行
echo "── [5/5] 计划"
PLAN_TMP=$(mktemp -t c2-v3-ds4f-plan.XXXXXX)
trap "rm -f '$PLAN_TMP'" EXIT
python3 run-c2-v1.py --pairs "$PAIRS" --date "$DATE" --tag "$TAG" --model "$MODEL" --N "$N" --dry-run > "$PLAN_TMP" 2>&1
head -60 "$PLAN_TMP"
echo "  ... (plan 共 $(wc -l < "$PLAN_TMP" | tr -d ' ') 行)"

echo ""
case "$MODE" in
  dry)
    echo "  [DRY] 会跑 $N_PAIRS 对 C2 @ N=1（约 38 小时）"
    echo ""
    echo "确认无误后："
    echo "  ./run-c2-v3-ds4f.sh --smoke    # 先单条 smoke（vite × C2）"
    echo "  ./run-c2-v3-ds4f.sh --go       # 全量"
    echo ""
    echo "建议 tmux：tmux new -s c2v3ds4f; ./run-c2-v3-ds4f.sh --go"
    exit 0 ;;
  smoke)
    echo "  [SMOKE] 单条 smoke：vite × C2"
    echo ""
    python3 run-c2-v1.py --pairs "$PAIRS" --date "$DATE" --tag "${TAG}-smoke" --model "$MODEL" --N 1 --projects vite
    echo ""
    echo "✓ smoke 完成。检查："
    echo "  1) report.md 在 apps/eval/report/eval-${DATE}-${TAG}-smoke-vite-C2-*/"
    echo "  2) overview 行里的 inputTokens / outputTokens 都 > 0"
    echo "     grep \"^| overview\" apps/eval/report/eval-${DATE}-${TAG}-smoke-vite-C2-*/Evaluation-*.report.md"
    echo "  3) 若一切 OK，再跑 ./run-c2-v3-ds4f.sh --go"
    exit 0 ;;
  go)
    echo "  [GO] 真跑 $N_PAIRS 对 C2"
    ;;
esac

# 磁盘 watchdog
(
  while true; do
    FREE=$(df -g . | awk 'NR==2 {print $4}')
    if (( FREE < DISK_FLOOR_GB )); then
      echo ""
      echo "🛑 [disk-watchdog] 空闲 ${FREE}GB < ${DISK_FLOOR_GB}GB，发信号停 c2-v3-ds4f runner"
      pkill -f "run-c2-v1.py.*--tag $TAG" || true
      exit 1
    fi
    sleep 60
  done
) &
WATCHDOG_PID=$!
trap "kill $WATCHDOG_PID 2>/dev/null || true; rm -f '$PLAN_TMP'" EXIT

python3 run-c2-v1.py --pairs "$PAIRS" --date "$DATE" --tag "$TAG" --model "$MODEL" --N "$N"

echo ""
DONE=$(ls -d apps/eval/report/eval-${DATE}-${TAG}-*-C2-*-n0 2>/dev/null | wc -l | tr -d ' ')
echo "  生成 C2 报告数: $DONE / $N_PAIRS （预期）"
echo ""
echo "下一步："
echo "  1. 检查报告完整性（run-results-${DATE}-${TAG}.json）"
echo "  2. 跨模型 C2 对比：Sonnet c2-v1 vs DeepSeek c2-v3-ds4f"
echo "  3. 三方 C0/C1/C2 表格升级 (analyze_reports.py 加 model 维度)"
