package kr.or.ddit.planit.main.controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.or.ddit.planit.hotel.service.HotelServiceImpl;
import kr.or.ddit.planit.hotel.service.IHotelService;
import kr.or.ddit.planit.vo.CompanyVo;

@WebServlet("/AdminLogin.do")
public class AdminLoginController extends HttpServlet{
	
	IHotelService service = HotelServiceImpl.getInstance();
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		req.getRequestDispatcher("/WEB-INF/view/admin/adminLogin.jsp").forward(req, resp);
		
	}
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		String id = req.getParameter("inputId");
		String pw = req.getParameter("inputPw");
		
		
		CompanyVo vo = new CompanyVo();
		
		vo.setComId(id);
		vo.setComPw(pw);
		
		
		CompanyVo avo = service.adminLogin(vo);
		int no = 0;
		
		if(avo != null && avo.getComNo()==0) {
			HttpSession session = req.getSession();
			session.setAttribute("adminVo", avo);
			no = 1;
		}
		
		req.setAttribute("result", no);
		req.getRequestDispatcher("/WEB-INF/view/result/result.jsp").forward(req, resp);
		
		
		
	}
}
