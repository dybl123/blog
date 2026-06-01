package com.yuan.mapper;

import com.yuan.model.dto.admin.AdminArticleCreateDTO;
import com.yuan.model.dto.common.ArticleListQueryDTO;
import com.yuan.model.entity.Article;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface ArticleMapper {

    List<Article> queryArticleSummaryPage(ArticleListQueryDTO query);

    Integer countByCondition(ArticleListQueryDTO query);

    Article queryArticleDetailById(@Param("id") Integer id);

    void insert(Article article);

    void deleteById(@Param("id") Integer id);

    void update(Article article);

    void incrementViewCount(@Param("id") Integer id);

    void incrementLikeCount(@Param("id") Integer id);

    void decrementLikeCount(@Param("id") Integer id);

    void incrementCommentCount(@Param("id") Integer id);

    void decrementCommentCount(@Param("id") Integer id);
}
