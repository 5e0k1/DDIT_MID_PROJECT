package kr.or.ddit.planit.user.controller.dataServlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

import com.google.gson.Gson;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.user.service.IMainService;
import kr.or.ddit.planit.user.service.MainServiceImpl;
import kr.or.ddit.planit.vo.InquiryVo;
import kr.or.ddit.planit.vo.UserVo;

@WebServlet("/InquiryUserList.do")
public class InquiryUserList extends HttpServlet{
		
	IMainService service = MainServiceImpl.getInstance();
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		UserVo userVo = (UserVo)req.getSession().getAttribute("userVo");
		int userNo = userVo.getUserNo();
		
		
		
		List<InquiryVo> inVo = service.inquiryUserList(userNo);
		
		Gson gson = new Gson();
		String data = gson.toJson(inVo);
		resp.setContentType("application/json;charset=utf-8");
		PrintWriter out = resp.getWriter();
		out.print(data);
		out.flush();
	}
	
}
