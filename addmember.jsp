<!-- Step 0: import library -->
<%@ page import = "java.sql.*, java.util.*"%>
<%@ page language="java" contentType="text/html" pageEncoding="UTF-8"%>
<html>

<head>
   <title>addmember</title>
</head>

<body>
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
		   String account=request.getParameter("account");
		   String password=request.getParameter("password");		   
           String name=request.getParameter("name"); 
		   String phone=request.getParameter("phone"); 
		   String birthday=request.getParameter("birthday"); 
           String email=request.getParameter("email");
           String address=request.getParameter("address");       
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
           sql="INSERT `member` (`account`, `password`, `name`, `phone`, `birthday`, `email`, `address`, `gender`) ";
           sql+="VALUES ('" + account + "', ";
           sql+="'"+password+"', ";
           sql+="'"+name+"', ";
           sql+="'"+phone+"', ";   
           sql+="'"+birthday+"', ";
		   sql+="'"+email+"', ";
		   sql+="'"+address+"', ";
		   sql+="'"+gender+"') ";
		   session.setAttribute("account",account);
           con.createStatement().execute(sql);
//Step 6: 關閉連線
           con.close();
//Step 5: 顯示結果 
          //直接顯示最新的資料
           response.sendRedirect("member.jsp");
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
</body>

</html>