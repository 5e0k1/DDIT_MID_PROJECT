<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>공지사항 수정: <c:out value="${notice.noticeTitle}"/></title>
<style>
    /* noticeForm.jsp 와 동일한 스타일 사용 */
    body { font-family: 'Malgun Gothic', Dotum, sans-serif; }
    .notice-container {
        width: 90%; max-width: 960px; background-color: #fff;
        border: 1px solid #e0e0e0; border-radius: 8px;
        padding: 25px 35px; box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
        margin: 20px auto;
    }
    .notice-title {
        text-align: center; font-size: 24px; font-weight: bold;
        color: #5a4a3a; margin-bottom: 30px;
    }
    .form-table {
        width: 100%; border-collapse: collapse; border: 1px solid #ddd;
        margin-bottom: 25px; font-size: 14px; table-layout: fixed;
    }
    .form-table th, .form-table td {
        border: 1px solid #e0e0e0; padding: 10px 12px;
        vertical-align: middle; color: #333; height: 38px;
    }
    .form-table th {
        background-color: #f7f7f2; font-weight: 600; color: #444;
        text-align: center; width: 15%;
    }
    .form-table td { width: 85%; padding-left: 15px; }
    .form-table input[type="text"], .form-table textarea, .form-table select { /* select 추가 */
        width: 98%; padding: 8px 10px; border: 1px solid #ccc;
        border-radius: 4px; font-size: 14px; box-sizing: border-box;
         height: 36px; /* select 높이 통일 */
    }
    .form-table textarea { min-height: 200px; resize: vertical; line-height: 1.6; height: auto;} /* textarea 높이 auto */
    .button-area {
        margin-top: 25px; display: flex; justify-content: space-between; align-items: center;
    }
    .action-button {
        background-color: #888; color: white; border: none; padding: 8px 18px;
        border-radius: 4px; cursor: pointer; font-size: 13px; font-weight: 500;
        text-decoration: none; display: inline-block; transition: background-color 0.2s ease;
        margin-left: 5px;
    }
    .action-button:first-child { margin-left: 0; }
    .action-button:hover { background-color: #666; }
    .submit-button { background-color: #5a4a3a; }
    .submit-button:hover { background-color: #483b2e; }
</style>

</head>
<body style="overflow-x: hidden"> <%-- 가로 스크롤 방지 --%>
	<%-- 주 콘텐츠 영역 --%>
	<div class="main-content-area">
		<div class="notice-container">
			<h1 class="notice-title">공지사항 수정</h1>

			<%-- 컨트롤러에서 notice 객체를 전달받지 못한 경우 --%>
			<c:if test="${empty notice}">
				<p style="color: red; text-align: center;">수정할 공지사항 정보를 불러올 수 없습니다.</p>
				<div class="button-area" style="justify-content: center;">
					<button type="button" class="action-button" onclick="location.href='<c:url value="/admin/notice/list.do"/>'">목록으로</button>
				</div>
			</c:if>

			<%-- notice 객체가 정상적으로 전달된 경우 수정 폼 표시 --%>
			<c:if test="${not empty notice}">
				<%-- 폼 시작: action은 수정 처리 컨트롤러 URL로 지정 --%>
				<form id="noticeForm" action="<c:url value='/admin/notice/update.do'/>" method="POST">
					<%-- 수정할 공지사항 번호를 숨겨진 필드로 전송 --%>
					<input type="hidden" name="noticeNo" value="${notice.noticeNo}">

					<table class="form-table">
						<tbody>
							<tr>
								<th>제목</th>
								<td>
									<input type="text" id="noticeTitle" name="noticeTitle" value="<c:out value='${notice.noticeTitle}'/>" required>
								</td>
							</tr>
							<tr>
								<th>내용</th>
								<td>
									<textarea id="noticeContent" name="noticeContent" required><c:out value='${notice.noticeContent}'/></textarea>
								</td>
							</tr>
                            <tr>
                                <th>분류</th>
                                <td>
                                    <select id="noticeCat" name="noticeCat" required>
                                        <option value="">-- 분류 선택 --</option>
                                        <%-- 기존 분류 값과 일치하는 옵션을 selected로 표시 --%>
                                        <option value="1" ${notice.noticeCat == 1 ? 'selected' : ''}>시스템</option>
                                        <option value="2" ${notice.noticeCat == 2 ? 'selected' : ''}>정산</option>
                                        <option value="3" ${notice.noticeCat == 3 ? 'selected' : ''}>일반</option>
                                        <%-- 필요에 따라 다른 분류 추가 --%>
                                    </select>
                                </td>
                            </tr>
                            <tr>
                                <th>게시 상태</th>
                                <td>
                                     <select id="noticeStatus" name="noticeStatus">
                                         <option value="1" ${notice.noticeStatus == 1 ? 'selected' : ''}>게시</option>
                                         <option value="0" ${notice.noticeStatus == 0 ? 'selected' : ''}>미게시</option>
                                     </select>
                                </td>
                            </tr>
						</tbody>
					</table>

					<%-- 버튼 영역 --%>
					<div class="button-area">
                        <%-- 취소 버튼 (상세 페이지로 돌아가기) --%>
						<button type="button" class="action-button" onclick="location.href='<c:url value="/admin/notice/detail.do?noticeNo=${notice.noticeNo}"/>'">취소</button>
						<div> <%-- 오른쪽 정렬 그룹 --%>
							<button type="submit" class="action-button submit-button">수정 완료</button>
						</div>
					</div>
				</form> <%-- 폼 끝 --%>
			</c:if> <%-- End of c:if test="${not empty notice}" --%>

		</div> <%-- container 끝 --%>
	</div> <%-- main-content-area 끝 --%>

	<%-- 유효성 검사 스크립트 (noticeForm.jsp와 동일하게 사용 가능) --%>
    <script>
        document.getElementById('noticeForm').addEventListener('submit', function(event) {
            const title = document.getElementById('noticeTitle').value.trim();
            const content = document.getElementById('noticeContent').value.trim();
            const category = document.getElementById('noticeCat').value;

            if (title === '') {
                alert('제목을 입력해주세요.');
                event.preventDefault();
                document.getElementById('noticeTitle').focus();
                return;
            }
            if (category === '') {
                alert('분류를 선택해주세요.');
                event.preventDefault();
                document.getElementById('noticeCat').focus();
                return;
            }
            if (content === '') {
                alert('내용을 입력해주세요.');
                event.preventDefault();
                document.getElementById('noticeContent').focus();
                return;
            }
        });
    </script>

</body>



</body>
</html>