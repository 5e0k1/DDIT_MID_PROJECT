package kr.or.ddit.planit.hotel.controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.hotel.service.HotelServiceImpl;
import kr.or.ddit.planit.hotel.service.IHotelService;
import kr.or.ddit.planit.util.mybatis.RequestToVoMapper;
import kr.or.ddit.planit.vo.CompanyVo;
import kr.or.ddit.planit.vo.InquiryVo;

@WebServlet("/manager/inquiryInsert.do")
public class InquiryInsertController extends HttpServlet{
	
	IHotelService service = HotelServiceImpl.getInstance();
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		CompanyVo company= (CompanyVo)req.getSession().getAttribute("company");
		int qUser = company.getComNo();
		int inquiryNo = service.selectMaxInqNo();
		
		InquiryVo inquiryVo = RequestToVoMapper.mapRequestToVo(req, InquiryVo.class);
		System.out.println(inquiryVo);
		
		
		inquiryVo.setInquiryNo(inquiryNo);
		inquiryVo.setQUser(qUser);
		
		int result = service.insertInquiry(inquiryVo);
		req.setAttribute("result", result);
		req.getRequestDispatcher("/WEB-INF/view/result/result.jsp").forward(req, resp);
	}
	
	
}
