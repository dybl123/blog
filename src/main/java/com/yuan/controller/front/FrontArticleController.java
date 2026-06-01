package com.yuan.controller.front;

import com.yuan.model.common.PageResult;
import com.yuan.model.common.Result;
import com.yuan.model.dto.common.ArticleListQueryDTO;
import com.yuan.model.dto.front.FrontArticleListQueryDTO;
import com.yuan.model.vo.common.ArticleDetailVO;
import com.yuan.model.vo.common.ArticleSummaryVO;
import com.yuan.service.ArticleService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/front/article")
@RequiredArgsConstructor
public class FrontArticleController {

    private final ArticleService articleService;

    @GetMapping
    public Result<PageResult<ArticleSummaryVO>> queryFrontArticleSummaryPage(FrontArticleListQueryDTO frontQuery) {
        ArticleListQueryDTO query = new ArticleListQueryDTO();
        query.setPage(frontQuery.getPage());
        query.setSize(frontQuery.getSize());
        query.setCategoryId(frontQuery.getCategoryId());
        query.setTagId(frontQuery.getTagId());
        query.setKeyword(frontQuery.getKeyword());
        query.setIsVisible(true);
        return Result.success(articleService.queryArticleSummaryVOPage(query));
    }

    @GetMapping("/{id}")
    public Result<ArticleDetailVO> queryFrontArticleDetail(@PathVariable Integer id) {
        return Result.success(articleService.queryFrontArticleDetailVO(id));
    }

}
