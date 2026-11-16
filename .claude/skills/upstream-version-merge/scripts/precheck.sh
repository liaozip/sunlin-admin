#!/usr/bin/env bash
# 跟版前置检查：只读。校验分支、工作区与四个 remote 的存在与方向。
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../../../.." && pwd)"
cd "$ROOT"
BR=$(git branch --show-current)
DIRTY=$(git status --porcelain | wc -l)
echo "[1] 当前分支: $BR"
echo "[2] 未提交改动: $DIRTY"
echo "[3] remote:"
git remote -v | awk '{print "    "$1" "$2" ("$3")"}'
UPSTREAMS=$(git remote | grep -c '^upstream-' || true)
echo "[4] upstream remote 数: $UPSTREAMS（应为 2，均只读）"
if [ "$DIRTY" -ne 0 ]; then
  echo "拒绝: 工作区不干净，先提交留痕" >&2
  exit 2
fi
if [ "$BR" = "main" ]; then
  echo "提示: 当前在 main，合并前必须先建临时分支（本脚本不自动建分支）"
fi
if [ "$UPSTREAMS" -lt 2 ]; then
  echo "警告: upstream remote 不足 2 个，跟版源不完整" >&2
fi
echo "PRECHECK_OK"
