#!/usr/bin/env bash
# 检查 codegen 模板与断言基线的一致性风险：只读。
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../../../.." && pwd)"
cd "$ROOT"
TPL="sunlin-module-infra/src/main/resources/codegen"
FIX="sunlin-module-infra/src/test/resources/codegen"
TABLE="sunlin-module-infra/src/test/resources/codegen/table"

echo "=== 1) 模板/基线中残留的上游标识符（应为 0） ==="
OUT=$(git grep -inE 'yudao|iocoder|cn/iocoder' -- "$TPL" "$FIX" 2>/dev/null || true)
[ -n "$OUT" ] && echo "$OUT" | head -20 || echo "  0 命中"

echo "=== 2) 基线中 www.example.com（应为 0，统一 example.com） ==="
N=$(grep -rl 'www\.example\.com' "$FIX" 2>/dev/null | wc -l || true)
echo "  命中文件数: $N"

echo "=== 3) table.json 的 author 取值 ==="
grep -rh '"author"' "$TABLE" 2>/dev/null | sort -u | head -5

echo "=== 4) 基线中 @author 取值分布（应与上一步一致） ==="
grep -rh '@author' "$FIX" 2>/dev/null | sed 's/^[[:space:]]*//' | sort | uniq -c | head -5

echo "=== 5) 无后缀基线文件数（确认按目录遍历的必要性） ==="
find "$FIX" -type f ! -name '*.*' | wc -l
