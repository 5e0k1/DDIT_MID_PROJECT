package kr.or.ddit.planit.hotel.controller;

import java.io.IOException;
import java.util.List;
import java.util.Map;

import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.admin.notice.service.INoticeService;
import kr.or.ddit.planit.admin.notice.service.NoticeServiceImpl;
import kr.or.ddit.planit.hotel.service.HotelServiceImpl;
import kr.or.ddit.planit.hotel.service.IHotelService;
import kr.or.ddit.planit.vo.ChargeVo;
import kr.or.ddit.planit.vo.CompanyVo;
import kr.or.ddit.planit.vo.NoticeVo;

/**
 * 	설명 : 숙소계정 로그인 이후 사이드바에서 메뉴선택시 해당 페이지를 메인컨텐트 div에 로딩시키기 위함
 *	--개정이력--
 *	/	날짜		/	담당자	/	내용
 *	/2025-04-23	/	김석원	/	비동기방식
 *	/2025-04-25	/	김석원	/	비동기방식 호출에서 동기방식으로 변경	
 *		
 */
@WebServlet("/manager/mainContent.do")
public class HotelMainContentController extends HttpServlet{
	INoticeService noticeService = NoticeServiceImpl.getInstance();
	IHotelService hotelService = HotelServiceImpl.getInstance();
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
//		System.out.println("호출");			//	호출 정상 동작 확인
		req.setCharacterEncoding("UTF-8");
		String target = req.getParameter("target");
		String path = "/WEB-INF/view/manager/hotel/";
		System.out.println(target);		//	url 정상입력 확인
		String ext = ".jsp";
		
		if(target.equals("공지사항")) {
			List<NoticeVo> list = noticeService.selectAllNotice();
			req.setAttribute("noticeList", list);
		}
		
		if(target.equals("정산")) {
			CompanyVo company = (CompanyVo) req.getSession().getAttribute("company");
			int comNo = company.getComNo();
			 List<Map<String, Object>> salesList = hotelService.selectSalesListByComNo(comNo);
			
			ChargeVo charge = hotelService.getRate();
			
			req.setAttribute("settlementList", salesList);
			req.setAttribute("commission", charge);
		}
		
		if(target.equals("관리자홈")) {
			List<NoticeVo> noticeList = hotelService.selectRecentNotice();
			req.setAttribute("noticeList", noticeList);
		}
		
		
		ServletContext ctx = req.getServletContext();
		ctx.getRequestDispatcher(path+target+ext).forward(req, resp);
		
	}
}
