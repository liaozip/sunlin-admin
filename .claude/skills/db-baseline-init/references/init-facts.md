# 初始化事实速查（权威在 docs/guide/database.md）

## 已验证环境

- PostgreSQL 18.6、Redis（requirepass 已设）；专用账号/库独立于 bill-ocr 项目。
- `sql/postgresql/ruoyi-vue-pro.sql` 初始化出 49 张核心表（仅 system/infra）。
- 应用 `application-local.yaml` 切 PG + Redis；登录 `SunLin/SunLin@888` code 0。

## 缺口与坑

| 现象 | 原因 | 处理 |
| --- | --- | --- |
| mp 模块每 60s 报缺表 ERROR | 上游 PG 脚本不含 mp/bpm/pay/im/ai 表 | 按模块 SQL 补齐，不忽略 |
| 登录间歇 500 "statement 已关闭" | Druid PSCache 与 PG 驱动冲突 | Hikari + `pool-prepared-statements: false` |
| 切 FileConfig master 后仍读旧配置 | 缓存按 `update_time` 检测，原生 UPDATE 未刷新 | UPDATE 时同时刷 `update_time` |
| 动态加列报 `must be owner of table` | 表属主与应用连接账号不一致 | DBA 改表属主 |
| 改 yaml 后重启仍用旧配置 | 配置打进 jar，增量构建跳过 repackage | 删旧 jar 后 `mvn install` 重新出包，核对 jar 内 yaml |

## 方言注意

- SQL Server：`N'...'` 字符串前缀。
- OceanBase：反引号标识符。
- Oracle：`to_date('...', 'SYYYY-MM-DD HH24:MI:SS')`。
- 清洗演示数据时必须覆盖这些形态，不能只用 PostgreSQL 语法的替换。
