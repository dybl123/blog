package com.yuan.model.dto.admin;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

@Data
public class PhotoCreateDTO {

    @NotNull(message = "相册ID不能为空")
    private Integer albumId;

    private String title;

    @NotBlank(message = "图片URL不能为空")
    private String imageUrl;

    private Integer sort;

}
