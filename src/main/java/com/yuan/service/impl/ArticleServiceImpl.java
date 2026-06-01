package com.yuan.service.impl;

import com.yuan.mapper.ArticleMapper;
import com.yuan.mapper.CategoryMapper;
import com.yuan.mapper.CommentMapper;
import com.yuan.mapper.TagMapper;
import com.yuan.model.common.PageResult;
import com.yuan.model.dto.admin.AdminArticleCreateDTO;
import com.yuan.model.dto.admin.AdminArticleUpdateDTO;
import com.yuan.model.dto.common.ArticleListQueryDTO;
import com.yuan.model.entity.Article;
import com.yuan.model.entity.Category;
import com.yuan.model.entity.Tag;
import com.yuan.model.vo.common.ArticleDetailVO;
import com.yuan.model.vo.common.ArticleSummaryVO;
import com.yuan.model.vo.common.CategorySummaryVO;
import com.yuan.model.vo.common.TagVO;
import com.yuan.service.ArticleService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.*;
import java.util.stream.Collectors;

@Slf4j
@Service
@RequiredArgsConstructor
public class ArticleServiceImpl implements ArticleService {

    private final ArticleMapper articleMapper;
    private final TagMapper tagMapper;
    private final CategoryMapper categoryMapper;
    private final CommentMapper commentMapper;

    @Override
    public PageResult<ArticleSummaryVO> queryArticleSummaryVOPage(ArticleListQueryDTO query) {

        int offset = (query.getPage() - 1) * query.getSize();
        query.setOffset(offset);
        List<Article> articles = articleMapper.queryArticleSummaryPage(query);
        if(articles == null || articles.isEmpty()) {
            return PageResult.<ArticleSummaryVO>builder().
                    total(0).
                    page(query.getPage()).
                    size(query.getSize()).
                    records(new ArrayList<>()).
                    build();
        }
        Integer total = articleMapper.countByCondition(query);

        CategorySummaryVO fixedCategorySummaryVO = null;
        Map<Integer, CategorySummaryVO> categoryMap = null;
        if(null != query.getCategoryId()) {
            Category category = categoryMapper.queryById(query.getCategoryId());
            if(category != null) fixedCategorySummaryVO = CategorySummaryVO.builder().id(category.getId()).name(category.getName()).build();
        } else {
            Set<Integer> categoryIds = new HashSet<>();
            for(Article article : articles) {
                Integer categoryId = article.getCategoryId();
                if(categoryId != null) categoryIds.add(categoryId);
            }
            if(!categoryIds.isEmpty()) {
                List<Category> categories = categoryMapper.queryByIds(categoryIds);
                categoryMap = categories.stream()
                        .collect(Collectors.toMap(
                                Category::getId,
                                c -> CategorySummaryVO.builder()
                                        .id(c.getId())
                                        .name(c.getName())
                                        .build()
                        ));
            }
        }

        List<ArticleSummaryVO> records = new ArrayList<>();
        for(Article article : articles) {
            List<Tag> tags = tagMapper.queryTagsByArticleId(article.getId());
            List<TagVO> tagVOs = tags.stream().map(t ->
                            TagVO.builder().id(t.getId()).name(t.getName()).color(t.getColor()).build()).
                    toList();

            CategorySummaryVO categorySummaryVO = null;
            if(fixedCategorySummaryVO != null) {
                categorySummaryVO = fixedCategorySummaryVO;
            } else if(categoryMap != null) {
                categorySummaryVO = categoryMap.get(article.getCategoryId());
            }

            ArticleSummaryVO adminArticleSummaryVO = ArticleSummaryVO.builder()
                    .id(article.getId())
                    .title(article.getTitle())
                    .isVisible(article.getIsVisible())
                    .viewCount(article.getViewCount())
                    .likeCount(article.getLikeCount())
                    .commentCount(article.getCommentCount())
                    .category(categorySummaryVO)
                    .tags(tagVOs)
                    .createdTime(article.getCreatedTime())
                    .updatedTime(article.getUpdatedTime())
                    .build();
            records.add(adminArticleSummaryVO);
        }
        return PageResult.<ArticleSummaryVO>builder().
                total(total).
                page(query.getPage()).
                size(query.getSize()).
                records(records).
                build();
    }

