package kr.or.ddit.planit.hotel.controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.admin.notice.service.INoticeService;
import kr.or.ddit.planit.admin.notice.service.NoticeServiceImpl;
import kr.or.ddit.planit.vo.NoticeVo;

@WebServlet("/manager/mainContent/notice.do")
public class NoticeDetailController extends HttpServlet{
	INoticeService service = NoticeServiceImpl.getInstance();
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		String noStr = req.getParameter("noticeNo");
		
		int no = Integer.parseInt(noStr);
		
		NoticeVo noticeVo = service.selectNoticeByNo(no);
		
		req.setAttribute("notice", noticeVo);
		
		req.getRequestDispatcher("/WEB-INF/view/manager/hotel/noticeDetail.jsp").forward(req, resp);
	
	}
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		doGet(req, resp); // 포스트요청시 겟과 동일하게 처리
	}
}
