<%@page contentType="text/html;charset=UTF-8" language="java" import="java.sql.*"%>
<%@include file="start.jsp" %> <%@ page import = "java.io.*"%>
<!doctype html>
<html lang="en">

<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>wine shop</title>
    <!-- script -->
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
    <script src="js/zoom.js"></script>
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

        section {
            background-image: url("img/paper.png") !important;
            background-size: 100% !important;
        }

        main {
            background-image: url("img/background.png");
            background-size: 100%;
        }

        table {
            background-image: url("img/paper.png") !important;
            background-size: 100% !important;
        }

        .card {
            background-color: #D9CCBD;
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

        tbody {
            background-color: rgba(175, 175, 175, 0.418) !important;
        }

        .cart-item {
            width: 20%;
            height: auto;
        }

        h1,
        h5 {
            color: #C8A86B;
        }

        tbody th {
            color: #A67569;
        }

        .table tbody tr td {
            vertical-align: middle;
        }

        thead {
            color: #D9CCBD !important;
        }

        .mybtn {
            border-radius: .25rem !important;
        }

        .myhr {
            color: #633e35;
            border: 1px solid;
            border-collapse: collapse;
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

    <main class="px-7 py-5">
        <section>
            <%
            String pid = request.getParameter("pid");
            sql="select * from product where pid='"+pid+"'";
            ResultSet rs=con.createStatement().executeQuery(sql);
			while(rs.next()){
			%>
                    <div class="container">
                        <div class="row py-6 px-5">
                            <div class="col-7">
                                <div id="carouselExampleIndicators" class="carousel slide" data-bs-ride="carousel">
                                    <div class="carousel-indicators">
                                        <button type="button" data-bs-target="#carouselExampleIndicators"
                                            data-bs-slide-to="0" class="active" aria-current="true"
                                            aria-label="Slide 1"></button>
                                        <button type="button" data-bs-target="#carouselExampleIndicators"
                                            data-bs-slide-to="1" aria-label="Slide 2"></button>
                                        <button type="button" data-bs-target="#carouselExampleIndicators"
                                            data-bs-slide-to="2" aria-label="Slide 3"></button>
                                    </div>
                                    <div class="carousel-inner">
                                        <div class="carousel-item active" data-bs-interval="4000">
                                            <span class="zoom" id="ex1">
                                                <img src="img/<%=rs.getString("pic2")%>.png" class="d-block w-100 zoom"
                                                    alt="...">
                                            </span>
                                        </div>
                                        <div class="carousel-item" data-bs-interval="4000">
                                            <span class="zoom" id="ex2">
                                                <img src="img/<%=rs.getString("pic3")%>.png" class="d-block w-100"
                                                    alt="...">
                                            </span>
                                        </div>

                                    </div>
                                    <button class="carousel-control-prev" type="button"
                                        data-bs-target="#carouselExampleIndicators" data-bs-slide="prev">
                                        <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                                        <span class="visually-hidden">Previous</span>
                                    </button>
                                    <button class="carousel-control-next" type="button"
                                        data-bs-target="#carouselExampleIndicators" data-bs-slide="next">
                                        <span class="carousel-control-next-icon" aria-hidden="true"></span>
                                        <span class="visually-hidden">Next</span>
                                    </button>
                                </div>
                                <p class="text-end">按住圖片可看詳細外觀</p>
                            </div>
                            <div class="col-5 p-1">

                                <!--加入購物車開始------------------------------------------------------------>

                                <form action="addcar.jsp" method="POST">
                                    <div>
                                        <h1 class="text-center mb-4"><%=rs.getString("product_name")%></h1>
                                        <h4 class="text-end mb-4">--<%=rs.getString("product_brand")%></h4>
                                        <hr>
                                        <p class="lh-base fs-4 mb-5"><%=rs.getString("product_note")%></p>
                                        <h4 class="mb-4">NT$ <%=rs.getString("product_price")%></h4>
                                        <!--購物加減------------------------------------>
                                        <div class="input-group mb-3 w-75">

                                            <input type="number" class="form-control" style="border-radius: .25rem;"
                                                name="buy" value="1" min="1" max="<%=rs.getString("inventory")%>">

                                            <p class="mb-0 text-center fs-5 ms-2 py-3">
                                                (庫存：<%=rs.getString("inventory")%>)</p>
                                        </div>
                                        <!--購物加減------------------------------------>
                                        <div class="d-grid gap-2 mt-5 d-md-flex justify-content-md-end">
                                            <button class="btn btn-secondary me-md-2" type="submit">Add to Cart</button>
                                            <!--<button class="btn btn-primary" type="button">Buy it Now</button>----->
                                            <%out.print("<input type='hidden' name='pic1' value='"+rs.getString(20)+"';>");%>
                                            <%out.print("<input type='hidden' name='product_name' value='"+rs.getString(5)+"';>");%>
                                            <%out.print("<input type='hidden' name='product_price' value='"+rs.getString(8)+"';>");%>
                                            <%out.print("<input type='hidden' name='pid' value='"+rs.getString(1)+"';>");%>
                                            <%out.print("<input type='hidden' name='inventory' value='"+rs.getString("inventory")+"';>");%>
                                        </div>
                                    </div>
                                </form>

                                <!--加入購物車開始------------------------------------------------------------>
                            </div>
                        </div>
                    </div>
                    <div class="container pt-6 px-5">
                        <ul class="nav nav-tabs fs-3" id="myTab" role="tablist">
                            <li class="nav-item" role="presentation">
                                <button class="nav-link2 active" id="home-tab" data-bs-toggle="tab"
                                    data-bs-target="#details" type="button" role="tab" aria-controls="home"
                                    aria-selected="true" style="background-color:#D9CCBD;">Details</button>
                            </li>
                            <li class="nav-item" role="presentation">
                                <button class="nav-link2" id="profile-tab" data-bs-toggle="tab"
                                    data-bs-target="#introduction" type="button" role="tab" aria-controls="profile"
                                    aria-selected="false" style="background-color:#D9CCBD;">Introduction</button>
                            </li>
                            <li class="nav-item" role="presentation">
                                <button class="nav-link2" id="contact-tab" data-bs-toggle="tab" data-bs-target="#brand"
                                    type="button" role="tab" aria-controls="contact" aria-selected="false"
                                    style="background-color:#D9CCBD;">Brand</button>
                            </li>
                        </ul>
                        <div class="tab-content px-3" id="myTabContent">
                            <div class="tab-pane fade show active" id="details" role="tabpanel"
                                aria-labelledby="home-tab">
                                <table class="table">
                                    <tbody class="text-center fs-4">
                                        <tr>
                                            <td>分類</td>
                                            <td><%=rs.getString("product_kind")%></td>
                                            <td>產地</td>
                                            <td><%=rs.getString("product_area")%></td>
                                        </tr>
                                        <tr>
                                            <td>品牌</td>
                                            <td><%=rs.getString("product_brand")%></td>
                                            <td>年分</td>
                                            <td><%=rs.getString("product_year")%></td>
                                        </tr>
                                        <tr>
                                            <td>酒精度</td>
                                            <td><%=rs.getString("product_alcohol")%> %</td>
                                            <td>容量</td>
                                            <td><%=rs.getString("product_capacity")%> ml</td>
                                        </tr>
                                    </tbody>
                                </table>
                            </div>
                            <div class="tab-pane fade" id="introduction" role="tabpanel" aria-labelledby="profile-tab">
                                <table class="table">
                                    <tbody class="text-start text-start fs-4">
                                        <tr>
                                            <td class="px-5"><i class="fas fa-wine-glass-alt"></i></td>
                                            <td class="px-5">顏色：<%=rs.getString("product_color")%></td>
                                        </tr>
                                        <tr>
                                            <td class="px-5"><i class="fas fa-wine-glass-alt"></i></td>
                                            <td class="px-5">香氣：<%=rs.getString("product_smell")%></td>
                                        </tr>
                                        <tr>
                                            <td class="px-5"><i class="fas fa-wine-glass-alt"></i></td>
                                            <td class="px-5">風味：<%=rs.getString("product_flavor")%></td>
                                        </tr>
                                    </tbody>
                                </table>
                            </div>
                            <div class="tab-pane fade" id="brand" role="tabpanel" aria-labelledby="contact-tab">
                                <table class="table">
                                    <tbody class="text-start text-start fs-4">
                                        <tr>
                                            <td class="px-4"><%=rs.getString("brand_note")%></td>
                                        </tr>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>

                    <hr class="m-5">
                    <div class="container">
                        <h1 class="text-center px-5 mb-0">Best-selling</h1>

                        <%
		sql="SELECT * FROM `product` ORDER BY `quantity` DESC LIMIT 3";
		ResultSet tmp=con.createStatement().executeQuery(sql);
		              %><div class="row py-6 px-5"><%
		int x=1;
		while(tmp.next())
                {
		%> <div class="col-md-4">
                                <a href="product_detail.jsp?pid=<%=tmp.getString("pid")%>">
                                    <div class="card mx-5">
                                        <img src="img/<%=tmp.getString("pic2")%>.png" class="card-img-top" alt="...">
                                        <div class="card-body">
											<h5 class="card-title text-center">NO.<%=x%></h5>
                                            <h5 class="card-title text-center"><%=tmp.getString(5)%></h5>
                                            <h6 class="text-end" style="color: black;">NT$ <%=tmp.getString(8)%></h6>
                                            <hr class="myhr">
                                            <p class="card-text" style="color: black;"><%=tmp.getString(7)%></p>
                                            <hr class="myhr">
                                        </div>
                                    </div>
                                </a>
                            </div>
							<%x++;%>
                            <%      }%>
                        </div>
                    </div>



                    <!--評論------------------------------------------------------------->

                    <hr class="mx-5 mb-4 mt-0">
                    <div class="container px-5">
                        <h1 class="text-center mb-4">Comments</h1>
                        <%if(session.getAttribute("account") != null)
					{%>
                        <form method="post" action="addcomment.jsp">
                            <div class="input-group mb-3">
                                <span class="input-group-text me-3 btn-secondary"
                                    style="border-radius: .25rem;">匿名</span>
                                <input type="text" name="name" class="form-control3" style="border-radius: .25rem;"
                                    placeholder="匿名投稿"  aria-label="Username" aria-describedby="basic-addon1">
                            </div>
                            <div class="input-group ">
                                <textarea class="form-control" rows="1" aria-label="With textarea"
                                    placeholder="write done your comment......" name="msg_content"></textarea>
                                <button class="btn btn-primary mx-3" style="border-radius: .25rem;"
                                    type="submit">Post</button>
                                <input type="hidden" value="<%=pid%>" name="page">
                                <%out.print("<input type='hidden' name='pid' value='"+rs.getString(1)+"';>");%>
                            </div>
                        </form>
                        <%}%>
	<%			}%>

                        <%
			sql="select * from message where pid='"+pid+"'";//算出共幾筆留言
           ResultSet rs1=con.createStatement(ResultSet.TYPE_SCROLL_INSENSITIVE, ResultSet.CONCUR_READ_ONLY).executeQuery(sql);
           //ResultSet.TYPE_SCROLL_INSENSITIVE表紀錄指標可前後移動，ResultSet.CONCUR_READ_ONLY表唯讀
           //先移到檔尾, getRow()後, 就可知道共有幾筆記錄
           rs1.last();
           int total_content=rs1.getRow();
		   %><div class="col"></br></div>
                        <div class="col">共<%=total_content%>筆留言</div>
                    </div><%
           
           //每頁顯示5筆, 算出共幾頁
           int page_num=(int)Math.ceil((double)total_content/5.0); //無條件進位

           //讀取page變數
           String page_string = request.getParameter("page");
           if (page_string == null) 
               page_string = "0";          
           int current_page=Integer.valueOf(page_string);
           if(current_page==0) //若未指定page, 令current_page為1
	          current_page=1;
	       //計算開始記錄位置   

			
			

		   
           int start_record=(current_page-1)*5;
           //遞減排序, 讓最新的資料排在最前面
           sql="SELECT * FROM `message` where pid='"+pid+"' ORDER BY `msgid` DESC LIMIT ";
           sql+=start_record+",5";
		   rs1=con.createStatement().executeQuery(sql);
           while(rs1.next())
                {

%>
                    <hr class="m-5">
                    <div class="container px-6">
                        <div class="row row-cols-2">
                            <div class="col"><i class="fas fa-male fa-3x"></i></div>
                            <div class="col text-end"><%=rs1.getString(6)%></div>
                            <div class="col fs-3 ">@<%=rs1.getString(8)%></div>
                            <div class="col"></div>
                            <div class="col">
                                <p><%=rs1.getString(7)%></p>
                            </div>
                        </div>
                    </div>

                    <%				}%>
                    <h3 class="text-center"><%
			if(current_page>1){
				out.println("<a href='product_detail.jsp?pid="+pid+"&page="+(current_page-1)+"'>"+"上一頁"+"</a>");
			}
			for(int i=1;i<=page_num;i++) //建立1,2,...頁超連結
					out.print("<a href='product_detail.jsp?pid="+pid+"&page="+i+"'>"+i+"</a>&nbsp;");
			if (current_page < page_num){
				out.println("<a href='product_detail.jsp?pid="+pid+"&page="+(current_page+1)+"'>"+"下一頁"+"</a>");
			}		
					%>
                    </h3>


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
                        $(document).ready(function () {
                            $('#ex1').zoom({
                                on: 'grab'
                            });
                            $('#ex2').zoom({
                                on: 'grab'
                            });
                            $('#ex3').zoom({
                                on: 'grab'
                            });
                        });
                    </script>
                    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.1/dist/js/bootstrap.bundle.min.js"
                        integrity="sha384-gtEjrD/SeCtmISkJkNUaaKMoLD0//ElJ19smozuHV6z3Iehds+3Ulb9Bn9Plx0x4"
                        crossorigin="anonymous"></script>
                    <script src="js/nav.js"></script>

</body>

</html>