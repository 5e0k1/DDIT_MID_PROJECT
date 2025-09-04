/**
 * 
 */
let isLoading = false;
let planTimeObject = {};

const savePlanName = (planNo, planName) => {
   $.ajax({
      url : '/PlanIt/savePlanName.do',
      method : 'post',
      dataType : 'text',
      data : {
         planNo : planNo,
         planName : planName
      },
      success : function(res) {
         console.log(res);
      }
   })
}

const printPlanDays = (gap) => {
	// sidenav에 n일차 글자 표시
	sidecode = "";
	for(let i = 0; i < gap; i++) {
		sidecode += `
		<div class="planDays" data-date=${i+1}>
			<div class="planDay">${i+1}일차</div>
		</div>`
	}
	$('.plan-days-wrapper').append(sidecode);
}

const PrintPlan = async (planDetail, planStartDate, planDay, gap, userNo) => {
   let isFirstLoad = (Object.keys(planTimeObject).length === 0);

   showLoading();

   printPlanDetail(planStartDate, planDay, gap);


   if (planDay === -1 || !planTimeObject[planDay]) {
      await groupPlanDetailAndCalculateTime(planDetail, planDay, userNo);
   }

   hideLoading();
};

const printPlanDetail = (planStartDate, planDay, gap) => {

   let daysOfWeek = ["일", "월", "화", "수", "목", "금", "토"];
   $('.plan-panel').empty();
   $('.planDays').removeClass('active');
   $('.middle-panel').addClass('all');
   code = "";
   if(planDay == -1) {
      // 전체일때
      for(let i = 0; i < gap; i++) {
         let startDate = new Date(planStartDate);
         startDate.setDate(startDate.getDate() + i);
         let titledate = formetDate(startDate);
         code += `
         <div class="plan-wrapper" data-day="${i+1}" style="display: block;">
            <div class="top-content">
               <div class="plan-day-title">
                  <div class="title">${i+1}일차</div>
                  <div class="subtitle">${titledate} (${daysOfWeek[startDate.getDay()]})</div>
               </div>
               <div class="complete-plan-container"></div>
            </div>`;
         
         // 마지막일 호텔 코드 안넣음
         if(i != gap-1) {
				code += `
				<div class="bottom-content">
					<div class="title">나의 숙소</div>
					<div class="complete-hotel-container"></div>
				</div>`
			}
         code += `
         </div>`
      }
      $(`.planDays[data-date="-1"]`).addClass('active');
      $('.plan-panel').append(code);
   } else { // 특정일자
		let startDate = new Date(planStartDate);
		startDate.setDate(startDate.getDate() + (planDay-1));

		code += `
      <div class="plan-wrapper select" data-day="${planDay}">
         <div class="top-content">
            <div class="plan-day-title">
               <div class="title select">${planDay}일차</div>
               <div class="subtitle select">${formetDate(startDate)} (${daysOfWeek[startDate.getDay()]})</div>
            </div>
            <div class="complete-plan-container"></div>
         </div>`

		if(planDay != gap) {
			code += `
         <div class="bottom-content">
            <div class="title select">나의 숙소</div>
            <div class="complete-hotel-container select"></div>
         </div>`;
		}
		code += `</div>`
      $(`.planDays[data-date="${planDay}"]`).addClass('active');
      $('.plan-panel').append(code);
      $('.middle-panel').removeClass('all');
	}
}

