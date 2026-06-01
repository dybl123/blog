package com.yuan.controller.admin;

import com.yuan.model.common.PageResult;
import com.yuan.model.common.Result;
import com.yuan.model.dto.admin.AlbumCreateDTO;
import com.yuan.model.dto.admin.AlbumUpdateDTO;
import com.yuan.model.dto.common.AlbumListQueryDTO;
import com.yuan.model.vo.common.AlbumVO;
import com.yuan.service.AlbumService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import jakarta.validation.Valid;

@RestController
@RequestMapping("/admin/album")
@RequiredArgsConstructor
public class AdminAlbumController {

    private final AlbumService albumService;

    @GetMapping
    public Result<PageResult<AlbumVO>> queryPage(AlbumListQueryDTO query) {
        return Result.success(albumService.queryPage(query));
    }

    @PostMapping
    public Result<Void> create(@Valid @RequestBody AlbumCreateDTO albumCreateDTO) {
        albumService.create(albumCreateDTO);
        return Result.success();
    }

    @PutMapping("/{id}")
    public Result<Void> update(@PathVariable Integer id, @Valid @RequestBody AlbumUpdateDTO albumUpdateDTO) {
        albumService.update(id, albumUpdateDTO);
        return Result.success();
    }

    @DeleteMapping("/{id}")
    public Result<Void> delete(@PathVariable Integer id) {
        albumService.delete(id);
        return Result.success();
    }

}
