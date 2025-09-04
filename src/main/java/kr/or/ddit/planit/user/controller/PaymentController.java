package kr.or.ddit.planit.user.controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.user.service.IMainService;
import kr.or.ddit.planit.user.service.MainServiceImpl;
import kr.or.ddit.planit.util.mybatis.RequestToVoMapper;
import kr.or.ddit.planit.vo.PaymentVo;

@WebServlet("/mypage/insertPayment.do")
public class PaymentController extends HttpServlet{
	IMainService service = MainServiceImpl.getInstance();
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		PaymentVo paymentVo = RequestToVoMapper.mapRequestToVo(req, PaymentVo.class);
		//System.out.println(paymentVo);
		
		int payNo = service.selectPaymentMaxNo();
		paymentVo.setPayNo(payNo);
		
		int result = service.insertPayment(paymentVo);
		req.setAttribute("result", result);
		req.getRequestDispatcher("/WEB-INF/view/result/result.jsp").forward(req, resp);
	}
}
