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
import jakarta.servlet.http.HttpSession;
import kr.or.ddit.planit.user.service.IMainService;
import kr.or.ddit.planit.user.service.MainServiceImpl;
import kr.or.ddit.planit.vo.BannerVo;

@WebServlet("/bannerShowList.do")
public class BannerShowList extends HttpServlet{
	
	IMainService service = MainServiceImpl.getInstance();
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		List<BannerVo> bannerList = service.bannerShowList();
		
		for(BannerVo banner : bannerList) {
			System.out.println(banner.getBannerName());
		}
		
		System.out.println();
		
		Gson gson = new Gson();
		String data = gson.toJson(bannerList);
		
		resp.setContentType("application/json;charset=utf-8");
		PrintWriter out = resp.getWriter();
		out.print(data);
		out.flush();
		
	}
	
}
