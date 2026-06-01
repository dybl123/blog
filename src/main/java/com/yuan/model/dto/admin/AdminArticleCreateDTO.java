package com.yuan.model.dto.admin;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

import java.util.List;


@Data
public class AdminArticleCreateDTO {

    private Integer id;

    @NotBlank(message = "文章标题不能为空")
    private String title;

    @NotBlank(message = "文章内容不能为空")
    private String content;

    @NotNull(message = "文章分类ID不能为空")
    private Integer categoryId;

    private List<Integer> tagIds;

    private String coverImage;

    private Boolean isVisible;

}
