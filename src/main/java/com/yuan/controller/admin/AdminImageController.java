package com.yuan.controller.admin;

import com.yuan.model.common.PageResult;
import com.yuan.model.common.Result;
import com.yuan.model.dto.admin.ImageUpdateRemarkDTO;
import com.yuan.model.dto.common.ImageListQueryDTO;
import com.yuan.model.vo.common.ImageVO;
import com.yuan.service.ImageService;
import com.yuan.util.ImageValidator;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

@RestController
@RequestMapping("/admin/image")
@RequiredArgsConstructor
public class AdminImageController {

    private final ImageService imageService;

    @GetMapping
    public Result<PageResult<ImageVO>> queryPage(ImageListQueryDTO query) {
        return Result.success(imageService.queryPage(query));
    }

    @PostMapping
    public Result<Void> upload(@RequestParam("file") MultipartFile file,
                               @RequestParam(value = "remark", required = false) String remark) {
        ImageValidator.validate(file);
        imageService.upload(file, remark);
        return Result.success();
    }

    @DeleteMapping("/{id}")
    public Result<Void> delete(@PathVariable Integer id) {
        imageService.delete(id);
        return Result.success();
    }

    @PutMapping("/{id}")
    public Result<Void> updateRemark(@PathVariable Integer id, @RequestBody ImageUpdateRemarkDTO imageUpdateRemarkDTO) {
        imageService.updateRemark(id, imageUpdateRemarkDTO);
        return Result.success();
    }

}
