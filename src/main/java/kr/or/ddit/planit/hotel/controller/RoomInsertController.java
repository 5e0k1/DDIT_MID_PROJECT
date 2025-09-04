package kr.or.ddit.planit.hotel.controller;

import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.hotel.service.HotelServiceImpl;
import kr.or.ddit.planit.hotel.service.IHotelService;
import kr.or.ddit.planit.util.file.FileUploadUtil;
import kr.or.ddit.planit.util.mybatis.RequestToVoMapper;
import kr.or.ddit.planit.vo.FileVo;
import kr.or.ddit.planit.vo.RoomVo;

@MultipartConfig
@WebServlet("/manager/insertRoom.do")
public class RoomInsertController extends HttpServlet{
	IHotelService service = HotelServiceImpl.getInstance();
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		List<Integer> checkList = new ArrayList<Integer>();
		int result = 1;
		
		RoomVo roomVo = RequestToVoMapper.mapRequestToVo(req, RoomVo.class);
		System.out.println(roomVo);
		// 객실번호 받아오기
		int roomNo = service.selectMaxRoomNo(roomVo.getHotelNo());
		// 객실번호 vo에 넣기
		roomVo.setRoomNo(roomNo);
		// 객실정보 삽입
		int res = service.insertRoom(roomVo);
		checkList.add(res);
		
		// 파일테이블에 삽입, 이미지 서버에 다운로드
		List<FileVo> roomImgList = FileUploadUtil.uploadUtil(req);
		// 이미지 번호들 받아와서 객실번호랑 함께 반복문으로 ROOM_FILE 테이블에 정보 삽입
		for(FileVo f : roomImgList) {
			Map<String, Object> map = new HashMap<String, Object>();
			map.put("fileNo", f.getFileNo());
			map.put("roomNo", roomNo);
			int pass = service.insertRoomImg(map);
			checkList.add(pass);
		}
		
		// 데이터 삽입 전부 정상인지 체크
		for(int p : checkList) {
			if(p<=0) result=0;
		}
		
		req.setAttribute("result", result);
		req.getRequestDispatcher("/WEB-INF/view/result/result.jsp").forward(req, resp);
		
	}
}
