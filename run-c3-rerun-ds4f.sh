#!/usr/bin/env bash
# run-c3-rerun-ds4f.sh
# 补跑 DeepSeek-V4-Flash C3 的 3 个 partial run:
#   - esmodule × C3b × S31 × html
#   - nextjs   × C3d × S03 × react-best
#   - svg      × C3d × S13 × javascript-pro
# 同 run-c3-v2-gpt51.sh 的 sed+trap 模式,跑完自动还原 run-c3-v1.py 的 MODEL 行。
#
# 用法:
#   ./run-c3-rerun-ds4f.sh          # dry-run
#   ./run-c3-rerun-ds4f.sh --go     # 真跑(~1.5h)

set -euo pipefail
cd "$(dirname "$0")"
WB="$(pwd)"

MODEL="deepseek-v4-flash"
PY="$WB/run-c3-v1.py"
BACKUP="$WB/run-c3-v1.py.bak.ds4f-rerun"

MODE="dry"
case "${1:-}" in
  --go) MODE="go" ;;
  "")   MODE="dry" ;;
  *)    echo "未知参数: $1"; exit 2 ;;
esac

echo "═══════════════════════════════════════════════════"
echo "  DeepSeek-V4 C3 partial 补跑(3 个)"
echo "═══════════════════════════════════════════════════"
echo "  路径: $WB"
echo "  model=$MODEL  mode=$MODE"
echo ""

# ── pre-checks ──────────────────────────────────────────
[[ -f "$PY" ]] || { echo "  ✗ 找不到 $PY"; exit 1; }
[[ -f "$WB/apps/eval/dist/index.js" ]] || { echo "  ✗ 缺 dist"; exit 1; }
grep -q "\"title\": \"$MODEL\"" "$WB/apps/eval/src/model.json" || { echo "  ✗ model.json 没注册 $MODEL"; exit 1; }

# ── 清 3 个 partial 残留 ────────────────────────────────
echo "── 清 3 个 partial 残留(report bucket + projects/eval + pilot-logs)"
for spec in "esmodule C3b S31 html" "nextjs C3d S03 react-best" "svg C3d S13 javascript-pro"; do
  read -r proj cond sk sub <<< "$spec"
  hash="20260503-c3-v2-ds4f-${proj}-${cond}-${sk}-${sub}-n0"
  echo "  - eval-$hash"
  if [[ "$MODE" == "go" ]]; then
    rm -rf "apps/eval/report/DeepSeek_V4_Flash_C3/eval-$hash"
    rm -rf "projects/${proj}/eval/eval-$hash"
    rm -f  "pilot-logs/$hash.log"
  fi
done
echo ""

# ── sed-edit MODEL,trap 还原 ───────────────────────────
ORIG=$(grep -n "^MODEL =" "$PY" | head -1)
echo "── sed run-c3-v1.py 的 MODEL 行"
echo "  原: $ORIG"
cleanup() {
  if [[ -f "$BACKUP" ]]; then
    mv "$BACKUP" "$PY"
    echo ""
    echo "── 已还原 run-c3-v1.py"
  fi
}
trap cleanup EXIT INT TERM

if [[ "$MODE" == "go" ]]; then
  cp "$PY" "$BACKUP"
  sed -i.tmp "44s/^MODEL = .*/MODEL = \"$MODEL\"/" "$PY"
  rm -f "$PY.tmp"
  NEW=$(grep -n "^MODEL =" "$PY" | head -1)
  echo "  改: $NEW"
fi
echo ""

# ── 跑 ──────────────────────────────────────────────────
if [[ "$MODE" == "dry" ]]; then
  echo "── 计划"
  echo "  会调用:python3 run-c3-v1.py --skill S31,S03,S13 --go"
  echo "  --skip-existing 默认开,只补 3 个 partial,其余 24 个跳过"
  echo "  下一步:./run-c3-rerun-ds4f.sh --go"
  exit 0
fi

echo "── 真跑(--skill S31,S03,S13)"
START=$(date +%s)
python3 "$PY" --skill S31,S03,S13 --go
END=$(date +%s)
HOURS=$(( (END - START) / 3600 ))
MINS=$(( ((END - START) % 3600) / 60 ))
echo ""
echo "── 用时 ${HOURS}h ${MINS}m"
echo ""

# ── mv 回 bucket ───────────────────────────────────────
echo "── mv 新报告进 bucket"
mv apps/eval/report/eval-*-c3-v2-ds4f-*-n0 apps/eval/report/DeepSeek_V4_Flash_C3/ 2>/dev/null || true

# ── 验证 ────────────────────────────────────────────────
TOTAL=$(ls apps/eval/report/DeepSeek_V4_Flash_C3 2>/dev/null | wc -l | tr -d ' ')
BROKEN=0
for d in apps/eval/report/DeepSeek_V4_Flash_C3/*/; do
  [ -d "$d" ] || continue
  ls "$d"Evaluation-*.report.md >/dev/null 2>&1 || BROKEN=$((BROKEN+1))
done
echo ""
echo "═══════════════════════════════════════════════════"
echo "  DeepSeek_V4_Flash_C3:total=$TOTAL  broken=$BROKEN"
echo "═══════════════════════════════════════════════════"
[[ "$TOTAL" == "27" && "$BROKEN" == "0" ]] && echo "✓ 全部干净" || echo "⚠️ 还有 broken / 数不对,看 pilot-logs/"
