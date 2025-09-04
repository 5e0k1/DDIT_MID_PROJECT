package kr.or.ddit.planit.plan.controller;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.plan.service.IPlannerService;
import kr.or.ddit.planit.plan.service.PlannerServiceImpl;
import kr.or.ddit.planit.vo.FileVo;
import kr.or.ddit.planit.vo.PlaceVo;

@WebServlet("/hotelList.do")
public class HotelListController extends HttpServlet{
	private static final long serialVersionUID = 1L;
	
	IPlannerService plannerService = PlannerServiceImpl.getInstance();
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		int regionNo = Integer.parseInt(req.getParameter("regionNo"));
		int placeType = Integer.parseInt(req.getParameter("pType"));
		
		PlaceVo hotel = new PlaceVo();
		hotel.setRegionNo(regionNo);
		hotel.setPlaceType(placeType);
		
		List<PlaceVo> hotels = plannerService.placeList(hotel);
		
		for(PlaceVo r : hotels) {
			int rNum = Integer.parseInt(r.getPlaceNo());
			FileVo file = plannerService.getImgPath(rNum);
			
			r.setFileInfo(file);
		}
		
		req.setAttribute("hotels", hotels);
		
		ServletContext ctx = req.getServletContext();
		ctx.getRequestDispatcher("/WEB-INF/view/plan/hotels.jsp").forward(req, resp);
	}
}
