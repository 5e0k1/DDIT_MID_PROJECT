package kr.or.ddit.planit.user.dao;

import java.util.List;
import java.util.Map;

import kr.or.ddit.planit.util.mybatis.MybatisDao;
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

public class MainDaoImpl extends MybatisDao implements IMainDao{
	
	private static MainDaoImpl instance;

	private MainDaoImpl() {

	}

	public static MainDaoImpl getInstance() {
		if (instance == null) {
			instance = new MainDaoImpl();
		}
		return instance;
	}

	@Override
	public UserVo login(UserVo vo) {
		// TODO Auto-generated method stub
		return selectOne("main.login",vo);
	}

	@Override
	public UserVo kakaoLogin(UserVo vo) {
		// TODO Auto-generated method stub
		return selectOne("main.kakaoLogin",vo);
	}

	@Override
	public UserVo idCheck(UserVo vo) {
		// TODO Auto-generated method stub
		return selectOne("main.idCheck",vo);
	}

	@Override
	public int insertUser(UserVo uvo) {
		// TODO Auto-generated method stub
		return update("main.insertUser",uvo);
	}

	@Override
	public UserVo findId(UserVo vo) {
		// TODO Auto-generated method stub
		return selectOne("main.findId",vo);
	}

	@Override
	public UserVo findPw(UserVo vo) {
		// TODO Auto-generated method stub
		return selectOne("main.findPw",vo);
	}

	@Override
	public void updatePw(UserVo vo) {
		update("main.updatePw",vo);
		
	}

	@Override
	public void profileInsert(Map<String, Object> map) {
		update("main.profileInsert",map);
		
	}

	@Override
	public String profileCheck(int userNo) {
		// TODO Auto-generated method stub
		return selectOne("main.profileCheck",userNo);
	}

	@Override
	public int updateMember(UserVo vo) {
		// TODO Auto-generated method stub
		return update("main.updateMember",vo);
	}

	@Override
	public List<CategoryVo> selectCategory() {
		// TODO Auto-generated method stub
		return selectList("inquriy.selectCategory");
	}

	@Override
	public int insertUserinquiry(InquiryVo vo) {
		// TODO Auto-generated method stub
		return update("main.insertUserinquiry",vo);
	}

	@Override
	public List<InquiryVo> inquiryUserList(int no) {
		// TODO Auto-generated method stub
		return selectList("main.inquiryUserList",no);
	}

	@Override
	public int chargeHistory(int userNo) {
		// TODO Auto-generated method stub
		return selectOne("main.chargeHistory",userNo);
	}

	@Override
	public List<PointVo> userPointList(int userNo) {
		// TODO Auto-generated method stub
		return selectList("main.userPointList",userNo);
	}

	@Override
	public int useHistory(int userNo) {
		// TODO Auto-generated method stub
		return selectOne("main.useHistory",userNo);
	}

	@Override
	public List<PointVo> userPointUse(int userNo) {
		// TODO Auto-generated method stub
		return selectList("main.userPointUse",userNo);
	}

	@Override
	public List<PlanVo> regionNo(int userNo) {
		// TODO Auto-generated method stub
		return selectList("main.regionNo",userNo);
	}

	@Override
	public FileVo fileSaveName(PlanVo regionNo) {
		// TODO Auto-generated method stub
		return selectOne("main.fileSaveName",regionNo);
	}

	@Override
	public List<ReserveDetailVo> selectCart(UserVo userVo) {
		return selectList("main.selectCart", userVo);
	}

	@Override
	public List<ReserveDetailVo> selectReservation(UserVo userVo) {
		return selectList("main.selectReservation", userVo);
	}

	@Override
	public HotelVo selectHotelByRoomNo(RoomVo roomVo) {
		return selectOne("hotel.selectHotelByRoomNo", roomVo);
	}

	@Override
	public RoomVo selectRoomByNo(int roomNo) {
		return selectOne("main.selectRoomByNo", roomNo);
	}

	@Override
	public int deleteCart(ReserveDetailVo RDV) {
		return update("main.deleteCart", RDV);
	}

	@Override
	public List<UserCouponVo> selectMyCoupon(UserVo userVo) {
		return selectList("main.selectMyCoupon", userVo);
	}

	@Override
	public CouponVo selectCouponInfo(UserCouponVo userCouponVo) {
		return selectOne("main.selectCouponInfo", userCouponVo);
	}

	@Override
	public int selectPaymentMaxNo() {
		return selectOne("main.selectPaymentMaxNo");
	}

	@Override
	public int insertPayment(PaymentVo paymentVo) {
		return update("main.insertPayment", paymentVo);
	}

	@Override
	public List<UserCouponVo> getCouponList(UserVo userVo) {
		return selectList("main.getCouponList", userVo);
	}

	@Override
	public String getCouponImg(int couponNo) {
		return selectOne("main.getCouponImg", couponNo);
	}

	@Override
	public List<BannerVo> bannerShowList() {
		return selectList("main.bannerShowList");
	}

	@Override
	public List<PlanDetailVo> getPlanDetailList(int planNo) {
		return selectList("main.getPlanDetailList", planNo);
	}

	@Override
	public int updatePlanName(PlanVo planVo) {
		return update("main.updatePlanName", planVo);
	}

	@Override
	public String getRegionName(int regionNo) {
		return selectOne("main.getRegionName", regionNo);
	}

	@Override
	public int deletePlan(int planNo) {
		return update("main.deletePlan", planNo);
	}

	@Override
	public int selectPlanReviewMaxNo() {
		return selectOne("main.selectPlanReviewMaxNo");
	}

	@Override
	public int insertPlanReview(PlanReviewVo planReviewVo) {
		return update("main.insertPlanReview", planReviewVo);
	}

	@Override
	public int insertPlanReviewFile(Map param) {
		return update("main.insertPlanReviewFile", param);
	}

	@Override
	public List<PlanReviewVo> selectMyPlanReview(int userNo) {
		return selectList("main.selectMyPlanReview", userNo);
	}

	@Override
	public List<FileVo> selectReviewImgs(int reviewNo) {
		return selectList("main.selectReviewImgs", reviewNo);
	}

	@Override
	public PlanVo selectPlanByPlanNo(int planNo) {
		return selectOne("main.selectPlanByPlanNo", planNo);
	}

}
