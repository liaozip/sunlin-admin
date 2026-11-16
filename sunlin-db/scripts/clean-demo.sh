#!/usr/bin/env bash
# 一键清除演示/测试数据：学完项目结构后快速回到干净开发环境。
# 用法: clean-demo.sh [dbname]   默认 sunlin_admin
# 行为：清理前自动备份（pg_dump -Fc），再执行 clean_demo_data.sql；可回滚。
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
DB="${1:-sunlin_admin}"
export PGPASSWORD="${PGPASSWORD:-SunLin@888}"
TS=$(date +%Y%m%d_%H%M%S)
BACKUP="$ROOT/backup/${DB}_pre_clean_${TS}.dump"

echo "== 目标库: $DB =="
if ! psql -h 127.0.0.1 -U sunlin_admin -d "$DB" -c 'SELECT 1' >/dev/null 2>&1; then
  echo "拒绝：无法连接数据库 $DB" >&2; exit 2
fi
echo "== [1/3] 备份到 $BACKUP =="
mkdir -p "$ROOT/backup"
pg_dump -h 127.0.0.1 -U sunlin_admin -d "$DB" -Fc -f "$BACKUP"
ls -lh "$BACKUP"
echo "== [2/3] 确认 =="
read -r -p "将清除全部演示数据（保留表结构/菜单/字典/SunLin 超管）。输入 yes 继续: " ANS
[ "$ANS" = "yes" ] || { echo "已取消"; exit 0; }
echo "== [3/3] 执行清理 =="
psql -h 127.0.0.1 -U sunlin_admin -d "$DB" -v ON_ERROR_STOP=1 -P pager=off -f "$ROOT/sunlin-db/cleanup/clean_demo_data.sql"
echo "CLEAN_OK: 已回到干净开发环境"
echo "  回滚：pg_restore -h 127.0.0.1 -U sunlin_admin -d $DB --clean $BACKUP"
