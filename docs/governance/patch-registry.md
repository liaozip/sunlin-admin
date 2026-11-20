# 补丁登记表（Patch Registry）

> 适用底座版本：随 main 演进持续维护
> 对照上游：登记项均相对于上游对应 tag 的 diff
> 本地差异：本文档本身即本地差异的索引
> 最后校验日期：2026-11-16
> 责任人：liaozip

## 用途与维护规则

1. **凡修改 yudao-framework / 上游模块源码的行为，必须先在此表登记编号，再动代码**（阶段 0 原则 3）。
2. 每季度跟版合入后，逐条复核"是否仍需保留 / 撤销条件是否触发 / 是否已可 upstream 化"。
3. 机器可复放的补丁另存 `patches/P-<编号>.patch`（`git format-patch` 产物），本表登记其路径。
4. `阻塞上游合并=是` 的补丁必须在"替代方案"列写明为何无法用 Bean 覆盖/新模块替代。

## 字段定义

| 字段 | 说明 |
|---|---|
| 编号 | `P-001` 起递增，永不复用 |
| 涉及文件 | 相对仓库根的路径，多个用 `;` 分隔 |
| 改动原因 | 一句话说清动机 |
| 是否阻塞上游合并 | 是 / 否 |
| 替代方案 | 能否用 配置 / Bean 覆盖 / 新增模块 达成；不能则写明原因 |
| 撤销条件 | 满足什么条件即可删除该补丁（如"上游提供 xx 配置项后"） |
| 责任人 | 具名 |
| 最后复核日期 | 最近一次跟版复核的日期 |
| patch 文件 | patches/P-xxx.patch 或 "内联" |

## 登记表

| 编号 | 涉及文件 | 改动原因 | 是否阻塞上游合并 | 替代方案 | 撤销条件 | 责任人 | 最后复核日期 | patch 文件 |
|---|---|---|---|---|---|---|---|---|
| P-001 | sunlin-module-system/.../dict/DictDataController.java; sunlin-module-system/.../dict/DictTypeController.java | 上游 v2026.10 两处 simple-list 接口注释声明"无需添加权限认证，前端全局都需要"但缺失 @PermitAll，前端启动拉字典被 401 拦截触发无限刷新（整页转圈）。补加 @PermitAll | 否（上游同文件几乎必改时才可能冲突，行数极少） | 可改用 permit-all_urls 配置列表（yaml 添加两 URL），无需动 Java——若上游后续自行修复注解则撤销本补丁 | 上游为两方法补上 @PermitAll 或等效白名单 | liaozip | 2026-11-16 | 内联（+2 行注解 +2 行 import） |
| P-002 | sunlin-module-report/.../goview/GoViewProjectMapper.java | 上游 getMyProjectPage 用 `eq(DO::getCreator, userId)`（Long 参数）按 creator(varchar) 查询——MySQL 隐式类型转换可用，PG 严格类型报 `operator does not exist: character varying = bigint`，大屏设计器"我的项目"页面 500。改为 `String.valueOf(userId)` | 否（上游改动该 Mapper 时手工合并，单行） | 表 user_id 列改 bigint + DO 加字段（偏离上游 creator 设计，不采用） | 上游自行修正参数类型后撤销 | liaozip | 2026-11-20 | 内联（1 行） |
