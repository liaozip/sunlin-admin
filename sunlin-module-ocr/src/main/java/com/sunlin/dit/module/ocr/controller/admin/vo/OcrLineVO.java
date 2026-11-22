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
public class OcrLineVO {

    @Schema(description = "行文本")
    private String text;
    @Schema(description = "四点坐标 [[x,y],[x,y],[x,y],[x,y]]；withBox=false 时为 null")
    private List<List<Integer>> box;
    @Schema(description = "行置信度 [0,1]")
    private Double confidence;

}
