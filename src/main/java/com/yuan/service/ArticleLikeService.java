package com.yuan.service;

import com.yuan.model.entity.ArticleLike;

public interface ArticleLikeService {

    Integer like(Integer articleId, String visitorId);

    void unlike(Integer articleId, String visitorId);

    Integer queryLikeStatus(Integer articleId, String visitorId);
}
