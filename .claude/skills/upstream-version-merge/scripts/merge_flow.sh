#!/usr/bin/env bash
# 跟版三步骤：revert → merge → apply。只执行变换与合并，不自动提交、不自动双推。
# 用法: merge_flow.sh <upstream-tag>
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../../../.." && pwd)"
cd "$ROOT"
TAG="${1:?用法: merge_flow.sh <upstream-tag>}"
BR=$(git branch --show-current)

if [ -n "$(git status --porcelain)" ]; then
  echo "拒绝: 工作区不干净" >&2; exit 2
fi
if [ "$BR" = "main" ]; then
  echo "拒绝: 禁止在 main 直接跟版，请先建临时分支" >&2; exit 3
fi
if ! git rev-parse -q --verify "refs/tags/$TAG" >/dev/null; then
  echo "拒绝: tag $TAG 不存在，先运行 list_tags.sh" >&2; exit 4
fi

echo "step 1/3: brand-revert.sh all"
bash scripts/brand-revert.sh all
echo "step 2/3: merge $TAG（文案类冲突必须人工解决）"
git merge --no-edit "$TAG" || {
  echo "MERGE_CONFLICT: 请人工解决冲突（尤其文案类）后 git add + git commit，再手动执行 step 3" >&2
  exit 5
}
echo "step 3/3: brand-apply.sh all"
bash scripts/brand-apply.sh all
echo "MERGE_FLOW_DONE: 接下来按 docs/guide/workflows.md 最小验证清单执行"
echo "  验证通过后：git commit -s → 合回 main → scripts/git-push-all.sh"
