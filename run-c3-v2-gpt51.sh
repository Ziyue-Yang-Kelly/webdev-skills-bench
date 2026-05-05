#!/usr/bin/env bash
# run-c3-v2-gpt51.sh
# GPT-5.1 (via OpenRouter) C3 切片消融:10 winners × 4 变体(变体若 N/A 跳过)
# 预计 27 个独立 run × 20 task ≈ 540 task-attempt(参考 ds4f/qwen 的实际数)。
#
# 设计前提:
#   * 在 ~/Desktop/web-bench-all 这个 workspace 里跑(独立 cwd / projects/ /
#     report/),与 ~/Desktop/web-bench-sonnet 上的 Sonnet OR runner 互不干扰。
#   * run-c3-v1.py 里 MODEL 是 hardcode 的(qwen / ds4f / sonnet 都靠 sed-edit
#     在跑前切换);本 wrapper 自动改 MODEL 为 gpt-5.1,跑完(或被打断)后还原。
#   * Tag 自动算成 c3-v2-gpt51,hash = {date}-c3-v2-gpt51-{proj}-C3{x}-{Sxx}-{sub}-n0
#     与已完成的 ds4f / qwen / sonnet C3 不冲突。
#
# 用法:
#   ./run-c3-v2-gpt51.sh           # dry-run,看 plan(改一下 MODEL 然后立刻还原)
#   ./run-c3-v2-gpt51.sh --smoke   # 单 S29 全变体(~3 个 run,~1.5h),验 OR 端到端
#   ./run-c3-v2-gpt51.sh --go      # 真跑全部 27 个 run(~13h,tmux 整夜)

set -euo pipefail
cd "$(dirname "$0")"
WB="$(pwd)"

MODEL="gpt-5.1"
PY="$WB/run-c3-v1.py"
BACKUP="$WB/run-c3-v1.py.bak.gpt51"

MODE="dry"
case "${1:-}" in
  --go)    MODE="go" ;;
  --smoke) MODE="smoke" ;;
  "")      MODE="dry" ;;
  *)       echo "未知参数: $1"; exit 2 ;;
esac

echo "═══════════════════════════════════════════════════"
echo "  GPT-5.1 C3 切片消融(via OpenRouter)"
echo "═══════════════════════════════════════════════════"
echo "  路径:  $WB"
echo "  model=$MODEL  mode=$MODE"
echo ""

# ── pre-checks ──────────────────────────────────────────
echo "── pre-checks"
[[ -f "$PY" ]] || { echo "  ✗ 找不到 $PY"; exit 1; }
[[ -n "${OPENROUTER_API_KEY:-}" ]] || { echo "  ✗ OPENROUTER_API_KEY 未设"; exit 1; }
echo "  ✓ OPENROUTER_API_KEY 已设 (prefix=${OPENROUTER_API_KEY:0:8}…)"
[[ -f "$WB/apps/eval/dist/index.js" ]]   || { echo "  ✗ 缺 apps/eval/dist/index.js — 先 rush build"; exit 1; }
grep -q "\"title\": \"$MODEL\"" "$WB/apps/eval/src/model.json" \
  || { echo "  ✗ model.json 没注册 $MODEL"; exit 1; }
[[ -d "$WB/c3-slices/derived" ]] || { echo "  ✗ 缺 c3-slices/derived/"; exit 1; }
N_SKILLS=$(ls "$WB/c3-slices/derived" | wc -l | tr -d ' ')
[[ "$N_SKILLS" == "10" ]] || echo "  ⚠️  derived 里有 $N_SKILLS 个 skill(期望 10)"
echo "  ✓ dist / model.json / c3-slices ($N_SKILLS skills)全到位"
echo ""

# ── 改 MODEL,设 trap 还原 ──────────────────────────────
ORIG_MODEL_LINE=$(grep -n "^MODEL =" "$PY" | head -1)
echo "── 备份 + sed-edit run-c3-v1.py"
echo "  原状: $ORIG_MODEL_LINE"

