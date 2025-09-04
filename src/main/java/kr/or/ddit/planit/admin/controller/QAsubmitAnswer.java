package kr.or.ddit.planit.admin.controller;

import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.admin.service.AdminServiceImpl;
import kr.or.ddit.planit.admin.service.IAdminService;

@WebServlet("/admin/QAsubmitAnswer.do")
public class QAsubmitAnswer extends HttpServlet{
	
	IAdminService service = AdminServiceImpl.getInstance();
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		int inNo = Integer.parseInt(req.getParameter("inquiryNo"));
		String aTitle = req.getParameter("aTitle");
		String aContent = req.getParameter("aContent");
		
		Map<String, Object> map = new HashMap<String, Object>();
		
		map.put("inNo", inNo);
		map.put("aTitle", aTitle);
		map.put("aContent", aContent);
		
		service.qaSubmitAnswer(map);
		
	}
	
}
