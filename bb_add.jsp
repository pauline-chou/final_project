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
           String new_kind_id=request.getParameter("kind_id"); 
           String new_product_kind=request.getParameter("product_kind");
		   String new_product_price=request.getParameter("product_price");
		   String new_pic1=request.getParameter("pic1");
		   String new_pic2=request.getParameter("pic2");
		   String new_pic3=request.getParameter("pic3");
		   String new_inventory=request.getParameter("inventory");
		   String new_product_name=request.getParameter("product_name");
		   String new_product_brand=request.getParameter("product_brand");
		   String new_product_area=request.getParameter("product_area");
		   String new_product_year=request.getParameter("product_year");
		   String new_product_alcohol=request.getParameter("product_alcohol");
		   String new_product_capacity=request.getParameter("product_capacity");
		   String new_product_color=request.getParameter("product_color");
		   String new_product_flavor=request.getParameter("product_flavor");
		   String new_product_smell=request.getParameter("product_smell");
		   String new_product_note=request.getParameter("product_note");
		   String new_brand_note=request.getParameter("brand_note");

     
//Step 4: 執行 SQL 指令	
           sql="INSERT product (`kind_id`, `product_kind`, `product_price`, `pic1`, `pic2`, `pic3`, `inventory`, `product_name`, `product_brand`, `product_area`, `product_year`, `product_alcohol`, `product_capacity`, `product_color`, `product_flavor`, `product_smell`, `product_note`, `brand_note`, `add`) ";
           sql+="VALUES ('" + new_kind_id + "', ";
           sql+="'"+new_product_kind+"\', ";
           sql+="'"+new_product_price+"', ";
           sql+="'"+new_pic1+"', "; 
		   sql+="'"+new_pic2+"', "; 
		   sql+="'"+new_pic3+"', "; 
		   sql+="'"+new_inventory+"', "; 
		   sql+="'"+new_product_name+"', "; 
		   sql+="'"+new_product_brand+"', "; 
		   sql+="'"+new_product_area+"', "; 
		   sql+="'"+new_product_year+"', "; 
		   sql+="'"+new_product_alcohol+"', "; 
		   sql+="'"+new_product_capacity+"', "; 
		   sql+="'"+new_product_color+"', "; 
		   sql+="'"+new_product_flavor+"', "; 
		   sql+="'"+new_product_smell+"', "; 
		   sql+="'"+new_product_note+"', ";
		   sql+="'"+new_brand_note+"', ";		   
           sql+="'"+"true"+"') ";

		   

	   

           con.createStatement().execute(sql);
//Step 6: 關閉連線
           con.close();
//Step 5: 顯示結果 
          //直接顯示最新的資料
           out.println("<script>alert('新增成功！'); window.location='backstages.jsp'</script>") ;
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