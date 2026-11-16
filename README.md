<h1 align="center">SunLin-Admin · 燊霖数智后端</h1>

<p align="center">
 <img src="https://img.shields.io/badge/JDK-25-blue.svg" alt="JDK 25">
 <img src="https://img.shields.io/badge/Spring%20Boot-4.1.2-brightgreen.svg" alt="Spring Boot 4.1.2">
 <img src="https://img.shields.io/badge/PostgreSQL-16%2B-blue.svg" alt="PostgreSQL">
 <img src="https://img.shields.io/badge/License-MIT-yellow.svg" alt="MIT">
</p>

**燊霖数智 · SunLin-DIT** 单体多模块企业级开发底座，基于 [ruoyi-vue-pro](https://github.com/YunaiV/ruoyi-vue-pro)（`master-jdk25` 线，基线 `v2026.10(jdk25)`，MIT 协议）二次开发与长期治理。保留系统功能、基础设施、工作流、支付、报表、公众号、AI、IM 八大业务模块，移除商城/会员/ERP/WMS/CRM/MES/HRM/FMS/PMS/OA/IoT 等模块，数据资产、品牌标识符与上游演示数据已完成规范化重建。

> 本仓是后端治理权威：账号体系、API 契约、提交/跟版规范以本仓 `docs/governance/` 与 `AGENTS.md` 为准。
> 配套前端：[sunlin-admin-ui](https://github.com/liaozip/sunlin-admin-ui)。

## 🐶 新手必读

- 本地联调地址：后端 `http://127.0.0.1:48080`，前端 `http://127.0.0.1:5273`（跨机把 127.0.0.1 换成服务器 IP）。
- 默认账号：`SunLin / SunLin@888`（唯一超管，租户「燊霖数智」；其余演示账号密码同为 `SunLin@888`，生产部署前必须修改）。
- 启动文档：本文「快速开始」+ `docs/governance/init-checklist.md`。
- 原理与流程：`docs/guide/`；治理事实：`docs/governance/`；AI 代理约束：`AGENTS.md` 与 `.claude/skills/`。

## 🐰 版本说明

| 版本 | 分支 / 基线 | 说明 |
|---|---|---|
| 上游完整版 | `master-jdk25` / `v2026.10(jdk25)` | JDK 25 + Spring Boot 4.x，本仓跟版源 |
| 本仓基线 | `main` / `baseline/1.0.0` | 对齐上游 `v2026.10(jdk25)` commit `67be917c`，锚点 tag 永不移动 |
| 本仓版本 | `sunlin-vX.Y.Z` | X=换线/不兼容重构，Y=一次上游跟版，Z=自有修复（详见 `docs/governance/version-map.md`） |

## 🐯 平台简介

- 单体多模块架构，支撑 3~5 年自主演进，不引入微服务拆分；唯一启动入口 `sunlin-server`（`sunlin-server.jar`）。
- 主库 PostgreSQL 16+；缓存 Redis 6+；对象存储 RustFS（S3 兼容，禁 MinIO）。
- 权限：Spring Security + Token + Redis，多终端认证、SSO 单点登录、动态菜单与按钮级权限、SaaS 多租户与数据范围。
- 工作流 Flowable 8.0.0，动态表单、在线设计、会签/或签、多种任务分配，支持信创库 Liquibase 方言适配源码（达梦）。
- 基础设施：代码生成器（Java/Vue/SQL/单测）、配置管理、定时任务、文件服务、WebSocket、API 日志、监控中心。
- AI：传统 AI 模块 + Spring AI 2.0.1 双实现；IM：私聊/群聊/频道/通话（LiveKit）。
- 数据资产自持：`sunlin-db/` 提供 PG 标准库、五方言信创 schema、规范演示数据与一键清除/校验脚本。
- 上游可跟随：`scripts/brand-apply.sh` / `brand-revert.sh` 双向桥接 + 补丁登记表 + 六个项目级 skill，季度跟版窗口。

## 🐲 信创兼容与数据库支持

| 类别 | 支持情况 | 说明 |
|---|---|---|
| 主推关系库 | PostgreSQL 16+ | 标准库 `sunlin-db/postgresql/`（89 表 + 规范数据），唯一初始化入口 |
| 国产关系库 | 达梦 DM8、人大金仓 KingBaseES、瀚高 HighGo、openGauss、OceanBase | `sunlin-db/{dm8,kingbase,highgo,opengauss,oceanbase}/schema.sql`，以 PG 标准库为基准生成，零演示数据 |
| 达梦 Flowable | 6.8.0 / 8.0.0 Liquibase SPI 补丁与测试工程 | `sunlin-db/dm8/flowable-patch-*`，参考资产，按需引入 |
| 对象存储 | RustFS（S3 兼容）、本地、数据库 | 业务只依赖 FileClient 抽象与标准 S3 语义，禁 MinIO 专用代码 |
| 缓存 | Redis 6+ | - |

方言脚本为静态转换产物，首次在目标库部署须实测 DDL 与 Spring 启动；增量迁移统一写 `sunlin-db/migration/`，上游 `sql/` 已废弃移除。

## 🐳 项目关系

### 后端项目（本仓）

- GitHub 主仓：`git@github.com:liaozip/sunlin-admin.git`；Gitee 镜像：`git@gitee.com:liaozip/sunlin-admin.git`。
- 推送一律走 `scripts/git-push-all.sh`（两仓同步，任一失败即整体失败）；`upstream-gitee` / `upstream-github` 只读，永不推送。

### 前端项目

- 仓库：[sunlin-admin-ui](https://github.com/liaozip/sunlin-admin-ui)（私有仓，同时镜像到 Gitee），Vue 3.5.34 + Vite 8.1.4 + Element Plus 2.13.7。
- 前后端 API 契约与配置键（如 `sunlin.im.*`）硬联动，跟版必须同期合入同名上游 tag。

## 😎 开源协议

- 本仓库沿用 [MIT License](LICENSE)，协议文件保持上游原样。
- 基于 [ruoyi-vue-pro](https://github.com/YunaiV/ruoyi-vue-pro)（MIT）构建，保留源码中 `@author 芋道源码` 等上游署名；致谢与出处见本文末。

## 🐼 内置功能

### 系统功能（system）

| 功能 | 说明 |
|---|---|
| 用户 / 角色 / 菜单 | 账号体系与 RBAC、数据范围权限、动态菜单与按钮权限 |
| 部门 / 岗位 / 字典 | 树形组织、职务管理、数据字典 |
| 租户管理 | SaaS 多租户、租户套餐与隔离 |
| OAuth 2.0 / 三方登录 | SSO 单点登录、微信/钉钉等社会化登录 |
| 审计日志 / 消息中心 | 登录与操作日志、站内信与通知 |

### 基础设施（infra）

| 功能 | 说明 |
|---|---|
| 代码生成 | 单表/树表/主子表，生成 Java、Vue、SQL 与单元测试 |
| 配置管理 / 定时任务 | 动态配置、在线调度与执行日志 |
| 文件服务 | 本地 / 数据库 / S3（RustFS）存储 |
| API 接口 / API 日志 | Swagger 文档、访问与异常日志 |
| 数据源配置 / WebSocket / 监控中心 | 多数据源、实时通信、系统监控 |

### 工作流程（bpm）

基于 Flowable 8.0.0：流程模型设计与部署、审批中心、动态表单、用户分组；附达梦 Liquibase 方言补丁源码与独立测试工程。

### 支付（pay） / 报表（report）

支付应用、商户、支付订单、退款订单、回调通知、钱包与转账订单；报表设计器、大屏设计器、仪表盘设计器。

### 微信公众号（mp） / IM 即时通讯（im）

公众号账号、标签、粉丝、消息、素材、菜单、自动回复与模版消息；IM 数据统计、敏感词、表情、私聊、群聊、通话记录与频道管理。

### AI 大模型（ai / ai1-springai）

AI 对话、绘画、写作、音乐、思维导图、知识库、工作流；Spring AI 2.0.1 独立实现随 AI 模块保留。

## 🐨 技术栈

### 模块

| 模块 | 说明 |
|---|---|
| `sunlin-dependencies` | 依赖版本管理（BOM） |
| `sunlin-framework` | 框架扩展：common + 14 个 starter |
| `sunlin-server` | 唯一启动入口 |
| `sunlin-module-system` / `infra` | 系统功能 / 基础设施 |
| `sunlin-module-bpm` / `report` | 工作流 / 报表 |
| `sunlin-module-pay` / `mp` | 支付 / 微信公众号 |
| `sunlin-module-im` / `ai` / `ai1-springai` | 即时通讯 / AI / Spring AI |

### 框架（实测版本）

| 组件 | 版本 | 组件 | 版本 |
|---|---|---|---|
| JDK | 25 | Spring Boot | 4.1.2 |
| Spring AI | 2.0.1 | MyBatis Plus | 3.5.17 |
| Flowable | 8.0.0 | Redisson | 4.8.0 |
| Druid | 1.2.28 | Dynamic Datasource | 4.6.0 |
| Springdoc | 3.1.1 | Knife4j | 4.5.0 |
| MapStruct | 1.7.0.Beta2 | Lombok | 1.18.48 |
| Velocity | 2.4.1 | Maven `revision` | 1.0.0-SNAPSHOT |

## 🐷 快速开始

前置：JDK 25（`~/jdks/jdk25`，系统默认 java 17 不可用）、Maven 3.9+、PostgreSQL 16+、Redis 6+。

```bash
# 1) 编译（JDK 25）
JAVA_HOME=~/jdks/jdk25 mvn -DskipTests compile

# 2) 初始化数据库（仅空库；默认库 sunlin_admin）
bash sunlin-db/scripts/init.sh sunlin_admin

# 3) 规范校验（8 项闸门全绿）
psql -h 127.0.0.1 -U sunlin_admin -d sunlin_admin -f sunlin-db/scripts/validate.sql
# 或走 skill 封装：bash .claude/skills/sql-bootstrap/scripts/validate.sh sunlin_admin

# 4) 出包（必须先删旧 jar，否则增量构建跳过 repackage）
rm -f sunlin-server/target/sunlin-server.jar*
JAVA_HOME=~/jdks/jdk25 mvn -o -DskipTests install -pl sunlin-server -am

# 5) 启动：后端 48080；前端在 sunlin-admin-ui 仓库 pnpm run dev-server（5273）
# 登录 SunLin / SunLin@888
```

学完项目结构后重建干净环境：`bash sunlin-db/scripts/clean-demo.sh`（自动备份 + 确认，保留表结构/菜单/字典/超管）。

## 🐔 工程规范与 AI 代理

- `AGENTS.md`：技术栈、目录约定、唯一标识符映射、禁止事项（事故级）。
- `docs/guide/`：模块分层、品牌映射、跟版流程、数据库、codegen、清理分类、数据资产八篇开发指南。
- `docs/governance/`：初始化清单、版本映射、提交规范、补丁登记表。
- `.claude/skills/`（6 个）：`upstream-module-import`、`upstream-version-merge`、`brand-replace`、`promo-demo-cleanup`、`sql-bootstrap`、`codegen-fixture-sync`。
- 提交 Conventional Commits + sign-off；改框架源码先进补丁登记表；批量替换先 dry-run。

## 🐙 数据资产

```
sunlin-db/
├── postgresql/     PG 标准库 01_schema~06_notice（89 表 + 规范数据，唯一初始化源）
├── {dm8,kingbase,highgo,opengauss,oceanbase}/   五方言 schema.sql + README（零演示数据）
├── cleanup/        clean_demo_data.sql（一键清演示数据）
├── scripts/        init.sh / clean-demo.sh / validate.sql / gen_dialects.py
└── migration/      我方增量迁移约定
```

上游演示数据（hrmteam、测试权限、mock 云存储 AK 等）已彻底清理；`@author 芋道源码` 署名、MIT 协议文本与合法出处引用按许可要求保留。

## 🤝 致谢与声明

本项目基于 [ruoyi-vue-pro](https://github.com/YunaiV/ruoyi-vue-pro)（[芋道源码](https://doc.iocoder.cn)，MIT License）构建，保留模块的框架设计与代码沿用其成果，在此致谢。上游演示数据、推广信息与外链已按 MIT 合规边界清理；修改与裁剪记录见 `docs/governance/` 与 git 历史（基线锚点 `baseline/1.0.0`）。
