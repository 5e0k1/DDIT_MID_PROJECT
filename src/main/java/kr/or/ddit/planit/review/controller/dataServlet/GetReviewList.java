package kr.or.ddit.planit.review.controller.dataServlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

import com.google.gson.Gson;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.review.service.IReviewService;
import kr.or.ddit.planit.review.service.ReviewServiceImpl;
import kr.or.ddit.planit.user.service.IMainService;
import kr.or.ddit.planit.user.service.MainServiceImpl;
import kr.or.ddit.planit.vo.CommentVo;
import kr.or.ddit.planit.vo.FileVo;
import kr.or.ddit.planit.vo.PlanDetailVo;
import kr.or.ddit.planit.vo.PlanReviewVo;
import kr.or.ddit.planit.vo.PlanVo;

@WebServlet("/getPlanReviewList.do")
public class GetReviewList extends HttpServlet{
	IMainService mService = MainServiceImpl.getInstance(); 
	IReviewService rService = ReviewServiceImpl.getInstance();
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		List<PlanReviewVo> reviewList = rService.selectAllReview();
		
		if(reviewList.size()>0) {
			for(int i=0; i<reviewList.size(); i++) {
				PlanReviewVo planReview = reviewList.get(i);
				
				// 리뷰 사진 챙겨주기
				List<FileVo> reviewPhoto = mService.selectReviewImgs(planReview.getReviewNo());
				List<CommentVo> comments = rService.selectComments(planReview.getReviewNo());
				
				for(int k=0; k<comments.size(); k++) {
					CommentVo comment = comments.get(k);
					String commentUser = rService.selectCommentsUser(comment.getUserNo());
					comment.setUserName(commentUser);
				}
				
				// 작성자 정보 가져오기
				String writerPhoto = rService.selectWriterImg(planReview.getReviewNo());
				String writerName = rService.selectWriterName(planReview.getPlanNo());
				
				int like = rService.selectLikeCount(planReview.getReviewNo());
				
				// 리뷰에 플랜 정보 챙겨주기
				// 플랜에 여행지-지역명, 디테일정보 챙겨주기
				PlanVo planVo = mService.selectPlanByPlanNo(planReview.getPlanNo());
				String regionName = mService.getRegionName(planVo.getRegionNo());

				planReview.setWriterImg(writerPhoto);
				planReview.setWriterName(writerName);
				planReview.setReviewImgs(reviewPhoto);
				planReview.setRegionName(regionName);
				planReview.setComments(comments);
				planReview.setLike(like);
			}
		}
		
		Gson gson= new Gson();
		String data = gson.toJson(reviewList);
		
		PrintWriter out = resp.getWriter();
		out.print(data);
		out.flush();
	}
}
