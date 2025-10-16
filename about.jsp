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

        footer {
            background-image: url("img/nav.png") !important;
            background-size: 100% !important;
        }

        main {
            background-image: url("img/us-bg.png") !important;
            background-size: 100% !important;
            margin: 0px !important;
            padding: 0px !important;
            color: #8E354A;
        }
        
        main .card {
            background-image: url("img/paper.png");
            background-size: 115% !important;
            box-shadow:10px 10px 10px -5px rgba(0,0,0,0.5)
        }

        main .container {
            padding: 0 16px;
        }
        
        main .column {
            float: left;
            width: 25%;
            padding: 10px;
        }
        main .button {
            padding: 8px;
            color: white;
            background-color: #6b4750c2;
            width: 100%;
            border: none;
        }
        main .button:hover {
            background-color: #555;
        }
        .Ename {
            color: grey;
            font-size: 14px;
            margin: 1em;
        }
        h2,h5 {
            color: #C8A86B;
        }
        main p{
            color: black;
        }
        .change{
            transition-duration: 1s;
            opacity: 0;
        }
        .change:hover{
            opacity: 1;
        }
        /* Clear floats after the columns */
        .row:after {
        content: "";
        display: table;
        clear: both;
        }
        @media screen and (max-width: 1000px){
        .column {
        width: 50%;   
        }
        }

        @media screen and (max-width: 600px) {
        .column {
        width: 100%;
        }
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
                                <input type="text" class="form-control2" id="recipient-name" name="search" placeholder="Search">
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
                            <a href="member.jsp"><i class="fas fa-user-alt fa-lg" style="color: rgba(255,255,255,0.55);"></i></a>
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
                                                <input type="text" class="form-control" id="recipient-name2" name="password" required>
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
        <section class="p-5">
            <div class="row">
                <h2 class="text-center mb-4" style="letter-spacing: .3rem ;text-shadow: black 0.1em 0.1em 0.4em">About us</h2>
                <div class="column p-3" >
                    <div class="card text-center">
                        <img src="img/member-1.png" style="width:100%">
                        <img class="change" src="img/member-1-1.png" style="width:100%; position: absolute;" > 
                        <div class="container pt-3 fs-6">
                            <h1>戈培蒙</h1>
                            <p class="Ename">Ge Pei-Meng </p>
                            <p>資管二甲</p>
                            <p>後端開發人員</p>
                            <p><input type="button" class="button" value="Contact" onClick="javascript:window.open('https://www.instagram.com/gepeimeng/', '_blank');"></p>
                        </div>
                      </div>
                </div>
                <div class="column p-3">
                    <div class="card text-center">
                    <img src="img/member-2.png" style="width:100%">
                    <img class="change" src="img/member-2-1.png" style="width:100%; position: absolute;" > 
                    <div class="container  pt-3 fs-6">
                      <h1>周寶琳 </h1>
                      <p class="Ename">Chou Pau-Lin</p>
                      <p>資管二甲</p>
                      <p>後端開發人員</p>
                      <p><input type="button" class="button" value="Contact" onClick="javascript:window.open('https://www.instagram.com/pauline0321/', '_blank');"></p>
                    </div>
                  </div>
                </div>
                <div class="column p-3" >
                    <div class="card text-center">
                    <img  src="img/member-3.png" style="width:100%">
                    <img class="change" src="img/member-3-1.png" style="width:100%; position: absolute;" > 
                    <div class="container pt-3 fs-6">
                      <h1>彭昱瑄 </h1>
                      <p class="Ename">Peng Yu-Hsuan</p>
                      <p>資管二乙</p>
                      <p>前端開發人員</p>
                      <p><input type="button" class="button" value="Contact" onClick="javascript:window.open('https://www.instagram.com/xuan.1102_/', '_blank');"></p>
                    </div>
                  </div>
                </div>
                <div class="column p-3" >
                    <div class="card text-center">
                        <img  src="img/member-4.png" style="width:100%">
                        <img class="change " src="img/member-4-1.png" style="width:100%; position: absolute;" > 
                        <div class="container  pt-3 fs-6">
                          <h1>張庭榕 </h1>
                          <p class="Ename">Chang Ting-Jung</p>
                          <p>資管二乙</p>
                          <p>前端開發人員</p>
                          <p><input type="button" class="button" value="Contact" onClick="javascript:window.open('https://www.instagram.com/jasmine_tingjung/', '_blank');"></p>
                        </div>
                      </div>
                </div>
              </div>        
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
                                <span >您是第&nbsp<%= counter %>&nbsp位貴客！</span>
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
        integrity="sha384-gtEjrD/SeCtmISkJkNUaaKMoLD0//ElJ19smozuHV6z3Iehds+3Ulb9Bn9Plx0x4"
        crossorigin="anonymous"></script>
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