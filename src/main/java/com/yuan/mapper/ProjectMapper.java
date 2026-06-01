package com.yuan.mapper;

import com.yuan.model.dto.common.ProjectListQueryDTO;
import com.yuan.model.entity.Project;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;

@Mapper
public interface ProjectMapper {

    List<Project> queryPage(ProjectListQueryDTO query);

    Integer countByCondition(ProjectListQueryDTO query);

    void insert(Project project);

    void update(Project project);

    void deleteById(Integer id);

}
