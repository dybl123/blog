package com.yuan.mapper;

import com.yuan.model.entity.Admin;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface AdminMapper {

    Admin selectByName(String name);

    Admin selectById(Integer id);

    int updateLastLoginTime(Integer id);

}
