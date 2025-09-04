package kr.or.ddit.planit.admin.controller;

import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.admin.service.AdminServiceImpl;
import kr.or.ddit.planit.admin.service.IAdminService;
import kr.or.ddit.planit.util.file.FileUploadUtil;
import kr.or.ddit.planit.vo.FileVo;

@MultipartConfig
@WebServlet("/admin/insertCoupon.do")
public class InsertCoupon extends HttpServlet {
	
	IAdminService service = AdminServiceImpl.getInstance();
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		List<FileVo> fileList = FileUploadUtil.uploadUtil(req);
		
		String fileSaveName = fileList.get(0).getFileSaveName();
		
		String couponName = req.getParameter("couponName");
		int discountAmount = Integer.parseInt(req.getParameter("discountAmount")) ;
		int minOrderAmount = Integer.parseInt(req.getParameter("minOrderAmount")) ;
		int maxDiscountAmount = Integer.parseInt(req.getParameter("maxDiscountAmount")) ;
		int couponCnt = Integer.parseInt(req.getParameter("couponCnt")) ;
		String startDate = req.getParameter("startDate");
		String endDate = req.getParameter("endDate");
		int discountType = Integer.parseInt(req.getParameter("discountType"));
		
		Map<String, Object> map = new HashMap<String, Object>();
		
		map.put("couponName", couponName);
		map.put("discountAmount", discountAmount);
		map.put("minOrderAmount", minOrderAmount);
		map.put("maxDiscountAmount", maxDiscountAmount);
		map.put("couponCnt", couponCnt);
		map.put("startDate", startDate);
		map.put("endDate", endDate);
		map.put("discountType", discountType);
		
		service.insertCoupon(map);
		
		System.out.println(fileSaveName);
		System.out.println(couponName);
		
		Map<String, Object> map2 = new HashMap<String, Object>();
		map2.put("fileSaveName", fileSaveName);
		map2.put("couponName", couponName);
		
		
		service.insertCouponImg(map2);			
		
		
		
		
		
		
		



	}

}
