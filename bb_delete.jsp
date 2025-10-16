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
			request.setCharacterEncoding("UTF-8"); 
			Statement stmt=con.createStatement();
			String deletProduct="delete from product where pid LIKE '"+request.getParameter("pid")+"'";
            stmt.executeUpdate(deletProduct); 
				
				con.createStatement().execute(sql);
//Step 6: 關閉連線
				con.close();
//Step 5: 顯示結果 
          //直接顯示最新的資料
				out.println("<script>alert('刪除成功！'); window.location='backstages.jsp'</script>") ;
			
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