const createPlanDetailDiv = (plan, SelectPlanDay, userNo, callback = () => {}) => {
   let placeNo = plan.placeNo;
   let placeName = "";
   let fileImgPath = "";
   let placeAddr = "";
   $.ajax({
      url : '/PlanIt/placeInfo.do',
      method : 'post',
      dataType : 'json',
      data : {placeNo : placeNo},
      success : function(res) {
         fileImgPath = '/upload/'+res.fileInfo.fileSaveName;
         if(res.fileInfo.fileSaveName == 'none') fileImgPath = '/PlanIt/resource/img/임시장소.png';
         placeAddr = res.placeAddr1;
         placeName = res.placeName;
         let detailStart = plan.detailStart;
         let detailEnd = plan.detailEnd;
         let plandateParts = plan.detailNo.substring(5, 7);
         let planDay = parseInt(plandateParts, 10);
         let startTime = detailStart.substring(0, 2) + ':' + detailStart.substring(2);
         let endTime = detailEnd.substring(0, 2) + ':' + detailEnd.substring(2);

         $.ajax({
            url : '/PlanIt/findHotel.do',
            method : 'post',
            dataType : 'text',
            data : {placeNo : placeNo},
            success : function(hotelchk) {
               let divcode = `
               <div class="plan-item" data-date="${planDay}" data-start="${detailStart}" data-id="${placeNo}">
                  <div class="img-wrapper">
                     <img class="place-img" src="${fileImgPath}" alt="장소사진.jpg">
                  </div>
                  <div class="place-info">
                     <div class="place-name">${placeName}</div>
                     <div class="place-addr">${placeAddr}</div>`;
               if(detailStart != '2500') {
                  divcode += `
                  <div class="place-time">시간 : ${startTime} ~ ${endTime}</div>
                  <a class="place-url" href="${res.placeUrl}">상세정보</a>`;
               } else {
                  divcode += `
                  <div class="hotel-info">
                     <a class="place-url" href="${res.placeUrl}">상세정보</a>`;
                  if(hotelchk != 'no' && userNo != 0) {
                     divcode += `<div class="reservation" data-place-no="${placeNo}">예약하기</div>`;
                  }
                  divcode += `</div>`;
               }
               divcode += `
                  </div>
               </div>`;

               if(detailStart == '2500') $(`.plan-wrapper[data-day="${planDay}"] .complete-hotel-container`).append(divcode);
               else $(`.plan-wrapper[data-day="${planDay}"] .complete-plan-container`).append(divcode);

               addMapApi(placeNo, placeName, res.placeUrl);

               callback();
            },
            error: function(xhr) {
               console.log(xhr.status);
               callback();
            }
         });
      }
   });
}

const OpenHotelInfo = (placeNo) => {
   $.ajax({
      url : '/PlanIt/hotelInfo.do',
      method : 'post',
      dataType : 'json',
      data : {placeNo : placeNo},
      success : function(res) {
         console.log(res);

         // 호텔명 출력
         $('#hotelModal h1').text(res.hotel.hotelName);
         
         // 호텔이미지 출력
         let imgdiv = $('#hotelModal .image-row');
         imgdiv.empty();
         res.imgList.forEach(img => {
           imgdiv.append(`<div class="hotel-img-wrapper"><img src="/upload/${img.fileSaveName}" alt="호텔 이미지"></div>`);
         });

         // 호텔 정보 출력
         $('#hotelModal .info-row').html(`
           <p><strong>연락처:</strong> ${res.hotel.hotelPhone}</p>
           <p><strong>주소:</strong> ${res.hotel.hotelAddr1}</p>
           <p><strong>소개:</strong> ${res.hotel.hotelContent}</p>
         `);

         // 호텔 이용, 예약 안내
         $('#hotelModal .section').eq(0).find('p').html(res.hotel.hotelNotice.replace(/\n/g, '<br>'));
         $('#hotelModal .section').eq(1).find('p').html(res.hotel.hotelReserveNotice.replace(/\n/g, '<br>'));

         // 리뷰 출력
         const reviewSection = $('#hotelModal .section').eq(2);
         const reviewContainer = reviewSection.find('.review-wrapper');
         reviewContainer.empty();
       
         let allReviews = res.reviews.flat(); // 2차원 → 1차원
       
         if (allReviews.length == 0) {
            reviewContainer.append(`<p>리뷰가 아직 없습니다.</p>`);
         } else {
            allReviews.forEach(review => {
               reviewContainer.append(`
                  <div class="review">
                     <p><strong>${review.userId}</strong> ⭐ ${review.reviewRate}</p>
                     <p>${review.reviewContent}</p>
                  </div>`
               );
            });
         }
         $('#hotelModal').fadeIn();
         $('#hotelModal').css('display', 'flex');

         let roomList = res.roomlist;
         let roomWrapper = $('#hotelModal .room-list-wrapper');
         roomWrapper.empty();
       
         roomList.forEach(room => {
         let roomHtml = `
         <div class="room-card" data-roomno="${room.roomNo}" data-maxnum="${room.roomMaxnum}">
            <div class="room-img-row">`;
         
         room.roomFiles.forEach(img => {
            roomHtml += `
               <div class="room-img-wrapper">
                  <img src="/upload/${img.fileSaveName}" alt="객실 이미지">
               </div>`;
         });

         roomHtml += `
            </div>
            <div class="room-card-content">
               <h3>${room.roomName}</h3>
               <p>최대인원: ${room.roomMaxnum}명</p>
               <p>기준인원: ${room.roomStandard}명</p>
               <p>침대: ${room.roomMaxnum}명</p>
               <p>가격: ${(room.roomPrice).toLocaleString('ko-KR')}원</p>
               <p>1인당 초과금액: ${room.roomOvercharge.toLocaleString('ko-KR')}원</p>
            </div>
            <div class=reserve-btn-div>
               <button class="reserve-btn">예약하기</button>
            </div>
         </div>
         `;
         roomWrapper.append(roomHtml);

         });
      }
   });
}

