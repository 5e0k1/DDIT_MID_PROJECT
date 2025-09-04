package kr.or.ddit.planit.review.controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.HashMap;
import java.util.Map;

import com.google.gson.Gson;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.review.service.IReviewService;
import kr.or.ddit.planit.review.service.ReviewServiceImpl;
import kr.or.ddit.planit.vo.CommentVo;
import kr.or.ddit.planit.vo.UserVo;

@WebServlet("/writeComments.do")
public class WriteCommentsController extends HttpServlet{
	
	IReviewService reviewService = ReviewServiceImpl.getInstance();
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		UserVo user = (UserVo) req.getSession().getAttribute("userVo");
		
		int reviewNo = Integer.parseInt(req.getParameter("reviewNo"));
		int userNo = user.getUserNo();
		String commentContent = req.getParameter("commentContent");
		
		int commentNo = reviewService.selectCommentNo();
		
		CommentVo comment = new CommentVo();
		comment.setCommentNo(commentNo);
		comment.setReviewNo(reviewNo);
		comment.setUserNo(userNo);
		comment.setCommentContent(commentContent);
		
		int chk = reviewService.insertComments(comment);
		
		Map<String, Object> map = new HashMap<String, Object>();
		map.put("chk", chk);
		map.put("commentNo", commentNo);
		
		Gson gson = new Gson();
		String result = gson.toJson(map);
		
		PrintWriter out = resp.getWriter();
		out.print(result);
		out.flush();
	}
}
