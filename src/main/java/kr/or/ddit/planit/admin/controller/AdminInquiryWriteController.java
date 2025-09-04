package kr.or.ddit.planit.admin.controller;

import java.io.IOException;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.admin.service.AdminInquiryServiceImpl;
import kr.or.ddit.planit.admin.service.IAdminInquiryService;
import kr.or.ddit.planit.vo.InquiryVo;

@WebServlet("/admin/adminQAWrite.do")
public class AdminInquiryWriteController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	private IAdminInquiryService service = AdminInquiryServiceImpl.getInstance();

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		System.out.println("===== AdminInquiryWriteController doPost 시작 =====");

		// 1. POST 요청 파라미터 한글 인코딩 설정 (가장 먼저!)
		req.setCharacterEncoding("UTF-8");

		// --- (선택) 관리자 권한 확인 ---
		// HttpSession session = req.getSession(false);
		// if(session == null || session.getAttribute("adminUser") == null) {
		// resp.sendError(HttpServletResponse.SC_UNAUTHORIZED, "관리자 권한 필요");
		// return;
		// }
		// --- 권한 확인 끝 ---

		// 2. 폼 파라미터 가져오기
		String inquiryNoParam = req.getParameter("inquiryNo"); // hidden input의 name
		String aTitle = req.getParameter("aTitle"); // 답변 제목 input의 name
		String aContent = req.getParameter("aContent"); // 답변 내용 textarea의 name
		System.out.println("폼 파라미터: inquiryNo=" + inquiryNoParam + ", aTitle=" + aTitle + ", aContent="
				+ (aContent != null ? aContent.substring(0, Math.min(aContent.length(), 20)) + "..." : "null"));

		// 3. 파라미터 유효성 검사
		int inquiryNo = 0;
		boolean isValid = true;

		if (inquiryNoParam != null && inquiryNoParam.matches("\\d+")) {
			inquiryNo = Integer.parseInt(inquiryNoParam);
		} else {
			System.err.println("Write Controller: 잘못된 inquiryNo 파라미터 - " + inquiryNoParam);
			isValid = false;
			// inquiryNo가 없으면 특정 문의를 다시 보여줄 수 없으므로 목록으로 보낼 수도 있음
		}

		// 답변 내용은 필수
		if (aContent == null || aContent.trim().isEmpty()) {
			System.err.println("Write Controller: 답변 내용 누락 - inquiryNo=" + inquiryNo);
			isValid = false;
			// JSP에 전달할 에러 메시지 설정
			req.setAttribute("errorMessage", "답변 내용을 입력해주세요.");
		}

		// 4. 유효성 검사 실패 시 처리
		if (!isValid) {
			System.out.println("입력값 유효성 검사 실패. 상세 페이지로 포워딩.");
			// 실패 시, 원래 문의 내용을 다시 보여주기 위해 상세 정보를 다시 조회
			if (inquiryNo > 0) {
				InquiryVo originalInquiry = service.selectInquiryById(inquiryNo); // Service 메서드 확인!
				req.setAttribute("inquiry", originalInquiry); // JSP가 사용할 수 있도록 request에 저장
			}
			// 에러 메시지와 함께 상세 페이지 JSP로 다시 포워딩 (URL은 그대로 유지됨)
			String viewPath = "/_SH_InquiryJSP_TEST/AdminInquiry_detail.jsp"; // JSP 경로 확인!
			RequestDispatcher dispatcher = req.getRequestDispatcher(viewPath);
			dispatcher.forward(req, resp);
			return; // 이후 로직 실행 중지
		}

		// 5. Service에 전달할 데이터 준비 (VO 생성)
		InquiryVo inquiryVo = new InquiryVo();
		inquiryVo.setInquiryNo(inquiryNo); // VO 필드명 확인!
		inquiryVo.setATitle(aTitle); // VO 필드명 확인!
		inquiryVo.setAContent(aContent); // VO 필드명 확인!
		System.out.println("Service 호출 파라미터(inquiryVo): " + inquiryVo);

		// 6. Service 메서드 호출 (답변 저장)
		int result = service.updateInquiryAnswer(inquiryVo); // Service 메서드 확인!
		System.out.println("Service 호출 결과(result): " + result);

		// 7. 결과 처리
		if (result > 0) {
			// 성공: 해당 문의 상세 페이지로 리다이렉트 (브라우저 URL 변경됨)
			System.out.println("답변 저장 성공. 상세 페이지로 리다이렉트.");
			resp.sendRedirect(req.getContextPath() + "/admin/adminQADetail.do?inquiryNo=" + inquiryNo);
		} else {
			// 실패: 에러 메시지 설정 후, 다시 상세 페이지(폼 포함)로 포워딩
			System.err.println("Write Controller: 답변 저장 실패 - inquiryNo=" + inquiryNo);
			req.setAttribute("errorMessage", "답변 저장 중 오류가 발생했습니다. 다시 시도해주세요.");
			// 실패 시에도 원래 문의 내용을 다시 보여주기 위해 조회 및 설정
			InquiryVo originalInquiry = service.selectInquiryById(inquiryNo); // Service 메서드 확인!
			req.setAttribute("inquiry", originalInquiry);
			// 에러 메시지와 함께 상세 페이지 JSP로 포워딩
			String viewPath = "/_SH_InquiryJSP_TEST/AdminInquiry_detail.jsp"; // JSP 경로 확인!
			RequestDispatcher dispatcher = req.getRequestDispatcher(viewPath);
			dispatcher.forward(req, resp);
		}
		System.out.println("===== AdminInquiryWriteController doPost 끝 =====");
	}

	/**
	 * GET 요청은 처리하지 않고 목록 페이지로 리다이렉트
	 */

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		resp.sendRedirect(req.getContextPath() + "/admin/adminQAList.do");
	}

}