    @Override
    public ArticleDetailVO queryArticleDetailVO(Integer id) {
        Article article = articleMapper.queryArticleDetailById(id);
        if (article == null) {
            throw new IllegalArgumentException("文章不存在");
        }
        List<Tag> tags = tagMapper.queryTagsByArticleId(id);
        List<TagVO> tagVOs = tags.stream().map(t ->
                TagVO.builder().id(t.getId()).name(t.getName()).color(t.getColor()).build()).
                toList();
        Category category = categoryMapper.queryById(article.getCategoryId());
        CategorySummaryVO categorySummaryVO = CategorySummaryVO.builder().id(category.getId()).name(category.getName()).build();
        return ArticleDetailVO.builder()
                .id(article.getId())
                .title(article.getTitle())
                .content(article.getContent())
                .coverImage(article.getCoverImage())
                .isVisible(article.getIsVisible())
                .viewCount(article.getViewCount())
                .likeCount(article.getLikeCount())
                .commentCount(article.getCommentCount())
                .createdTime(article.getCreatedTime())
                .updatedTime(article.getUpdatedTime())
                .category(categorySummaryVO)
                .tags(tagVOs)
                .build();
    }

    @Override
    public ArticleDetailVO queryFrontArticleDetailVO(Integer id) {
        Article article = articleMapper.queryArticleDetailById(id);
        if (article == null || !article.getIsVisible()) {
            throw new IllegalArgumentException("文章不存在");
        }
        articleMapper.incrementViewCount(id);
        List<Tag> tags = tagMapper.queryTagsByArticleId(id);
        List<TagVO> tagVOs = tags.stream().map(t ->
                TagVO.builder().id(t.getId()).name(t.getName()).color(t.getColor()).build()).
                toList();
        Category category = categoryMapper.queryById(article.getCategoryId());
        CategorySummaryVO categorySummaryVO = CategorySummaryVO.builder().id(category.getId()).name(category.getName()).build();
        return ArticleDetailVO.builder()
                .id(article.getId())
                .title(article.getTitle())
                .content(article.getContent())
                .coverImage(article.getCoverImage())
                .isVisible(article.getIsVisible())
                .viewCount(article.getViewCount())
                .likeCount(article.getLikeCount())
                .commentCount(article.getCommentCount())
                .createdTime(article.getCreatedTime())
                .updatedTime(article.getUpdatedTime())
                .category(categorySummaryVO)
                .tags(tagVOs)
                .build();
    }

    @Override
    public void createArticle(AdminArticleCreateDTO articleCreateDTO) {
        Article article = Article.builder()
                .title(articleCreateDTO.getTitle())
                .content(articleCreateDTO.getContent())
                .categoryId(articleCreateDTO.getCategoryId())
                .coverImage(articleCreateDTO.getCoverImage())
                .isVisible(articleCreateDTO.getIsVisible())
                .build();
        articleMapper.insert(article);
        List<Integer> tagIds = articleCreateDTO.getTagIds();
        if(tagIds != null && !tagIds.isEmpty()) {
            tagMapper.insertArticleTags(tagIds, article.getId());
        }
        log.info("【后台】文章创建成功，articleId={}，title={}，categoryId={}，tagCount={}",
                article.getId(), article.getTitle(), article.getCategoryId(),
                tagIds != null ? tagIds.size() : 0);
    }

    @Transactional(rollbackFor = Exception.class)
    @Override
    public void delete(Integer id) {
        commentMapper.deleteByArticleId(id);
        tagMapper.deleteByArticleId(id);
        articleMapper.deleteById(id);
        log.info("【后台】文章删除成功，articleId={}", id);
    }

    @Transactional(rollbackFor = Exception.class)
    @Override
    public void update(Integer id, AdminArticleUpdateDTO articleUpdateDTO) {
        Article article = Article.builder()
                .id(id)
                .title(articleUpdateDTO.getTitle())
                .content(articleUpdateDTO.getContent())
                .categoryId(articleUpdateDTO.getCategoryId())
                .coverImage(articleUpdateDTO.getCoverImage())
                .isVisible(articleUpdateDTO.getIsVisible())
                .build();
        articleMapper.update(article);
        tagMapper.deleteByArticleId(article.getId());
        List<Integer> tagIds = articleUpdateDTO.getTagIds();
        if(tagIds != null && !tagIds.isEmpty()) {
            tagMapper.insertArticleTags(tagIds, article.getId());
        }
        log.info("【后台】文章更新成功，articleId={}，title={}，tagCount={}",
                id, article.getTitle(), tagIds != null ? tagIds.size() : 0);
    }

}
