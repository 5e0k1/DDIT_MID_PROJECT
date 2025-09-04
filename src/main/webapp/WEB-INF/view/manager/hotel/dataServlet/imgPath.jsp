<%@page import="java.util.HashMap"%>
<%@page import="java.util.Map"%>
<%@page import="com.google.gson.Gson"%>
<%@ page language="java" contentType="application/json; charset=UTF-8"
    pageEncoding="UTF-8"%>
<% String imgPath = (String)request.getAttribute("imgPath");
Map map = new HashMap();
map.put("imgPath", imgPath);

Gson gson = new Gson();
String data =gson.toJson(map);

out.print(data);
out.flush();
%>    
