package com.yuan.model.dto.admin;

import jakarta.validation.constraints.NotBlank;
import lombok.Data;

@Data
public class AlbumCreateDTO {

    @NotBlank(message = "相册名称不能为空")
    private String name;

    private String description;

    private String coverImage;

    private Integer sort;

}
