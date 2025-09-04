package kr.or.ddit.planit.review.service;

import java.util.List;
import java.util.Map;

import kr.or.ddit.planit.review.dao.IReviewDao;
import kr.or.ddit.planit.review.dao.ReviewDaoImpl;
import kr.or.ddit.planit.vo.CommentVo;
import kr.or.ddit.planit.vo.PlanReviewVo;

public class ReviewServiceImpl implements IReviewService{
	private static ReviewServiceImpl instance;

	private ReviewServiceImpl() {

	}

	public static ReviewServiceImpl getInstance() {
		if (instance == null) {
			instance = new ReviewServiceImpl();
		}
		return instance;
	}
	
	IReviewDao dao = ReviewDaoImpl.getInstance();

	@Override
	public List<PlanReviewVo> selectAllReview() {
		return dao.selectAllReview();
	}

	@Override
	public String selectWriterImg(int reviewNo) {
		return dao.selectWriterImg(reviewNo);
	}

	@Override
	public String selectWriterName(int planNo) {
		return dao.selectWriterName(planNo);
	}

	@Override
	public List<CommentVo> selectComments(int reviewNo) {
		return dao.selectComments(reviewNo);
	}

	@Override
	public String selectCommentsUser(int userNo) {
		return dao.selectCommentsUser(userNo);
	}

	@Override
	public int checkLike(Map<String, Object> param) {
		return dao.checkLike(param);
	}

	@Override
	public int insertReviewLike(Map<String, Object> param) {
		return dao.insertReviewLike(param);
	}

	@Override
	public int deleteReviewLike(Map<String, Object> param) {
		return dao.deleteReviewLike(param);
	}

	@Override
	public int selectLikeCount(int reviewNo) {
		return dao.selectLikeCount(reviewNo);
	}

	@Override
	public int insertComments(CommentVo comment) {
		return dao.insertComments(comment);
	}

	@Override
	public int updateComment(CommentVo comment) {
		return dao.updateComment(comment);
	}

	@Override
	public int deleteComment(int commentNo) {
		return dao.deleteComment(commentNo);
	}

	@Override
	public int selectCommentNo() {
		return dao.selectCommentNo();
	}
	
}
