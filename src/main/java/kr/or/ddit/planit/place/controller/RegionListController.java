package kr.or.ddit.planit.place.controller;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.place.service.IRegionService;
import kr.or.ddit.planit.place.service.RegionServiceImpl;
import kr.or.ddit.planit.vo.RegionVo;

//Topbar에서 사용하는 지역 출력 서블릿
@WebServlet("/regionList.do")
public class RegionListController extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	IRegionService regionService = RegionServiceImpl.getInstance();
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		List<RegionVo> regions = regionService.regionList();
		
		req.setAttribute("regions", regions);
		req.getRequestDispatcher("/WEB-INF/view/plan/regions.jsp").forward(req, resp);
	}
	
	
}
