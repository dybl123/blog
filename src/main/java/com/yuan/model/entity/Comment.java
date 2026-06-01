package com.yuan.model.entity;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

@Data
@Builder
@AllArgsConstructor
@NoArgsConstructor
public class Comment {

    private Integer id;

    private Integer articleId;

    private String nickname;

    private String email;

    private String content;

    private Integer parentId;

    private Boolean isAuthor;

    private Boolean isVisible;

    private LocalDateTime createdTime;
}
