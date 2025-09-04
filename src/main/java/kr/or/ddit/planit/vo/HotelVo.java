package kr.or.ddit.planit.vo;

import java.util.List;

import lombok.Data;

/**
 * 숙소 정보 (객실 아님)
 *	--개정이력--
 *	/	날짜		/	담당자	/	내용
 *	/2025-04-27	/	김석원	/	대표사진을 편하게 불러오기위한 필드 추가	
 *	/2025-04-28 /	김석원	/	호텔에 등록된 전체 사진을 불러오기 위한 필드 추가
 */
@Data
public class HotelVo {
	private int hotelNo;
	private int comNo;
	private int hotelStatus;
	private String hotelBrNo;
	private String hotelPhone;
	private String hotelZip;
	private String hotelAddr1;
	private String hotelAddr2;
	private String hotelReg;
	private String hotelName;
	private String hotelContent;
	private int hotelRate;
	private String hotelNotice;
	private String hotelReserveNotice;
	private String placeNo;
	private String hotelNote;			// 삭제 시 삭제사유
	
	// 대표사진을 편하게 불러오기위한 필드 추가
	private FileVo picUrl;
	
	// 전체 사진을 불러오기 위한 필드 추가
	private List<FileVo> hotelfiles;
}
