package com.yuan.controller.admin;

import com.yuan.model.common.Result;
import com.yuan.model.vo.common.LeaveWordVO;
import com.yuan.service.LeaveWordService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/admin/leaveWord")
@RequiredArgsConstructor
public class AdminLeaveWordController {

    private final LeaveWordService leaveWordService;

    @GetMapping
    public Result<List<LeaveWordVO>> queryAll() {
        return Result.success(leaveWordService.queryAll());
    }

    @GetMapping("/pending")
    public Result<List<LeaveWordVO>> queryPending() {
        return Result.success(leaveWordService.queryPending());
    }

    @PutMapping("/{id}/show")
    public Result<Void> setVisible(@PathVariable Integer id) {
        leaveWordService.setVisible(id);
        return Result.success();
    }

    @PutMapping("/{id}/hide")
    public Result<Void> setHidden(@PathVariable Integer id) {
        leaveWordService.setHidden(id);
        return Result.success();
    }

    @DeleteMapping("/{id}")
    public Result<Void> delete(@PathVariable Integer id) {
        leaveWordService.delete(id);
        return Result.success();
    }
}
