<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<script src="/PlanIt/resource/js/jquery-3.7.1.js"></script>

<script>
$(function(){
	let placeData = []; // 전체 장소 리스트 저장
	const itemsPerPage = 10;
	let currentPage = 1; // 현재 페이지

	// 처음 페이지 로딩 시 데이터 불러오기
	$.ajax({
		url: '/PlanIt/admin/PlaceList.do',
		method: 'POST',
		success: function(res){
			placeData = res; // 전체 데이터 저장
			renderPage(1);   // 1페이지 렌더링
			renderPagination(); // 페이지 버튼 그리기
		},
		error: function(xhr){
			alert("불러오기 실패: " + xhr.status);
		}
	});

	// 페이지별 렌더링 함수
	function renderPage(page){
		const start = (page - 1) * itemsPerPage;
		const end = start + itemsPerPage;
		const list = placeData.slice(start, end);

		const body = $("#placeListBody");
		body.empty();

		list.forEach((item, index) => {
			const row = `
				<tr>
					<td>\${start + index + 1}</td>
					<td>\${item['지역자치도']}</td>
					<td>\${item['시']}</td>
					<td>\${item['상세주소']}</td>
					<td>\${item['장소명']}</td>
					<td>\${item['분류']}</td>
				</tr>
			`;
			body.append(row);
		});
	}

	// 페이지 버튼 생성 함수 (10개씩 보여주기 + 이전/다음)
	function renderPagination(){
		const totalPages = Math.ceil(placeData.length / itemsPerPage);
		const pagination = $("#pagination");
		pagination.empty();

		const maxButtons = 10;
		const pageGroup = Math.floor((currentPage - 1) / maxButtons);
		const startPage = pageGroup * maxButtons + 1;
		let endPage = startPage + maxButtons - 1;
		if (endPage > totalPages) endPage = totalPages;

		// 이전 버튼
		if (startPage > 1) {
			pagination.append(`<span class="page-btn" data-page="\${startPage - 1}">이전</span>`);
		}

		// 페이지 숫자 버튼
		for (let i = startPage; i <= endPage; i++) {
			const activeClass = (i === currentPage) ? "active" : "";
			const pageBtn = `<span class="page-btn \${activeClass}" data-page="\${i}">${i}</span>`;
			pagination.append(pageBtn);
		}

		// 다음 버튼
		if (endPage < totalPages) {
			pagination.append(`<span class="page-btn" data-page="\${endPage + 1}">다음</span>`);
		}
	}

	// 페이지 버튼 클릭 이벤트
	$(document).on('click', '.page-btn', function(){
		const page = $(this).data('page');
		currentPage = page;
		renderPage(page);
		renderPagination();
	});
});
</script>

<div class="placeManagement">
	<h1 class="place-title">장소 관리</h1>

	<div class="place-container">
		<!-- 장소 리스트 -->
		<div class="place-list-section">
			<h2 class="section-title">장소 리스트</h2>

			<div class="filter-bar">
				<select>
					<option>지역자치도</option>
				</select> 
				<select>
					<option>시</option>
				</select>
				<div class="sort-button">이름 순 ▼</div>
			</div>

			<table class="place-table">
				<thead>
					<tr>
						<th>번</th>
						<th>지역자치도</th>
						<th>시</th>
						<th>상세주소</th>
						<th>장소명</th>
						<th>분류</th>
					</tr>
				</thead>
				<tbody id="placeListBody">
					<!-- 여기에 동적 삽입 -->
				</tbody>
			</table>

			<div id="pagination" style="margin-top: 15px; text-align: center;"></div>

			<button class="register-button">장소 등록</button>
		</div>

		<!-- 장소 등록 -->
		<div class="place-form-section">
			<h2 class="section-title">장소 등록</h2>

			<div class="photo-placeholder"></div>
			<button class="photo-button">사진 첨부</button>

			<div class="form-group">
				<label>장소명</label> 
				<input type="text" placeholder="장소명을 입력하세요.">
			</div>

			<div class="form-group">
				<label>연락처</label> 
				<input type="text" placeholder="연락처를 입력하세요.">
			</div>

			<div class="form-group">
				<label>주소</label>
				<div class="postal-row">
					<input type="text" placeholder="우편번호">
					<button class="postal-button">우편번호 찾기</button>
				</div>
				<input type="text" placeholder="일반 주소" class="mt-6"> 
				<input type="text" placeholder="상세주소를 입력하세요." class="mt-6">
			</div>

			<div class="form-group">
				<label>분류</label> 
				<select>
					<option>명소</option>
				</select>
			</div>

			<button class="submit-button">등록</button>
		</div>
	</div>
</div>

<style>
.place-title {
	font-size: 22px;
	font-weight: bold;
	margin-bottom: 25px; 
	padding: 20px;
}
.placeManagement {
	margin: 120px;
}
.place-container {
	display: flex;
	gap: 40px;
}
.place-list-section, .place-form-section {
	background: white;
	padding: 30px;
	border-radius: 12px;
	box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
}
.place-list-section {
	flex: 1;
}
.place-form-section {
	width: 360px;
}
.section-title {
	font-size: 18px;
	margin-bottom: 20px;
}
.filter-bar {
	margin-bottom: 10px;
}
.sort-button {
	float: right;
}
.place-table {
	width: 100%;
	border-collapse: collapse;
	font-size: 14px;
	background: #fff;
}
.place-table th, .place-table td {
	border: 1px solid #ddd;
	padding: 8px;
	text-align: center;
}
.place-table thead {
	background: #f2ede7;
}
.register-button {
	margin-top: 10px;
	float: right;
	background: #5e4034;
	color: #fff;
	padding: 6px 14px;
	border: none;
	border-radius: 6px;
}
.photo-placeholder {
	background: #ddd;
	width: 100%;
	height: 180px;
	margin-bottom: 10px;
}
.photo-button {
	background: #5e4034;
	color: #fff;
	padding: 6px 12px;
	border: none;
	border-radius: 6px;
	margin-bottom: 20px;
}
.form-group {
	margin-bottom: 10px;
}
.form-group label {
	display: block;
	margin-bottom: 4px;
	font-weight: 500;
}
.form-group input, .form-group select {
	width: 100%;
	padding: 6px;
	box-sizing: border-box;
}
.postal-row {
	display: flex;
	gap: 5px;
	margin-top: 4px;
}
.postal-button {
	background: #d4b8a3;
	border: none;
	padding: 6px 10px;
	width: 170px;
	border-radius: 5px;
}
.mt-6 {
	margin-top: 6px;
}
.submit-button {
	width: 100%;
	background: #5e4034;
	color: #fff;
	padding: 10px;
	border: none;
	border-radius: 6px;
	margin-top: 20px;
}
.page-btn {
	display: inline-block;
	margin: 0 5px;
	padding: 3px 5px;
	background: #eee;
	border-radius: 4px;
	cursor: pointer;
	color: #black;
	font-weight: bold;
}
.page-btn.active {
	background: #5e4034;
	color: #fff;
	font-weight: bold;
}
</style>
