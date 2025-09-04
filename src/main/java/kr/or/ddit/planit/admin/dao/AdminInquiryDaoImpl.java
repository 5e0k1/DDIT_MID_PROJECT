package kr.or.ddit.planit.admin.dao;

import java.util.List;
import java.util.Map;

import kr.or.ddit.planit.util.mybatis.MybatisDao;
import kr.or.ddit.planit.vo.InquiryVo;

public class AdminInquiryDaoImpl extends MybatisDao implements IAdminInquiryDao  {
	
	// 싱글톤 객체
	private static AdminInquiryDaoImpl insatance;

	private AdminInquiryDaoImpl() {

	}

	public static AdminInquiryDaoImpl getInstance() {
		if (insatance == null) {
			insatance = new AdminInquiryDaoImpl();
		}
		return insatance;
	}
	

	@Override
    public List<InquiryVo> inquiryList() {
        return selectList("inquriy.inquiryList", null);
    }

    @Override
    public String userName(int userNo) {
        return selectOne("inquriy.userName", userNo);
    }

    @Override
    public String comName(int comNo) {
        return selectOne("inquriy.comName", comNo);
    }

    @Override
    public InquiryVo selectInquiryById(int inquiryNo) {
        return selectOne("inquriy.selectInquiryById", inquiryNo);
    }

    @Override
    public int updateInquiryAnswer(InquiryVo inquiryVo) {
        return update("inquriy.updateInquiryAnswer", inquiryVo);
    }
	
	


}
