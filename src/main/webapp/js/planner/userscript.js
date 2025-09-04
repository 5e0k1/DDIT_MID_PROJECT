/**
 * 
 */
const LoginCheck = (regionNum, planStartDate, planEndDate, planvehicle) => {
	$.ajax({
		url : '/PlanIt/userloginCheck.do',
		method : 'post',
		dataType : 'text',
		success : function(res) {
			if(res != 0) {
				SavePlan(regionNum, res, planStartDate, planEndDate, planvehicle);
			} else {
				let left = (window.screen.width - 500) / 2;
				let top = (window.screen.height - 800) / 2;

				let loginWindow = window.open('/PlanIt/LoginPage.do', '_blank', `width=500,height=800,left=${left},top=${top}`);

				if (!loginWindow || loginWindow.closed || typeof loginWindow.closed === 'undefined') {
					alert('팝업 차단이 감지되었습니다. 팝업 차단을 해제하고 다시 시도해주세요.');
					return;
				}

				window.addEventListener('message', function(event) {
					if (event.data === 'login-success') {
						loginWindow.close();
						setTimeout(() => {
							alert('로그인 완료. 저장을 눌러주세요.');
						}, 100);
					}
				});
			}
		},
		error : function() {
			alert('로그인 중 오류 발생');
		}
	})
}

const SavePlan = (regionNum, userNo, planStartDate, planEndDate, planvehicle) => {
	let startplan = dateformChange(planStartDate);
	let endplan = dateformChange(planEndDate);
	let planData = submitHotel(planStartDate);

	plan = {
		regionNo : regionNum,
		userNo : userNo,
		planDate : startplan,
		planChangeDate : endplan,
		vehicle : planvehicle
	}

	items = [];

	$.each(planData, function(i, value) {
		let date = value.dataset.date;
		let id = value.dataset.id;
		let start = value.dataset.start;
		let end = value.dataset.end;

		item = {
			planday : date,
			placeNo : id,
			detailStart : start,
			detailEnd : end
		}

		items.push(item);
	});

	$.ajax({
		url : '/PlanIt/savePlan.do',
		method : 'post',
		contentType : 'application/json',
		dataType : 'json',
		data : JSON.stringify({
			plan : plan,
			planDetail : items
		}),
		success : function(res) {
			if(res.result == 0) {
				alert("오류가 발생했습니다.");
				return;
			}
			let form = $('<form></form>');
			let input = $('<input>')
			
			form.attr('method', 'POST');
			form.attr('action', '/PlanIt/itinerary.do');
			input.attr('type', 'hidden')
			.attr('name', 'planNo')
			.attr('value', res.planNo);
			form.append(input);

			$('body').append(form);
			form.submit();
		},
		error : function(xhr) {
			console.log(xhr.status);
		}
	});
}

function dateformChange(date) {
	year = date.getFullYear();
	month = date.getMonth() + 1; // 월은 0부터 시작함
	day = date.getDate();

	return `${year}/${month}/${day}`;
}

const printSideNav = (regionName) => {
	code = `
	<div class="logo-box">
		<a href="main.do">
			<img src="/PlanIt/resource/img/logo.png" alt="로고" class="logo">로고</img>
		</a>
	</div>

	<div class="plan-days-wrapper">
		<div class="planDays" data-date="-1">
			<div class="planDay">전체 일정</div>
		</div>
	</div>

	<button class="plan-save">저장</button>`;
	$('.side-nav').empty().append(code);

	code = `
	<h2 class="region-name">${regionName}</h2>
	<div class="plan-panel"><!-- 일차별 일정 출력 공간 --></div>`;
	$('.middle-panel').empty().append(code);
	
	$('.plan-container').hide();
	$('.hide-btn').hide();
	$('.hotel-container').hide();
	$('.middle-panel').addClass('complete');
}

// 일정 생성시 필요 데이터 정리 및 div를 정렬하는 함수
const submitHotel = (date) => {
	let sleepdate = new Date(date);
	const hotellist = $('.hotelCard .add-hotel-item');

	sleepdate.setHours(23, 59, 59, 999);
	
	for(let temp = 0; temp < hotellist.length; temp++) {
		hotellist[temp].dataset.date = temp+1;
		hotellist[temp].dataset.start = '2500';
		hotellist[temp].dataset.end = '2500';
		sleepdate.setDate(sleepdate.getDate()+1);
	}

	let planList = $('.plan-container .add-place-item, .hotelCardList .add-hotel-item');
	let sortPlanList = sortDatePlanItem(planList);

	return sortPlanList;
}

