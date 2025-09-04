package kr.or.ddit.planit.admin.dao;

import java.util.List;
import java.util.Map;

import kr.or.ddit.planit.vo.BannerVo;
import kr.or.ddit.planit.vo.CompanyVo;
import kr.or.ddit.planit.vo.CouponVo;
import kr.or.ddit.planit.vo.FileVo;
import kr.or.ddit.planit.vo.HotelReviewVo;
import kr.or.ddit.planit.vo.HotelVo;
import kr.or.ddit.planit.vo.InquiryVo;
import kr.or.ddit.planit.vo.PlanReviewVo;
import kr.or.ddit.planit.vo.RoomVo;
import kr.or.ddit.planit.vo.SalesVo;
import kr.or.ddit.planit.vo.UserVo;

public interface IAdminDao {

	public List<InquiryVo> inquiryList();

	public String userName(int userNo);

	public String comName(int qUser);

	public List<Map<String, Object>> salesList(String yearMonth);

	public void updateFee(int fee);

	public List<Map<String, Object>> adjustmentList();

	public int nowFee();

	public List<BannerVo> loadBannerList();

	public void insertBanner(BannerVo vo);

	public void saveBannerOrder(Map<String, Object> map);

	public List<CouponVo> couponList();

	public void insertCoupon(Map<String, Object> map);

	public void insertCouponImg(Map<String, Object> map2);

	public List<HotelReviewVo> HotelReviewsList();

	public String getUserName(int paymentNo);

	public String getHotelName(int roomNo);

	public String getUserId(String userName);

	public String getChkInDate(int paymentNo);

	public List<HotelReviewVo> HotelReview(int reviewNo);

	public List<RoomVo> roomDatail(int reviewNo);

	public List<FileVo> fileNo(int roomNo);

	public String getFileName(int fileNo);

	public void reviewUpdate(int reviewNo);

	public void reviewUpdateOn(int reviewNo);

	public List<PlanReviewVo> getPlanReviewList();

	public String getRegionName(int reviewNo);

	public String getUserNameRv(int reviewNo);

	public PlanReviewVo reviewDetail(int reviewNo);

	public List<FileVo> getPlanReviewFileNo(int reviewNo);

	public void planReviewUpdate(int reviewNo);

	public void planReviewDelete(int reviewNo);

	

	public List<Map<String, Object>> placeList();

	public List<UserVo> userAll();

	public List<CompanyVo> hotelAll();

	public List<Map<String, Object>> getHotelList();

	public Map<String, Object> getHotelDetail(int hotelNo);

	public void updateHotelStatus(Map<String, Object> map);

	public void qaSubmitAnswer(Map<String, Object> map);

	public void bannerReset(int type);

	public void settleNow(int salesNo);
	
	
	
	
}
