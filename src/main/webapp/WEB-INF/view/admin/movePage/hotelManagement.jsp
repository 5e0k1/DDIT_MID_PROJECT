<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<script src="/PlanIt/resource/js/jquery-3.7.1.js"></script>
<script>
$(document).ready(function () {
    let hotelData = [];
    let currentPage = 1;
    const itemsPerPage = 5;

    function convertStatus(code) {
        switch (code) {
            case 0: return "삭제";
            case 1: return "정상운영";
            case 2: return "등록신청";
            case 3: return "삭제신청";
            default: return "알 수 없음";
        }
    }

    function renderPagination(totalItems) {
        const totalPages = Math.ceil(totalItems / itemsPerPage);
        const paginationContainer = $('#pagination');
        paginationContainer.empty();

        const maxVisiblePages = 5;
        const currentGroup = Math.ceil(currentPage / maxVisiblePages);
        const startPage = (currentGroup - 1) * maxVisiblePages + 1;
        let endPage = startPage + maxVisiblePages - 1;
        if (endPage > totalPages) endPage = totalPages;

        if (startPage > 1) {
            paginationContainer.append(`<button class="page-btn prev-group" data-page="\${startPage - 1}">이전</button>`);
        }

        for (let i = startPage; i <= endPage; i++) {
            paginationContainer.append(`<button class="page-btn\${i === currentPage ? ' active' : ''}" data-page="\${i}">\${i}</button>`);
        }

        if (endPage < totalPages) {
            paginationContainer.append(`<button class="page-btn next-group" data-page="\${endPage + 1}">다음</button>`);
        }

        $('.page-btn').off('click').on('click', function () {
            currentPage = parseInt($(this).data('page'));
            applyFilter();
        });
    }

    function renderHotels(data) {
        const hotelList = $('#hotel-list');
        hotelList.empty();

        const totalItems = data.length;
        const totalPages = Math.ceil(totalItems / itemsPerPage);
        if (currentPage > totalPages) currentPage = totalPages > 0 ? totalPages : 1;

        const startIndex = (currentPage - 1) * itemsPerPage;
        const endIndex = startIndex + itemsPerPage;
        const paginatedItems = data.slice(startIndex, endIndex);

        if (paginatedItems.length === 0) {
            hotelList.append('<div>표시할 숙소가 없습니다.</div>');
            $('#pagination').empty();
            return;
        }

        paginatedItems.forEach(hotel => {
            const imgPath = "/upload/" + hotel.HOTEL_IMAGE;
            const statusText = convertStatus(hotel.HOTEL_STATUS);
            const card = $(`
                <div class="hotel-card">
                    <img src="\${imgPath}" class="hotel-image">
                    <div class="hotel-info">
                        <h3 class="hotel-name">\${hotel.HOTEL_NAME}</h3>
                        <p>주소: \${hotel.HOTEL_ADDR1}</p>
                        <p>전화번호: \${hotel.HOTEL_PHONE}</p>
                        <p class="hotel-status hotel-status-\${statusText}">상태: \${statusText}</p>
                    </div>
                    <button class="hotel-btn" data-no="\${hotel.HOTEL_NO}">상세보기</button>
                </div>
            `);
            card.find('.hotel-btn').on('click', function () {
                showHotelDetail($(this).data('no'));
            });
            hotelList.append(card);
        });

        renderPagination(totalItems);
    }

    function applyFilter() {
        const selectedStatus = $('.status-filter.active').data('status');
        const filtered = selectedStatus == undefined || selectedStatus == ""
            ? hotelData
            : hotelData.filter(h => h.HOTEL_STATUS == selectedStatus);

        renderHotels(filtered);
    }

    $('.status-filter').on('click', function () {
        $('.status-filter').removeClass('active');
        $(this).addClass('active');
        currentPage = 1;
        applyFilter();
    });

    function fetchHotelList() {
        $.ajax({
            url: '/PlanIt/admin/hotelList.do',
            method: 'POST',
            dataType: 'json',
            success: function (data) {
                hotelData = data;
                applyFilter();
            },
            error: function (xhr, status, error) {
                
            }
        });
    }

    function showHotelDetail(hotelNo) {
        $.ajax({
            url: '/PlanIt/admin/HotelDetail.do',
            type: 'POST',
            data: { hotelNo },
            dataType: 'json',
            success: function (h) {
                $('#m-hotelName').text(h.HOTEL_NAME).data('hotelNo', h.HOTEL_NO);
                $('#m-businessNumber').text(h.HOTEL_BR_NO);
                $('#m-address').text(h.HOTEL_ADDR1);
                $('#m-owner').text(h.COM_NAME);
                $('#m-phone').text(h.HOTEL_PHONE);
                $('#m-regDate').text(h.HOTEL_REG);
                $('#m-rate').text(h.HOTEL_RATE);
                $('#m-status').text(convertStatus(h.HOTEL_STATUS));
                $('#m-content').text(h.HOTEL_CONTENT);
                $('#m-reserveNotice').text(h.HOTEL_RESERVE_NOTICE);
                $('#m-hotelImage').attr('src', "/upload/" + h.HOTEL_IMAGE);
                $('#hotelModal').fadeIn();
            },
            error: function () {
                alert('상세 정보 불러오기 실패');
            }
        });
    }

    window.closeModal = function () {
        $('#hotelModal').fadeOut();
    }

    $('#deleteBtn').on('click', function () {
        const hotelNo = $('#m-hotelName').data('hotelNo');
        $.ajax({
            url: '/PlanIt/admin/updateHotelStatus.do',
            type: 'POST',
            data: { hotelNo, status: 0 },
            success: function () {
                alert("삭제되었습니다.");
                closeModal();
                fetchHotelList();
            },
            error: function () {
                alert('삭제 실패');
            }
        });
    });

    $('#registerBtn').on('click', function () {
        const hotelNo = $('#m-hotelName').data('hotelNo');
        $.ajax({
            url: '/PlanIt/admin/updateHotelStatus.do',
            type: 'POST',
            data: { hotelNo, status: 1 },
            success: function () {
                alert("변경되었습니다.");
                closeModal();
                fetchHotelList();
            },
            error: function () {
                alert('변경 실패');
            }
        });
    });

    // 초기 데이터 로딩
    fetchHotelList();
});
</script>

