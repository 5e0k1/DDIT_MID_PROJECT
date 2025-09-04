package kr.or.ddit.planit.vo;

import lombok.Data;


/**
 * 일반회원 계정정보
 */
@Data
public class UserVo {
	private int userNo;
	private String userId;
	private String userPw;
	private String userPwChgDate;
	private String userName;
	private String userBirdate;
	private String userPhone;
	private String userMail;
	private String userGender;
	private String userRegdate;
	private int userPoint;
	private int userStatus;
}
