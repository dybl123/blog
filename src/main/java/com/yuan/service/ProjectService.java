package com.yuan.service;

import com.yuan.model.common.PageResult;
import com.yuan.model.dto.admin.ProjectCreateDTO;
import com.yuan.model.dto.admin.ProjectUpdateDTO;
import com.yuan.model.dto.common.ProjectListQueryDTO;
import com.yuan.model.vo.common.ProjectVO;

public interface ProjectService {

    PageResult<ProjectVO> queryPage(ProjectListQueryDTO query);

    void create(ProjectCreateDTO projectCreateDTO);

    void update(Integer id, ProjectUpdateDTO projectUpdateDTO);

    void delete(Integer id);

}
