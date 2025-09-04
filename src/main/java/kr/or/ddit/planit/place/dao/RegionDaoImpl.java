package kr.or.ddit.planit.place.dao;

import java.util.List;

import kr.or.ddit.planit.util.mybatis.MybatisDao;
import kr.or.ddit.planit.vo.RegionVo;

public class RegionDaoImpl extends MybatisDao implements IRegionDao{
	
	private static RegionDaoImpl instance;

	private RegionDaoImpl() {

	}

	public static RegionDaoImpl getInstance() {
		if (instance == null) {
			instance = new RegionDaoImpl();
		}
		return instance;
	}

	@Override
	public List<RegionVo> regionList() {
		return selectList("place.regionList");
	}

	@Override
	public List<RegionVo> subRegionList(RegionVo region) {
		return selectList("place.subRegionList", region);
	}
}
