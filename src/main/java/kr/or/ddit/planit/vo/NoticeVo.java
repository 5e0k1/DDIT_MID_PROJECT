package kr.or.ddit.planit.vo;

import lombok.Data;

/**
 * 공지사항 정보
 */
@Data
public class NoticeVo {
	private int noticeNo; // 공지ID
	private String noticeTitle; // 제목
	private String noticeContent; // 내용
	private int noticeCnt; // 조회수
	private String noticeRegDate; // 작성일
	private String noticeChangeDate; // 수정일
	private int noticeStatus; // 게시여부(0 / 1)
	private int noticeCat; // 유형(카테고리 번호)
}
