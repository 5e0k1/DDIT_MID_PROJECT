package kr.or.ddit.planit.review.dao;

import java.util.List;
import java.util.Map;

import kr.or.ddit.planit.util.mybatis.MybatisDao;
import kr.or.ddit.planit.vo.CommentVo;
import kr.or.ddit.planit.vo.PlanReviewVo;

public class ReviewDaoImpl extends MybatisDao implements IReviewDao{
	private static ReviewDaoImpl instance;

	private ReviewDaoImpl() {

	}

	public static ReviewDaoImpl getInstance() {
		if (instance == null) {
			instance = new ReviewDaoImpl();
		}
		return instance;
	}

	@Override
	public List<PlanReviewVo> selectAllReview() {
		return selectList("review.selectAllReview");
	}

	@Override
	public String selectWriterImg(int reviewNo) {
		return selectOne("review.selectWriterImg", reviewNo);
	}

	@Override
	public String selectWriterName(int planNo) {
		return selectOne("review.selectWriterName", planNo);
	}

	@Override
	public List<CommentVo> selectComments(int reviewNo) {
		return selectList("review.selectComments", reviewNo);
	}

	@Override
	public String selectCommentsUser(int userNo) {
		return selectOne("review.selectCommentsUser", userNo);
	}

	@Override
	public int checkLike(Map<String, Object> param) {
		return selectOne("review.checkLike", param);
	}

	@Override
	public int insertReviewLike(Map<String, Object> param) {
		return update("review.insertReviewLike", param);
	}

	@Override
	public int deleteReviewLike(Map<String, Object> param) {
		return update("review.deleteReviewLike", param);
	}

	@Override
	public int selectLikeCount(int reviewNo) {
		return selectOne("review.selectLikeCount", reviewNo);
	}

	@Override
	public int insertComments(CommentVo comment) {
		return update("review.insertComments", comment);
	}

	@Override
	public int updateComment(CommentVo comment) {
		return update("review.updateComment", comment);
	}

	@Override
	public int deleteComment(int commentNo) {
		return update("review.deleteComment", commentNo);
	}

	@Override
	public int selectCommentNo() {
		return selectOne("review.selectCommentNo");
	}
	
	
}
