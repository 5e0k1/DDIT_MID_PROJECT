package kr.or.ddit.planit.vo;

import java.util.List;

import lombok.Data;

/**
 * 예약의 상세 정보를 담고있음
 * ReserveNoVo 와 함께 장바구니로 생각하면 됨
 * 	/	날짜		/	담당자	/	내용
 *	/2025-04-29 /	김석원	/	ReserveNo에 있는 유저번호, 예약생성일자 가져오기위한 필드추가
 *	/2025-04-29 /	김석원	/	숙소 정보 불러올 필드 추가
 */
@Data
public class ReserveDetailVo {
	private String reserveChkin;
	private int roomNo;
	private int reserveNo;
	private int reserveQty;
	private int reservePerson;
	
	// ReserveNoVo에 있는 정보 추가
	private int userNo;
	private String reserveDate;
	
	// 호텔사진 정보 불러올 필드 추가
	private HotelVo hotelVo;
	
	// 객실사진 정보 불러올 필드
	private List<FileVo> roomImgs;
	
	// 예약한 객실 정보 불러올 필드
	private RoomVo roomVo;
}
