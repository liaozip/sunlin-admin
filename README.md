<div align="center">
  <img src="docs/assets/banner.svg" alt="SunLin-Admin · 燊霖数智企业级后端底座" width="100%">
</div>

<p align="center">
  <img height="20" alt="JDK 25" src="https://img.shields.io/badge/JDK-25-1F6FEB?style=flat-square&amp;labelColor=0B1220&amp;logo=openjdk&amp;logoColor=white">
  <img height="20" alt="Spring Boot 4.1.2" src="https://img.shields.io/badge/Spring%20Boot-4.1.2-6DB33F?style=flat-square&amp;labelColor=0B1220&amp;logo=springboot&amp;logoColor=white">
  <img height="20" alt="PostgreSQL 16+" src="https://img.shields.io/badge/PostgreSQL-16%2B-4169E1?style=flat-square&amp;labelColor=0B1220&amp;logo=postgresql&amp;logoColor=white">
  <img height="20" alt="Redis 6+" src="https://img.shields.io/badge/Redis-6%2B-DC382D?style=flat-square&amp;labelColor=0B1220&amp;logo=redis&amp;logoColor=white">
  <img height="20" alt="Flowable 8.0.0" src="https://img.shields.io/badge/Flowable-8.0.0-0B7DB5?style=flat-square&amp;labelColor=0B1220">
  <img height="20" alt="License MIT" src="https://img.shields.io/badge/License-MIT-EAB308?style=flat-square&amp;labelColor=0B1220">
</p>

<p align="center">
  <b>单体多模块 · 一次编译 · 一个进程 · 支撑 3~5 年自主演进</b><br>
  <sub>基线 <code>baseline/1.0.0</code> ← ruoyi-vue-pro <code>v2026.10(jdk25)</code> @ <code>67be917c</code> · 唯一入口 <code>sunlin-server</code> · <code>:48080</code></sub>
</p>

---

## ▍ 01 · 项目定位

**SunLin-DIT（燊霖数智）** 是一套面向长期自主演进的企业级单体多模块底座：运行基座为 JDK 25 + Spring Boot 4，保留系统、基础设施、工作流、报表、支付、公众号、AI、IM 九大业务模块，裁剪掉不需要的十一个模块，并把品牌标识、数据资产、文档体系与 AI 代理约束一并规范化。

- **单体优先** —— 一次编译、一个进程、一个 `sunlin-server.jar`，运维与排障面收敛；不为"看起来先进"引入微服务拆分。
- **治理优先** —— 上游可跟版（季度窗口）、品牌可重放（双向幂等脚本）、改动可追溯（补丁登记 + Conventional Commits）。
- **合规优先** —— MIT 协议与上游署名原样保留；上游演示数据、推广外链、演示账号在数据资产层彻底清理。

