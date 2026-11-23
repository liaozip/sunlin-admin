package com.sunlin.dit.module.ocr.service;

import com.sunlin.dit.framework.common.biz.system.logger.OperateLogCommonApi;
import com.sunlin.dit.framework.common.biz.system.logger.dto.OperateLogCreateReqDTO;
import com.sunlin.dit.framework.common.enums.UserTypeEnum;
import com.sunlin.dit.framework.mybatis.core.query.LambdaQueryWrapperX;
import com.sunlin.dit.framework.operatelog.config.SunlinOperateLogConfiguration;
import com.sunlin.dit.framework.security.core.LoginUser;
import com.sunlin.dit.framework.security.core.util.SecurityFrameworkUtils;
import com.sunlin.dit.framework.test.core.ut.BaseDbUnitTest;
import com.sunlin.dit.module.infra.api.file.FileApi;
import com.sunlin.dit.module.ocr.dal.mysql.OcrRecognitionRecordMapper;
import com.sunlin.dit.module.ocr.framework.cache.OcrResultCache;
import com.sunlin.dit.module.ocr.framework.client.OcrPythonClient;
import com.sunlin.dit.module.ocr.framework.client.dto.OcrPythonRecognizeResponse;
import com.sunlin.dit.module.ocr.framework.config.OcrProperties;
import com.sunlin.dit.module.ocr.service.bo.OcrRecognizeBO;
import com.sunlin.dit.module.system.dal.dataobject.logger.OperateLogDO;
import com.sunlin.dit.module.system.dal.mysql.logger.OperateLogMapper;
import com.sunlin.dit.module.system.service.logger.OperateLogService;
import com.sunlin.dit.module.system.service.logger.OperateLogServiceImpl;
import jakarta.annotation.Resource;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.TestConfiguration;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Import;
import org.springframework.mock.web.MockHttpServletRequest;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.test.context.bean.override.mockito.MockitoBean;

import java.nio.charset.StandardCharsets;
import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyBoolean;
import static org.mockito.Mockito.when;

/**
 * AC-B3-3（放行硬条件）：证明 @LogRecord AOP 成功后，操作日志真实落入
 * system_operate_log，且 biz_id 是数字、可按 bizId 查回。
 *
 * 这里刻意使用真实的 bizlog-sdk AOP（@EnableLogRecord 由生产配置类提供）、
 * 真实的 LogRecordServiceImpl、真实的 OperateLogServiceImpl/Mapper 和 H2；
 * 唯一的测试替身是把 @Async 的 createOperateLogAsync 改为同步调用，避免
 * 异步刷库造成假阴性。外部 Python/Redis/存储依赖用 MockitoBean 隔离。
 */
@Import({
        SunlinOperateLogConfiguration.class,
        OcrServiceImpl.class,
        OperateLogServiceImpl.class,
        OcrLogRecordPersistenceTest.SynchronousOperateLogConfig.class
})
class OcrLogRecordPersistenceTest extends BaseDbUnitTest {

    @TestConfiguration(proxyBeanMethods = false)
    static class SynchronousOperateLogConfig {

        @Bean
        OcrProperties ocrProperties() {
            return new OcrProperties();
        }

        @Bean
        OperateLogCommonApi synchronousOperateLogApi(OperateLogService operateLogService) {
            // 生产走 createOperateLogAsync(@Async)；单测改同步，保证断言时已落库。
            return new OperateLogCommonApi() {
                @Override
                public void createOperateLog(OperateLogCreateReqDTO createReqDTO) {
                    operateLogService.createOperateLog(createReqDTO);
                }
            };
        }
    }

    @Resource
    private OcrService ocrService;
    @Resource
    private OperateLogMapper operateLogMapper;

    @MockitoBean
    private OcrPythonClient ocrPythonClient;
    @MockitoBean
    private OcrResultCache ocrResultCache;
    @MockitoBean
    private FileApi fileApi;
    @MockitoBean
    private OcrRecognitionRecordMapper ocrRecognitionRecordMapper;

    @Test
    void logRecordAnnotationPersistsNumericBizIdIntoOperateLog() {
        long bizId = 987654321L;
        String requestId = "b3-req-log-1";
        when(ocrResultCache.buildKey(any(), any(), any(), anyBoolean(), anyBoolean()))
                .thenReturn("ocr:result:v1:b3");
        when(ocrPythonClient.recognize(any())).thenReturn(OcrPythonRecognizeResponse.builder()
                .requestId("python-req").status("ok").detectedFormat("png")
                .pages(1).results(List.of()).build());

        LoginUser loginUser = new LoginUser();
        loginUser.setId(1L);
        loginUser.setUserType(UserTypeEnum.ADMIN.getValue());
        SecurityFrameworkUtils.setLoginUser(loginUser, new MockHttpServletRequest());

        try {
            OcrRecognizeBO bo = OcrRecognizeBO.builder()
                    .content("png-bytes".getBytes(StandardCharsets.UTF_8))
                    .fileName("sample.png")
                    .lang("en")
                    .withBox(false)
                    .withPreview(false)
                    .userId(loginUser.getId())
                    .requestId(requestId)
                    .bizId(bizId)
                    .build();
            assertEquals(requestId, ocrService.recognize(bo).getRequestId());

            OperateLogDO log = operateLogMapper.selectOne(
                    new LambdaQueryWrapperX<OperateLogDO>().eq(OperateLogDO::getBizId, bizId));
            assertNotNull(log, "@LogRecord 必须真实写入 system_operate_log，不能只设置参数");
            assertEquals(bizId, log.getBizId(), "biz_id 必须是数字，不能是 UUID");
            assertEquals("OCR 识别", log.getType());
            assertEquals("发起识别", log.getSubType());
            assertNotNull(log.getAction());
            assertTrue(log.getAction().contains(requestId),
                    "操作内容应包含当前 requestId，实际=" + log.getAction());
        } finally {
            SecurityContextHolder.clearContext();
        }
    }

}
