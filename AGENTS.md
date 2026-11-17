# SunLin-Admin · 燊霖数智后端（SunLin-DIT）

基于 ruoyi-vue-pro `master-jdk25` 基线改造的单体底座。本文只写 agent 必须遵守的硬约束；架构原理与操作流程见 `docs/guide/`，治理规范见 `docs/governance/`。

## 技术栈（实测基线，不得臆测版本）

- JDK 25：编译必须 `JAVA_HOME=/home/liaozip/jdks/jdk25`（系统默认 java 是 17）；Maven 3.9+。
- Spring Boot 4.1.2、Spring AI 2.0.1、Flowable 8.0.0、MyBatis-Plus 3.5.17、Redisson 4.8.0、Druid 1.2.28、MapStruct 1.7.0.Beta2。
- 主库 PostgreSQL 16+（MySQL 脚本仅基线参考）；Redis 6+；对象存储 RustFS（禁 MinIO）。
- 编译 `mvn -DskipTests compile`；出包必须先删旧 jar 再 `mvn -o -DskipTests install -pl sunlin-server -am`（增量构建会跳过 repackage，导致配置/模块改动不进 jar）。
- 唯一启动入口 `sunlin-server`（jar = `sunlin-server.jar`），默认 profile `local`，端口 48080。
- 配套前端：`sunlin-admin-ui`（PC）与 `sunlin-admin-uniapp`（移动端）独立仓，API 契约与配置键三端硬联动；三端上游月度 tag 同号（`v2026.10`），跟版必须三端同期合入。

## 目录约定

- 根 pom 声明 12 个模块：`sunlin-dependencies`(BOM)、`sunlin-framework`(common + 14 starter)、`sunlin-server`、业务模块 `system/infra/bpm/report/pay/ai/ai1-springai/mp/im`。
- 已移除且不得私自恢复：`mall/member/erp/wms/crm/mes/hrm/fms/pms/oa/iot`、`yudao-ui`；需要时走 skill `upstream-module-import`。
- `script/` = 上游运维示例（jenkins/seata/sharding/sentinel/docker-compose/shell）；`scripts/` = 我方治理桥接脚本（`brand_core.py`、`brand-apply.sh`、`brand-revert.sh`、`git-push-all.sh`）。两者职责不可混用。
- 我方自有扩展约定 `com.sunlin.dit.ext.*` / `sunlin-ext-*`；新增模块必须进根 pom `<modules>`。
- 数据库：上游 `sql/` 已废弃并移除，**禁止**用它初始化；唯一初始化入口 `sunlin-db/scripts/init.sh`（空库），清演示数据 `clean-demo.sh`，规范校验 `validate.sql`。增量迁移走 `sunlin-db/migration/`。详见 `docs/guide/sql-bootstrap.md`。
- `docs/guide/` 是开发指南（原理与流程），`docs/governance/` 是治理记录；skill 正文只引用路径，不复制内容。

## 标识符映射（唯一一套，详见 docs/guide/brand-mapping.md）

| 上游 | 本仓 |
| --- | --- |
| `cn.iocoder.yudao` / `cn.iocoder.boot` | `com.sunlin.dit` |
| Maven `yudao-*` / `yudao` | `sunlin-*` / `sunlin` |
| 配置前缀 `yudao.*` / `yudao:` | `sunlin.*` / `sunlin:` |
| 应用名 `yudao-server` | `sunlin-server` |
| 前端 `yudao-ui-admin-vue3` | `sunlin-admin-ui` |
| 移动端 `yudao-ui-admin-uniapp` | `sunlin-admin-uniapp` |
| 界面标题/版权 | 燊霖数智 · SunLin-DIT |
| 镜像 | `sunlin-admin` |

**永不替换**：DB 表前缀（`system_`/`infra_`/`bpm_`）、Token Header、`@author 芋道源码`（MIT 署名）、MIT 协议文本、README 与 `docs/governance/` 中对上游出处的合法引用。

## 禁止事项（事故级）

1. 禁止向 `upstream-gitee` / `upstream-github` 推送；它们只读，仅作跟版源。
2. 禁止对已推送提交 `git commit --amend`（会导致历史分叉）；修正一律新提交。
3. 改 `application*.yaml` 后禁止只 compile 就部署；配置打进 jar，必须重打包并核对 jar 内文件。
4. 禁止引入 MinIO 或任何厂商专用存储代码；业务只依赖 FileClient 抽象与标准 S3 语义。
5. 禁止把推广外链、演示账号、上游品牌文案写回代码、SQL、配置或模板。
6. 改 `sunlin-framework` 或上游模块源码前，必须先在 `docs/governance/patch-registry.md` 登记补丁号。
7. 批量替换必须先 dry-run、只操作 git 跟踪文件，替换后按目录全量 grep 复核（含无后缀文件与非主流后缀）。
8. 引入上游仓库时必须删除 `.github/workflows/`（上游 CI/部署工作流会在私有仓自动激活并反复失败告警）；我方流水线在阶段 7 按自身标准另建。

## 提交与推送

- 提交信息遵循 Conventional Commits 并带 sign-off：`git commit -s`。
- 推送一律走 `scripts/git-push-all.sh`（GitHub 主仓 + Gitee 镜像，任一失败即整体失败）。
- 工作区改动先提交留痕，再做下一阶段任务。
