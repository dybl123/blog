package com.yuan.service;

import com.yuan.model.common.PageResult;
import com.yuan.model.dto.admin.AdminArticleCreateDTO;
import com.yuan.model.dto.admin.AdminArticleUpdateDTO;
import com.yuan.model.dto.common.ArticleListQueryDTO;
import com.yuan.model.vo.common.ArticleDetailVO;
import com.yuan.model.vo.common.ArticleSummaryVO;

public interface ArticleService {

    PageResult<ArticleSummaryVO> queryArticleSummaryVOPage(ArticleListQueryDTO query);

    ArticleDetailVO queryArticleDetailVO(Integer id);

    ArticleDetailVO queryFrontArticleDetailVO(Integer id);

    void createArticle(AdminArticleCreateDTO article);

    void delete(Integer id);

    void update(Integer id, AdminArticleUpdateDTO articleUpdateDTO);
}
