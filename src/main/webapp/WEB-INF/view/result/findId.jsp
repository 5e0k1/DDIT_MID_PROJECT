<%@page import="kr.or.ddit.planit.vo.UserVo"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
	UserVo vo = (UserVo)request.getAttribute("res");

	String id = vo.getUserId();
	
%>

vid = <%= id%>
