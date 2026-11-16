# 我方增量迁移目录

上游 `sql/` 已废弃；所有我方增量 DDL/DML 写在本目录，按版本顺序命名：

```
V1.0.0__description.sql
V1.1.0__description.sql
```

规则：只写 PostgreSQL 原生语法；信创库变更先在 `postgresql/` 改基准，再用 `scripts/gen_dialects.py` 重新生成方言。执行前先备份，脚本需可重复执行或记录已执行版本。

基线 baseline/1.0.0 | 2026-11-17 | liaozip
