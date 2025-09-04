<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%-- Jakarta EE 9+ (Tomcat 10+) 환경에서는 uri가 "jakarta.tags.core", "jakarta.tags.fmt" --%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>관리자 - 1:1 문의 목록</title>
<%-- CSS 파일 링크 (필요시 경로 확인) --%>
<%-- <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/style.css"> --%>
<style>
    body {
        font-family: "Noto Sans KR", sans-serif; /* 예쁜 폰트 적용 */
        background-color: #f8f6f2;
        margin: 0;
        padding: 20px; /* 전체적인 여백 */
        /* padding-top: 150px; */ /* 헤더 등이 있다면 유지, 없다면 조정 */
    }
    .container { /* 전체 컨텐츠 영역 */
        max-width: 1200px;
        margin: 40px auto;
        background-color: #fffdf9;
        padding: 30px; /* 내부 여백 */
        border-radius: 12px;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08); /* 그림자 약간 연하게 */
    }
    .title { /* 페이지 제목 */
        text-align: center;
        font-size: 26px; /* 크기 약간 키움 */
        font-weight: 600; /* 두께 조정 */
        color: #333; /* 색상 변경 */
        margin-bottom: 35px; /* 아래 여백 늘림 */
    }
    .table-wrapper { /* 테이블 감싸는 영역 (반응형 대비) */
        overflow-x: auto; /* 내용 많으면 가로 스크롤 */
    }
    .inquiry-table { /* 문의 목록 테이블 */
        width: 100%;
        border-collapse: collapse;
        background-color: #fff;
        font-size: 14px; /* 폰트 크기 약간 줄임 */
        border: 1px solid #e0e0e0; /* 테이블 전체 테두리 */
        border-radius: 8px; /* 테이블 모서리 둥글게 */
        overflow: hidden; /* 모서리 둥글게 적용 위해 */
    }
    .inquiry-table th, .inquiry-table td {
        border-bottom: 1px solid #e0e0e0; /* 아래쪽 테두리만 */
        border-left: none; /* 왼쪽 테두리 제거 */
        border-right: none; /* 오른쪽 테두리 제거 */
        padding: 14px 10px; /* 패딩 조정 */
        text-align: center;
        vertical-align: middle; /* 세로 중앙 정렬 */
    }
    .inquiry-table th:first-child, .inquiry-table td:first-child { border-left: none; } /* 첫 컬럼 왼쪽 테두리 제거 */
    .inquiry-table th:last-child, .inquiry-table td:last-child { border-right: none; } /* 마지막 컬럼 오른쪽 테두리 제거 */

    .inquiry-table thead {
        background-color: #f5f3ef; /* 헤더 배경색 변경 */
        font-weight: 600; /* 두께 조정 */
        color: #555; /* 헤더 글자색 */
        border-top: none; /* 헤더 위쪽 테두리 제거 */
        border-bottom: 2px solid #d1cdc7; /* 헤더 아래 구분선 강화 */
    }
    .inquiry-table tbody tr {
         transition: background-color 0.2s ease; /* 부드러운 호버 효과 */
    }
    .inquiry-table tbody tr:last-child td {
        border-bottom: none; /* 마지막 행 아래 테두리 제거 */
    }
    .inquiry-table tbody tr:hover {
        background-color: #f9f7f3;
    }
    .no-data { /* 데이터 없을 때 */
        text-align: center;
        padding: 30px; /* 여백 늘림 */
        color: #888;
        font-size: 15px;
    }
    /* 답변 상태 스타일 */
    .status-answered { color: #007bff; font-weight: 500; }
    .status-unanswered { color: #dc3545; font-weight: 600; }
    /* 제목 링크 스타일 */
    td a { color: #212529; text-decoration: none; transition: color 0.2s ease; }
    td a:hover { color: #0056b3; text-decoration: underline; }
</style>
</head>
<body>

<div class="container"> <%-- 전체 내용을 감싸는 컨테이너 추가 --%>
    <div class="title">관리자 - 1:1 문의 목록</div> <%-- 제목 스타일 적용 --%>

    <div class="table-wrapper"> <%-- 테이블 감싸기 --%>
        <table class="inquiry-table"> <%-- 테이블 클래스 적용 --%>
            <thead>
                <tr>
                    <th>번호</th>
                    <th>문의자 구분</th>
                    <th>문의 유형</th>
                    <th>제목</th>
                    <th>작성자</th>
                    <th>작성일</th>
                    <th>답변일</th>
                    <th>답변상태</th>
                </tr>
            </thead>
            <tbody>
                <%-- 데이터 없을 때 --%>
                <c:if test="${empty inquiryList}">
                    <tr>
                        <td colspan="8" class="no-data">등록된 문의가 없습니다.</td> <%-- 스타일 적용 --%>
                    </tr>
                </c:if>
                <%-- 데이터 있을 때 반복 --%>
                <c:forEach items="${inquiryList}" var="inquiry">
                    <tr>
                        <td>${inquiry.inquiryNo}</td>
                        <td>
                            <c:choose>
                                <c:when test="${inquiry.userType == 'USER'}">고객</c:when>
                                <c:when test="${inquiry.userType == 'HOTEL'}">업체</c:when>
                                <c:otherwise>${inquiry.userType}</c:otherwise>
                            </c:choose>
                        </td>
                        <td>
                            <c:choose>
                                <c:when test="${inquiry.catNo == 1}">이용문의</c:when>
                                <c:when test="${inquiry.catNo == 2}">계정문의</c:when>
                                <c:when test="${inquiry.catNo == 3}">숙소/객실문의</c:when>
                                <c:when test="${inquiry.catNo == 4}">쿠폰문의</c:when>
                                <c:when test="${inquiry.catNo == 5}">예약문의</c:when>
                                <c:when test="${inquiry.catNo == 6}">정산문의</c:when>
                                <c:when test="${inquiry.catNo == 7}">기타문의</c:when>
                                <c:otherwise>분류 없음 (${inquiry.catNo})</c:otherwise>
                            </c:choose>
                        </td>
                        
                        
             
                        <td style="text-align: left;">
<!--                             *** 주석 해제: 제목 링크 *** 왼쪽정렬 적용 -->
                            <a href="${pageContext.request.contextPath}/admin/adminQADetail.do?inquiryNo=${inquiry.inquiryNo}">
                                    <%-- 자바 코드로 직접 접근 --%>
        <%= ((kr.or.ddit.planit.vo.InquiryVo)pageContext.findAttribute("inquiry")).getQTitle() %>
    
    
<%--                                 <c:out value="${inquiry.qTitle}" /> --%>
                            </a>
                        </td>

                        <td><c:out value="${inquiry.writerName}" /></td>
                        
                        
<%-- 									<td>${inquiry.qDate}</td>                         --%>
                        <td>
<!--                             *** 주석 해제: 작성일 포맷 *** -->
<%--                             <c:catch var="parseExQ"> --%>
<%--                                 <fmt:parseDate value="${inquiry.qDate}" pattern="yyyy-MM-dd HH:mm:ss" var="parsedQDate" type="both"/> --%>
<%--                                 <fmt:formatDate value="${parsedQDate}" pattern="yyyy.MM.dd"/> --%>
<%--                             </c:catch> --%>
<%--                             <c:if test="${not empty parseExQ}">${inquiry.qDate}</c:if> --%>
                        </td>


<!--                         <td> -->
<%--                             *** 주석 해제: 답변일 포맷 *** --%>
<%--                             <c:if test="${not empty inquiry.aDate}"> --%>
<%--                                  <c:catch var="parseExA"> --%>
<%--                                     <fmt:parseDate value="${inquiry.aDate}" pattern="yyyy-MM-dd HH:mm:ss" var="parsedADate" type="both"/> --%>
<%--                                     <fmt:formatDate value="${parsedADate}" pattern="yyyy.MM.dd"/> 형식 변경 --%>
<%--                                  </c:catch> --%>
<%--                                  <c:if test="${not empty parseExA}">${inquiry.aDate}</c:if> 파싱 실패 시 원본 --%>
<%--                             </c:if> --%>
<%--                             <c:if test="${empty inquiry.aDate}">-</c:if> 답변 없으면 '-' --%>
<!--                         </td> -->
<!--                         <td> -->
<%--                             *** 주석 해제: 답변 상태 *** --%>
<%--                             <c:choose> --%>
<%--                                 <c:when test="${not empty inquiry.aDate}"> --%>
<!--                                     <span class="status-answered">답변완료</span> -->
<%--                                 </c:when> --%>
<%--                                 <c:otherwise> --%>
<!--                                     <span class="status-unanswered">미답변</span> -->
<%--                                 </c:otherwise> --%>
<%--                             </c:choose> --%>
<!--                         </td> -->
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div> <%-- table-wrapper 끝 --%>
</div> <%-- container 끝 --%>

</body>
</html>