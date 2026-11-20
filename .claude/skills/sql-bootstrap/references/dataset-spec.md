# 规范演示数据标准（权威在 docs/guide/sql-bootstrap.md）

## 身份与账号

- 超管固定 `SunLin / SunLin@888`（BCrypt `$2b$10$T1watNDc...@`），唯一，不可改。
- 其余演示账号统一密码 `SunLin@888`；用户名小写拼音、中文姓名、邮箱 `@sunlin-dit.com`、手机 `1380000000x` 连续号段。
- 禁止出现：test/admin1xx/newobject/goudan/aotemane/hrmteam/yuanma 等上游演示账号。

## 组织

- 根部门"燊霖数智"(100) + 技术研发部/产品运营部/客户支持部/财务部。
- 电话用 `0755-8888000x` 唯一号段，邮箱按部门拼音，禁止 `15888888888`/`ry@qq.com` 重号。

## 角色与权限

- 超级管理员/系统管理员/运维管理员/审核员/普通用户，data_scope 规范。
- 超管授予全部菜单；其他角色仅 type<=2 菜单，按职责最小化。
- 禁止 CRM/HRM/测试数据权限等已删模块角色。

## 菜单与字典

- 菜单仅保留 system/infra/pay/report/bpm/ai/im/mp 八大模块完整树（437 条）。
- 字典仅保留上述模块 71 类型/349 项；禁止 mes/oa/hrm/iot/pms/fms/crm/mall/trade/member/brokerage/cms/erp/wms 等已删模块。
- 禁止孤儿菜单（父不存在）与 1052 个已删模块残留按钮。

## 配置

- 文件存储仅"本地文件系统"(master) + "RustFS 对象存储"（凭据环境变量注入，禁止明文 AK）。
- OAuth 仅 default 客户端，回跳 `127.0.0.1:5273`，禁止 iocoder/zsxq 外链。
- 定时任务仅保留保留模块的日志清理类且默认禁用。
- 通知/公告为业务相关规范示例，禁止"我是 1 我开始 2 了"/2018 维护通知。

## 信创库方言

- 每个信创库独立目录：`sunlin-db/{kingbase,highgo,opengauss,dm8,oceanbase}/`，含 `schema.sql` + `README.md`。
- 方言 schema 以我方 PG 标准库为唯一基准，用 `sunlin-db/scripts/gen_dialects.py` 生成，**严禁**从上游演示库拷贝数据。
- 结构必须与标准库一致（01+07 合并口径：151 表 / 121 主键 / 47 外键 / 297 索引 / 74 序列）；生成后静态校验通过才提交。
- 达梦 `flowable-patch-*` 是参考资产（Liquibase SPI 适配源码），不编入主构建；8.0.0 对应当前 Flowable 8.0.0。
- 首次在目标库部署必须实测 DDL 与 Spring 启动，结果回填各目录 README。

## 校验闸门

`validate.sql` 八项全为 0/1（符合预期）后才能交付，详见 `docs/guide/sql-bootstrap.md`。
