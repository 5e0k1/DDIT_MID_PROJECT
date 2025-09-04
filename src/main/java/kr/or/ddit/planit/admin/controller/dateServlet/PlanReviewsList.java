package kr.or.ddit.planit.admin.controller.dateServlet;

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
import kr.or.ddit.planit.admin.service.AdminServiceImpl;
import kr.or.ddit.planit.admin.service.IAdminService;
import kr.or.ddit.planit.vo.PlanReviewVo;

@WebServlet("/admin/PlanReviewsList.do")
public class PlanReviewsList extends HttpServlet{
	
	
	IAdminService service = AdminServiceImpl.getInstance();
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		 
		List<PlanReviewVo> planReviewList = service.getPlanReviewList();
		
		
		
		
		
		Map<String, Object> map = new HashMap<String, Object>();
		
		
		
		
		map.put("planReviewList", planReviewList);
		
		for(int i = 0; i < planReviewList.size(); i++) {
			String regionName = service.getRegionName(planReviewList.get(i).getReviewNo());
			String userName = service.getUserNameRv(planReviewList.get(i).getReviewNo());
			map.put("userName"+i, userName);
			map.put("regionName"+i, regionName);
		}
		
		
		
		
		Gson gson = new Gson();
		String data = gson.toJson(map);
		
		resp.setContentType("application/json;charset=utf-8");
		PrintWriter out = resp.getWriter();
		out.print(data);
		out.flush();
		
	}

}
