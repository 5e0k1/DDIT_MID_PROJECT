package kr.or.ddit.planit.hotel.dao;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import kr.or.ddit.planit.util.mybatis.MybatisDao;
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

public class HotelDaoImpl extends MybatisDao implements IHotelDao{
	private static HotelDaoImpl instance;

	private HotelDaoImpl() {

	}

	public static HotelDaoImpl getInstance() {
		if (instance == null) {
			instance = new HotelDaoImpl();
		}
		return instance;
	}

	@Override
	public CompanyVo login(CompanyVo vo) {
		return selectOne("hotel.login",vo);
	}

	@Override
	public String getImgPath(int fileNo) {
		return selectOne("hotel.getImgPath", fileNo);
	}

	@Override
	public int updateCompany(CompanyVo companyVo) {
		return update("hotel.updateCompany", companyVo);
	}

	@Override
	public List<PlaceVo> selectPlaceList(String searchKeyword) {
		return selectList("hotel.selectPlaceList", searchKeyword);
	}

	@Override
	public CompanyVo adminLogin(CompanyVo vo) {
		// TODO Auto-generated method stub
		return selectOne("hotel.adminLogin",vo);
	}

	@Override
	public int selectMaxHotelNo() {
		return selectOne("hotel.selectMaxHotelNo");
	}

	@Override
	public int insertHotel(HotelVo hotelVo) {
		return update("hotel.insertHotel", hotelVo);
	}

	@Override
	public int insertHotelImg(Map<String, Object> param) {
		return update("hotel.insertHotelImg", param);
	}

	@Override
	public int insertBsFile(Map<String, Object> param) {
		return update("hotel.insertBsFile",param);
	}

	@Override
	public List<HotelVo> selectMyHotel(int companyNo) {
		return selectList("hotel.selectMyHotel", companyNo);
	}

	@Override
	public int selectMaxRoomNo(int hotelNo) {
		return selectOne("hotel.selectMaxRoomNo", hotelNo);
	}

	@Override
	public int insertRoom(RoomVo roomVo) {
		return update("hotel.insertRoom", roomVo);
	}

	@Override
	public int insertRoomImg(Map param) {
		return update("hotel.insertRoomImg",param);
	}

	@Override
	public List<CategoryVo> selectCategory() {
		return selectList("hotel.selectCategory");
	}

	@Override
	public int selectMaxInqNo() {
		return selectOne("hotel.selectMaxInqNo");
	}

	@Override
	public int insertInquiry(InquiryVo inquiryVo) {
		return update("hotel.insertInquiry", inquiryVo);
	}

	@Override
	public FileVo selectHotelIMG(HotelVo hotelVo) {
		return selectOne("hotel.selectHotelIMG", hotelVo);
	}

	@Override
	public int deleteHotel(HotelVo hotelVo) {
		return update("hotel.deleteHotel", hotelVo);
	}

	@Override
	public HotelVo selectHotelDetail(HotelVo hotelVo) {
		return selectOne("hotel.selectHotelDetail", hotelVo);
	}

	@Override
	public List<FileVo> selectHotelImgs(HotelVo hotelVo) {
		return selectList("hotel.selectHotelImgs", hotelVo);
	}

	@Override
	public int deleteHotelImgs(HotelVo hotelVo) {
		return update("hotel.deleteHotelImgs", hotelVo);
	}

	@Override
	public int deleteHotelBRFile(HotelVo hotelVo) {
		return update("hotel.deleteHotelBRFile", hotelVo);
	}

	@Override
	public int updateHotel(HotelVo hotelVo) {
		return update("hotel.updateHotel", hotelVo);
	}

	@Override
	public List<RoomVo> selectRooms(Map param) {
		return selectList("hotel.selectRooms", param);
	}

	@Override
	public RoomVo selectRoomDetail(RoomVo roomVo) {
		return selectOne("hotel.selectRoomDetail", roomVo);
	}

	@Override
	public List<FileVo> selectRoomImgs(RoomVo roomVo) {
		return selectList("hotel.selectRoomImgs", roomVo);
	}

	@Override
	public int deleteRoomImgs(RoomVo roomVo) {
		return update("hotel.deleteRoomImgs", roomVo);
	}

	@Override
	public int updateRoom(RoomVo roomVo) {
		return update("hotel.updateRoom", roomVo);
	}

	@Override
	public int deleteRoom(RoomVo roomVo) {
		return update("hotel.deleteRoom", roomVo);
	}

	@Override
	public ChargeVo getRate() {
		return selectOne("hotel.getRate");
	}

	@Override
	public List<Map<String, Object>> selectSalesListByComNo(int comNo) {
		return selectList("hotel.selectSalesListByComNo", comNo);
	}

	@Override
	public int insertSales(SalesVo sales) {
		return update("hotel.insertSales", sales);
	}

	@Override
	public List<NoticeVo> selectRecentNotice() {
		return selectList("hotel.selectRecentNotice");
	}
	
	
}
