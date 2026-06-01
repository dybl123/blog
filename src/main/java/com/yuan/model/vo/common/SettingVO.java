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
public class SettingVO {

    private Integer id;

    private String settingKey;

    private String settingValue;

    private String description;

    private LocalDateTime updatedTime;

}
