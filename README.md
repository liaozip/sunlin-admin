<h1 align="center">SunLin-Admin · 燊霖数智后端项目</h1>

<p align="center">
 <img src="https://img.shields.io/badge/JDK-25-blue.svg" alt="JDK 25">
 <img src="https://img.shields.io/badge/Spring%20Boot-4.1.2-brightgreen.svg" alt="Spring Boot 4.1.2">
 <img src="https://img.shields.io/badge/License-MIT-yellow.svg" alt="MIT">
</p>

**燊霖数智 · SunLin-DIT** 的企业级单体开发底座，基于开源项目 [ruoyi-vue-pro](https://github.com/YunaiV/ruoyi-vue-pro)（`master-jdk25` 线，基线 `v2026.10(jdk25)`，MIT 协议）二次开发与长期治理。

## 项目定位

- 单体多模块架构，支撑 3~5 年自主演进，不引入微服务拆分。
- 自有业务代码与上游代码物理隔离：自有扩展统一使用 `com.sunlin.dit.ext.*` 包空间与 `sunlin-ext-*` 模块。
- 上游可跟随：季度跟版窗口 + 补丁登记表（`docs/governance/patch-registry.md`）+ 双向品牌桥接脚本（`scripts/brand-apply.sh` / `scripts/brand-revert.sh`）。

## 技术栈（实测基线）

| 层 | 组件 | 版本 |
|---|---|---|
| 运行时 | JDK | 25（编译 release 25） |
| 框架 | Spring Boot | 4.1.2 |
| ORM | MyBatis Plus | 3.5.17 |
| 工作流 | Flowable | 8.0.0 |
| 缓存 | Redisson | 4.8.0 |
| 编译目标 | Maven `revision` | 1.0.0-SNAPSHOT |

## 模块结构（裁剪后）

```
sunlin-dependencies     依赖版本管理
sunlin-framework        框架扩展（common + 15 个 starter）
sunlin-server           唯一启动入口（jar 名 sunlin-server.jar）
sunlin-module-system    用户/角色/菜单/租户/字典
sunlin-module-infra     代码生成器/文件服务/监控
sunlin-module-bpm       工作流
sunlin-module-report    报表
sunlin-module-mp        微信公众号
sunlin-module-pay       支付
sunlin-module-im        即时通讯
sunlin-module-ai        AI 能力（+ ai1-springai：Spring AI）
docs/governance/        治理文档（初始化清单/版本映射/提交规范/补丁登记表）
```

配套前端仓库：[sunlin-admin-ui](https://github.com/liaozip/sunlin-admin-ui)（Vue 3.5.34 + Vite 8.1.4 + Element Plus 2.13.7，基线 `baseline/ui-1.0.0` = 上游 yudao-ui-admin-vue3 `v2026.10`）——API 契约与配置键前后端硬联动（如 `sunlin.im.*`），跟版必须**同期合入同名上游 tag**；前端治理文档见该仓 `docs/governance/`。

## 快速开始

前置：JDK 25、Maven 3.9+、PostgreSQL 16+（主库目标）、Redis 6+。

```bash
mvn -DskipTests compile          # 全模块编译
# 数据库初始化：sql/postgresql/ruoyi-vue-pro.sql（PostgreSQL）或 sql/mysql/ruoyi-vue-pro.sql（MySQL 参考）
# 启动入口：sunlin-server，默认端口 48080
# 默认超管账号：SunLin / SunLin@888（默认租户 1）
# 前端启动：仓库 sunlin-admin-ui，pnpm install && pnpm run dev-server（详见其 README）
```

## 治理规范

1. 提交信息遵循 Conventional Commits 并带 sign-off：`<type>(<scope>): <subject>`（见 `docs/governance/commit-convention.md`）。
2. 推送一律双推：`scripts/git-push-all.sh`（GitHub 主仓 + Gitee 镜像仓同步）。
3. 跟版升级按阶段 8 SOP 执行：临时分支 `brand-revert` → merge 上游 tag → `brand-apply` → 最小验证清单 → 合入 main。
4. 修改 `sunlin-framework` 或上游模块源码前，必须先登记 `docs/governance/patch-registry.md`。

## 上游项目与许可

- 本项目基于 [ruoyi-vue-pro](https://github.com/YunaiV/ruoyi-vue-pro)（[芋道源码](https://doc.iocoder.cn)，MIT License）构建，上游全部保留模块的表结构、框架设计与代码沿用其成果，在此致谢。
- 本仓库沿用 [MIT License](LICENSE)，协议文件保持上游原样。
- 修改与裁剪记录见 `docs/governance/` 与 git 历史（基线锚点 `baseline/1.0.0`）。
