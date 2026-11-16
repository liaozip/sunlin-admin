---
name: db-baseline-init
description: 需要初始化数据库、补齐方言脚本或写增量迁移时使用，触发词「初始化数据库/补 SQL 脚本/加迁移」，不适用于业务数据修数与线上 DML。
base_version: baseline/1.0.0（上游 v2026.10 jdk25）
last_validated: 2026-11-16
owner: liaozip
---

# 数据库基线与增量迁移

## 判定树

```
要做的是表结构/初始化吗？
├─ 否（修业务数据、改单条记录）→ 不是本 skill 范围，停止。
└─ 是 → 是初始化新库吗？
   ├─ 是 → 用 sql/postgresql 基线 → 检查模块表缺口 → 配置 PG/Redis → 验证登录。
   └─ 否 → 是写我方增量迁移吗？
      ├─ 是 → 写入 sunlin-db/migration（不写上游 sql/）→ 多方言同步。
      └─ 否 → 是方言脚本变更吗？→ 所有方言一起改 → 方言一致性核验。
```

## 硬约束（不可推断，必须遵守）

- 上游 `sql/` 只作基线参考，我方增量写 `sunlin-db/migration`，禁止混写进上游目录。
- 上游 PG 基线**不完整**（仅 system/infra 核心表）；bpm/pay/mp/im/ai 表需另补，不得假设基线已含。
- Druid 的 `pool-prepared-statements: true` 与 PG 冲突，禁止开启；用 Hikari 并关闭该开关。
- FileConfig master 切换必须同时刷 `update_time`，否则缓存不失效。
- 动态加列表需表属主一致；属主错误需 DBA 处理，不在应用层绕过。
- 存储只用 FileClient 抽象 + 标准 S3 语义，禁止 MinIO 专用代码（RustFS）。
- 改 `application*.yaml` 必须重出包并核对 jar 内文件。
- 方言脚本变更必须所有方言一起改；改动先提交留痕。

## 命令（仅调用 scripts/，每行一条）

- 检查基线脚本与增量目录齐备：`bash .claude/skills/db-baseline-init/scripts/check_layout.sh`
- 核验各方言脚本表定义/演示数据一致性：`bash .claude/skills/db-baseline-init/scripts/check_dialects.sh`

## 错误处理（仅列会导致事故的分支）

- 用 MySQL 脚本初始化 PG 库 → 停止，方言不兼容。
- 初始化后模块启动报"表结构未导入" → 补缺失模块表，不得忽略。
- 登录返回间歇 500（statement 已关闭）→ 检查 PSCache 开关，未关不得继续。

## 参考（原理与流程，不在此复制）

- `docs/guide/database.md`（基线布局、PG 缺口、五个坑、方言一致性、演示数据边界）
- `docs/guide/cleanup.md`（SQL 演示行的就地中和规则）
- `docs/guide/workflows.md`（最小验证、提交留痕）
