#!/usr/bin/env bash
# 核验各方言基线的关键表定义数量与推广/演示残留计数是否一致：只读。
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../../../.." && pwd)"
cd "$ROOT"
echo "方言脚本 | CREATE TABLE 数 | 推广/演示残留数"
echo "--- | --- | ---"
for f in sql/*/ruoyi-vue-pro*.sql; do
  [ -f "$f" ] || continue
  tables=$(grep -ci 'CREATE TABLE' "$f" || true)
  demo=$(grep -ciE 'iocoder\.cn|zsxq|作者动态|开发文档|yuanma|芋道' "$f" || true)
  printf '%s | %s | %s\n' "$f" "$tables" "$demo"
done
echo "判读：各方言 CREATE TABLE 数应相近；推广/演示残留应全部为 0（已清理后）。"
