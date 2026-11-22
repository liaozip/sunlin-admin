package com.sunlin.dit.module.ocr.framework.config;

import org.springframework.boot.context.properties.EnableConfigurationProperties;
import org.springframework.context.annotation.Configuration;

/**
 * OCR 模块配置入口。RestClient.Builder、ObjectMapper、StringRedisTemplate
 * 均由 Spring Boot 现有自动配置提供，不重复定义。
 */
@Configuration
@EnableConfigurationProperties(OcrProperties.class)
public class SunlinOcrConfiguration {
}
