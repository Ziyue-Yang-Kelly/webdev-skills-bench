#!/usr/bin/env bash
# run-baseline-v2.sh
# 重跑 全 50 个项目的 C0 基线，N=2，tag=baseline-v2。
# 目的：baseline-v1 + pilot-v1 的 50 份 C0 报告 inputTokens/outputTokens 全是 0，
# 无法做 token-cost / 效率类分析。重跑一次拿真实 token 数，并顺便把 N=1 升到 N=2 降噪。
#
# 设计备忘:
#   - 新 tag=baseline-v2 → 保留旧 baseline-v1 / pilot-v1 作为 fallback，绝不删旧目录
#   - DATE=20260419（今天）→ 新 hash 和旧 hash 不碰撞（即使没碰撞也用新日期更干净）
#   - 50 项目 × N=2 = 100 run，≈ 34 小时挂机（建议 tmux/screen 跑 2 晚）
#   - smoke 模式：先跑 1 个项目验证 token 真的写进了新报告，再决定开全量
#   - 对 main-v1 C1 报告的影响：ΔP1/ΔP2 需要基于 baseline-v2 重新算
#     （analyze 脚本里 c0_by_proj 需要把 baseline-v2 作为 reference 优先级高于 baseline-v1/pilot-v1）
#
# 用法:
#   ./run-baseline-v2.sh                # dry-run 看计划
#   ./run-baseline-v2.sh --smoke        # 只跑 fastify C0 N=1，验证 token 管道
#   ./run-baseline-v2.sh --go           # 真跑全 50 × N=2（≈ 34 小时）

set -euo pipefail
cd "$(dirname "$0")"

TAG="baseline-v2"
DATE="20260419"                       # 今天
MODEL="claude-4-0-sonnet-latest"
N=2
PW_DIR="$HOME/Library/Caches/ms-playwright"
PW_CLI="common/temp/node_modules/.pnpm/playwright@1.57.0/node_modules/playwright/cli.js"
DISK_FLOOR_GB=3
ROUTING="$HOME/Desktop/Webdev Skills Bench论文/skills-project匹配/skill_project_routing.v2.yaml"

# 全 50 项目（routing v2.yaml 覆盖范围 = 现有 50 个 distinct C0 项目）
ALL_PROJECTS="angular,bom,calculator,calculator-files,canvas,chart,color,dom,dom1,draw,esmodule,expression-editor,expressjs,fastify,fastify-react,flex,float,form,grid,jotai,less,lowdb,mobx,nextjs,nosql,nuxt,parcel,prisma,pull-loading,react,redux,sass,selector,sequelize,styled-components,stylus,survey,svelte,svg,svg-chart,svg-solar,table,tailwind,threejs,typescript,unocss,vite,vue,webpack,zustand"

# 解析参数
MODE="dry"
if [[ "${1:-}" == "--go" ]]; then MODE="go"; fi
if [[ "${1:-}" == "--smoke" ]]; then MODE="smoke"; fi

echo "═══════════════════════════════════════════════════"
echo "  baseline-v2 — 全 50 项目 C0 重跑（记录 token）"
echo "═══════════════════════════════════════════════════"
echo "  tag=$TAG  date=$DATE  model=$MODEL  N=$N"
echo "  mode=$MODE"

# ── pre-check ─────────────────────────────────────────
echo ""
echo "── [1/5] 磁盘 pre-check"
FREE_GB=$(df -g . | awk 'NR==2 {print $4}')
echo "  当前空闲: ${FREE_GB} GB"
if [[ "$MODE" == "go" ]] && (( FREE_GB < 40 )); then
  echo "  ⚠️  空闲 < 40 GB，100 个 run × ~300MB 可能挤爆；继续但 runner 会在 ${DISK_FLOOR_GB}GB 时 halt"
elif [[ "$MODE" == "smoke" ]] && (( FREE_GB < 5 )); then
  echo "  ⚠️  空闲 < 5 GB，smoke 1 个 run 也许紧张"
else
  echo "  ✓ OK"
fi

echo ""
echo "── [2/5] Playwright chromium 存在性"
if ls "$PW_DIR"/chromium* &>/dev/null 2>&1; then
  echo "  ✓ chromium 已安装"
elif [[ ! -f "$PW_CLI" ]]; then
  echo "  ✗ 找不到 playwright CLI: $PW_CLI"
  echo "    先跑: rush update"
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
echo "── [3/5] routing YAML 存在性"
if [[ ! -f "$ROUTING" ]]; then
  echo "  ✗ 找不到 $ROUTING"
  exit 1
fi
echo "  ✓ $ROUTING"

