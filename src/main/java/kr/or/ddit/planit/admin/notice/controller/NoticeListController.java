package kr.or.ddit.planit.admin.notice.controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

import com.google.gson.Gson;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.admin.notice.service.INoticeService;
import kr.or.ddit.planit.admin.notice.service.NoticeServiceImpl;
import kr.or.ddit.planit.vo.NoticeVo;

// 공지리스트
@WebServlet("/admin/notice/list.do")
public class NoticeListController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	// NoticeService 객체 생성
	INoticeService noticeService = NoticeServiceImpl.getInstance();

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		List<NoticeVo> list = noticeService.selectAllNotice();

		Gson gson = new Gson();
		String data = gson.toJson(list);

		resp.setContentType("application/json;charset=utf-8");
		PrintWriter out = resp.getWriter();
		out.print(data);
		out.flush();
	}

}