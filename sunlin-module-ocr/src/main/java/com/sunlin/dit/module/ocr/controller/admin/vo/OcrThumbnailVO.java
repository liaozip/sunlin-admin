package com.sunlin.dit.module.ocr.controller.admin.vo;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class OcrThumbnailVO {

    @Schema(description = "页码")
    private Integer page;
    @Schema(description = "缩略图可访问地址")
    private String url;
    private Integer width;
    private Integer height;

}
