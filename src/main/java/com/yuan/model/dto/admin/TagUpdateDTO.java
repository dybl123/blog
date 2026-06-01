package com.yuan.model.dto.admin;

import jakarta.validation.constraints.NotBlank;
import lombok.Data;

@Data
public class TagUpdateDTO {

    @NotBlank(message = "标签名称不能为空")
    private String name;

    private String color;

}
