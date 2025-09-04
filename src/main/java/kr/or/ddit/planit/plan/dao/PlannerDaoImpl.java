package kr.or.ddit.planit.plan.dao;

import java.util.List;

import kr.or.ddit.planit.util.mybatis.MybatisDao;
import kr.or.ddit.planit.vo.FileVo;
import kr.or.ddit.planit.vo.HotelReviewVo;
import kr.or.ddit.planit.vo.HotelVo;
import kr.or.ddit.planit.vo.PlaceVo;
import kr.or.ddit.planit.vo.PlanDetailVo;
import kr.or.ddit.planit.vo.PlanVo;
import kr.or.ddit.planit.vo.RegionVo;
import kr.or.ddit.planit.vo.ReserveDetailVo;
import kr.or.ddit.planit.vo.RoomVo;

public class PlannerDaoImpl extends MybatisDao implements IPlannerDao{
	
	private static PlannerDaoImpl instance;

	private PlannerDaoImpl() {

	}

	public static PlannerDaoImpl getInstance() {
		if (instance == null) {
			instance = new PlannerDaoImpl();
		}
		return instance;
	}

	@Override
	public List<RegionVo> subRegionList(RegionVo region) {
		return selectList("place.subRegionList", region);
	}

	@Override
	public RegionVo getRegionInfo(RegionVo region) {
		return selectOne("place.getRegionInfo", region);
	}
	
	@Override
	public List<PlaceVo> placeList() {
		return selectList("place.placeList");
	}

	@Override
	public List<PlaceVo> placeList(PlaceVo placeType) {
		return selectList("place.placeList", placeType);
	}

	@Override
	public PlaceVo getRegionXY(PlaceVo place) {
		return selectOne("place.getRegionXY", place);
	}

	@Override
	public PlaceVo getPlaceInfo(PlaceVo place) {
		return selectOne("place.getPlaceInfo", place);
	}

	@Override
	public int getPlanNo() {
		return selectOne("place.getPlanNo");
	}

	@Override
	public int insertPlan(PlanVo plan) {
		return update("place.insertPlan", plan);
	}

	@Override
	public int insertPlanDetail(PlanDetailVo planDetail) {
		return update("place.insertPlanDetail", planDetail);
	}

	@Override
	public FileVo getImgPath(int rNum) {
		return selectOne("place.getImgPath", rNum);
	}

	@Override
	public PlanVo getPlanInfo(int planNo) {
		return selectOne("place.getPlanInfo", planNo);
	}

	@Override
	public List<PlanDetailVo> getPlanDetailInfo(int planNo) {
		return selectList("place.getPlanDetailInfo", planNo);
	}

	@Override
	public HotelVo getHotelInfo(String placeNo) {
		return selectOne("place.getHotelInfo", placeNo);
	}

	@Override
	public List<RoomVo> getRoomsInfo(int hotelNo) {
		return selectList("place.getRoomsInfo", hotelNo);
	}

	@Override
	public List<HotelReviewVo> getHotelReview(int roomNo) {
		return selectList("place.getHotelReview", roomNo);
	}

	@Override
	public int getReserveNo(int userNo) {
		return selectOne("place.getReserveNo", userNo);
	}

	@Override
	public int insertReservation(ReserveDetailVo reserve) {
		return update("place.insertReservation", reserve);
	}

	@Override
	public int insertPlanName(PlanVo plan) {
		return update("place.insertPlanName", plan);
	}
}