// 장소 x, y 얻는 함수
const getRegionXY = (placeNo, XYcallback) => {
	$.ajax({
		url : '/PlanIt/getRegionXY.do',
		method : 'post',
		dataType : 'json',
		data : {placeNo : placeNo},
		success : function(res) {
			XYcallback(res.placeX, res.placeY);
		},
		error : function(xhr) {
			console.log(xhr.status);
		}
	});
}

// 일정에 호텔 추가 함수
const addHotelItem = (hotelId, imgsrc, hotelName, hoteladdr, planStartDate, planEndDate, url) => {
	// 여행일차 수
	let stayDay = Math.floor((planEndDate - planStartDate) / (1000 * 60 * 60 * 24));
	let hotelLength = $('.hotelCard').length+1;

	let dateinfo = `${hotelLength}일 / 총 숙박일 : ${stayDay}일`;
	$('.hotel-date').text(dateinfo);

	let cardHtml = `
	<div class="hotelCard">
	  	<div class="day-label">${hotelLength}일차</div>
		<div class="add-hotel-item" data-id="${hotelId}" data-addr="${hoteladdr}" data-url="${url}">
			<div class="img-wrapper">
				<img class="place-img" src="${imgsrc}" alt="장소사진.png"/>
			</div>
			<div class="add-hotel-name"> ${hotelName} </div>
			<img src="/PlanIt/resource/img/trash.svg" class="hotel-delete-btn">
		</div>
	</div>`;

	$('.hotelCardList').append(cardHtml);

	if($('.hotelCard').length > 0) {
		$('.hotel-container').css('display', 'flex');
		$('#toggleHotelBtn').css('display', 'flex');
	} else {
		$('.hotel-container').css('display', 'none');
		$('#toggleHotelBtn').css('display', 'none');
	}
};

// 호텔 수정 삭제시 이용
const updateCardOrder = () => {
	$('.hotelCardList .hotelCard').each(function(index) {
		$(this).find('.day-label').text(`${index + 1}일차`);
	});

	let stayDay = Math.floor((planEndDate - planStartDate) / (1000 * 60 * 60 * 24));

	let dateinfo = `${ $('.hotelCardList .hotelCard').length}일 / 총 숙박일 : ${stayDay}일`;
	$('.hotel-date').text(dateinfo);
}

const addPlaceMapApi = (Id, name, url) => {

	getRegionXY(Id, function(x, y) {
		var LatLon = new kakao.maps.LatLng(y, x);

		var marker = new kakao.maps.Marker({position: LatLon});
		marker.setMap(map);
		markers[Id] = marker;

		var content = `<div class ="info-window">${name}</div>`;
		var position = new kakao.maps.LatLng(y, x);

		if (overlays[Id]) {
			overlays[Id].setMap(null);
		}

		var customOverlay = new kakao.maps.CustomOverlay({position: position, content: content});
		
		customOverlay.setMap(map);
		overlays[Id] = customOverlay;

		map.panTo(LatLon);
	});
};

// 장소 추가 함수
const addPlanItem = (placeId, imgsrc, placeName, addr, start, end, date, planStartDate, url) => {
	let stayDay = Math.floor((date - planStartDate) / (1000 * 60 * 60 * 24));
	code = "";

	code += `
	<div class="add-place-item" data-date="${stayDay+1}" data-start="${start.replace(':', '')}" data-end="${end.replace(':', '')}" data-id="${placeId}" data-addr="${addr}" data-url="${url}">
		<div class="img-wrapper">	
			<img class="place-img" src="${imgsrc}" alt="장소사진.png"/>
		</div>
		<div class="add-place-info">
			<div class="plan-date"> ${formetDate(date)} </div>
			<div class="add-plan-name"> ${placeName} </div>
			<div class="plan-time">시간 : ${start} ~ ${end}</div>
		</div>
		<div class="add-place-btn-set">
			<img src="/PlanIt/resource/img/edit.svg" class="time-modify-btn">
			<img src="/PlanIt/resource/img/trash.svg" class="plan-delete-btn">
		</div>
	</div>`;

	$('.plan-container').append(code);
	let items = $('.plan-container .add-place-item');
	let sortData = sortDatePlanItem(items);
	$('.plan-container').empty().append(sortData);

	// 숨겨진 div의 요소에 따라 표시와 감추기
	if($('.add-place-item').length > 0) {
		$('.plan-container').css('display', 'flex');
		$('#togglePlanBtn').css('display', 'flex');
	} else {
		$('.plan-container').css('display', 'none');
		$('#togglePlanBtn').css('display', 'none');
	}
}

