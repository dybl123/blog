package com.yuan.controller.admin;

import com.yuan.model.common.Result;
import com.yuan.model.dto.admin.TagCreateDTO;
import com.yuan.model.dto.admin.TagUpdateDTO;
import com.yuan.model.entity.Tag;
import com.yuan.model.vo.common.CategoryDetailVO;
import com.yuan.model.vo.common.TagVO;
import com.yuan.service.TagService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import jakarta.validation.Valid;

@RestController
@RequestMapping("/admin/tag")
@RequiredArgsConstructor
public class AdminTagController {

    private final TagService tagService;

    @GetMapping
    public Result<List<TagVO>> queryCategoryDetailList() {
        return Result.success(tagService.queryTagList());
    }

    @PostMapping
    public Result<Void> create(@Valid @RequestBody TagCreateDTO tagCreateDTO) {
        tagService.create(tagCreateDTO);
        return Result.success();
    }

    @PutMapping("/{id}")
    public Result<Void> update(@PathVariable Integer id, @Valid @RequestBody TagUpdateDTO tagUpdateDTO) {
        tagService.update(id, tagUpdateDTO);
        return Result.success();
    }

    @DeleteMapping("/{id}")
    public Result<Void> delete(@PathVariable Integer id) {
        tagService.delete(id);
        return Result.success();
    }

}
