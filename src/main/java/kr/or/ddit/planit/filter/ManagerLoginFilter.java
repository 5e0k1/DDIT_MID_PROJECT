package kr.or.ddit.planit.filter;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.FilterConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.or.ddit.planit.hotel.service.HotelServiceImpl;
import kr.or.ddit.planit.hotel.service.IHotelService;
import kr.or.ddit.planit.vo.CompanyVo;

import java.io.IOException;
import java.net.http.HttpRequest;

/**
 * Servlet Filter implementation class ManagerLoginFilter
 */
@WebFilter(urlPatterns = "/manager/*")					// 패턴이니까 '/*' 추가해서 '/manger' 뒤에 나오는 경로들 필터적용(로그인했는지 확인)
public class ManagerLoginFilter extends HttpFilter implements Filter {
       
    /**
     * @see HttpFilter#HttpFilter()
     */
    public ManagerLoginFilter() {
        super();
    }

	/**
	 * @see Filter#destroy()
	 */
	public void destroy() {
	}

	/**
	 * @see Filter#doFilter(ServletRequest, ServletResponse, FilterChain)
	 */
	public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) throws IOException, ServletException {
		System.out.println("필터작동");
		HttpServletRequest req = (HttpServletRequest)request;
		HttpSession session = req.getSession();
		HttpServletResponse resp = (HttpServletResponse) response;
		
		CompanyVo company = (CompanyVo)session.getAttribute("company");			//	테스트 끝나면 해당 코드들 주석
//		if(company == null) {
//			System.out.println("테스트용 임시 자동로그인");
//			IHotelService hotelService = HotelServiceImpl.getInstance();
//			company = new CompanyVo();
//			company.setComId("dj001");							//테스트용 아이디 DB에 존재하는 데이터
//			company.setComPw("123123");						//테스트계정 비밀번호
//			company = hotelService.login(company);				//로그인
//			System.out.println("dj001계정 로그인 완료");
//		}
//		req.getSession().setAttribute("company", company);
		
		
		//CompanyVo company = (CompanyVo) session.getAttribute("company");		// 실제 실행될 코드 테스트 끝나면 살리기
		if(company == null) {
			resp.sendRedirect(req.getContextPath()+"/managerLogin.do");
			return;
		}
		
		chain.doFilter(request, response);
	}

	/**
	 * @see Filter#init(FilterConfig)
	 */
	public void init(FilterConfig fConfig) throws ServletException {
		// TODO Auto-generated method stub
	}

}
