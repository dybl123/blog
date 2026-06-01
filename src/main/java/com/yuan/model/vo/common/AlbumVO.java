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
public class AlbumVO {

    private Integer id;

    private String name;

    private String description;

    private String coverImage;

    private Integer sort;

    private LocalDateTime createdTime;

    private LocalDateTime updatedTime;

}
