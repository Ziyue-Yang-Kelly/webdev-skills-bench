#!/usr/bin/env bash
# run-main-v1.sh
# Main 实验 v1：routing YAML 里 113 个 core-tier C1 对，减去 pilot-v1 已跑的 29 对，剩 84 对 @ N=1。
# 对集合由 main-v1-pairs.json 给出（源：Webdev Skills Bench论文/c1_gap_scan.json）。
# tag=main-v1，hash 不会和 baseline-v1 / pilot-v1 冲突。
# 磁盘底线 3GB — 低于则 runner 自动 halt。
#
# 用法:
#   ./run-main-v1.sh            # dry-run
#   ./run-main-v1.sh --go       # 真跑

set -euo pipefail
cd "$(dirname "$0")"

TAG="main-v1"
DATE="20260418"                      # 锁日期，与 baseline-v1 / pilot-v1 同一 session namespace
PAIRS="main-v1-pairs.json"           # 84 对 (skill, project)
ROUTING="$HOME/Desktop/Webdev Skills Bench论文/skills-project匹配/skill_project_routing.v2.yaml"
PW_DIR="$HOME/Library/Caches/ms-playwright"
PW_CLI="common/temp/node_modules/.pnpm/playwright@1.57.0/node_modules/playwright/cli.js"
DISK_FLOOR_GB=3                      # 低于此 runner 立即 halt

# 39 个在 pairs 清单里的 project（从 main-v1-pairs.json 聚合）
PROJECTS="bom,canvas,chart,color,dom,dom1,draw,esmodule,fastify,fastify-react,flex,float,grid,jotai,less,lowdb,mobx,nosql,nuxt,parcel,redux,sass,selector,sequelize,styled-components,stylus,survey,svelte,svg,svg-chart,svg-solar,table,tailwind,threejs,typescript,unocss,vite,webpack,zustand"

DRY=1
if [[ "${1:-}" == "--go" ]]; then DRY=0; fi

echo "── [1/4] 磁盘 pre-check (84 run × ~300MB ≈ 25 GB)"
FREE_GB=$(df -g . | awk 'NR==2 {print $4}')
echo "  当前空闲: ${FREE_GB} GB"
if (( FREE_GB < 25 )); then
  echo "  ⚠️  空闲 < 25 GB，可能跑不完；runner 会在 ${DISK_FLOOR_GB}GB 时 halt"
  echo "      建议先清 node_modules 缓存或 /tmp 再开跑"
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
echo "── [3/4] Pairs file 检查"
if [[ ! -f "$PAIRS" ]]; then
  echo "  ✗ 找不到 $PAIRS"
  echo "    从 Webdev Skills Bench论文/c1_gap_scan.json 导出，或重跑 scan_c1_gap.py"
  exit 1
fi
N_PAIRS=$(python3 -c "import json; print(len(json.load(open('$PAIRS'))))")
echo "  ✓ $PAIRS 里有 $N_PAIRS 对"

echo ""
echo "── [4/4] Routing YAML 检查"
if [[ ! -f "$ROUTING" ]]; then
  echo "  ✗ 找不到 $ROUTING"
  exit 1
fi
echo "  ✓ $ROUTING"

echo ""
echo "── 生成计划 (dry-run)"
# 写到 tempfile 再 head，避免 `| head` 关管道引发 Python BrokenPipeError +
# set -euo pipefail 把整个脚本干掉（老版本在这里会偶发挂，根本没进 --go 真跑）
PLAN_TMP=$(mktemp -t main-v1-plan.XXXXXX)
trap "rm -f '$PLAN_TMP'" EXIT
python3 run-pilot-v2.py \
  --routing "$ROUTING" \
  --projects "$PROJECTS" \
  --pairs-file "$PAIRS" \
  --tiers core \
  --tag "$TAG" \
  --date "$DATE" \
  --N 1 \
  --dry-run > "$PLAN_TMP" 2>&1
head -80 "$PLAN_TMP"
echo ""
echo "  (plan 共 $(wc -l < "$PLAN_TMP" | tr -d ' ') 行, 只显示前 80 行)"

echo ""
if [[ $DRY -eq 1 ]]; then
  echo "  [DRY] 会执行 $N_PAIRS 个 C1 run (约 29 小时 @ ~20min/run)"
  echo ""
  echo "确认无误后:  ./run-main-v1.sh --go"
  exit 0
fi

# 真跑 — 包一层 disk-floor watchdog
echo "  执行: python3 run-pilot-v2.py --projects <39> --pairs-file $PAIRS --tiers core --tag $TAG --date $DATE --N 1"
echo "  日志实时打到 stdout，也保存到 pilot-logs/${TAG}-*.log"
echo ""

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
  --routing "$ROUTING" \
  --projects "$PROJECTS" \
  --pairs-file "$PAIRS" \
  --tiers core \
  --tag "$TAG" \
  --date "$DATE" \
  --N 1

echo ""
echo "✓ main-v1 完成。报告在 apps/eval/report/claude-sonnet-4-20250514/eval-$DATE-$TAG-*/"
