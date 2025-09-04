package kr.or.ddit.planit.plan.controller;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.plan.service.IPlannerService;
import kr.or.ddit.planit.plan.service.PlannerServiceImpl;
import kr.or.ddit.planit.vo.FileVo;
import kr.or.ddit.planit.vo.PlaceVo;
import kr.or.ddit.planit.vo.RegionVo;

// 플래너에서 사용할 지역 리스트를 뽑는 클래스
@WebServlet("/list.do")
public class ListController extends HttpServlet{
	private static final long serialVersionUID = 1L;
	
	IPlannerService plannerService = PlannerServiceImpl.getInstance();
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		int regionNo = Integer.parseInt(req.getParameter("regionNo"));
		int placeType = Integer.parseInt(req.getParameter("pType"));
		int regionPno = 0;
		
		if(req.getParameter("regionPno") != null) {
			regionPno = Integer.parseInt(req.getParameter("regionPno"));
		}
		
		List<RegionVo> regions = new ArrayList<RegionVo>();
		List<PlaceVo> places = new ArrayList<PlaceVo>();
		PlaceVo place = new PlaceVo();

		ServletContext ctx = req.getServletContext();
		// 특별시를 제외한 모든 도 지역을 나타냄
		if(regionNo > 8 && regionPno == 0) {
			RegionVo result = new RegionVo();
			
			// 도지역의 번호를 부모번호 자리에 넣음
			result.setRegionPno(regionNo);
			
			// 부모지역의 번호를 담아 해당 부모번호에 해당하는 지역들을 담은 리스트 가져옴
			regions = plannerService.subRegionList(result);
			
			for(RegionVo r : regions) {
				int rNum = r.getRegionNo();
				FileVo file = plannerService.getImgPath(rNum);
				
				r.setFileInfo(file);
			}
			
			req.setAttribute("regions", regions);
			req.setAttribute("type", "region");
			ctx.getRequestDispatcher("/WEB-INF/view/plan/regions.jsp").forward(req, resp);
			
		// 시단위 지역일 경우
		} else {
			// 해당 시의 지역을 받기 위해 번호를 넣음
			place.setPlaceType(placeType);
			place.setRegionNo(regionNo);
			
			// 해당 시의 지역들을 받아옴
			places = plannerService.placeList(place);
			
			for(PlaceVo p : places) {
				int pNum = Integer.parseInt(p.getPlaceNo());
				FileVo file = plannerService.getImgPath(pNum);
				
				p.setFileInfo(file);
			}
			
			req.setAttribute("places", places);
			req.setAttribute("type", "place");
			ctx.getRequestDispatcher("/WEB-INF/view/plan/places.jsp").forward(req, resp);
		}
	}
}
