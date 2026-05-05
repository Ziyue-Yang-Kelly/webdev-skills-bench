#!/usr/bin/env bash
# run-baseline-v3-qwen.sh
# Qwen3-Coder-30B（qwen3-coder-flash @ Aliyun 百炼）C0 基线,50 项目 × N=2 = 100 reports。
# 与 baseline-v2（Sonnet,2026-04-19）/ baseline-v3-ds4f（DeepSeek,2026-04-28）平行。
#
# tag=baseline-v3-qwen  date=20260501  model=qwen3-coder-30b  N=2
#   → hash = 20260501-baseline-v3-qwen-<proj>-C0-n{0,1}
#   不会与已有任何 tag 撞 hash。
#
# 重要:
#   * 与 DeepSeek runner / Sonnet runner / 任何 c2 runner 不可同机并发跑。
#     原因:run-pilot-v2.py 把每对 pair 的 config 写进单一文件
#     apps/eval/src/config.json5,两个 runner 并行会互相覆盖 config,
#     导致 rush eval 拿到错的 model/skill,污染结果。第 4 步会自动拦截。
#   * 需要 ALIYUN_API_KEY 环境变量 → DashScope 百炼后台拿。
#
# 用法:
#   ./run-baseline-v3-qwen.sh           # dry-run 看计划
#   ./run-baseline-v3-qwen.sh --smoke   # 单条 fastify C0 smoke,验证 qwen 端到端 + token
#   ./run-baseline-v3-qwen.sh --go      # 真跑 50 × N=2 = 100 runs(约 33h)

set -euo pipefail
cd "$(dirname "$0")"

TAG="baseline-v3-qwen"
DATE="20260501"
MODEL="qwen3-coder-30b"
N=2
PW_DIR="$HOME/Library/Caches/ms-playwright"
PW_CLI="common/temp/node_modules/.pnpm/playwright@1.57.0/node_modules/playwright/cli.js"
DISK_FLOOR_GB=3
DISK_NEED_GB=36                       # 100 × ~300MB ≈ 30GB + 余量
ROUTING="$HOME/Desktop/Webdev Skills Bench论文/skills-project匹配/skill_project_routing.v2.yaml"

# 全 50 项目 (与 baseline-v2 / baseline-v3-ds4f 同一份清单,跨模型可比)
ALL_PROJECTS="angular,bom,calculator,calculator-files,canvas,chart,color,dom,dom1,draw,esmodule,expression-editor,expressjs,fastify,fastify-react,flex,float,form,grid,jotai,less,lowdb,mobx,nextjs,nosql,nuxt,parcel,prisma,pull-loading,react,redux,sass,selector,sequelize,styled-components,stylus,survey,svelte,svg,svg-chart,svg-solar,table,tailwind,threejs,typescript,unocss,vite,vue,webpack,zustand"

MODE="dry"
case "${1:-}" in
  --go)    MODE="go" ;;
  --smoke) MODE="smoke" ;;
  "")      MODE="dry" ;;
  *)       echo "未知参数: $1"; exit 2 ;;
esac

echo "═══════════════════════════════════════════════════"
echo "  baseline-v3-qwen — Qwen3-Coder-30B × 50 项目 C0 @ N=2"
echo "═══════════════════════════════════════════════════"
echo "  tag=$TAG  date=$DATE  model=$MODEL  N=$N  mode=$MODE"
echo ""

# ── [1/6] ALIYUN_API_KEY 检查 (Qwen 走百炼,key 必须有)
echo "── [1/6] ALIYUN_API_KEY"
if [[ -z "${ALIYUN_API_KEY:-}" ]]; then
  echo "  ✗ 环境变量 ALIYUN_API_KEY 没设"
  echo "    去 https://bailian.console.aliyun.com/ 拿 API key"
  echo "    然后:"
  echo "      export ALIYUN_API_KEY=\"sk-...\""
  echo "    或写进 ~/.zshrc / ~/.bashrc 永久生效"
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

# ── [3/6] 磁盘
FREE_GB=$(df -g . | awk 'NR==2 {print $4}')
echo "── [3/6] 磁盘空闲: ${FREE_GB} GB  (建议 ≥ ${DISK_NEED_GB} GB)"
if (( FREE_GB < DISK_NEED_GB )) && [[ "$MODE" == "go" ]]; then
  echo "  ⚠️  低于阈值,watchdog 会在 ${DISK_FLOOR_GB}GB 时自动 halt"
fi

# ── [4/6] Playwright chromium
echo "── [4/6] Playwright chromium"
if ls "$PW_DIR"/chromium* &>/dev/null 2>&1; then
  echo "  ✓ 已安装"
elif [[ -f "$PW_CLI" ]]; then
  if [[ "$MODE" == "go" || "$MODE" == "smoke" ]]; then
    echo "  → 安装 chromium"
    node "$PW_CLI" install chromium
  fi
else
  echo "  ⚠️  找不到 playwright CLI;先 rush update"
fi

