package com.sunlin.dit.framework.banner.core;

import cn.hutool.core.thread.ThreadUtil;
import lombok.extern.slf4j.Slf4j;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.util.ClassUtils;

import java.util.concurrent.TimeUnit;

/**
 * 项目启动成功后，提供文档相关的地址
 *
 * @author 芋道源码
 */
@Slf4j
public class BannerApplicationRunner implements ApplicationRunner {

    @Override
    public void run(ApplicationArguments args) {
        ThreadUtil.execute(() -> {
            ThreadUtil.sleep(1, TimeUnit.SECONDS); // 延迟 1 秒，保证输出到结尾
            log.info("\n----------------------------------------------------------\n\t" +
                            "项目启动成功！\n\t" +
                            "接口文档: \t{} \n\t" +
                            "开发文档: \t{} \n\t" +
                            "视频教程: \t{} \n" +
                            "----------------------------------------------------------",
                    "https://example.com/docs",
                    "https://example.com/docs",
                    "https://example.com");

            // 工作流
            if (isNotPresent("com.sunlin.dit.module.bpm.framework.flowable.config.BpmFlowableConfiguration")) {
                System.out.println("[工作流模块 sunlin-module-bpm - 已禁用][参考 https://example.com/docs 开启]");
            }
            // 支付平台
            if (isNotPresent("com.sunlin.dit.module.pay.framework.pay.config.PayConfiguration")) {
                System.out.println("[支付系统 sunlin-module-pay - 已禁用][参考 https://example.com/docs 开启]");
            }
            // 数据报表
            if (isNotPresent("com.sunlin.dit.module.report.framework.security.config.SecurityConfiguration")) {
                System.out.println("[报表模块 sunlin-module-report - 已禁用][参考 https://example.com/docs 开启]");
            }
            // 微信公众号
            if (isNotPresent("com.sunlin.dit.module.mp.framework.mp.config.MpConfiguration")) {
                System.out.println("[微信公众号 sunlin-module-mp - 已禁用][参考 https://example.com/docs 开启]");
            }
            // 商城系统
            if (isNotPresent("com.sunlin.dit.module.trade.framework.web.config.TradeWebConfiguration")) {
                System.out.println("[商城系统 sunlin-module-mall - 已禁用][参考 https://example.com/docs 开启]");
            }
            // ERP 系统
            if (isNotPresent("com.sunlin.dit.module.erp.framework.web.config.ErpWebConfiguration")) {
                System.out.println("[ERP 系统 sunlin-module-erp - 已禁用][参考 https://example.com/docs 开启]");
            }
            // WMS 仓库管理系统
            if (isNotPresent("com.sunlin.dit.module.wms.framework.web.config.WmsWebConfiguration")) {
                System.out.println("[WMS 仓库管理系统 sunlin-module-wms - 已禁用][参考 https://example.com/docs 开启]");
            }
            // CRM 系统
            if (isNotPresent("com.sunlin.dit.module.crm.framework.web.config.CrmWebConfiguration")) {
                System.out.println("[CRM 系统 sunlin-module-crm - 已禁用][参考 https://example.com/docs 开启]");
            }
            // MES 系统
            if (isNotPresent("com.sunlin.dit.module.mes.framework.web.config.MesWebConfiguration")) {
                System.out.println("[MES 系统 sunlin-module-mes - 已禁用][参考 https://example.com/docs 开启]");
            }
            // HRM 人力资源管理系统
            if (isNotPresent("com.sunlin.dit.module.hrm.framework.web.config.HrmWebConfiguration")) {
                System.out.println("[HRM 人力资源管理系统 sunlin-module-hrm - 已禁用][参考 https://example.com/docs 开启]");
            }
            // FMS 财务管理系统
            if (isNotPresent("com.sunlin.dit.module.fms.framework.web.config.FmsWebConfiguration")) {
                System.out.println("[FMS 财务管理系统 sunlin-module-fms - 已禁用][参考 https://example.com/docs 开启]");
            }
            // PMS 系统
            if (isNotPresent("com.sunlin.dit.module.pms.framework.web.config.PmsWebConfiguration")) {
                System.out.println("[PMS 项目管理系统 sunlin-module-pms - 已禁用][参考 https://example.com/docs 开启]");
            }
            // OA 办公自动化
            if (isNotPresent("com.sunlin.dit.module.oa.framework.config.OaProperties")) {
                System.out.println("[OA 协同办公 sunlin-module-oa - 已禁用][参考 https://example.com/docs 开启]");
            }
            // AI 大模型
            if (isNotPresent("com.sunlin.dit.module.ai.framework.web.config.AiWebConfiguration")) {
                System.out.println("[AI 大模型 sunlin-module-ai - 已禁用][参考 https://example.com/docs 开启]");
            }
            // IoT 物联网
            if (isNotPresent("com.sunlin.dit.module.iot.framework.web.config.IotWebConfiguration")) {
                System.out.println("[IoT 物联网 sunlin-module-iot - 已禁用][参考 https://example.com/docs 开启]");
            }
            // IM 即时通讯
            if (isNotPresent("com.sunlin.dit.module.im.framework.web.config.ImWebConfiguration")) {
                System.out.println("[IM 即时通讯 sunlin-module-im - 已禁用][参考 https://example.com/docs 开启]");
            }
        });
    }

    private static boolean isNotPresent(String className) {
        return !ClassUtils.isPresent(className, ClassUtils.getDefaultClassLoader());
    }

}
