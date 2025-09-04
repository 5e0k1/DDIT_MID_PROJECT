package kr.or.ddit.planit.admin.controller.dateServlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

import com.google.gson.Gson;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.admin.service.AdminServiceImpl;
import kr.or.ddit.planit.admin.service.IAdminService;
import kr.or.ddit.planit.vo.CouponVo;

@WebServlet("/admin/couponList.do")
public class CouponList extends HttpServlet{
	
	IAdminService service = AdminServiceImpl.getInstance();
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		List<CouponVo> couponVo = service.couponList();
		
		Gson gson = new Gson();
		String data = gson.toJson(couponVo);

		resp.setContentType("application/json;charset=utf-8");
		PrintWriter out = resp.getWriter();
		out.print(data);
		out.flush();
		
	}
	
}
