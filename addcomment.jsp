<%@ page import = "java.sql.*, java.util.*"%>
<%@ page language="java" contentType="text/html" pageEncoding="UTF-8"%>
<html>
<head>
<title>add</title>
</head>
<body>
<%! // 換行
String newline(String str){
	int index=0;
	while((index=str.indexOf("\n"))!=-1)
		str=str.substring(0,index)+"<br>"+str.substring(index+1);
	return(str);
}
%>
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
			String pid=request.getParameter("pid");
			String pnum=request.getParameter("page");
			String name=request.getParameter("name"); 
			String msg_content=request.getParameter("msg_content");
			String new_contentbr=newline(msg_content);
		   
			
			
			java.sql.Date new_date=new java.sql.Date(System.currentTimeMillis());
				
//Step 4: 執行 SQL 指令	
			sql="INSERT message (`pid`,`pnum`,`name`,`msg_date`,`msg_content`) ";
			sql+="VALUES ('" + pid + "', ";
			sql+="'" + pnum + "', ";
			sql+="'" + name + "', ";
			sql+="'" + new_date + "', ";
			sql+="'"+new_contentbr+"') ";
			
			con.createStatement().execute(sql);
			con.close();
				

//Step 5: 顯示結果 
          //直接顯示最新的資料
			response.sendRedirect("product_detail.jsp?pid="+pnum);

//Step 6: 關閉連線

			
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
