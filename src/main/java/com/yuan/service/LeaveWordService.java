package com.yuan.service;

import com.yuan.model.vo.common.LeaveWordVO;

import java.util.List;

public interface LeaveWordService {

    List<LeaveWordVO> queryAll();

    List<LeaveWordVO> queryPending();

    void setVisible(Integer id);

    void setHidden(Integer id);

    void delete(Integer id);
}