// 장소들 정렬 함수
const sortDatePlanItem = (items) => {
	const sortedDateItems = items.get().sort((a, b) => {
		const dataA = new Date($(a).data('date'));
		const dataB = new Date($(b).data('date'));

		if(dataA < dataB) return -1;
		else if(dataA > dataB) return 1;
		else {
			const startA = $(a).data('start');
			const startB = $(b).data('start');
	
			if(startA < startB) return -1;
			if(startA > startB) return 1;
		}
	});
	return sortedDateItems;
}

// 숙박업체 리스트 출력 함수
const HotelListServer = (regionNum, placeType, regionPnum) => {
	let code = "";
	$.ajax({
		url : '/PlanIt/hotelList.do',
		method : 'post',
		dataType : 'json',
		data : {regionNo : regionNum, pType : placeType},
		success : function(res) {
			$('.dynamic-panel').empty();
			code = `
			<div class="hotel-list"></div>
			<div class="button-div">
				<button class="plan-submit">일정 생성</button>
			</div>`;

			$('.dynamic-panel').append(code);

			code = "";
			$.each(res, function(index, value) {
				let addrparts = value.placeAddr1.split(" ");
				let addr = addrparts[0] + " " + addrparts[1] + "<br>" + addrparts.slice(2).join(" ");
				let imgpath = '/upload/'+value.fileInfo.fileSaveName;
				if(value.fileInfo.fileSaveName == 'none') imgpath = '/PlanIt/resource/img/임시장소.png'

				code += `
				<div class="hotel-item">
					<div class="hotel-info-box">
						<div class="img-wrapper">
							<img class="hotel-img" src="${imgpath}" alt="${imgpath}"/>
						</div>
						<div class="hotel-info">
							<div class="hotel-name">${value.placeName}</div>
							<div class="hotel-addr" data-addr="${value.placeAddr1}">${addr}</div>
							<a class="place-url" href="${value.placeUrl}" target="_blank">상세정보</a>
						</div>
					</div>
					<img src="/PlanIt/resource/img/plus.svg" class="hotel-add-btn" id="${value.placeNo}">
				</div>`;
			});

			$('.step').removeClass('active');
			$('.step3').addClass('active');
			$('.hotel-list').append(code);

			$('.step2').css('cursor', 'pointer');
			$('.step2').on('click', function () {
				$('.hotelCardList').empty();
				$('.hotel-container').css('display', 'none');
				ListServer(regionNum, 5, regionPnum);
				if($('.add-place-item').length > 0) {
					$('.plan-container').css('display', 'flex');
					$('.hide-btn').css('display', 'flex');
				} else {
					$('.plan-container').css('display', 'none');
					$('.hide-btn').css('display', 'none');
				}
			});

			if(regionNum > 8) {
				$('.step1').css('cursor', 'pointer');
				$('.step1').on('click', function () {
					location.href = '/PlanIt/planner.do?name=' + regionPnum;
				});
			}
		},
		error : function(xhr) {
			console.log(xhr.status);
		}
	});
}

