package kr.or.ddit.planit.plan.controller;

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
import kr.or.ddit.planit.hotel.service.HotelServiceImpl;
import kr.or.ddit.planit.hotel.service.IHotelService;
import kr.or.ddit.planit.plan.service.IPlannerService;
import kr.or.ddit.planit.plan.service.PlannerServiceImpl;
import kr.or.ddit.planit.vo.FileVo;
import kr.or.ddit.planit.vo.HotelReviewVo;
import kr.or.ddit.planit.vo.HotelVo;
import kr.or.ddit.planit.vo.RoomVo;

@WebServlet("/hotelInfo.do")
public class HotelInfoController extends HttpServlet{
	
	IPlannerService plannerService = PlannerServiceImpl.getInstance();
	IHotelService hotelService = HotelServiceImpl.getInstance();
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String placeNo = req.getParameter("placeNo");
		
		System.out.println(placeNo);								// 파라미터로 받은 호텔번호

		Map<String, Object> map = new HashMap<String, Object>();
		
		HotelVo hotel = plannerService.getHotelInfo(placeNo);		// 호텔번호 불러온거 체크
		int hotelNo = hotel.getHotelNo();
		System.out.println(hotelNo);
		
		List<RoomVo> roomlist = plannerService.getRoomsInfo(hotelNo);
		System.out.println(roomlist);								// 여기 한번씩 null뜨는데 왜인지 체크
		
		List<List<HotelReviewVo>> reviews = new ArrayList<List<HotelReviewVo>>();
		List<FileVo> imgList = hotelService.selectHotelImgs(hotel);
		
		for(RoomVo room : roomlist) {
			List<HotelReviewVo> reviewlist = plannerService.getHotelReview(room.getRoomNo());
			List<FileVo> filelist = hotelService.selectRoomImgs(room);
			room.setRoomFiles(filelist);
			if (reviewlist == null) reviewlist = new ArrayList<>(); // ← null 방지
			reviews.add(reviewlist);
		}
		
		map.put("hotel", hotel);
		map.put("roomlist", roomlist);
		map.put("imgList", imgList);
		map.put("reviews", reviews);
		
		Gson gson = new Gson();
		String result = gson.toJson(map);
		
		PrintWriter out = resp.getWriter();
		out.print(result);
		out.flush();
	}
	
}
