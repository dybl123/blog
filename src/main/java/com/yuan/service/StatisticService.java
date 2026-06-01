package com.yuan.service;

import com.yuan.model.dto.common.StatisticListQueryDTO;
import com.yuan.model.vo.common.StatisticVO;

import java.util.List;

public interface StatisticService {

    List<StatisticVO> queryList(StatisticListQueryDTO query);

}
