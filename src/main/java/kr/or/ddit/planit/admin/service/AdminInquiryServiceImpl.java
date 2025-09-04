package kr.or.ddit.planit.admin.service;

import java.util.List;

import kr.or.ddit.planit.admin.dao.AdminInquiryDaoImpl;
import kr.or.ddit.planit.admin.dao.IAdminInquiryDao;
import kr.or.ddit.planit.vo.InquiryVo;

public class AdminInquiryServiceImpl implements IAdminInquiryService {
	
	private IAdminInquiryDao dao = AdminInquiryDaoImpl.getInstance();

	
	// 싱글톤 객체
	private static AdminInquiryServiceImpl insatance;

	private AdminInquiryServiceImpl() {

	}

	public static AdminInquiryServiceImpl getInstance() {
		if (insatance == null) {
			insatance = new AdminInquiryServiceImpl();
		}
		return insatance;
	}
	
	private void addWriterName(InquiryVo inquiry) {
        if (inquiry == null) return;

        String writerName = "정보 없음"; // 기본값
        if ("USER".equalsIgnoreCase(inquiry.getUserType())) {
            // DAO의 userName 메서드 호출 (qUser 필드 사용)
            writerName = dao.userName(inquiry.getQUser());
        } else if ("HOTEL".equalsIgnoreCase(inquiry.getUserType())) {
            // DAO의 comName 메서드 호출 (qUser 필드 사용)
            writerName = dao.comName(inquiry.getQUser());
        }
        // 조회 결과가 null일 경우 대비하여 기본값 설정 후 VO에 저장
        inquiry.setWriterName(writerName != null ? writerName : "정보 없음");

        // categoryName 설정 로직은 인터페이스에 getCategoryName 메서드가 없으므로 제거됨
        // 만약 카테고리 이름도 필요하다면, 인터페이스에 getCategoryName 정의 후 여기서 처리
    }
	
	

	@Override
	public List<InquiryVo> inquiryList() {
        // 1. DAO를 통해 전체 목록 조회
        List<InquiryVo> inquiryList = dao.inquiryList();

        // 2. 조회된 목록에 추가 정보(작성자 이름) 설정
        if (inquiryList != null) {
            for (InquiryVo inquiry : inquiryList) {
                // 내부 헬퍼 메서드를 호출하여 작성자 이름만 설정
                addWriterName(inquiry);
            }
        }
        return inquiryList;
    }

	@Override
	public String userName(int userNo) {
        return dao.userName(userNo);
    }

	@Override
	public String comName(int comNo) {
        return dao.comName(comNo);
    }

	@Override
	public InquiryVo selectInquiryById(int inquiryNo) {
        // 1. DAO를 통해 상세 정보 조회
        InquiryVo inquiry = dao.selectInquiryById(inquiryNo);

        // 2. 조회된 문의에 추가 정보(작성자 이름) 설정 (카테고리 이름 제외)
        if (inquiry != null) {
            addWriterName(inquiry);
        }
        return inquiry;
    }

	@Override
	public int updateInquiryAnswer(InquiryVo inquiryVo) {
        // VO 필드명 확인 필요 (inquiryNo, aContent)
        if (inquiryVo == null || inquiryVo.getInquiryNo() <= 0
            || inquiryVo.getAContent() == null || inquiryVo.getAContent().trim().isEmpty()) {
            System.err.println("Service Error: 필수 파라미터 누락 (문의번호 또는 답변내용)");
            return 0;
        }
        // DAO의 updateInquiryAnswer 메서드 호출
        return dao.updateInquiryAnswer(inquiryVo);
    }


	
}
