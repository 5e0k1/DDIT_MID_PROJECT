package kr.or.ddit.planit.plan.controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.google.gson.Gson;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.hotel.service.HotelServiceImpl;
import kr.or.ddit.planit.hotel.service.IHotelService;
import kr.or.ddit.planit.plan.service.IPlannerService;
import kr.or.ddit.planit.plan.service.PlannerServiceImpl;
import kr.or.ddit.planit.vo.HotelVo;
import kr.or.ddit.planit.vo.RoomVo;

@WebServlet("/roomlist.do")
public class GetRoomInfoController extends HttpServlet{
	
	IHotelService hotelService = HotelServiceImpl.getInstance();
	IPlannerService plannerService = PlannerServiceImpl.getInstance();
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String placeNo = req.getParameter("placeNo");
		
		HotelVo hotel = plannerService.getHotelInfo(placeNo);
		
		int hotelNo = hotel.getHotelNo();
		
		List<RoomVo> rooms = plannerService.getRoomsInfo(hotelNo);
		
		Map<String, Object> map = new HashMap<String, Object>();
		map.put("hotel", hotel);
		map.put("rooms", rooms);
		
		Gson gson = new Gson();
		String data = gson.toJson(map);
		
		PrintWriter out = resp.getWriter();
		out.print(data);
		out.flush();
	}
}
