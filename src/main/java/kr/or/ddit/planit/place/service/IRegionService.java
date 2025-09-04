package kr.or.ddit.planit.place.service;

import java.util.List;

import kr.or.ddit.planit.vo.RegionVo;

public interface IRegionService {
	
	public List<RegionVo> regionList();
	
	public List<RegionVo> subRegionList(RegionVo region);
}
