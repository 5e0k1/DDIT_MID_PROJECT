package kr.or.ddit.planit.admin.notice.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.admin.notice.service.INoticeService;
import kr.or.ddit.planit.admin.notice.service.NoticeServiceImpl;

import java.io.IOException;

@WebServlet("/admin/notice/delete.do")
public class NoticeDeleteController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	INoticeService service = NoticeServiceImpl.getInstance();

	public NoticeDeleteController() {
		super();
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// 공지 번호 가져오기
		String noStr = req.getParameter("noticeNo");
		// 파라미터 형변환
		int no = Integer.parseInt(noStr);
		// 서비스 삭제 처리
		service.deleteNotice(no);
		
	}

	

}
