package com.yuan.controller.admin;

import com.yuan.model.common.PageResult;
import com.yuan.model.common.Result;
import com.yuan.model.dto.admin.PhotoCreateDTO;
import com.yuan.model.dto.admin.PhotoUpdateDTO;
import com.yuan.model.dto.common.PhotoListQueryDTO;
import com.yuan.model.vo.common.PhotoVO;
import com.yuan.service.PhotoService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import jakarta.validation.Valid;

@RestController
@RequestMapping("/admin/photo")
@RequiredArgsConstructor
public class AdminPhotoController {

    private final PhotoService photoService;

    @GetMapping
    public Result<PageResult<PhotoVO>> queryPage(PhotoListQueryDTO query) {
        return Result.success(photoService.queryPage(query));
    }

    @PostMapping
    public Result<Void> create(@Valid @RequestBody PhotoCreateDTO photoCreateDTO) {
        photoService.create(photoCreateDTO);
        return Result.success();
    }

    @PutMapping("/{id}")
    public Result<Void> update(@PathVariable Integer id, @Valid @RequestBody PhotoUpdateDTO photoUpdateDTO) {
        photoService.update(id, photoUpdateDTO);
        return Result.success();
    }

    @DeleteMapping("/{id}")
    public Result<Void> delete(@PathVariable Integer id) {
        photoService.delete(id);
        return Result.success();
    }

}
