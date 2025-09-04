package kr.or.ddit.planit.user.controller;

import java.io.IOException;
import java.util.ArrayList;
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
import kr.or.ddit.planit.util.mybatis.RequestToVoMapper;
import kr.or.ddit.planit.vo.FileVo;
import kr.or.ddit.planit.vo.PlanReviewVo;

@MultipartConfig
@WebServlet("/mypage/writeReview.do")
public class ReviewInsertController extends HttpServlet{
	IMainService service= MainServiceImpl.getInstance();
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		List<Integer> checkList = new ArrayList<Integer>(); // 전체 결과 확인용

		PlanReviewVo planReview = RequestToVoMapper.mapRequestToVo(req, PlanReviewVo.class);
		//System.out.println(planReview);
		List<FileVo> fileList = FileUploadUtil.uploadUtil(req);
		
		// 리뷰 번호 생성
		int reviewNo = service.selectPlanReviewMaxNo();
		planReview.setReviewNo(reviewNo);
		
		// 리뷰 insert(매퍼 dao service 다 만들어야함)
		int result = service.insertPlanReview(planReview);
		
		// 파일번호, 리뷰번호 가지고 중간테이블에 삽입
		if(fileList.size()>0) {
			for(int i=0; i<fileList.size(); i++) {
				Map<String, Object> param = new HashMap<String, Object>();
				param.put("fileNo", fileList.get(i).getFileNo());
				param.put("reviewNo", reviewNo);
				
				int res = service.insertPlanReviewFile(param);
				checkList.add(res);
			}
		}
		
		// 전체 정상 작동 확인
		for(int i=0; i<checkList.size(); i++) {
			if(checkList.get(i)<=0) result = 0;
		}
		
		req.setAttribute("result", result);
		req.getRequestDispatcher("/WEB-INF/view/result/result.jsp").forward(req, resp);
		
	}
}
