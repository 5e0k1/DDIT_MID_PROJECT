package kr.or.ddit.planit.vo;

import lombok.Data;

/**
 * 예약번호를 담는 Vo
 * ReserveDetailVo(상세내역) 과 함께 장바구니로 생각하면됨
 */
@Data
public class ReserveNoVo {
	private int reserveNo;
	private int userNo;
	private String reserveDate;
}
