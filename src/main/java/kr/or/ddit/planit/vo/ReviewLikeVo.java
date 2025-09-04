package kr.or.ddit.planit.vo;

import lombok.Data;

/**
 * 일정후기에 누르는 좋아요 정보
 * 같은 회원이 좋아요를 추가로 누를 수 없게 하기 위함
 */
@Data
public class ReviewLikeVo {
	private int userNo;
	private int reviewNo;
}
