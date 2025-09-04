package kr.or.ddit.planit.vo;

import java.util.List;

import lombok.Data;

/**
 * 객실 정보
 *	--개정이력--
 *	/	날짜		/	담당자	/	내용
 *	/2025-04-28 /	김석원	/	객실에 등록된 전체 사진을 불러오기 위한 필드 추가
 */
@Data
public class RoomVo {
	private int roomNo;
	private String roomName;
	private int roomStandard;
	private int roomMaxnum;
	private int roomPrice;
	private int roomBed;
	private int hotelNo;
	private int roomStatus;
	private int roomOvercharge;
	
	private List<FileVo> roomFiles;	// 상세보기 시 전체 사진을 받아오기 위한 필드
}
