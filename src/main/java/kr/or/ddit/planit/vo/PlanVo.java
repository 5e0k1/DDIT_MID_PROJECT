package kr.or.ddit.planit.vo;

import java.util.List;

import lombok.Data;

/**
 * 여행일정 Vo
 * vehicle에 0 대중교통, 1 자가 -> 미터당 평균 소요시간 정보 통일해서 사용해야함
 * -> 직선거리를 미터로 반환받았을때 해당 거리에 대해서 예상이동시간정보를 제공하기 위함
 */
@Data
public class PlanVo {
	private int planNo;
	private int regionNo;
	private int userNo;
	private String planName;
	private String planDate;
	private String planChangeDate;
	private int planStatus;
	private int vehicle;
	
	private String regionName;
	private List<PlanDetailVo> planDetailList;
}
