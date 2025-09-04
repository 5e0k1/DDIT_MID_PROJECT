package kr.or.ddit.planit.user.controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.user.service.IMainService;
import kr.or.ddit.planit.user.service.MainServiceImpl;

@WebServlet("/mypage/deletePlan.do")
public class PlanDeleteController extends HttpServlet{
	IMainService service = MainServiceImpl.getInstance();
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String planNoStr = req.getParameter("planNo");
		int planNo = Integer.parseInt(planNoStr);
		
		int result = service.deletePlan(planNo);
		
		req.setAttribute("result", result);
		req.getRequestDispatcher("/WEB-INF/view/result/result.jsp").forward(req, resp);
	
	}
}
