package kr.or.ddit.planit.plan.controller;

import java.io.IOException;
import java.io.PrintWriter;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.plan.service.IPlannerService;
import kr.or.ddit.planit.plan.service.PlannerServiceImpl;
import kr.or.ddit.planit.vo.ReserveDetailVo;

@WebServlet("/reserveRoom.do")
public class ReservationController extends HttpServlet{
	
	IPlannerService plannerService = PlannerServiceImpl.getInstance();
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String roomNoStr = req.getParameter("roomNo");
		
		int roomNo = Integer.parseInt(req.getParameter("roomNo"));
		String reserveChkin = req.getParameter("reserveChkin");
		int reserveQty = Integer.parseInt(req.getParameter("reserveQty"));
		int reservePerson = Integer.parseInt(req.getParameter("reservePerson"));
		int userNo = Integer.parseInt(req.getParameter("userNo"));
		
		int reserveNo = plannerService.getReserveNo(userNo);
		
		ReserveDetailVo reserve = new ReserveDetailVo();
		reserve.setReserveChkin(reserveChkin);
		reserve.setRoomNo(roomNo);
		reserve.setReserveNo(reserveNo);
		reserve.setReserveQty(reserveQty);
		reserve.setReservePerson(reservePerson);
		
		int chk = plannerService.insertReservation(reserve); 
		
		PrintWriter out = resp.getWriter();
		out.print(chk);
		out.flush();
	}
}
