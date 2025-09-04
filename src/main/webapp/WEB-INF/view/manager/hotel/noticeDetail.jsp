<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html>
<head>
<jsp:include page="/WEB-INF/view/temp/managertemp/prescript.jsp"></jsp:include>
<jsp:include page="/WEB-INF/view/temp/managertemp/top.jsp"></jsp:include>
<jsp:include page="/WEB-INF/view/temp/managertemp/sidebar.jsp"></jsp:include>
<meta charset="UTF-8">
<%-- 컨트롤러에서 전달된 notice 객체의 제목을 페이지 제목으로 사용 --%>
<title>공지사항 상세: <c:out value="${notice.noticeTitle}"/></title>
<style>
    /* 기본 스타일은 포함된 파일에 있을 수 있으므로 여기에 특정 스타일을 추가합니다 */
    body {
       background-color: #f9f7f2;
       margin: 0;
       padding: 200px;
       margin-left: 150px;
    }

    /* 주 콘텐츠 영역 스타일 */
    .notice-detail-container {
        width: 90%; /* 필요에 따라 너비 조정, 템플릿 콘텐츠 영역 기준 */
        max-width: 960px; /* 최대 너비 */
        background-color: #fff; /* 콘텐츠 상자의 흰색 배경 */
        border: 1px solid #e0e0e0;
        border-radius: 8px; /* 둥근 모서리 */
        padding: 25px 35px; /* 컨테이너 내부 패딩 */
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08); /* 은은한 그림자 */
        margin: 20px auto; /* 템플릿이 중앙 정렬하지 않는 경우 컨테이너 중앙 정렬 */
        /* 사이드바를 사용하는 경우 margin-left가 필요할 수 있으며, 이상적으로는 템플릿 CSS에서 처리됩니다 */
    }

    .notice-main-title { /* 맨 위의 "공지사항" 제목 스타일 */
        font-size: 20px;
        font-weight: bold;
        color: black; /* 어두운 갈색 */
        margin-bottom: 30px;
    }

    /* 메타데이터 테이블 스타일 */
    .detail-meta-table {
        width: 100%;
        border-collapse: collapse;
        border: 1px solid #ddd; /* 메타 테이블의 외부 테두리 */
        margin-bottom: 25px;
        font-size: 14px;
        table-layout: fixed; /* 일관된 열 너비 유지에 도움 */
    }

    .detail-meta-table th,
    .detail-meta-table td {
        border: 1px solid #e0e0e0; /* 셀의 밝은 회색 테두리 */
        padding: 10px 12px;
        vertical-align: middle;
        color: #333;
        height: 38px; /* 일관된 행 높이 */
        overflow: hidden; /* 콘텐츠 넘침 문제 방지 */
        text-overflow: ellipsis; /* 내용이 너무 길면 줄임표(...) 추가 */
        white-space: nowrap; /* 내용을 한 줄로 유지 */
    }

    .detail-meta-table th {
        background-color: #f7f7f2; /* 헤더 셀을 위한 매우 밝은 베이지/회색 */
        font-weight: 600;
        color: #444;
        text-align: center;
    }

    /* 두 번째 행의 열 너비 */
    .detail-meta-table .label-author,
    .detail-meta-table .label-category,
    .detail-meta-table .label-date,
    .detail-meta-table .label-views {
         width: 13%; /* 필요에 따라 조정 */
    }
    .detail-meta-table .value-author,
    .detail-meta-table .value-category,
    .detail-meta-table .value-date,
    .detail-meta-table .value-views {
         width: 12%; /* 필요에 따라 조정 */
         text-align: left;
         padding-left: 15px;
    }

     /* 제목 행의 특정 스타일 */
    .detail-meta-table .label-title {
         width: 13%; /* 다른 레이블과 맞춤 */
    }
     .detail-meta-table .value-title {
         text-align: left;
         padding-left: 15px;
         white-space: normal; /* 긴 제목이 줄바꿈되도록 허용 */
         /* 제목은 길 수 있으므로 넘침 방지 해제 또는 조정 */
         overflow: visible;
         text-overflow: clip;
     }

    /* 내용 영역 스타일 */
    .content-label {
        font-size: 14px;
        font-weight: 600;
        color: #444;
        margin-bottom: 10px;
    }

    .content-box {
        border: 1px solid #e0e0e0;
        background-color: #fff; /* 흰색 배경 확인 */
        min-height: 250px; /* 내용 영역 최소 높이 */
        padding: 20px;
        font-size: 14px;
        line-height: 1.7; /* 줄 간격 */
        color: #333;
        /* white-space: pre-wrap; 내용의 공백과 줄바꿈을 유지하며 자동 줄바꿈 */
    }

    /* 버튼 영역 스타일 */
    .button-area {
        margin-top: 25px;
        display: flex; /* 정렬을 위해 flexbox 사용 */
        justify-content: space-between; /* 항목을 양 끝으로 밀어냄 */
        align-items: center; /* 높이가 다른 경우 항목을 세로로 정렬 */
    }

    .action-button { /* 버튼 공통 스타일 */
        background-color: #888; /* 회색 배경 */
        color: white;
        border: none;
        padding: 8px 18px;
        border-radius: 4px;
        cursor: pointer;
        font-size: 13px;
        font-weight: 500;
        text-decoration: none; /* <a> 사용 시 밑줄 제거 */
        display: inline-block; /* <a>의 패딩/마진에 중요 */
        transition: background-color 0.2s ease;
        margin-left: 5px; /* 오른쪽 버튼들 사이 간격 */
    }
    .action-button:first-child { /* 그룹 내 첫번째 버튼 왼쪽 마진 제거 */
        margin-left: 0;
    }

    .action-button:hover {
        background-color: #666; /* 마우스 올리면 더 어두운 회색 */
    }
