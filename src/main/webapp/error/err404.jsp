<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8" />
  <title>404 - 페이지를 찾을 수 없음</title>
  <style>
    body {
      font-family: 'Segoe UI', sans-serif;
      background: #f0f2f5;
      margin: 0; padding: 0;
      display: flex; align-items: center; justify-content: center;
      height: 100vh; text-align: center; color: #333;
    }
    .container {
      background: white;
      padding: 40px;
      border-radius: 16px;
      box-shadow: 0 10px 25px rgba(0,0,0,0.1);
      animation: fadeIn 0.5s ease;
    }
    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(-10px); }
      to { opacity: 1; transform: translateY(0); }
    }
    img.logo {
      width: 100px; height: 100px;
      border-radius: 12px;
      object-fit: cover;
      margin-bottom: 20px;
    }
    h1 { font-size: 24px; color: #222; margin-bottom: 10px; }
    p { color: #666; margin-bottom: 30px; }
    button {
      padding: 12px 20px;
      background-color: #1976d2;
      color: white;
      border: none;
      border-radius: 8px;
      font-size: 15px;
      cursor: pointer;
    }
    button:hover { background-color: #155fa0; }
  </style>
</head>
<body>
  <div class="container">
    <img src="/PlanIt/resource/img/logo.png" alt="로고" class="logo" />
    <h1>404 - 페이지를 찾을 수 없습니다</h1>
    <p>요청하신 페이지가 존재하지 않거나 이동되었습니다.</p>
    <button onclick="history.back()">이전 페이지로 돌아가기</button>
  </div>
</body>
</html>