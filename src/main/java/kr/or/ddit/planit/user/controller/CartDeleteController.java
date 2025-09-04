package kr.or.ddit.planit.user.controller;

import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.user.service.IMainService;
import kr.or.ddit.planit.user.service.MainServiceImpl;
import kr.or.ddit.planit.vo.ReserveDetailVo;

@WebServlet("/mypage/removeCart.do")
public class CartDeleteController extends HttpServlet{
	IMainService service = MainServiceImpl.getInstance();
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// 심플 데이트 포맷으로 날짜지정형식 yyyyMMdd 콘솔먼저 찍어보기 - 뒤에 필요없는 시 분 초 날려야함
		
		String reserveChkin = req.getParameter("reserveChkin");
		String reserveNoStr = req.getParameter("reserveNo");
		String roomNoStr = req.getParameter("roomNo");
		
		int reserveNo = Integer.parseInt(reserveNoStr);
		int roomNo = Integer.parseInt(roomNoStr);
		
		ReserveDetailVo vo = new ReserveDetailVo();
		vo.setReserveNo(reserveNo);
		vo.setReserveChkin(reserveChkin.substring(0, 10));
		vo.setRoomNo(roomNo);
		
		int result = service.deleteCart(vo);
		req.setAttribute("result", result);
		req.getRequestDispatcher("/WEB-INF/view/result/result.jsp").forward(req, resp);
		
	}
}
