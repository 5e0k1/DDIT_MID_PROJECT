package kr.or.ddit.planit.user.service;

import java.util.List;
import java.util.Map;

import kr.or.ddit.planit.user.dao.IMainDao;
import kr.or.ddit.planit.user.dao.MainDaoImpl;
import kr.or.ddit.planit.vo.BannerVo;
import kr.or.ddit.planit.vo.CategoryVo;
import kr.or.ddit.planit.vo.CouponVo;
import kr.or.ddit.planit.vo.FileVo;
import kr.or.ddit.planit.vo.HotelVo;
import kr.or.ddit.planit.vo.InquiryVo;
import kr.or.ddit.planit.vo.PaymentVo;
import kr.or.ddit.planit.vo.PlanDetailVo;
import kr.or.ddit.planit.vo.PlanReviewVo;
import kr.or.ddit.planit.vo.PlanVo;
import kr.or.ddit.planit.vo.PointVo;
import kr.or.ddit.planit.vo.ReserveDetailVo;
import kr.or.ddit.planit.vo.RoomVo;
import kr.or.ddit.planit.vo.UserCouponVo;
import kr.or.ddit.planit.vo.UserVo;

public class MainServiceImpl implements IMainService{
	private static MainServiceImpl instance;

	private MainServiceImpl() {

	}

	public static MainServiceImpl getInstance() {
		if (instance == null) {
			instance = new MainServiceImpl();
		}
		return instance;
	}

	IMainDao dao = MainDaoImpl.getInstance();
	
	@Override
	public UserVo login(UserVo vo) {
		// TODO Auto-generated method stub
		return dao.login(vo);
	}

	@Override
	public UserVo kakaoLogin(UserVo vo) {
		
		return dao.kakaoLogin(vo);
	}

	@Override
	public UserVo idCheck(UserVo vo) {
		// TODO Auto-generated method stub
		return dao.idCheck(vo);
	}

	@Override
	public int insertUser(UserVo uvo) {
		// TODO Auto-generated method stub
		return dao.insertUser(uvo);
	}

	@Override
	public UserVo findId(UserVo vo) {
		// TODO Auto-generated method stub
		return dao.findId(vo);
	}

	@Override
	public UserVo findPw(UserVo vo) {
		// TODO Auto-generated method stub
		return dao.findPw(vo);
	}

	@Override
	public void updatePw(UserVo vo) {
		// TODO Auto-generated method stub
		dao.updatePw(vo);
		
	}

	@Override
	public void profileInsert(Map<String, Object> map) {
		dao.profileInsert(map);
		
	}

	@Override
	public String profileCheck(int userNo) {
		// TODO Auto-generated method stub
		return dao.profileCheck(userNo);
	}

	@Override
	public int updateMember(UserVo vo) {
		// TODO Auto-generated method stub
		return dao.updateMember(vo);
	}

	@Override
	public List<CategoryVo> selectCategory() {
		// TODO Auto-generated method stub
		return dao.selectCategory();
	}

	@Override
	public int insertUserinquiry(InquiryVo inVo) {
		// TODO Auto-generated method stub
		return dao.insertUserinquiry(inVo);
	}

	@Override
	public List<InquiryVo> inquiryUserList(int no) {
		// TODO Auto-generated method stub
		return dao.inquiryUserList(no);
	}

	@Override
	public int chargeHistory(int userNo) {
		// TODO Auto-generated method stub
		return dao.chargeHistory(userNo);
	}

	@Override
	public List<PointVo> userPointList(int userNo) {
		// TODO Auto-generated method stub
		return dao.userPointList(userNo);
	}

	@Override
	public int useHistory(int userNo) {
		// TODO Auto-generated method stub
		return dao.useHistory(userNo);
	}

	@Override
	public List<PointVo> userPointUse(int userNo) {
		// TODO Auto-generated method stub
		return dao.userPointUse(userNo);
	}

	@Override
	public List<PlanVo> regionNo(int userNo) {
		// TODO Auto-generated method stub
		return dao.regionNo(userNo);
	}

	@Override
	public FileVo fileSaveName(PlanVo regionNo) {
		// TODO Auto-generated method stub
		return dao.fileSaveName(regionNo);
	}

	@Override
	public List<ReserveDetailVo> selectCart(UserVo userVo) {
		return dao.selectCart(userVo);
	}

	@Override
	public List<ReserveDetailVo> selectReservation(UserVo userVo) {
		return dao.selectReservation(userVo);
	}

	@Override
	public HotelVo selectHotelByRoomNo(RoomVo roomVo) {
		return dao.selectHotelByRoomNo(roomVo);
	}

	@Override
	public RoomVo selectRoomByNo(int roomNo) {
		return dao.selectRoomByNo(roomNo);
	}

	@Override
	public int deleteCart(ReserveDetailVo RDV) {
		return dao.deleteCart(RDV);
	}

	@Override
	public List<UserCouponVo> selectMyCoupon(UserVo userVo) {
		return dao.selectMyCoupon(userVo);
	}

	@Override
	public CouponVo selectCouponInfo(UserCouponVo userCouponVo) {
		return dao.selectCouponInfo(userCouponVo);
	}

	@Override
	public int selectPaymentMaxNo() {
		return dao.selectPaymentMaxNo();
	}

	@Override
	public int insertPayment(PaymentVo paymentVo) {
		return dao.insertPayment(paymentVo);
	}
	@Override
	public List<BannerVo> bannerShowList() {
		// TODO Auto-generated method stub
		return dao.bannerShowList();
	}


	@Override
	public List<UserCouponVo> getCouponList(UserVo userVo) {
		return dao.getCouponList(userVo);
	}

	@Override
	public String getCouponImg(int couponNo) {
		return dao.getCouponImg(couponNo);
	}

	@Override
	public List<PlanDetailVo> getPlanDetailList(int planNo) {
		return dao.getPlanDetailList(planNo);
	}

	@Override
	public int updatePlanName(PlanVo planVo) {
		return dao.updatePlanName(planVo);
	}

	@Override
	public String getRegionName(int regionNo) {
		return dao.getRegionName(regionNo);
	}

	@Override
	public int deletePlan(int planNo) {
		return dao.deletePlan(planNo);
	}

	@Override
	public int selectPlanReviewMaxNo() {
		return dao.selectPlanReviewMaxNo();
	}

	@Override
	public int insertPlanReview(PlanReviewVo planReviewVo) {
		return dao.insertPlanReview(planReviewVo);
	}

	@Override
	public int insertPlanReviewFile(Map param) {
		return dao.insertPlanReviewFile(param);
	}

	@Override
	public List<PlanReviewVo> selectMyPlanReview(int userNo) {
		return dao.selectMyPlanReview(userNo);
	}

	@Override
	public List<FileVo> selectReviewImgs(int reviewNo) {
		return dao.selectReviewImgs(reviewNo);
	}

	@Override
	public PlanVo selectPlanByPlanNo(int planNo) {
		return dao.selectPlanByPlanNo(planNo);
	}

	

	
}
