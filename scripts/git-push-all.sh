#!/usr/bin/env bash
# 双推脚本：GitHub 主仓（origin）+ Gitee 镜像仓（origin-gitee）
# 用法:
#   scripts/git-push-all.sh            # 推 main
#   scripts/git-push-all.sh <branch>   # 推指定分支
# 规范依据: docs/governance/init-checklist.md 4.1 节
# 行为: 任一远端推送失败即整体失败（set -e），禁止"只推一半"
set -euo pipefail
BRANCH="${1:-main}"

echo "== [1/2] push origin/${BRANCH}  (GitHub 主仓) =="
git push origin "${BRANCH}" --follow-tags

echo "== [2/2] push origin-gitee/${BRANCH}  (Gitee 镜像) =="
git push origin-gitee "${BRANCH}" --follow-tags

echo "== 双推完成: ${BRANCH} -> GitHub + Gitee =="
