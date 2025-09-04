package kr.or.ddit.planit.vo;

import lombok.Data;

/**
 * 숙소계정이 정산할때 차감되는 수수료 정보
 */
@Data
public class ChargeVo {
	private int chargeNo;
	private String chargeRate;
	private String chargeChgDate;
	private int chargeCnt;
}
