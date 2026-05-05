#!/usr/bin/env bash
# Resume pilot-v1 v4: 直接用 pnpm store 里的 playwright CLI 装 chromium.
# 上一版用 `npx playwright install` 从根目录调，失败了 (根没有 playwright 链接)

set -euo pipefail

cd "$(dirname "$0")"

TAG="pilot-v1"
DATE="20260418"
PW_DIR="$HOME/Library/Caches/ms-playwright"
PW_CLI="common/temp/node_modules/.pnpm/playwright@1.57.0/node_modules/playwright/cli.js"

# 10 个本次仍然无效的 run
BOGUS_RUNS=(
  "vite-C1-S13"
  "prisma-C0" "prisma-C1-S14" "prisma-C1-S15"
  "canvas-C0" "canvas-C1-S13"
  "form-C0" "form-C1-S01" "form-C1-S05" "form-C1-S20"
)

project_of() {
  case "$1" in
    vite-*)    echo "vite" ;;
    prisma-*)  echo "prisma" ;;
    canvas-*)  echo "canvas" ;;
    form-*)    echo "form" ;;
  esac
}

DRY=1
if [[ "${1:-}" == "--go" ]]; then DRY=0; fi

run_or_echo() {
  if [[ $DRY -eq 1 ]]; then echo "  [DRY] $*"
  else echo "  → $*"; eval "$@"; fi
}

echo "── [1/4] 安装 Playwright chromium (via pnpm-store CLI)"
if [[ -d "$PW_DIR" ]] && ls "$PW_DIR"/chromium* &>/dev/null; then
  echo "  ✓ chromium 已存在:"
  ls "$PW_DIR" | head -5 | sed 's/^/    /'
elif [[ ! -f "$PW_CLI" ]]; then
  echo "  ✗ 找不到 playwright CLI: $PW_CLI"
  echo "    先跑 rush update (应该已经跑过了)"
  exit 1
else
  if [[ $DRY -eq 1 ]]; then
    echo "  [DRY] 会执行: node $PW_CLI install chromium"
  else
    echo "  → node $PW_CLI install chromium"
    node "$PW_CLI" install chromium
    echo ""
    echo "  安装后目录:"
    ls "$PW_DIR" | head -5 | sed 's/^/    /'
  fi
fi

echo ""
echo "── [2/4] 验证 chromium 可执行"
if [[ $DRY -eq 0 ]]; then
  CHROMIUM_BIN=$(find "$PW_DIR" -name "chrome-headless-shell" -type f 2>/dev/null | head -1)
  if [[ -z "$CHROMIUM_BIN" ]]; then
    echo "  ✗ 找不到 chrome-headless-shell 二进制 — 安装可能失败了，退出"
    exit 1
  fi
  echo "  ✓ $CHROMIUM_BIN"
else
  echo "  [DRY] 会 find $PW_DIR -name chrome-headless-shell"
fi

echo ""
echo "── [3/4] 删除 10 个无效 run"
for run in "${BOGUS_RUNS[@]}"; do
  proj=$(project_of "$run")
  eval_dir="projects/${proj}/eval/eval-${DATE}-${TAG}-${run}-n0"
  report_dir="apps/eval/report/eval-${DATE}-${TAG}-${run}-n0"
  [[ -d "$eval_dir" ]] && run_or_echo "rm -rf '$eval_dir'"
  [[ -d "$report_dir" ]] && run_or_echo "rm -rf '$report_dir'"
done

echo ""
echo "── [4/4] 重跑 pilot"
CMD=(python3 run-pilot-v2.py --tag "$TAG" --N 1 --tiers core)
if [[ $DRY -eq 1 ]]; then
  echo "  [DRY] 会执行: ${CMD[*]}"
  echo ""
  echo "确认无误后:  ./resume-pilot-v1.sh --go"
else
  echo "  执行: ${CMD[*]}"
  echo ""
  "${CMD[@]}"
fi
