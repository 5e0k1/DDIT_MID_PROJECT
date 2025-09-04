package kr.or.ddit.planit.vo;

import lombok.Data;

/**
 * 각 회원이 보유한(사용한) 쿠폰정보/내역
 *	/	날짜		/	담당자	/	내용
 *	/2025-04-30 /	김석원	/	회원이 보유중인 쿠폰의 쿠폰 정보를 담을 필드추가
 */
@Data
public class UserCouponVo {
	private int userCouponId;
	private int couponNo;
	private int userNo;
	private String receiveDate;
	private int couponUseStatus;
	
	// 쿠폰 상세 내역, 금액 등을 챙겨오기 위한 필드 추가
	private CouponVo couponVo;
}
