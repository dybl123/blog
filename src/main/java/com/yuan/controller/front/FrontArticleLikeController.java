package com.yuan.controller.front;

import com.yuan.model.common.Result;
import com.yuan.service.ArticleLikeService;
import jakarta.servlet.http.HttpServletRequest;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/front/article/like")
@RequiredArgsConstructor
public class FrontArticleLikeController {

    private final ArticleLikeService articleLikeService;

    @PostMapping("/{id}")
    public Result<Integer> like(@PathVariable Integer id, HttpServletRequest request) {
        String visitorId = buildVisitorId(id, request);
        return Result.success(articleLikeService.like(id, visitorId));
    }

    @DeleteMapping("/{id}")
    public Result<Void> unlike(@PathVariable Integer id, HttpServletRequest request) {
        String visitorId = buildVisitorId(id, request);
        articleLikeService.unlike(id, visitorId);
        return Result.success();
    }

    @GetMapping("/{id}")
    public Result<Integer> queryLikeStatus(@PathVariable Integer id, HttpServletRequest request) {
        String visitorId = buildVisitorId(id, request);
        return Result.success(articleLikeService.queryLikeStatus(id, visitorId));
    }

    private String buildVisitorId(Integer articleId, HttpServletRequest request) {
        String ip = request.getHeader("X-Forwarded-For");
        if (ip == null || ip.isEmpty()) {
            ip = request.getHeader("X-Real-IP");
        }
        if (ip == null || ip.isEmpty()) {
            ip = request.getRemoteAddr();
        }
        if (ip.contains(",")) {
            ip = ip.substring(0, ip.indexOf(",")).trim();
        }
        String ua = request.getHeader("User-Agent");
        String uaPrefix = ua != null ? ua.substring(0, Math.min(ua.length(), 50)) : "";
        return articleId + "_" + ip + "_" + uaPrefix;
    }
}