<!-- 호텔 관리 UI -->
<div class="hotelManagement">
    <h1 class="htMg-title">숙소 관리</h1>
    <div class="hotel-container">
        <h1 class="hotel-title">숙소 리스트</h1>
        <div class="filter-container">
            <button class="status-filter active" data-status="">전체</button>
            <button class="status-filter" data-status="0">삭제</button>
            <button class="status-filter" data-status="1">정상운영</button>
            <button class="status-filter" data-status="2">등록신청</button>
            <button class="status-filter" data-status="3">삭제신청</button>
        </div>
        <div id="hotel-list"></div>
    </div>
    <div id="pagination" class="pagination-container"></div>
</div>

<!-- 모달창 -->
<div id="hotelModal" class="hotel-modal-overlay" style="display: none;">
    <div class="hotel-modal-content">
        <button class="close-btn" onclick="closeModal()">x</button>
        <h2>숙소 상세</h2>
        <div class="modal-body">
            <div><strong>숙소명:</strong> <span id="m-hotelName"></span></div>
            <div><strong>사업자번호:</strong> <span id="m-businessNumber"></span></div>
            <div><strong>주소:</strong> <span id="m-address"></span></div>
            <div><strong>보유회원:</strong> <span id="m-owner"></span></div>
            <div><strong>연락처:</strong> <span id="m-phone"></span></div>
            <div><strong>등록일:</strong> <span id="m-regDate"></span></div>
            <div><strong>평점:</strong> <span id="m-rate"></span></div>
            <div><strong>상태:</strong> <span id="m-status"></span></div>
            <div><strong>이용 안내:</strong><p id="m-content"></p></div>
            <div><strong>예약 공지:</strong><p id="m-reserveNotice"></p></div>
            <div><strong>숙소 이미지:</strong><br>
                <img id="m-hotelImage" src="" alt="호텔 이미지" style="max-width: 70%; max-height: 300px; border-radius: 8px; margin-top: 10px; display: block; margin-left: auto; margin-right: auto;" />
            </div>
        </div>
        <div class="modal-buttons">
            <button id="deleteBtn">삭제</button>
            <button id="registerBtn">등록</button>
        </div>
    </div>
</div>

