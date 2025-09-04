package kr.or.ddit.planit.vo;

import lombok.Data;

/**
 * 쿠폰정보
 */
@Data
public class CouponVo {
	private int couponNo;
	private String couponName;
	private int couponOrderMin;
	private int discountAmount;
	private int discountType;
	private int discountMax;
	private String couponCreater;
	private int couponCnt;
	private String createDate;
	private String startDate;
	private String endDate;
	private int couponStatus;
	
	// 사진 정보를 받아올 필드
	private String fileSaveName;
}
