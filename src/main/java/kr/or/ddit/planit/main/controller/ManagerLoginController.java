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

@WebServlet("/managerLogin.do")
public class ManagerLoginController extends HttpServlet{
	
	IHotelService service = HotelServiceImpl.getInstance();
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		req.getSession().removeAttribute("company");		// 로그인 화면에서는 세션에 로그인상태가 존재하지 않음
		req.getRequestDispatcher("/WEB-INF/view/manager/managerLogin.jsp").forward(req, resp);
	}
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String inputId = req.getParameter("inputId");
		String inputPw = req.getParameter("inputPw");
		
//		System.out.println("입력한 아이디 : "+inputId);
//		System.out.println("입력한 비밀번호 : "+ inputPw); 성공함 이거 
		
		CompanyVo vo = new CompanyVo();
		
		vo.setComId(inputId);
		vo.setComPw(inputPw);
		
		CompanyVo res = service.login(vo);
	
		HttpSession session = req.getSession();
		
		session.setAttribute("company", res);
		
		req.setAttribute("res", res);
		req.getRequestDispatcher("/WEB-INF/view/result/hotelLoginRes.jsp").forward(req, resp);
	}
	
}
