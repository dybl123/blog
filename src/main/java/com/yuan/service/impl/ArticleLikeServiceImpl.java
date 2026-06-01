package com.yuan.service.impl;

import com.yuan.mapper.ArticleLikeMapper;
import com.yuan.mapper.ArticleMapper;
import com.yuan.model.entity.ArticleLike;
import com.yuan.service.ArticleLikeService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Slf4j
@Service
@RequiredArgsConstructor
public class ArticleLikeServiceImpl implements ArticleLikeService {

    private final ArticleLikeMapper articleLikeMapper;
    private final ArticleMapper articleMapper;

    @Override
    @Transactional(rollbackFor = Exception.class)
    public Integer like(Integer articleId, String visitorId) {
        ArticleLike articleLike = ArticleLike.builder()
                .articleId(articleId)
                .visitorId(visitorId)
                .build();
        int rows = articleLikeMapper.insert(articleLike);
        if (rows > 0) {
            articleMapper.incrementLikeCount(articleId);
            log.info("【前台】文章点赞成功，articleId={}，visitorId={}", articleId, visitorId);
            return articleLike.getId();
        }
        ArticleLike existing = articleLikeMapper.queryByVisitorId(visitorId);
        return existing != null ? existing.getId() : null;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public void unlike(Integer articleId, String visitorId) {
        int rows = articleLikeMapper.deleteByVisitorId(visitorId);
        if (rows == 0) {
            throw new IllegalArgumentException("未点赞该文章");
        }
        articleMapper.decrementLikeCount(articleId);
        log.info("【前台】文章取消点赞成功，articleId={}，visitorId={}", articleId, visitorId);
    }

    @Override
    public Integer queryLikeStatus(Integer articleId, String visitorId) {
        ArticleLike articleLike = articleLikeMapper.queryByVisitorId(visitorId);
        return articleLike != null ? articleLike.getId() : null;
    }
}
