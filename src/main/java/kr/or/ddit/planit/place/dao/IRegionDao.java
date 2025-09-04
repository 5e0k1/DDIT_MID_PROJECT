package kr.or.ddit.planit.place.dao;

import java.util.List;

import kr.or.ddit.planit.vo.RegionVo;

public interface IRegionDao {
	
	public List<RegionVo> regionList();
	
	public List<RegionVo> subRegionList(RegionVo region);
}
