package kr.or.ddit.planit.admin.service;

import java.util.List;
import java.util.Map;

import kr.or.ddit.planit.admin.dao.AdminDaoImpl;
import kr.or.ddit.planit.admin.dao.IAdminDao;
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

public class AdminServiceImpl implements IAdminService{
	private static AdminServiceImpl instance;

	private AdminServiceImpl() {

	}

	public static AdminServiceImpl getInstance() {
		if (instance == null) {
			instance = new AdminServiceImpl();
		}
		return instance;
	}
	
	IAdminDao dao = AdminDaoImpl.getInstance();
	
	@Override
	public List<InquiryVo> inquiryList() {
		// TODO Auto-generated method stub
		return dao.inquiryList();
	}

	@Override
	public String userName(int userNo) {
		// TODO Auto-generated method stub
		return dao.userName(userNo);
	}

	@Override
	public String comName(int qUser) {
		// TODO Auto-generated method stub
		return dao.comName(qUser);
	}

	@Override
	public List<Map<String, Object>> salesList(String yearMonth) {
		// TODO Auto-generated method stub
		return dao.salesList(yearMonth);
	}

	@Override
	public void updateFee(int fee) {
		dao.updateFee(fee);
		
	}

	@Override
	public List<Map<String, Object>> adjustmentList() {
		// TODO Auto-generated method stub
		return dao.adjustmentList();
	}

	@Override
	public int nowFee() {
		// TODO Auto-generated method stub
		return dao.nowFee();
	}

	@Override
	public List<BannerVo> loadBannerList() {
		// TODO Auto-generated method stub
		return dao.loadBannerList();
	}

	@Override
	public void insertBanner(BannerVo vo) {
		// TODO Auto-generated method stub
		dao.insertBanner(vo);
	}

	@Override
	public void saveBannerOrder(Map<String, Object> map) {
		// TODO Auto-generated method stub
		dao.saveBannerOrder(map);
		
	}

	@Override
	public List<CouponVo> couponList() {
		// TODO Auto-generated method stub
		return dao.couponList();
	}

	@Override
	public void insertCoupon(Map<String, Object> map) {
		// TODO Auto-generated method stub
		dao.insertCoupon(map);
		
	}

	@Override
	public void insertCouponImg(Map<String, Object> map2) {
		// TODO Auto-generated method stub
		dao.insertCouponImg(map2);
	}

	@Override
	public List<HotelReviewVo> HotelReviewsList() {
		// TODO Auto-generated method stub
		return dao.HotelReviewsList();
	}

	@Override
	public String getUserName(int paymentNo) {
		// TODO Auto-generated method stub
		return dao.getUserName(paymentNo);
	}

	@Override
	public String getHotelName(int roomNo) {
		// TODO Auto-generated method stub
		return dao.getHotelName(roomNo);
	}

	@Override
	public String getUserId(String userName) {
		// TODO Auto-generated method stub
		return dao.getUserId(userName);
	}

	@Override
	public String getChkInDate(int paymentNo) {
		// TODO Auto-generated method stub
		return dao.getChkInDate(paymentNo);
	}

	@Override
	public List<HotelReviewVo> hotelReview(int reviewNo) {
		// TODO Auto-generated method stub
		return dao.HotelReview(reviewNo);
	}

	@Override
	public List<RoomVo> roomDatail(int reviewNo) {
		// TODO Auto-generated method stub
		return dao.roomDatail(reviewNo);
	}

	@Override
	public List<FileVo> fileNo(int roomNo) {
		// TODO Auto-generated method stub
		return dao.fileNo(roomNo);
	}

	@Override
	public String getFileName(int fileNo) {
		// TODO Auto-generated method stub
		return dao.getFileName(fileNo);
	}

	@Override
	public void reviewUpdate(int reviewNo) {
		// TODO Auto-generated method stub
		dao.reviewUpdate(reviewNo);
		
	}

	@Override
	public void reviewUpdateOn(int reviewNo) {
		// TODO Auto-generated method stub
		dao.reviewUpdateOn(reviewNo);
		
	}

	@Override
	public List<PlanReviewVo> getPlanReviewList() {
		// TODO Auto-generated method stub
		return dao.getPlanReviewList();
	}

	@Override
	public String getRegionName(int reviewNo) {
		// TODO Auto-generated method stub
		return dao.getRegionName(reviewNo);
	}

	@Override
	public String getUserNameRv(int reviewNo) {
		// TODO Auto-generated method stub
		return dao.getUserNameRv(reviewNo);
	}

	@Override
	public PlanReviewVo reviewDetail(int reviewNo) {
		// TODO Auto-generated method stub
		return dao.reviewDetail(reviewNo);
	}

	@Override
	public List<FileVo> getPlanReviewFileNo(int reviewNo) {
		// TODO Auto-generated method stub
		return dao.getPlanReviewFileNo(reviewNo);
	}

	@Override
	public void planReviewUpdate(int reviewNo) {
		// TODO Auto-generated method stub
		dao.planReviewUpdate(reviewNo);
		
	}

	@Override
	public void planReviewDelete(int reviewNo) {
		// TODO Auto-generated method stub
		dao.planReviewDelete(reviewNo);
		
	}

	@Override
	public List<Map<String, Object>> placeList() {
		// TODO Auto-generated method stub
		return dao.placeList();
	}

	@Override
	public List<UserVo> userAll() {
		// TODO Auto-generated method stub
		return dao.userAll();
	}

	@Override
	public List<CompanyVo> hotelAll() {
		// TODO Auto-generated method stub
		return dao.hotelAll();
	}

	@Override
	public List<Map<String, Object>> getHotelList() {
		// TODO Auto-generated method stub
		return dao.getHotelList();
	}

	@Override
	public Map<String, Object> getHotelDetail(int hotelNo) {
		// TODO Auto-generated method stub
		return dao.getHotelDetail(hotelNo);
	}

	@Override
	public void updateHotelStatus(Map<String, Object> map) {
		// TODO Auto-generated method stub
		dao.updateHotelStatus(map);
		
	}

	@Override
	public void qaSubmitAnswer(Map<String, Object> map) {
		// TODO Auto-generated method stub
		dao.qaSubmitAnswer(map);
		
	}

	@Override
	public void bannerReset(int type) {
		// TODO Auto-generated method stub
		dao.bannerReset(type);
		
	}

	@Override
	public void settleNow(int salesNo) {
		// TODO Auto-generated method stub
		dao.settleNow(salesNo);
		
	}
	
}
