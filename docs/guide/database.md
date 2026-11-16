# 数据库脚本布局与初始化原理

## 基线脚本定位

上游 `sql/` 已废弃并从仓库移除——它是完整演示库，含大量已删模块数据与混乱演示账号，不能作为初始化入口。本仓唯一初始化入口是 `sunlin-db/postgresql/`（由 `sunlin-db/scripts/init.sh` 加载），增量迁移走 `sunlin-db/migration/`。跟版时若上游带回 `sql/`，保持删除。数据资产设计详见 `sql-bootstrap.md`。

## 已验证的初始化事实

- PostgreSQL 18.6 + Redis 现成；建专用账号/库后，用 `bash sunlin-db/scripts/init.sh <dbname>` 对空库一键初始化（89 张表 + 规范数据）。
- 上游 PG 脚本**不完整**：只含 system/infra 核心表，bpm/pay/mp/im/ai 模块表缺失；mp 模块每 60s 定时任务会报表缺失 ERROR（不阻塞主链路）。这是真实缺口，需按模块 SQL 补齐。
- MySQL 脚本与 PG 对等，但 MySQL 已废弃，仅作字段/方言参考。

## 关键坑（原理与原因）

1. **Druid + PG 的 PSCache 冲突**：`pool-prepared-statements: true` 会让 PG JDBC 报"statement 已经被关闭"，表现为登录间歇 500。修复是 master/slave 显式用 HikariDataSource 并关闭该开关；PG 的 prepareThreshold 由驱动管理。
2. **FileConfig 缓存**：master 切换必须同时刷 `update_time`；缓存按 `update_time` 检测变更，原生 SQL UPDATE 不改这一列就不会失效。
3. **动态加列属主**：统一入库表的动态加列需要表属主。应用连接账号与历史表属主不一致时 `ALTER TABLE` 报 `must be owner of table`，需 DBA 改属主。
4. **配置改动必须重打包**：`application*.yaml` 打进 jar，只 compile 不生效；必须删旧 jar 后 `mvn install` 重新出包，并用 `unzip -p` 核对 jar 内文件。
5. **存储抽象**：对象存储已切 RustFS（Apache 2.0），禁 MinIO（AGPLv3 商用传染风险）。端口/凭据/bucket 与旧系统保持一致，业务代码只依赖 FileClient 抽象与标准 S3 语义，不写厂商专用 API。

## 方言一致性

本仓基线统一 PostgreSQL；MySQL 脚本已废弃仅作字段参考。若未来恢复多方言支持，各方言的演示数据必须一起改；方言差异示例：SQL Server 用 `N'...'` 前缀，OceanBase 用反引号，Oracle 用 `to_date(...)`。

## 演示数据边界

SQL 基线中混有三类内容，处理方式不同：

1. 上游推广菜单（"作者动态"/"开发文档"外链）与演示租户/账号：**删除或就地中和**，因为导入后会在后台菜单与用户列表展示。
2. 外键被引用的演示行（如 `system_users` 被 `system_dept.leader_user_id`、`system_user_role`、`system_notify_message` 引用）：**就地中和用户名/昵称/邮箱**，不删行，避免破坏外键。
3. 表结构 DDL：**保留在 `sunlin-db/postgresql/01_schema.sql`**，属于我方数据资产；上游基线文件名不再保留。
