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
import kr.or.ddit.planit.vo.HotelVo;

@WebServlet("/manager/hotelDetail.do")
public class HotelDetailServlet extends HttpServlet{
	IHotelService service = HotelServiceImpl.getInstance();
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// 요청에서 호텔번호 받기
		String hotelNoStr = req.getParameter("hotelNo");
		int hotelNo = Integer.parseInt(hotelNoStr);
		HotelVo vo = new HotelVo();
		vo.setHotelNo(hotelNo);
		
		// 호텔 상세정보 불러오기
		HotelVo hotelVo = service.selectHotelDetail(vo);
		
		// 받은 호텔 번호로 호텔_파일 테이블 검색해서 파일 번호 찾기 -> 조인문으로 한번에 만들기
		List<FileVo> hotelImgs = service.selectHotelImgs(hotelVo);

		// 찾은 파일번호 FileVo 로 받아서 요청온곳으로 돌려주기 json 데이터
		hotelVo.setHotelfiles(hotelImgs);
		
		
		Gson gson = new Gson();
		String data = gson.toJson(hotelVo);
		
		PrintWriter out = resp.getWriter();
		out.print(data);
		out.flush();
	}
}
