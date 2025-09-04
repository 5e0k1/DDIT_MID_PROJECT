<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>공지사항 등록</title>
<style>
    /* noticeList.jsp 또는 noticeEditForm.jsp 와 동일한 스타일 사용 */
    body { font-family: 'Malgun Gothic', Dotum, sans-serif; }
    .notice-container { /* 클래스명 통일 (예시) */
        width: 90%; max-width: 960px; background-color: #fff;
        border: 1px solid #e0e0e0; border-radius: 8px;
        padding: 25px 35px; box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
        margin: 20px auto;
    }
    .notice-title { /* 클래스명 통일 (예시) */
        text-align: center; font-size: 24px; font-weight: bold;
        color: #5a4a3a; margin-bottom: 30px;
    }
    .form-table { /* 테이블 스타일 사용 (선택 사항) */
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
    .form-table input[type="text"], .form-table textarea {
        width: 98%; padding: 8px 10px; border: 1px solid #ccc;
        border-radius: 4px; font-size: 14px; box-sizing: border-box;
    }
    .form-table input[type="text"] { height: 36px; }
    .form-table textarea { min-height: 200px; resize: vertical; line-height: 1.6; }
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
<body>

	<%-- 주 콘텐츠 영역 --%>
	<div class="main-content-area">
		<div class="notice-container"> <%-- notice-edit-container 대신 통일된 이름 사용 --%>
			<h1 class="notice-title">공지사항 등록</h1> <%-- 제목 수정 --%>

			<%-- 폼 시작: action은 등록 처리 컨트롤러 URL로 지정 --%>
			<form id="noticeForm" action="<c:url value='/admin/notice/insert.do'/>" method="POST">

				<table class="form-table"> <%-- 테이블 레이아웃 적용 --%>
					<tbody>
						<tr>
							<th>제목</th>
							<td>
								<input type="text" id="noticeTitle" name="noticeTitle" required>
							</td>
						</tr>
						<tr>
							<th>내용</th>
							<td>
								<textarea id="noticeContent" name="noticeContent" required></textarea>
							</td>
						</tr>
                        <%-- 분류(Category) 선택 추가 --%>
                        <tr>
                            <th>분류</th>
                            <td>
                                <select id="noticeCat" name="noticeCat" required>
                                    <option value="">-- 분류 선택 --</option>
                                    <option value="1">시스템</option>
                                    <option value="2">정산</option>
                                    <option value="3">일반</option>
                                    <%-- 필요에 따라 다른 분류 추가 --%>
                                </select>
                            </td>
                        </tr>
					</tbody>
				</table>

				<%-- 버튼 영역 --%>
				<div class="button-area">
					<button type="button" class="action-button" onclick="location.href='<c:url value="/admin/notice/list.do"/>'">취소</button>
					<div> <%-- 오른쪽 정렬 그룹 --%>
						<button type="submit" class="action-button submit-button">등록 완료</button>
					</div>
				</div>
			</form> <%-- 폼 끝 --%>

		</div> <%-- container 끝 --%>
	</div> <%-- main-content-area 끝 --%>

	<%-- 간단한 폼 유효성 검사 스크립트 (선택 사항) --%>
	<script>
		document.getElementById('noticeForm').addEventListener('submit', function(event) {
			const title = document.getElementById('noticeTitle').value.trim();
			const content = document.getElementById('noticeContent').value.trim();
            const category = document.getElementById('noticeCat').value; // 분류 선택 값 확인

			if (title === '') {
				alert('제목을 입력해주세요.');
				event.preventDefault(); // 폼 제출 막기
				document.getElementById('noticeTitle').focus();
				return;
			}
            if (category === '') { // 분류 선택 여부 확인
                alert('분류를 선택해주세요.');
                event.preventDefault();
                document.getElementById('noticeCat').focus();
                return;
            }
			if (content === '') {
				alert('내용을 입력해주세요.');
				event.preventDefault(); // 폼 제출 막기
				document.getElementById('noticeContent').focus();
				return;
			}
		});
	</script>

</body>
</html>