package kr.or.ddit.planit.plan.controller;

import java.io.IOException;
import java.io.PrintWriter;

import com.google.gson.Gson;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.plan.service.IPlannerService;
import kr.or.ddit.planit.plan.service.PlannerServiceImpl;
import kr.or.ddit.planit.vo.FileVo;
import kr.or.ddit.planit.vo.PlaceVo;

@WebServlet("/placeInfo.do")
public class GetPlaceInfoController extends HttpServlet{
	
	IPlannerService plannerService = PlannerServiceImpl.getInstance();
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String placeNo = req.getParameter("placeNo");
		PlaceVo place = new PlaceVo();
		place.setPlaceNo(placeNo);
		
		int placeNoInt = Integer.parseInt(placeNo);
		
		FileVo file = plannerService.getImgPath(placeNoInt);
		
		place = plannerService.getPlaceInfo(place);
		place.setFileInfo(file);
		
		Gson gson = new Gson();
		String data = gson.toJson(place);
		
		PrintWriter out = resp.getWriter();
		out.print(data);
		out.flush();
	}
	
}
