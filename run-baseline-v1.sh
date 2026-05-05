#!/usr/bin/env bash
# run-baseline-v1.sh
# 跑 Web-Bench routing YAML 覆盖的 50 项目里、pilot-v1 还没跑过的 38 个 C0 基线。
# 不删任何现有数据。用 --date 20260418 锁住日期（跨天也不会生成新 hash）。
# 磁盘底线 3GB — 低于则 runner 自动 halt（不会写满盘）。
#
# 用法:
#   ./run-baseline-v1.sh            # dry-run
#   ./run-baseline-v1.sh --go       # 真跑

set -euo pipefail
cd "$(dirname "$0")"

TAG="baseline-v1"
DATE="20260418"                      # 锁日期，与 pilot-v1 同一 session namespace
PW_DIR="$HOME/Library/Caches/ms-playwright"
PW_CLI="common/temp/node_modules/.pnpm/playwright@1.57.0/node_modules/playwright/cli.js"
DISK_FLOOR_GB=3                      # 低于此数量立即停

# 38 个 pilot-v1 没跑的、在 routing YAML 里的项目
NEW_PROJECTS="bom,calculator,calculator-files,chart,color,dom,dom1,draw,esmodule,expression-editor,fastify,fastify-react,float,grid,jotai,less,lowdb,mobx,nosql,nuxt,parcel,pull-loading,sass,selector,sequelize,styled-components,stylus,survey,svelte,svg,svg-chart,svg-solar,table,threejs,typescript,unocss,webpack,zustand"

DRY=1
if [[ "${1:-}" == "--go" ]]; then DRY=0; fi

echo "── [1/4] 磁盘 pre-check (需要 ≥ 15 GB 空闲才稳妥启动)"
FREE_GB=$(df -g . | awk 'NR==2 {print $4}')
echo "  当前空闲: ${FREE_GB} GB"
if (( FREE_GB < 15 )); then
  echo "  ⚠️  空闲 < 15 GB，38 个 run 平均 300MB 可能不够；继续但 runner 会在 ${DISK_FLOOR_GB}GB 时 halt"
else
  echo "  ✓ OK"
fi

echo ""
echo "── [2/4] Playwright chromium 存在性 pre-check"
if ls "$PW_DIR"/chromium* &>/dev/null 2>&1; then
  echo "  ✓ chromium 已安装"
elif [[ ! -f "$PW_CLI" ]]; then
  echo "  ✗ 找不到 playwright CLI: $PW_CLI"
  echo "    先跑 rush update"
  exit 1
else
  if [[ $DRY -eq 0 ]]; then
    echo "  → 安装 chromium: node $PW_CLI install chromium"
    node "$PW_CLI" install chromium
  else
    echo "  [DRY] 会执行: node $PW_CLI install chromium"
  fi
fi

echo ""
echo "── [3/4] 生成计划 (dry-run)"
echo "  projects (38): $NEW_PROJECTS"
echo ""
# 写到 tempfile 再 head，避免 `| head` 关管道引发 Python BrokenPipeError +
# set -euo pipefail 把整个脚本干掉
PLAN_TMP=$(mktemp -t baseline-v1-plan.XXXXXX)
trap "rm -f '$PLAN_TMP'" EXIT
python3 run-pilot-v2.py \
  --projects "$NEW_PROJECTS" \
  --only-vanilla \
  --tag "$TAG" \
  --date "$DATE" \
  --N 1 \
  --dry-run > "$PLAN_TMP" 2>&1
head -60 "$PLAN_TMP"
echo ""
echo "  (plan 共 $(wc -l < "$PLAN_TMP" | tr -d ' ') 行, 只显示前 60 行)"

echo ""
echo "── [4/4] 执行"
if [[ $DRY -eq 1 ]]; then
  echo "  [DRY] 会执行 38 个 C0 run (约 13 小时)"
  echo ""
  echo "确认无误后:  ./run-baseline-v1.sh --go"
  exit 0
fi

# 真跑 — 包一层 disk-floor watchdog
echo "  执行: python3 run-pilot-v2.py --projects <38> --only-vanilla --tag $TAG --date $DATE --N 1"
echo "  日志会实时打到 stdout，也会保存到 pilot-logs/$TAG-{hash}.log"
echo ""

# 后台监控磁盘，主进程在 foreground 跑 runner
(
  while true; do
    FREE=$(df -g . | awk 'NR==2 {print $4}')
    if (( FREE < DISK_FLOOR_GB )); then
      echo ""
      echo "🛑 [disk-watchdog] 空闲 ${FREE}GB < ${DISK_FLOOR_GB}GB，发信号停 runner"
      pkill -f "run-pilot-v2.py" || true
      exit 1
    fi
    sleep 60
  done
) &
WATCHDOG_PID=$!
trap "kill $WATCHDOG_PID 2>/dev/null || true; rm -f '$PLAN_TMP'" EXIT

python3 run-pilot-v2.py \
  --projects "$NEW_PROJECTS" \
  --only-vanilla \
  --tag "$TAG" \
  --date "$DATE" \
  --N 1

echo ""
echo "✓ baseline-v1 完成。报告在 apps/eval/report/claude-sonnet-4-20250514/eval-$DATE-$TAG-*/"