// 대지역 or 소지역 출력 함수
const ListServer = (regionNum, placeType, regionPnum) => {
	let code = "";
	$.ajax({
      url : '/PlanIt/list.do',
      method : 'post',
      dataType : 'json',
      data : {regionNo : regionNum, pType : placeType, regionPno : regionPnum},
      success : function(res) {
			if(res.type == "region") {
				code = `<div class="location-list">`;
				res = res.regions;
				$.each(res, function(index, value) {
					code += `
					<a href = /PlanIt/planner.do?name=${value.regionNo}>
						<div class="region-item">
								<div class="img-wrapper">
									<img class="region-item-img" src="/upload/${value.fileInfo.fileSaveName}" alt="지역이미지"/>
								</div>
								<div class="region-item-name">${value.regionName}</div>
						</div>
					</a>`;
				});
				code += `</div>`
				$('.step').removeClass('active');
				$('.step1').addClass('active');
				$('.dynamic-panel').empty();
				$('.dynamic-panel').append(code);
				
			} else if(res.type == "place") {
				$('.dynamic-panel').empty();
				code = `
				<div class="place-type-btn">
					<div class="place-type" data-type="5">모두</div>
					<div class="place-type" data-type="1">명소</div>
					<div class="place-type" data-type="2">식당</div>
					<div class="place-type" data-type="3">카페</div>
				</div>
				<div class="place-list"></div>
				<div class="button-div">
					<button class="next-btn">다음</button>
				</div>`;
				$('.dynamic-panel').append(code);
				$('.place-type').removeClass('active');
				$(`.place-type[data-type=${placeType}]`).addClass('active');

				code = "";
				res = res.places;

				$.each(res, function(index, value) {
					let imgpath = '/upload/'+value.fileInfo.fileSaveName;
					if(value.fileInfo.fileSaveName == 'none') imgpath = '/PlanIt/resource/img/임시장소.png'

					code += `
					<div class="place-item">
						<div class="place-info-box">
							<div class="img-wrapper">
								<img class="place-img" src="${imgpath}" alt="장소이미지"/>
							</div>
							<div class="place-info">
								<div class="place-name">${value.placeName}</div>
								<div class="place-addr" data-addr="${value.placeAddr1}">${value.placeAddr1}</div>
								<a class="place-url" href="${value.placeUrl}" target="_blank">상세정보</a>
							</div>
						</div>
						<img src="/PlanIt/resource/img/plus.svg" class="place-add-btn" id="${value.placeNo}">
					</div>`;
				});
				$('.step').removeClass('active');
				$('.step2').addClass('active');
				$('.place-item').remove();
				$('.place-list').append(code);

				createCalendarModal(planStartDate, planEndDate, function(startDate, endDate) {
					planStartDate = startDate;
					planEndDate = endDate;
				});

				if(regionNum > 8) {
					$('.step1').css('cursor', 'pointer');
					$('.step1').on('click', function () {
						$('.step2').removeClass('active');
						location.href = '/PlanIt/planner.do?name=' + regionPnum;
					});
				}
			}
      },
      error : function(xhr) {
      	console.log(xhr.status);
      }
	});
}

// 시간 선택 모달 생성 함수
const createTimeModal = (clickBtn, planStartDate, planEndDate, onSubmitCallback) => {
	const timemodal = document.getElementById("timeSelectorModal");
	const submitbtn = document.getElementById("submitTime");
	let startTimeInput = document.getElementById("startTime");
	let endTimeInput = document.getElementById("endTime");
	let planDateInput = document.getElementById("daySelector");

	window.addEventListener("click", (event) => {
		if (event.target === timemodal) {
			timemodal.style.display = "none";
			cleanPlanData();
		}
	});

	addPlaceName = $(clickBtn).siblings().find('.place-name').text();
	$('.add-place-name').text(addPlaceName);

	submitbtn.onclick = () => {
		let startTime = startTimeInput.value;
		let endTime = endTimeInput.value;
		
		date = new Date(planDateInput.value);
		
		const planDate = date;

		let start = new Date(planStartDate);
		let end = new Date(planEndDate);
		start.setHours(0, 0, 0, 0);
		end.setHours(23, 59, 59, 999);

		if(date < start || date > end) {
			alert("선택한 날짜는 여행 기간에 포함되지 않습니다.");
		} else if (!startTime || !endTime) {
			alert("시작 시간과 종료 시간을 모두 선택해주세요.");
		} else if (startTime === endTime) {
			alert("시작 시간과 종료 시간이 같습니다.");
		} else if (startTime > endTime) {
			alert("시작 시간이 종료 시간보다 늦습니다.");
		} else {
			onSubmitCallback(startTime, endTime, planDate);

			timemodal.style.display = "none";
		}
	}
}

// 일정 삭제 함수
const cleanPlanData = () => {
	//input태그 기본값 삭제
	$('#startTime').val('');
	$('#endTime').val('');
	$('#daySelector').val('');
}

// 데이터 포맷 변경 함수
const formetDate = (date) => {
	clonedate = new Date(date);
	year = clonedate.getFullYear();
	month = clonedate.getMonth() + 1; // 월은 0부터 시작함
	day = clonedate.getDate();

	return `${year}년 ${month}월 ${day}일`;
}

