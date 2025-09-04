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
import kr.or.ddit.planit.vo.FileVo;
import kr.or.ddit.planit.vo.PlanReviewVo;

@WebServlet("/admin/PlanReviewDetails.do")
public class planReviewDetails extends HttpServlet{
	
	IAdminService service = AdminServiceImpl.getInstance();
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		int reviewNo = Integer.parseInt(req.getParameter("reviewId"));
		
		PlanReviewVo reviewDetail  =  service.reviewDetail(reviewNo);
		
		
		String userName = service.getUserName(reviewNo);
		
		String userId = service.getUserId(userName);
		
		List<FileVo> fileNo = service.getPlanReviewFileNo(reviewNo);
		Map<String, Object> map = new HashMap<String, Object>();
		
		for(int i = 0; i<fileNo.size();i++) {
			String fileSaveName = service.getFileName(fileNo.get(i).getFileNo());
			map.put("fileSaveName"+i, fileSaveName);
			
		}
		
				
		map.put("reviewDetail", reviewDetail);
		map.put("userName", userName);
		map.put("userId", userId);
		
		Gson gson = new Gson();
		String data = gson.toJson(map);
		
		resp.setContentType("application/json;charset=utf-8");
		PrintWriter out = resp.getWriter();
		out.print(data);
		out.flush();
		
		
		
	}
	
}
