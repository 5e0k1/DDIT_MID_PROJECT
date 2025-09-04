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

@WebServlet("/Login.do")
public class Login extends HttpServlet{
	
	IMainService service = MainServiceImpl.getInstance();
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		String inputId = req.getParameter("inputId");
		String inputPw = req.getParameter("inputPw");
		
//		System.out.println("입력한 아이디 : "+inputId);
//		System.out.println("입력한 비밀번호 : "+ inputPw); 성공함 이거 
		
		UserVo vo = new UserVo();
		
		vo.setUserId(inputId);
		vo.setUserPw(inputPw);
		
		UserVo res = service.login(vo);
	
		HttpSession session = req.getSession();
		
		session.setAttribute("userVo", res);
		
		if(res != null) {
			int userNo = res.getUserNo();
			String fileSaveName = service.profileCheck(userNo);			
			session.setAttribute("fileSaveName", fileSaveName);
		}
		
		
		int a = 0;
		
		if(res != null) {
			a = 1;
		}
		
		req.setAttribute("result", a);
		req.getRequestDispatcher("/WEB-INF/view/result/result.jsp").forward(req, resp);
		
	}
	
}
