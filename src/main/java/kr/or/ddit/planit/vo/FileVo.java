package kr.or.ddit.planit.vo;

import lombok.Data;

/**
 *  첨부파일 VO
 */
@Data
public class FileVo {
	private int fileNo;
	private String fileOrgName;
	private String fileSaveName;
	private String fileExt;
	private long fileSize;
	private String fileRegDate;
}
