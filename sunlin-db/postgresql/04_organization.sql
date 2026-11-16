-- ========================================================================
-- 04 规范化组织与身份数据（燊霖数智 · SunLin-DIT）
-- 演示账号统一密码 SunLin@888；超管 SunLin / SunLin@888
-- 业务语境：单据识别底座，部门围绕研发/产品/运营/财务设置，无重号假数据
-- 基线 baseline/1.0.0 | 2026-11-17 | liaozip
-- ========================================================================

-- ---------- 租户：仅默认租户 ----------
INSERT INTO system_tenant (id,name,contact_user_id,contact_name,contact_mobile,status,websites,package_id,expire_time,account_count,creator,create_time,updater,update_time,deleted)
VALUES (1,'燊霖数智',1,'系统管理员','13800000000',0,'sunlin-dit.local',0,'2099-12-31 00:00:00',9999,'1',now(),'1',now(),0)
ON CONFLICT (id) DO UPDATE SET name=EXCLUDED.name,websites=EXCLUDED.websites,contact_mobile=EXCLUDED.contact_mobile;

-- ---------- 部门：扁平合理结构 ----------
DELETE FROM system_dept;
INSERT INTO system_dept (id,name,parent_id,sort,leader_user_id,phone,email,status,creator,create_time,updater,update_time,deleted,tenant_id) VALUES
 (100,'燊霖数智',0,0,1,'13800010001','admin@sunlin-dit.com',0,'1',now(),'1',now(),0,1),
 (101,'技术研发部',100,1,201,'13800010002','tech@sunlin-dit.com',0,'1',now(),'1',now(),0,1),
 (102,'产品运营部',100,2,202,'13800010003','product@sunlin-dit.com',0,'1',now(),'1',now(),0,1),
 (103,'客户支持部',100,3,203,'13800010004','support@sunlin-dit.com',0,'1',now(),'1',now(),0,1),
 (104,'财务部',100,4,204,'13800010005','finance@sunlin-dit.com',0,'1',now(),'1',now(),0,1);

-- ---------- 岗位：研发/产品/测试/运维语境 ----------
DELETE FROM system_post;
INSERT INTO system_post (id,name,code,sort,status,creator,create_time,updater,update_time,deleted,tenant_id) VALUES
 (1,'架构师','architect',1,0,'1',now(),'1',now(),0,1),
 (2,'后端工程师','backend-dev',2,0,'1',now(),'1',now(),0,1),
 (3,'前端工程师','frontend-dev',3,0,'1',now(),'1',now(),0,1),
 (4,'测试工程师','qa-engineer',4,0,'1',now(),'1',now(),0,1),
 (5,'运维工程师','devops-engineer',5,0,'1',now(),'1',now(),0,1),
 (6,'产品专员','product-specialist',6,0,'1',now(),'1',now(),0,1);

-- ---------- 角色：最小必要权限，剔除 CRM/HRM/测试数据角色 ----------
DELETE FROM system_role_menu;
DELETE FROM system_role;
INSERT INTO system_role (id,name,code,sort,data_scope,status,remark,type,creator,create_time,updater,update_time,deleted,tenant_id) VALUES
 (1,'超级管理员','super_admin',1,1,0,'系统内置超级管理员',1,'1',now(),'1',now(),0,1),
 (2,'系统管理员','sys_admin',2,2,0,'负责系统配置与用户管理',2,'1',now(),'1',now(),0,1),
 (3,'运维管理员','ops_admin',3,2,0,'负责基础设施与任务监控',2,'1',now(),'1',now(),0,1),
 (4,'审核员','auditor',4,2,0,'负责单据识别结果复核',2,'1',now(),'1',now(),0,1),
 (5,'普通用户','normal_user',5,4,0,'日常业务使用',2,'1',now(),'1',now(),0,1);

-- 角色菜单授权：超管全量；其余仅授予菜单级（type<=2），不含按钮级
INSERT INTO system_role_menu (id,role_id,menu_id,creator,create_time,updater,update_time,deleted,tenant_id)
SELECT row_number() OVER (ORDER BY id),1,id,'1',now(),'1',now(),0,1 FROM system_menu WHERE deleted=0;
INSERT INTO system_role_menu (id,role_id,menu_id,creator,create_time,updater,update_time,deleted,tenant_id)
SELECT 10000+row_number() OVER (ORDER BY id),2,id,'1',now(),'1',now(),0,1 FROM system_menu WHERE deleted=0 AND type<=2;
INSERT INTO system_role_menu (id,role_id,menu_id,creator,create_time,updater,update_time,deleted,tenant_id)
SELECT 20000+row_number() OVER (ORDER BY id),3,id,'1',now(),'1',now(),0,1 FROM system_menu WHERE deleted=0 AND type<=2 AND (permission LIKE 'infra:%' OR permission='' OR path IN ('/infra','/system'));
INSERT INTO system_role_menu (id,role_id,menu_id,creator,create_time,updater,update_time,deleted,tenant_id)
SELECT 30000+row_number() OVER (ORDER BY id),4,id,'1',now(),'1',now(),0,1 FROM system_menu WHERE deleted=0 AND type<=2 AND (name LIKE '%报表%' OR name LIKE '%工作流%' OR name LIKE '%审批%' OR permission='');