// 날짜 선택 모달 생성 함수
const createCalendarModal = (planStartDate, planEndDate, selectDatecallback) => {

	// 현재 날짜 생성
	let currentCalendarDate = new Date();

	// 이전 버튼과 다음 버튼의 기능 생성
	document.getElementById("prevMonthBtn").addEventListener("click", () => {
		currentCalendarDate.setMonth(currentCalendarDate.getMonth() - 1);
		renderDateRangePicker(currentCalendarDate);
	});

	document.getElementById("nextMonthBtn").addEventListener("click", () => {
		currentCalendarDate.setMonth(currentCalendarDate.getMonth() + 1);
		renderDateRangePicker(currentCalendarDate);
	});

	// 모달 자체를 의미
	const modal = document.getElementById("dateRangePickerModal");
	
	// 현재 달력 표시
	const currentMonthContainer = document.getElementById("currentMonthContainer");
	
	// 다음 달력 표시
	const nextMonthContainer = document.getElementById("nextMonthContainer");
	
	// 범위 선택
	const selectButton = document.getElementById("submitDate");
	
	// 시작 날짜 빈공간으로
	let startDate = null;
	
	// 마지막 날짜 빈공간으로
	let endDate = null;
	
	// 오늘 날짜 생성
	let currentDate = new Date();
	
	// 모달 열기
	if(planStartDate == null && planEndDate == null) {
		modal.style.display = "block";
		renderDateRangePicker(currentDate); // 초기 달력 렌더링
	}

	// 현재 달 다음 달 렌더링 함수
	function renderDateRangePicker(date) {
		
		// 다음 달을 생성하기 위한 날짜
		const nextMonth = new Date(date);
		
		// 현재 날짜+1달 해서 다음 달을 만듦
		nextMonth.setMonth(nextMonth.getMonth() + 1);
		
		// 달력 출력하는 함수로 넘김
		renderCalendar(nextMonthContainer, nextMonth);
		renderCalendar(currentMonthContainer, date);
	}

	// 달력 생성 함수
	function renderCalendar(container, date) {
		// container는 각 달력이 담길 곳
		// date => 이번 달 날짜, 다음 달 날짜가 담김
		
		//기존 달력 비우기
		container.innerHTML = "";
		
		// 해당 날짜의 년도를 받음
		const year = date.getFullYear();
		// 해당 날짜의 월을 맏음
		const month = date.getMonth();
		
		// 해당 월의 1일에 해당하는 날짜를 받고, 요일을 담음
		const firstDayOfMonth = new Date(year, month, 1).getDay();
		
		// 현재 월의 마지막 날짜를 받고, 몇 일로 이루어져있는지 반환
		const daysInMonth = new Date(year, month + 1, 0).getDate();
		
		// 각 월의 이름 배열을 담음
		const monthNames = ["1월", "2월", "3월", "4월", "5월", "6월", "7월", "8월", "9월", "10월", "11월", "12월"];
		// 요일을 나타내는 배열 (0: 일요일 ~ 6: 토요일)
		const daysOfWeek = ["일", "월", "화", "수", "목", "금", "토"];
		
		// 달력 테이블을 생성
		const calendarTable = document.createElement("table");
		const thead = document.createElement("thead");
		const tbody = document.createElement("tbody");
		
		// thead에 월에 해당하는 row 삽입
		const monthRow = document.createElement("tr");
		// th에 월에 해당하는 셀을 생성
		const monthCell = document.createElement("th");
		
		// 가로 7칸을 합치고 월을 표시
		monthCell.colSpan = 7;
		monthCell.textContent = monthNames[month];
		monthCell.classList.add("month")
		
		// thead에 월에 해당하는 cell을 입력함
		monthRow.appendChild(monthCell);
		thead.appendChild(monthRow);
		
		// 요일 표시
		const dayOfWeekRow = document.createElement("tr");
		
		// 요일을 담기 위한 반복문
		daysOfWeek.forEach(day => {
			
			// th요소 생성
			const th = document.createElement("th");
			
			// th에 요일을 담음
			th.textContent = day;
			
			// 요일을 th요소에 담음
			dayOfWeekRow.appendChild(th);
		});
		
		// thead에 요일 추가
		thead.appendChild(dayOfWeekRow)
		
		// 날을 계산하기 위한 변수
		let dayCounter = 1;
		
		// 반복문 시행 (최대 6주의 길이임)
		for (let i = 0; i < 6; i++) { // 최대 6주
			
			// tbody에 1주를 나타낼 줄을 삽입함
			const row = tbody.insertRow();
			
			// 7일을 담기 위해 반복문 실행
			for (let j = 0; j < 7; j++) {
				
				// 줄에 셀을 삽입함
				const cell = row.insertCell();
				
				// 만약 첫 주이면서 처음 날짜의 요일보다 작으면(이전 달을 의미)
				if (i === 0 && j < firstDayOfMonth) {
					
					// 이전 달의 날짜
					// 현재 달의 마지막날에서 요일 데이터를 뺀 후, 셀 위치에 1을 더함
					const prevMonthDays = new Date(year, month, 0).getDate() - firstDayOfMonth + j + 1;
					
					// cell에 이전 달의 날짜를 출력
					cell.textContent = prevMonthDays;
					
					// 이전달을 나타내는 클래스를 추가함
					cell.classList.add("prev-month-day");
					
					// 해당 월의 날짜를 구분함
				} else if (dayCounter <= daysInMonth) {
					const cellDate = new Date(year, month, dayCounter);
					cellDate.setHours(0, 0, 0, 0); // 시간 초기화
				
					const today = new Date();
					today.setHours(0, 0, 0, 0); // 비교를 위해 오늘도 초기화
				
					cell.textContent = dayCounter;
				
					if (cellDate <= today) {
						// 오늘보다 이전이면 비활성화
						cell.classList.add("disabled"); // 스타일로 회색 처리
						cell.style.color = "#ccc";
						cell.style.pointerEvents = "none";
						cell.style.cursor = "not-allowed";
					} else {
						// 오늘 이후일 경우만 선택 가능
						cell.classList.add("day");
						cell.dataset.date = cellDate.toLocaleDateString('ko-KR');
						cell.addEventListener("click", handleDateSelection);
					}
				
					dayCounter++;
					
				// 다음 달일 경우
				} else {
					// 일 계산 변수가 해당 월의 날짜를 넘어섰을 때, 해당 월의 수만큼을 감소
					const nextMonthDay = dayCounter - daysInMonth;
					
					// 다음 월의 날짜를 입력함
					cell.textContent = nextMonthDay;
					
					// 다음 월을 나타내는 클래스를 추가함
					cell.classList.add("next-month-day");
					
					// 날짜를 1일 올림
					dayCounter++;
				}
			}
			// 이번 달 날짜가 끝나면 종료
			if (dayCounter > daysInMonth && i > 0) break; 
		}
		
		// 테이블에 thead를 입력함
		calendarTable.appendChild(thead);
		// 달력 테이블에 tbody를 추가시킴
		calendarTable.appendChild(tbody);
		// 달력을 담는 container에 달력을 출력함.
		container.appendChild(calendarTable);
	}
	
	// 날짜 선택 핸들러
	function handleDateSelection(event) {
		
		// 선택 날짜의 요소를 담음
		const selectedDay = event.target;
		
		// 선택한 날짜의 날을 반환
		let clickedDate = new Date(selectedDay.dataset.date);
		
		clickedDate.setHours(0, 0, 0, 0);
		
		// 전역번수의 startdate가 null이라면
		if (!startDate) {
			
			// 시작일로 클릭한 날짜를 선정함
			startDate = clickedDate;
			
			// 선택한 날짜라는 클래스를 부여함.
			selectedDay.classList.add("selected-start");
			
		// 만약 마지막 날짜가 널이고, 선택한 날짜가 시작 날짜보다 크다면,
		// => 끝나는 날로 인식
		} else if (!endDate && clickedDate >= startDate) {
			
		// 마지막 날짜는 선택한 날짜임
		endDate = new Date(clickedDate);
		endDate.setHours(23, 59, 59, 999);
		
		// 선택한 마지막 날짜라는 클래스를 부여함
		selectedDay.classList.add("selected-end");
		
		// 두 날짜가 모두 선택되어 날짜범위 강조 메소드로 넘어감
		highlightDateRange();
		
		// 모두의 경우가 아닌 것, 즉 모두 선택했던 상황이나 시작날짜보다 이전날짜의 경우
		} else {
		// 초기화 함수 실행
		resetSelection();
		
		// 선택한 날짜를 시작 날짜로 다시 선택
		startDate = clickedDate;
		
		// 선택한 날짜라는 클래스를 부여함.
		selectedDay.classList.add("selected-start");
		}
	}
	
	// 날짜 범위 강조
	function highlightDateRange() {
		// 해당 월의 날짜를 모두 가져옴
		const days = document.querySelectorAll(".day");
		
			// 해당월의 모든 날짜를 꺼내오는 반복분
			days.forEach(day => {
				
			// date변수에 해당 월의 날짜를 대입
			const date = new Date(day.dataset.date);
			
			// 만약 날짜가 시작과 끝의 범위에 포함되어있으면
			if (date > startDate && date < endDate) {
				
				// 중간 날짜 클래스를 부여
				day.classList.add("selected-range");
			}
		});
	}
	
	// 선택 초기화
	function resetSelection() {
		// 선택 날짜를 찾아서
		const selectedStarts = document.querySelectorAll(".selected-start");
		const selectedEnds = document.querySelectorAll(".selected-end");
		const selectedRanges = document.querySelectorAll(".selected-range");
		
		// 클래스 삭제
		selectedStarts.forEach(start => start.classList.remove("selected-start"));
		selectedEnds.forEach(end => end.classList.remove("selected-end"));
		selectedRanges.forEach(range => range.classList.remove("selected-range"));
		
		// 시작, 끝날짜 비우기	
		startDate = null;
		endDate = null;
	}
	
	// "선택" 버튼 클릭 시 선택된 범위 처리
	selectButton.addEventListener("click", () => {
		// 만약 시작과 끝이 있다면
		if (startDate && endDate) {

			selectDatecallback(startDate, endDate);
			modal.style.display = "none";
			resetSelection();
		} else {
			alert("시작 날짜와 종료 날짜를 모두 선택해주세요.");
		}
	});	
}


