package com.sunlin.dit.module.ocr.framework.cache;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.sunlin.dit.framework.test.core.ut.BaseMockitoUnitTest;
import com.sunlin.dit.module.ocr.framework.config.OcrProperties;
import com.sunlin.dit.module.ocr.service.bo.OcrRecognizeResultBO;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.springframework.data.redis.RedisConnectionFailureException;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.data.redis.core.ValueOperations;
import org.springframework.test.util.ReflectionTestUtils;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

/**
 * AC-M1-1：Redis 连接异常时缓存读写降级，不把故障冒泡给识别主流程。
 */
class OcrResultCacheDegradationTest extends BaseMockitoUnitTest {

    @Mock
    private StringRedisTemplate stringRedisTemplate;
    @Mock
    private ValueOperations<String, String> valueOperations;
    @InjectMocks
    private OcrResultCache cache;

    @BeforeEach
    void setUp() {
        ReflectionTestUtils.setField(cache, "objectMapper", new ObjectMapper());
        ReflectionTestUtils.setField(cache, "properties", new OcrProperties());
    }

    @Test
    void getTreatsRedisFailureAsCacheMiss() {
        when(stringRedisTemplate.opsForValue()).thenThrow(new RedisConnectionFailureException("down"));
        assertNull(cache.get("key"));
    }

    @Test
    void putSkipsWriteWhenRedisFails() {
        when(stringRedisTemplate.opsForValue()).thenThrow(new RedisConnectionFailureException("down"));
        assertDoesNotThrow(() -> cache.put("key", OcrRecognizeResultBO.builder()
                .requestId("req").pages(1).build()));
    }

    @Test
    void deleteOfCorruptEntryAlsoDegrades() {
        when(stringRedisTemplate.opsForValue()).thenReturn(valueOperations);
        when(valueOperations.get("key")).thenReturn("{broken");
        when(stringRedisTemplate.delete("key")).thenThrow(new RedisConnectionFailureException("down"));
        assertNull(cache.get("key"));
    }

}
