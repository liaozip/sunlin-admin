# 模块分层与引入原理

## 分层结构

```
sunlin-server           启动入口（装配、profile、端口）
sunlin-framework        common + 14 个 starter（被所有业务模块依赖）
sunlin-dependencies     BOM，统一依赖版本
sunlin-module-*         业务模块，彼此不直接依赖，通过 framework/common 的 API 接口互通
```

依赖方向单向：`server → module-* → framework → dependencies`。业务模块之间若需调用，走 `*-api` 接口 + Spring Bean 注入，不反向依赖实现模块。

## 保留模块与职责

| 模块 | 职责 |
| --- | --- |
| `system` | 用户/角色/菜单/租户/字典/OAuth2/社交 |
| `infra` | 代码生成、文件服务、监控、定时任务、MQ |
| `bpm` | Flowable 8 工作流 |
| `report` | 报表 |
| `pay` | 支付 |
| `ai` | AI 能力（含传统实现） |
| `ai1-springai` | Spring AI 2.0.1 实现，随 ai 保留 |
| `mp` | 微信公众号 |
| `im` | 即时通讯（含 LiveKit RTC） |

## 已移除模块

`mall`、`member`、`erp`、`wms`、`crm`、`mes`、`hrm`、`fms`、`pms`、`oa`、`iot`、`yudao-ui`（前端占位）。

这些模块的代码已从仓库删除，但其**数据库表定义仍保留在上游 SQL 基线**中（基线脚本整体保留，不按模块拆分）。重新引入时需要注意：模块代码的 `@TableName` 对应表前缀仍沿用上游（`system_`/`infra_`/`bpm_` 等），不做品牌替换。

## 为什么"先裁剪后替换"

上游 brand 替换（包名、配置前缀）若在裁剪前做，需处理约 7600 个 Java 文件；先删 11 个模块 + 前端占位后，只剩约 2500 个，替换工作量减少约 67%，且验证只需跑一轮。这是阶段 2/3 执行顺序选方案 B 的原因，也是后续跟版时"先 revert → merge → apply"顺序的依据（见 `workflows.md`）。

## 引入模块的风险边界

1. 模块被删除时，其菜单/字典/表定义仍在 SQL 基线；引入代码后需确认数据库脚本是否已初始化对应表，否则日志会报"表结构未导入"。
2. 模块 pom 需要显式加入根 pom `<modules>`，否则 `mvn -pl <module> -am` 找不到。
3. 模块内的 `@TableName`/`@KeySequence`、权限标识、配置前缀必须与现有命名体系一致；品牌词只改标识符，不改表前缀与 Token Header。
4. 演示代码（`controller/admin/demo/`、`PayDemo*`、`DemoJob`）属于上游演示数据范畴，引入后应评估是否需要清理（见 `cleanup.md`）。
