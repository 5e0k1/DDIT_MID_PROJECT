package kr.or.ddit.planit.admin.notice.controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.admin.notice.service.INoticeService;
import kr.or.ddit.planit.admin.notice.service.NoticeServiceImpl;
import kr.or.ddit.planit.vo.NoticeVo;

// 공지 수정폼
@WebServlet("/admin/notice/update.do")
public class NoticeEditFormController extends HttpServlet {
	private static final long serialVersionUID = 1L;
	
	
	// NoticeService 객체 생성
	INoticeService service = NoticeServiceImpl.getInstance();

	

	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		int noticeNo = Integer.parseInt(req.getParameter("noticeNo"));
		String noticeTitle = req.getParameter("noticeTitle");
		String noticeContent = req.getParameter("noticeContent");
		
		NoticeVo notice = new NoticeVo();
		notice.setNoticeNo(noticeNo);
		notice.setNoticeTitle(noticeTitle);
		notice.setNoticeContent(noticeContent);
		
		service.updateNotice(notice);
		
	}
	
}