# ── [5/6] 并发 runner 拦截 (config.json5 单文件,必须串行)
echo "── [5/6] 检查并发 runner (config.json5 共用,必须串行)"
RUNNING=$(pgrep -f "run-(pilot|main|baseline|c2)-v.*\.(py|sh)" 2>/dev/null | wc -l | tr -d ' ' || echo 0)
if [[ "$RUNNING" -gt 0 ]]; then
  echo "  ⚠️  发现 $RUNNING 个 runner 进程在跑:"
  pgrep -fl "run-(pilot|main|baseline|c2)-v.*\.(py|sh)" 2>/dev/null | head -5 || true
  echo "      apps/eval/src/config.json5 是单文件,并发会互相覆盖 → 污染结果"
  if [[ "$MODE" == "go" || "$MODE" == "smoke" ]]; then
    echo "  → 等当前 runner 跑完再开;要强制绕过请手动 kill 上面的进程"
    exit 3
  fi
fi
echo "  ✓ 没有冲突 runner"

# ── [6/6] 计划摘要 + 执行
echo "── [6/6] 计划"
case "$MODE" in
  smoke)
    echo "  [SMOKE] 单条:fastify C0 N=1,验证 qwen 端到端 + token"
    echo ""
    SMOKE_TAG="${TAG}-smoke"
    SMOKE_HASH="$DATE-$SMOKE_TAG-fastify-C0-n0"
    SMOKE_REPORT="apps/eval/report/eval-$SMOKE_HASH/Evaluation-$SMOKE_HASH.report.md"

    python3 run-pilot-v2.py \
      --routing "$ROUTING" \
      --projects "fastify" \
      --only-vanilla \
      --tag "$SMOKE_TAG" \
      --date "$DATE" \
      --N 1 \
      --model "$MODEL"

    echo ""
    echo "── Token 检查"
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
      echo "  ✗ Token 仍为 0 —— 别开全量。排查方向:"
      echo "    1. ALIYUN_API_KEY 是否对应 dashscope.aliyuncs.com 上的 key (而非别的子产品)"
      echo "    2. apps/eval/src/config.json5 临时被覆盖了吗"
      echo "    3. tools/bench-agent/src/llm/aliyun.ts 是否回传 usage"
      exit 2
    fi
    echo "  ✓ Token 已记录,smoke 通过。可以 ./run-baseline-v3-qwen.sh --go 开全量。"
    exit 0
    ;;
  dry)
    echo "  [DRY] 会执行 50 × N=$N = $((50*N)) 个 C0 run (约 33 小时)"
    echo ""
    python3 run-pilot-v2.py \
      --routing "$ROUTING" \
      --projects "$ALL_PROJECTS" \
      --only-vanilla \
      --tag "$TAG" \
      --date "$DATE" \
      --N "$N" \
      --model "$MODEL" \
      --dry-run | head -80
    echo ""
    echo "建议顺序:"
    echo "  1. ./run-baseline-v3-qwen.sh --smoke   # 先 fastify smoke 验证 token"
    echo "  2. ./run-baseline-v3-qwen.sh --go      # 全量 (tmux 整夜跑)"
    echo ""
    echo "中途挂了可以直接重跑同条命令,run-pilot-v2.py --skip-existing 默认开。"
    exit 0
    ;;
  go)
    echo "  [GO] 真跑 50 × N=$N = $((50*N)) 对 C0"
    ;;
esac

# 磁盘 watchdog
(
  while true; do
    FREE=$(df -g . | awk 'NR==2 {print $4}')
    if (( FREE < DISK_FLOOR_GB )); then
      echo ""
      echo "🛑 [disk-watchdog] 空闲 ${FREE}GB < ${DISK_FLOOR_GB}GB,发信号停 baseline-v3-qwen runner"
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
  --projects "$ALL_PROJECTS" \
  --only-vanilla \
  --tag "$TAG" \
  --date "$DATE" \
  --N "$N" \
  --model "$MODEL"

echo ""
echo "✓ baseline-v3-qwen 完成。"
echo ""
echo "── 完整性检查"
DONE=$(ls -d apps/eval/report/eval-$DATE-$TAG-*-C0-n* 2>/dev/null | wc -l | tr -d ' ')
EXPECTED=$((50 * N))
echo "  生成报告数: $DONE / $EXPECTED (预期)"

echo ""
echo "── 抽查 5 份 token 字段"
ls -d apps/eval/report/eval-$DATE-$TAG-*-C0-n0 2>/dev/null | head -5 | while read d; do
  rpt="$d/Evaluation-$(basename "$d" | sed 's/^eval-//').report.md"
  if [[ -f "$rpt" ]]; then
    OV=$(grep -E "^\| overview" "$rpt" | head -1)
    echo "  $(basename "$d"): $OV"
  fi
done

echo ""
echo "下一步:"
echo "  1. 检查 100 份报告完整性 + token 都非零"
echo "  2. 跨模型 C0 对比:Sonnet baseline-v2 / DeepSeek baseline-v3-ds4f / Qwen baseline-v3-qwen"
echo "  3. 后续 Qwen C1:照 run-main-v3-ds4f.sh 模板写 run-main-v3-qwen.sh"