> **本仓是治理权威**：账号体系、API 契约、提交与跟版规范以 `AGENTS.md` + `docs/governance/` 为准。配套前端 [sunlin-admin-ui](https://github.com/liaozip/sunlin-admin-ui)。

## ▍ 02 · 核心能力

| 模块 | 关键能力 |
|---|---|
| `system` | 用户 / 角色 / 菜单 / 部门 / 岗位 / 字典；SaaS 多租户与租户套餐；OAuth 2.0 与三方登录；登录与操作日志、站内信 |
| `infra` | 代码生成（单表 · 树表 · 主子表 → Java / Vue / SQL / 单测）；参数配置；定时任务；文件服务（本地 · 数据库 · S3）；API 文档与日志；多数据源；WebSocket；监控中心 |
| `bpm` | Flowable 8 流程模型与定义、审批中心、动态表单、用户分组、会签 / 或签；附达梦 Liquibase 方言补丁源码 |
| `report` | 报表设计器（JimuReport）、大屏设计器（GoView）、仪表盘设计器 |
| `pay` | 支付应用与商户、支付 / 退款 / 转账订单、回调通知、钱包 |
| `mp` | 公众号账号、粉丝与标签、素材与菜单、自动回复、模板消息、数据统计 |
| `im` | 私聊 / 群聊 / 频道 / 通话（LiveKit）、敏感词、表情与统计 |
| `ai` · `ai1-springai` | AI 对话 / 绘画 / 写作 / 音乐 / 思维导图 / 知识库 / 工作流；Spring AI 2.0.1 独立实现（智能体 / 技能 / MCP / 记忆） |

## ▍ 03 · 技术架构

```text
┌─ SUNLIN-SERVER       Spring Boot 4.1.2 · JDK 25 · HTTP :48080
│
├─ FRAMEWORK           common + 14 starters
│                      security · mybatis-plus · redis · flowable · rustfs
│
├─ BUSINESS MODULES    system · infra · bpm · report
│                      pay · mp · im · ai · ai1-springai
│
└─ DATA LAYER          PostgreSQL 16+ (89 tables) · 5 dialects
                       Redis 6+ · RustFS (S3 compatible)
```

依赖方向自上而下：业务模块只依赖 `sunlin-framework` 的 starter，模块之间不互相依赖；所有存储访问统一走框架抽象（`FileClient`、多数据源、Redis 客户端），业务代码不绑定具体厂商。

## ▍ 04 · 技术栈

**运行基座（实测版本）**

| 组件 | 版本 | 组件 | 版本 |
|---|---|---|---|
| JDK | 25 | Spring Boot | 4.1.2 |
| Spring AI | 2.0.1 | MyBatis-Plus | 3.5.17 |
| Flowable | 8.0.0 | Redisson | 4.8.0 |
| Druid | 1.2.28 | Dynamic Datasource | 4.6.0 |
| Springdoc | 3.1.1 | Knife4j | 4.5.0 |
| MapStruct | 1.7.0.Beta2 | Lombok | 1.18.48 |
| Velocity | 2.4.1 | Maven `revision` | 1.0.0-SNAPSHOT |

**工程模块（根 pom 12 个）**

| 模块 | 职责 |
|---|---|
| `sunlin-dependencies` | 依赖版本管理（BOM） |
| `sunlin-framework` | 框架扩展：`common` + 14 个 starter |
| `sunlin-server` | 唯一启动入口 |
| `sunlin-module-system` / `infra` | 系统功能 / 基础设施 |
| `sunlin-module-bpm` / `report` | 工作流 / 报表 |
| `sunlin-module-pay` / `mp` | 支付 / 微信公众号 |
| `sunlin-module-im` / `ai` / `ai1-springai` | 即时通讯 / AI / Spring AI |

## ▍ 05 · 快速开始

前置：JDK 25（本机 `~/jdks/jdk25`，系统默认 java 17 不可用）、Maven 3.9+、PostgreSQL 16+、Redis 6+。

```bash
# 0 · 获取代码
git clone git@github.com:liaozip/sunlin-admin.git && cd sunlin-admin

# 1 · 编译（必须指定 JDK 25）
JAVA_HOME=~/jdks/jdk25 mvn -DskipTests compile

# 2 · 初始化空库（唯一入口，默认库 sunlin_admin）
bash sunlin-db/scripts/init.sh sunlin_admin

# 3 · 规范校验（8 项闸门全绿）
psql -h 127.0.0.1 -U sunlin_admin -d sunlin_admin -f sunlin-db/scripts/validate.sql

# 4 · 出包（先删旧 jar，否则增量构建会跳过 repackage）
rm -f sunlin-server/target/sunlin-server.jar*
JAVA_HOME=~/jdks/jdk25 mvn -o -DskipTests install -pl sunlin-server -am

# 5 · 启动
java -jar sunlin-server/target/sunlin-server.jar     # http://127.0.0.1:48080
```

> **默认账号** `SunLin / SunLin@888`，租户「燊霖数智」。仅用于本地开发，生产部署前必须修改。
>
> **前端** 在 [sunlin-admin-ui](https://github.com/liaozip/sunlin-admin-ui) 仓库执行 `pnpm run dev-server` → `http://localhost:5173`。

需要干净环境时执行 `bash sunlin-db/scripts/clean-demo.sh`：自动备份并二次确认，保留表结构、菜单、字典与超管。

## ▍ 06 · 目录结构

```text
sunlin-admin/
├── sunlin-server/         唯一启动入口（sunlin-server.jar）
├── sunlin-framework/      common + 14 个 starter
├── sunlin-dependencies/   依赖版本 BOM
├── sunlin-module-*/       9 个业务模块
├── sunlin-db/             PG 标准库 · 五方言 schema · 初始化与校验脚本
├── scripts/               品牌桥接（brand-apply / brand-revert）与双推脚本
├── docs/guide/            架构原理与流程（唯一权威，7 篇）
├── docs/governance/       版本映射 · 提交规范 · 补丁登记 · 初始化清单
├── docs/assets/           README 品牌头图
├── .claude/skills/        6 个项目级代理技能
└── AGENTS.md              AI 代理硬约束（技术栈 / 目录 / 映射 / 禁令）
```

## ▍ 07 · 工程治理

| 约束 | 事实与强制手段 |
|---|---|
| 品牌 | 唯一映射表；`brand-apply.sh` / `brand-revert.sh` 双向幂等 |
| 上游 | remote 只读，季度窗口；`upstream-version-merge` skill |
| 框架 | 改动前登记 `patch-registry.md` 补丁号 |
| 提交 | Conventional Commits + `-s` sign-off |
| 推送 | `git-push-all.sh` 双仓同步，任一失败即整体失败 |
| 数据 | `sunlin-db/scripts/init.sh` 唯一入口，上游 `sql/` 已移除 |

> **事故级禁止**：向 `upstream-*` 推送 · 对已推送提交 `--amend` · 改配置后只 `compile` 就部署（配置打进 jar，必须重打包并核对）· 引入 MinIO 或厂商专用存储代码。

**代理技能**（`.claude/skills/`）：`upstream-version-merge` · `upstream-module-import` · `brand-replace` · `promo-demo-cleanup` · `sql-bootstrap` · `codegen-fixture-sync`。

## ▍ 08 · 生态与版本

**版本配对**

| 层 | 本仓版本 | 上游基线 | 锚点 tag |
|---|---|---|---|
| 后端 | `sunlin-v1.0.0` | ruoyi-vue-pro `v2026.10(jdk25)` @ `67be917c` | `baseline/1.0.0` |
| 前端 | `sunlin-ui-v1.0.0` | yudao-ui-admin-vue3 `v2026.10` @ `283486d` | `baseline/ui-1.0.0` |
| 移动端 | `sunlin-uiapp-v1.0.0` | yudao-ui-admin-uniapp `v2026.10` @ `0b5230e` | `baseline/uiapp-1.0.0` |

版本规则：`X` = 换线 / 不兼容重构，`Y` = 一次上游跟版，`Z` = 自有修复；前后端**同期跟版**，避免接口契约漂移。详见 `docs/governance/version-map.md`。

**数据库与信创支持**

| 类别 | 支持与说明 |
|---|---|
| 主库 | PostgreSQL 16+；`sunlin-db/postgresql/` 151 张表 + 规范数据 |
| 信创库 | 达梦 DM8 / 金仓 / 瀚高 / openGauss / OceanBase，`sunlin-db/{dm8,kingbase,...}/schema.sql` |
| 达梦补丁 | Flowable 6.8 / 8.0 Liquibase SPI，`sunlin-db/dm8/flowable-patch-*` |
| 存储 | RustFS（S3 兼容）/ 本地 / 数据库，只依赖 `FileClient` 抽象 |
| 缓存 | Redis 6+；Token、字典、配置与分布式锁 |

> 方言脚本为静态转换产物，首次在目标库部署须实测 DDL 与 Spring 启动；增量迁移统一写 `sunlin-db/migration/`。

## ▍ 09 · 致谢与许可

本项目基于 [ruoyi-vue-pro](https://github.com/YunaiV/ruoyi-vue-pro)（[芋道源码](https://doc.iocoder.cn)，MIT License）构建，保留模块的框架设计与代码沿用其成果，在此致谢。上游演示数据、推广信息与外链已按 MIT 合规边界清理；修改与裁剪记录见 `docs/governance/` 与 git 历史。

本仓库沿用 [MIT License](LICENSE)，协议文件与源码中 `@author 芋道源码` 等上游署名按许可要求原样保留。
