package kr.or.ddit.planit.admin.controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.HashMap;
import java.util.Map;

import com.google.gson.Gson;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.admin.service.AdminServiceImpl;
import kr.or.ddit.planit.admin.service.IAdminService;

@WebServlet("/admin/UpdatePlanReview.do")
public class UpdatePlanReview extends HttpServlet {
	
	IAdminService service = AdminServiceImpl.getInstance();
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		int reviewNo = Integer.parseInt(req.getParameter("reviewId"));

		service.planReviewUpdate(reviewNo);
		
		Map<String, Object> success = new HashMap<String, Object>();
		
		success.put("success", "성공");
		
		Gson gson = new Gson();
		String data = gson.toJson(success);

		resp.setContentType("application/json;charset=utf-8");
		PrintWriter out = resp.getWriter();
		out.print(data);
		out.flush();

	}

}
