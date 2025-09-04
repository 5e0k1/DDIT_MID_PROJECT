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
import kr.or.ddit.planit.vo.PlanDetailVo;
import kr.or.ddit.planit.vo.PlanVo;
import kr.or.ddit.planit.vo.RegionVo;

@WebServlet("/itinerary.do")
public class ItineraryController extends HttpServlet{
	
	IPlannerService plannerService = PlannerServiceImpl.getInstance();
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		doPost(req, resp);
	}
	
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		RegionVo region = new RegionVo();
		
		int planNo = Integer.parseInt(req.getParameter("planNo"));
		PlanVo plan = plannerService.getPlanInfo(planNo);
		int regionNo = plan.getRegionNo();
		
		region.setRegionNo(regionNo);
		
		region = plannerService.getRegionInfo(region);
		List<PlanDetailVo> planDetail = plannerService.getPlanDetailInfo(planNo);
		
		req.setAttribute("plan", plan);
		req.setAttribute("planDetail", planDetail);
		req.setAttribute("region", region);
		
		ServletContext ctx = req.getServletContext();
		ctx.getRequestDispatcher("/WEB-INF/view/plan/itinerary.jsp").forward(req, resp);
	}
	
}
