package kr.or.ddit.planit.hotel.controller.dataServlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

import com.google.gson.Gson;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.hotel.service.HotelServiceImpl;
import kr.or.ddit.planit.hotel.service.IHotelService;
import kr.or.ddit.planit.vo.PlaceVo;

@WebServlet("/manager/locationSearch.do")
public class HotelSearchPlace extends HttpServlet{
	IHotelService service = HotelServiceImpl.getInstance();
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String keyword = req.getParameter("keyword");
		System.out.println("keyword : "+keyword); 			// 요청 데이터 확인 후 주석처리
		
		List<PlaceVo> placeList = service.selectPlaceList(keyword);
		
		Gson gson = new Gson();
		String data = gson.toJson(placeList);
		
		PrintWriter out = resp.getWriter();
		out.print(data);
	}
}
