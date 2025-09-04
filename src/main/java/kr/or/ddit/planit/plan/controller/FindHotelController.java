package kr.or.ddit.planit.plan.controller;

import java.io.IOException;
import java.io.PrintWriter;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.plan.service.IPlannerService;
import kr.or.ddit.planit.plan.service.PlannerServiceImpl;
import kr.or.ddit.planit.vo.HotelVo;

@WebServlet("/findHotel.do")
public class FindHotelController extends HttpServlet {
	
	IPlannerService plannerService = PlannerServiceImpl.getInstance();
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String placeNo = req.getParameter("placeNo");
		
		HotelVo hotel = plannerService.getHotelInfo(placeNo);
		
		String result = "";
		
		if(hotel == null) {
			result = "no";
		} else {
			result = ""+hotel.getHotelNo();
		}
		
		PrintWriter out = resp.getWriter();
		out.print(result);
		out.flush();
	}
}
