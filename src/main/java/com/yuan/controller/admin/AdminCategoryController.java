package com.yuan.controller.admin;

import com.yuan.model.common.Result;
import com.yuan.model.vo.common.CategoryDetailVO;
import com.yuan.service.CategoryService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/admin/category")
@RequiredArgsConstructor
public class AdminCategoryController {

    private final CategoryService categoryService;

    @GetMapping
    public Result<List<CategoryDetailVO>> queryCategoryDetailList() {
        List<CategoryDetailVO> categoryDetailList = categoryService.queryCategoryDetailList();
        return Result.success(categoryDetailList);
    }

}
