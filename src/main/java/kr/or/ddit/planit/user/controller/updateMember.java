package kr.or.ddit.planit.user.controller;

import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.apache.commons.fileupload.FileUpload;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.or.ddit.planit.user.service.IMainService;
import kr.or.ddit.planit.user.service.MainServiceImpl;
import kr.or.ddit.planit.util.file.FileUploadUtil;
import kr.or.ddit.planit.vo.FileVo;
import kr.or.ddit.planit.vo.UserVo;

@MultipartConfig
@WebServlet("/updateMember.do")
public class updateMember extends HttpServlet {

	IMainService service = MainServiceImpl.getInstance();

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		List<FileVo> fileList = FileUploadUtil.uploadUtil(req);

		String pw = req.getParameter("password");
		System.out.println("pw == " + pw);
		String email = req.getParameter("email");
		System.out.println("mail == " + email);
		String phone = req.getParameter("phone");
		System.out.println("phone == " + phone);
		String id = req.getParameter("id");
		System.out.println("id == " + id);

		if (phone.length() == 11) {
			phone = phone.replaceFirst("(\\d{3})(\\d{4})(\\d{4})", "$1-$2-$3");
		}
		UserVo vo = new UserVo();

		vo.setUserId(id);
		vo.setUserPw(pw);
		vo.setUserMail(email);
		vo.setUserPhone(phone);

		int sucs = service.updateMember(vo);

		UserVo resVo = service.idCheck(vo);
		Map<String, Object> map = new HashMap<String, Object>();
		
		String saveName = "";
		if(fileList.size()>0) {
			saveName = fileList.get(0).getFileSaveName();
			map.put("saveName", saveName);
			map.put("userNo", resVo.getUserNo());
		}

		service.profileInsert(map);
		
		HttpSession session = req.getSession();
		session.setAttribute("fileSaveName", saveName);
		session.setAttribute("userVo", resVo);

		resp.sendRedirect("/PlanIt/mypage.do");
	}

}
