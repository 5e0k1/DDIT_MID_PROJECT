package kr.or.ddit.planit.hotel.controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.hotel.service.HotelServiceImpl;
import kr.or.ddit.planit.hotel.service.IHotelService;
import kr.or.ddit.planit.vo.CompanyVo;
import kr.or.ddit.planit.vo.SalesVo;

@WebServlet("/manager/settlement.do")
public class SettlementController extends HttpServlet{
	IHotelService service= HotelServiceImpl.getInstance();
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String amountStr = req.getParameter("amount");
		int amount = Integer.parseInt(amountStr);
		
		CompanyVo company = (CompanyVo) req.getSession().getAttribute("company");
		SalesVo sales = new SalesVo();
		
		sales.setSalesAmount(amount);
		sales.setComNo(company.getComNo());
		
		int result = service.insertSales(sales);
		if(result>0) {
			company = service.login(company);
			req.getSession().setAttribute("company", company);
		}
		
		req.setAttribute("result", result);
		req.getRequestDispatcher("/WEB-INF/view/result/result.jsp").forward(req, resp);
	}
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		doGet(req, resp);
	}
}
