# SunLin-DIT · opengauss 方言 Schema

## 定位

本目录是以**我方 PostgreSQL 标准库**（`sunlin-db/postgresql/01_schema.sql`，89 张表）为基准转换的信创库方言脚本，**不含任何上游演示数据**。上游原 `sql/opengauss/ruoyi-vue-pro*.sql` 已废弃删除。

## 内容

- `schema.sql` — 完整 DDL：89 表 / 139 约束（88 主键 + 47 外键 + 4 唯一）/ 45 序列 / 162 索引。字段注释以注释语句列出，按需执行。
- 达梦（dm8）另含 `flowable-patch-6.8.0/`、`flowable-patch-8.0.0/`（Liquibase DM8 方言 SPI 适配源码）与 `flowable-patch-tests/`（独立测试工程）。

## 部署

默认库名 `opengauss`、端口 `5432`，实际按现场调整：

```bash
# 用目标库客户端执行 schema.sql（首次部署须先实测校验）
<client> -h <host> -P 5432 -U <user> -d opengauss -f sunlin-db/opengauss/schema.sql
```

数据初始化：按 `sunlin-db/postgresql/02~06` 的规范数据集翻译为本方言后注入（当前仅 PG 原生版可直接用 `init.sh`）。

## 校验要点

1. 表数 89、外键 47、唯一约束 4 与我方标准库一致；
2. 方言差异：时间戳/大对象/布尔/自增序列按目标库语义转换（见 schema.sql 头部说明）；
3. 达梦 Flowable  Liquibase 补丁须随 bpm 模块一起打包（见 flowable-patch-tests/README.md）；
4. 首次部署在目标库实测 DDL 与 Spring 启动，结果回填本 README。

基线 baseline/1.0.0 | 2026-11-17 | liaozip
