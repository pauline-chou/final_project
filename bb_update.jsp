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
		   String pid=request.getParameter("pid"); 
           String kind_id=request.getParameter("kind_id"); 
           String product_kind=request.getParameter("product_kind");
		   String product_price=request.getParameter("product_price");
		   String pic1=request.getParameter("pic1");
		   String pic2=request.getParameter("pic2");
		   String pic3=request.getParameter("pic3");
		   String inventory=request.getParameter("inventory");
		   String product_name=request.getParameter("product_name");
		   String product_brand=request.getParameter("product_brand");
		   String product_area=request.getParameter("product_area");
		   String product_year=request.getParameter("product_year");
		   String product_alcohol=request.getParameter("product_alcohol");
		   String product_capacity=request.getParameter("product_capacity");
		   String product_color=request.getParameter("product_color");
		   String product_flavor=request.getParameter("product_flavor");
		   String product_smell=request.getParameter("product_smell");
		   String product_note=request.getParameter("product_note");
		   String brand_note=request.getParameter("brand_note");

     
//Step 4: 執行 SQL 指令	
            sql = "UPDATE `product` SET `kind_id`='"+kind_id+"' WHERE `pid`='"+pid+"'";
			pstmt = con.prepareStatement(sql);
			pstmt.execute();
			sql = "UPDATE `product` SET `product_kind`='"+product_kind+"' WHERE `pid`='"+pid+"'";
			pstmt = con.prepareStatement(sql);
			pstmt.execute();
			sql = "UPDATE `product` SET `product_price`='"+product_price+"' WHERE `pid`='"+pid+"'";
			pstmt = con.prepareStatement(sql);
			pstmt.execute();
			sql = "UPDATE `product` SET `pic1`='"+pic1+"' WHERE `pid`='"+pid+"'";
			pstmt = con.prepareStatement(sql);
			pstmt.execute();
			sql = "UPDATE `product` SET `pic2`='"+pic2+"' WHERE `pid`='"+pid+"'";
			pstmt = con.prepareStatement(sql);
			pstmt.execute();
			sql = "UPDATE `product` SET `pic3`='"+pic3+"' WHERE `pid`='"+pid+"'";
			pstmt = con.prepareStatement(sql);
			pstmt.execute();
			sql = "UPDATE `product` SET `inventory`='"+inventory+"' WHERE `pid`='"+pid+"'";
			pstmt = con.prepareStatement(sql);
			pstmt.execute();
			sql = "UPDATE `product` SET `product_name`='"+product_name+"' WHERE `pid`='"+pid+"'";
			pstmt = con.prepareStatement(sql);
			pstmt.execute();
			sql = "UPDATE `product` SET `product_brand`='"+product_brand+"' WHERE `pid`='"+pid+"'";
			pstmt = con.prepareStatement(sql);
			pstmt.execute();
			sql = "UPDATE `product` SET `product_area`='"+product_area+"' WHERE `pid`='"+pid+"'";
			pstmt = con.prepareStatement(sql);
			pstmt.execute();
			sql = "UPDATE `product` SET `product_year`='"+product_year+"' WHERE `pid`='"+pid+"'";
			pstmt = con.prepareStatement(sql);
			pstmt.execute();
			sql = "UPDATE `product` SET `product_alcohol`='"+product_alcohol+"' WHERE `pid`='"+pid+"'";
			pstmt = con.prepareStatement(sql);
			pstmt.execute();
			sql = "UPDATE `product` SET `product_capacity`='"+product_capacity+"' WHERE `pid`='"+pid+"'";
			pstmt = con.prepareStatement(sql);
			pstmt.execute();
			sql = "UPDATE `product` SET `product_color`='"+product_color+"' WHERE `pid`='"+pid+"'";
			pstmt = con.prepareStatement(sql);
			pstmt.execute();
			sql = "UPDATE `product` SET `product_flavor`='"+product_flavor+"' WHERE `pid`='"+pid+"'";
			pstmt = con.prepareStatement(sql);
			pstmt.execute();
			sql = "UPDATE `product` SET `product_smell`='"+product_smell+"' WHERE `pid`='"+pid+"'";
			pstmt = con.prepareStatement(sql);
			pstmt.execute();
			sql = "UPDATE `product` SET `product_note`='"+product_note+"' WHERE `pid`='"+pid+"'";
			pstmt = con.prepareStatement(sql);
			pstmt.execute();
			sql = "UPDATE `product` SET `brand_note`='"+brand_note+"' WHERE `pid`='"+pid+"'";
			pstmt = con.prepareStatement(sql);
			pstmt.execute();

		   

//Step 6: 關閉連線
           con.close();
//Step 5: 顯示結果 
          //直接顯示最新的資料
		   out.println("<script>alert('更改成功！'); window.location='backstages.jsp'</script>") ;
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