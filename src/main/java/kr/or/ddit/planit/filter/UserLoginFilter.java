package kr.or.ddit.planit.filter;

import java.io.IOException;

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
import kr.or.ddit.planit.user.service.IMainService;
import kr.or.ddit.planit.user.service.MainServiceImpl;
import kr.or.ddit.planit.vo.UserVo;

/**
 * Servlet Filter implementation class UserLoginFilter
 */
@WebFilter(urlPatterns = {"/mypage/*","/mypage.do"})
public class UserLoginFilter extends HttpFilter implements Filter {
       
    /**
     * @see HttpFilter#HttpFilter()
     */
    public UserLoginFilter() {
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
		HttpServletRequest req = (HttpServletRequest)request;
		HttpSession session = req.getSession();
		HttpServletResponse resp = (HttpServletResponse) response;
		
		UserVo user = (UserVo) session.getAttribute("userVo");
//		if(user == null) {
//			user = new UserVo();
//			String id = "test9";
//			String pw = "1234";
//			user.setUserId(id);
//			user.setUserPw(pw);
//			
//			IMainService service = MainServiceImpl.getInstance();
//			user = service.login(user);
//			session.setAttribute("userVo", user);
//		}	// 프로젝트 작업용 자동로그인 -> 기능 구현 완료 후 삭제
		
		if(user == null) {
			resp.sendRedirect(req.getContextPath()+"/LoginPage.do");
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
