package com.yuan.mapper;

import com.yuan.model.entity.LeaveWord;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface LeaveWordMapper {

    List<LeaveWord> queryAll();

    List<LeaveWord> queryInvisible();

    void updateVisible(@Param("id") Integer id, @Param("isVisible") Boolean isVisible);

    void deleteById(@Param("id") Integer id);
}
