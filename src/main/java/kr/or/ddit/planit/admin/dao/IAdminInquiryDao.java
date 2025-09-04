package kr.or.ddit.planit.admin.dao;

import java.util.List;
import java.util.Map;

import org.apache.ibatis.annotations.Param;

import kr.or.ddit.planit.vo.InquiryVo;

public interface IAdminInquiryDao {
	// 1:1 문의 전체 목록 조회 (최신순 정렬)
	List<InquiryVo> inquiryList();
	
	// 사용자 번호(USER_NO)로 사용자 이름(USER_NAME) 조회
	String userName(int userNo);
	
	// 회사 번호(COM_NO)로 회사 이름(COM_NAME) 조회
	String comName(int comNo);
	
	// 문의 번호로 특정 문의 상세 정보를 조회하는 메서드
	InquiryVo selectInquiryById(int inquiryNo);
	
	// 문의 답변을 등록/수정하는 메서드
	int updateInquiryAnswer(InquiryVo inquiryVo);



}