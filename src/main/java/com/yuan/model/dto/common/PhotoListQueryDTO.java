package com.yuan.model.dto.common;

import lombok.Data;

@Data
public class PhotoListQueryDTO {

    private Integer page = 1;

    private Integer size = 10;

    private Integer offset;

    private Integer albumId;

    private String title;

}
