package com.yuan.mapper;

import com.yuan.model.entity.Tag;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface TagMapper {

    List<Tag> queryTagsByArticleId(@Param("articleId") Integer articleId);

    void insertArticleTags(@Param("tagIds") List<Integer> tagIds,@Param("articleId") Integer id);

    void deleteByArticleId(Integer id);

    List<Tag> queryAll();

    void insert(Tag tag);

    void update(Tag tag);

    void deleteById(Integer id);

    void deleteTagArticleByTagId(Integer id);
}
