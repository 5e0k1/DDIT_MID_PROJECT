<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
<script
	src="https://cdnjs.cloudflare.com/ajax/libs/Sortable/1.15.0/Sortable.min.js"></script>

<script>
orderData = [];

function addBannerRow() {
  const index = $('#bannerList tbody tr').length + 1;
  const row = `
    <tr>
      <td>\${index}</td>
      <td><input type="file" class="banner-input image-upload" accept="image/*"></td>
      <td><input type="text" class="banner-input" placeholder="배너명"></td>
      <td>
        <select class="banner-select">
          <option value="이벤트">이벤트</option>
          <option value="장소정보">장소정보</option>
        </select>
      </td>
      <td>-</td>
      <td>
        <button class="banner-btn btn-add-temp">등록</button>
        <button class="banner-btn btn-delete">취소</button>
      </td>
    </tr>
  `;
  $('#bannerList tbody').append(row);
}

function loadBannerList() {
  $.ajax({
    url: '/PlanIt/admin/loadBannerList.do',
    method: 'GET',
    success: function(data) {
      const tbody = $('#bannerList tbody');
      tbody.empty();
      orderData.length = 0; // 게시 순서 초기화

      data.forEach((item, index) => {
        const imgPath = "/upload/" + item.bannerUrl;
        const type = item.bannerType == 1 ? '이벤트' : '장소정보';

        // 목록에 출력
        tbody.append(`
          <tr>
            <td>\${index + 1}</td>
            <td><img src='\${imgPath}' class="banner-thumb"></td>
            <td>\${item.bannerName}</td>
            <td>\${type}</td>
            <td>\${item.bannerRegDate}</td>
            <td>
              <button class="banner-btn btn-post" data-name="\${item.bannerName}" data-type="\${type}">게시</button>
              <button class="banner-btn btn-edit" data-id="\${item.id}">삭제</button>
            </td>
          </tr>
        `);

        // 이미 게시된 배너라면 orderData에 추가
        if (item.bannerStatus == 1) {
          orderData.push({
            name: item.bannerName,
            type: type,
            order: item.order
          });
        }
      });

      // 게시된 순서대로 정렬 후 오른쪽 게시 순서 테이블 갱신
      orderData.sort((a, b) => a.order - b.order);
      refreshOrderTable();
    }
  });
}

function refreshOrderTable() {
  const type = $('input[name="typeFilter"]:checked').val();
  const filtered = orderData.filter(item => item.type === type);

  // 순서 재정렬
  filtered.sort((a, b) => a.order - b.order);
  filtered.forEach((item, index) => {
    item.order = index + 1;
  });

  const tbody = $('#orderTable tbody');
  tbody.empty();
  filtered.forEach((item, i) => {
    tbody.append(`
      <tr data-type="\${item.type}">
        <td>\${i + 1}</td>
        <td>\${item.name}</td>
        <td><button class="banner-btn btn-delete">삭제</button></td>
      </tr>
    `);
  });

  new Sortable(document.querySelector('#orderTable tbody'), {
    animation: 150,
    onEnd(evt) {
      const newOrder = [];
      $('#orderTable tbody tr').each(function(index) {
        const name = $(this).find('td').eq(1).text();
        const type = $(this).data('type');
        const item = orderData.find(b => b.name === name && b.type === type);
        if (item) {
          item.order = index + 1;
          newOrder.push(item);
        }
      });
      orderData.length = 0;
      newOrder.forEach(item => orderData.push(item));
      refreshOrderTable();
    }
  });
}

