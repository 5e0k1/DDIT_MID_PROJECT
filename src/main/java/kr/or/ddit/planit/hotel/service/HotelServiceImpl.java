package kr.or.ddit.planit.hotel.service;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import kr.or.ddit.planit.hotel.dao.HotelDaoImpl;
import kr.or.ddit.planit.hotel.dao.IHotelDao;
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

public class HotelServiceImpl implements IHotelService{
	private static HotelServiceImpl instance;

	private HotelServiceImpl() {

	}

	public static HotelServiceImpl getInstance() {
		if (instance == null) {
			instance = new HotelServiceImpl();
		}
		return instance;
	}

	IHotelDao dao = HotelDaoImpl.getInstance();
	
	@Override
	public CompanyVo login(CompanyVo vo) {
		return dao.login(vo);
	}

	@Override
	public String getImgPath(int fileNo) {
		return dao.getImgPath(fileNo);
	}

	@Override
	public int updateCompany(CompanyVo companyVo) {
		return dao.updateCompany(companyVo);
	}

	@Override
	public List<PlaceVo> selectPlaceList(String searchKeyword) {
		return dao.selectPlaceList(searchKeyword);
	}

	@Override
	public CompanyVo adminLogin(CompanyVo vo) {
		// TODO Auto-generated method stub
		return dao.adminLogin(vo);
	}

	@Override
	public int selectMaxHotelNo() {
		return dao.selectMaxHotelNo();
	}

	@Override
	public int insertHotel(HotelVo hotelVo) {
		return dao.insertHotel(hotelVo);
	}

	@Override
	public int insertHotelImg(Map<String, Object> param) {
		return dao.insertHotelImg(param);
	}

	@Override
	public int insertBsFile(Map<String, Object> param) {
		return dao.insertBsFile(param);
	}

	@Override
	public List<HotelVo> selectMyHotel(int companyNo) {
		return dao.selectMyHotel(companyNo);
	}

	@Override
	public int selectMaxRoomNo(int hotelNo) {
		return dao.selectMaxRoomNo(hotelNo);
	}

	@Override
	public int insertRoom(RoomVo roomVo) {
		return dao.insertRoom(roomVo);
	}

	@Override
	public int insertRoomImg(Map param) {
		return dao.insertRoomImg(param);
	}

	@Override
	public List<CategoryVo> selectCategory() {
		return dao.selectCategory();
	}

	@Override
	public int selectMaxInqNo() {
		return dao.selectMaxInqNo();
	}

	@Override
	public int insertInquiry(InquiryVo inquiryVo) {
		return dao.insertInquiry(inquiryVo);
	}

	@Override
	public FileVo selectHotelIMG(HotelVo hotelVo) {
		return dao.selectHotelIMG(hotelVo);
	}

	@Override
	public int deleteHotel(HotelVo hotelVo) {
		return dao.deleteHotel(hotelVo);
	}

	@Override
	public HotelVo selectHotelDetail(HotelVo hotelVo) {
		return dao.selectHotelDetail(hotelVo);
	}

	@Override
	public List<FileVo> selectHotelImgs(HotelVo hotelVo) {
		return dao.selectHotelImgs(hotelVo);
	}

	@Override
	public int deleteHotelImgs(HotelVo hotelVo) {
		return dao.deleteHotelImgs(hotelVo);
	}

	@Override
	public int deleteHotelBRFile(HotelVo hotelVo) {
		return dao.deleteHotelBRFile(hotelVo);
	}

	@Override
	public int updateHotel(HotelVo hotelVo) {
		return dao.updateHotel(hotelVo);
	}

	@Override
	public List<RoomVo> selectRooms(Map param) {
		return dao.selectRooms(param);
	}

	@Override
	public RoomVo selectRoomDetail(RoomVo roomVo) {
		return dao.selectRoomDetail(roomVo);
	}

	@Override
	public List<FileVo> selectRoomImgs(RoomVo roomVo) {
		return dao.selectRoomImgs(roomVo);
	}

	@Override
	public int deleteRoomImgs(RoomVo roomVo) {
		return dao.deleteRoomImgs(roomVo);
	}

	@Override
	public int updateRoom(RoomVo roomVo) {
		return dao.updateRoom(roomVo);
	}

	@Override
	public int deleteRoom(RoomVo roomVo) {
		return dao.deleteRoom(roomVo);
	}

	@Override
	public ChargeVo getRate() {
		return dao.getRate();
	}

	@Override
	public List<Map<String, Object>> selectSalesListByComNo(int comNo) {
		return dao.selectSalesListByComNo(comNo);
	}

	@Override
	public int insertSales(SalesVo sales) {
		return dao.insertSales(sales);
	}

	@Override
	public List<NoticeVo> selectRecentNotice() {
		return dao.selectRecentNotice();
	}
	
	
}
