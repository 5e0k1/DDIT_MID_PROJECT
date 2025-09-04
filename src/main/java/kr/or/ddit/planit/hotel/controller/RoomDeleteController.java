package kr.or.ddit.planit.hotel.controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.hotel.service.HotelServiceImpl;
import kr.or.ddit.planit.hotel.service.IHotelService;
import kr.or.ddit.planit.util.mybatis.RequestToVoMapper;
import kr.or.ddit.planit.vo.RoomVo;

@WebServlet("/manager/deleteRoom.do")
public class RoomDeleteController extends HttpServlet{
	IHotelService service = HotelServiceImpl.getInstance();
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		RoomVo roomVo = RequestToVoMapper.mapRequestToVo(req, RoomVo.class);
		System.out.println("roomVo : "+ roomVo);
		
		int result = service.deleteRoom(roomVo);
		req.setAttribute("result", result);
		req.getRequestDispatcher("/WEB-INF/view/result/result.jsp").forward(req, resp);
	}
}
