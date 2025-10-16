<%@ page import = "java.sql.*, java.util.*"%>
<%@ page language="java" contentType="text/html" pageEncoding="UTF-8"%>
<!doctype html>
<html lang="en">

<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="description" content="">
    <meta name="author" content="Mark Otto, Jacob Thornton, and Bootstrap contributors">
    <meta name="generator" content="Hugo 0.83.1">
    <title>Orders</title>

    <!-- CSS -->
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="css/fontawesome/css/all.css">
    <link rel="preconnect" href="https://fonts.gstatic.com">
    <link href="https://fonts.googleapis.com/css2?family=Courgette&display=swap" rel="stylesheet">

    <style>
        header {
            background-image: url("img/nav.png") !important;
            background-size: 100% !important;
        }

        main {
            background-image: url("img/b-bg.jpg") !important;
            background-size: 100% !important;
            margin: 0px !important;
            padding: 0px !important;
            color: #8E354A;
        }

        main .container {
            background-image: url("img/paper.png") !important;
            background-color: rgba(253, 249, 246, 0.74) !important;
            box-shadow: 4px 4px 12px rgb(0, 0, 0);
            background-size: 100% !important;

        }

        main p {
            color: black;
            font-size: 15px;
            margin-bottom: 0.5rem;

        }

        main table {
            width: 300px;
            color: black;
            font-size: 12px;
        }

        tbody,
        td,
        tfoot,
        th,
        thead,
        tr {
            border-color: inherit;
            border-style: double;
            border-width: 1px;
        }

        main td {
            padding: 0 10px;
        }

        main li,
        main a {
            color: #8E354A;
        }

        main .accordion-item {
            background-color: rgba(246, 253, 253, 0.384) !important;
        }

        main .accordion-button {
            background-color: rgba(246, 253, 253, 0.384);
        }

        main .accordion-button:not(.collapsed) {
            color: #C8A86B;
            background-color: #ffffff;
            box-shadow: inset 0 -1px 0 rgb(0 0 0 / 13%);
        }

        main .accordion-button:focus {
            border-color: none;
        }

        footer {
            background-image: url("img/nav.png") !important;
            background-size: 100% !important;
        }

        strong {
            font-family: 'Courgette', cursive;
            font-size: larger;
            letter-spacing: .5rem;
            color: black;
        }

        h2,
        h5 {
            color: #C8A86B;
        }
    </style>


</head>

<body>
    <header>
        <div class="navbar navbar-dark">
            <div class="container">
                <div class="row">
                    <div class="col-9">
                        <a href="backstages.jsp" class="navbar-brand d-flex align-items-center">
                            <!-- <strong class="me-2 fs-3" style="color: white;">COZY TIME</strong> -->
                            <img src="img/logo.svg" class="img-fluid" width="50%" alt="">
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </header>
    <main>
        <section class="p-7">
            <div class="container p-4">
                <h2 class="text-center my-4" style="letter-spacing: .3rem; ">Orders</h2>
                <div class="mb-1 px-6">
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
           sql="USE `store`";
           con.createStatement().execute(sql);

          sql="SELECT * FROM `order` ";
          ResultSet tmp=con.createStatement().executeQuery(sql);
            int x =1;
          while(tmp.next()){
%>
                    <div class="row px-5">
                        <p>訂單編號:<%=x%></p>
                        <p name="account1">購買人:<%=tmp.getString(2)%></p>

                        <%  String account1 = request.getParameter("account1");
         sql="SELECT * FROM `member` WHERE account='"+account1+"'";
          ResultSet tmx=con.createStatement().executeQuery(sql);
           while(tmx.next()){
          %>
                        <p>聯絡電話:0912345678</p>
                        <p>聯絡地址:桃園市中壢區</p>
		   <%}%>
                        <p>購買商品:<%=tmp.getString(3)%></p>
                        <p>總金額:$<%=tmp.getString(4)%></p>
                        <p>下單日期:<%=tmp.getString(5)%></p>
                    </div>
                    <hr>
                    <%x++;
			}
        %>
                </div>

            </div> <% 
     con.close();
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
        </section>

    </main>

    <footer>
        <div class="container py-1">
            <div class="row">
                <div class="col-sm">
                    <ul class="list-group container px-6">
                        <li class="list-group-item align-items-center text-center border-0 px-6"
                            style="font-weight: bolder;">
                            CONTACT US
                        </li>
                        <div>
                            <li class="list-group-item align-items-center border-0 px-6">
                                <i class="fas fa-map-marker-alt fa-lg ps-5"></i>
                                <span class="">地址：320桃園市中壢區中北路200號</span>
                            </li>
                            <li class="list-group-item  align-items-center border-0 px-6">
                                <a href="https://im.cycu.edu.tw/" style>
                                    <i class="fas fa-school fa-lg ps-5"></i>
                                    <span>學系：中原大學資訊管理學系</span>
                                </a>
                            </li>
                            <li class="list-group-item align-items-center border-0 px-6">
                                <a href="tel:+88632655401">
                                    <i class="fas fa-phone fa-lg ps-5"></i>
                                    <span>電話：+88632655401</span>
                                </a>
                            </li>
                            <%
	application.setAttribute("counter", "1");
	int counter;
    String strNo = (String)application.getAttribute("counter");
	counter = Integer.parseInt(strNo);
	if (session.isNew())
		counter++;                                       
	strNo = String.valueOf(counter); 
	application.setAttribute("counter", strNo);

%>
                            <li class="list-group-item align-items-center border-0 px-6" align="center">
                                <span>您是第&nbsp<%= counter %>&nbsp位貴客！</span>
                            </li>
                        </div>
                    </ul>
                </div>
                <div class="col-sm text-center">
                    <img class="img-fluid" width="160" height="160" src="img/4.svg" alt="">
                </div>
            </div>
        </div>
    </footer>

    <script>
        var myModal = document.getElementById('myModal')
        var myInput = document.getElementById('myInput')

        myModal.addEventListener('shown.bs.modal', function () {
            myInput.focus()
        })
    </script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.1/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-gtEjrD/SeCtmISkJkNUaaKMoLD0//ElJ19smozuHV6z3Iehds+3Ulb9Bn9Plx0x4" crossorigin="anonymous">
    </script>
    <script>
        function openNav() {
            document.getElementById("myNav").style.height = "100%";
        }

        function closeNav() {
            document.getElementById("myNav").style.height = "0%";
        }
    </script>



</body>

</html>