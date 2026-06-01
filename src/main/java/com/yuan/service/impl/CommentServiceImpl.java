package com.yuan.service.impl;

import com.yuan.mapper.ArticleMapper;
import com.yuan.mapper.CommentMapper;
import com.yuan.model.dto.front.FrontCommentCreateDTO;
import com.yuan.model.entity.Comment;
import com.yuan.model.vo.common.CommentVO;
import com.yuan.model.vo.front.FrontCommentVO;
import com.yuan.service.CommentService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import java.util.List;

@Slf4j
@Service
@RequiredArgsConstructor
public class CommentServiceImpl implements CommentService {

    private final CommentMapper commentMapper;
    private final ArticleMapper articleMapper;

    @Override
    public List<CommentVO> queryByArticleId(Integer articleId) {
        List<Comment> comments = commentMapper.queryByArticleId(articleId);
        return comments.stream()
                .map(c -> CommentVO.builder()
                        .id(c.getId())
                        .articleId(c.getArticleId())
                        .nickname(c.getNickname())
                        .email(c.getEmail())
                        .content(c.getContent())
                        .parentId(c.getParentId())
                        .isAuthor(c.getIsAuthor())
                        .isVisible(c.getIsVisible())
                        .createdTime(c.getCreatedTime())
                        .build())
                .toList();
    }

    @Override
    public List<FrontCommentVO> queryVisibleByArticleId(Integer articleId) {
        List<Comment> comments = commentMapper.queryVisibleByArticleId(articleId);
        return comments.stream()
                .map(c -> FrontCommentVO.builder()
                        .id(c.getId())
                        .articleId(c.getArticleId())
                        .nickname(c.getNickname())
                        .content(c.getContent())
                        .parentId(c.getParentId())
                        .isAuthor(c.getIsAuthor())
                        .createdTime(c.getCreatedTime())
                        .build())
                .toList();
    }

    @Override
    public List<CommentVO> queryPending() {
        List<Comment> comments = commentMapper.queryInvisible();
        return comments.stream()
                .map(c -> CommentVO.builder()
                        .id(c.getId())
                        .articleId(c.getArticleId())
                        .nickname(c.getNickname())
                        .email(c.getEmail())
                        .content(c.getContent())
                        .parentId(c.getParentId())
                        .isAuthor(c.getIsAuthor())
                        .isVisible(c.getIsVisible())
                        .createdTime(c.getCreatedTime())
                        .build())
                .toList();
    }

    @Override
    public void setVisible(Integer id) {
        Comment comment = commentMapper.queryById(id);
        if (comment == null) {
            throw new IllegalArgumentException("评论不存在");
        }
        commentMapper.updateVisible(id, true);
        articleMapper.incrementCommentCount(comment.getArticleId());
        log.info("【后台】评论审核通过，commentId={}，articleId={}", id, comment.getArticleId());
    }

    @Override
    public void setHidden(Integer id) {
        Comment comment = commentMapper.queryById(id);
        if (comment == null) {
            throw new IllegalArgumentException("评论不存在");
        }
        commentMapper.updateVisible(id, false);
        articleMapper.decrementCommentCount(comment.getArticleId());
        log.info("【后台】评论已隐藏，commentId={}，articleId={}", id, comment.getArticleId());
    }

    @Override
    public void delete(Integer id) {
        Comment comment = commentMapper.queryById(id);
        if (comment == null) {
            throw new IllegalArgumentException("评论不存在");
        }
        // 递归收集所有子评论ID
        List<Integer> allIds = new java.util.ArrayList<>();
        allIds.add(id);
        collectDescendantIds(id, allIds);
        // 统计可见评论数（用于扣减）
        long visibleCount = allIds.stream()
                .filter(descId -> {
                    if (descId.equals(id)) return comment.getIsVisible();
                    Comment c = commentMapper.queryById(descId);
                    return c != null && Boolean.TRUE.equals(c.getIsVisible());
                })
                .count();
        // 批量删除
        commentMapper.deleteByIds(allIds);
        for (int i = 0; i < visibleCount; i++) {
            articleMapper.decrementCommentCount(comment.getArticleId());
        }
        log.info("【后台】评论级联删除成功，rootId={}，共删除{}条（含子评论），可见{}条，articleId={}",
                id, allIds.size(), visibleCount, comment.getArticleId());
    }

    private void collectDescendantIds(Integer parentId, java.util.List<Integer> collector) {
        java.util.List<Comment> children = commentMapper.queryByParentId(parentId);
        for (Comment child : children) {
            collector.add(child.getId());
            collectDescendantIds(child.getId(), collector);
        }
    }

    @Override
    public void createComment(Integer articleId, FrontCommentCreateDTO dto, boolean isAuthor) {
        Comment comment = Comment.builder()
                .articleId(articleId)
                .nickname(dto.getNickname())
                .email(dto.getEmail())
                .content(dto.getContent())
                .parentId(dto.getParentId())
                .isAuthor(isAuthor)
                .isVisible(isAuthor)
                .build();
        commentMapper.insert(comment);
        if (isAuthor) {
            articleMapper.incrementCommentCount(articleId);
        }
        log.info("【前台】评论添加成功，commentId={}，articleId={}，isAuthor={}，isVisible={}",
                comment.getId(), articleId, isAuthor, isAuthor);
    }
}