const sleep = (ms) => new Promise(resolve => setTimeout(resolve, ms));

let cachedPlanTimeObject = null;
let cachedPlanData = null;

const preparePlanData = async (planStartDate) => {
	showLoading();
	planData = submitHotel(planStartDate);
	planTimeObject = {}; // 날짜별 이동 시간 저장
	let grouped = {}; // 날짜별 장소 그룹핑
	
	for (let item of planData) {
		let date = $(item).data('date');

		// n일차 배열이 없으면 생성
		if (!grouped[date]) grouped[date] = [];

		// n일차에 장소 넣기
		grouped[date].push($(item));
	}
	
	for (let date in grouped) {
		// n일차 장소들
		let items = grouped[date];

		// n일차 이동시간
		planTimeObject[date] = [];
	
		for (let i = 0; i < items.length - 1; i++) {
			let [sx, sy] = await getXY($(items[i]).data('id'));
			let [ex, ey] = await getXY($(items[i + 1]).data('id'));
	
			await sleep(50);
			await new Promise(resolve => {
				searchPubTransPathAJAX(sx, sy, ex, ey, (time, errorCode) => {
					if (isNaN(time)==true) {
						planTimeObject[date].push("도보 이동");
					} else if (time != null) {
						planTimeObject[date].push(`${time}분`);
					}
					resolve();
				});
			});
		}
	}

	hideLoading();
	return{planData, planTimeObject};
}

