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
import kr.or.ddit.planit.hotel.service.HotelServiceImpl;
import kr.or.ddit.planit.hotel.service.IHotelService;
import kr.or.ddit.planit.vo.CompanyVo;

import java.io.IOException;

/**
 * Servlet Filter implementation class AdminLoginFilter
 */
@WebFilter(urlPatterns = "/admin/*")
public class AdminLoginFilter extends HttpFilter implements Filter {
       
    /**
     * @see HttpFilter#HttpFilter()
     */
    public AdminLoginFilter() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see Filter#destroy()
	 */
	public void destroy() {
		// TODO Auto-generated method stub
	}

	/**
	 * @see Filter#doFilter(ServletRequest, ServletResponse, FilterChain)
	 */
	public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) throws IOException, ServletException {
		HttpServletRequest req = (HttpServletRequest) request;
		HttpServletResponse resp = (HttpServletResponse) response;
//		if(req.getSession().getAttribute("adminVo") == null) {
//			System.out.println("로그인 기록 없음, 테스트용 자동로그인");
//			request.getRequestDispatcher("/AdminLogin.do").forward(request, response);
//			return;
//			String id ="admin00";
//			String pw ="admin123";
//			IHotelService service = HotelServiceImpl.getInstance();
//			CompanyVo vo = new CompanyVo();
//			vo.setComId(id);
//			vo.setComPw(pw);
//			CompanyVo avo = service.adminLogin(vo);
//			req.getSession().setAttribute("adminVo", avo);
//			System.out.println("자동로그인 완료");
//		}
		if(req.getSession().getAttribute("adminVo") == null) {
			resp.sendRedirect(req.getContextPath()+"/AdminLogin.do");
			return;
		}
		chain.doFilter(request, response);
	}

	/**
	 * @see Filter#init(FilterConfig)
	 */
	public void init(FilterConfig fConfig) throws ServletException {
	}

}
