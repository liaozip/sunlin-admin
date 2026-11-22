package com.sunlin.dit.module.ocr.framework.config;

import lombok.Data;
import org.springframework.boot.context.properties.ConfigurationProperties;

import java.time.Duration;

/**
 * OCR 模块配置（F-4/F-5）。内部凭证只通过环境变量注入，默认值均为空。
 */
@Data
@ConfigurationProperties(prefix = "sunlin.ocr")
public class OcrProperties {

    /** Python 服务地址；仅内网可达 */
    private String baseUrl = "http://ocr-service:8000";
    /** 内部共享密钥，必填；为空时启动失败 */
    private String internalToken = "";
    /** 模型版本，进入缓存键 */
    private String modelVersion = "unknown";

    private long connectTimeoutMs = 2_000L;
    private long readTimeoutMs = 90_000L;
    private int maxPages = 20;
    private long maxFileBytes = 16 * 1024 * 1024L;
    private long perPageBudgetMs = 3_000L;
    private long normalizationBudgetMs = 10_000L;
    private long queueWaitTimeoutMs = 5_000L;
    /** 供启动不等式校验使用的网络/GC 余量 */
    private long timeoutMarginMs = 10_000L;

    private Duration cacheTtl = Duration.ofHours(24);
    private String previewDirectory = "ocr/preview";
    private String detailDirectory = "ocr/detail";
    private String defaultLang = "en,zh-Hans,zh-Hant";

    /**
     * F-4：单请求总预算 = 归一化预算 + maxPages × 单页预算 + 排队等待上限。
     */
    public long requiredReadTimeoutMs() {
        return normalizationBudgetMs + (long) maxPages * perPageBudgetMs
                + queueWaitTimeoutMs + timeoutMarginMs;
    }

}