function searchPubTransPathAJAX(SX, SY, EX, EY, callback) {
	if ([SX, SY, EX, EY].some(isNaN)) {
		console.warn("좌표값 오류:", { SX, SY, EX, EY });
		callback(null, "INVALID_COORD");
		return;
	}

	const url = `https://api.odsay.com/v1/api/searchPubTransPathT?lang=0&SX=${SX}&SY=${SY}&EX=${EX}&EY=${EY}&OPT=0&SearchType=0&SearchPathType=0&apiKey=YDKJrjhybySudge%2FzY4siQ`;
	const xhr = new XMLHttpRequest();
	xhr.open("GET", url, true);

	xhr.onreadystatechange = function () {
		if (xhr.readyState === 4) {
			try {
				const response = JSON.parse(xhr.responseText);

				if (response.error) {
					// 👇 error.code 넘겨줌
					callback(null, response.error.code);
					return;
				}

				const shortest = response.result.path.reduce((a, b) =>
					a.info.totalTime < b.info.totalTime ? a : b
				);
				callback(shortest.info.totalTime, null);

			} catch (e) {
				console.error("파싱 오류:", e);
				callback(null, "PARSE_ERROR");
			}
		}
	};

	xhr.send();
}

// 좌표 구하는 getRegionXY를 Promise로 감싸기
const getXY = (placeId) => {
	return new Promise((resolve) => {
		getRegionXY(placeId, (x, y) => resolve([Number(x), Number(y)]));
	});
};

