package kr.or.ddit.planit.admin.controller;

import java.io.BufferedReader;
import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.google.gson.Gson;
import com.google.gson.reflect.TypeToken;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.admin.service.AdminServiceImpl;
import kr.or.ddit.planit.admin.service.IAdminService;

@WebServlet("/admin/saveBannerOrder.do")
public class SaveBannerOrder extends HttpServlet{
	
	IAdminService service = AdminServiceImpl.getInstance();
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		BufferedReader reader = req.getReader();
		StringBuilder sb = new StringBuilder();
		String line;

		while ((line = reader.readLine()) != null) {
		    sb.append(line);
		}

		String jsonData = sb.toString();
		
		System.out.println(jsonData);
		
		
		Gson gson = new Gson();
		
		List<Map<String, Object>> bannerList = gson.fromJson(jsonData, new TypeToken<List<Map<String, Object>>>(){}.getType());
		
		
		String name = null;
		int order = 0;
		int type = 0;
		
		if(bannerList.get(0).get("type").equals("이벤트")) type = 1;
		if(bannerList.get(0).get("type").equals("장소정보")) type = 2;
		service.bannerReset(type);
		
		Map<String, Object> map = new HashMap<String, Object>();
			
		for(Map<String, Object> banner : bannerList) {
			System.out.println(banner.get("name"));
			System.out.println(banner.get("type"));
			System.out.println(banner.get("order"));
			
			name = (String) banner.get("name");
			order = ((Double) banner.get("order")).intValue();
			map.put("name", name);
			map.put("order", order);
			service.saveBannerOrder(map);
		}
		
	}
	
}
