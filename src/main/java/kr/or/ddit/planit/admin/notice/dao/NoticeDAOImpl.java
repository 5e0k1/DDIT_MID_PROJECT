
package kr.or.ddit.planit.admin.notice.dao;

import java.util.List;

import org.apache.ibatis.session.SqlSession;

import jakarta.websocket.Session;
import kr.or.ddit.planit.util.mybatis.MybatisDao;
import kr.or.ddit.planit.util.mybatis.MybatisUtil;
import kr.or.ddit.planit.vo.NoticeVo;

public class NoticeDAOImpl extends MybatisDao implements INoticeDAO {
	private static NoticeDAOImpl instance;

	// 싱글톤 패턴으로 객체 생성
	private NoticeDAOImpl() {

	}

	public static NoticeDAOImpl getInstance() {
		if (instance == null) {
			instance = new NoticeDAOImpl();
		}
		return instance;
	}

	// 공지사항 목록 조회
	@Override
	public List<NoticeVo> selectAllNotice() {
		return selectList("notice.selectAllNotices");
	}

	// 공지사항 상세 조회
	@Override
	public NoticeVo selectNoticeByNo(int noticeNo) {
		return selectOne("notice.selectNoticeByNo", noticeNo);
	}

	// 공지사항 등록
	// 아래 3개 모두 MybatisDao update 메소드 사용
	@Override
	public int insertNotice(NoticeVo notice) {
		return update("notice.insertNotice", notice);
	}

	// 공지사항 수정
	@Override
	public int updateNotice(NoticeVo notice) {
		return update("notice.updateNotice", notice);
	}

	// 공지사항 삭제
	@Override
	public int deleteNotice(int noticeNo) {
		return update("notice.deleteNotice", noticeNo);
	}

	/// 최대 번호 구하기(공지사항 등록 용도)
	@Override
	public int selectMaxNum() {
		return selectOne("notice.selectMaxNum");
	}

	// 공지사항 조회수 증가
	@Override
	public int incrementNoticeCount(int noticeNo) {
		return update("notice.incrementNoticeCount", noticeNo);
	}
	
	
	
}
