package com.sunlin.dit.module.ai1.framework.web.config;

import com.sunlin.dit.framework.swagger.config.SunlinSwaggerAutoConfiguration;
import org.springdoc.core.models.GroupedOpenApi;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

/**
 * ai1 模块的 web 组件的 Configuration
 *
 * @author 芋道源码
 */
@Configuration(proxyBeanMethods = false)
public class Ai1WebConfiguration {

    /**
     * ai1 模块的 API 分组
     */
    @Bean
    public GroupedOpenApi ai1GroupedOpenApi() {
        return SunlinSwaggerAutoConfiguration.buildGroupedOpenApi("ai1");
    }

}
