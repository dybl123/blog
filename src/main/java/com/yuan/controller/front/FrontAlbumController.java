package com.yuan.controller.front;

import com.yuan.model.common.PageResult;
import com.yuan.model.common.Result;
import com.yuan.model.dto.common.AlbumListQueryDTO;
import com.yuan.model.vo.common.AlbumVO;
import com.yuan.service.AlbumService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/front/album")
@RequiredArgsConstructor
public class FrontAlbumController {

    private final AlbumService albumService;

    @GetMapping
    public Result<PageResult<AlbumVO>> queryPage(AlbumListQueryDTO query) {
        return Result.success(albumService.queryPage(query));
    }
}
