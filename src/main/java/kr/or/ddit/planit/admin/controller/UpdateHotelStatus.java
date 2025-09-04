package kr.or.ddit.planit.admin.controller;

import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.admin.service.AdminServiceImpl;
import kr.or.ddit.planit.admin.service.IAdminService;

@WebServlet("/admin/updateHotelStatus.do")
public class UpdateHotelStatus extends HttpServlet{
	
	IAdminService service = AdminServiceImpl.getInstance();
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		int hotelNo = Integer.parseInt(req.getParameter("hotelNo"));
		int status = Integer.parseInt(req.getParameter("status"));
		
		System.out.println(hotelNo);
		System.out.println("상태ㅔ : " + status);
		
		Map<String, Object> map = new HashMap<String, Object>();
		
		map.put("hotelNo", hotelNo);
		map.put("status", status);
		
		service.updateHotelStatus(map);
		
		
		
	}

}
