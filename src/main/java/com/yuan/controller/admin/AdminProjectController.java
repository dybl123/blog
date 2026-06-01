package com.yuan.controller.admin;

import com.yuan.model.common.PageResult;
import com.yuan.model.common.Result;
import com.yuan.model.dto.admin.ProjectCreateDTO;
import com.yuan.model.dto.admin.ProjectUpdateDTO;
import com.yuan.model.dto.common.ProjectListQueryDTO;
import com.yuan.model.vo.common.ProjectVO;
import com.yuan.service.ProjectService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import jakarta.validation.Valid;

@RestController
@RequestMapping("/admin/project")
@RequiredArgsConstructor
public class AdminProjectController {

    private final ProjectService projectService;

    @GetMapping
    public Result<PageResult<ProjectVO>> queryPage(ProjectListQueryDTO query) {
        return Result.success(projectService.queryPage(query));
    }

    @PostMapping
    public Result<Void> create(@Valid @RequestBody ProjectCreateDTO projectCreateDTO) {
        projectService.create(projectCreateDTO);
        return Result.success();
    }

    @PutMapping("/{id}")
    public Result<Void> update(@PathVariable Integer id, @Valid @RequestBody ProjectUpdateDTO projectUpdateDTO) {
        projectService.update(id, projectUpdateDTO);
        return Result.success();
    }

    @DeleteMapping("/{id}")
    public Result<Void> delete(@PathVariable Integer id) {
        projectService.delete(id);
        return Result.success();
    }

}
