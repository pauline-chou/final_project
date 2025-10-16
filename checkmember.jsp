<%@ page import = "java.sql.*, java.util.*"%>
<%@ page language="java" contentType="text/html" pageEncoding="UTF-8"%>
<%
Class.forName("com.mysql.jdbc.Driver");
String url="jdbc:mysql://localhost/?serverTimezone=UTC";
Connection con=DriverManager.getConnection(url,"root","1234");
String sql="USE `store`";
con.createStatement().execute(sql);

if(session.getAttribute("account") != null ){
	%><meta http-equiv="refresh" content="0;url=member.jsp">
	<%
}
else{
	con.close();//結束資料庫連結
    out.println("<script>self.location=document.referrer; alert('請先登入');</script>");
}
%>
