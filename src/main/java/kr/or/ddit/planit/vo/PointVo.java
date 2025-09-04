package kr.or.ddit.planit.vo;

import lombok.Data;

/**
 * 포인트의 변동내역 정보
 * pointStatus 0:충전, 1:사용
 */
@Data
public class PointVo {
	private int pointNo;
	private String pointChgDate;
	private int pointStatus;
	private int pointAmount;
	private int userNo;
	private int paymentNo;
}
