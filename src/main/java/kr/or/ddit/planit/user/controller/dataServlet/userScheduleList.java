package kr.or.ddit.planit.user.controller.dataServlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.google.gson.Gson;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.user.service.IMainService;
import kr.or.ddit.planit.user.service.MainServiceImpl;
import kr.or.ddit.planit.vo.FileVo;
import kr.or.ddit.planit.vo.PlanDetailVo;
import kr.or.ddit.planit.vo.PlanVo;

@WebServlet("/userScheduleList.do")
public class userScheduleList extends HttpServlet{
		
	IMainService service = MainServiceImpl.getInstance();
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		int userNo = Integer.parseInt(req.getParameter("userNo"));
		
		List<PlanVo> planList = service.regionNo(userNo);
		
		List<FileVo> filelist = new ArrayList<FileVo>();
		
		for(PlanVo regionNo : planList) {
			// 일정의 여행지번호로 여행지사진 가져오기
			FileVo file = service.fileSaveName(regionNo);
			filelist.add(file);
		}
		
		for(PlanVo p : planList) {
			// 일정에 일정상세리스트 담기 , 일정의 지역번호로 지역명 가져오기
			List<PlanDetailVo> planDetailList = service.getPlanDetailList(p.getPlanNo());
			String regionName = service.getRegionName(p.getRegionNo());
			p.setPlanDetailList(planDetailList);
			p.setRegionName(regionName);
		}
		
		Map<String, Object> map = new HashMap<String, Object>();
		map.put("fileList", filelist);
		map.put("planList", planList);
		
		Gson gson = new Gson();
		String data = gson.toJson(map);
		resp.setContentType("application/json;charset=utf-8");
		PrintWriter out = resp.getWriter();
		out.print(data);
		out.flush();
		
	}
	
}
