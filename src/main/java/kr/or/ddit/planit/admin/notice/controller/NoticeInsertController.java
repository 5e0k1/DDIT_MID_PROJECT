package kr.or.ddit.planit.admin.notice.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.admin.notice.service.INoticeService;
import kr.or.ddit.planit.admin.notice.service.NoticeServiceImpl;
import kr.or.ddit.planit.vo.NoticeVo;

import java.io.IOException;

/*- **등록 처리용 Controller**: `NoticeInsertController.java`
- **URL**: `/admin/notice/insert.do`
- **기능**: 폼에서 입력한 데이터 DB에 저장*/

@WebServlet("/admin/notice/insert.do")
public class NoticeInsertController extends HttpServlet {
		private static final long serialVersionUID = 1L;
		 
		// NoticeService 객체 생성(싱글톤)
		INoticeService service = NoticeServiceImpl.getInstance();
		
		@Override
		protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
			
			// 인코딩 설정
			req.setCharacterEncoding("UTF-8");
			
			// 파라미터에서 제목과 내용 가져오기
			String title = req.getParameter("noticeTitle");
			String content = req.getParameter("noticeContent");
			int newNoticeNo = service.selectMaxNum();

			
			// 디버깅용 출력(제목, 내용, 넘버)
//			System.out.println("출력 : "+title+", "+content, newNoticeNo);

			
			// Vo 객체 생성 및 데이터 설정
			NoticeVo noticeVo = new NoticeVo();
			noticeVo.setNoticeNo(newNoticeNo); // 공지사항 번호
			noticeVo.setNoticeTitle(title);
			noticeVo.setNoticeContent(content);
			
			
			// 서비스 호출하여 DB에 저장
			service.insertNotice(noticeVo);
			
		}
		@Override
		protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
			req.getRequestDispatcher("/admin/notice/list.do").forward(req, resp);
		}
}