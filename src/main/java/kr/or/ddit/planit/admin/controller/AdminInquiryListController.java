package kr.or.ddit.planit.admin.controller;

import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.admin.service.AdminInquiryServiceImpl;
import kr.or.ddit.planit.admin.service.IAdminInquiryService;
import kr.or.ddit.planit.vo.InquiryVo;

@WebServlet("/admin/adminQAList.do")
public class AdminInquiryListController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	private IAdminInquiryService service = AdminInquiryServiceImpl.getInstance();

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		System.out.println("===== doGet 시작  =====");

		// Service의 전체 목록 조회 메서드 호출 (Service 메서드명: inquiryList)
		List<InquiryVo> list = service.inquiryList();
		if (list != null && !list.isEmpty()) {
			System.out.println("첫 번째 문의 내용: " + list.get(0));
		}

		// JSP에게 전달할 데이터 (목록만 전달)
		req.setAttribute("inquiryList", list); // 이름: inquiryList, 값: list (List<InquiryVo>)

		// 결과 보여줄 JSP 파일 경로 및 포워딩
		String viewPath = "/_SH_InquiryJSP_TEST/AdminInquiry_list.jsp"; // JSP 경로 확인
		System.out.println("Forwarding to: " + viewPath);
		req.getRequestDispatcher(viewPath).forward(req, resp);

//// 결과 보여줄 JSP 파일 경로
//req.getRequestDispatcher("/_SH_InquiryJSP_TEST/AdminInquiry_list.jsp").forward(req,resp);

	}

}
