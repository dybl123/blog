package com.yuan.mapper;

import com.yuan.model.entity.Comment;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface CommentMapper {

    List<Comment> queryByArticleId(@Param("articleId") Integer articleId);

    List<Comment> queryVisibleByArticleId(@Param("articleId") Integer articleId);

    List<Comment> queryInvisible();

    Comment queryById(@Param("id") Integer id);

    void updateVisible(@Param("id") Integer id, @Param("isVisible") Boolean isVisible);

    List<Comment> queryByParentId(@Param("parentId") Integer parentId);

    void deleteById(@Param("id") Integer id);

    void deleteByIds(@Param("ids") List<Integer> ids);

    void deleteByArticleId(@Param("articleId") Integer articleId);

    void insert(Comment comment);
}
