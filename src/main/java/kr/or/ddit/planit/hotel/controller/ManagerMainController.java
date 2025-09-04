package kr.or.ddit.planit.hotel.controller;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.hotel.service.HotelServiceImpl;
import kr.or.ddit.planit.hotel.service.IHotelService;
import kr.or.ddit.planit.vo.NoticeVo;

@WebServlet("/manager/managerMain.do")
public class ManagerMainController extends HttpServlet{
	
	IHotelService hotelService = HotelServiceImpl.getInstance();
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		List<NoticeVo> noticeList = hotelService.selectRecentNotice();
		req.setAttribute("noticeList", noticeList);
		
		ServletContext ctx = req.getServletContext();
		ctx.getRequestDispatcher("/WEB-INF/view/manager/hotel/관리자홈.jsp").forward(req, resp);
	}

}
