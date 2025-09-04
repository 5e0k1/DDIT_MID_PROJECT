package kr.or.ddit.planit.user.controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.user.service.IMainService;
import kr.or.ddit.planit.user.service.MainServiceImpl;
import kr.or.ddit.planit.vo.InquiryVo;
import kr.or.ddit.planit.vo.UserVo;

@WebServlet("/inquiryUserInsert.do")
public class inquiryUserInsert extends HttpServlet{
	
	IMainService service = MainServiceImpl.getInstance();
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		UserVo userVo = (UserVo)req.getSession().getAttribute("userVo");
		
		int userNo = userVo.getUserNo();
		
		String title = req.getParameter("title");
		String content = req.getParameter("contentarea");
		int type = Integer.parseInt(req.getParameter("category")); 
		
		InquiryVo inVo = new InquiryVo();
		
		inVo.setQTitle(title);
		inVo.setQContent(content);
		inVo.setCatNo(type);
		inVo.setQUser(userNo);
		
		int res = service.insertUserinquiry(inVo);
		
		req.setAttribute("result", res);
		req.getRequestDispatcher("/WEB-INF/view/result/result.jsp").forward(req, resp);
		
	}
	
}
