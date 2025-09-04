package kr.or.ddit.planit.user.controller;

import java.io.IOException;
import java.util.UUID;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.user.service.IMainService;
import kr.or.ddit.planit.user.service.MainServiceImpl;
import kr.or.ddit.planit.util.mail.MailTest;
import kr.or.ddit.planit.vo.UserVo;

@WebServlet("/findPw.do")
public class findPw extends HttpServlet{

	IMainService service = MainServiceImpl.getInstance();
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		req.getRequestDispatcher("/WEB-INF/view/board/findAccount/findPw.jsp").forward(req, resp);
	}
	
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String id = req.getParameter("id");
		String email = req.getParameter("email");
		
		UserVo vo = new UserVo();
		
		vo.setUserId(id);
		vo.setUserMail(email);
		
		UserVo res = service.findPw(vo);
		
		UUID uuid = UUID.randomUUID();
		
		String tempPw = uuid.toString(); 
		
		tempPw = tempPw.substring(0,12);
		
		String title = "PlanIt 임시비밀번호 발급";

		String content = "<!DOCTYPE html>"
		        + "<html>"
		        + "<head><meta charset='UTF-8'></head>"
		        + "<body style='font-family: Arial, sans-serif; background-color: #f9f9f9; padding: 30px;'>"
		        + "<div style='max-width: 600px; margin: auto; background-color: #fff; padding: 20px; border-radius: 8px; box-shadow: 0 0 10px rgba(0,0,0,0.1);'>"
		        + "<h2 style='color: #2c3e50;'>안녕하세요, <span style='color: #3498db;'>PlanIt</span>입니다.</h2>"
		        + "<p>요청하신 <strong>임시 비밀번호</strong>를 아래와 같이 발급해 드렸습니다.</p>"
		        + "<div style='margin: 20px 0; padding: 15px; background-color: #ecf0f1; text-align: center; border-radius: 5px;'>"
		        + "<strong style='font-size: 18px;'>" + tempPw + "</strong>"
		        + "</div>"
		        + "<p>보안을 위해 로그인 후 반드시 비밀번호를 변경해 주세요.</p>"
		        + "<br><p style='font-size: 12px; color: #7f8c8d;'>본 메일은 발신 전용입니다. 문의사항은 PlanIt 고객센터를 이용해주세요.</p>"
		        + "</div>"
		        + "</body>"
		        + "</html>";
		
		
		if(vo!=null && vo.getUserMail()!=null) {
			res.setUserPw(tempPw);
			
			service.updatePw(res);
			
			MailTest.generateAndSendEmail(title, content, email);
			
		}
		
				
		

		req.setAttribute("res", res);
		req.getRequestDispatcher("/WEB-INF/view/board/findAccount/findPwRes.jsp").forward(req, resp);
		
	}
}
