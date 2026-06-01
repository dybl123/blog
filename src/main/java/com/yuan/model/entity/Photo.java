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
public class Photo {

    private Integer id;

    private Integer albumId;

    private String title;

    private String imageUrl;

    private Integer sort;

    private LocalDateTime uploadTime;
}
