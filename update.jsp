<%@ page import = "java.sql.*, java.util.*"%>
<%@ page language="java" contentType="text/html" pageEncoding="UTF-8"%>
<%
try {
//Step 1: 載入資料庫驅動程式 
    Class.forName("com.mysql.jdbc.Driver");
    try {
//Step 2: 建立連線 	
        String url="jdbc:mysql://localhost/?serverTimezone=UTC";
        String sql="";
        Connection con=DriverManager.getConnection(url,"root","1234");
        if(con.isClosed())
           out.println("連線建立失敗");
        else {
//Step 3: 選擇資料庫
			sql="use store";
			con.createStatement().execute(sql);
			PreparedStatement pstmt = con.prepareStatement(sql);
			pstmt.execute();
				String password=request.getParameter("password");		   
				String name=new String(request.getParameter("name").getBytes("ISO-8859-1"),"UTF-8"); 
				String phone=request.getParameter("phone"); 
				String birthday=request.getParameter("birthday"); 
				String email=request.getParameter("email");
				String address=new String(request.getParameter("address").getBytes("ISO-8859-1"),"UTF-8");       
				String gender=request.getParameter("gender");
				if(gender.equals("Male")){
					gender="Male";
				}
				else if(gender.equals("Female")){
					gender="Female";
				}
				else{
					gender="No gender";
				}
//Step 4: 執行 SQL 指令	
				sql = "UPDATE `member` SET `password`='"+password+"' WHERE `account`='"+session.getAttribute("account")+"'";
				pstmt = con.prepareStatement(sql);
				pstmt.execute();
				sql = "UPDATE `member` SET `name`='"+name+"' WHERE `account`='"+session.getAttribute("account")+"'";
				pstmt = con.prepareStatement(sql);
				pstmt.execute();
				sql = "UPDATE `member` SET `phone`='"+phone+"' WHERE `account`='"+session.getAttribute("account")+"'";
				pstmt = con.prepareStatement(sql);
				pstmt.execute();
				sql = "UPDATE `member` SET `birthday`='"+birthday+"' WHERE `account`='"+session.getAttribute("account")+"'";
				pstmt = con.prepareStatement(sql);
				pstmt.execute();
				sql = "UPDATE `member` SET `email`='"+email+"' WHERE `account`='"+session.getAttribute("account")+"'";
				pstmt = con.prepareStatement(sql);
				pstmt.execute();
				sql = "UPDATE `member` SET `address`='"+address+"' WHERE `account`='"+session.getAttribute("account")+"'";
				pstmt = con.prepareStatement(sql);
				pstmt.execute();
				sql = "UPDATE `member` SET `gender`='"+gender+"' WHERE `account`='"+session.getAttribute("account")+"'";
				pstmt = con.prepareStatement(sql);
				pstmt.execute();
				
//Step 6: 關閉連線
				con.close();
//Step 5: 顯示結果 
          //直接顯示最新的資料
				out.println("<script>alert('更改成功！'); window.location='member.jsp'</script>") ;
			
        }
	}
    catch (SQLException sExec) {
           out.println("SQL錯誤"+sExec.toString());
    }
}
catch (ClassNotFoundException err) {
   out.println("class錯誤"+err.toString());
}
%>
