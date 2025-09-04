package kr.or.ddit.planit.admin.controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/admin/adminMoveController.do")
public class AdminMoveController extends HttpServlet{
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		System.out.println("도착");
		
		String target = req.getParameter("target");
		String path = "/WEB-INF/view/admin/movePage/";
		
		
		req.getRequestDispatcher(path+target+".jsp").forward(req, resp);
		
	}
	
}
