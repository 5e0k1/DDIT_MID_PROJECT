package kr.or.ddit.planit.vo;

import lombok.Data;

/**
 * 댓글 정보
 */
@Data
public class CommentVo {
	private int commentNo;
	private int reviewNo;
	private int userNo;
	private String commentDate;
	private String commentContent;
	private int commentStatus;
	
	private String userName;
}
