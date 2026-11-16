package com.sunlin.dit.module.infra.dal.mysql.db;

import com.sunlin.dit.framework.mybatis.core.mapper.BaseMapperX;
import com.sunlin.dit.module.infra.dal.dataobject.db.DataSourceConfigDO;
import org.apache.ibatis.annotations.Mapper;

/**
 * 数据源配置 Mapper
 *
 * @author 芋道源码
 */
@Mapper
public interface DataSourceConfigMapper extends BaseMapperX<DataSourceConfigDO> {
}
