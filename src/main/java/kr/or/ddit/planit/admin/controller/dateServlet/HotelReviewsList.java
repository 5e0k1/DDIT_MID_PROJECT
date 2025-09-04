package kr.or.ddit.planit.admin.controller.dateServlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.google.gson.Gson;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.admin.service.AdminServiceImpl;
import kr.or.ddit.planit.admin.service.IAdminService;
import kr.or.ddit.planit.vo.HotelReviewVo;

@WebServlet("/admin/HotelReviewsList.do")
public class HotelReviewsList extends HttpServlet{
	
	IAdminService service = AdminServiceImpl.getInstance();
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		List<HotelReviewVo> hotelReviewList = service.HotelReviewsList();
		
		Map<String, Object> map = new HashMap<String, Object>();
		
		// 호텔리뷰리스트 맵에 추가
		map.put("hotelReviewList", hotelReviewList);
		
		
		for(int i = 0; i<hotelReviewList.size();i++) {
			// 유저이름 맵에 추가
			String userName = service.getUserName(hotelReviewList.get(i).getPaymentNo());
			// 유저아이디 맵에 추가
			String userId = service.getUserId(userName);
			// 호텔이름 맵에 추가
			String hotelName = service.getHotelName(hotelReviewList.get(i).getRoomNo());
			// 호텔이용날짜 맵에 추가
			String chkIn = service.getChkInDate(hotelReviewList.get(i).getPaymentNo());
			
			map.put("userName"+i, userName);
			map.put("userId"+i, userId);
			map.put("hotelName"+i, hotelName);
			map.put("chkInDate", chkIn);
		}
		
		Gson gson = new Gson();
		String data = gson.toJson(map);

		resp.setContentType("application/json;charset=utf-8");
		PrintWriter out = resp.getWriter();
		out.print(data);
		out.flush();
		
	}
	
}
