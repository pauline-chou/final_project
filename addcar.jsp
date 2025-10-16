<!-- Step 0: import library -->
<%@ page import = "java.sql.*, java.util.*"%>
<%@ page language="java" contentType="text/html" pageEncoding="UTF-8"%>
<html>

<head>
   <title>addcart</title>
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
		   String pic1=request.getParameter("pic1");
           String product_name=request.getParameter("product_name");
		   String product_price=request.getParameter("product_price");
		   String account=(String)session.getAttribute("account");
		   String pid=request.getParameter("pid");
		   String inventory = request.getParameter("inventory");//庫存
		   String buy = request.getParameter("buy");//消費者選取數量

//Step 4: 執行 SQL 指令	
           sql="insert into cart (`pic1`, `product_name`, `buy`, `product_price`,`account`,`pid`,`inventory`) ";
           sql+="VALUES ('" + pic1 + "', ";
           sql+="'"+product_name+"', ";
           sql+="'"+buy+"', ";
           sql+="'"+product_price+"', ";
		   sql+="'"+account+"', ";
		   sql+="'"+pid+"', ";
		   sql+="'"+inventory+"') ";
		   
		   
		Boolean rs = con.createStatement().execute(sql);
		if(rs==true)
		{
			out.print("新增失敗");
			response.sendRedirect("product.jsp");
		}
		else
		{								
			out.print("<script>alert('新增成功！'); window.location='cart.jsp'</script>");               
		}
//Step 6: 關閉連線
           con.close();
//Step 5: 顯示結果 
          //直接顯示最新的資料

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