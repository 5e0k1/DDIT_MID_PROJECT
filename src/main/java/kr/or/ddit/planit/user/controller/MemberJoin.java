package kr.or.ddit.planit.user.controller;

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
import kr.or.ddit.planit.user.service.IMainService;
import kr.or.ddit.planit.user.service.MainServiceImpl;
import kr.or.ddit.planit.util.file.FileUploadUtil;
import kr.or.ddit.planit.vo.FileVo;
import kr.or.ddit.planit.vo.UserVo;

@MultipartConfig
@WebServlet("/memberJoin.do")
public class MemberJoin extends HttpServlet {
	
	IMainService service = MainServiceImpl.getInstance();
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
	
		req.getRequestDispatcher("/WEB-INF/view/board/memberJoin.jsp").forward(req, resp);

	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		List<FileVo> fileList =  FileUploadUtil.uploadUtil(req);
		
		
		
		String id = req.getParameter("joinId");
		String pw = req.getParameter("joinPw");
		String name = req.getParameter("joinName");
		String mail = req.getParameter("joinMail");
		String phone = req.getParameter("joinPhone");
		String birth = req.getParameter("birth"); // 예: "000127"
		String maleParam = req.getParameter("male"); // 예: "1234567" (뒷자리 전체)

		// 생년월일 처리
		int year = Integer.parseInt(birth.substring(0, 2));
		int month = Integer.parseInt(birth.substring(2, 4));
		int day = Integer.parseInt(birth.substring(4, 6));

		// 성별코드 파악 (뒷자리 첫 글자)
		char genderCode = maleParam.charAt(0);

		if (genderCode == '3' || genderCode == '4') {
		    year += 2000;
		} else if (genderCode == '1' || genderCode == '2') {
		    year += 1900;
		} else {
		    throw new IllegalArgumentException("유효하지 않은 성별 코드입니다.");
		}

		String formattedBirth = String.format("%04d/%02d/%02d", year, month, day);

		// 성별 구분
		String gender;
		if (genderCode == '1' || genderCode == '3') {
		    gender = "MALE";
		} else if (genderCode == '2' || genderCode == '4') {
		    gender = "FEMALE";
		} else {
		    gender = "기타";
		}

		System.out.println("생년월일: " + formattedBirth);
		System.out.println("성별: " + gender);
		
		UserVo uvo = new UserVo();
		
        if (phone.length() == 11) {
             phone = phone.replaceFirst("(\\d{3})(\\d{4})(\\d{4})", "$1-$2-$3");
        }
		
        
		uvo.setUserId(id);
		uvo.setUserPw(pw);
		uvo.setUserName(name);
		uvo.setUserMail(mail);
		uvo.setUserPhone(phone);
		uvo.setUserBirdate(formattedBirth);
		uvo.setUserGender(gender);
		
		int result = service.insertUser(uvo);
		UserVo uVo = service.idCheck(uvo);
		
		if(fileList.size()!=0) {
		String saveName=fileList.get(0).getFileSaveName();
		int userNo = uVo.getUserNo();
		
		Map<String, Object> map = new HashMap<String, Object>();
		
		map.put("saveName", saveName);
		map.put("userNo", userNo);
		
		service.profileInsert(map);
		}
		req.setAttribute("result", result);
		
		req.getRequestDispatcher("/WEB-INF/view/result/result.jsp").forward(req, resp);
		
	}
}
