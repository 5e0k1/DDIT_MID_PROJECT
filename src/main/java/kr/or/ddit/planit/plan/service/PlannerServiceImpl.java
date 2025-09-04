package kr.or.ddit.planit.plan.service;

import java.util.List;

import kr.or.ddit.planit.plan.dao.IPlannerDao;
import kr.or.ddit.planit.plan.dao.PlannerDaoImpl;
import kr.or.ddit.planit.vo.FileVo;
import kr.or.ddit.planit.vo.HotelReviewVo;
import kr.or.ddit.planit.vo.HotelVo;
import kr.or.ddit.planit.vo.PlaceVo;
import kr.or.ddit.planit.vo.PlanDetailVo;
import kr.or.ddit.planit.vo.PlanVo;
import kr.or.ddit.planit.vo.RegionVo;
import kr.or.ddit.planit.vo.ReserveDetailVo;
import kr.or.ddit.planit.vo.RoomVo;

public class PlannerServiceImpl implements IPlannerService{
	private static PlannerServiceImpl instance;

	private PlannerServiceImpl() {

	}

	public static PlannerServiceImpl getInstance() {
		if (instance == null) {
			instance = new PlannerServiceImpl();
		}
		return instance;
	}

	IPlannerDao regionDao = PlannerDaoImpl.getInstance();
	
	@Override
	public List<RegionVo> subRegionList(RegionVo region) {
		return regionDao.subRegionList(region);
	}

	@Override
	public RegionVo getRegionInfo(RegionVo region) {
		return regionDao.getRegionInfo(region);
	}
	
	@Override
	public List<PlaceVo> placeList() {
		return regionDao.placeList();
	}

	@Override
	public List<PlaceVo> placeList(PlaceVo placeType) {
		return regionDao.placeList(placeType);
	}

	@Override
	public PlaceVo getRegionXY(PlaceVo place) {
		return regionDao.getRegionXY(place);
	}

	@Override
	public PlaceVo getPlaceInfo(PlaceVo place) {
		return regionDao.getPlaceInfo(place);
	}

	@Override
	public int getPlanNo() {
		return regionDao.getPlanNo();
	}

	@Override
	public int insertPlan(PlanVo plan) {
		return regionDao.insertPlan(plan);
	}

	@Override
	public int insertPlanDetail(PlanDetailVo planDetail) {
		return regionDao.insertPlanDetail(planDetail);
	}

	@Override
	public FileVo getImgPath(int rNum) {
		return regionDao.getImgPath(rNum);
	}

	@Override
	public PlanVo getPlanInfo(int planNo) {
		return regionDao.getPlanInfo(planNo);
	}

	@Override
	public List<PlanDetailVo> getPlanDetailInfo(int planNo) {
		return regionDao.getPlanDetailInfo(planNo);
	}

	@Override
	public HotelVo getHotelInfo(String placeNo) {
		return regionDao.getHotelInfo(placeNo);
	}

	@Override
	public List<RoomVo> getRoomsInfo(int hotelNo) {
		return regionDao.getRoomsInfo(hotelNo);
	}

	@Override
	public List<HotelReviewVo> getHotelReview(int roomNo) {
		return regionDao.getHotelReview(roomNo);
	}

	@Override
	public int getReserveNo(int userNo) {
		return regionDao.getReserveNo(userNo);
	}

	@Override
	public int insertReservation(ReserveDetailVo reserve) {
		return regionDao.insertReservation(reserve);
	}

	@Override
	public int insertPlanName(PlanVo plan) {
		return regionDao.insertPlanName(plan);
	}
}
