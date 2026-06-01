package com.yuan.service.impl;

import com.yuan.mapper.LeaveWordMapper;
import com.yuan.model.entity.LeaveWord;
import com.yuan.model.vo.common.LeaveWordVO;
import com.yuan.service.LeaveWordService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import java.util.List;

@Slf4j
@Service
@RequiredArgsConstructor
public class LeaveWordServiceImpl implements LeaveWordService {

    private final LeaveWordMapper leaveWordMapper;

    @Override
    public List<LeaveWordVO> queryAll() {
        List<LeaveWord> leaveWords = leaveWordMapper.queryAll();
        return leaveWords.stream()
                .map(lw -> LeaveWordVO.builder()
                        .id(lw.getId())
                        .nickname(lw.getNickname())
                        .email(lw.getEmail())
                        .content(lw.getContent())
                        .isVisible(lw.getIsVisible())
                        .createdTime(lw.getCreatedTime())
                        .build())
                .toList();
    }

    @Override
    public List<LeaveWordVO> queryPending() {
        List<LeaveWord> leaveWords = leaveWordMapper.queryInvisible();
        return leaveWords.stream()
                .map(lw -> LeaveWordVO.builder()
                        .id(lw.getId())
                        .nickname(lw.getNickname())
                        .email(lw.getEmail())
                        .content(lw.getContent())
                        .isVisible(lw.getIsVisible())
                        .createdTime(lw.getCreatedTime())
                        .build())
                .toList();
    }

    @Override
    public void setVisible(Integer id) {
        leaveWordMapper.updateVisible(id, true);
        log.info("【后台】留言审核通过，leaveWordId={}", id);
    }

    @Override
    public void setHidden(Integer id) {
        leaveWordMapper.updateVisible(id, false);
        log.info("【后台】留言已隐藏，leaveWordId={}", id);
    }

    @Override
    public void delete(Integer id) {
        leaveWordMapper.deleteById(id);
        log.info("【后台】留言删除成功，leaveWordId={}", id);
    }
}
