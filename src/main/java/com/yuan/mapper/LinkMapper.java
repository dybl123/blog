package com.yuan.mapper;

import com.yuan.model.entity.Link;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface LinkMapper {

    List<Link> queryByStatus(@Param("status") Boolean status);

    void updateStatus(@Param("id") Integer id, @Param("status") Boolean status);

    void deleteById(@Param("id") Integer id);

    void insert(Link link);
}
