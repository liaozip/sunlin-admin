#!/usr/bin/env bash
# 替换后全量复核：只读，检查品牌标识符是否残留（含无后缀文件）。
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../../../.." && pwd)"
cd "$ROOT"
FAIL=0

# 文档类（AGENTS/docs/.claude）会引用这些词做说明，属合法内容，不纳入残留判定
EXC=( ':!README.md' ':!LICENSE' ':!AGENTS.md' ':!docs/**' ':!.claude/**' ':!scripts/brand_core.py' )

echo "=== 1) cn.iocoder（应仅剩 brand_core.py 的反向映射） ==="
HITS=$(git grep -n 'cn\.iocoder' -- . "${EXC[@]}" 2>/dev/null || true)
if [ -n "$HITS" ]; then echo "$HITS" | head -20; FAIL=1; else echo "  0 命中（合法范围外）"; fi

echo "=== 2) yudao 标识符（合法出处外应为 0） ==="
HITS=$(git grep -in 'yudao' -- . "${EXC[@]}" 2>/dev/null | grep -v '@author' || true)
if [ -n "$HITS" ]; then echo "$HITS" | head -20; FAIL=1; else echo "  0 命中（合法范围外）"; fi

echo "=== 3) 无后缀文件的 META-INF/services 是否纳入 ==="
SVC=$(find . -path '*/META-INF/services/*' -type f -not -path './.git/*' -not -path '*/target/*' | wc -l)
echo "  services 文件数: $SVC（这些文件含点文件名，脚本必须纳入）"

if [ "$FAIL" -ne 0 ]; then
  echo "VERIFY_FAIL: 存在品牌残留，不得提交" >&2
  exit 2
fi
echo "VERIFY_OK"
