package com.yuan.mapper;

import com.yuan.model.entity.ArticleLike;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

@Mapper
public interface ArticleLikeMapper {

    int insert(ArticleLike articleLike);

    int deleteByVisitorId(@Param("visitorId") String visitorId);

    ArticleLike queryByVisitorId(@Param("visitorId") String visitorId);
}
