#!/usr/bin/env bash
# 品牌桥接：sunlin 命名 → 上游命名（跟版 merge 之前在临时分支执行）
# 用法: scripts/brand-revert.sh [pkg|cfg|all]   默认 all
# 流程（阶段 8 SOP）: 新建临时分支 → 本脚本 → merge upstream tag → scripts/brand-apply.sh → 验证 → 合入 main
set -euo pipefail
cd "$(dirname "$0")/.."
python3 scripts/brand_core.py revert "${1:-all}"
echo "== brand-revert 完成（仅在临时分支上使用，禁止提交到 main） =="
