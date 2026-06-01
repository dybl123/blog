package com.yuan.controller.admin;

import com.yuan.model.common.PageResult;
import com.yuan.model.common.Result;
import com.yuan.model.dto.admin.AdminArticleCreateDTO;
import com.yuan.model.dto.admin.AdminArticleUpdateDTO;
import com.yuan.model.dto.common.ArticleListQueryDTO;
import com.yuan.model.vo.common.ArticleDetailVO;
import com.yuan.model.vo.common.ArticleSummaryVO;
import com.yuan.service.ArticleService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import jakarta.validation.Valid;

@RestController
@RequestMapping("/admin/article")
@RequiredArgsConstructor
public class AdminArticleController {

    private final ArticleService articleService;

    @GetMapping
    public Result<PageResult<ArticleSummaryVO>> queryAdminArticleSummaryPage(ArticleListQueryDTO query) {
        return Result.success(articleService.queryArticleSummaryVOPage(query));
    }

    @GetMapping("/{id}")
    public Result<ArticleDetailVO> queryAdminArticleDetail(@PathVariable Integer id) {
        return Result.success(articleService.queryArticleDetailVO(id));
    }

    @PostMapping
    public Result<Void> create(@Valid @RequestBody AdminArticleCreateDTO articleCreateDTO) {
        articleService.createArticle(articleCreateDTO);
        return Result.success();
    }

    @DeleteMapping("/{id}")
    public Result<Void> delete(@PathVariable Integer id) {
        articleService.delete(id);
        return Result.success();
    }

    @PutMapping("/{id}")
    public Result<Void> update(@PathVariable Integer id, @Valid @RequestBody AdminArticleUpdateDTO articleUpdateDTO) {
        articleService.update(id, articleUpdateDTO);
        return Result.success();
    }

}
