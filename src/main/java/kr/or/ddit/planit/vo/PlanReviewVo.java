package kr.or.ddit.planit.vo;

import java.util.List;

import lombok.Data;

@Data
public class PlanReviewVo {
	private int reviewNo;
	private int planNo;
	private String reviewTitle;
	private String reviewContent;
	private String reviewDate;
	private int reviewCnt;
	private int reviewScore;
	private int reviewStatus;
	
	private List<FileVo> reviewImgs; 
	private PlanVo planVo;
	
	private String writerImg;
	private String writerName;
	private String regionName;
	
	private List<CommentVo> comments;
	
	private int like;
}
