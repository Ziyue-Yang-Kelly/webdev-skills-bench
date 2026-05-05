#!/usr/bin/env bash
# status-baseline-v1.sh — 一眼看完 baseline-v1 跑到哪了
set -euo pipefail
cd "$(dirname "$0")"

TAG="baseline-v1"
DATE="20260418"
MODEL_DIR="claude-sonnet-4-20250514"
REPORT_ROOT="apps/eval/report/$MODEL_DIR"

# 38 new projects
PROJECTS="bom calculator calculator-files chart color dom dom1 draw esmodule expression-editor fastify fastify-react float grid jotai less lowdb mobx nosql nuxt parcel pull-loading sass selector sequelize styled-components stylus survey svelte svg svg-chart svg-solar table threejs typescript unocss webpack zustand"
TOTAL=38

echo "════════════════════════════════════════════════"
echo "  baseline-v1 进度"
echo "════════════════════════════════════════════════"

# Count done (report.md 写完算 done)
DONE=0
PENDING=""
for p in $PROJECTS; do
  H="$DATE-$TAG-$p-C0-n0"
  R="$REPORT_ROOT/eval-$H/Evaluation-$H.report.md"
  if [[ -f "$R" ]]; then
    DONE=$((DONE+1))
  else
    PENDING="$PENDING $p"
  fi
done

# Current running — 最新改动的 pilot-logs 日志
RUNNING=$(ls -t pilot-logs/*$TAG*.log 2>/dev/null | head -1 || echo "")
if [[ -n "$RUNNING" ]]; then
  CURRENT=$(basename "$RUNNING" .log | sed "s/$DATE-$TAG-//" | sed "s/-n0$//")
  MTIME=$(date -r "$RUNNING" '+%H:%M:%S')
  SIZE=$(du -h "$RUNNING" 2>/dev/null | awk '{print $1}')
fi

# Progress bar
PCT=$((DONE * 100 / TOTAL))
BAR_WIDTH=40
FILLED=$((DONE * BAR_WIDTH / TOTAL))
BAR=""
for ((i=0; i<FILLED; i++)); do BAR="$BAR█"; done
for ((i=FILLED; i<BAR_WIDTH; i++)); do BAR="$BAR░"; done

echo ""
echo "  完成: $DONE / $TOTAL  ($PCT%)"
echo "  [$BAR]"
echo ""

if [[ -n "${CURRENT:-}" ]]; then
  echo "  当前运行: $CURRENT"
  echo "  日志最新修改: $MTIME  |  size: ${SIZE:-?}"
  echo "  实时看日志: tail -f $RUNNING"
fi

echo ""
echo "  剩余 (${#PENDING}): $PENDING"
echo ""

# Disk
FREE=$(df -h . | awk 'NR==2 {print $4}')
USED_PCT=$(df -h . | awk 'NR==2 {print $5}')
echo "  磁盘空闲: $FREE  (已用 $USED_PCT)"

# ETA estimate (assume 15min/run)
if (( DONE > 0 && DONE < TOTAL )); then
  REMAINING=$((TOTAL - DONE))
  EST_MIN=$((REMAINING * 15))
  EST_HR=$((EST_MIN / 60))
  EST_M=$((EST_MIN % 60))
  echo "  预计还需: ~${EST_HR}h ${EST_M}m (按 15min/run 估)"
fi

# Recent completions with duration
echo ""
echo "  最近 5 个完成的 run (按报告 mtime 倒序):"
ls -t $REPORT_ROOT/eval-$DATE-$TAG-*/Evaluation-*.report.md 2>/dev/null | head -5 | while read f; do
  HASH=$(basename "$f" .report.md | sed 's/Evaluation-//')
  PROJ=$(echo "$HASH" | sed "s/$DATE-$TAG-//" | sed "s/-C0-n0//")
  # Extract pass@1 from first metrics row
  METRICS=$(grep -E "^\| overview" "$f" 2>/dev/null | head -1 | awk -F'|' '{gsub(/ /,"",$3); gsub(/ /,"",$4); gsub(/ /,"",$5); print "p@1="$3" p@2="$4" err@1="$5}')
  MT=$(date -r "$f" '+%H:%M')
  echo "    [$MT] $PROJ  $METRICS"
done
echo ""
