<%@ page import = "java.sql.*, java.util.*"%>
<%@ page language="java" contentType="text/html" pageEncoding="UTF-8"%>
<!doctype html>
<html lang="en">

<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>wine shop</title>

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
            background-image: url("img/background.png") !important;
            background-size: 100% !important;
            margin: 0px !important;
            padding: 0px !important;
        }

        .card {
            background-image: url("img/itemback.png");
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
    </style>

</head>

<body>
    <header>
        <div class="navbar navbar-dark">
            <div class="container">
                <div class="row">
                    <div class="col-9">
                        <a href="index.jsp" class="navbar-brand d-flex align-items-center">
                            <img src="img/logo.svg" class="img-fluid" width="50%" alt="">
                        </a>
                    </div>
                </div>
                <div class="row">
                    <!--搜尋開始----------------->
                    <form action="search.jsp" method="POST">
                        <div class="row">
                            <div class="col-8 ps-4">
                                <input type="text" class="form-control2" id="recipient-name" name="search"
                                    placeholder="Search">
                            </div>
                            <div class="col-4">
                                <button type="submit" class="btn">
                                    <i class="fas fa-search fa-lg" style="color: rgba(255,255,255,0.55);"></i>
                                </button>
                            </div>
                        </div>
                    </form>
                    <!--搜尋結束----------------->
                    <div class="col-4">
                        <a href="checkcart.jsp">
                            <button type="button" class="btn">
                                <i class="fas fa-shopping-cart fa-lg" style="color: rgba(255,255,255,0.55);"></i>
                            </button>
                        </a>
                    </div>
                    <!--人頭按鈕------------------------------------------------------------------------------------>
                    <%
Class.forName("com.mysql.jdbc.Driver");
String url="jdbc:mysql://localhost/?serverTimezone=UTC";
Connection con=DriverManager.getConnection(url,"root","1234");
String sql="USE `store`";
con.createStatement().execute(sql);


if(session.getAttribute("account") != null)
{%>
                    <div class="col-4">
                        <button type="button" class="btn" data-bs-toggle="modal" data-bs-target="#exampleModal">
                            <a href="member.jsp"><i class="fas fa-user-alt fa-lg"
                                    style="color: rgba(255,255,255,0.55);"></i></a>
                        </button>
                    </div>
                    <%}
else
{%>
                    <div class="col-4">
                        <button type="button" class="btn" data-bs-toggle="modal" data-bs-target="#exampleModal">
                            <i class="fas fa-user-alt fa-lg" style="color: rgba(255,255,255,0.55);"></i>
                        </button>
                        <div class="modal fade" id="exampleModal" tabindex="-1" aria-labelledby="exampleModalLabel"
                            aria-hidden="true">
                            <div class="modal-dialog">
                                <div class="modal-content">
                                    <div class="modal-header">
                                        <h4 class="modal-title" id="exampleModalLabel">Log in</h4>
                                        <button type="button" class="btn-close" data-bs-dismiss="modal"
                                            aria-label="Close"></button>
                                    </div>
                                    <!--登入表單開始------------------------------------->
                                    <form action="check.jsp" method="POST">
                                        <div class="modal-body">
                                            <div class="mb-3">
                                                <label for="recipient-name" class="col-form-label">Account:</label>
                                                <input type="text" class="form-control" name="account" required>
                                            </div>
                                            <div class="mb-3">
                                                <label for="recipient-name" class="col-form-label">Password:</label>
                                                <input type="text" class="form-control" id="recipient-name2"
                                                    name="password" required>
                                            </div>
                                        </div>
                                        <div class="modal-footer">
                                            <a href="sign_up.jsp">
                                                <button type="button" class="btn btn-secondary text-center"
                                                    style="letter-spacing: .3rem;">SIGN UP</button>
                                            </a>
                                            <button class="btn btn-primary text-center" style="letter-spacing: .3rem;"
                                                type="submit">SUBMIT</button>
                                        </div>
                                    </form>
                                    <!--登入表單結束------------------------------------>
                                </div>
                            </div>
                        </div>
                    </div>
                    <%}%>
<!--人頭按鈕------------------------------------------------------------------------------------>
                    <div class="col-4">
                        <button class="navbar-toggler" onclick="openNav()">
                            <span class="navbar-toggler-icon"></span>
                        </button>
                    </div>
                </div>
                <div id="myNav" class="overlay">
                    <a href="javascript:void(0)" class="closebtn" onclick="closeNav()">&times;</a>
                    <div class="overlay-content">
                        <nav class="navbar navbar-expand-lg rounded" aria-label="Twelfth navbar example">
                            <div class="container-fluid">
                                <div class="navbar-collapse justify-content-md-center" id="navbarsExample10">
                                    <ul class="navbar-nav">
                                        <li class="nav-item">
                                            <a class="nav-link" aria-current="page" href="about.jsp">About Us</a>
                                        </li>
                                        <li class="nav-item dropdown">
                                            <a class="nav-link dropdown-toggle" data-bs-toggle="dropdown" href="#"
                                                role="button" aria-expanded="false">Wines</a>
                                            <ul class="dropdown-menu text-center" style="min-width: 16rem;">
                                                <li><a class="dropdown-item" href="product.jsp">All Wines</a></li>
                                                <li>
                                                    <hr class="dropdown-divider">
                                                </li>
                                                <li><a class="dropdown-item" href="red.jsp">Red Wine</a></li>
                                                <li><a class="dropdown-item" href="white.jsp">White Wine</a></li>
                                                <li><a class="dropdown-item" href="sparkling.jsp">Sparkling Wine</a>
                                                </li>
                                            </ul>
                                        </li>
                                        <li class="nav-item dropdown">
                                            <a class="nav-link dropdown-toggle" data-bs-toggle="dropdown" href="#"
                                                role="button" aria-expanded="false">Country</a>
                                            <ul class="dropdown-menu text-center" style="min-width: 16rem;">
                                                <li><a class="dropdown-item" href="italy.jsp">Italy</a></li>
                                                <li><a class="dropdown-item" href="french.jsp">French</a></li>
                                                <li><a class="dropdown-item" href="germany.jsp">Germany</a></li>
                                                <li><a class="dropdown-item" href="argentina.jsp">Argentina</a>
                                                </li>
                                                <li><a class="dropdown-item" href="usa.jsp">United States</a></li>
                                            </ul>
                                        </li>
                                        <li class="nav-item">
                                            <a class="nav-link" aria-current="page" href="checkmember.jsp">Member
                                                Profile</a>
                                        </li>
                                    </ul>
                                </div>
                            </div>
                        </nav>
                    </div>
                </div>

            </div>
        </div>
    </header>

    <main>

        <!-- Red -->

        <section class="pt-3 text-center">
            <div class="container">
                <div class="row">
                    <h1 style="color: white;text-decoration: underline;">RED WINE</h1>
                </div>
            </div>
        </section>
        <section class="py-3">
            <div class="container">
                <div class="row row-cols-1 row-cols-sm-2 row-cols-md-3 g-3">
                    <%
try {
//Step 1: 載入資料庫驅動程式 
    Class.forName("com.mysql.jdbc.Driver");
    try {
//Step 2: 建立連線 	
        
        
		
        if(con.isClosed())
           out.println("連線建立失敗");
        else {
//Step 3: 選擇資料庫   
           sql="USE `store`";
           con.createStatement().execute(sql);

           sql="SELECT * FROM product WHERE `add`='true' AND  kind_id='K001'";
         PreparedStatement pstmt = con.prepareStatement(sql);
         ResultSet rs=pstmt.executeQuery();

          while(rs.next()){
          %>
                    <a href="product_detail.jsp?pid=<%=rs.getString("pid")%>">
                        <div class="col py-3">
                            <div class="card shadow-sm">
                                <div class="container text-center">
                                    <img src="img/<%=rs.getString("pic1")%>.png" class="img-fluid py-3" width="150"
                                        height="auto" alt="red/ar1">
                                </div>
                                <div class="card-body">
                                    <h5 class="card-title">BRAND : <%=rs.getString("product_brand")%>
                                    </h5>
                                    <h5 class="card-title">NAME : <%=rs.getString("product_name")%></h5>
                                    <p class="card-text"><%=rs.getString("product_note")%></p>
                                    <p class="card-text">NT$ <%=rs.getString("product_price")%></p>
                                </div>
                            </div>
                        </div>
                    </a>
                    <%
        }
        %>
                </div>
                <!--row-->
            </div>
            <!--container-->
            </section>
            <% 
    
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

            <!-- white -->

            <section class="pt-3 text-center">
                <div class="container">
                    <div class="row">
                        <h1 style="color: white;text-decoration: underline;">WHITE WINE</h1>
                    </div>
                </div>
            </section>
            <section class="py-3">
                <div class="container">
                    <div class="row row-cols-1 row-cols-sm-2 row-cols-md-3 g-3">
                        <%
try {
//Step 1: 載入資料庫驅動程式 
    Class.forName("com.mysql.jdbc.Driver");
    try {
//Step 2: 建立連線 	
        
		
		
        if(con.isClosed())
           out.println("連線建立失敗");
        else {
//Step 3: 選擇資料庫   
           sql="USE `store`";
           con.createStatement().execute(sql);

           sql="SELECT * FROM product WHERE  `add`='true' AND kind_id='K002'";
         PreparedStatement pstmt = con.prepareStatement(sql);
         ResultSet rs=pstmt.executeQuery();

          while(rs.next()){
          %>
                        <a href="product_detail.jsp?pid=<%=rs.getString("pid")%>">
                            <div class="col py-3">
                                <div class="card shadow-sm">
                                    <div class="container text-center">
                                        <img src="img/<%=rs.getString("pic1")%>.png" class="img-fluid py-3" width="150"
                                            height="auto" alt="red/ar1">
                                    </div>
                                    <div class="card-body">
                                        <h5 class="card-title">BRAND : <%=rs.getString("product_brand")%>
                                        </h5>
                                        <h5 class="card-title">NAME : <%=rs.getString("product_name")%>
                                        </h5>
                                        <p class="card-text"><%=rs.getString("product_note")%></p>
                                        <p class="card-text">NT$ <%=rs.getString("product_price")%></p>
                                    </div>
                                </div>
                            </div>
                        </a>
                        <%
        }
        %>
                    </div>
                    <!--row-->
                </div>
                <!--container-->
            </section>
            <% 
    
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

            <!-- SPARKLING WINE -->

            <section class="pt-3 text-center">
                <div class="container">
                    <div class="row">
                        <h1 style="color: white;text-decoration: underline;">SPARKLING WINE</h1>
                    </div>
                </div>
            </section>
            <section class="py-3">
                <div class="container">
                    <div class="row row-cols-1 row-cols-sm-2 row-cols-md-3 g-3">
                        <%
try {
//Step 1: 載入資料庫驅動程式 
    Class.forName("com.mysql.jdbc.Driver");
    try {
//Step 2: 建立連線 	
        
		
		
        if(con.isClosed())
           out.println("連線建立失敗");
        else {
//Step 3: 選擇資料庫   
           sql="USE `store`";
           con.createStatement().execute(sql);

           sql="SELECT * FROM product WHERE  `add`='true' AND kind_id='K002'";
         PreparedStatement pstmt = con.prepareStatement(sql);
         ResultSet rs=pstmt.executeQuery();

          while(rs.next()){
          %>
                        <a href="product_detail.jsp?pid=<%=rs.getString("pid")%>">
                            <div class="col py-3">
                                <div class="card shadow-sm">
                                    <div class="container text-center">
                                        <img src="img/<%=rs.getString("pic1")%>.png" class="img-fluid py-3" width="150"
                                            height="auto" alt="red/ar1">
                                    </div>
                                    <div class="card-body">
                                        <h5 class="card-title">BRAND : <%=rs.getString("product_brand")%>
                                        </h5>
                                        <h5 class="card-title">NAME : <%=rs.getString("product_name")%>
                                        </h5>
                                        <p class="card-text"><%=rs.getString("product_note")%></p>
                                        <p class="card-text">NT$ <%=rs.getString("product_price")%></p>
                                    </div>
                                </div>
                            </div>
                        </a>
                        <%
        }
        %>
                    </div>
                    <!--row-->
                </div>
                <!--container-->
            </section>
            <% 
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

            <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.1/dist/js/bootstrap.bundle.min.js"
                integrity="sha384-gtEjrD/SeCtmISkJkNUaaKMoLD0//ElJ19smozuHV6z3Iehds+3Ulb9Bn9Plx0x4"
                crossorigin="anonymous">
            </script>
            <script src="js/nav.js"></script>
</body>

</html>