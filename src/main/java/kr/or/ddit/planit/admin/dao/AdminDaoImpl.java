package kr.or.ddit.planit.admin.dao;

import java.util.List;
import java.util.Map;

import kr.or.ddit.planit.util.mybatis.MybatisDao;
import kr.or.ddit.planit.vo.BannerVo;
import kr.or.ddit.planit.vo.CompanyVo;
import kr.or.ddit.planit.vo.CouponVo;
import kr.or.ddit.planit.vo.FileVo;
import kr.or.ddit.planit.vo.HotelReviewVo;
import kr.or.ddit.planit.vo.HotelVo;
import kr.or.ddit.planit.vo.InquiryVo;
import kr.or.ddit.planit.vo.PlanReviewVo;
import kr.or.ddit.planit.vo.RoomVo;
import kr.or.ddit.planit.vo.UserVo;

public class AdminDaoImpl extends MybatisDao implements IAdminDao {
	private static AdminDaoImpl instance;

	private AdminDaoImpl() {

	}

	public static AdminDaoImpl getInstance() {
		if (instance == null) {
			instance = new AdminDaoImpl();
		}
		return instance;
	}

	@Override
	public List<InquiryVo> inquiryList() {
		// TODO Auto-generated method stub
		return selectList("admin.inquiryList");
	}

	@Override
	public String userName(int userNo) {
		// TODO Auto-generated method stub
		return selectOne("admin.userName",userNo);
	}

	@Override
	public String comName(int qUser) {
		// TODO Auto-generated method stub
		return selectOne("admin.comName",qUser);
	}

	@Override
	public List<Map<String, Object>> salesList(String yearMonth) {
		// TODO Auto-generated method stub
		return selectList("admin.salesList",yearMonth);
	}

	@Override
	public void updateFee(int fee) {
		update("admin.updateFee",fee);
		
	}

	@Override
	public List<Map<String, Object>> adjustmentList() {
		// TODO Auto-generated method stub
		return selectList("admin.adjustmentList");
	}

	@Override
	public int nowFee() {
		// TODO Auto-generated method stub
		return selectOne("admin.nowFee");
	}

	@Override
	public List<BannerVo> loadBannerList() {
		// TODO Auto-generated method stub
		return selectList("admin.loadBannerList");
	}

	@Override
	public void insertBanner(BannerVo vo) {
		// TODO Auto-generated method stub
		update("admin.insertBanner",vo);
	}

	@Override
	public void saveBannerOrder(Map<String, Object> map) {
		// TODO Auto-generated method stub
		update("admin.saveBannerOrder",map);
		
	}

	@Override
	public List<CouponVo> couponList() {
		// TODO Auto-generated method stub
		return selectList("admin.couponList");
	}

	@Override
	public void insertCoupon(Map<String, Object> map) {
		// TODO Auto-generated method stub
		update("admin.insertCoupon",map);
		
	}

	@Override
	public void insertCouponImg(Map<String, Object> map2) {
		// TODO Auto-generated method stub
		update("admin.insertCouponImg",map2);
		
	}

	@Override
	public List<HotelReviewVo> HotelReviewsList() {
		// TODO Auto-generated method stub
		return selectList("admin.HotelReviewsList");
	}

	@Override
	public String getUserName(int paymentNo) {
		// TODO Auto-generated method stub
		return selectOne("admin.getUserName",paymentNo);
	}

	@Override
	public String getHotelName(int roomNo) {
		// TODO Auto-generated method stub
		return selectOne("admin.getHotelName",roomNo);
	}

	@Override
	public String getUserId(String userName) {
		// TODO Auto-generated method stub
		return selectOne("admin.getUserId",userName);
	}

	@Override
	public String getChkInDate(int paymentNo) {
		// TODO Auto-generated method stub
		return selectOne("admin.getChkInDate",paymentNo);
	}

	@Override
	public List<HotelReviewVo> HotelReview(int reviewNo) {
		// TODO Auto-generated method stub
		return selectList("admin.HotelReview",reviewNo);
	}

	@Override
	public List<RoomVo> roomDatail(int reviewNo) {
		// TODO Auto-generated method stub
		return selectList("admin.roomDatail",reviewNo);
	}

	@Override
	public List<FileVo> fileNo(int roomNo) {
		// TODO Auto-generated method stub
		return selectList("admin.fileNo",roomNo);
	}

	@Override
	public String getFileName(int fileNo) {
		// TODO Auto-generated method stub
		return selectOne("admin.getFileName",fileNo);
	}

	@Override
	public void reviewUpdate(int reviewNo) {
		// TODO Auto-generated method stub
		update("admin.reviewUpdate",reviewNo);
		
	}

	@Override
	public void reviewUpdateOn(int reviewNo) {
		// TODO Auto-generated method stub
		update("admin.reviewUpdateOn",reviewNo);
		
	}

	@Override
	public List<PlanReviewVo> getPlanReviewList() {
		// TODO Auto-generated method stub
		return selectList("admin.getPlanReviewList");
	}

	@Override
	public String getRegionName(int reviewNo) {
		// TODO Auto-generated method stub
		return selectOne("admin.getRegionName", reviewNo);
	}

	@Override
	public String getUserNameRv(int reviewNo) {
		// TODO Auto-generated method stub
		return selectOne("admin.getUserNameRv",reviewNo);
	}

	@Override
	public PlanReviewVo reviewDetail(int reviewNo) {
		// TODO Auto-generated method stub
		return selectOne("admin.reviewDetail",reviewNo);
	}

	@Override
	public List<FileVo> getPlanReviewFileNo(int reviewNo) {
		// TODO Auto-generated method stub
		return selectList("admin.getPlanReviewFileNo",reviewNo);
	}

	@Override
	public void planReviewUpdate(int reviewNo) {
		// TODO Auto-generated method stub
		update("admin.planReviewUpdate",reviewNo);
		
	}

	@Override
	public void planReviewDelete(int reviewNo) {
		// TODO Auto-generated method stub
		update("admin.planReviewDelete",reviewNo);
		
	}

	@Override
	public List<Map<String, Object>> placeList() {
		// TODO Auto-generated method stub
		return selectList("admin.placeList");
	}

	@Override
	public List<UserVo> userAll() {
		// TODO Auto-generated method stub
		return selectList("admin.userAll");
	}

	@Override
	public List<CompanyVo> hotelAll() {
		// TODO Auto-generated method stub
		return selectList("admin.hotelAll");
	}

	@Override
	public List<Map<String, Object>> getHotelList() {
		// TODO Auto-generated method stub
		return selectList("admin.getHotelList");
	}

	@Override
	public Map<String, Object> getHotelDetail(int hotelNo) {
		// TODO Auto-generated method stub
		return selectOne("admin.getHotelDetail",hotelNo);
	}

	@Override
	public void updateHotelStatus(Map<String, Object> map) {
		// TODO Auto-generated method stub
		update("admin.updateHotelStatus",map);
		
	}

	@Override
	public void qaSubmitAnswer(Map<String, Object> map) {
		// TODO Auto-generated method stub
		update("admin.qaSubmitAnswer",map);
		
	}

	@Override
	public void bannerReset(int type) {
		// TODO Auto-generated method stub
		update("admin.bannerReset", type);
		
	}

	@Override
	public void settleNow(int salesNo) {
		// TODO Auto-generated method stub
		update("admin.settleNow",salesNo);
		
	}

	
}
