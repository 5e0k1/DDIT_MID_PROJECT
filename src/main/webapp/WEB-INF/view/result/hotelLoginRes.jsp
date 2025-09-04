<%@page import="kr.or.ddit.planit.vo.CompanyVo"%>
<%@page import="com.google.gson.GsonBuilder"%>
<%@page import="com.google.gson.Gson"%>
<%@page import="kr.or.ddit.planit.vo.UserVo"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%

CompanyVo vo = (CompanyVo)request.getAttribute("res");

String ss = null;
int res = 0;

Gson gson = new Gson();
if(vo != null) {
	ss = gson.toJson(vo);
	res = 1;
}




if (res > 0) {
%>
{ "flag" : "성공" }
<%
} else {
%>
{ "flag" : "실패" }
<%
}
%>