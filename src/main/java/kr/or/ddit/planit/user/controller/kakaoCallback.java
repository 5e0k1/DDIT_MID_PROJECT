package kr.or.ddit.planit.user.controller;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;

import org.json.simple.JSONObject;
import org.json.simple.parser.JSONParser;

import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.or.ddit.planit.user.service.IMainService;
import kr.or.ddit.planit.user.service.MainServiceImpl;
import kr.or.ddit.planit.vo.UserVo;

@WebServlet("/kakaoCallback")
public class kakaoCallback extends HttpServlet {

	private static final String CLIENT_ID = "3d35b3f31fadc7d1487be892857c7587";
	private static final String REDIRECT_URI = "http://localhost:28080/PlanIt/kakaoCallback";
	IMainService service = MainServiceImpl.getInstance();

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		String code = req.getParameter("code");

      
        URL url = new URL("https://kauth.kakao.com/oauth/token");
        HttpURLConnection conn = (HttpURLConnection) url.openConnection();
        conn.setRequestMethod("POST");
        conn.setDoOutput(true);
        conn.setRequestProperty("Content-Type", "application/x-www-form-urlencoded;charset=utf-8");

        String params = "grant_type=authorization_code"
                      + "&client_id=" + CLIENT_ID
                      + "&redirect_uri=" + REDIRECT_URI
                      + "&code=" + code;

        OutputStream os = conn.getOutputStream();
        os.write(params.getBytes());
        os.flush();

  
        BufferedReader br;
        if (conn.getResponseCode() == 200) {
            br = new BufferedReader(new InputStreamReader(conn.getInputStream()));
        } else {
            br = new BufferedReader(new InputStreamReader(conn.getErrorStream()));
            System.out.println("에러 응답 코드: " + conn.getResponseCode());
        }

        StringBuilder sb = new StringBuilder();
        String line;
        while ((line = br.readLine()) != null) {
            sb.append(line);
        }

        System.out.println("서버 응답: " + sb.toString());
        


 
        JSONParser parser = new JSONParser();
        JSONObject tokenObj = null;
        try {
            tokenObj = (JSONObject) parser.parse(sb.toString());
        } catch (Exception e) {
            e.printStackTrace();
            return;
        }

        String accessToken = (String) tokenObj.get("access_token");

        URL userUrl = new URL("https://kapi.kakao.com/v2/user/me");
        HttpURLConnection userConn = (HttpURLConnection) userUrl.openConnection();
        userConn.setRequestMethod("GET");
        userConn.setRequestProperty("Authorization", "Bearer " + accessToken);

        BufferedReader userBr = new BufferedReader(new InputStreamReader(userConn.getInputStream()));
        StringBuilder userSb = new StringBuilder();
        while ((line = userBr.readLine()) != null) {
            userSb.append(line);
        }

        JSONObject userObj = null;
        try {
            userObj = (JSONObject) parser.parse(userSb.toString());
        } catch (Exception e) {
            e.printStackTrace();
            return;
        }
        System.out.println("userObj : "+userObj);
        JSONObject kakaoAccount = (JSONObject) userObj.get("kakao_account");
        JSONObject profile = (JSONObject) kakaoAccount.get("profile");
        
        
        
        String nickname = (String) profile.get("nickname");
//        String email = kakaoAccount.containsKey("email") ? (String) kakaoAccount.get("email") : "이메일 없음";
        
        System.out.println(nickname);
        
        UserVo vo = new UserVo();      
        vo.setUserName(nickname);
        UserVo resVo = service.kakaoLogin(vo);
        
        if(resVo == null) {
        	req.getRequestDispatcher("/WEB-INF/view/board/memberJoin.jsp").forward(req, resp);
        }else {
        	UserVo res = service.login(resVo);
        	HttpSession session = req.getSession();
        	req.setAttribute("res", res);
    		session.setAttribute("userVo", res);
    		ServletContext ctx = req.getServletContext();
    		ctx.getRequestDispatcher("/WEB-INF/view/board/main.jsp").forward(req, resp);
        }
        
	}

}
