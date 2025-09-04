package kr.or.ddit.planit.plan.controller;

import java.io.IOException;

import org.json.simple.JSONArray;
import org.json.simple.JSONObject;
import org.json.simple.parser.JSONParser;

import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.plan.service.IPlannerService;
import kr.or.ddit.planit.plan.service.PlannerServiceImpl;
import kr.or.ddit.planit.util.RequestDataChange;
import kr.or.ddit.planit.vo.PlanDetailVo;
import kr.or.ddit.planit.vo.PlanVo;

@WebServlet("/savePlan.do")
public class SavePlanController extends HttpServlet{
	IPlannerService plannerService = PlannerServiceImpl.getInstance();
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String planDataStr = RequestDataChange.dataChange(req);
		
		System.out.println("오긴 온거임?");
		System.out.println(planDataStr);
		
		PlanVo plan = new PlanVo();
		PlanDetailVo planDetail = new PlanDetailVo();
		
		JSONParser parser = new JSONParser();
		JSONObject data = null;
		try {
			data = (JSONObject) parser.parse(planDataStr);
			JSONObject planData = (JSONObject) data.get("plan");
			int planNo = plannerService.getPlanNo(); 
			int regionNo = Integer.parseInt(planData.get("regionNo").toString());
			int userNo = Integer.parseInt(planData.get("userNo").toString());
			String planDate = (String) planData.get("planDate");
			String planChangeDate = (String) planData.get("planChangeDate");
			int vehicle = Integer.parseInt(planData.get("vehicle").toString());
			
			plan.setPlanNo(planNo);
			plan.setRegionNo(regionNo);
			plan.setUserNo(userNo);
			plan.setPlanDate(planDate);
			plan.setPlanChangeDate(planChangeDate);
			plan.setVehicle(vehicle);
			
			// 플랜 넣었음
			plannerService.insertPlan(plan);
			
			JSONArray details = (JSONArray) data.get("planDetail");
			for(int i=0; i<details.size(); i++) {
				String cnt = "";
				if(i < 10) cnt = "00" + i;
				else if(i < 100) cnt = "0" + i;
				else cnt = ""+i;
				
				JSONObject detail = (JSONObject) details.get(i);
				
				// n일차 나타내는 숫자
				String planday = (String) detail.get("planday");
				if(planday.length() == 1) planday = '0'+planday;
				
				String detailNo = planNo+planday+cnt;
				String placeNo = (String) detail.get("placeNo");
				String detailStart = (String) detail.get("detailStart");
				String detailEnd = (String) detail.get("detailEnd");
				
				planDetail.setDetailNo(detailNo);
				planDetail.setPlanNo(planNo);
				planDetail.setPlaceNo(placeNo);
				planDetail.setDetailStart(detailStart);
				planDetail.setDetailEnd(detailEnd);
				
				plannerService.insertPlanDetail(planDetail);
			}
			
			req.setAttribute("result", 1);
			req.setAttribute("planNo", planNo);
			
			ServletContext ctx = req.getServletContext();
			ctx.getRequestDispatcher("/WEB-INF/view/plan/result.jsp").forward(req, resp);
			
		} catch (Exception e) {
			e.printStackTrace();
			req.setAttribute("result", 0);
			
			ServletContext ctx = req.getServletContext();
			ctx.getRequestDispatcher("/WEB-INF/view/plan/result.jsp").forward(req, resp);
		}
	}
}
