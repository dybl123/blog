package com.yuan.controller.front;

import com.yuan.model.common.Result;
import com.yuan.service.VisitService;
import jakarta.servlet.http.HttpServletRequest;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/front/visit")
@RequiredArgsConstructor
public class FrontVisitController {

    private final VisitService visitService;

    @PostMapping
    public Result<Void> visit(HttpServletRequest request) {
        String visitorId = buildVisitorId(request);
        visitService.recordVisit(visitorId);
        return Result.success();
    }

    private String buildVisitorId(HttpServletRequest request) {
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
        return "visit_" + ip + "_" + uaPrefix;
    }
}
