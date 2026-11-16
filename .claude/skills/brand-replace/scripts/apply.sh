#!/usr/bin/env bash
# 调用本仓权威桥接脚本执行替换。用法: apply.sh <pkg|cfg|all> [revert]
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../../../.." && pwd)"
cd "$ROOT"
SCOPE="${1:?用法: apply.sh <pkg|cfg|all> [revert]}"
MODE="${2:-apply}"
case "$SCOPE" in pkg|cfg|all) ;; *) echo "scope 必须是 pkg|cfg|all" >&2; exit 2;; esac
case "$MODE" in apply|revert) ;; *) echo "mode 必须是 apply|revert" >&2; exit 2;; esac

if [ "$MODE" = "revert" ]; then
  BR=$(git branch --show-current)
  if [ "$BR" = "main" ]; then
    echo "拒绝: 禁止在 main 执行 revert（仅跟版临时分支）" >&2
    exit 3
  fi
  echo "revert 模式（当前分支 $BR）"
  exec bash scripts/brand-revert.sh "$SCOPE"
fi

exec bash scripts/brand-apply.sh "$SCOPE"
