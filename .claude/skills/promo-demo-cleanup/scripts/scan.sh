#!/usr/bin/env bash
# 只读扫描推广/演示残留。排除合法保留项（署名/出处/桥接脚本）。
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../../../.." && pwd)"
cd "$ROOT"
PAT='yudao|iocoder\.cn|zsxq|zhijiantianya|YunaiV|javayuanma|cn/iocoder|cn\.iocoder|xingyu4j|yuanma|芋艿|芋道'
EXC=( ':!README.md' ':!LICENSE' ':!docs/governance/**' ':!scripts/brand_core.py' )

echo "=== 残留扫描（合法保留项已排除） ==="
OUT=$(git grep -inE "$PAT" -- . "${EXC[@]}" 2>/dev/null | grep -v '@author' || true)
if [ -z "$OUT" ]; then
  echo "  0 命中"
else
  echo "$OUT" | wc -l | xargs echo "  命中数:"
  echo "$OUT" | head -40
fi
echo "=== 说明 ==="
echo "  命中需按 docs/guide/cleanup.md 判定 A/B 类；B 类不得删除。"
