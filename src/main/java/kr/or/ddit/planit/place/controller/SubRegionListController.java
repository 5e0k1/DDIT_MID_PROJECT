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

//Topbar에서 사용하는 여행지 출력 서블릿
@WebServlet("/subRegionList.do")
public class SubRegionListController extends HttpServlet {
	private static final long serialVersionUID = 1L;
	
	IRegionService regionService = RegionServiceImpl.getInstance();
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		int pno= Integer.parseInt(request.getParameter("regionPno"));
		
		RegionVo region = new RegionVo();
		region.setRegionPno(pno);
		
		List<RegionVo> list = regionService.subRegionList(region);
		
		request.setAttribute("regions", list);
		request.getRequestDispatcher("/WEB-INF/view/plan/regions.jsp").forward(request, response);
	}

}
