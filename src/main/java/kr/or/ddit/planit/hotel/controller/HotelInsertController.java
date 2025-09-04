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
import kr.or.ddit.planit.vo.HotelVo;

@MultipartConfig
@WebServlet("/manager/hotelInsert.do")
public class HotelInsertController extends HttpServlet{
	IHotelService service = HotelServiceImpl.getInstance();
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		int hotelNo = service.selectMaxHotelNo();	// 호텔 등록할 번호 생성
		HotelVo hotelVo = RequestToVoMapper.mapRequestToVo(req, HotelVo.class);
		hotelVo.setHotelNo(hotelNo);
		int result = service.insertHotel(hotelVo);	// 호텔정보 삽입 -> 부모키 제공을 위함
		
		List<FileVo> fileList = FileUploadUtil.uploadUtil(req);	// 파일 서버에 업로드
		FileVo businessFile = fileList.get(fileList.size()-1);	// 사업자등록증 파일따로 분리
		Map<String, Object> busiParam = new HashMap<String, Object>();
		busiParam.put("fileNo", businessFile.getFileNo());
		busiParam.put("hotelNo", hotelNo);
		// 등록하기
		service.insertBsFile(busiParam);
		
		for(int i=0; i<fileList.size()-1;i++) {	// 반복문안에서 이미지파일테이블에 등록
			Map<String, Object> param = new HashMap<String, Object>();
			System.out.println("fileNo : "+fileList.get(i).getFileNo());
			param.put("fileNo", fileList.get(i).getFileNo());
			param.put("hotelNo", hotelNo);
			// 등록하기
			service.insertHotelImg(param);
		}
			
		
		req.setAttribute("result", result);
		req.getRequestDispatcher("/WEB-INF/view/result/result.jsp").forward(req, resp);
		
	}
}
