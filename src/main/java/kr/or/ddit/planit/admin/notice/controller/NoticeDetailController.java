package kr.or.ddit.planit.admin.notice.controller;

import java.io.IOException;
import java.io.PrintWriter;

import com.google.gson.Gson;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.admin.notice.service.INoticeService;
import kr.or.ddit.planit.admin.notice.service.NoticeServiceImpl;
import kr.or.ddit.planit.vo.NoticeVo;

// 공지 상세보기
@WebServlet("/admin/notice/detail.do")
public class NoticeDetailController extends HttpServlet{
	
	INoticeService service = NoticeServiceImpl.getInstance();
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		String noStr = req.getParameter("noticeNo");

		

		int no = Integer.parseInt(noStr);
		

		NoticeVo noticeVo = service.selectNoticeByNo(no);
		Gson gson = new Gson();
		String data = gson.toJson(noticeVo);

		resp.setContentType("application/json;charset=utf-8");
		PrintWriter out = resp.getWriter();
		out.print(data);
		out.flush();
	}
	
}



