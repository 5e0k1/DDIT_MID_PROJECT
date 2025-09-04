package kr.or.ddit.planit.user.controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.or.ddit.planit.user.service.IMainService;
import kr.or.ddit.planit.user.service.MainServiceImpl;
import kr.or.ddit.planit.vo.UserVo;

@WebServlet("/idCheck.do")
public class idCheck extends HttpServlet{
	
		IMainService service = MainServiceImpl.getInstance();
		
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		String a = req.getParameter("inputId");
		
		UserVo vo = new UserVo();
		
		vo.setUserId(a);
		
		UserVo res = service.idCheck(vo);
		int result = 1; 
		
		if(res == null || res.getUserId() == null) {
			result = 1;
		}else {
			result = 0;
		}
		
		req.setAttribute("result", result);
		req.getRequestDispatcher("/WEB-INF/view/result/result.jsp").forward(req, resp);
		
	}
}