// ODsay API 호출을 Promise로 감싸기
const getTotalTime = (sx, sy, ex, ey) => {
	return new Promise((resolve) => {
		searchPubTransPathAJAX(sx, sy, ex, ey, (totalTime, errorCode) => {
			if (isNaN(totalTime)==true) {
				planTimeObject[date].push("도보 이동");
			} else if (totalTime != null){
				planTimeObject[date].push(`${totalTime}분`);
			}
		});
	});
};

// 완성된 일정 출력 함수
const CompletePlan = async (planStartDate, planDay, gap, regionName) => {
	const isFirstLoad = (cachedPlanTimeObject === null || cachedPlanData === null);
	let planData = cachedPlanData;
	let planTimeObject = cachedPlanTimeObject;
	
	if (isFirstLoad) {
		let result = await preparePlanData(planStartDate);
		planData = result.planData;
		planTimeObject = result.planTimeObject;

		cachedPlanData = planData;
		cachedPlanTimeObject = planTimeObject;
	}
	printSideNav(regionName);

	//itinerary.js의 sidenav 출력 함수
	printPlanDays(gap);

	printPlanDetail(planStartDate, planDay, gap);

	
	for(let i = 0; i < planData.length; i++) {
		let data = $(planData[i]);
		let startTimeData = data.data('start').toString().padStart(4, '0');
		let endTimeData = data.data('end').toString().padStart(4, '0');

		let placeImg = data.find('.place-img').attr('src');
		let placeName = data.find('.add-plan-name').text();
		let hotelName = data.find('.add-hotel-name').text();
		let placeAddr = data.data('addr');
		let placeDay = data.data('date');

		let placeStartTime = startTimeData.substring(0, 2) + ':' + startTimeData.substring(2);
		let placeEndTime = endTimeData.substring(0, 2) + ':' + endTimeData.substring(2);
		let placeUrl = data.data('url');

		let planWrapper = `.plan-wrapper[data-day="${placeDay}"]`;

		let code = `
		<div class="plan-item">
			<div class="img-wrapper">
				<img class="place-img" src="${placeImg}" alt="장소사진">
			</div>
			<div class="complete-place-info">`;
		if(startTimeData != '2500') {
			code += `
			<div class="complete-place-name">${placeName}</div>
			<div class="complete-place-addr">${placeAddr}</div>
			<div class="place-time">시간 : ${placeStartTime} ~ ${placeEndTime}</div>
			<a class="place-url" href="${placeUrl}" target="_blank">상세정보</a>`;
		} else {
			code += `
			<div class="complete-place-name">${hotelName}</div>
			<div class="complete-place-addr">${placeAddr}</div>
			<div class="hotel-info">
				<a class="place-url" href="${placeUrl}" target="_blank">상세정보</a>
			</div>`;
		}
		code += `
			</div>
		</div>`;

		if (startTimeData == '2500') $(planWrapper).find('.complete-hotel-container').append(code);
		else $(planWrapper).find('.complete-plan-container').append(code);

		if (i < planData.length - 1) {
			let currentDate = data.data('date');
			let nextDate = $(planData[i + 1]).data('date');
	
			// 같은 날짜인 경우에만 출력
			if (currentDate === nextDate) {
				let moveTime = planTimeObject[currentDate][getIndexInDay(planData, currentDate, i)];

				if(moveTime == undefined) moveTime = '도보 10분 이내';
				let moveCode = `
					<div class="move-time">&#8595 이동 시간: <strong>${moveTime}</strong></div>
				`;
				$(planWrapper).find('.complete-plan-container').append(moveCode);
			}
		}
	}

	if(planDay != -1) {
		$('.img-wrapper').removeClass('all');
		$('.complete-place-name').addClass('select');
		$('.complete-place-addr').addClass('select');
		$('.place-time').addClass('select');
	} else {
		$('.img-wrapper').addClass('all');
	}
}

const getIndexInDay = (dataArray, date, index) => {
	let count = 0;
	for (let i = 0; i < index; i++) {
		if ($(dataArray[i]).data('date') === date) {
			count++;
		}
	}
	return count;
}

// 일정 생성시 이동시간 계산 로딩 함수
const showLoading = () => {
	$('#loading-overlay').fadeIn(200);
};
 
const hideLoading = () => {
	$('#loading-overlay').fadeOut(200);
};