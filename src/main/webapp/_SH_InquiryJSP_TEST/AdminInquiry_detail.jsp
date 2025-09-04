<%-- /_SH_InquiryJSP_TEST/AdminInquiry_detail.jsp --%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>관리자 - 문의 상세</title>
<style>
    /* 목록 페이지 스타일과 유사하게 적용 + PDF 레이아웃 반영 */
    body {
        font-family: "Noto Sans KR", sans-serif;
        background-color: #f8f6f2;
        margin: 0;
        padding: 20px;
    }
    .container {
        max-width: 900px;
        margin: 40px auto;
        background-color: #fffdf9; /* PDF 배경색과 유사하게 */
        padding: 40px;
        border-radius: 15px; /* PDF 모서리 둥글기 */
        box-shadow: 0 6px 15px rgba(0, 0, 0, 0.1); /* PDF 그림자 */
    }
    .title {
        text-align: center;
        font-size: 24px; /* PDF 크기와 유사하게 */
        font-weight: 600;
        color: #444; /* PDF 색상과 유사하게 */
        margin-bottom: 40px;
    }
    /* 섹션 헤더 스타일 */
    .section-header {
        font-size: 18px;
        font-weight: 600;
        color: #333;
        margin-bottom: 15px;
        padding-bottom: 10px;
        border-bottom: 1px solid #e0dacc;
    }
    /* 정보 표시 테이블 스타일 */
    .info-table {
        width: 100%;
        border-collapse: collapse;
        margin-bottom: 15px;
        font-size: 14px;
        border: 1px solid #e0dacc; /* 테이블 테두리 */
    }
    .info-table td {
        border: 1px solid #e0dacc; /* 셀 테두리 */
        padding: 10px 12px;
        vertical-align: middle;
    }
    .info-table .label { /* 라벨 셀 스타일 */
        background-color: #f7f5f1; /* PDF 라벨 배경색 */
        font-weight: 500;
        text-align: center;
        width: 100px; /* 라벨 너비 고정 (조절 가능) */
    }
    .info-table .value { /* 값 셀 스타일 */
        background-color: #fff;
        text-align: left;
        color: #555;
    }
    /* 내용 표시 스타일 */
    .content-label {
        font-weight: 500;
        margin-bottom: 8px;
        color: #333;
        display: inline-block; /* 테이블과 유사하게 */
        padding: 10px 12px;
        background-color: #f7f5f1;
        border: 1px solid #e0dacc;
        border-bottom: none; /* 아래 테두리 제거 */
        width: 100px;
        text-align: center;
        vertical-align: top; /* 내용과 라벨 상단 정렬 */
        box-sizing: border-box; /* padding 포함 너비 계산 */

    }
    .content-box {
        background-color: #fff;
        padding: 20px;
        border: 1px solid #e0dacc;
        border-radius: 0 0 8px 8px; /* 아래쪽 모서리만 둥글게 (선택적) */
        font-size: 15px;
        line-height: 1.7;
        white-space: pre-wrap;
        word-wrap: break-word;
        color: #333;
        min-height: 100px; /* 최소 높이 */
        margin-bottom: 30px;
    }
     /* 답변 내용 테이블 */
     .answer-table { margin-bottom: 8px; } /* 내용과 간격 */
     .answer-table .label { width: 100px; }
     .answer-table .value { background-color: #fff;}

    /* 답변 폼 스타일 */
    .answer-form-section { margin-top: 20px;}
    .form-group { margin-bottom: 15px; }
    .form-group label { display: block; margin-bottom: 8px; font-weight: 500; color: #555; font-size: 14px;}
    .form-group input[type="text"], .form-group textarea {
        width: calc(100% - 22px);
        padding: 10px;
        border: 1px solid #ccc;
        border-radius: 6px;
        font-size: 14px;
        font-family: inherit;
    }
    .form-group textarea { min-height: 150px; resize: vertical; }
    /* 버튼 스타일 */
    .actions { margin-top: 30px; text-align: center; } /* 버튼 중앙 정렬 */
    .actions button, .actions a {
        display: inline-block;
        padding: 8px 25px; /* PDF 버튼 크기와 유사하게 */
        margin: 0 5px; /* 버튼 간 간격 */
        text-decoration: none;
        border: 1px solid #bbb; /* PDF 버튼 테두리 */
        background-color: #e0e0e0; /* PDF 뒤로가기 버튼 색상 */
        color: #444; /* PDF 글자 색상 */
        cursor: pointer;
        border-radius: 5px; /* PDF 모서리 둥글기 */
        font-size: 14px;
        font-weight: 500;
        transition: background-color 0.2s ease;
    }
    .actions button { /* 답변 등록 버튼 스타일 */
        background-color: #8a704c; /* 예시 색상 */
        color: white;
        border-color: #8a704c;
    }
    .actions button:hover { background-color: #6b5637; border-color: #6b5637;}
    .actions a:hover { background-color: #d0d0d0; border-color: #aaa;}
    /* 에러 메시지 */
    .error-message { color: red; font-weight: bold; margin-bottom: 15px; text-align: center;}

</style>
</head>
<body>

<div class="container">
    <div class="title">문의 상세 조회</div>

    <c:if test="${not empty errorMessage}">
         <p class="error-message"><c:out value="${errorMessage}"/></p>
    </c:if>
    <c:if test="${param.error == 'invalidInput'}">
        <p class="error-message">입력값이 올바르지 않습니다. 답변 내용을 확인해주세요.</p>
    </c:if>

    <c:if test="${not empty inquiry}">
        <%-- 문의 내용 섹션 --%>
        <div class="section-header">문의 내용</div>
        <table class="info-table">
            <tr>
                <td class="label">제목</td>
                <td class="value" colspan="7"><c:out value="${inquiry.qTitle}" /></td> <%-- colspan 확인 --%>
            </tr>
            <tr>
                <td class="label">작성자</td>
                <td class="value"><c:out value="${inquiry.writerName}" /></td>
                <td class="label">고객 유형</td>
                <td class="value">
                    <c:choose>
                        <c:when test="${inquiry.userType == 'USER'}">회원</c:when>
                        <c:when test="${inquiry.userType == 'HOTEL'}">업체</c:when>
                        <c:otherwise>기타</c:otherwise>
                    </c:choose>
                </td>
                <td class="label">카테고리</td>
                 <td class="value">
                     <c:choose>
                        <c:when test="${inquiry.catNo == 1}">이용문의</c:when>
                        <c:when test="${inquiry.catNo == 2}">계정문의</c:when>
                        <c:when test="${inquiry.catNo == 3}">숙소/객실문의</c:when>
                        <c:when test="${inquiry.catNo == 4}">쿠폰문의</c:when>
                        <c:when test="${inquiry.catNo == 5}">예약문의</c:when>
                        <c:when test="${inquiry.catNo == 6}">정산문의</c:when>
                        <c:when test="${inquiry.catNo == 7}">기타문의</c:when>
                        <c:otherwise>시스템</c:otherwise> <%-- PDF에는 '시스템'으로 되어있음 --%>
                     </c:choose>
                 </td>
                <td class="label">문의일</td>
                <td class="value">
                    <c:catch var="parseExQ">
                        <fmt:parseDate value="${inquiry.qDate}" pattern="yyyy-MM-dd HH:mm:ss" var="parsedQDate" type="both"/>
                        <fmt:formatDate value="${parsedQDate}" pattern="yyyy-MM-dd"/> <%-- PDF 형식 --%>
                    </c:catch>
                    <c:if test="${not empty parseExQ}">${inquiry.qDate}</c:if>
                </td>
            </tr>
        </table>
        <div style="display: flex; align-items: flex-start;"> <%-- 라벨과 내용 상단 정렬 위한 flexbox --%>
             <div class="content-label">문의 내용</div>
             <%-- 내용 box를 테이블 셀처럼 보이게 할 수도 있음. 여기선 별도 div 사용 --%>
        </div>
         <div class="content-box">
            <c:out value="${inquiry.qContent}" escapeXml="false"/>
         </div>

        <%-- 답변 섹션 --%>
        <div class="section-header" style="margin-top: 30px;">답변 내용</div>
        <c:choose>
            <%-- Case 1: 답변 있음 --%>
            <c:when test="${not empty inquiry.aDate}">
                 <table class="info-table answer-table">
                    <c:if test="${not empty inquiry.aTitle}">
                         <tr>
                             <td class="label">제목</td>
                             <td class="value"><c:out value="${inquiry.aTitle}" /></td>
                         </tr>
                     </c:if>
                     <%-- PDF에는 답변일이 없음, 필요시 추가
                     <tr>
                        <td class="label">답변일</td>
                        <td class="value">
                            <c:catch var="parseExA">
                               <fmt:parseDate value="${inquiry.aDate}" pattern="yyyy-MM-dd HH:mm:ss" var="parsedADate" type="both"/>
                               <fmt:formatDate value="${parsedADate}" pattern="yyyy.MM.dd HH:mm"/>
                            </c:catch>
                            <c:if test="${not empty parseExA}">${inquiry.aDate}</c:if>
                        </td>
                     </tr>
                      --%>
                 </table>
                 <div style="display: flex; align-items: flex-start;">
                     <div class="content-label">답변 내용</div>
                 </div>
                 <div class="content-box">
                    <c:out value="${inquiry.aContent}" escapeXml="false"/>
                 </div>
                 <div class="actions">
                      <a href="${pageContext.request.contextPath}/admin/adminQAList.do">뒤로가기</a>
                 </div>
            </c:when>
            <%-- Case 2: 답변 없음 (폼 표시) --%>
            <c:otherwise>
                <div class="answer-form-section">
                    <form action="${pageContext.request.contextPath}/admin/adminQAWrite.do" method="post">
                        <input type="hidden" name="inquiryNo" value="${inquiry.inquiryNo}">

                        <div class="form-group">
                            <label for="aTitle">제목 (선택):</label>
                            <input type="text" id="aTitle" name="aTitle">
                        </div>

                        <div class="form-group">
                            <label for="aContent">답변내용 (필수):</label>
                            <textarea id="aContent" name="aContent" required placeholder="답변 내용을 입력하세요..."></textarea>
                        </div>

                        <div class="actions">
                            <button type="submit">답변 등록</button>
                            <a href="${pageContext.request.contextPath}/admin/adminQAList.do">뒤로가기</a>
                        </div>
                    </form>
                </div>
            </c:otherwise>
        </c:choose>

    </c:if>

    <c:if test="${empty inquiry and empty errorMessage}">
        <p style="text-align:center; color:red; margin-top: 30px;">문의 정보를 불러올 수 없습니다.</p>
         <div class="actions" style="text-align:center;">
             <a href="${pageContext.request.contextPath}/admin/adminQAList.do">뒤로가기</a>
         </div>
    </c:if>

</div> <%-- container 끝 --%>

</body>
</html>