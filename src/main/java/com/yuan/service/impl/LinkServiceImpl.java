package com.yuan.service.impl;

import com.yuan.mapper.LinkMapper;
import com.yuan.model.entity.Link;
import com.yuan.model.vo.common.LinkApplicationVO;
import com.yuan.service.ImageService;
import com.yuan.service.LinkService;
import com.yuan.util.ImageValidator;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import java.util.List;

@Slf4j
@Service
@RequiredArgsConstructor
public class LinkServiceImpl implements LinkService {

    private final LinkMapper linkMapper;
    private final ImageService imageService;

    @Override
    public List<LinkApplicationVO> queryByStatus(Boolean status) {
        List<Link> links = linkMapper.queryByStatus(status);
        return links.stream()
                .map(link -> LinkApplicationVO.builder()
                        .id(link.getId())
                        .nickname(link.getNickname())
                        .avatar(link.getAvatar())
                        .email(link.getEmail())
                        .blogUrl(link.getBlogUrl())
                        .description(link.getDescription())
                        .status(link.getStatus())
                        .createdTime(link.getCreatedTime())
                        .build())
                .toList();
    }

    @Override
    public void setVisible(Integer id) {
        linkMapper.updateStatus(id, true);
        log.info("【后台】友链审核通过，linkId={}", id);
    }

    @Override
    public void setHidden(Integer id) {
        linkMapper.updateStatus(id, false);
        log.info("【后台】友链已隐藏，linkId={}", id);
    }

    @Override
    public void delete(Integer id) {
        linkMapper.deleteById(id);
        log.info("【后台】友链删除成功，linkId={}", id);
    }

    @Override
    public void apply(String nickname, String email, MultipartFile avatar, String blogUrl, String description) {
        String avatarUrl = null;
        if (avatar != null && !avatar.isEmpty()) {
            ImageValidator.validate(avatar);
            avatarUrl = imageService.upload(avatar, "link_avatar - " + nickname);
        }
        Link link = Link.builder()
                .nickname(nickname)
                .avatar(avatarUrl)
                .email(email)
                .blogUrl(blogUrl)
                .description(description)
                .status(false)
                .build();
        linkMapper.insert(link);
        log.info("【前台】友链申请提交成功，linkId={}，nickname={}", link.getId(), nickname);
    }
}