-- ---------- 用户：统一密码 SunLin@888，规范命名与联系方式 ----------
DELETE FROM system_user_role;
DELETE FROM system_user_post;
DELETE FROM system_users;
-- BCrypt(SunLin@888) = $2b$10$T1watNDcRBPeQwb5IXMiKeUP03g.sAMO3VDvDCBhu1QBBWCaa0WWq
INSERT INTO system_users (id,username,password,nickname,remark,dept_id,post_ids,email,mobile,sex,avatar,status,login_ip,login_date,creator,create_time,updater,update_time,deleted,tenant_id) VALUES
 (1,'SunLin','$2b$10$T1watNDcRBPeQwb5IXMiKeUP03g.sAMO3VDvDCBhu1QBBWCaa0WWq','燊霖数智','系统内置超级管理员',100,'[1]','admin@sunlin-dit.com','13800000000',1,NULL,0,'127.0.0.1',now(),'1',now(),'1',now(),0,1),
 (201,'chenjie','$2b$10$T1watNDcRBPeQwb5IXMiKeUP03g.sAMO3VDvDCBhu1QBBWCaa0WWq','陈杰','技术负责人',101,'[1]','chenjie@sunlin-dit.com','13800000001',1,NULL,0,NULL,NULL,'1',now(),'1',now(),0,1),
 (202,'linwei','$2b$10$T1watNDcRBPeQwb5IXMiKeUP03g.sAMO3VDvDCBhu1QBBWCaa0WWq','林薇','产品负责人',102,'[6]','linwei@sunlin-dit.com','13800000002',2,NULL,0,NULL,NULL,'1',now(),'1',now(),0,1),
 (203,'zhaomin','$2b$10$T1watNDcRBPeQwb5IXMiKeUP03g.sAMO3VDvDCBhu1QBBWCaa0WWq','赵敏','客户支持负责人',103,'[6]','zhaomin@sunlin-dit.com','13800000003',2,NULL,0,NULL,NULL,'1',now(),'1',now(),0,1),
 (204,'wangfang','$2b$10$T1watNDcRBPeQwb5IXMiKeUP03g.sAMO3VDvDCBhu1QBBWCaa0WWq','王芳','财务负责人',104,'[6]','wangfang@sunlin-dit.com','13800000004',2,NULL,0,NULL,NULL,'1',now(),'1',now(),0,1),
 (205,'liqiang','$2b$10$T1watNDcRBPeQwb5IXMiKeUP03g.sAMO3VDvDCBhu1QBBWCaa0WWq','李强','后端工程师',101,'[2]','liqiang@sunlin-dit.com','13800000005',1,NULL,0,NULL,NULL,'1',now(),'1',now(),0,1),
 (206,'zhouxiao','$2b$10$T1watNDcRBPeQwb5IXMiKeUP03g.sAMO3VDvDCBhu1QBBWCaa0WWq','周晓','测试工程师',101,'[4]','zhouxiao@sunlin-dit.com','13800000006',2,NULL,0,NULL,NULL,'1',now(),'1',now(),0,1),
 (207,'sunhao','$2b$10$T1watNDcRBPeQwb5IXMiKeUP03g.sAMO3VDvDCBhu1QBBWCaa0WWq','孙浩','运维工程师',101,'[5]','sunhao@sunlin-dit.com','13800000007',1,NULL,0,NULL,NULL,'1',now(),'1',now(),0,1);

-- 用户角色与岗位关联
INSERT INTO system_user_role (id,user_id,role_id,creator,create_time,updater,update_time,deleted,tenant_id) VALUES
 (1,1,1,'1',now(),'1',now(),0,1),
 (2,201,2,'1',now(),'1',now(),0,1),
 (3,202,5,'1',now(),'1',now(),0,1),
 (4,203,4,'1',now(),'1',now(),0,1),
 (5,204,5,'1',now(),'1',now(),0,1),
 (6,205,5,'1',now(),'1',now(),0,1),
 (7,206,5,'1',now(),'1',now(),0,1),
 (8,207,3,'1',now(),'1',now(),0,1);
INSERT INTO system_user_post (id,user_id,post_id,tenant_id) VALUES
 (1,1,1,1),(2,201,1,1),(3,202,6,1),(4,203,6,1),(5,204,6,1),(6,205,2,1),(7,206,4,1),(8,207,5,1);

SELECT setval(pg_get_serial_sequence('system_dept','id'), 104, true);
SELECT setval(pg_get_serial_sequence('system_post','id'), 6, true);
SELECT setval(pg_get_serial_sequence('system_role','id'), 5, true);
SELECT setval(pg_get_serial_sequence('system_users','id'), 207, true);
