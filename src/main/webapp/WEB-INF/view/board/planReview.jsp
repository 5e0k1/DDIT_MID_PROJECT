<%@page import="kr.or.ddit.planit.vo.UserVo"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<script src="/PlanIt/resource/js/jquery-3.7.1.js"></script>
<jsp:include page="/WEB-INF/view/temp/main/top.jsp"></jsp:include>
<jsp:include page="/WEB-INF/view/temp/main/prescript.jsp"></jsp:include>

<title>Insert title here</title>

<%
   int userNo = 0;

   if(request.getSession().getAttribute("userVo") != null) {
      UserVo user = (UserVo) request.getSession().getAttribute("userVo");
      userNo = user.getUserNo();
   }
%>


<script>
   let userNo = '<%= userNo %>';

	$(function() {
		printReviewCard();

		$(document).on('click', '.prev-slide, .next-slide', function () {
			let slider = $(this).closest('.post-image-slider');
			let track = slider.find('.post-image-track');
			let slides = track.find('.slide');
			let currentIndex = slider.data('index') || 0;

			if ($(this).hasClass('next-slide')) {
				currentIndex = (currentIndex + 1) % slides.length;
			} else {
				currentIndex = (currentIndex - 1 + slides.length) % slides.length;
			}

			let offset = -currentIndex * 100;
			track.css('transform', `translateX(\${offset}%)`);
			slider.data('index', currentIndex);
		});

		$(document).on('click', '.content-region', function() {
			let planNo = $(this).data('plan-no');
			window.open("http://localhost:28080/PlanIt/itinerary.do?planNo="+planNo, "_blank");
		});

      $(document).on('click', '.like-button', function() {
         let button = $(this);
         let reviewNo = $(this).closest('.post-container').data('review-no');

         likeButton(reviewNo, button);
      });

      $(document).on('click', '.submit-comment', function() {
         let reviewNo = $(this).closest('.post-container').data('review-no');
         let commentContent = $(this).siblings('.comment-input').val();
         let commentDiv = $(this).closest('.post-comment-input').siblings('.post-comments-wrapper');
         
         writeComments(reviewNo, commentContent, commentDiv);

         $(this).siblings('.comment-input').val("");
      })

      // 수정 버튼 클릭 시
      $(document).on('click', '.edit-comment-btn', function () {
         let commentBox = $(this).closest('.comment');
         let commentNo = commentBox.data('comment-no');
         let oldText = commentBox.find('.comment-content').text().trim()

         let inputBox = `<input type="text" class="edit-input" value="\${oldText}" />
                        <button class="save-edit-btn">저장</button>`;

         commentBox.html(inputBox).data('comment-no', commentNo);
      });

      // 저장 버튼 클릭 시
      $(document).on('click', '.save-edit-btn', function () {
         let commentBox = $(this).closest('.comment');

         let commentNo = commentBox.data('comment-no');
         let newContent = commentBox.find('.edit-input').val();

         editComment(commentBox, commentNo, newContent);
      });

      // 삭제 버튼 클릭 시
      $(document).on('click', '.delete-comment-btn', function () {
         if (!confirm("정말 삭제하시겠습니까?")) return;

         let commentDiv = $(this).closest('.comment');
         let commentNo = commentDiv.data('comment-no');

         deleteComment(commentDiv, commentNo);

         
      });
	});

	const printReviewCard = () => {
		$.ajax({
			url : '/PlanIt/getPlanReviewList.do',
			method : 'post',
			dataType : 'json',
			success : function(res) {
				$.each(res, function(index, data) {
					let writerImg = data.writerImg;
					if(writerImg == null || writerImg == "") {
						writerImg = '<%=request.getContextPath() + "/resource/img/기본프로필.png"%>';
					}
					let writerName = data.writerName;
					let reviewDate = data.reviewDate.substring(0, 10).trim();
					let planNo = data.planNo;
					let reviewScore = data.reviewScore/2;
					let reviewTitle = data.reviewTitle;
					let regionName = data.regionName;
               let reviewContent = data.reviewContent.replace(/\n/g, "<br>");

					let code = `
					<div class="post-container" data-review-no="\${data.reviewNo}" >
						<div class="post-header">
							<div class="writer-wrapper">
								<img class="profile-img" src="/upload/\${writerImg}" alt="프로필 이미지">
								<span class="username">\${writerName}</span>
								<span class="review-date">\${reviewDate}</span>
							</div>
							<div class="content-region" data-plan-no="\${planNo}">\${regionName}</div>
						</div>
					
						<div class="post-image-slider">
							<div class="post-image-track">`;

					$.each(data.reviewImgs, function(i, value) {
						code += `
								<div class="slide">
									<img src="/upload/\${value.fileSaveName}" alt="여행 사진">
								</div>`;
					});
					code += `
							</div>
							<button class="prev-slide">&#10094;</button>
							<button class="next-slide">&#10095;</button>
						</div>

						<div class="post-actions">
							<div class="like">
								<button class="like-button" >❤️ 좋아요</button>
								<span class="like-count">좋아요 \${data.like}개</span>
							</div>
							<span class="rating">일정 점수 : ⭐ \${reviewScore}점</span>
						</div>
						
						<div class="post-content-wrapper">
                     <span class="content-title">\${reviewTitle}</span>
                     <span class="content-text">\${reviewContent}</span>
						</div>
						
						<div class="post-comments">
                     <div class="post-comments-wrapper">`;
						$.each(data.comments, function(i, value) {
							code += `
							<div class="comment" data-comment-no="\${value.commentNo}">
                        <div class="comment-wrapper">`;
                     if(value.userNo == userNo) {
                        code += `<span class="comment-user">나</span>`
                        
                     } else {
                        code += `
                        <span class="comment-user">
                           \${value.userName}
                        </span>`;
                     }
                     code += `<span class="comment-content">
                              \${value.commentContent.replace(/\n/g, "<br>")}
                           </span>
                        </div>`;

                        if(value.userNo == userNo) {
                           code += `
                           <div class="btn-set">
                              <button class="edit-comment-btn">수정</button>
                              <button class="delete-comment-btn">삭제</button>
                           </div>`;
                        }

                     code+= `</div>`;
						});
						code += `
                     </div>
							<div class="post-comment-input">
								<input type="text" placeholder="댓글 달기..." class="comment-input">
								<button class="submit-comment">게시</button>
							</div>
						</div>`;

					code += `</div>` // post-container 닫는용도
					$('.review-container').append(code);
				});


			},
			error : function() {
				alert('에러 발생');
			}
		})
	}

   const likeButton = (reviewNo, button) => {
      $.ajax({
         url : '/PlanIt/userloginCheck.do',
         method : 'post',
         dataType : 'text',
         success : function(res) {
            if(res != 0) {
               $.ajax({
                  url : '/PlanIt/likeButton.do',
                  method : 'post',
                  dataType : 'text',
                  data : {reviewNo : reviewNo},
                  success : function(result) {
                     let chk = parseInt(result, 10);

                     let like = button.closest('.like').find('.like-count');

                     // 숫자만 추출
                     let liketext = like.text().match(/\d+/);
                     let cnt = 0;
                     if(liketext != null) cnt = parseInt(liketext[0], 10);

                     if(chk == 0 && cnt > 0) cnt -= 1;
                     else if (chk == 1) cnt += 1;

                     like.text(`좋아요 \${cnt}개`);
                  },
                  error : function(xhr) {
                     console.log(xhr.status);
                  }
               });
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
                        alert('로그인 완료.');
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

   const writeComments = (reviewNo, commentContent, commentDiv) => {
      $.ajax({
         url : '/PlanIt/userloginCheck.do',
         method : 'post',
         dataType : 'text',
         success : function(res) {
            if(res != 0) {
               $.ajax({
                  url : '/PlanIt/writeComments.do',
                  method : 'post',
                  dataType : 'json',
                  data : {
                     reviewNo : reviewNo,
                     commentContent : commentContent
                  },
                  success : function(result) {
                     let chk = parseInt(result.chk, 10);
                     let commentNo = parseInt(result.commentNo, 10);
                     if(chk == 1) {
                        code = `
                        <div class="comment" data-comment-no="\${commentNo}">
                           <div class="comment-wrapper">
                              <span class="comment-user">
                                 나
                              </span>
                              <span class="comment-content">
                                 \${commentContent.replace(/\n/g, "<br>")}
                              </span>
                           </div>
                           <div class="btn-set">
                              <button class="edit-comment-btn">수정</button>
                              <button class="delete-comment-btn">삭제</button>
                           </div>
                        </div>`;
                        $(commentDiv).append(code);
                     }
                  },
                  error : function(xhr) {
                     console.log(xhr.status);
                  }
               });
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
                        alert('로그인 완료.');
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

   const editComment = (commentBox, commentNo, newContent) => {
      $.ajax({
         url: '/PlanIt/editComment.do',
         method: 'post',
         dataType: 'text',
         data: {
            commentNo: commentNo,
            commentContent: newContent
         },
         success: function (res) {
            if(parseInt(res, 10) != 0) {
               commentBox.html(`
               <div class="comment-wrapper">
                  <span class="comment-user">나</span>
                  <span class="comment-content">
                     \${newContent}
                  </span>
               </div>
                  <div class="btn-set">
                     <button class="edit-comment-btn">수정</button>
                     <button class="delete-comment-btn">삭제</button>
                  </div>
               `);
            }
         },
         error: function () {
            alert("수정 실패");
         }
      });
   }

   const deleteComment = (commentDiv, commentNo) => {
      $.ajax({
         url: '/PlanIt/deleteComment.do',
         method: 'post',
         data: {commentNo: commentNo},
         success: function (res) {
            if(parseInt(res, 10) != 0) {
               commentDiv.remove();
            }
         },
         error: function () {
            alert("삭제 실패");
         }
      });
   }
</script>

</head>
<body>
<div class="review-container">
	<h2 class="review-title">후기 커뮤니티</h2>
</div>
<jsp:include page="/WEB-INF/view/temp/main/footer.jsp"></jsp:include>
</body>

<script>
</script>
<style>
body {
  padding-top: 130px;
  background-color: #F3F6FB;
  font-family: 'Noto Sans KR', sans-serif;
}

.review-container {
   max-width: 900px;
  margin: 60px auto;
  display: flex;
  flex-direction: column;
  gap: 30px;
  padding: 0 20px;
}

.review-title {
  font-size: 28px;
  font-weight: 800;
  color: #153D8A;
  margin-bottom: 10px;
  padding-left: 12px;
  border-left: 5px solid #4A66FF;
}

.post-container {
  background-color: #ffffff;
  border-radius: 16px;
  box-shadow: 0 8px 24px rgba(0, 0, 0, 0.05);
  overflow: hidden;
  display: flex;
  flex-direction: column;
}

.post-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 16px 24px;
  border-bottom: 1px solid #E0E6EF;
}

.writer-wrapper {
  display: flex;
  align-items: center;
  gap: 12px;
}

.profile-img {
  width: 42px;
  height: 42px;
  border-radius: 50%;
  object-fit: cover;
}

.username {
  font-weight: bold;
  color: #153D8A;
  font-size: 15px;
}

.review-date {
  font-size: 13px;
  color: #888;
  margin-left: 8px;
}

.post-image-slider {
  position: relative;
  width: 100%;
  overflow: hidden;
}

.post-image-track {
  display: flex;
  transition: transform 0.4s ease-in-out;
  width: 100%;
}

.slide {
	position: relative;
	width: 100%;
	min-width: 100%;
	padding-top: 60%;
	overflow: hidden;
	background-color: #f0f0f0;
	display: flex;
	align-items: center;
	justify-content: center;
}

.slide img {
	position: absolute;
	top: 0;
	left: 0;
	width: 100%;
	height: 100%;
	object-fit: contain;
}

.prev-slide, .next-slide {
  width: 36px;
  height: 36px;
  position: absolute;
  top: 50%;
  transform: translateY(-50%);
  background-color: rgba(0,0,0,0.5);
  color: white;
  border: none;
  font-size: 18px;
  border-radius: 50%;
  cursor: pointer;
  z-index: 2;
}

.prev-slide {
  left: 12px;
}

.next-slide {
  right: 12px;
}

.post-actions {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 12px 24px;
  border-top: 1px solid #E0E6EF;
  font-size: 15px;
}

.like-button {
  background: none;
  border: none;
  color: #FF5C5C;
  font-size: 16px;
  font-weight: 600;
  cursor: pointer;
}

.like-count {
  margin-left: 8px;
  color: #555;
}

.rating {
  color: #FFAA00;
  font-weight: bold;
}

.post-content-wrapper {
  padding: 16px 24px;
  display: flex;
  flex-direction: column;
  gap: 6px;
}

.content-region {
  background-color: #E6ECF5;
  color: #153D8A;
  font-size: 17px;
  font-weight: 600;
  padding: 5px 20px;
  border-radius: 12px;
  display: inline-block;
  width: fit-content;
  margin-bottom: 6px;
  cursor: pointer;
}

.content-title {
  font-size: 17px;
  font-weight: bold;
  color: #333;
}

.content-text {
  font-size: 14px;
  color: #444;
  line-height: 1.6;
}

.post-comments {
  padding: 16px 24px;
  border-top: 1px solid #E0E6EF;
  font-size: 14px;
  color: #333;
}

.post-comments-wrapper {
   display: flex;
   flex-direction: column;
   gap: 10px;
}

.comment {
  margin-bottom: 6px;
  display: flex;
  align-items: center;
  flex-wrap: wrap;
  justify-content: space-between;
}

.comment-user {
  font-weight: bold;
  color: #153D8A;
  margin-right: 6px;
}

.comment button.edit-comment-btn,
.comment button.delete-comment-btn,
.save-edit-btn {
  background-color: #E6ECF5;
  border: none;
  color: #153D8A;
  font-weight: 600;
  padding: 4px 10px;
  font-size: 13px;
  border-radius: 8px;
  margin-left: 6px;
  cursor: pointer;
  transition: all 0.2s ease;
}

.comment button.edit-comment-btn:hover,
.comment button.delete-comment-btn:hover,
.save-edit-btn:hover {
  background-color: #4A66FF;
  color: white;
}

.edit-input {
  flex: 1;
  border: 1px solid #ccc;
  padding: 6px 10px;
  border-radius: 6px;
  font-size: 14px;
  margin-right: 6px;
  outline: none;
  width: 70%;
}

.post-comment-input {
  display: flex;
  gap: 10px;
  margin-top: 12px;
}

.comment-input {
  flex: 1;
  border: 1px solid #ccc;
  padding: 8px 10px;
  border-radius: 6px;
  outline: none;
  font-size: 14px;
}

.submit-comment {
  background-color: #4A66FF;
  color: white;
  border: none;
  padding: 8px 16px;
  font-size: 14px;
  border-radius: 6px;
  cursor: pointer;
  transition: background-color 0.2s ease;
}

.submit-comment:hover {
  background-color: #354fcc;
}
</style>
</html>