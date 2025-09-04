package kr.or.ddit.planit.user.controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.user.service.IMainService;
import kr.or.ddit.planit.user.service.MainServiceImpl;
import kr.or.ddit.planit.vo.UserVo;

@WebServlet("/findId.do")
public class findId extends HttpServlet {
	
	
	IMainService service = MainServiceImpl.getInstance();
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		req.getRequestDispatcher("/WEB-INF/view/board/findAccount/findId.jsp").forward(req, resp);

	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		String name = req.getParameter("name");
		String phone = req.getParameter("phone");
		
		if (phone.length() == 11) {
            phone = phone.replaceFirst("(\\d{3})(\\d{4})(\\d{4})", "$1-$2-$3");
       }
		
		UserVo vo = new UserVo();
		
		vo.setUserName(name);
		vo.setUserPhone(phone);
		
		UserVo res = service.findId(vo);
		
		int num = 1;
		
		if(res == null || res.getUserId() == null) {
			num = 0;
			
		}else {
			num = 1;
		}
		req.setAttribute("res", res);
		req.setAttribute("num", num);
		req.getRequestDispatcher("/WEB-INF/view/board/findAccount/findIdRes.jsp").forward(req, resp);
		
		

	}

}
