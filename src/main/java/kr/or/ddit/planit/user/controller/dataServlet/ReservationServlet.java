package kr.or.ddit.planit.user.controller.dataServlet;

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
import kr.or.ddit.planit.user.service.IMainService;
import kr.or.ddit.planit.user.service.MainServiceImpl;
import kr.or.ddit.planit.vo.FileVo;
import kr.or.ddit.planit.vo.HotelVo;
import kr.or.ddit.planit.vo.ReserveDetailVo;
import kr.or.ddit.planit.vo.RoomVo;
import kr.or.ddit.planit.vo.UserVo;

@WebServlet("/mypage/reservationCart.do")
public class ReservationServlet extends HttpServlet{
	IMainService mService = MainServiceImpl.getInstance();
	IHotelService hService = HotelServiceImpl.getInstance();
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// 로그인된 세션에서 정보 가져오기
		UserVo user = (UserVo) req.getSession().getAttribute("userVo");
		
		// 장바구니 가져오기
		List<ReserveDetailVo> cartList = mService.selectCart(user);

		// 예약완료 가져오기
		List<ReserveDetailVo> reserveList = mService.selectReservation(user);

		
		System.out.println("장바구니 조회 호출됨 - UserNo: " + user.getUserNo());
		System.out.println("조회된 cartList size: " + cartList.size());
		
		// 장바구니에 담긴 객실정보로 호텔정보 불러오기
		if(cartList.size()>0) {
			for(int i=0; i<cartList.size(); i++) {
				ReserveDetailVo cart = cartList.get(i);
				
				int roomNo = cart.getRoomNo();
				// 객실 정보 불러오기
				RoomVo roomVo = mService.selectRoomByNo(roomNo);
				
				// 호텔 정보와 호텔대표사진 불러오기
				HotelVo hotelVo = mService.selectHotelByRoomNo(roomVo);
				FileVo file = hService.selectHotelIMG(hotelVo);
				hotelVo.setPicUrl(file);
				
				// 객실 사진들 불러오기
				List<FileVo> roomImgs = hService.selectRoomImgs(roomVo);
				
				// 주섬주섬
				cart.setRoomVo(roomVo);
				cart.setHotelVo(hotelVo);
				cart.setRoomImgs(roomImgs);
			}
		}
		
		// 예약완료된 객실정보로 호텔정보 불러오기
		if(reserveList.size()>0) {
			for(int i=0; i<reserveList.size(); i++) {
				ReserveDetailVo reserve = reserveList.get(i);
				int roomNo = reserve.getRoomNo();
				// 객실 정보 불러오기
				RoomVo roomVo = mService.selectRoomByNo(roomNo);
				
				// 호텔 정보와 호텔대표사진 불러오기
				HotelVo hotelVo = mService.selectHotelByRoomNo(roomVo);
				FileVo file = hService.selectHotelIMG(hotelVo);
				hotelVo.setPicUrl(file);
				
				// 객실 사진들 불러오기
				List<FileVo> roomImgs = hService.selectRoomImgs(roomVo);

				// 주섬주섬
				reserve.setRoomVo(roomVo);
				reserve.setHotelVo(hotelVo);
				reserve.setRoomImgs(roomImgs);
			}
		}
		
		
		Map<String, Object> map = new HashMap<String, Object>();
		map.put("cartList", cartList);
		map.put("reserveList", reserveList);
		
		Gson gson = new Gson();
		String data = gson.toJson(map);
		
		PrintWriter out = resp.getWriter();
		out.print(data);
		out.flush();
		
	}
}
