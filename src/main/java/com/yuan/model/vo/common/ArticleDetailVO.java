package com.yuan.model.vo.common;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;
import java.util.List;

@Data
@Builder
@AllArgsConstructor
@NoArgsConstructor
public class ArticleDetailVO {

    private Integer id;

    private String title;

    private String content;

    private CategorySummaryVO category;

    private List<TagVO> tags;

    private String coverImage;

    private Boolean isVisible;

    private Integer viewCount;

    private Integer likeCount;

    private Integer commentCount;

    private LocalDateTime createdTime;

    private LocalDateTime updatedTime;

}
