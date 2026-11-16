package com.sunlin.dit.module.pay.dal.mysql.notify;

import com.sunlin.dit.module.pay.dal.dataobject.notify.PayNotifyLogDO;
import com.sunlin.dit.framework.mybatis.core.mapper.BaseMapperX;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;

@Mapper
public interface PayNotifyLogMapper extends BaseMapperX<PayNotifyLogDO> {

    default List<PayNotifyLogDO> selectListByTaskId(Long taskId) {
        return selectList(PayNotifyLogDO::getTaskId, taskId);
    }

}
