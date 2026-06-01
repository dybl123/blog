package com.yuan.model.dto.admin;

import jakarta.validation.constraints.NotBlank;
import lombok.Data;

@Data
public class ProjectUpdateDTO {

    @NotBlank(message = "项目标题不能为空")
    private String title;

    private String coverImage;

    private String description;

    private String detailIntro;

    private String projectLink;

    private String githubLink;

    private Integer sort;

}
