package com.yuan.model.dto.front;

import jakarta.validation.constraints.NotBlank;
import lombok.Data;

@Data
public class FrontCommentCreateDTO {

    @NotBlank(message = "昵称不能为空")
    private String nickname;

    @NotBlank(message = "评论内容不能为空")
    private String content;

    private String email;

    private Integer parentId;
}
