package kr.or.ddit.planit.vo;

import lombok.Data;

/**
 * 1:1문의 userType에 두가지 유형 (USER, HOTEL)
 */
@Data
public class InquiryVo {
	private int inquiryNo; 		// 문의 번호 (PK)
	private String qDate;		// 	문의 작성일
	private String qTitle;		//	문의 제목
	private String qContent;	//	문의 내용	
	private String aDate;		//	답변 작성일
	private String aTitle;		//	답변 제목	
	private String aContent;	//	답변 내용	
	private String userType;	//	문의자 구분	
	private int qUser;			//	작성자 번호
	private int catNo;			//	카테고리 번호
	
	private transient String writerName;   // 조회된 작성자 이름 (USER 또는 COMPANY 이름)
    private transient String categoryName; // 조회된 카테고리 이름
	
}
