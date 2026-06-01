package com.yuan.model.vo.front;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

@Data
@Builder
@AllArgsConstructor
@NoArgsConstructor
public class FrontCommentVO {

    private Integer id;

    private Integer articleId;

    private String nickname;

    private String content;

    private Integer parentId;

    private Boolean isAuthor;

    private LocalDateTime createdTime;
}
