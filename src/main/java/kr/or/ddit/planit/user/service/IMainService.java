package kr.or.ddit.planit.user.service;

import java.util.List;
import java.util.Map;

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

public interface IMainService {
	public UserVo login(UserVo vo);

	public UserVo kakaoLogin(UserVo vo);

	public UserVo idCheck(UserVo vo);

	public int insertUser(UserVo uvo);

	public UserVo findId(UserVo vo);

	public UserVo findPw(UserVo vo);

	public void updatePw(UserVo vo);

	public void profileInsert(Map<String, Object> map);

	public String profileCheck(int userNo);

	public int updateMember(UserVo vo);

	public List<CategoryVo> selectCategory();

	public int insertUserinquiry(InquiryVo inVo);

	public List<InquiryVo> inquiryUserList(int userNo);

	public int chargeHistory(int userNo);

	public List<PointVo> userPointList(int userNo);

	public int useHistory(int userNo);

	public List<PointVo> userPointUse(int userNo);

	public List<PlanVo> regionNo(int userNo);

	public FileVo fileSaveName(PlanVo regionNo);

	/**
	 * 예약 상세 가져오기 (결제안된 장바구니)
	 * 필요 파라미터 : userNo
	 * @param userVo
	 * @return
	 */
	public List<ReserveDetailVo> selectCart(UserVo userVo);
	
	/**
	 * 예약 상세 가져오기 (결제완료된 예약)
	 * 필요 파라미터 : userNo
	 * @param userVo
	 * @return
	 */
	public List<ReserveDetailVo> selectReservation(UserVo userVo);
	
	/**
	 * 예약 및 장바구니에 담긴 객실정보로 호텔정보 가져오기
	 * 필요 파라미터 : roomNo
	 * @param roomVo
	 * @return
	 */
	public HotelVo selectHotelByRoomNo(RoomVo roomVo);
	
	/**
	 * 예약 및 장바구니에 담긴 객실번호로 객실정보 가져오기
	 * 필요 파라미터 : int roomNo
	 * @param roomNo
	 * @return
	 */
	public RoomVo selectRoomByNo(int roomNo);
	
	/**
	 * 장바구니(상세) 에 담긴 예약 삭제하기 - 장바구니에서 취소버튼
	 * 필요 파라미터 : reserveChkin, roomNo, reserveNo
	 * 3컬럼 복합키 임.
	 * @param RDV
	 * @return
	 */
	public int deleteCart(ReserveDetailVo RDV);
	
	/**
	 * 쿠폰 불러오기 (미사용인 쿠폰)
	 * 필요 파라미터 : userNo
	 * @param userVo
	 * @return
	 */
	public List<UserCouponVo> selectMyCoupon(UserVo userVo);
	
	/**
	 * 유저가 가진 쿠폰의 상세정보 불러오기
	 * 필요 파라미터 : couponNo
	 * @param userCouponVo
	 * @return
	 */
	public CouponVo selectCouponInfo(UserCouponVo userCouponVo);
	
	/**
	 * 결제 번호 생성
	 * @return
	 */
	public int selectPaymentMaxNo();
	
	/**
	 * 결제하기
	 * 필요 파라미터 (5): payNo,reserveNo,userCouponId,payAmount,payDiscount
	 * @param paymentVo
	 * @return
	 */
	public int insertPayment(PaymentVo paymentVo);
	
	/**
	 * 쿠폰 페이지용 사용여부 관계없이 가진 쿠폰 불러오기
	 * @param userVo
	 * @return
	 */
	public List<UserCouponVo> getCouponList(UserVo userVo);
	
	/**
	 * 쿠폰번호로 해당 쿠폰 이미지 불러오기
	 * @param couponNo
	 * @return
	 */
	public String getCouponImg(int couponNo);

	public List<BannerVo> bannerShowList();
	
	/**
	 * 일정 번호로 상세일정리스트 가져오기
	 * @param planNo
	 * @return
	 */
	public List<PlanDetailVo> getPlanDetailList(int planNo);
	
	/**
	 * 플랜 이름 변경하기
	 * 필요 파라미터 : planNo, planName
	 * @param planVo
	 * @return
	 */
	public int updatePlanName(PlanVo planVo);
	
	public String getRegionName(int regionNo);
	
	public int deletePlan(int planNo);
	
	public int selectPlanReviewMaxNo();
	
	public int insertPlanReview(PlanReviewVo planReviewVo);
	
	public int insertPlanReviewFile(Map param);
	
	public List<PlanReviewVo> selectMyPlanReview(int userNo);
	
	public List<FileVo> selectReviewImgs(int reviewNo);
	
	public PlanVo selectPlanByPlanNo(int planNo);
	
}
