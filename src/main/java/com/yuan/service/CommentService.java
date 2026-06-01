package com.yuan.service;

import com.yuan.model.dto.front.FrontCommentCreateDTO;
import com.yuan.model.vo.common.CommentVO;
import com.yuan.model.vo.front.FrontCommentVO;

import java.util.List;

public interface CommentService {

    List<CommentVO> queryByArticleId(Integer articleId);

    List<FrontCommentVO> queryVisibleByArticleId(Integer articleId);

    List<CommentVO> queryPending();

    void setVisible(Integer id);

    void setHidden(Integer id);

    void delete(Integer id);

    void createComment(Integer articleId, FrontCommentCreateDTO dto, boolean isAuthor);
}
