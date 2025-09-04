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
import kr.or.ddit.planit.vo.RegionVo;


@WebServlet("/planner.do")
public class PlannerController extends HttpServlet {
	private static final long serialVersionUID = 1L;
	
	IPlannerService plannerService = PlannerServiceImpl.getInstance();
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		int regionNo = Integer.parseInt(request.getParameter("name"));

		RegionVo region = new RegionVo();
		region.setRegionNo(regionNo);
		
		region = plannerService.getRegionInfo(region);
		
		String regionName = region.getRegionName();
		int regionPno = region.getRegionPno();
		
		request.setAttribute("regionNo", regionNo);
		request.setAttribute("regionName", regionName);
		request.setAttribute("regionPno", regionPno);
		
		ServletContext ctx = request.getServletContext();
		ctx.getRequestDispatcher("/WEB-INF/view/plan/planner.jsp").forward(request, response);
	}
}
