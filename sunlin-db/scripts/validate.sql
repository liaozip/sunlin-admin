-- 数据规范校验：全部返回 0 才算通过（skill sql-bootstrap 的闸门）
-- 用法: psql -d sunlin_admin -f sunlin-db/scripts/validate.sql

\echo '=== 1) 超管唯一且账号正确（应 >=1） ==='
SELECT count(*) AS super_admin_count FROM system_users WHERE username='SunLin' AND deleted=0 AND status=0;

\echo '=== 2) 无上游演示账号（应 0） ==='
SELECT count(*) AS demo_users FROM system_users WHERE username IN
 ('test','admin107','admin108','admin109','newobject','hrmgr','aotemane','goudan','wwbwwb','test01','a00001','aoteman001','admin123','hrmteam','yuanma','yudao');

\echo '=== 3) 无已删模块菜单（应 0） ==='
SELECT count(*) AS orphan_menu FROM system_menu m
  WHERE m.parent_id<>0 AND NOT EXISTS (SELECT 1 FROM system_menu p WHERE p.id=m.parent_id);

\echo '=== 4) 无已删模块字典（应 0） ==='
SELECT count(*) AS removed_module_dict FROM system_dict_type
  WHERE type LIKE 'mes%' OR type LIKE 'oa_%' OR type LIKE 'hrm%' OR type LIKE 'iot%'
     OR type LIKE 'pms%' OR type LIKE 'fms%' OR type LIKE 'crm%' OR type LIKE 'mall%'
     OR type LIKE 'trade%' OR type LIKE 'brokerage%' OR type LIKE 'promotion%'
     OR type LIKE 'product_%' OR type LIKE 'member%' OR type LIKE 'cms%' OR type LIKE 'erp%'
     OR type LIKE 'wms%' OR type LIKE 'brokerage%';

\echo '=== 5) 无上游外链/示例域名（应 0） ==='
SELECT count(*) AS upstream_urls FROM (
  SELECT websites AS v FROM system_tenant
  UNION ALL SELECT config FROM infra_file_config
  UNION ALL SELECT redirect_uris FROM system_oauth2_client
) t WHERE v ILIKE '%iocoder%' OR v ILIKE '%zsxq%' OR v ILIKE '%aoteman%' OR v ILIKE '%yudao%';

\echo '=== 6) 示例存储配置已清除（应 0） ==='
SELECT count(*) AS demo_file_config FROM infra_file_config
  WHERE name LIKE '%示例%' OR remark LIKE '%换成你的%' OR config ILIKE '%AKID%';

\echo '=== 7) 演示业务表不存在（应 0） ==='
SELECT count(*) AS demo_tables FROM information_schema.tables
  WHERE table_schema='public' AND table_name LIKE 'sunlin_demo%';

\echo '=== 8) 演示账号密码可通过 BCrypt 校验（应 1 = hash 存在） ==='
SELECT count(*) AS pwd_hash_ok FROM system_users WHERE password LIKE '$2b$10$T1watNDcRBPeQwb5IXMiKeUP03g.sAMO3VDvDCBhu1QBBWCaa0WWq';

\echo '=== 9) 无悬空演示菜单（component 指向已删前端页，应 0） ==='
SELECT count(*) AS dangling_demo_menu FROM system_menu
  WHERE component LIKE 'infra/demo%' OR component LIKE 'infra/testDemo%';

\echo '=== 10) 保留模块业务表齐全（bpm/pay/mp/im/ai/report 各>=1，应 6） ==='
SELECT count(*) AS module_table_groups FROM (
  SELECT DISTINCT split_part(table_name,'_',1) AS grp FROM information_schema.tables
  WHERE table_schema='public' AND table_type='BASE TABLE'
    AND split_part(table_name,'_',1) IN ('bpm','pay','mp','im','ai','report')
) t;
