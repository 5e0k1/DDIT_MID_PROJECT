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
import kr.or.ddit.planit.vo.CompanyVo;
import kr.or.ddit.planit.vo.FileVo;
import kr.or.ddit.planit.vo.HotelVo;

/**
 *  설명 : 숙소 계정 로그인 이후 보유중인 숙소 정보를 불러오기 위함
 *  		계정 정보 세션에서 꺼내오는거라 파라미터 없이 요청하면 됨
 *  --개정이력--
 *	/	날짜		/	담당자	/	내용
 *	/2025-04-26	/	김석원	/	객실관리를 위해 데이터전송 서블릿 생성
 *	/2025-04-27	/	김석원	/	숙소관리를 위해 관련파일들 수정- 대표사진url 불러오기 (Vo, 매퍼, Dao, Service)			
 */
@WebServlet("/manager/findMyHotel.do")
public class FindMyHotelForRoom extends HttpServlet{
	IHotelService service = HotelServiceImpl.getInstance();
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		CompanyVo company = (CompanyVo) req.getSession().getAttribute("company");
		
		int comNo = company.getComNo();
		List<HotelVo> hotelList = service.selectMyHotel(comNo);
		
		for(int i=0; i<hotelList.size();i++) {
			// 파일 연결테이블에서 최솟값 찾고 해당 하는 저장이름을 불러오기
			// - 제공해야할 파라미터 숙소번호를 가지고있는 HotelVo
			HotelVo hotelVo = hotelList.get(i);
			// 각 호텔에 url 넣어주기
			FileVo file = service.selectHotelIMG(hotelVo);
			hotelVo.setPicUrl(file);
			//System.out.println(hotelVo.getPicUrl());		파일Vo 가져오고 테스트
		}
		System.out.println(hotelList.get(0).getPicUrl());
		
		Gson gson = new Gson();
		String data= gson.toJson(hotelList);
		
		resp.setContentType("application/json;charset=utf-8");
		PrintWriter out = resp.getWriter();
		out.print(data);
		out.flush();
	}
}
