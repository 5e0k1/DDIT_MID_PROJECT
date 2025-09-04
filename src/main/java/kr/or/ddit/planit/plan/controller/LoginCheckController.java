package kr.or.ddit.planit.plan.controller;

import java.io.IOException;
import java.io.PrintWriter;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.vo.UserVo;

@WebServlet("/userloginCheck.do")
public class LoginCheckController extends HttpServlet{
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		UserVo user = (UserVo) req.getSession().getAttribute("userVo");
		
		int userNo = 0;
		if(user != null) userNo = user.getUserNo();
		
		PrintWriter out = resp.getWriter();
		out.print(userNo);
		out.flush();
	}
}
