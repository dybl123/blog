package com.yuan.controller.admin;

import com.yuan.model.dto.admin.AdminLoginDTO;
import com.yuan.model.common.Result;
import com.yuan.service.AdminService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.web.bind.annotation.*;

import jakarta.validation.Valid;

@Slf4j
@RestController
@RequestMapping("/admin")
@RequiredArgsConstructor
public class AdminAuthController {

    private final AdminService adminService;

    @PostMapping("/login")
    public Result<String> login(@Valid @RequestBody AdminLoginDTO dto) {
        String token = adminService.login(dto.getName(), dto.getPassword());
        return Result.success(token);
    }

    @PostMapping("/logout")
    public Result<Void> logout() {
        log.info("【后台】管理员登出");
        return Result.success();
    }

}
