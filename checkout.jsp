<!-- Step 0: import library -->
<%@ page import = "java.sql.*, java.util.*"%>
<%@ page language="java" contentType="text/html" pageEncoding="UTF-8"%>
<html>

<head>
   <title>checkout</title>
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

			sql = "SELECT * FROM `cart` WHERE `account`='" +session.getAttribute("account")+"'"; 
			ResultSet tmp =con.createStatement().executeQuery(sql);
           	while(tmp.next())
			{
                  
                  String account=(String)session.getAttribute("account");
                  String tot_name=request.getParameter("tot_name");
                  String subtotal=request.getParameter("subtotal");
				  java.sql.Date order_date=new java.sql.Date(System.currentTimeMillis());
				  
				  String pid = tmp.getString(7);
	              String inventory = tmp.getString(8);
				  String buy = tmp.getString(4);
				  

//Step 4: 執行 SQL 指令	
                  sql="insert into `order` (`account`,`tot_name`,`subtotal`,`order_date`,`pid`,`inventory`,`buy`) ";
                  sql+="VALUES ('" + account + "', ";
                  sql+="'"+tot_name+"', ";
                  sql+="'"+subtotal+"', ";
				  sql+="'"+order_date+"', ";
				  sql+="'"+pid+"', ";
				  sql+="'"+inventory+"', ";
                  sql+="'"+buy+"') ";
				  
				  
			con.createStatement().execute(sql);
								
			int inv = Integer.valueOf(inventory) - Integer.valueOf(buy);
			sql = " UPDATE `product` SET `inventory` = '"+inv+"' WHERE `pid` = '"+pid+"'";
			con.createStatement().executeUpdate(sql);
			
			sql = " UPDATE `product` SET `quantity` = '"+buy+"' WHERE `pid` = '"+pid+"'";
			con.createStatement().executeUpdate(sql);
			
			sql = "DELETE FROM cart WHERE account = '"+account+"'";
			con.createStatement().executeUpdate(sql);
			
			}
		Boolean rs = con.createStatement().execute(sql);
		if(rs==true)
		{
			out.print("新增失敗");
			response.sendRedirect("product.jsp");
		}
		else
		{								
			out.print("<script>alert('購買成功！'); window.location='member.jsp'</script>");               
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