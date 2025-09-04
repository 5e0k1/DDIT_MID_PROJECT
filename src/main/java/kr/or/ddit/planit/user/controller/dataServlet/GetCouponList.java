package kr.or.ddit.planit.user.controller.dataServlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

import com.google.gson.Gson;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.user.service.IMainService;
import kr.or.ddit.planit.user.service.MainServiceImpl;
import kr.or.ddit.planit.vo.CouponVo;
import kr.or.ddit.planit.vo.UserCouponVo;
import kr.or.ddit.planit.vo.UserVo;

@WebServlet("/mypage/getCouponList.do")
public class GetCouponList extends HttpServlet{
	IMainService service = MainServiceImpl.getInstance();
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		UserVo user = (UserVo) req.getSession().getAttribute("userVo");
		
		List<UserCouponVo> couponList = service.getCouponList(user);
		
		if(couponList.size()>0) {
			for(int i=0; i<couponList.size(); i++) {
				UserCouponVo vo = couponList.get(i);
				CouponVo couponInfo =  service.selectCouponInfo(vo);
				String couponImg = service.getCouponImg(couponInfo.getCouponNo());
				couponInfo.setFileSaveName(couponImg);
				
				vo.setCouponVo(couponInfo);
			}
		}
		
		Gson gson = new Gson();
		String data = gson.toJson(couponList);
		
	    PrintWriter out = resp.getWriter();
	    out.print(data);
	    out.flush();
		
	}
}
