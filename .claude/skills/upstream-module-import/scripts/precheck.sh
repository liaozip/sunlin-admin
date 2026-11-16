#!/usr/bin/env bash
# 引入模块前置检查：只读，不修改仓库。用法: precheck.sh <module>
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../../../.." && pwd)"
cd "$ROOT"
MODULE="${1:?用法: precheck.sh <module>}"
REMOVED="mall member erp wms crm mes hrm fms pms oa iot yudao-ui"

echo "[1] 当前分支: $(git branch --show-current)"
echo "[2] 工作区: $(git status --porcelain | wc -l) 处未提交改动"
if echo " $REMOVED " | grep -qw "$MODULE"; then
  echo "[3] $MODULE 在已移除清单: 是（符合引入条件）"
else
  echo "[3] $MODULE 在已移除清单: 否 —— 若为自研模块请停止使用本 skill"
fi
if [ -d "sunlin-module-$MODULE" ]; then
  echo "[4] 目标目录 sunlin-module-$MODULE 已存在: 是 —— 禁止覆盖，转人工差异分析"
  exit 2
else
  echo "[4] 目标目录 sunlin-module-$MODULE 已存在: 否"
fi
if [ -n "$(git status --porcelain)" ]; then
  echo "[5] 工作区不干净，请先提交留痕再引入"
  exit 3
fi
echo "PRECHECK_OK: 可从 main 建临时分支后继续"
