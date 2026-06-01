package com.yuan.service.impl;

import com.yuan.mapper.ProjectMapper;
import com.yuan.model.common.PageResult;
import com.yuan.model.dto.admin.ProjectCreateDTO;
import com.yuan.model.dto.admin.ProjectUpdateDTO;
import com.yuan.model.dto.common.ProjectListQueryDTO;
import com.yuan.model.entity.Project;
import com.yuan.model.vo.common.ProjectVO;
import com.yuan.service.ProjectService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;

@Slf4j
@Service
@RequiredArgsConstructor
public class ProjectServiceImpl implements ProjectService {

    private final ProjectMapper projectMapper;

    @Override
    public PageResult<ProjectVO> queryPage(ProjectListQueryDTO query) {
        int offset = (query.getPage() - 1) * query.getSize();
        query.setOffset(offset);
        List<Project> projects = projectMapper.queryPage(query);
        if (projects == null || projects.isEmpty()) {
            return PageResult.<ProjectVO>builder()
                    .total(0)
                    .page(query.getPage())
                    .size(query.getSize())
                    .records(new ArrayList<>())
                    .build();
        }
        Integer total = projectMapper.countByCondition(query);
        List<ProjectVO> records = projects.stream()
                .map(p -> ProjectVO.builder()
                        .id(p.getId())
                        .title(p.getTitle())
                        .coverImage(p.getCoverImage())
                        .description(p.getDescription())
                        .detailIntro(p.getDetailIntro())
                        .projectLink(p.getProjectLink())
                        .githubLink(p.getGithubLink())
                        .sort(p.getSort())
                        .createdTime(p.getCreatedTime())
                        .updatedTime(p.getUpdatedTime())
                        .build())
                .toList();
        return PageResult.<ProjectVO>builder()
                .total(total)
                .page(query.getPage())
                .size(query.getSize())
                .records(records)
                .build();
    }

    @Override
    public void create(ProjectCreateDTO projectCreateDTO) {
        Project project = Project.builder()
                .title(projectCreateDTO.getTitle())
                .coverImage(projectCreateDTO.getCoverImage())
                .description(projectCreateDTO.getDescription())
                .detailIntro(projectCreateDTO.getDetailIntro())
                .projectLink(projectCreateDTO.getProjectLink())
                .githubLink(projectCreateDTO.getGithubLink())
                .sort(projectCreateDTO.getSort())
                .build();
        projectMapper.insert(project);
        log.info("【后台】项目创建成功，projectId={}，title={}", project.getId(), project.getTitle());
    }

    @Override
    public void update(Integer id, ProjectUpdateDTO projectUpdateDTO) {
        Project project = Project.builder()
                .id(id)
                .title(projectUpdateDTO.getTitle())
                .coverImage(projectUpdateDTO.getCoverImage())
                .description(projectUpdateDTO.getDescription())
                .detailIntro(projectUpdateDTO.getDetailIntro())
                .projectLink(projectUpdateDTO.getProjectLink())
                .githubLink(projectUpdateDTO.getGithubLink())
                .sort(projectUpdateDTO.getSort())
                .build();
        projectMapper.update(project);
        log.info("【后台】项目更新成功，projectId={}，title={}", id, project.getTitle());
    }

    @Override
    public void delete(Integer id) {
        projectMapper.deleteById(id);
        log.info("【后台】项目删除成功，projectId={}", id);
    }

}
