#!/usr/bin/env bash
# 品牌桥接：上游命名 → sunlin 命名（跟版 merge 上游后执行；幂等可重放）
# 用法: scripts/brand-apply.sh [pkg|cfg|all]   默认 all
# 规范依据: docs/governance/init-checklist.md；流程见阶段 8 上游升级 SOP
set -euo pipefail
cd "$(dirname "$0")/.."
python3 scripts/brand_core.py apply "${1:-all}"
echo "== brand-apply 完成，请执行编译验证后提交 =="
