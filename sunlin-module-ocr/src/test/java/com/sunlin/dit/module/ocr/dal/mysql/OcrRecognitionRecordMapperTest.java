package com.sunlin.dit.module.ocr.dal.mysql;

import com.sunlin.dit.framework.test.core.ut.BaseDbUnitTest;
import com.sunlin.dit.module.ocr.dal.dataobject.OcrRecognitionRecordDO;
import jakarta.annotation.Resource;
import org.junit.jupiter.api.Test;
import org.springframework.context.annotation.Import;

import static org.junit.jupiter.api.Assertions.*;

/**
 * AC-17：识别记录可插入并按 requestId 查询。
 */
@Import(OcrRecognitionRecordMapper.class)
class OcrRecognitionRecordMapperTest extends BaseDbUnitTest {

    @Resource
    private OcrRecognitionRecordMapper mapper;

    @Test
    void insertAndSelectByRequestId() {
        OcrRecognitionRecordDO record = new OcrRecognitionRecordDO();
        record.setBizId(9001L);
        record.setRequestId("req-mapper-1");
        record.setUserId(1L);
        record.setContentSha256("abc");
        record.setLang("en,zh-Hans,zh-Hant");
        record.setFileSize(4L);
        record.setStatus("SUCCESS");
        record.setDurationMs(12L);
        record.setResultRef("ocr:result:v1:1:unknown:abc:en:true:false");

        mapper.insert(record);

        OcrRecognitionRecordDO loaded = mapper.selectOne(
                new com.sunlin.dit.framework.mybatis.core.query.LambdaQueryWrapperX<OcrRecognitionRecordDO>()
                        .eq(OcrRecognitionRecordDO::getRequestId, "req-mapper-1"));
        assertNotNull(loaded);
        assertEquals("SUCCESS", loaded.getStatus());
        assertEquals(9001L, loaded.getBizId());
        assertEquals("abc", loaded.getContentSha256());
    }

    @Test
    void failRecordSatisfiesNotNullColumns() {
        OcrRecognitionRecordDO record = new OcrRecognitionRecordDO();
        record.setBizId(9002L);
        record.setRequestId("req-mapper-fail");
        record.setContentSha256("def");
        record.setLang("en");
        record.setFileSize(0L);
        record.setStatus("FAIL");
        record.setErrorCode("10420002");
        record.setDurationMs(3L);

        mapper.insert(record);

        OcrRecognitionRecordDO loaded = mapper.selectOne(
                new com.sunlin.dit.framework.mybatis.core.query.LambdaQueryWrapperX<OcrRecognitionRecordDO>()
                        .eq(OcrRecognitionRecordDO::getRequestId, "req-mapper-fail"));
        assertNotNull(loaded);
        assertEquals("FAIL", loaded.getStatus());
        assertEquals("10420002", loaded.getErrorCode());
        assertNotNull(loaded.getContentSha256());
        assertNotNull(loaded.getLang());
    }

}
