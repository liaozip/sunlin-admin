package com.sunlin.dit.module.report.convert.goview;

import com.sunlin.dit.framework.common.pojo.PageResult;
import com.sunlin.dit.module.report.controller.admin.goview.vo.project.GoViewProjectCreateReqVO;
import com.sunlin.dit.module.report.controller.admin.goview.vo.project.GoViewProjectRespVO;
import com.sunlin.dit.module.report.controller.admin.goview.vo.project.GoViewProjectUpdateReqVO;
import com.sunlin.dit.module.report.dal.dataobject.goview.GoViewProjectDO;
import org.mapstruct.Mapper;
import org.mapstruct.factory.Mappers;

@Mapper
public interface GoViewProjectConvert {

    GoViewProjectConvert INSTANCE = Mappers.getMapper(GoViewProjectConvert.class);

    GoViewProjectDO convert(GoViewProjectCreateReqVO bean);

    GoViewProjectDO convert(GoViewProjectUpdateReqVO bean);

    GoViewProjectRespVO convert(GoViewProjectDO bean);

    PageResult<GoViewProjectRespVO> convertPage(PageResult<GoViewProjectDO> page);

}
