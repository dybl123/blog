package com.yuan.service.impl;

import com.yuan.mapper.AdminMapper;
import com.yuan.model.entity.Admin;
import com.yuan.service.AdminService;
import com.yuan.service.LoginAttemptService;
import com.yuan.util.JwtUtil;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Service;

@Slf4j
@Service
@RequiredArgsConstructor
public class AdminServiceImpl implements AdminService {

    private final AdminMapper adminMapper;
    private final JwtUtil jwtUtil;
    private final BCryptPasswordEncoder passwordEncoder;
    private final LoginAttemptService loginAttemptService;


    @Override
    public String login(String name, String password) {
        if (loginAttemptService.isLocked(name)) {
            log.warn("【后台】登录失败：账号已锁定，用户名={}", name);
            throw new IllegalArgumentException("登录失败次数过多，账户已被锁定5分钟，请稍后再试");
        }

        Admin admin = adminMapper.selectByName(name);
        if (admin == null) {
            loginAttemptService.loginFailed(name);
            log.warn("【后台】登录失败：用户名不存在，用户名={}", name);
            int remaining = loginAttemptService.getRemainingAttempts(name);
            throw new IllegalArgumentException("用户名或密码错误，剩余尝试次数：" + remaining);
        }
        if (!admin.getStatus()) {
            log.warn("【后台】登录失败：账号已禁用，用户名={}", name);
            throw new IllegalArgumentException("账号已被禁用");
        }
        if (!passwordEncoder.matches(password, admin.getPassword())) {
            loginAttemptService.loginFailed(name);
            int remaining = loginAttemptService.getRemainingAttempts(name);
            if (remaining <= 0) {
                log.warn("【后台】登录失败：密码错误次数过多已锁定，用户名={}", name);
                throw new IllegalArgumentException("登录失败次数过多，账户已被锁定5分钟");
            }
            log.warn("【后台】登录失败：密码错误，用户名={}", name);
            throw new IllegalArgumentException("用户名或密码错误，剩余尝试次数：" + remaining);
        }

        loginAttemptService.loginSucceeded(name);
        adminMapper.updateLastLoginTime(admin.getId());
        log.info("【后台】登录成功，用户名={}", name);
        return jwtUtil.generateToken(admin.getId(), admin.getName());
    }

}