$(function() {
  loadBannerList();

  // 등록 버튼
  $(document).on('click', '.btn-add-temp', function() {
    const row = $(this).closest('tr');
    const name = row.find('input[type="text"]').val();
    const type = row.find('select').val();
    const file = row.find('input[type="file"]')[0].files[0];

    if (!name || !file) {
      alert('배너명과 이미지를 입력하세요.');
      return;
    }

    const formData = new FormData();
    formData.append('bannerName', name);
    formData.append('bannerType', type);
    formData.append('image', file);

    $.ajax({
      url: '/PlanIt/admin/insertBanner.do',
      type: 'POST',
      data: formData,
      contentType: false,
      processData: false,
      success: function() {
        alert('등록 완료');
        loadBannerList();
      },
      error: function() {
        alert('등록 실패');
      }
    });
  });

  // 게시 버튼
  $(document).on('click', '.btn-post', function() {
    const name = $(this).data('name');
    const type = $(this).data('type');

    if (!orderData.some(item => item.name === name && item.type === type)) {
      orderData.push({
        name,
        type,
        order: orderData.length + 1
      });
      refreshOrderTable();
    }
  });

  // 삭제 버튼
  $(document).on('click', '.btn-delete', function() {
    const row = $(this).closest('tr');
    const name = row.find('td').eq(1).text();
    const index = orderData.findIndex(b => b.name === name);
    if (index > -1) orderData.splice(index, 1);
    row.remove();
    refreshOrderTable();
  });

  // 저장 버튼
  $(document).on('click', '.btn-save', function() {
  const dataToSend = [];

  $('#orderTable tbody tr').each(function(index) {
    const name = $(this).find('td').eq(1).text();
    const type = $(this).data('type');
    const order = index + 1;

    dataToSend.push({
      name: name,
      type: type,
      order: order
    });
  });

  $.ajax({
    url: '/PlanIt/admin/saveBannerOrder.do',
    method: 'POST',
    contentType: 'application/json',
    data: JSON.stringify(dataToSend),
    success: function() {
      alert('게시 순서 저장 완료');
    },
    error: function() {
      alert('저장 실패');
    }
  });
});

  // 필터 변경 시 테이블 갱신
  $('input[name="typeFilter"]').change(function() {
    refreshOrderTable();
  }).trigger('change');
});
</script>
<div class="bannerInsert">
	<h1 class="banner-title">배너 관리</h1>
	<div class="banner-container">
		<div class="banner-panel">
			<h2>배너 리스트</h2>
			<table id="bannerList" class="banner-table">
				<thead>
					<tr>
						<th>NO</th>
						<th>배너사진</th>
						<th>배너명</th>
						<th>유형</th>
						<th>등록일</th>
						<th>비고</th>
					</tr>
				</thead>
				<tbody></tbody>
			</table>
			<button class="banner-btn btn-add" onclick="addBannerRow()">+</button>
		</div>

		<div class="banner-panel">
			<h2>배너 게시 순서</h2>
			<div class="radio-group">
				<label><input type="radio" name="typeFilter" value="이벤트"
					checked> 이벤트</label> <label><input type="radio"
					name="typeFilter" value="장소정보"> 장소 정보</label>
			</div>
			<table id="orderTable" class="banner-table">
				<thead>
					<tr>
						<th>순서</th>
						<th>배너명</th>
						<th>상태</th>
					</tr>
				</thead>
				<tbody class="sortable">
				</tbody>
			</table>
			<button class="banner-btn btn-save">저장</button>
		</div>
	</div>
</div>

<style>
.bannerInsert {
	margin: 120px;
}

thead {
	background-color: #F5F2EF;
}

tbody {
	background-color: #FCFAF8;
}

body {
	font-family: 'Pretendard', sans-serif;
	background-color: #fcf9f4;
	padding: 20px;
	margin-top: 50px;
	padding-left: 110px;
}

.banner-container {
	display: flex;
	justify-content: space-between;
	gap: 10px;
}

.banner-panel {
	background: white;
	border-radius: 10px;
	padding: 15px;
	box-shadow: 0 1px 5px rgba(0, 0, 0, 0.1);
	width: 48%;
	font-size: 14px;
}

.banner-title {
	font-size: 22px;
	font-weight: bold;
	margin-bottom: 25px;
	padding: 20px;
}

.banner-panel h2 {
	font-size: 16px;
}

.banner-table {
	width: 100%;
	border-collapse: collapse;
}

.banner-table th, .banner-table td {
	padding: 6px;
	border: 1px solid #ddd;
	text-align: center;
	font-size: 14px;
}

.banner-input, .banner-select {
	width: 80%;
	padding: 2px;
	font-size: 12px;
}

.banner-btn {
	padding: 4px 8px;
	font-size: 13px;
	border: none;
	border-radius: 4px;
	cursor: pointer;
	margin-top: 5px;
	background-color: #5a3e2b;
	color: white;
}

.btn-add {
	background: #5a3e2b;
	color: white;
}

.btn-save {
	background: #5a3e2b;
	color: white;
	float: right;
	margin-top: 8px;
}

.btn-edit {
	background: #f08080;
}

.btn-delete {
	background: #f08080;
	color: white;
}

.btn-attach {
	background: #5a3e2b;
	color: white;
}

.sortable tr:hover {
	cursor: pointer;
}

.banner-thumb {
	width: 150px;
	height: 80px;
	background: #ccc;
	margin: auto;
}

.radio-group {
	margin-bottom: 8px;
}
</style>
