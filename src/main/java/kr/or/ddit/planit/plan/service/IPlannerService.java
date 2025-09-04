package kr.or.ddit.planit.plan.service;

import java.util.List;

import kr.or.ddit.planit.vo.FileVo;
import kr.or.ddit.planit.vo.HotelReviewVo;
import kr.or.ddit.planit.vo.HotelVo;
import kr.or.ddit.planit.vo.PlaceVo;
import kr.or.ddit.planit.vo.PlanDetailVo;
import kr.or.ddit.planit.vo.PlanVo;
import kr.or.ddit.planit.vo.RegionVo;
import kr.or.ddit.planit.vo.ReserveDetailVo;
import kr.or.ddit.planit.vo.RoomVo;

public interface IPlannerService {
	
	public List<RegionVo> subRegionList(RegionVo region);
	
	public RegionVo getRegionInfo(RegionVo region);
	
	public List<PlaceVo> placeList();
	
	public List<PlaceVo> placeList(PlaceVo placeType);
	
	public PlaceVo getRegionXY(PlaceVo place);
	
	public PlaceVo getPlaceInfo(PlaceVo place);
	
	public int getPlanNo();
	
	public int insertPlan(PlanVo plan);

	public int insertPlanDetail(PlanDetailVo planDetail);

	public FileVo getImgPath(int rNum);

	public PlanVo getPlanInfo(int planNo);

	public List<PlanDetailVo> getPlanDetailInfo(int planNo);

	public HotelVo getHotelInfo(String placeNo);

	public List<RoomVo> getRoomsInfo(int hotelNo);

	public List<HotelReviewVo> getHotelReview(int roomNo);

	public int getReserveNo(int userNo);

	public int insertReservation(ReserveDetailVo reserve);

	public int insertPlanName(PlanVo plan);
}
