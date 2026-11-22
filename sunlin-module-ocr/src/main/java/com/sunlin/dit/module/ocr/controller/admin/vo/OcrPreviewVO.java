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
public class OcrPreviewVO {

    @Schema(description = "缩略图列表")
    private List<OcrThumbnailVO> thumbnails;
    @Schema(description = "PDF/多页 TIFF 详览地址，供前端 pdf.js 使用；其他格式为 null")
    private String detailUrl;
    @Schema(description = "详览类型，当前为 pdf")
    private String detailType;

}
