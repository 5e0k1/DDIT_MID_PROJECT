package kr.or.ddit.planit.hotel.controller.dataServlet;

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
import kr.or.ddit.planit.hotel.service.HotelServiceImpl;
import kr.or.ddit.planit.hotel.service.IHotelService;
import kr.or.ddit.planit.vo.FileVo;
import kr.or.ddit.planit.vo.RoomVo;

@WebServlet("/manager/selectRoom.do")
public class RoomServlet extends HttpServlet{
	IHotelService service = HotelServiceImpl.getInstance();
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String hotelNoStr = req.getParameter("hotelNo");
		int hotelNo = Integer.parseInt(hotelNoStr);
		String sortValue = req.getParameter("sortValue");
		
		System.out.println("파라미터 확인");
		System.out.println("hotelNoStr : "+hotelNoStr);
		System.out.println("sortValue : "+sortValue);
		Map<String, Object> map = new HashMap<String, Object>();
		map.put("hotelNo", hotelNo);
		map.put("sortValue", sortValue);
		
		List<RoomVo> roomList = service.selectRooms(map);
		if(roomList.size()>0) {
			for(int i=0; i<roomList.size();i++) {
				RoomVo room = roomList.get(i);
				List<FileVo> files = service.selectRoomImgs(room);
				room.setRoomFiles(files);
			}
		}
		
		Gson gson = new Gson();
		String data = gson.toJson(roomList);
		
		PrintWriter out = resp.getWriter();
		out.print(data);
		out.flush();
	}
}
