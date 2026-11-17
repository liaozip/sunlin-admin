# SunLin-DIT · PostgreSQL 标准库（主推）

## 定位

本目录是 SunLin-Admin 后端**唯一权威标准库**，也是全新环境的初始化数据源。所有信创库方言（`sunlin-db/{kingbase,highgo,opengauss,dm8,oceanbase}/schema.sql`）均以 `01_schema.sql` 为基准由 `scripts/gen_dialects.py` 转换生成。

上游 `sql/postgresql/ruoyi-vue-pro.sql` 是完整演示库（含 hrmteam/测试权限/mock 云存储 AK 等混乱数据），已废弃删除；本目录为规范化重建，不含任何演示垃圾。

## 文件

| 文件 | 内容 |
| --- | --- |
| `01_schema.sql` | 89 张表 DDL（含 Flowable 8 / Flowable-Fluent），剔除 5 张 `sunlin_demo*` 演示业务表 |
| `02_dictionary.sql` | 71 字典类型 / 349 字典项，仅保留模块 system/infra/bpm/pay/mp/ai/im/report/common |
| `03_menu.sql` | 437 条菜单，八大保留模块完整树（已剔除代码生成演示案例菜单，前端无对应页面会 404） |
| `04_organization.sql` | 租户/5 部门/6 岗位/5 角色/8 用户；超管 `SunLin / SunLin@888`，其余账号统一 `SunLin@888` |
| `05_configuration.sql` | OAuth 默认客户端、本地文件 + RustFS(S3) 存储、系统参数、消息模板、定时任务（全禁用） |
| `06_notice.sql` | 业务相关规范通知/公告，清空运行期日志与临时态 |

## 使用

```bash
# 全新空库一键初始化（仅空库）
bash sunlin-db/scripts/init.sh [dbname]      # 默认 sunlin_admin

# 清演示数据到干净开发环境（自动备份 + 交互确认）
bash sunlin-db/scripts/clean-demo.sh [dbname]

# 八项规范校验
bash sunlin-db/scripts/validate.sh [dbname]
```

## 维护规则

1. 改任何 `0*.sql` → 在临时空库重放 → `validate.sql` 全绿 → 提交。
2. 表结构变更后运行 `python3 sunlin-db/scripts/gen_dialects.py` 重新生成五个信创库方言（重跑应可复现无 diff）。
3. 禁止把上游演示数据或外链写回本目录；禁止用已废弃的 `sql/` 初始化。

基线 baseline/1.0.0 | 2026-11-17 | liaozip
