#!/usr/bin/env bash
# status-main-v1.sh — 一眼看完 main-v1 (84 个 core-tier C1 对) 跑到哪了
set -euo pipefail
cd "$(dirname "$0")"

TAG="main-v1"
DATE="20260418"
PAIRS="main-v1-pairs.json"
# main-v1 report 落在 projects/<proj>/eval/eval-<HASH>/report/Evaluation-<HASH>.report.md
# （和 baseline-v1 的 apps/eval/report/... 不一样）

TOTAL=$(python3 -c "import json; print(len(json.load(open('$PAIRS'))))")

echo "════════════════════════════════════════════════"
echo "  main-v1 进度"
echo "════════════════════════════════════════════════"

# Count done (report.md 写完算 done)  run hash: $DATE-$TAG-$PROJ-C1-S$SKILL-n0
DONE=0
PENDING_PAIRS=""
while IFS=$'\t' read -r skill proj; do
  H="$DATE-$TAG-$proj-C1-$skill-n0"
  R="projects/$proj/eval/eval-$H/report/Evaluation-$H.report.md"
  if [[ -f "$R" ]]; then
    DONE=$((DONE+1))
  else
    PENDING_PAIRS="$PENDING_PAIRS ${skill}×${proj}"
  fi
done < <(python3 -c "
import json
for p in json.load(open('$PAIRS')):
    print(p['skill'] + '\t' + p['project'])
")

# Current running — 最新改动的 pilot-logs 日志
RUNNING=$(ls -t pilot-logs/*$TAG*.log 2>/dev/null | head -1 || echo "")
if [[ -n "$RUNNING" ]]; then
  CURRENT=$(basename "$RUNNING" .log | sed "s/$DATE-$TAG-//" | sed "s/-n0$//")
  MTIME=$(date -r "$RUNNING" '+%H:%M:%S')
  SIZE=$(du -h "$RUNNING" 2>/dev/null | awk '{print $1}')
fi

# Progress bar (python 生成，绕开 bash 3.2 + set -u 下的拼接 bug)
PCT=$((DONE * 100 / TOTAL))
BAR_WIDTH=40
FILLED=$((DONE * BAR_WIDTH / TOTAL))
BAR=$(python3 -c "print('█'*$FILLED + '░'*($BAR_WIDTH-$FILLED))")

echo ""
echo "  完成: $DONE / $TOTAL  ($PCT%)"
echo "  [$BAR]"
echo ""

if [[ -n "${CURRENT:-}" ]]; then
  echo "  当前运行: $CURRENT"
  echo "  日志最新修改: $MTIME  |  size: ${SIZE:-?}"
  echo "  实时看日志: tail -f $RUNNING"
fi

# 剩余列表（太长就截断）
REMAIN=$((TOTAL - DONE))
echo ""
if (( REMAIN > 12 )); then
  FIRST12=$(echo $PENDING_PAIRS | tr ' ' '\n' | head -12 | tr '\n' ' ')
  echo "  剩余 ($REMAIN): $FIRST12 …"
else
  echo "  剩余 ($REMAIN): $PENDING_PAIRS"
fi
echo ""

# Disk
FREE=$(df -h . | awk 'NR==2 {print $4}')
USED_PCT=$(df -h . | awk 'NR==2 {print $5}')
echo "  磁盘空闲: $FREE  (已用 $USED_PCT)"

# 进程
RUNPID=$(pgrep -f "run-pilot-v2.py" | head -1 || echo "")
if [[ -n "$RUNPID" ]]; then
  echo "  runner PID: $RUNPID (alive)"
else
  echo "  runner: 未检测到 run-pilot-v2.py 进程"
fi

# ETA estimate (assume 20min/run per run-main-v1.sh 注释)
if (( DONE > 0 && DONE < TOTAL )); then
  EST_MIN=$((REMAIN * 20))
  EST_HR=$((EST_MIN / 60))
  EST_M=$((EST_MIN % 60))
  echo "  预计还需: ~${EST_HR}h ${EST_M}m (按 20min/run 估)"
fi

# Recent completions with duration + pass@1
echo ""
echo "  最近 5 个完成的 run (按报告 mtime 倒序):"
ls -t projects/*/eval/eval-$DATE-$TAG-*/report/Evaluation-*.report.md 2>/dev/null | head -5 | while read f; do
  HASH=$(basename "$f" .report.md | sed 's/Evaluation-//')
  TAIL=$(echo "$HASH" | sed "s/$DATE-$TAG-//" | sed "s/-n0$//")
  METRICS=$(grep -E "^\| overview" "$f" 2>/dev/null | head -1 | awk -F'|' '{gsub(/ /,"",$3); gsub(/ /,"",$4); gsub(/ /,"",$5); print "p@1="$3" p@2="$4" err@1="$5}')
  MT=$(date -r "$f" '+%H:%M')
  echo "    [$MT] $TAIL  $METRICS"
done
echo ""
