package com.sunlin.dit.module.ocr.controller.admin.vo;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class OcrRecognizeRespVO {

    @Schema(description = "请求编号，贯穿 Java/Python 日志与识别记录")
    private String requestId;
    @Schema(description = "实际使用的语言")
    private String lang;
    @Schema(description = "检测到的格式")
    private String detectedFormat;
    @Schema(description = "页数")
    private Integer pages;
    @Schema(description = "是否命中缓存")
    private Boolean cacheHit;
    @Schema(description = "逐页识别结果")
    private List<OcrPageVO> results;
    @Schema(description = "首个缩略图地址；withPreview=false 时为 null")
    private String previewUrl;
    @Schema(description = "预览产物；withPreview=false 时为 null")
    private OcrPreviewVO preview;

}