# ── smoke 模式：只跑 fastify 1 个 run，验证 token 被写进 report ──
if [[ "$MODE" == "smoke" ]]; then
  echo ""
  echo "── [4/5] SMOKE mode —— 跑 fastify C0 N=1 单个 run"
  echo ""
  SMOKE_DATE="$DATE"
  SMOKE_HASH="$SMOKE_DATE-$TAG-fastify-C0-n0"
  SMOKE_REPORT="apps/eval/report/eval-$SMOKE_HASH/Evaluation-$SMOKE_HASH.report.md"

  python3 run-pilot-v2.py \
    --routing "$ROUTING" \
    --projects "fastify" \
    --only-vanilla \
    --tag "$TAG" \
    --date "$SMOKE_DATE" \
    --N 1

  echo ""
  echo "── [5/5] Token 检查"
  if [[ ! -f "$SMOKE_REPORT" ]]; then
    echo "  ✗ 新报告没生成: $SMOKE_REPORT"
    exit 1
  fi
  # 抽 overview 行里的 input/output token 数
  OV_LINE=$(grep -E "^\| overview" "$SMOKE_REPORT" | head -1)
  echo "  报告 overview: $OV_LINE"
  # | overview |  30% | 35% |  10%  | 12345 | 6789 |
  IN_TOK=$(echo "$OV_LINE" | awk -F'|' '{print $6}' | tr -d ' ')
  OUT_TOK=$(echo "$OV_LINE" | awk -F'|' '{print $7}' | tr -d ' ')
  echo "  inputTokens=$IN_TOK  outputTokens=$OUT_TOK"
  if [[ "$IN_TOK" == "0" ]] && [[ "$OUT_TOK" == "0" ]]; then
    echo ""
    echo "  ✗ Token 仍为 0 —— token 记录管道没修复。别开全量！"
    echo "    排查方向："
    echo "      1. apps/eval/src/config.json5 是否指向能回传 usage 的 agent endpoint"
    echo "      2. agents/server/ 在 baseline 时期和 main-v1 时期的启动方式是否不同"
    echo "      3. Anthropic SDK 版本 / auth 头是否不同"
    exit 2
  else
    echo ""
    echo "  ✓ Token 已记录。smoke 通过。可以 ./run-baseline-v2.sh --go 开全量。"
  fi
  exit 0
fi

# ── dry-run：打印计划 ──
echo ""
echo "── [4/5] 生成计划 (dry-run)"
echo "  projects (50): $ALL_PROJECTS"
echo ""
# 写到 tempfile 再 head，避免 `| head` 关管道引发 Python BrokenPipeError +
# set -euo pipefail 把整个脚本干掉
PLAN_TMP=$(mktemp -t baseline-v2-plan.XXXXXX)
trap "rm -f '$PLAN_TMP'" EXIT
python3 run-pilot-v2.py \
  --routing "$ROUTING" \
  --projects "$ALL_PROJECTS" \
  --only-vanilla \
  --tag "$TAG" \
  --date "$DATE" \
  --N "$N" \
  --dry-run > "$PLAN_TMP" 2>&1
head -80 "$PLAN_TMP"
echo ""
echo "  (plan 共 $(wc -l < "$PLAN_TMP" | tr -d ' ') 行, 只显示前 80 行)"

echo ""
echo "── [5/5] 执行"
if [[ "$MODE" == "dry" ]]; then
  echo "  [DRY] 会执行 50 × N=$N = 100 个 C0 run (≈ 34 小时)"
  echo ""
  echo "建议顺序："
  echo "  1. ./run-baseline-v2.sh --smoke   # 先跑 1 个项目确认 token 管道通"
  echo "  2. ./run-baseline-v2.sh --go      # 开全量（建议 tmux 里跑）"
  echo ""
  echo "失败恢复：run-pilot-v2.py 有 --skip-existing 默认开启，任何一个 run 生成了 eval-HASH/ 目录就跳过，"
  echo "          所以中途挂了可以直接重跑同一条命令，会从断点续。"
  exit 0
fi

# ── 真跑 ──
echo "  执行: python3 run-pilot-v2.py --projects <50> --only-vanilla --tag $TAG --date $DATE --N $N"
echo "  建议在 tmux/screen 里跑，≈ 34 小时"
echo "  日志: pilot-logs/$TAG-*.log (每个 run 一个) + stdout"
echo ""

# 磁盘 watchdog 后台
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
  --projects "$ALL_PROJECTS" \
  --only-vanilla \
  --tag "$TAG" \
  --date "$DATE" \
  --N "$N"

echo ""
echo "✓ baseline-v2 完成。"
echo ""
echo "── 检查完整性"
DONE=$(ls -d apps/eval/report/eval-$DATE-$TAG-*-C0-n*  2>/dev/null | wc -l | tr -d ' ')
EXPECTED=$((50 * N))
echo "  生成报告数: $DONE / $EXPECTED (预期)"

# 抽查 5 份报告的 token 字段
echo ""
echo "── 抽查 token 字段（5 份）"
ls -d apps/eval/report/eval-$DATE-$TAG-*-C0-n0 2>/dev/null | head -5 | while read d; do
  rpt="$d/Evaluation-$(basename "$d" | sed 's/^eval-//').report.md"
  if [[ -f "$rpt" ]]; then
    OV=$(grep -E "^\| overview" "$rpt" | head -1)
    echo "  $(basename "$d"): $OV"
  fi
done

echo ""
echo "下一步："
echo "  1. 用 main-v1-analysis/analyze_reports.py（或本次更新的版本）重跑 ΔP1/ΔP2，把 baseline-v2 作为参考"
echo "  2. 如果 C1 端也想要 N=2，再起一个 main-v2-ext 的 run"
