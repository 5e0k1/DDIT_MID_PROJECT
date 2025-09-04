package kr.or.ddit.planit.vo;

import lombok.Data;

/**
 * 결제 정보 vo
 *
 *	PAY_NO	NUMBER(5,0)	No		1	결제 번호
 *	RESERVE_NO	NUMBER(5,0)	No		2	모든 객실의 예약을 담은 예약번호
 *	USER_COUPON_ID	NUMBER(5,0)	No		3	회원의 쿠폰 내역 번호
 *	PAY_AMOUNT	NUMBER	No		4	쿠폰 할인 전 금액
 *	PAY_DISCOUNT	NUMBER	Yes		5	쿠폰 할인 이후 금액
 *	PAY_STATUS	NUMBER(1,0)	Yes	"1	"	6
 * 결제 상태 (0 : 환불 / 1 : 결제완료 / 2 : 이용완료)
 */
@Data
public class PaymentVo {
	private int payNo;
	private int reserveNo;
	private int userCouponId;
	private int payAmount;
	private int payDiscount;
	private int payStatus;
}
