package com.yuan.model.dto.common;

import lombok.Data;

@Data
public class ImageListQueryDTO {

    private Integer page = 1;

    private Integer size = 10;

    private Integer offset;

    private String remark;

}
