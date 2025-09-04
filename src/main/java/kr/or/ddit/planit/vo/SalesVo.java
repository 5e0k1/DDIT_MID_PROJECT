package kr.or.ddit.planit.vo;

import lombok.Data;

/**
 * 정산내역정보
 */
@Data
public class SalesVo {
	private int salesNo;
	private int salesStatus;
	private String salesReg;
	private int chargeNo;
	private int comNo;
	private int salesAmount;
}
