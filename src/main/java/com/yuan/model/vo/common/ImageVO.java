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
public class ImageVO {

    private Integer id;

    private String imageUrl;

    private String remark;

    private LocalDateTime createdTime;
}