<style>
.modal-buttons {
    display: flex;
    justify-content: space-between;
    margin-top: 20px;
}
button#deleteBtn, button#registerBtn {
    background-color: #d32f2f;
    color: white;
    padding: 10px 20px;
    border: none;
    border-radius: 5px;
    cursor: pointer;
}
button#deleteBtn:hover {
    background-color: #c62828;
}
button#registerBtn {
    background-color: #2e7d32;
}
button#registerBtn:hover {
    background-color: #1b5e20;
}
.filter-container {
    text-align: center;
    margin-bottom: 15px;
}
.status-filter {
    background-color: #eee;
    border: none;
    margin: 0 6px;
    padding: 6px 12px;
    border-radius: 6px;
    cursor: pointer;
    font-weight: bold;
}
.status-filter.active {
    background-color: #5e3b2d;
    color: #fff;
}
.pagination-container {
    text-align: center;
    margin-top: 20px;
}
.page-btn {
    background-color: #ddd;
    border: none;
    padding: 6px 12px;
    margin: 0 3px;
    border-radius: 4px;
    cursor: pointer;
}
.page-btn:hover {
    background-color: #bbb;
}
.hotel-modal-overlay {
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background: rgba(0, 0, 0, 0.3);
    display: flex;
    justify-content: center;
    align-items: center;
      z-index: 9999; /* 모달이 다른 모든 요소 위로 오도록 z-index 추가 */
    animation: fadeIn 0.3s ease-in-out;
}
.hotel-modal-content {
    background: #fff;
     width: 800px;
    border-radius: 12px;
    padding: 20px;
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
    font-family: 'Apple SD Gothic Neo', sans-serif;
    animation: slideUp 0.3s ease-out;
    position: relative;
}
.hotel-modal-content h2 {
    text-align: center;
    font-size: 20px;
    margin-bottom: 20px;
    color: #3c2c1e;
    border-bottom: 2px solid #eee;
    padding-bottom: 10px;
}
.modal-body {
    display: flex;
    flex-wrap: wrap;
    gap: 15px;
    font-size: 14px;
    color: #333;
}
.modal-body>div {
    flex: 1 1 45%;
    line-height: 1.6;
}
.hotelManagement {
    margin: 120px;
}
.htMg-title {
    font-size: 22px;
	font-weight: bold;
	margin-bottom: 25px;
	padding: 20px;
}
.hotel-container {
    width: 80%;
    margin: 0 auto;
    background-color: white;
    padding-bottom: 15px;
    border-radius: 7px;
    padding: 30px;
}
.hotel-title {
    font-size: 18px;
    color: #1e1e1e;
}
.hotel-card {
    display: flex;
    background-color: #FCFAF8;
    border-radius: 12px;
    box-shadow: 0 2px 6px rgba(0, 0, 0, 0.1);
    padding: 10px 15px;
    margin-bottom: 12px;
    align-items: center;
    transition: transform 0.2s ease;
}
.hotel-card:hover {
    transform: translateY(-3px);
}
.hotel-image {
    width: 100px;
    height: 70px;
    object-fit: cover;
    border-radius: 8px;
    margin-right: 10px;
    flex-shrink: 0;
}
.hotel-info {
    flex-grow: 1;
    font-size: 13px;
    line-height: 1.4;
    color: #333;
}
.hotel-name {
    margin: 0 0 3px;
    font-size: 16px;
    color: #1e1e1e;
}
.hotel-btn {
    background-color: #5e3b2d;
    color: #fff;
    border: none;
    padding: 8px 15px;
    border-radius: 6px;
    cursor: pointer;
    transition: background-color 0.2s ease;
}
.hotel-btn:hover {
    background-color: #7a5140;
}
.hotel-status {
    font-weight: bold;
}
.hotel-status-정상운영 {
    color: #2e7d32;
}
.hotel-status-삭제신청 {
    color: #6a1b9a;
}
.hotel-status-삭제 {
    color: #d32f2f;
}
.header { 
    z-index: 900; /* 예시로 탑바의 z-index 값을 낮추어주세요 */
}
.close-btn {
    position: absolute;
    top: 15px;
    right: 20px;
    font-size: 24px;
    font-weight: bold;
    color: #333;
    border: none;
    background: transparent;
    cursor: pointer;
}
.close-btn:hover {
    color: #d32f2f;
}
</style>
