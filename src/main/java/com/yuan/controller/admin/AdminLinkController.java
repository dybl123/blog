package com.yuan.controller.admin;

import com.yuan.model.common.Result;
import com.yuan.model.vo.common.LinkApplicationVO;
import com.yuan.service.LinkService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/admin/link")
@RequiredArgsConstructor
public class AdminLinkController {

    private final LinkService linkService;

    @GetMapping
    public Result<List<LinkApplicationVO>> queryByStatus(@RequestParam(required = false) Boolean status) {
        return Result.success(linkService.queryByStatus(status));
    }

    @PutMapping("/{id}/show")
    public Result<Void> setVisible(@PathVariable Integer id) {
        linkService.setVisible(id);
        return Result.success();
    }

    @PutMapping("/{id}/hide")
    public Result<Void> setHidden(@PathVariable Integer id) {
        linkService.setHidden(id);
        return Result.success();
    }

    @DeleteMapping("/{id}")
    public Result<Void> delete(@PathVariable Integer id) {
        linkService.delete(id);
        return Result.success();
    }
}
