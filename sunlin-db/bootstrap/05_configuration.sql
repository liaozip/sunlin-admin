-- ========================================================================
-- 05 规范化系统配置（OAuth / 文件存储 / 参数 / 消息模板）
-- 剔除全部示例云存储（含明文 AK）、iocoder 外链回跳、test/biubiu 垃圾客户端
-- 基线 baseline/1.0.0 | 2026-11-17 | liaozip
-- ========================================================================

-- ---------- OAuth2 客户端：仅默认客户端，回跳到本地前端 ----------
DELETE FROM system_oauth2_client;
INSERT INTO system_oauth2_client (id,client_id,secret,name,logo,description,status,access_token_validity_seconds,refresh_token_validity_seconds,redirect_uris,authorized_grant_types,scopes,auto_approve_scopes,authorities,resource_ids,additional_information,creator,create_time,updater,update_time,deleted) VALUES
 (1,'default','SunLin@888','燊霖数智后台','','后台管理 OAuth 客户端',0,1800,2592000,
  '["http://127.0.0.1:5273","http://localhost:5273"]',
  '["password","authorization_code","refresh_token"]',
  '["user.read","user.write"]','[]','["user.read","user.write"]','[]','{}','1',now(),'1',now(),0);

-- ---------- 文件存储：仅保留数据库存储 + RustFS(S3) 主配置 ----------
DELETE FROM infra_file_config;
INSERT INTO infra_file_config (id,name,storage,remark,master,config,creator,create_time,updater,update_time,deleted) VALUES
 (29,'本地文件系统',10,'本地磁盘存储（默认，开发用）','1',
  '{"@class":"com.sunlin.dit.module.infra.framework.file.core.client.local.LocalFileClientConfig","basePath":"/home/liaozip/data/sunlin-files","domain":"/api/infra/file/","enablePublicAccess":true}',
  '1',now(),'1',now(),0),
 (30,'RustFS 对象存储',20,'S3 兼容存储（生产用，凭据由环境变量注入）','0',
  '{"@class":"com.sunlin.dit.module.infra.framework.file.core.client.s3.S3FileClientConfig","endpoint":"http://127.0.0.1:9000","domain":"/oss","bucket":"sunlin","accessKey":"${RUSTFS_ACCESS_KEY}","accessSecret":"${RUSTFS_SECRET_KEY}","enablePathStyleAccess":true,"enablePublicAccess":true,"region":"us-east-1"}',
  '1',now(),'1',now(),0);

-- ---------- 系统参数：清理 test2/test3/test4/test5，保留必要项 ----------
DELETE FROM infra_config WHERE config_key LIKE 'test%' OR category='test2';
DELETE FROM infra_config WHERE config_key='system.user.init-password';
INSERT INTO infra_config (id,category,type,name,config_key,value,visible,remark,creator,create_time,updater,update_time,deleted)
VALUES (2,'biz',1,'用户管理-账号初始密码','system.user.init-password','SunLin@888',true,'新建用户默认密码','1',now(),'1',now(),0);

-- ---------- 社交客户端：仅保留真实配置占位，剔除 2/1 垃圾 ----------
DELETE FROM system_social_client WHERE client_id IN ('2','1') OR name IN ('123','1');
UPDATE system_social_client SET status=1 WHERE status IS NULL;

-- ---------- 短信模板：仅保留后台必需，剔除 test/演示/会员营销 ----------
DELETE FROM system_sms_template WHERE code LIKE 'test%' OR code='demo' OR name LIKE '测试%' OR name='演示模板' OR code LIKE 'user-%' OR code LIKE 'member-%';
INSERT INTO system_sms_template (id,type,status,code,name,content,params,remark,api_template_id,channel_id,channel_code,creator,create_time,updater,update_time,deleted) VALUES
 (19,1,0,'admin-sms-login','后台用户短信登录','您的登录验证码为 {code}，有效期 {expire} 分钟，请勿泄露。','["code","expire"]','后台登录验证码','SMS_ADMIN_LOGIN',0,'DEBUG', '1',now(),'1',now(),0),
 (20,1,0,'admin-reset-password','后台用户找回密码','您的密码重置验证码为 {code}，有效期 {expire} 分钟。','["code","expire"]','密码找回','SMS_ADMIN_RESET',0,'DEBUG','1',now(),'1',now(),0)
ON CONFLICT (id) DO UPDATE SET name=EXCLUDED.name,content=EXCLUDED.content,update_time=now();

-- ---------- 邮件模板：仅保留后台必需 ----------
DELETE FROM system_mail_template WHERE name IN ('3','测试模版') OR code LIKE 'test%';
INSERT INTO system_mail_template (id,name,code,account_id,nickname,title,content,params,status,creator,create_time,updater,update_time,deleted) VALUES
 (13,'后台用户邮件验证','admin-email-verify',1,'燊霖数智','验证码通知','<p>您的验证码为 {code}，有效期 {expire} 分钟。</p>','["code","expire"]',0,'1',now(),'1',now(),0)
ON CONFLICT (id) DO UPDATE SET title=EXCLUDED.title,content=EXCLUDED.content,update_time=now();

-- ---------- 定时任务：仅保留保留模块的日志清理，全部禁用（按需启用） ----------
DELETE FROM infra_job WHERE handler_name LIKE 'trade%' OR handler_name LIKE 'brokerage%'
   OR handler_name LIKE 'cms%' OR handler_name LIKE 'hrm%' OR handler_name LIKE 'iot%'
   OR handler_name LIKE 'oa%' OR handler_name LIKE 'pms%' OR handler_name='demoJob'
   OR handler_name LIKE 'product%' OR handler_name LIKE 'combination%'
   OR handler_name LIKE 'coupon%';
UPDATE infra_job SET status=2;

SELECT setval(pg_get_serial_sequence('infra_file_config','id'), 30, true);
