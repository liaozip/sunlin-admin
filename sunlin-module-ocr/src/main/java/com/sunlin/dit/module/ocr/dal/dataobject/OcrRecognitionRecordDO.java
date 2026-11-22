package com.sunlin.dit.module.ocr.dal.dataobject;

import com.baomidou.mybatisplus.annotation.KeySequence;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.sunlin.dit.framework.tenant.core.db.TenantBaseDO;
import lombok.Data;
import lombok.EqualsAndHashCode;

/**
 * OCR 识别记录。
 *
 * 继承 TenantBaseDO：多租户拦截器自动写入/过滤 tenant_id（与框架约定一致）。
 */
@TableName("ocr_recognition_record")
@KeySequence("ocr_recognition_record_seq")
@Data
@EqualsAndHashCode(callSuper = true)
public class OcrRecognitionRecordDO extends TenantBaseDO {

    @TableId
    private Long id;
    private String requestId;
    private Long userId;
    private String fileName;
    private String fileType;
    private Long fileSize;
    private String contentSha256;
    private String lang;
    private Boolean withBox;
    private Boolean withPreview;
    private Integer pageCount;
    private String status;
    private String errorCode;
    private Boolean cacheHit;
    private Long durationMs;
    private String resultRef;
    private String previewUrl;
    private String detailUrl;

}
