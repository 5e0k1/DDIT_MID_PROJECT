package kr.or.ddit.planit.review.controller;

import java.io.IOException;
import java.io.PrintWriter;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.review.service.IReviewService;
import kr.or.ddit.planit.review.service.ReviewServiceImpl;
import kr.or.ddit.planit.vo.CommentVo;

@WebServlet("/editComment.do")
public class EditCommentController extends HttpServlet{
	
	IReviewService reviewService = ReviewServiceImpl.getInstance();
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		int commentNo = Integer.parseInt(req.getParameter("commentNo"));
		String commentContent = req.getParameter("commentContent");
		
		CommentVo comment = new CommentVo();
		comment.setCommentNo(commentNo);
		comment.setCommentContent(commentContent);
		
		int chk = 0;
		if (reviewService.updateComment(comment) != 0) {
			chk = reviewService.updateComment(comment);
		}
		
		PrintWriter out = resp.getWriter();
		out.print(chk);
		out.flush();
	}
}
