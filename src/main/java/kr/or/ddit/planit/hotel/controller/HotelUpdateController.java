package kr.or.ddit.planit.hotel.controller;

import java.io.IOException;
import java.util.Collection;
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
import kr.or.ddit.planit.vo.HotelVo;

@MultipartConfig
@WebServlet("/manager/updateHotel.do")
public class HotelUpdateController extends HttpServlet{
	IHotelService service = HotelServiceImpl.getInstance();
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		List<FileVo> fileList = FileUploadUtil.uploadUtil(req);
		HotelVo hotelVo = RequestToVoMapper.mapRequestToVo(req, HotelVo.class);
		System.out.println(hotelVo);
		
		// 파일이 업로드 되었을 시에 숙소이미지, 사업자등록증 첨부파일 체크해서 테이블에 데이터 삽입
		if(fileList.size() != 0) {
			Part imgPart = req.getPart("images");
			Part bizPart = req.getPart("bizFile");
			
			if(imgPart.getSubmittedFileName()!="" && bizPart.getSubmittedFileName()!="") {
//				System.out.println("둘다 업로드");
				// 기존에 테이블에 등록된 숙소 사진을 삭제
				service.deleteHotelImgs(hotelVo);
				
				for(int i =0; i<fileList.size()-1; i++) {
					int fileNo = fileList.get(i).getFileNo();
					// 숙소 사진을 등록
					updateImgs(hotelVo, fileNo);
				}
				// 기존에 등록된 등록증 파일 삭제
				service.deleteHotelBRFile(hotelVo);
				// 등록증 등록
				updateBRFile(hotelVo, fileList.get(fileList.size()-1).getFileNo());
				
			}else if(imgPart.getSubmittedFileName()=="") {
//				System.out.println("등록증만 업로드");
				// 기존에 등록된 등록증파일 삭제
				service.deleteHotelBRFile(hotelVo);
				// 등록증 등록
				updateBRFile(hotelVo, fileList.get(fileList.size()-1).getFileNo());
				
			}else if(bizPart.getSubmittedFileName()=="") {
//				System.out.println("이미지만 업로드");
				// 기존에 등록된 숙소 사진 삭제
				service.deleteHotelImgs(hotelVo);
				// 사진등록(반복문)
				for(int i =0; i<fileList.size();i++) {
					int fileNo = fileList.get(i).getFileNo();
					updateImgs(hotelVo, fileNo);
				}
			}
		}
		// 업데이트
		int result = service.updateHotel(hotelVo);
		
		req.setAttribute("result", result);
		req.getRequestDispatcher("/WEB-INF/view/result/result.jsp").forward(req, resp);
	}
	

	private int updateImgs(HotelVo hotelVo, int fileNo) {
		int hotelNo = hotelVo.getHotelNo();
		Map<String, Object> map = new HashMap<String, Object>();
		map.put("hotelNo", hotelNo);
		map.put("fileNo", fileNo);

		return	service.insertHotelImg(map);
	}
	private int updateBRFile(HotelVo hotelVo, int fileNo) {
		int hotelNo = hotelVo.getHotelNo();
		Map<String, Object> map = new HashMap<String, Object>();
		map.put("hotelNo", hotelNo);
		map.put("fileNo", fileNo);
		
		return service.insertBsFile(map);
	}
	
	
}