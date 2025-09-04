package kr.or.ddit.planit.admin.controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.admin.service.AdminInquiryServiceImpl;
import kr.or.ddit.planit.admin.service.IAdminInquiryService;
import kr.or.ddit.planit.vo.InquiryVo;

@WebServlet("/admin/adminQADetail.do")
public class AdminInquiryDetailController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	private IAdminInquiryService service = AdminInquiryServiceImpl.getInstance();

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		System.out.println("AdminInquiryDetailController doGet 시작 =====");

		// 요청 파라미터(문의 번호) 가져오기
		String inquiryNoParam = req.getParameter("inquiryNo"); // 파라미터 이름 확인!
		int inquiryNo = 0;
		if (inquiryNoParam != null && inquiryNoParam.matches("\\d+")) {
			inquiryNo = Integer.parseInt(inquiryNoParam);
			System.out.println("조회할 문의 번호(inquiryNo): " + inquiryNo);
		} else {
			// 유효하지 않은 번호 처리 (예: 목록으로 리다이렉트)
			System.err.println("Detail Controller: 잘못된 inquiryNo 파라미터 - " + inquiryNoParam);
			resp.sendRedirect(req.getContextPath() + "/admin/adminQAList.do");
			return;
		}

		// Service를 통해 상세 정보 조회 (작성자 이름 포함)
		InquiryVo inquiry = service.selectInquiryById(inquiryNo); // Service 인터페이스의 메서드 호출
		System.out.println("Service로부터 받은 상세 정보(inquiry): " + inquiry);

		// 조회 결과 처리
		if (inquiry == null) {
			// 문의 정보가 없을 경우 (예: 에러 메시지 설정 또는 리다이렉트)
			System.err.println("Detail Controller: 문의 정보를 찾을 수 없음 - inquiryNo=" + inquiryNo);
			req.setAttribute("errorMessage", "해당 문의 정보를 찾을 수 없습니다.");
			// 필요 시 에러 페이지로 포워딩
			// RequestDispatcher dispatcher = req.getRequestDispatcher("/errorPage.jsp");
			// dispatcher.forward(req, resp);
			// return;
		}

		// JSP로 데이터 전달 설정
		req.setAttribute("inquiry", inquiry);
		System.out.println("JSP로 전달할 데이터: inquiry");

		// JSP로 포워딩
		String viewPath = "/_SH_InquiryJSP_TEST/AdminInquiry_detail.jsp"; // JSP 경로 확인!
		System.out.println("Forwarding to: " + viewPath);
		System.out.println("===== AdminInquiryDetailController doGet 끝 =====");
		req.getRequestDispatcher(viewPath).forward(req, resp);
	}
}
