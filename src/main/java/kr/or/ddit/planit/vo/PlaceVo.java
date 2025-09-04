package kr.or.ddit.planit.vo;

import lombok.Data;

/**
 * 장소 VO
 */
@Data
public class PlaceVo {
	private String placeNo;
	private int regionNo;
	private String placeName;
	private String placeHp;
	private String placeZip;
	private String placeAddr1;
	private String placeAddr2;
	private String placeUrl;
	private int placeType;
	private String placeX;
	private String placeY;
	private int placeStatus;
	private String placeImgUrl;
	
	private FileVo fileInfo;
}
