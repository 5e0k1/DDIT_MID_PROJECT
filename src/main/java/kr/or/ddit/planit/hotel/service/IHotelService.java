package kr.or.ddit.planit.hotel.service;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import kr.or.ddit.planit.vo.CategoryVo;
import kr.or.ddit.planit.vo.ChargeVo;
import kr.or.ddit.planit.vo.CompanyVo;
import kr.or.ddit.planit.vo.FileVo;
import kr.or.ddit.planit.vo.HotelVo;
import kr.or.ddit.planit.vo.InquiryVo;
import kr.or.ddit.planit.vo.NoticeVo;
import kr.or.ddit.planit.vo.PlaceVo;
import kr.or.ddit.planit.vo.RoomVo;
import kr.or.ddit.planit.vo.SalesVo;

/**
 * 숙소 계정 관련 작업
 */
public interface IHotelService {
	
	/**
	 * @param CompanyVo  id,pw
	 * @return CompanyVo 로그인 완료시 해당 계정Vo
	 */
	CompanyVo login(CompanyVo vo);
	
	/**
	 * 프로필의 이미지를 불러오기위해 FILE 테이블에서 이미지 경로를 불러옴
	 * @param fileNo
	 * @return String 파일경로
	 */
	String getImgPath(int fileNo);
	
	
	/**
	 * 숙소계정 정보수정
	 * parameter set : comPw,comPhone,comMail,comBank,comAccNum,comImgFileno,comAccFileno
	 * @param companyVo
	 * @return
	 */
	int updateCompany(CompanyVo companyVo);
	
	/**
	 * 숙소 정보를 등록하기 위해 장소 정보를 PLACE테이블에서 검색
	 * @param String searchKeyword
	 * @return List<PlaceVo> 검색결과
	 */
	List<PlaceVo> selectPlaceList(String searchKeyword);
	
	/**
	 * 숙소등록을 위한 번호 생성
	 * @return
	 */
	int selectMaxHotelNo();
	
	/**
	 * 숙소 등록하기
	 * 파라미터 : hotelNo,comNo,hotelBrNo,hotelPhone,hotelAddr1
	 * ,hotelName,hotelContent,hotelNotice,hotelReserveNotice,placeNo
	 * @param hotelVo
	 * @return
	 */
	int insertHotel(HotelVo hotelVo);
	
	/**
	 * 이미지 구분하기 HOTEL_FILE 테이블에 삽입
	 * @param param
	 * @return
	 */
	int insertHotelImg(Map<String, Object> param);
	
	/**
	 * 사업자등록증 구분하기 HOTEL_BR_FILE에 삽입
	 * @param param
	 * @return
	 */
	int insertBsFile(Map<String, Object> param);
	
	/**
	 * 관리자 페이지 관리자계정 로그인
	 * @param vo
	 * @return
	 */
	CompanyVo adminLogin(CompanyVo vo);
	
	/**
	 * 객실 등록을 위해서 숙소정보들 가져오기
	 * @param int companyNo
	 * @return List<HotelVo>
	 */
	List<HotelVo> selectMyHotel(int companyNo);
	
	/**
	 * 객실 등록을 위한 객실 번호 생성하기
	 * 파라미터 숙소 번호
	 * @param int hotelNo
	 * @return
	 */
	int selectMaxRoomNo(int hotelNo);
	
	/**
	 * 객실 등록하기
	 * 파라미터 8/9 : roomNo,roomName,roomStandard,roomMaxnum
	 * ,roomPrice,roomBed,hotelNo,roomOvercharge  
	 * @param roomVo
	 * @return
	 */
	int insertRoom(RoomVo roomVo);
	
	/**
	 * 객실 사진 등록하기 ROOM_FILE 테이블
	 * @param param
	 * @return
	 */
	int insertRoomImg(Map param);
	
	/**
	 * 문의하기 문의 유형선택을 위한 불러오기
	 * @return
	 */
	List<CategoryVo> selectCategory();
	
