#!/usr/bin/env bash
# SunLin-DIT 规范化初始化：对空库加载 schema + 规范数据。
# 用法: init.sh [dbname]   默认 sunlin_admin
# 注意：本脚本面向【空库】；非空库请先跑 clean-demo.sh 或手工清理。
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
DB="${1:-sunlin_admin}"
export PGPASSWORD="${PGPASSWORD:-SunLin@888}"
PSQL="psql -h 127.0.0.1 -U sunlin_admin -d $DB -v ON_ERROR_STOP=1 -P pager=off"

echo "== 目标库: $DB =="
if ! psql -h 127.0.0.1 -U sunlin_admin -d "$DB" -c 'SELECT 1' >/dev/null 2>&1; then
  echo "拒绝：无法连接数据库 $DB，请先创建空库" >&2; exit 2
fi
TABLES=$(psql -h 127.0.0.1 -U sunlin_admin -d "$DB" -tAc "SELECT count(*) FROM information_schema.tables WHERE table_schema='public' AND table_type='BASE TABLE'")
if [ "$TABLES" -gt 0 ]; then
  echo "拒绝：库 $DB 已有 $TABLES 张表，本脚本仅用于空库初始化" >&2
  echo "  如需重建：先 drop 空库，或在已有库上跑 clean-demo.sh" >&2
  exit 3
fi

for f in 01_schema 02_dictionary 03_menu 04_organization 05_configuration 06_notice 07_module_tables; do
  echo "== 加载 $f.sql =="
  $PSQL -q -f "$ROOT/sunlin-db/postgresql/$f.sql"
done
echo "INIT_OK: $DB 已按规范初始化（保留模块菜单/字典 + 规范演示数据）"
echo "  超管：SunLin / SunLin@888；其余演示账号密码 SunLin@888"
