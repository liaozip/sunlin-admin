package com.sunlin.dit.module.ocr.framework.cache;

import com.sunlin.dit.module.ocr.framework.config.OcrProperties;
import org.junit.jupiter.api.Test;
import org.springframework.test.util.ReflectionTestUtils;

import static org.junit.jupiter.api.Assertions.*;

/**
 * F-2 / AC-12：缓存键必须包含摘要、lang、withBox、withPreview（另含租户与模型版本）。
 */
class OcrResultCacheKeyTest {

    private OcrResultCache cache(String modelVersion) {
        OcrProperties properties = new OcrProperties();
        properties.setModelVersion(modelVersion);
        OcrResultCache cache = new OcrResultCache();
        ReflectionTestUtils.setField(cache, "properties", properties);
        return cache;
    }

    @Test
    void sameArgumentsProduceSameKey() {
        OcrResultCache cache = cache("v1");
        assertEquals(cache.buildKey(1L, "abc", "en,zh-Hans", true, false),
                cache.buildKey(1L, "abc", "en,zh-Hans", true, false));
    }

    @Test
    void flippingAnyFlagOrLangProducesNewKey() {
        OcrResultCache cache = cache("v1");
        String base = cache.buildKey(1L, "abc", "en,zh-Hans", true, false);
        assertNotEquals(base, cache.buildKey(1L, "abc", "en,zh-Hans", false, false));
        assertNotEquals(base, cache.buildKey(1L, "abc", "en,zh-Hans", true, true));
        assertNotEquals(base, cache.buildKey(1L, "abc", "en,zh-Hant", true, false));
        assertNotEquals(base, cache.buildKey(1L, "abd", "en,zh-Hans", true, false));
        assertTrue(base.contains(":true:false"));
    }

    @Test
    void tenantAndModelVersionArePartOfKey() {
        OcrResultCache cache = cache("v1");
        String base = cache.buildKey(1L, "abc", "en", true, false);
        assertNotEquals(base, cache.buildKey(2L, "abc", "en", true, false));
        assertNotEquals(base, cache("v2").buildKey(1L, "abc", "en", true, false));
    }

}
