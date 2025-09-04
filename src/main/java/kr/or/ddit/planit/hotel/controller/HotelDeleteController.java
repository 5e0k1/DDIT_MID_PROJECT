package kr.or.ddit.planit.hotel.controller;

import java.io.IOException;

import com.google.gson.Gson;
import com.google.gson.GsonBuilder;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.hotel.service.HotelServiceImpl;
import kr.or.ddit.planit.hotel.service.IHotelService;
import kr.or.ddit.planit.vo.HotelVo;

@WebServlet("/manager/deleteHotel.do")
public class HotelDeleteController extends HttpServlet{
	IHotelService service = HotelServiceImpl.getInstance();
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String hotelNoStr = req.getParameter("hotelNo");
		int hotelNo = Integer.parseInt(hotelNoStr);
		String reason = req.getParameter("reason");
		
		HotelVo hotelVo = new HotelVo();
		hotelVo.setHotelNo(hotelNo);
		hotelVo.setHotelNote(reason);
		
		int result = service.deleteHotel(hotelVo);
		
		
		req.setAttribute("result", result);
		req.getRequestDispatcher("/WEB-INF/view/result/result.jsp").forward(req, resp);
		// 업데이트문 완료 하고 result 서블릿한테 보내기
	}
}
