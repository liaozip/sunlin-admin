#!/usr/bin/env bash
# 薄封装：委托权威实现 sunlin-db/scripts/clean-demo.sh
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../../../.." && pwd)"
exec bash "$ROOT/sunlin-db/scripts/clean-demo.sh" "${1:-sunlin_admin}"
