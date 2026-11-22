package com.sunlin.dit.module.ocr.framework.cache;

import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.sunlin.dit.module.ocr.framework.config.OcrProperties;
import com.sunlin.dit.module.ocr.service.bo.OcrRecognizeResultBO;
import lombok.extern.slf4j.Slf4j;
import org.springframework.dao.DataAccessException;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.stereotype.Repository;

import jakarta.annotation.Resource;

/**
 * OCR 成功结果缓存（F-2）。
 *
 * 键 = 命名空间 + 租户 + 模型版本 + 内容摘要 + lang + withBox + withPreview。
 * 任一标志位或语言变化都会生成新键；失败结果不缓存。
 */
@Slf4j
@Repository
public class OcrResultCache {

    public static final String KEY_PREFIX = "ocr:result:v1";

    @Resource
    private StringRedisTemplate stringRedisTemplate;
    @Resource
    private ObjectMapper objectMapper;
    @Resource
    private OcrProperties properties;

    public String buildKey(Long tenantId, String contentSha256, String lang,
                           boolean withBox, boolean withPreview) {
        String safeLang = lang == null ? "" : lang.trim();
        return KEY_PREFIX + ":"
                + (tenantId == null ? 0L : tenantId) + ":"
                + properties.getModelVersion() + ":"
                + contentSha256 + ":"
                + safeLang + ":"
                + withBox + ":"
                + withPreview;
    }

    public OcrRecognizeResultBO get(String key) {
        String json;
        try {
            json = stringRedisTemplate.opsForValue().get(key);
        } catch (DataAccessException ex) {
            // Redis 故障不能让一次识别失败：按未命中处理，交给 Python 重算。
            log.warn("[get] OCR 缓存读取失败，按未命中处理, key={}", key, ex);
            return null;
        }
        if (json == null) {
            return null;
        }
        try {
            return objectMapper.readValue(json, OcrRecognizeResultBO.class);
        } catch (JsonProcessingException ex) {
            // 损坏的缓存条目不能让识别失败：删除后重新识别。
            log.warn("[get] OCR 缓存反序列化失败，忽略该条目, key={}", key);
            try {
                stringRedisTemplate.delete(key);
            } catch (DataAccessException deleteEx) {
                log.warn("[get] OCR 缓存损坏条目删除失败，忽略, key={}", key, deleteEx);
            }
            return null;
        }
    }

    public void put(String key, OcrRecognizeResultBO value) {
        String json;
        try {
            json = objectMapper.writeValueAsString(value);
        } catch (JsonProcessingException ex) {
            log.warn("[put] OCR 缓存序列化失败，跳过缓存写入, key={}", key);
            return;
        }
        try {
            stringRedisTemplate.opsForValue().set(key, json, properties.getCacheTtl());
        } catch (DataAccessException ex) {
            // 写缓存失败只跳过缓存，不把一个已成功的 OCR 请求改成失败。
            log.warn("[put] OCR 缓存写入失败，跳过缓存, key={}", key, ex);
        }
    }

}
