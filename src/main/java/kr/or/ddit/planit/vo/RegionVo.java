package kr.or.ddit.planit.vo;

import lombok.Data;

/**
 * 여행지 정보
 * 행정구역 정보로 자치도 단위부터 시단위 정보까지 데이터 보관
 * 여행지 선택은 시단위 정보 사용
 */
@Data
public class RegionVo {
	private int regionNo;
	private String regionName;
	private int regionPno;
	
	private FileVo fileInfo;
}
