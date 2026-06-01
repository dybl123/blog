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
public class LeaveWordVO {

    private Integer id;

    private String nickname;

    private String email;

    private String content;

    private Boolean isVisible;

    private LocalDateTime createdTime;
}
