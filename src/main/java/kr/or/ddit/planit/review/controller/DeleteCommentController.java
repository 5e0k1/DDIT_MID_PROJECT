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

@WebServlet("/deleteComment.do")
public class DeleteCommentController extends HttpServlet{
	
	IReviewService reviewService = ReviewServiceImpl.getInstance();
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		int commentNo = Integer.parseInt(req.getParameter("commentNo"));
		
	   int result = reviewService.deleteComment(commentNo);
	   
		PrintWriter out = resp.getWriter();
		out.print(result);
		out.flush();
	}
}