	/**
	 * 문의 등록을 위한 문의번호 생성
	 * @return
	 */
	int selectMaxInqNo();
	
	/**
	 * 문의하기 등록
	 * 파라미터 inquiryNo, qTitle, qContent, qUser, catNo
	 * @return
	 */
	int insertInquiry(InquiryVo inquiryVo);
	
	/**
	 * 가지고 있는 숙소정보에 대표사진 FileVo 불러오기
	 * 필요 파라미터 : hotelNo
	 * @param hotelVo hotelNo
	 * @return HotelVo FileVo 채워서 리턴
	 */
	FileVo selectHotelIMG(HotelVo hotelVo);
	
	/**
	 * 숙소 삭제하기 신청 (0:미게시, 1:게시, 2:신청, 3:삭제신청)
	 * status 코드를 3으로 변경
	 * 필요 파라미터 : hotelNo, hotelNote
	 * @param hotelVo 
	 * @return
	 */
	int deleteHotel(HotelVo hotelVo);
	
	/**
	 * 숙소 상세보기 및 수정하기 용 정보 가져오기
	 * 필요 파라미터 : hotelNo
	 * @param hotelVo
	 * @return
	 */
	HotelVo selectHotelDetail(HotelVo hotelVo);
	
	/**
	 * 숙소 상세, 수정 용 사진파일 불러오기
	 * 필요 파라미터 : hotelNo
	 * @param hotelVo
	 * @return
	 */
	List<FileVo> selectHotelImgs(HotelVo hotelVo);
	
	/**
	 * 숙소 정보 수정에서 이미지 변경을 위해 기존에 등록된 이미지데이터 삭제
	 * 필요 파라미터 : hotelNo
	 * @param hotelVo 
	 * @return
	 */
	int deleteHotelImgs(HotelVo hotelVo);
	
	/**
	 * 숙소 정보 수정에서 사업자등록증 변경을 위해 기존에 등록된 데이터 삭제
	 * 필요 파라미터 : hotelNo
	 * @param hotelVo 
	 * @return
	 */
	int deleteHotelBRFile(HotelVo hotelVo);
	
	/**
	 * 숙소 정보 변경하기
	 * 파라미터 : hotelNo, hotelContent, hotelNotice, hotelReserveNotice
	 * @param hotelVo
	 * @return
	 */
	int updateHotel(HotelVo hotelVo);
	
	/**
	 * 객실 관리를 위한 객실 정보 가져오기
	 * 파라미터 : key(hotelNo, sortValue)
	 * @param Map
	 * @return
	 */
	List<RoomVo> selectRooms(Map param);
	
	/**
	 * 객실 상세보기
	 * 파라미터 : roomNo
	 * @param roomVo
	 * @return
	 */
	RoomVo selectRoomDetail(RoomVo roomVo);
	
	/**
	 * 객실 상세보기용 객실 사진들 불러오기
	 * 파라미터 : roomNo
	 * @param roomVo
	 * @return
	 */
	List<FileVo> selectRoomImgs(RoomVo roomVo);
	
	/**
	 * 객실 사진 수정을 위한 기존 객실사진 데이터 삭제
	 * 파라미터 : roomNo
	 * @param roomVo
	 * @return
	 */
	int deleteRoomImgs(RoomVo roomVo);
	
	/**
	 * 객실 사진 수정하기
	 * 파라미터 : (7)roomName, roomStandard, roomMaxnum, roomPrice, roomBed, roomOvercharge, roomNo
	 * @param roomVo
	 * @return
	 */
	int updateRoom(RoomVo roomVo);
	
	/**
	 * 객실 삭제하기
	 * 파라미터 : roomNo
	 * @param roomVo
	 * @return
	 */
	int deleteRoom(RoomVo roomVo);
	
	ChargeVo getRate();
	
	List<Map<String, Object>> selectSalesListByComNo(int comNo);
	
	int insertSales(SalesVo sales);
	
	List<NoticeVo> selectRecentNotice();
}
