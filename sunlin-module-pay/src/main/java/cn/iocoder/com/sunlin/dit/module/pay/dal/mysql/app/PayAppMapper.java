package com.sunlin.dit.module.pay.dal.mysql.app;

import com.sunlin.dit.framework.common.pojo.PageResult;
import com.sunlin.dit.framework.mybatis.core.mapper.BaseMapperX;
import com.sunlin.dit.framework.mybatis.core.query.LambdaQueryWrapperX;
import com.sunlin.dit.module.pay.controller.admin.app.vo.PayAppPageReqVO;
import com.sunlin.dit.module.pay.dal.dataobject.app.PayAppDO;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface PayAppMapper extends BaseMapperX<PayAppDO> {

    default PageResult<PayAppDO> selectPage(PayAppPageReqVO reqVO) {
        return selectPage(reqVO, new LambdaQueryWrapperX<PayAppDO>()
                .likeIfPresent(PayAppDO::getName, reqVO.getName())
                .likeIfPresent(PayAppDO::getAppKey, reqVO.getAppKey())
                .eqIfPresent(PayAppDO::getStatus, reqVO.getStatus())
                .betweenIfPresent(PayAppDO::getCreateTime, reqVO.getCreateTime())
                .orderByDesc(PayAppDO::getId));
    }

    default PayAppDO selectByAppKey(String appKey) {
        return selectOne(PayAppDO::getAppKey, appKey);
    }

}
