#!/usr/bin/env bash
# rerun-fastify-S15.sh
# 原位重跑 main-v1 里被 ECONNRESET 污染的 fastify × S15。
#
# 背景（2026-04-19 上午复盘）：
#   原 run 在 task-16 2nd Attempt 遇到 anthropic API ECONNRESET，
#   bench-agent 没有 per-request timeout，傻等 21600s (6 小时) 才放弃。
#   报告虽然生成了（pass@1=25% pass@2=75% error@1=15%），但 error@1 被污染，
#   task-16 根本没产生代码就超时 → 不代表真实 C1 表现。
#
# 策略 —— 原位替换，保持 84 对命名一致：
#   - 同 tag=main-v1（不用 rerun1 后缀）→ 新 hash 和原 hash 完全相同
#   - 跑前把旧 eval 目录删掉（两处：projects/fastify/eval/... 和 apps/eval/report/...）
#   - 旧 log 备份成 .polluted.log 作网络事故证据保留（不占最终数据集）
#   - --no-skip-existing 作 belt-and-braces
#
# 用法:
#   ./rerun-fastify-S15.sh            # dry-run（不删、不跑）
#   ./rerun-fastify-S15.sh --go       # 真删 + 真跑

set -euo pipefail
cd "$(dirname "$0")"

TAG="main-v1"
DATE="20260418"
HASH="$DATE-$TAG-fastify-C1-S15-n0"
# 文件名里有 rerun1 是历史遗留（第一版脚本用过 rerun1 tag），内容就是 fastify×S15 一对
PAIRS="main-v1-rerun1-pairs.json"
ROUTING="$HOME/Desktop/Webdev Skills Bench论文/skills-project匹配/skill_project_routing.v2.yaml"
PW_DIR="$HOME/Library/Caches/ms-playwright"
PW_CLI="common/temp/node_modules/.pnpm/playwright@1.57.0/node_modules/playwright/cli.js"

# 要清理的 3 个位置（见 find 结果）
OLD_EVAL_DIR="projects/fastify/eval/eval-$HASH"
OLD_APPS_DIR="apps/eval/report/eval-$HASH"
OLD_LOG="pilot-logs/$HASH.log"
BACKUP_LOG="pilot-logs/$HASH.polluted.log"

DRY=1
if [[ "${1:-}" == "--go" ]]; then DRY=0; fi

echo "═══════════════════════════════════════════════════"
echo "  rerun fastify × S15 —— 原位替换"
echo "═══════════════════════════════════════════════════"

echo ""
echo "── [1/4] Pre-check"
if [[ ! -f "$PAIRS" ]]; then echo "  ✗ 找不到 $PAIRS"; exit 1; fi
if [[ ! -f "$ROUTING" ]]; then echo "  ✗ 找不到 $ROUTING"; exit 1; fi
if ! ls "$PW_DIR"/chromium* &>/dev/null; then echo "  ✗ chromium 未安装"; exit 1; fi
FREE_GB=$(df -g . | awk 'NR==2 {print $4}')
if (( FREE_GB < 2 )); then echo "  ✗ 空闲 ${FREE_GB} GB < 2 GB"; exit 1; fi
N_PAIRS=$(python3 -c "import json; print(len(json.load(open('$PAIRS'))))")
if (( N_PAIRS != 1 )); then
  echo "  ✗ $PAIRS 里有 $N_PAIRS 对，应该只有 1 对 (fastify × S15)"
  exit 1
fi
echo "  ✓ pairs / routing / chromium / 磁盘 都 OK (空闲 ${FREE_GB}GB, pairs=$N_PAIRS)"

echo ""
echo "── [2/4] 旧文件扫描 (hash=$HASH)"
FOUND_ANY=0
for P in "$OLD_EVAL_DIR" "$OLD_APPS_DIR" "$OLD_LOG"; do
  if [[ -e "$P" ]]; then
    SIZE=$(du -sh "$P" 2>/dev/null | awk '{print $1}')
    echo "  • $P  ($SIZE)"
    FOUND_ANY=1
  fi
done
if (( FOUND_ANY == 0 )); then
  echo "  (没找到旧文件 — 可能已经清理过了)"
fi

echo ""
echo "── [3/4] 清理计划"
if [[ -e "$OLD_LOG" ]]; then
  echo "  → 备份 log: $OLD_LOG  →  $BACKUP_LOG"
fi
if [[ -e "$OLD_EVAL_DIR" ]]; then
  echo "  → 删除: $OLD_EVAL_DIR"
fi
if [[ -e "$OLD_APPS_DIR" ]]; then
  echo "  → 删除: $OLD_APPS_DIR"
fi

if [[ $DRY -eq 1 ]]; then
  echo ""
  echo "  [DRY] 不会执行任何删除或重跑。"
  echo ""
  echo "── [4/4] 重跑计划"
  python3 run-pilot-v2.py \
    --routing "$ROUTING" \
    --projects "fastify" \
    --pairs-file "$PAIRS" \
    --tiers core \
    --tag "$TAG" \
    --date "$DATE" \
    --N 1 \
    --no-skip-existing \
    --dry-run | head -20
  echo ""
  echo "确认无误后:  ./rerun-fastify-S15.sh --go"
  exit 0
fi

# ── 真跑 ─────────────────────────────────────────────
echo ""
echo "── 执行清理"
if [[ -e "$OLD_LOG" ]]; then
  mv "$OLD_LOG" "$BACKUP_LOG"
  echo "  ✓ log 备份到 $BACKUP_LOG"
fi
if [[ -e "$OLD_EVAL_DIR" ]]; then
  rm -rf "$OLD_EVAL_DIR"
  echo "  ✓ 已删 $OLD_EVAL_DIR"
fi
if [[ -e "$OLD_APPS_DIR" ]]; then
  rm -rf "$OLD_APPS_DIR"
  echo "  ✓ 已删 $OLD_APPS_DIR"
fi

echo ""
echo "── [4/4] 启动 runner"
echo "  实时日志: tail -f pilot-logs/$HASH.log"
echo ""

python3 run-pilot-v2.py \
  --routing "$ROUTING" \
  --projects "fastify" \
  --pairs-file "$PAIRS" \
  --tiers core \
  --tag "$TAG" \
  --date "$DATE" \
  --N 1 \
  --no-skip-existing

echo ""
NEW_REPORT="projects/fastify/eval/eval-$HASH/report/Evaluation-$HASH.report.md"
if [[ -f "$NEW_REPORT" ]]; then
  echo "✓ rerun 完成。新报告: $NEW_REPORT"
  echo ""
  echo "── overview 对比"
  echo "  污染版 (log 备份在 $BACKUP_LOG)：pass@1=25% pass@2=75% error@1=15%"
  echo "  新版:"
  grep -E "^\| overview" "$NEW_REPORT" 2>/dev/null | head -1 | sed 's/^/    /'
  echo ""
  echo "── 确认 84 对仍然完整"
  DONE=$(ls projects/*/eval/eval-$DATE-$TAG-*/report/Evaluation-*.report.md 2>/dev/null | wc -l | tr -d ' ')
  echo "  $DONE / 84 (预期: 84)"
else
  echo "✗ 没找到新报告，看 pilot-logs/$HASH.log"
fi
