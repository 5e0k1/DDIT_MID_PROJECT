package kr.or.ddit.planit.review.controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.HashMap;
import java.util.Map;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.review.service.IReviewService;
import kr.or.ddit.planit.review.service.ReviewServiceImpl;
import kr.or.ddit.planit.vo.UserVo;

@WebServlet("/likeButton.do")
public class ReviewLikeController extends HttpServlet{
	
	IReviewService reviewService = ReviewServiceImpl.getInstance();
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		UserVo user = (UserVo) req.getSession().getAttribute("userVo");
		
		int reviewNo = Integer.parseInt(req.getParameter("reviewNo"));
		int userNo = user.getUserNo();
		
		Map<String, Object> param = new HashMap<String, Object>();
		param.put("reviewNo", reviewNo);
		param.put("userNo", userNo);
		
		int chk;
		
		int likeCount = reviewService.checkLike(param);
		
		if (likeCount == 0) {
		    reviewService.insertReviewLike(param); // 좋아요 추가
		    chk = 1;
		} else {
		    reviewService.deleteReviewLike(param); // 좋아요 제거
		    chk = 0;
		}
		
		PrintWriter out = resp.getWriter();
		out.print(chk);
		out.flush();		
	}
}
