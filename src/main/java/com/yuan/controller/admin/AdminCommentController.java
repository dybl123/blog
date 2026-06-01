package com.yuan.controller.admin;

import com.yuan.model.common.Result;
import com.yuan.model.vo.common.CommentVO;
import com.yuan.service.CommentService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/admin/comment")
@RequiredArgsConstructor
public class AdminCommentController {

    private final CommentService commentService;

    @GetMapping
    public Result<List<CommentVO>> queryByArticleId(@RequestParam Integer articleId) {
        return Result.success(commentService.queryByArticleId(articleId));
    }

    @GetMapping("/pending")
    public Result<List<CommentVO>> queryPending() {
        return Result.success(commentService.queryPending());
    }

    @PutMapping("/{id}/show")
    public Result<Void> setVisible(@PathVariable Integer id) {
        commentService.setVisible(id);
        return Result.success();
    }

    @PutMapping("/{id}/hide")
    public Result<Void> setHidden(@PathVariable Integer id) {
        commentService.setHidden(id);
        return Result.success();
    }

    @DeleteMapping("/{id}")
    public Result<Void> delete(@PathVariable Integer id) {
        commentService.delete(id);
        return Result.success();
    }
}
