package com.yuan.controller.front;

import com.yuan.model.common.Result;
import com.yuan.model.dto.front.FrontCommentCreateDTO;
import com.yuan.model.vo.front.FrontCommentVO;
import com.yuan.service.CommentService;
import com.yuan.util.JwtUtil;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/front/comment")
@RequiredArgsConstructor
public class FrontCommentController {

    private final CommentService commentService;
    private final JwtUtil jwtUtil;

    @GetMapping("/{articleId}")
    public Result<List<FrontCommentVO>> queryVisibleComments(@PathVariable Integer articleId) {
        return Result.success(commentService.queryVisibleByArticleId(articleId));
    }

    @PostMapping("/{articleId}")
    public Result<Void> createComment(@PathVariable Integer articleId,
                                      @Valid @RequestBody FrontCommentCreateDTO dto,
                                      HttpServletRequest request) {
        boolean isAuthor = checkAuthor(request);
        commentService.createComment(articleId, dto, isAuthor);
        return Result.success();
    }

    private boolean checkAuthor(HttpServletRequest request) {
        String authHeader = request.getHeader("Authorization");
        if (authHeader == null || !authHeader.startsWith("Bearer ")) {
            return false;
        }
        String token = authHeader.substring(7);
        return jwtUtil.validateToken(token);
    }
}
