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
import kr.or.ddit.planit.vo.FileVo;
import kr.or.ddit.planit.vo.RoomVo;

@WebServlet("/manager/selectRoomDetail.do")
public class RoomDetailServlet extends HttpServlet{
	IHotelService service = HotelServiceImpl.getInstance();
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String roomNoStr = req.getParameter("roomNo");
		int roomNo = Integer.parseInt(roomNoStr);
		
		RoomVo roomVo = new RoomVo();
		roomVo.setRoomNo(roomNo);
		// 객실 번호 파라미터로 상세 정보 불러오기
		roomVo = service.selectRoomDetail(roomVo);
		
		// 객실 번호 파라미터로 객실 사진들 불러오기
		List<FileVo> roomImgs = service.selectRoomImgs(roomVo);
		roomVo.setRoomFiles(roomImgs);
		
		Gson gson = new Gson();
		String data= gson.toJson(roomVo);
		
		PrintWriter out = resp.getWriter();
		out.print(data);
		out.flush();
	}
}
