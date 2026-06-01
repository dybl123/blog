package com.yuan.controller.admin;

import com.yuan.model.common.PageResult;
import com.yuan.model.common.Result;
import com.yuan.model.dto.admin.SettingCreateDTO;
import com.yuan.model.dto.admin.SettingUpdateDTO;
import com.yuan.model.dto.common.SettingListQueryDTO;
import com.yuan.model.vo.common.SettingVO;
import com.yuan.service.SettingService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import jakarta.validation.Valid;

@RestController
@RequestMapping("/admin/setting")
@RequiredArgsConstructor
public class AdminSettingController {

    private final SettingService settingService;

    @GetMapping
    public Result<PageResult<SettingVO>> queryPage(SettingListQueryDTO query) {
        return Result.success(settingService.queryPage(query));
    }

    @PostMapping
    public Result<Void> create(@Valid @RequestBody SettingCreateDTO settingCreateDTO) {
        settingService.create(settingCreateDTO);
        return Result.success();
    }

    @PutMapping("/{id}")
    public Result<Void> update(@PathVariable Integer id, @Valid @RequestBody SettingUpdateDTO settingUpdateDTO) {
        settingService.update(id, settingUpdateDTO);
        return Result.success();
    }

    @DeleteMapping("/{id}")
    public Result<Void> delete(@PathVariable Integer id) {
        settingService.delete(id);
        return Result.success();
    }

}
