#!/usr/bin/env bash
# 清理后复核：残留应为 0（合法保留项除外）。只读。
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../../../.." && pwd)"
cd "$ROOT"
PAT='yudao|iocoder\.cn|zsxq|zhijiantianya|YunaiV|javayuanma|cn/iocoder|cn\.iocoder|xingyu4j|yuanma|芋艿|芋道'
# 文档类（AGENTS/docs/.claude）引用这些词做说明，属合法内容，不纳入残留判定
EXC=( ':!README.md' ':!LICENSE' ':!AGENTS.md' ':!docs/**' ':!.claude/**' ':!scripts/brand_core.py' )
OUT=$(git grep -inE "$PAT" -- . "${EXC[@]}" 2>/dev/null | grep -v '@author' || true)
if [ -n "$OUT" ]; then
  echo "VERIFY_FAIL: 仍有残留" >&2
  echo "$OUT" | head -30 >&2
  exit 2
fi
echo "VERIFY_OK: 0 残留（合法保留项除外）"
