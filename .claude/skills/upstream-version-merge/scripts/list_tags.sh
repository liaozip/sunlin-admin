#!/usr/bin/env bash
# 列出上游 tag（先 fetch），供选择跟版目标。
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../../../.." && pwd)"
cd "$ROOT"
echo "fetch upstream-gitee tags ..."
git fetch upstream-gitee --tags --quiet
echo "=== 最近的上游 tag（按版本排序，含三线） ==="
git tag --list 'v*' --sort=-v:refname | head -30
echo "=== 我方基线 tag ==="
git tag --list 'baseline/*' --sort=-v:refname
echo "=== 当前 HEAD ==="
git log -1 --oneline
