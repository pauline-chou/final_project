<%@page contentType="text/html;charset=UTF-8" language="java" import="java.sql.*"%>
<%@include file="start.jsp" %> <%@ page import = "java.io.*"%>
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

        main {
            background-image: url("img/background.png");
            background-size: 100%;
        }

        table {
            background-image: url("img/paper.png") !important;
            background-size: 100%;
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

        .cart-item {
            width: 20%;
            height: auto;
        }

        h2,
        h5,
        h6 {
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

    <main>
        
        <section class="p-4">
            <div class="m-5">
                <!-- Product photo -->
                <div class="row m-2 bg">
                    <div>

						
                            <h1 class="text-center my-3" style="letter-spacing: .3rem; color:#D9CCBD">Cart</h1>
							<div>
								<div class="m-3" style="box-shadow: 4px 4px 12px rgb(0, 0, 0);">
									<table class="table table-hover table-striped">
										<thead class="table-dark fs-4">
											<tr>
												<th>No.</th>
												<td>Item</td>
												<td>Quantity</td>
												<td>Unit Price</td>
												<td>subtotal</td>
												<td>Delet</td>
											</tr>
										</thead>
										<tbody>
					<%  
                        sql="SELECT * FROM cart WHERE account='"+session.getAttribute("account")+"'";
                        ResultSet rs=con.createStatement().executeQuery(sql);
                        int x=1;
                        int a=0;
                        String y="";
                        while(rs.next())
                        {
                    %>
                    <form action="delete.jsp" method="POST">
                        <tr>

                            <th class="fs-4"><%=x%></th>
                            <td><img src="img/<%=rs.getString(2)%>.png" class="img-fluid cart-item">
                                <span id="p_name">
                                    <%=rs.getString(3)%>
                                    <input type="hidden" name="mail" value="<%=y+=rs.getString(3)+"、"%>">
                                </span>
                            </td>
                            <td name="buy"><%=rs.getString(4)%></td>
                            <td><%=rs.getString(5)%></td>
                            <td><span id="total">
                                    <%=Integer.parseInt(rs.getString(4))*Integer.parseInt(rs.getString(5))%>
                                    <input type="hidden" name="mail"
                                        value="<%=a+=Integer.parseInt(rs.getString(4))*Integer.parseInt(rs.getString(5))%>">
                                </span>
                                <input type="hidden" name="cartname" value="<%=rs.getString(3)%>">
                            <td>
                                <button class="btn btn-default" title="刪除" type="submit">
                                    <i class="fas fa-trash-alt fa-2x"></i>
                                </button>

                                <%x++;%>

                        </tr>
                        <%	}%>
                    </form>
                    </tbody>
                    </table>
                </div>
                <form action="checkout.jsp" method="POST">
                    <%out.print("<input type='hidden' name='tot_name' value='"+y+"';>");%>
                    <%out.print("<input type='hidden' name='subtotal' value='"+a+"';>");%>
                    <div class="text-end my-4 me-5 fs-3" style="letter-spacing: .2rem; color: #D9CCBD;">
                        Total Price
                        :
                        NT$<span name=""><%=a%></span>
                    </div>
                    <button class="btn btn-primary text-center float-end m-1 px-4 fs-5" style="letter-spacing: .3rem;"
                        type="submit">Submit</button>

            </div>
            </form>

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
            integrity="sha384-gtEjrD/SeCtmISkJkNUaaKMoLD0//ElJ19smozuHV6z3Iehds+3Ulb9Bn9Plx0x4" crossorigin="anonymous">
        </script>
        <script src="js/nav.js"></script>
</body>

</html>