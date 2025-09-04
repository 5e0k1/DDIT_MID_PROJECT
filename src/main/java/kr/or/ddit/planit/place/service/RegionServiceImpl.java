package kr.or.ddit.planit.place.service;

import java.util.List;

import kr.or.ddit.planit.place.dao.IRegionDao;
import kr.or.ddit.planit.place.dao.RegionDaoImpl;
import kr.or.ddit.planit.vo.RegionVo;

public class RegionServiceImpl implements IRegionService{
	private static RegionServiceImpl instance;

	private RegionServiceImpl() {

	}

	public static RegionServiceImpl getInstance() {
		if (instance == null) {
			instance = new RegionServiceImpl();
		}
		return instance;
	}

	IRegionDao regionDao = RegionDaoImpl.getInstance();
	
	@Override
	public List<RegionVo> regionList() {
		return regionDao.regionList();
	}

	@Override
	public List<RegionVo> subRegionList(RegionVo region) {
		return regionDao.subRegionList(region);
	}
}
