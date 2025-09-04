package kr.or.ddit.planit.admin.notice.dao;

import java.util.List;

import org.apache.ibatis.session.SqlSession;

import kr.or.ddit.planit.vo.NoticeVo;

//비즈니스 로직을 구현하는 DAO 인터페이스

public interface INoticeDAO {
	List<NoticeVo> selectAllNotice(); // 공지사항 목록 조회

	NoticeVo selectNoticeByNo(int noticeNo); // 조회수 증가

	int insertNotice(NoticeVo notice); // 공지사항 등록

	int updateNotice(NoticeVo notice); // 공지사항 수정

	int deleteNotice(int noticeNo); // 공지사항 삭제
	
	int selectMaxNum(); // 최대 번호 구하기(공지사항 등록 용도)
	
	int incrementNoticeCount(int noticeNo); // 공지사항 조회수 증가
	

}
