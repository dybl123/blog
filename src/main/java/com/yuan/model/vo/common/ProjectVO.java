package com.yuan.model.vo.common;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

@Data
@Builder
@AllArgsConstructor
@NoArgsConstructor
public class ProjectVO {

    private Integer id;

    private String title;

    private String coverImage;

    private String description;

    private String detailIntro;

    private String projectLink;

    private String githubLink;

    private Integer sort;

    private LocalDateTime createdTime;

    private LocalDateTime updatedTime;

}
