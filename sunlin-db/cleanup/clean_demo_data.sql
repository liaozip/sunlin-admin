-- ========================================================================
-- 一键清除演示/测试数据：把库清到"干净开发环境"
-- 保留：全部表结构 + 保留模块菜单/字典 + SunLin 超管 + 规范岗位
-- 清除：演示用户/部门/角色/业务数据/日志/临时态/示例配置
-- 用法：clean-demo.sh（本脚本是它的核心 SQL，勿单独在有余库上盲跑）
-- 基线 baseline/1.0.0 | 2026-11-17 | liaozip
-- ========================================================================

BEGIN;

-- 关联表先清（避免 FK 问题）
TRUNCATE TABLE system_user_role, system_user_post, system_role_menu,
  system_social_user_bind, system_social_user RESTART IDENTITY;

-- 演示用户（只留 SunLin）、演示部门（只留根 100）、演示角色（只留超管 1）
DELETE FROM system_users WHERE username<>'SunLin';
DELETE FROM system_dept WHERE id<>100;
DELETE FROM system_role WHERE id<>1;

-- 超管回归根部门
UPDATE system_users SET dept_id=100, post_ids='[1]', nickname='燊霖数智',
  email='admin@sunlin-dit.com', mobile='13800000000', status=0 WHERE username='SunLin';

-- 角色 1 重新授权（清理可能残留的脏关联）
DELETE FROM system_role_menu WHERE role_id=1;
INSERT INTO system_role_menu (id,role_id,menu_id,creator,create_time,updater,update_time,deleted,tenant_id)
SELECT row_number() OVER (ORDER BY id),1,id,'1',now(),'1',now(),0,1 FROM system_menu WHERE deleted=0;

-- 业务演示数据与运行期数据
DELETE FROM system_notify_message;
DELETE FROM system_notice;
TRUNCATE TABLE system_login_log, system_operate_log, infra_api_access_log,
  infra_api_error_log, infra_job_log, system_sms_log, system_mail_log,
  system_oauth2_access_token, system_oauth2_refresh_token, system_oauth2_code,
  system_sms_code, infra_file RESTART IDENTITY;

-- 示例存储配置恢复为规范配置（重放 05）
DELETE FROM infra_file_config;
INSERT INTO infra_file_config (id,name,storage,remark,master,config,creator,create_time,updater,update_time,deleted) VALUES
 (29,'本地文件系统',10,'本地磁盘存储（默认，开发用）','1',
  '{"@class":"com.sunlin.dit.module.infra.framework.file.core.client.local.LocalFileClientConfig","basePath":"/home/liaozip/data/sunlin-files","domain":"/api/infra/file/","enablePublicAccess":true}',
  '1',now(),'1',now(),0),
 (30,'RustFS 对象存储',20,'S3 兼容存储（凭据由环境变量注入）','0',
  '{"@class":"com.sunlin.dit.module.infra.framework.file.core.client.s3.S3FileClientConfig","endpoint":"http://127.0.0.1:9000","domain":"/oss","bucket":"sunlin","accessKey":"${RUSTFS_ACCESS_KEY}","accessSecret":"${RUSTFS_SECRET_KEY}","enablePathStyleAccess":true,"enablePublicAccess":true,"region":"us-east-1"}',
  '1',now(),'1',now(),0);

-- 清理后租户网站归位
UPDATE system_tenant SET websites='sunlin-dit.local',contact_user_id=1,contact_name='系统管理员',contact_mobile='13800000000' WHERE id=1;

COMMIT;

-- 输出清理结果供核对
SELECT 'users' t,count(*) FROM system_users UNION ALL
SELECT 'dept',count(*) FROM system_dept UNION ALL
SELECT 'role',count(*) FROM system_role UNION ALL
SELECT 'menu',count(*) FROM system_menu UNION ALL
SELECT 'dict_type',count(*) FROM system_dict_type UNION ALL
SELECT 'dict_data',count(*) FROM system_dict_data UNION ALL
SELECT 'role_menu',count(*) FROM system_role_menu UNION ALL
SELECT 'file_config',count(*) FROM infra_file_config;
