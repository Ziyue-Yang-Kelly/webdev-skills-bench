#!/usr/bin/env bash
# run-c2-v1.sh
# C2（length-matched irrelevant skill）实验 v1：113 对 × N=1 = 113 个 run。
# 由 c2-v1-pairs.json 驱动，hash = 20260424-c2-v1-<proj>-C2-<Sxx>-n0
# 与 main-v2 / baseline-v2 / pilot-v1 / main-v1 都不会撞 hash（tag 不同）。
#
# 串行单线程运行 — 吸取 main-v2+baseline-v2 并跑挨揍的教训（rate-limit 拖到 2.5h/run）。
# 预计 ≈ 38 小时（113 × ~20min/run），建议 tmux + 整夜跑。
#
# 用法：
#   ./run-c2-v1.sh                # dry-run 看计划
#   ./run-c2-v1.sh --go           # 真跑
#   ./run-c2-v1.sh --smoke        # 单条 smoke test（vite × C2-S03，验证 token 非零）

set -euo pipefail
cd "$(dirname "$0")"

TAG="c2-v1"
DATE="20260424"
PAIRS="c2-v1-pairs.json"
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
echo "  C2 — Length-matched Irrelevant Skill（C0+C1 之外的对照）"
echo "═══════════════════════════════════════════════════"
echo "  tag=$TAG  date=$DATE  N=1  mode=$MODE"
echo ""

# ── [1/5] Pairs file
if [[ ! -f "$PAIRS" ]]; then
  echo "  ✗ 找不到 $PAIRS"
  echo "    需要先把 c2-v1-pairs.json 拷进 web-bench 根目录"
  exit 1
fi
N_PAIRS=$(python3 -c "import json; print(len(json.load(open('$PAIRS'))))")
echo "── [1/5] $PAIRS 里有 $N_PAIRS 对 (期望 113)"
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

# ── [4/5] 当前 main-v2 / baseline-v2 是否还在跑（防并发）
echo "── [4/5] 检查并发 runner"
RUNNING=$(pgrep -f "run-(pilot|main|baseline|c2)-v.*\.(py|sh)" | wc -l | tr -d ' ' || echo 0)
if [[ "$RUNNING" -gt 0 && "$MODE" != "dry" ]]; then
  echo "  ⚠️  发现 $RUNNING 个其他 runner 进程在跑；C2 串行原则建议先 wait"
  echo "      要绕过，按 Ctrl-C 看一眼，然后重新 ./run-c2-v1.sh --go --force（暂未实现，请手动 kill）"
  if [[ "$MODE" == "go" ]]; then exit 3; fi
fi
echo "  ✓ 没有冲突 runner"

# ── [5/5] 计划摘要 + 执行
echo "── [5/5] 计划"
PLAN_TMP=$(mktemp -t c2-v1-plan.XXXXXX)
trap "rm -f '$PLAN_TMP'" EXIT
python3 run-c2-v1.py --pairs "$PAIRS" --date "$DATE" --tag "$TAG" --N 1 --dry-run > "$PLAN_TMP" 2>&1
head -60 "$PLAN_TMP"
echo "  ... (plan 共 $(wc -l < "$PLAN_TMP" | tr -d ' ') 行)"

echo ""
case "$MODE" in
  dry)
    echo "  [DRY] 会跑 $N_PAIRS 对 C2 @ N=1 (≈ 38 小时)"
    echo ""
    echo "确认无误后："
    echo "  ./run-c2-v1.sh --smoke    # 先单条 smoke (vite × C2-S03)"
    echo "  ./run-c2-v1.sh --go       # 全量"
    echo ""
    echo "建议 tmux：tmux new -s c2v1; ./run-c2-v1.sh --go"
    exit 0 ;;
  smoke)
    echo "  [SMOKE] 单条 smoke：vite × C2 (target=S29)"
    echo ""
    python3 run-c2-v1.py --pairs "$PAIRS" --date "$DATE" --tag "${TAG}-smoke" --N 1 --projects vite
    echo ""
    echo "✓ smoke 完成。检查："
    echo "  1) report.md 在 apps/eval/report/claude-sonnet-4-20250514/eval-${DATE}-${TAG}-smoke-vite-C2-*/"
    echo "  2) overview.json 里的 inputTokens/outputTokens 都 > 0 (排除 baseline-v1 的 0-token bug 重演)"
    echo "  3) 若一切 OK，再跑 ./run-c2-v1.sh --go"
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
      echo "🛑 [disk-watchdog] 空闲 ${FREE}GB < ${DISK_FLOOR_GB}GB，发信号停 c2-v1 runner"
      pkill -f "run-c2-v1.py" || true
      exit 1
    fi
    sleep 60
  done
) &
WATCHDOG_PID=$!
trap "kill $WATCHDOG_PID 2>/dev/null || true; rm -f '$PLAN_TMP'" EXIT

python3 run-c2-v1.py --pairs "$PAIRS" --date "$DATE" --tag "$TAG" --N 1

echo ""
DONE=$(ls -d apps/eval/report/*/eval-${DATE}-${TAG}-*-C2-*-n0 2>/dev/null | wc -l | tr -d ' ')
echo "  生成 C2 报告数: $DONE / $N_PAIRS (预期)"
echo ""
echo "下一步："
echo "  1. 检查报告完整性（target_bytes/c2_bytes 都记在 run-results-${DATE}-${TAG}.json）"
echo "  2. 如要 N=2，再起一轮 tag=c2-v2 / date=20260427"
echo "  3. 升级 analyze_reports.py 加入 C2 维度，与 C0/C1 一起 ΔP1/ΔP2 三方对比"
