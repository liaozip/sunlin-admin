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
public class OcrPageVO {

    @Schema(description = "页码，从 1 开始")
    private Integer page;
    @Schema(description = "页文本")
    private String text;
    @Schema(description = "页置信度（行置信度均值）")
    private Double confidence;
    @Schema(description = "行结果")
    private List<OcrLineVO> lines;

}
