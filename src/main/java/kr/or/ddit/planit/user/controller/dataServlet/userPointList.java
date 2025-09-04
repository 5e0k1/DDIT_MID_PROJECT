package kr.or.ddit.planit.user.controller.dataServlet;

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
import kr.or.ddit.planit.user.service.IMainService;
import kr.or.ddit.planit.user.service.MainServiceImpl;
import kr.or.ddit.planit.vo.PointVo;
import kr.or.ddit.planit.vo.UserVo;

@WebServlet("/userPointList.do")
public class userPointList extends HttpServlet{
		
		IMainService service = MainServiceImpl.getInstance();
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		UserVo userVo = (UserVo)req.getSession().getAttribute("userVo");
		int userNo = userVo.getUserNo();
		
		
		
		int chargePoint = service.chargeHistory(userNo);
		int useHistory = service.useHistory(userNo);
		List<PointVo> pvo = service.userPointList(userNo);
		List<PointVo> pvo2 = service.userPointUse(userNo);
		
		Map<String, Object> map = new HashMap<String, Object>();
		
		map.put("pvo", pvo);
		map.put("pvo2", pvo2);
		map.put("chargePoint", chargePoint);
		map.put("useHistory", useHistory);
		
		for(PointVo vo : pvo) {
			System.out.println(vo.getUserNo());
		}
		
		Gson gson = new Gson();
		String data = gson.toJson(map);
		resp.setContentType("application/json;charset=utf-8");
		PrintWriter out = resp.getWriter();
		out.print(data);
		out.flush();
	}
	
}
