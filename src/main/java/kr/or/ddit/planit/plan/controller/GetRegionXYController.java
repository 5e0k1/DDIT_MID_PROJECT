package kr.or.ddit.planit.plan.controller;

import java.io.IOException;

import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.plan.service.IPlannerService;
import kr.or.ddit.planit.plan.service.PlannerServiceImpl;
import kr.or.ddit.planit.vo.PlaceVo;

@WebServlet("/getRegionXY.do")
public class GetRegionXYController extends HttpServlet {
	private static final long serialVersionUID = 1L;
   
	IPlannerService plannerService = PlannerServiceImpl.getInstance();
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String placeNo = request.getParameter("placeNo");
		PlaceVo place = new PlaceVo();
		place.setPlaceNo(placeNo);
		
		PlaceVo XY = plannerService.getRegionXY(place);
		
		request.setAttribute("XY", XY);
		ServletContext ctx = request.getServletContext();
		ctx.getRequestDispatcher("/WEB-INF/view/plan/regionXY.jsp").forward(request, response);
	}

}
