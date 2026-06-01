package com.yuan.model.dto.admin;

import jakarta.validation.constraints.NotBlank;
import lombok.Data;

@Data
public class SettingUpdateDTO {

    @NotBlank(message = "设置键不能为空")
    private String settingKey;

    @NotBlank(message = "设置值不能为空")
    private String settingValue;

    private String description;

}
