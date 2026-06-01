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
public class Link {

    private Integer id;

    private String nickname;

    private String avatar;

    private String email;

    private String blogUrl;

    private String description;

    private Boolean status;

    private LocalDateTime createdTime;
}
