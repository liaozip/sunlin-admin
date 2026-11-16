#!/usr/bin/env bash
# 薄封装：委托权威校验 sunlin-db/scripts/validate.sql
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../../../.." && pwd)"
DB="${1:-sunlin_admin}"
export PGPASSWORD="${PGPASSWORD:-SunLin@888}"
psql -h 127.0.0.1 -U sunlin_admin -d "$DB" -v ON_ERROR_STOP=1 -P pager=off -f "$ROOT/sunlin-db/scripts/validate.sql"
