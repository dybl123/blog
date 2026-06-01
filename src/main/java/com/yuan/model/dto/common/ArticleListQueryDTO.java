package com.yuan.model.dto.common;

import lombok.Data;

@Data
public class ArticleListQueryDTO {

    private Integer page = 1;

    private Integer size = 10;

    private Integer offset;

    private Integer categoryId;

    private Integer tagId;

    private Boolean isVisible;

    private String keyword;

}
