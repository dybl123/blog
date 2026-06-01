package com.yuan.model.dto.front;

import lombok.Data;

@Data
public class FrontArticleListQueryDTO {

    private Integer page = 1;

    private Integer size = 10;

    private Integer categoryId;

    private Integer tagId;

    private String keyword;

}
