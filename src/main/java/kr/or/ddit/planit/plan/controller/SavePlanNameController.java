package kr.or.ddit.planit.plan.controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.plan.service.IPlannerService;
import kr.or.ddit.planit.plan.service.PlannerServiceImpl;
import kr.or.ddit.planit.vo.PlanVo;

@WebServlet("/savePlanName.do")
public class SavePlanNameController extends HttpServlet{

	IPlannerService plannerService = PlannerServiceImpl.getInstance();
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		int planNo = Integer.parseInt(req.getParameter("planNo"));
		String planName = req.getParameter("planName");
		
		System.out.println(planName);
		System.out.println(planNo);
		
		PlanVo plan = new PlanVo();
		plan.setPlanNo(planNo);
		plan.setPlanName(planName);
		
		int chk = plannerService.insertPlanName(plan);
	}
}
