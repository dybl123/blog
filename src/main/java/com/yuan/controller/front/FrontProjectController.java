package com.yuan.controller.front;

import com.yuan.model.common.PageResult;
import com.yuan.model.common.Result;
import com.yuan.model.dto.common.ProjectListQueryDTO;
import com.yuan.model.vo.common.ProjectVO;
import com.yuan.service.ProjectService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/front/project")
@RequiredArgsConstructor
public class FrontProjectController {

    private final ProjectService projectService;

    @GetMapping
    public Result<PageResult<ProjectVO>> queryPage(ProjectListQueryDTO query) {
        return Result.success(projectService.queryPage(query));
    }
}