cleanup() {
  if [[ -f "$BACKUP" ]]; then
    mv "$BACKUP" "$PY"
    echo ""
    echo "── 已还原 run-c3-v1.py 的原 MODEL 设置"
  fi
}
trap cleanup EXIT INT TERM

cp "$PY" "$BACKUP"
sed -i.tmp "44s/^MODEL = .*/MODEL = \"$MODEL\"/" "$PY"
rm -f "$PY.tmp"
NEW_MODEL_LINE=$(grep -n "^MODEL =" "$PY" | head -1)
echo "  改为: $NEW_MODEL_LINE"
echo ""

# ── dispatch ────────────────────────────────────────────
case "$MODE" in
  dry)
    echo "── 计划(dry-run)"
    python3 "$PY" --dry
    echo ""
    echo "下一步:"
    echo "  ./run-c3-v2-gpt51.sh --smoke   # 单 S29 全变体验证 OR(~1.5h)"
    echo "  ./run-c3-v2-gpt51.sh --go      # 真跑全部 27 个(~13h,tmux 整夜)"
    ;;
  smoke)
    echo "── [SMOKE] S29 全变体(vite × c3a/b/c/d 中可用的)"
    python3 "$PY" --skill S29 --go
    echo ""
    # 简单后验:产生的报告 + token 非 0
    SMOKE_REPORTS=$(ls -d "$WB"/apps/eval/report/eval-*-c3-v2-gpt51-vite-C3*-S29-*-n0 2>/dev/null | wc -l | tr -d ' ')
    echo "  smoke 生成 $SMOKE_REPORTS 个 S29 报告"
    if [[ "$SMOKE_REPORTS" -ge 1 ]]; then
      FIRST=$(ls -d "$WB"/apps/eval/report/eval-*-c3-v2-gpt51-vite-C3*-S29-*-n0 | head -1)
      RPT=$(find "$FIRST" -name "Evaluation-*.report.md" | head -1)
      if [[ -n "$RPT" && -s "$RPT" ]]; then
        OV=$(grep -E "^\| overview" "$RPT" | head -1)
        echo "  首份报告 overview: $OV"
        IN_TOK=$(echo "$OV" | awk -F'|' '{print $6}' | tr -d ' ')
        if [[ "$IN_TOK" == "0" || -z "$IN_TOK" ]]; then
          echo "  ✗ Token 是 0 — OR 路由没工作?别开全量。"
          exit 2
        fi
        echo "  ✓ smoke 通过 (in_tokens=$IN_TOK)"
      else
        echo "  ⚠️  没找到顶层 Evaluation 报告,看 pilot-logs/"
      fi
    fi
    echo ""
    echo "下一步:  ./run-c3-v2-gpt51.sh --go   # 跑剩下 ~24 个(S29 已存,会被 skip-existing 跳过)"
    ;;
  go)
    echo "── 真跑全部 27 个"
    START=$(date +%s)
    python3 "$PY" --go
    END=$(date +%s)
    HOURS=$(( (END - START) / 3600 ))
    MINS=$(( ((END - START) % 3600) / 60 ))
    DONE=$(ls -d "$WB"/apps/eval/report/eval-*-c3-v2-gpt51-* 2>/dev/null | wc -l | tr -d ' ')
    echo ""
    echo "═══════════════════════════════════════════════════"
    echo "  GPT-5.1 C3 完成 ✓"
    echo "═══════════════════════════════════════════════════"
    echo "  用时:  ${HOURS}h ${MINS}m"
    echo "  完成:  $DONE 个 run(参考 ds4f 的 27 个)"
    echo ""
    echo "下一步:"
    echo "  1. mv 进 bucket(目前没有 GPT_5_1_C3 bucket,先创):"
    echo "       mkdir -p apps/eval/report/GPT_5_1_C3"
    echo "       mv apps/eval/report/eval-*-c3-v2-gpt51-* apps/eval/report/GPT_5_1_C3/"
    echo "  2. 接着补 GPT-5.1 那 5 个 partial(memory: project_gpt51_c1_reruns.md)"
    ;;
esac
