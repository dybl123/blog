package com.yuan.controller.front;

import com.yuan.model.common.PageResult;
import com.yuan.model.common.Result;
import com.yuan.model.dto.common.PhotoListQueryDTO;
import com.yuan.model.vo.common.PhotoVO;
import com.yuan.service.PhotoService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/front/photo")
@RequiredArgsConstructor
public class FrontPhotoController {

    private final PhotoService photoService;

    @GetMapping
    public Result<PageResult<PhotoVO>> queryPage(PhotoListQueryDTO query) {
        return Result.success(photoService.queryPage(query));
    }
}
