-- ========================================================================
-- 06 规范化通知与公告（业务相关示例，剔除 E 站式垃圾数据）
-- 基线 baseline/1.0.0 | 2026-11-17 | liaozip
-- ========================================================================

-- ---------- 通知消息：清空历史垃圾（"我是 1 我开始 2 了"/分佣提现等） ----------
DELETE FROM system_notify_message;
INSERT INTO system_notify_message (id,user_id,user_type,template_id,template_code,template_nickname,template_content,template_type,template_params,read_status,read_time,creator,create_time,updater,update_time,deleted,tenant_id) VALUES
 (1,1,2,0,'system_welcome','系统消息','欢迎使用燊霖数智 · SunLin-DIT 后台管理系统，请按需配置识别版式与字段。',1,'{}',false,NULL,'1',now(),'1',now(),0,1),
 (2,1,2,0,'system_notice','系统消息','系统初始化已完成。演示账号密码统一为 SunLin@888，生产部署前请修改。',1,'{}',false,NULL,'1',now(),'1',now(),0,1);

-- ---------- 公告：规范化业务公告，剔除 2018 维护通知 ----------
DELETE FROM system_notice;
INSERT INTO system_notice (id,title,type,content,status,creator,create_time,updater,update_time,deleted,tenant_id) VALUES
 (1,'系统初始化说明',1,'<p>本系统已完成规范化初始化。默认超级管理员为 SunLin，演示账号密码统一为 SunLin@888。请在生产部署前修改全部默认密码。</p>',1,'1',now(),'1',now(),0,1),
 (2,'数据清理与重建指引',2,'<p>学习者可通过 <code>sunlin-db/scripts/clean-demo.sh</code> 一键清除演示数据，获得干净的开发环境；再执行 <code>init.sh</code> 重新注入规范数据。</p>',1,'1',now(),'1',now(),0,1);

-- ---------- 清空运行期日志与临时态 ----------
TRUNCATE TABLE system_login_log, system_operate_log, infra_api_access_log, infra_api_error_log,
  infra_job_log, system_sms_log, system_mail_log, system_oauth2_access_token,
  system_oauth2_refresh_token, system_oauth2_code, system_sms_code RESTART IDENTITY;
