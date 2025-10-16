<%@ page import = "java.sql.*, java.util.*"%>
<%@ page language="java" contentType="text/html" pageEncoding="UTF-8"%>
<%
session.removeAttribute("account");

response.sendRedirect("product.jsp") ;

%>