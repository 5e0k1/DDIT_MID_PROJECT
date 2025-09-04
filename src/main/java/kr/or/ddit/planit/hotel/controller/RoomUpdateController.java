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
import jakarta.servlet.http.Part;
import kr.or.ddit.planit.hotel.service.HotelServiceImpl;
import kr.or.ddit.planit.hotel.service.IHotelService;
import kr.or.ddit.planit.util.file.FileUploadUtil;
import kr.or.ddit.planit.util.mybatis.RequestToVoMapper;
import kr.or.ddit.planit.vo.FileVo;
import kr.or.ddit.planit.vo.RoomVo;

@MultipartConfig
@WebServlet("/manager/updateRoom.do")
public class RoomUpdateController extends HttpServlet{
	IHotelService service = HotelServiceImpl.getInstance();
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		RoomVo roomVo = RequestToVoMapper.mapRequestToVo(req, RoomVo.class);
		List<Integer> checkList = new ArrayList<Integer>();	// 전체 정상 동작 확인용도
		
		// 파일 업로드 했는지 체크하고 업로드 했으면 파일 삽입
		Part fileCheck = req.getPart("roomImgs");
		List<FileVo> roomImgs = null;
		
		if(fileCheck.getSubmittedFileName() != "" && fileCheck.getSubmittedFileName() != null) {
			roomImgs = FileUploadUtil.uploadUtil(req);
		}
		
		// 새로 등록된 이미지를 위해 기존에 등록된 이미지데이터 삭제하고 새로 삽입
		if(roomImgs!=null) {
			// 삭제
			service.deleteRoomImgs(roomVo);
			for(FileVo file : roomImgs) {
				// 등록
				Map<String, Object> param = new HashMap<String, Object>();
				
				int fileNo = file.getFileNo();
				int roomNo = roomVo.getRoomNo();
				param.put("fileNo", fileNo);
				param.put("roomNo", roomNo);
				
				int res = service.insertRoomImg(param);
				checkList.add(res);
			}
		}
		int result = service.updateRoom(roomVo);
		
		if(checkList.size() > 0) {
			for(int i=0; i<checkList.size(); i++) {
				if(checkList.get(i)<=0) result =0;
			}
		}
		
		req.setAttribute("result", result);
		req.getRequestDispatcher("/WEB-INF/view/result/result.jsp").forward(req, resp);
	}
}