const SubmitReservation = (roomNo, reserveChkin, reserveQty, reservePerson, userNo) => {
   $.ajax({
      url: '/PlanIt/reserveRoom.do',
      method: 'post',
      data: {
         roomNo : roomNo,
         reserveChkin : reserveChkin,
         reserveQty : reserveQty,
         reservePerson : reservePerson,
         userNo : userNo
      },
      success: function (res) {
         alert('장바구니에 추가했습니다.');
         $('#reservationModal').fadeOut();
      },
      error: function () {
         alert('오류가 발생했습니다.');
      }
   });
}

const addMapApi = (Id, name, url) => {
	getRegionXY(Id, function(x, y) {

		var LatLon = new kakao.maps.LatLng(y, x);

		var marker = new kakao.maps.Marker({position: LatLon});
		marker.setMap(map);
		markers[Id] = marker;
		kakao.maps.event.addListener(marker, 'click', function() {window.open(url, '_blank', `width=500,height=800`);});

		var content = `<div class ="info-window">${name}</div>`;

		if (overlays[Id]) {
			overlays[Id].setMap(null);
		}

		var customOverlay = new kakao.maps.CustomOverlay({position: LatLon, content: content});
		
		customOverlay.setMap(map);
		overlays[Id] = customOverlay;
	});
};

const groupPlanDetailAndCalculateTime = async (planDetail, selectPlanDay, userNo) => {
   const grouped = {};

   for (const plan of planDetail) {
      const planDay = parseInt(plan.detailNo.substring(5, 7), 10);
      if (!grouped[planDay]) grouped[planDay] = [];
      grouped[planDay].push(plan);
   }

   const targetDays = (selectPlanDay === -1) ? Object.keys(grouped) : [selectPlanDay];

   for (const day of targetDays) {
      const plans = grouped[day];
      if (planTimeObject[day]) continue;
      planTimeObject[day] = [];

      plans.sort((a, b) => parseInt(a.detailStart) - parseInt(b.detailStart));
      for (let i = 0; i < plans.length; i++) {
         await new Promise(resolve => createPlanDetailDiv(plans[i], selectPlanDay, userNo, resolve));
         await sleep(100);

         if (i < plans.length - 1) {
            const from = plans[i];
            const to = plans[i + 1];
            const [sx, sy] = await getXY(from.placeNo);
            const [ex, ey] = await getXY(to.placeNo);
            await sleep(50);

            await new Promise(resolve => {
               searchPubTransPathAJAX(sx, sy, ex, ey, (time, errorCode) => {
                  let timeStr = "도보 이동";
                  if (errorCode !== -98 && time != null) timeStr = `${time}분`;
                  const moveTimeDiv = `<div class="move-time">&#8595 이동 시간: <strong>${timeStr}</strong></div>`;
                  const $lastPlaceItem = $(`.plan-wrapper[data-day="${day}"] .complete-plan-container .plan-item`).last();
                  $lastPlaceItem.after(moveTimeDiv);
                  planTimeObject[day].push(timeStr);
                  resolve();
               });
            });
         }
      }
   }
};