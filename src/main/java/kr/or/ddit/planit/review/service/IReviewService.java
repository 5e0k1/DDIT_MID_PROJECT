package kr.or.ddit.planit.review.service;

import java.util.List;
import java.util.Map;

import kr.or.ddit.planit.vo.CommentVo;
import kr.or.ddit.planit.vo.PlanReviewVo;

public interface IReviewService {
	
	public List<PlanReviewVo> selectAllReview();

	public String selectWriterImg(int reviewNo);

	public String selectWriterName(int planNo);

	public List<CommentVo> selectComments(int reviewNo);

	public String selectCommentsUser(int userNo);

	public int checkLike(Map<String, Object> param);

	public int insertReviewLike(Map<String, Object> param);

	public int deleteReviewLike(Map<String, Object> param);

	public int selectLikeCount(int reviewNo);

	public int insertComments(CommentVo comment);

	public int updateComment(CommentVo comment);

	public int deleteComment(int commentNo);

	public int selectCommentNo();

}
