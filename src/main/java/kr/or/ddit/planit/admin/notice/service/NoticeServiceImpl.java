// 다오 호출해서 처리
// Client ↔ Controller ↔ Service ↔ DAO ↔ DB
// 오른쪽으로 호출/ 역순으론 리턴. // 싱글톤 사용
// selectOne - 단일, selectList - 다중
// selectOne()	결과가 1행 (예: 회원 상세조회)
// selectList()	결과가 여러 행 (예: 전체 회원 목록)
// 조회 게시글상세보기
package kr.or.ddit.planit.admin.notice.service;

import java.util.List;

import org.apache.ibatis.session.SqlSession;

import kr.or.ddit.planit.admin.notice.dao.INoticeDAO;
import kr.or.ddit.planit.admin.notice.dao.NoticeDAOImpl;
import kr.or.ddit.planit.util.mybatis.MybatisUtil;
import kr.or.ddit.planit.vo.NoticeVo;

public class NoticeServiceImpl implements INoticeService {
	
	private static NoticeServiceImpl instance;
	
	private INoticeDAO dao = NoticeDAOImpl.getInstance();

	private NoticeServiceImpl() {
		
	}

	//// 싱글톤 패턴으로 객체 생성
	public static NoticeServiceImpl getInstance() {
		if (instance == null) {
			instance = new NoticeServiceImpl();
		}
		return instance;
	}

	//// 공지사항 목록 조회
	@Override
	public List<NoticeVo> selectAllNotice() {
		return dao.selectAllNotice();
	}

	/// 공지사항 상세 조회 + 조회수 증가
	@Override
	public NoticeVo selectNoticeByNo(int noticeNo) {
		// 조회수 증가
		dao.incrementNoticeCount(noticeNo);
		// 조회 후 반환
		return dao.selectNoticeByNo(noticeNo);
	}

	/// 공지사항 등록
	@Override
	public int insertNotice(NoticeVo notice) {
		return dao.insertNotice(notice);
	}

	/// 공지사항 수정
	@Override
	public int updateNotice(NoticeVo notice) {
		return dao.updateNotice(notice);
	}

	/// 공지사항 삭제
	@Override
	public int deleteNotice(int noticeNo) {
		return dao.deleteNotice(noticeNo);
	}
	
	/// 최대 번호 구하기(공지사항 등록 용도)
	@Override
	public int selectMaxNum() {
		return dao.selectMaxNum();
	}

	/// 공지사항 조회수 증가
	@Override
	public int incrementNoticeCount(int noticeNo) {
		return 0;
	}
	
	


}
