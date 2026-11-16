#!/usr/bin/env bash
# 从上游 tag 检出模块目录（不自动改 pom、不自动替换品牌）。用法: fetch_module.sh <module> <upstream-tag>
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../../../.." && pwd)"
cd "$ROOT"
MODULE="${1:?用法: fetch_module.sh <module> <upstream-tag>}"
TAG="${2:?用法: fetch_module.sh <module> <upstream-tag>}"
SRC="yudao-module-$MODULE"
DST="sunlin-module-$MODULE"

if [ -e "$DST" ]; then
  echo "拒绝: $DST 已存在，禁止覆盖" >&2
  exit 2
fi
if ! git rev-parse -q --verify "refs/tags/$TAG" >/dev/null; then
  echo "拒绝: 上游 tag $TAG 不存在，先 git fetch upstream-gitee --tags" >&2
  exit 3
fi
if ! git cat-file -e "$TAG:$SRC" 2>/dev/null; then
  echo "拒绝: tag $TAG 中不存在目录 $SRC，请核对模块名（上游前缀 yudao-module-）" >&2
  exit 4
fi

echo "检出 $TAG:$SRC → $DST（仅目录，不含 pom 声明与品牌替换，需人工继续）"
git archive "$TAG" "$SRC" | tar -x -C "$ROOT"
mv "$SRC" "$DST"
echo "已检出。后续必需步骤："
echo "  1) 根 pom <modules> 加入 $DST"
echo "  2) bash scripts/brand-apply.sh pkg"
echo "  3) 按 docs/guide/cleanup.md 评估演示代码与推广残留"
echo "  4) 按 docs/guide/workflows.md 最小验证后再合回 main"
