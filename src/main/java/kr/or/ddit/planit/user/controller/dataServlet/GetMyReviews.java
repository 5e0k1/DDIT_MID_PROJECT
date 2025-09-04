package kr.or.ddit.planit.user.controller.dataServlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

import com.google.gson.Gson;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.user.service.IMainService;
import kr.or.ddit.planit.user.service.MainServiceImpl;
import kr.or.ddit.planit.vo.FileVo;
import kr.or.ddit.planit.vo.PlanDetailVo;
import kr.or.ddit.planit.vo.PlanReviewVo;
import kr.or.ddit.planit.vo.PlanVo;
import kr.or.ddit.planit.vo.UserVo;

@WebServlet("/mypage/getReviews")
public class GetMyReviews extends HttpServlet{
	IMainService service = MainServiceImpl.getInstance();
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// 로그인한 회원정보
		UserVo user = (UserVo) req.getSession().getAttribute("userVo");
		// 리뷰 챙겨주기
		List<PlanReviewVo> reviewList = service.selectMyPlanReview(user.getUserNo());
		
		if(reviewList.size()>0) {
			for(int i=0; i<reviewList.size(); i++) {
				PlanReviewVo planReview = reviewList.get(i);
				
				// 리뷰 사진 챙겨주기
				List<FileVo> imgs = service.selectReviewImgs(planReview.getReviewNo());
				
				// 리뷰에 플랜 정보 챙겨주기
				// 플랜에 여행지-지역명, 디테일정보 챙겨주기
				PlanVo planVo = service.selectPlanByPlanNo(planReview.getPlanNo());
				String regionName = service.getRegionName(planVo.getRegionNo());
				List<PlanDetailVo> detailList = service.getPlanDetailList(planVo.getPlanNo());
				planVo.setRegionName(regionName);
				planVo.setPlanDetailList(detailList);
				
				planReview.setReviewImgs(imgs);
				planReview.setPlanVo(planVo);
			}
		}
		
		Gson gson = new Gson();
		String data = gson.toJson(reviewList);
		
		PrintWriter out = resp.getWriter();
		out.print(data);
		out.flush();
		
	}
}
