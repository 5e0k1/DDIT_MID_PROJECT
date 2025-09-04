package kr.or.ddit.planit.admin.controller.dateServlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.PreparedStatement;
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

@WebServlet("/admin/salesList.do")
public class SalesList extends HttpServlet{
	
	IAdminService service = AdminServiceImpl.getInstance();
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		String year = req.getParameter("year");
		String month = req.getParameter("month");
		
		
		if (month.length() == 1) {
		    month = "0" + month;
		}
		String yearMonth = year + "-" + month;
		
		List<Map<String, Object>> salesList =  service.salesList(yearMonth);
		
		Gson gson = new Gson();
		String data = gson.toJson(salesList);
		
		resp.setContentType("application/json;charset=utf-8");
		PrintWriter out = resp.getWriter();
		out.print(data);
		out.flush();
		
	}
	
}
