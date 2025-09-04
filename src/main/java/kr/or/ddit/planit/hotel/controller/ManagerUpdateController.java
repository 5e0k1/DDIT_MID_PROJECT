package kr.or.ddit.planit.hotel.controller;

import java.io.IOException;
import java.util.List;

import com.google.gson.Gson;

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
import kr.or.ddit.planit.vo.CompanyVo;
import kr.or.ddit.planit.vo.FileVo;

@MultipartConfig
@WebServlet("/manager/companyUpdate.do")
public class ManagerUpdateController extends HttpServlet{
	IHotelService service = HotelServiceImpl.getInstance();
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// 프로필 이미지 요청 (ajax)
		CompanyVo company = (CompanyVo) req.getSession().getAttribute("company");
		int fileNo = company.getComImgFileno();
		
		String imgPath = service.getImgPath(fileNo);
		req.setAttribute("imgPath", imgPath);
		req.getRequestDispatcher("/WEB-INF/view/manager/hotel/dataServlet/imgPath.jsp").forward(req, resp);
	}
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		System.out.println("정보수정 서블릿 요청 확인");
		List<FileVo> fileList = FileUploadUtil.uploadUtil(req);
		
		Part profile = req.getPart("profileImg");
		Part acc = req.getPart("accImg");
		
//		System.out.println(profile);
//		System.out.println(acc);
		String proFileName = profile.getSubmittedFileName();
		String accFileName = acc.getSubmittedFileName();
		//System.out.println(proFileName);
		//System.out.println(accFileName);
		
		
		FileVo profileImg = null;
		FileVo accImg = null;
		if(fileList.size() != 0) {
			if(proFileName!="" && accFileName!="") {
				System.out.println("파일 둘다첨부");
				profileImg = fileList.get(0);
				accImg = fileList.get(1);
			}else if(proFileName!="") {
				System.out.println("프로필만 첨부");
				profileImg = fileList.get(0);
			}else if(accFileName!="") {
				System.out.println("통장사본만 첨부");
				accImg = fileList.get(0);
			}
		}
		
		// 변경 가능한 항목 v
		// 비밀번호, 전화번호, 이메일, 은행, 계좌번호, 프로필 파일번호, 통장사본 파일번호
		CompanyVo company = RequestToVoMapper.mapRequestToVo(req, CompanyVo.class);
		if(profileImg != null) {
			company.setComImgFileno(profileImg.getFileNo());
		}
		if(accImg != null) {
			company.setComAccFileno(accImg.getFileNo());
		}
		
		// 서비스 호출
		int result = service.updateCompany(company);
		
		
		if(result >0) {
			company = service.login(company);
			req.getSession().setAttribute("company", company);
		}
		
		req.setAttribute("result", result);
		req.getRequestDispatcher("/WEB-INF/view/result/result.jsp").forward(req, resp);
	}
}
