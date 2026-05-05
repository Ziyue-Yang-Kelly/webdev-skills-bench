#!/usr/bin/env bash
# run-main-v2.sh
# C1 实验 v2：core-tier 的 113 对 C1 再跑一次（增量 N=1 → 总 N=2）。
# 对集合由 main-v2-pairs.json 给出（= main-v1 的 84 对 + pilot-v1 的 29 对 core）。
# tag=main-v2, date=20260420, N=1 → hash = 20260420-main-v2-<proj>-C1-<Sxx>-n0
# 和 main-v1 (20260418-main-v1-*) / pilot-v1 (20260418-pilot-v1-*) 不会碰撞。
#
# ⚠️ 并行 baseline-v2 的风险须知
#   - baseline-v2 还在跑（~73/100），用的同一个 ANTHROPIC API key。
#     两个 bench-agent 同时发请求 → 可能 429 / rate-limit 排队。
#     bench-agent 本身是单任务串行（一次一个 Anthropic call），但 baseline-v2
#     + main-v2 两条独立 Python runner 会造成 2x QPS。如果看到日志里 Request
#     时间异常拉长，说明在排队，但不会错；只是慢。
#   - 磁盘：Lexar USB 被两个 Playwright 同时写。磁盘 watchdog 底线 3GB。
#     本次预计新增 ~34GB（113 × ~300MB），叠加 baseline-v2 剩余 ~8GB，
#     需要至少 42GB 空闲开跑。先 `df -g .` 确认。
#   - 日志互不干扰：pilot-logs/20260420-main-v2-*.log 按 hash 分文件。
#   - 报告目录互不干扰：tag 不同。
#
# 用法:
#   ./run-main-v2.sh                    # dry-run 看计划
#   ./run-main-v2.sh --go               # 真跑 113 对 C1 @ N=1（≈ 38 小时）

set -euo pipefail
cd "$(dirname "$0")"

TAG="main-v2"
DATE="20260420"                       # 今天
PAIRS="main-v2-pairs.json"            # 113 对 (skill, project)
ROUTING="$HOME/Desktop/Webdev Skills Bench论文/skills-project匹配/skill_project_routing.v2.yaml"
PW_DIR="$HOME/Library/Caches/ms-playwright"
PW_CLI="common/temp/node_modules/.pnpm/playwright@1.57.0/node_modules/playwright/cli.js"
DISK_FLOOR_GB=3
DISK_NEED_GB=42                       # main-v2 ~34GB + baseline-v2 剩余 ~8GB

# 46 个在 pairs 清单里的 project（从 main-v2-pairs.json 聚合）
PROJECTS="angular,bom,canvas,chart,color,dom,dom1,draw,esmodule,expressjs,fastify,fastify-react,flex,float,form,grid,jotai,less,lowdb,mobx,nextjs,nosql,nuxt,parcel,prisma,react,redux,sass,selector,sequelize,styled-components,stylus,survey,svelte,svg,svg-chart,svg-solar,table,tailwind,threejs,typescript,unocss,vite,vue,webpack,zustand"

DRY=1
if [[ "${1:-}" == "--go" ]]; then DRY=0; fi

echo "═══════════════════════════════════════════════════"
echo "  main-v2 — 113 core C1 对，N=1 增量（→ 总 N=2）"
echo "═══════════════════════════════════════════════════"
echo "  tag=$TAG  date=$DATE  N=1  dry=$DRY"
echo ""

echo "── [1/5] 磁盘 pre-check (113 run × ~300MB ≈ 34 GB + baseline-v2 余量 ~8GB)"
FREE_GB=$(df -g . | awk 'NR==2 {print $4}')
echo "  当前空闲: ${FREE_GB} GB  (建议 ≥ ${DISK_NEED_GB} GB)"
if (( FREE_GB < DISK_NEED_GB )); then
  echo "  ⚠️  空闲 < ${DISK_NEED_GB} GB，main-v2 + baseline-v2 并跑可能撞线"
  echo "      runner 会在 ${DISK_FLOOR_GB}GB 时自动 halt；空出点再开"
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
  if [[ $DRY -eq 0 ]]; then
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
  echo "    需要先把 main-v1-pairs.json + pilot-v1 覆盖的 29 对合并生成 $PAIRS"
  exit 1
fi
N_PAIRS=$(python3 -c "import json; print(len(json.load(open('$PAIRS'))))")
echo "  ✓ $PAIRS 里有 $N_PAIRS 对"
if [[ "$N_PAIRS" != "113" ]]; then
  echo "  ⚠️  期望 113 对，实际 $N_PAIRS —— 确认 main-v2-pairs.json 是 main-v1 + pilot-v1 的并集"
fi

echo ""
echo "── [4/5] Routing YAML 检查"
if [[ ! -f "$ROUTING" ]]; then
  echo "  ✗ 找不到 $ROUTING"
  exit 1
fi
echo "  ✓ $ROUTING"

echo ""
echo "── [5/5] 生成计划"
# 写到 tempfile 再 head，避免 `| head` 关管道引发 Python BrokenPipeError +
# set -euo pipefail 把整个脚本干掉（上一版这里就是因为这个 bug 根本没到真跑）
PLAN_TMP=$(mktemp -t main-v2-plan.XXXXXX)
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
  echo "  [DRY] 会执行 $N_PAIRS 个 C1 run (约 38 小时 @ ~20min/run)"
  echo ""
  echo "确认无误后:  ./run-main-v2.sh --go"
  echo ""
  echo "⚠️  建议在 tmux 里跑，而且 baseline-v2 同窗口不同 pane：两个独立 Python"
  echo "    runner 共享 API key，会互相竞争 rate-limit，但 hash/报告目录/日志都分开，"
  echo "    不会串数据。中途挂了可以同一条命令重跑（skip-existing 默认开启）。"
  exit 0
fi

# 真跑 — 磁盘 watchdog
echo "  执行: python3 run-pilot-v2.py --projects <46> --pairs-file $PAIRS --tiers core --tag $TAG --date $DATE --N 1"
echo "  日志: pilot-logs/${DATE}-${TAG}-*.log (每 run 一个)"
echo ""

(
  while true; do
    FREE=$(df -g . | awk 'NR==2 {print $4}')
    if (( FREE < DISK_FLOOR_GB )); then
      echo ""
      echo "🛑 [disk-watchdog] 空闲 ${FREE}GB < ${DISK_FLOOR_GB}GB，发信号停 main-v2 runner"
      # 只杀本 runner，不影响 baseline-v2
      pkill -f "run-pilot-v2.py.*--tag main-v2" || true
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
echo "✓ main-v2 完成。"
echo ""
DONE=$(ls -d apps/eval/report/eval-$DATE-$TAG-*-C1-*-n0 2>/dev/null | wc -l | tr -d ' ')
echo "  生成 C1 报告数: $DONE / $N_PAIRS (预期)"
echo ""
echo "下一步："
echo "  1. 等 baseline-v2 也跑完（目标 100 份 C0 报告）"
echo "  2. 用更新后的 analyze_reports.py 重跑 ΔP1/ΔP2 分析："
echo "     - C0 reference 优先级: baseline-v2 > baseline-v1 > pilot-v1"
echo "     - C1 per-pair 用 main-v1 + main-v2 两 seed 的均值"
echo "  3. 若要继续升到 N=3，再起一轮 tag=main-v3"
