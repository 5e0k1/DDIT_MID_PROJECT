package kr.or.ddit.planit.admin.controller.dateServlet;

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
import kr.or.ddit.planit.admin.service.AdminServiceImpl;
import kr.or.ddit.planit.admin.service.IAdminService;
import kr.or.ddit.planit.vo.InquiryVo;

@WebServlet("/admin/adminQA.do")
public class AdminQA extends HttpServlet {

	IAdminService service = AdminServiceImpl.getInstance();

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		List<InquiryVo> inVo = service.inquiryList();

		String userName = null;

		Map<String, Object> map = new HashMap<String, Object>();

		for (int i = 0; i < inVo.size(); i++) {
			if (inVo.get(i).getUserType().equals("USER"))
				userName = service.userName(inVo.get(i).getQUser());
			if (inVo.get(i).getUserType().equals("HOTEL"))
				userName = service.comName(inVo.get(i).getQUser());
			map.put("name"+(i), userName);
		}

		map.put("inVo", inVo);

		Gson gson = new Gson();
		String data = gson.toJson(map);

		resp.setContentType("application/json;charset=utf-8");
		PrintWriter out = resp.getWriter();
		out.print(data);
		out.flush();

	}

}
