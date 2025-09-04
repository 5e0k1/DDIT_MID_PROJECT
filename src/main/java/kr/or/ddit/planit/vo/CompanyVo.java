package kr.or.ddit.planit.vo;

import lombok.Data;

/**
 * 숙소업체 및 관리자 계정
 */
@Data
public class CompanyVo {
	private int comNo;
	private String comId;
	private String comPw;
	private String comPwChgDate;
	private String comName;
	private String comBirdate;
	private String comPhone;
	private String comMail;
	private String comReg;
	private int comPoint;
	private String comBank;
	private String comAccNum;
	private int comStatus;
	
	private int comImgFileno;
	private int comAccFileno;
}
