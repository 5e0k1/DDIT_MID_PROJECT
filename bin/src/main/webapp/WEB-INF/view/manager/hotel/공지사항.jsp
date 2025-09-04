<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<%-- JSTL core 태그 라이브러리 선언 --%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<%-- JSTL fmt 태그 라이브러리 선언 (날짜/숫자 포맷팅 시 필요) --%>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt"%>
<html>
<head>
<jsp:include page="/WEB-INF/view/temp/managertemp/prescript.jsp"></jsp:include>
	<jsp:include page="/WEB-INF/view/temp/managertemp/top.jsp"></jsp:include>
	<jsp:include page="/WEB-INF/view/temp/managertemp/sidebar.jsp"></jsp:include>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>
.공지사항 {
	padding: 50px 0 10px 0;
	font-size: 20px;
	color: black;
	font-weight: bold;
	text-align: center;
}
	.main-content-area{
		padding: 30px 200px;
	}
    /* 기존 스타일 정의 ... */
    body {
        background-color: #f9f7f2;
        margin-left: 120px;
    }

    /* 컨테이너 스타일은 유지하되, body의 flex 관련 속성 제거 고려 */
    .notice-container {
        width: 90%;
        max-width: 1000px;
        background-color: #fff;
        border: 1px solid #e0e0e0;
        border-radius: 8px;
        padding: 50px 80px;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
        margin: 20px auto; /* 페이지 내에서 중앙 정렬 */
    }

    .notice-title {
        font-size: 17px;
        font-weight: bold;
        color: black;
        margin-bottom: 30px;
    }

    /* 테이블 스타일 유지 */
    .notice-table {
        width: 100%;
        border-collapse: collapse;
        font-size: 14px;
        border: 1px solid #ddd;
        border-spacing: 0;
        table-layout: fixed; /* 고정 레이아웃 사용 */
        word-wrap: break-word; /* 긴 단어 줄바꿈 (필요시) */
    }

    .notice-table th,
    .notice-table td {
        border: 1px solid #e0e0e0;
        padding: 10px 8px;
        text-align: center;
        vertical-align: middle;
        color: #333;
        height: 35px;
        overflow: hidden; /* 내용 넘침 방지 */
        text-overflow: ellipsis; /* 넘치는 텍스트 ... 처리 */
        white-space: nowrap; /* 기본적으로 한 줄로 표시 */
    }

    .notice-table thead th {
        background-color: #f7f7f2;
        font-weight: 600;
        color: #444;
        white-space: normal; /* 헤더는 줄바꿈 가능하도록 */
    }

    /* 컬럼 너비 및 정렬 재확인 */
    .notice-table .col-no { width: 8%; }
    .notice-table .col-category { width: 12%; }
    .notice-table .col-title {
        width: auto; /* 자동으로 남은 너비 차지 */
        text-align: left;
        padding-left: 15px;
        white-space: normal; /* 제목은 줄바꿈 허용 */
        overflow: visible; /* 넘침 처리 해제 */
        text-overflow: clip;
    }
    .notice-table .col-author { width: 15%; } /* 작성자 너비 조정 */
    .notice-table .col-date { width: 15%; } /* 작성일 너비 조정 */
    .notice-table .col-views { width: 10%; }

    /* 제목 링크 스타일 */
    .notice-table .col-title a {
        color: #333;
        text-decoration: none;
        display: block; /* 셀 전체를 클릭 영역으로 (선택 사항) */
        width: 100%;
        height: 100%;
    }
    .notice-table .col-title a:hover {
        text-decoration: underline;
        color: #5a4a3a;
    }

    /* 버튼 영역 스타일 */
    .button-area {
        margin-top: 20px;
        margin-bottom: 15px; /* 테이블과의 간격 */
        text-align: right;
    }
    .action-button {
        background-color: #5a4a3a;
        color: white;
        border: none;
        padding: 8px 18px;
        border-radius: 4px;
        cursor: pointer;
        font-size: 13px;
        font-weight: 500;
        text-decoration: none;
        display: inline-block;
        transition: background-color 0.2s ease;
    }
    .action-button:hover {
        background-color: #483b2e;
    }

</style>

</head>
<body style="overflow-x: hidden">
	
	
	<main class="main-content">
		<%-- 이 div는 템플릿의 실제 콘텐츠 영역이어야 함. 템플릿 구조 확인 필요 --%>
<div class="공지사항">공지사항</div>
<div class="main-content-area">
    <div class="notice-container">
        <h1 class="notice-title">공지사항리스트</h1>


        <table class="notice-table">
            <thead>
                <tr>
                    <th class="col-no">No</th>
                    <th class="col-category">분류</th>
                    <th class="col-title">공지사항 제목</th>
                    <th class="col-author">작성자</th>
                    <th class="col-date">작성일</th>
                    <th class="col-views">조회수</th>
                </tr>
            </thead>
            <tbody>
                <c:choose>
                    <c:when test="${empty noticeList}">
                        <tr>
                            <%-- 데이터 없을 때 메시지 표시 --%>
                            <td colspan="6" style="text-align: center; height: 100px; vertical-align: middle;">등록된 공지사항이 없습니다.</td>
                        </tr>
                    </c:when>
                    <c:otherwise>
                        <c:forEach var="notice" items="${noticeList}">
                            <tr>
                                <td class="col-no"><c:out value="${notice.noticeNo}"/></td>
                                <td class="col-category">
                                    <%-- 실제 분류명으로 표시 (예시) --%>
                                    <c:choose>
                                        <c:when test="${notice.noticeCat == 1}">시스템</c:when>
                                        <c:when test="${notice.noticeCat == 2}">정산</c:when>
                                        <%-- 다른 카테고리 추가 --%>
                                        <c:otherwise>기타</c:otherwise>
                                    </c:choose>
                                </td>
                                <td class="col-title">
                                    <c:url var="detailUrl" value="/manager/mainContent/notice.do">
                                        <c:param name="noticeNo" value="${notice.noticeNo}"/>
                                    </c:url>
                                    <a href="${detailUrl}">
                                        <c:out value="${notice.noticeTitle}"/>
                                    </a>
                                </td>
                                <td class="col-author">관리자</td> <%-- 필요시 수정 --%>
                                <td class="col-date">
                                    <%-- 날짜만 표시 (시간 제외) --%>
                                    <c:if test="${not empty notice.noticeRegDate}">
                                        <fmt:parseDate value="${notice.noticeRegDate}" pattern="yyyy-MM-dd HH:mm:ss" var="parsedDate" type="both"/>
                                        <fmt:formatDate value="${parsedDate}" pattern="yyyy-MM-dd"/>
                                    </c:if>
                                    <c:if test="${empty notice.noticeRegDate}">-</c:if>
                                </td>
                                <td class="col-views"><c:out value="${notice.noticeCnt}"/></td>
                            </tr>
                        </c:forEach>
                    </c:otherwise>
                </c:choose>
            </tbody>
        </table>

        <%-- 페이지네이션 영역 --%>
        <%--
        <div class="pagination-area" style="text-align: center; margin-top: 20px;">
            Pagination controls go here
        </div>
        --%>

    </div> <%-- End notice-container --%>
</div> <%-- End main-content-area --%>
	</main>
</body>
</html>