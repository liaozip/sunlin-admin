package com.sunlin.dit.module.report.dal.mysql.goview;

import com.sunlin.dit.framework.common.pojo.PageParam;
import com.sunlin.dit.framework.common.pojo.PageResult;
import com.sunlin.dit.framework.mybatis.core.mapper.BaseMapperX;
import com.sunlin.dit.framework.mybatis.core.query.LambdaQueryWrapperX;
import com.sunlin.dit.module.report.dal.dataobject.goview.GoViewProjectDO;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface GoViewProjectMapper extends BaseMapperX<GoViewProjectDO> {

    default PageResult<GoViewProjectDO> selectPage(PageParam reqVO, Long userId) {
        return selectPage(reqVO, new LambdaQueryWrapperX<GoViewProjectDO>()
                .eq(GoViewProjectDO::getCreator, String.valueOf(userId)) // PG 严格类型：creator 列为 varchar，MySQL 隐式转换在 PG 下会报 varchar=bigint
                .orderByDesc(GoViewProjectDO::getId));
    }

}
