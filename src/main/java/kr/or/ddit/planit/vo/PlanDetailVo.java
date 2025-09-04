package kr.or.ddit.planit.vo;

import lombok.Data;

/**
 * 여행 세부일정정보
 * 장소정보를 담음
 */
@Data
public class PlanDetailVo {
	private String detailNo;
	private int planNo;
	private String placeNo;
	private String detailStart;
	private String detailEnd;
	private String detailMemo;
	private int detailOrder;
}
