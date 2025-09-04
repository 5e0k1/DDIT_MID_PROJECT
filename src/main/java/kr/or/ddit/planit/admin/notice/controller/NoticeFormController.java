package kr.or.ddit.planit.admin.notice.controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.admin.notice.service.INoticeService;
import kr.or.ddit.planit.admin.notice.service.NoticeServiceImpl;
import kr.or.ddit.planit.vo.NoticeVo;

// 공지 작성폼
@WebServlet("/admin/notice/form.do")
public class NoticeFormController extends HttpServlet {
	private static final long serialVersionUID = 1L;
	
	 
	// NoticeService 객체 생성
	INoticeService service = NoticeServiceImpl.getInstance();

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

		// 요청 파라미터에서 페이지 번호 가져오기
//		String noStr = request.getParameter("noticeNo");
		// TEST
//		System.out.println("noStr = " + noStr);
		
		// 파라미터를 int로 변환
//		int no = Integer.parseInt(noStr);
		
		// 서비스 호출
//		NoticeVo noticeVo = service.selectNoticeByNo(no);
		
		// 결과 저장
//		request.setAttribute("notice", noticeVo);
		
	    // 새 글쓰기 폼 요청이므로 noticeNo 파라미터 처리 불필요
	    // 바로 등록 폼 JSP로 포워딩
		request.getRequestDispatcher("/WEB-INF/view/admin/notice/noticeForm.jsp").forward(request, response);

	}
}
	
	
	
	
	
	
	