</style>
</head>
<body style="overflow-x: hidden"><%-- 가로 스크롤 방지 --%>
	

    <%-- ***** 주 콘텐츠 영역 ***** --%>
    <%-- 이 div는 템플릿 구조에 의해 제공될 수 있습니다 --%>
    <%-- 그렇다면 템플릿의 콘텐츠 div 내부에 notice-detail-container를 배치하십시오 --%>
    <div class="main-content-area"> <%-- 예시 클래스, 템플릿이 다른 것을 사용하는 경우 조정 --%>

        <div class="notice-detail-container">
            <h1 class="notice-main-title">공지사항</h1>

            <%-- 컨트롤러에서 전달된 notice 객체가 있는지 확인 --%>
            <c:if test="${empty notice}">
                <p style="color: red;">요청하신 공지사항 정보를 찾을 수 없습니다.</p>
                <%-- 목록으로 돌아가는 버튼만 표시 --%>
                <div style="text-align: center; margin-top: 20px;"> <%-- 오류 시 버튼 중앙 정렬 --%>
                    <button type="button" class="action-button" onclick="location.href='<c:url value="/manager/mainContent.do?target=공지사항"/>'">목록으로</button>
                </div>
            </c:if>

            <%-- notice 객체가 있을 경우 상세 내용 표시 --%>
            <c:if test="${not empty notice}">
                <%-- 메타데이터 테이블 --%>
                <table class="detail-meta-table">
                    <tbody>
                        <tr>
                            <th class="label-title">글 제목</th>
                            <td colspan="7" class="value-title"><c:out value="${notice.noticeTitle}"/></td>
                        </tr>
                        <tr>
                            <th class="label-author">작성자</th>
                            <%-- 작성자 정보가 notice 객체에 있다면 ${notice.authorName} 등으로 표시합니다. --%>
                            <%-- 없다면 '관리자' 등 고정값 또는 다른 로직이 필요합니다. --%>
                            <td class="value-author">관리자</td>
                            <th class="label-category">분류</th>
                            <%-- 분류 정보가 notice 객체에 있다면 ${notice.categoryName} 등으로 표시합니다. --%>
                            <%-- 없다면 '시스템' 등 고정값 또는 다른 로직이 필요합니다. --%>
                            <td class="value-category">시스템</td>
                            <th class="label-date">작성일</th>
                            <%-- 날짜 형식을 원하면 fmt 태그 사용 가능: <fmt:formatDate value="${notice.noticeRegDate}" pattern="yyyy-MM-dd HH:mm"/> --%>
                            <td class="value-date"><c:out value="${notice.noticeRegDate}"/></td>
                            <th class="label-views">조회수</th>
                            <td class="value-views">${notice.noticeCnt}</td>
                        </tr>
    
                    </tbody>
                </table>

                <%-- 내용 영역 --%>
                <div class="content-label">공지사항 내용</div>
                <div class="content-box">
                    <%-- CLOB/TEXT 데이터의 줄바꿈 등을 HTML <br> 태그로 변환하여 표시 (선택 사항) --%>
                    <%-- 여기서는 CSS의 white-space 속성으로 처리합니다. --%>
                    <div style="white-space: pre-wrap;"><c:out value="${notice.noticeContent}" escapeXml="false"/></div>
                    <%-- 중요: escapeXml="false"는 내용에 HTML 태그가 포함될 경우 그대로 렌더링하므로 XSS(Cross-Site Scripting) 공격에 취약할 수 있습니다. --%>
                    <%-- 내용에 HTML 입력을 허용하지 않는다면 escapeXml="true"(기본값) 또는 <c:out>만 사용하는 것이 안전합니다. --%>
                    <%-- HTML 입력을 허용해야 한다면, 서버단에서 저장 전에 XSS 필터링 라이브러리(예: Naver Lucy-XSS-Filter)를 사용하여 안전하게 처리하는 것을 강력히 권장합니다. --%>
                </div>

                <%-- 버튼 영역 --%>
                <div class="button-area">
                    <%-- 왼쪽 버튼 (목록으로) --%>
                    <button type="button" class="action-button" onclick="location.href='<c:url value="/manager/mainContent.do?target=공지사항"/>'">목록으로</button>

                    <%-- 오른쪽 버튼 그룹 (수정, 삭제) --%>
                    <%-- <div>
                        <button type="button" class="action-button" onclick="location.href='<c:url value="/admin/notice/form.do?noticeNo=${notice.noticeNo}"/>'">수정</button>
                        삭제 버튼 (클릭 시 확인 절차 추가됨)
                        <button type="button" class="action-button" onclick="confirmDelete('${notice.noticeNo}')">삭제</button>
                    </div> --%>
                </div>
            </c:if> <%-- End of c:if test="${not empty notice}" --%>

        </div> <%-- End notice-detail-container --%>

    </div> <%-- End main-content-area (템플릿 구조에 따라 조정 필요) --%>

    <%-- 템플릿의 일부인 경우 하단 스크립트 또는 푸터 포함 --%>
    <%-- <jsp:include page="/WEB-INF/view/temp/admintemp/footer.jsp"></jsp:include> --%>

    <script>
        // 삭제 확인 함수
        function confirmDelete(noticeNo) {
            // 사용자에게 정말 삭제할 것인지 확인하는 대화상자를 띄웁니다.
            if (confirm(noticeNo + "번 공지사항을 정말 삭제하시겠습니까?")) {
                // '확인'을 누르면 삭제를 처리할 URL로 데이터를 전송합니다.
                // GET 방식보다는 POST 방식이 URL에 정보가 노출되지 않아 더 안전합니다.

                // 동적으로 form 요소를 생성하여 POST 방식으로 데이터를 전송하는 방법:
                const form = document.createElement('form'); // form 요소 생성
                form.method = 'POST'; // 전송 방식 설정
                form.action = '<c:url value="/admin/notice/delete.do"/>'; // 삭제 요청을 처리할 서버의 URL

                // 삭제할 공지사항 번호(noticeNo)를 담을 input 요소 생성 (hidden 타입)
                const input = document.createElement('input');
                input.type = 'hidden'; // 화면에는 보이지 않음
                input.name = 'noticeNo'; // 서버에서 받을 파라미터 이름
                input.value = noticeNo; // 전달할 값 (공지사항 번호)
                form.appendChild(input); // form 안에 input 추가

                // 생성된 form을 body에 임시로 추가
                document.body.appendChild(form);
                // form 제출 (서버로 데이터 전송)
                form.submit();
            }
            // '취소'를 누르면 아무 작업도 하지 않습니다.
        }
    </script>

</body>








</html>