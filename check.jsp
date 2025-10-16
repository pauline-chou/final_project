<%@ page import = "java.sql.*, java.util.*"%>
<%@ page language="java" contentType="text/html" pageEncoding="UTF-8"%>
<%
Class.forName("com.mysql.jdbc.Driver");
String url="jdbc:mysql://localhost/?serverTimezone=UTC";
Connection con=DriverManager.getConnection(url,"root","1234");
String sql="USE `store`";
con.createStatement().execute(sql);
String account = request.getParameter("account");
String password = request.getParameter("password");
if(account.equals("admin1234") && password.equals("1234") ){
	session.setAttribute("account","admin1234");
	out.println("<script>alert('管理員登入成功！'); window.location='backstages.jsp'</script>") ;
}
else{
    sql = "SELECT * FROM `member` WHERE `account`= ? AND `password`= ?"  ; 
    PreparedStatement pstmt = con.prepareStatement(sql);
	
	pstmt.setString(1, request.getParameter("account"));
	pstmt.setString(2, request.getParameter("password"));
    ResultSet rs =pstmt.executeQuery();
    
    if(rs.next()){            
        session.setAttribute("account",request.getParameter("account"));
		con.close();//結束資料庫連結
        response.sendRedirect("member.jsp") ;
    }
    else{
		con.close();//結束資料庫連結
        out.println("<script>self.location=document.referrer; alert('帳號密碼不符，請重新登入');</script>") ;
	}
}
%>