package kr.or.ddit.planit.admin.controller.dateServlet;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.admin.service.AdminServiceImpl;
import kr.or.ddit.planit.admin.service.IAdminService;
import kr.or.ddit.planit.util.file.FileUploadUtil;
import kr.or.ddit.planit.vo.BannerVo;
import kr.or.ddit.planit.vo.FileVo;

@MultipartConfig
@WebServlet("/admin/insertBanner.do")
public class InsertBanner extends HttpServlet {
	
	IAdminService service = AdminServiceImpl.getInstance();
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		List<FileVo> fileList = FileUploadUtil.uploadUtil(req);
		
		String saveName = fileList.get(0).getFileSaveName();
		
		String bannerName = req.getParameter("bannerName");
		String type = req.getParameter("bannerType");
		
		int bannerType = 0;
		if(type.equals("이벤트")) {
			bannerType = 1;
		}
		if(type.equals("장소정보")) {
			bannerType = 2;
		}
		
		BannerVo bannerVo = new BannerVo();
		bannerVo.setBannerName(bannerName);
		bannerVo.setBannerType(bannerType);
		bannerVo.setBannerUrl(saveName);
		
		service.insertBanner(bannerVo);
		
	}

}
