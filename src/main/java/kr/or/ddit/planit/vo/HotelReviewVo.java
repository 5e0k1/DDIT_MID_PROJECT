package kr.or.ddit.planit.vo;

import lombok.Data;

/**
 * 숙소에 대한 리뷰 정보
 */
@Data
public class HotelReviewVo {
	private int reviewNo;
	private String reviewContent;
	private int reviewRate;
	private String reviewDate;
	private int reviewStatus;
	private int paymentNo;
	private int roomNo;
	
	// 리뷰 작성자 id가져오기 위한 필드
	private String reviewWriterId;
}
