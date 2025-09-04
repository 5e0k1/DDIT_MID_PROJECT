package kr.or.ddit.planit.vo;

import lombok.Data;

/**
 * 메인페이지에 들어갈 배너 정보
 */
@Data
public class BannerVo {
	private int bannerNo;
	private String bannerName;
	private String bannerUrl;
	private String bannerRegDate;
	private int bannerType;
	private int bannerStatus;
	private int bannerOrder;
	
}
