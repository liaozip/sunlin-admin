package com.sunlin.dit.module.ocr.controller.admin.vo;

import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.NotNull;
import lombok.Data;
import org.springframework.web.multipart.MultipartFile;

/**
 * 管理后台 OCR 识别请求（multipart/form-data）。
 */
@Data
public class OcrRecognizeReqVO {

    @Schema(description = "原始文件；仅接受 multipart 文件，不接受 URL", requiredMode = Schema.RequiredMode.REQUIRED)
    @NotNull(message = "文件不能为空")
    private MultipartFile file;

    @Schema(description = "识别语言，逗号分隔", defaultValue = "en,zh-Hans,zh-Hant")
    private String lang = "en,zh-Hans,zh-Hant";

    @Schema(description = "是否返回四点坐标", defaultValue = "true")
    private Boolean withBox = Boolean.TRUE;

    @Schema(description = "是否生成预览产物", defaultValue = "false")
    private Boolean withPreview = Boolean.FALSE;

}
