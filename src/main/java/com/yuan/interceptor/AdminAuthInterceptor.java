package com.yuan.interceptor;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.yuan.mapper.AdminMapper;
import com.yuan.model.common.Result;
import com.yuan.model.entity.Admin;
import com.yuan.util.JwtUtil;
import io.jsonwebtoken.Claims;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import org.springframework.web.servlet.HandlerInterceptor;

@Slf4j
@Component
public class AdminAuthInterceptor implements HandlerInterceptor {

    private final JwtUtil jwtUtil;
    private final AdminMapper adminMapper;
    private final ObjectMapper objectMapper;

    public AdminAuthInterceptor(JwtUtil jwtUtil, AdminMapper adminMapper, ObjectMapper objectMapper) {
        this.jwtUtil = jwtUtil;
        this.adminMapper = adminMapper;
        this.objectMapper = objectMapper;
    }

    @Override
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception {
        if ("OPTIONS".equalsIgnoreCase(request.getMethod())) {
            return true;
        }

        String token = getTokenFromHeader(request);
        if (token == null || token.isEmpty()) {
            log.warn("【后台】鉴权失败：缺少token，请求路径={}", request.getRequestURI());
            response.setContentType("application/json;charset=UTF-8");
            response.setStatus(401);
            response.getWriter().write(objectMapper.writeValueAsString(Result.fail(401, "未登录或登录已过期")));
            return false;
        }

        Claims claims;
        try {
            claims = jwtUtil.parseToken(token);
        } catch (Exception e) {
            log.warn("【后台】鉴权失败：token无效，请求路径={}", request.getRequestURI());
            response.setContentType("application/json;charset=UTF-8");
            response.setStatus(401);
            response.getWriter().write(objectMapper.writeValueAsString(
                    Result.fail(401, "未登录或登录已过期")));
            return false;
        }
        Integer adminId = Integer.valueOf(claims.getSubject());
        Admin admin = adminMapper.selectById(adminId);
        if (admin == null || !admin.getStatus()) {
            log.warn("【后台】鉴权失败：账号不存在或已禁用，adminId={}，请求路径={}", adminId, request.getRequestURI());
            response.setContentType("application/json;charset=UTF-8");
            response.setStatus(401);
            response.getWriter().write(objectMapper.writeValueAsString(Result.fail(401, "账号已被禁用")));
            return false;
        }
        return true;
    }

    private String getTokenFromHeader(HttpServletRequest request) {
        String authHeader = request.getHeader("Authorization");
        if (authHeader != null && authHeader.startsWith("Bearer ")) {
            return authHeader.substring(7);
        }
        return null;
    }

}
