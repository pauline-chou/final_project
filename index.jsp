<%@ page import = "java.sql.*, java.util.*"%>
<%@ page language="java" contentType="text/html" pageEncoding="UTF-8"%>
<!doctype html>
<html lang="en">

<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>wine shop</title>

    <!-- script -->
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/1.11.2/jquery.min.js"></script>
    <!-- <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.6.0/jquery.min.js"></script> -->
    <script src="js/jquery.rwdImageMaps.js"></script>
    <script>
        $(document).ready(function (e) {
            $('img[usemap]').rwdImageMaps();
        });
    </script>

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

        .recom {
            position: absolute;
            display: block;
            max-width: 20%;
            margin: 0 auto;
            width: 15vw;
            height: 15vw;
            opacity: 0.9;
            animation-name: rr;
            animation-duration: 7s;
        }

        @keyframes rr {
            0% {
                opacity: 0;
            }

            50% {
                transform: rotate(10deg);
            }

            100% {
                opacity: 0.9;
                transform: rotate(0deg);

            }
        }

        @media only screen and (max-width: 1010px) {
            #compass {
                display: none;
            }

            @media only screen and (max-width: 545px) {
                .recom {
                    display: none;
                }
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
        <section>

            <img src="img/map.png" alt="" width="2520" height="1889" usemap="#Map" class="img-fluid" />

            <div class=" ">
                <a href="product_detail.jsp?pid=27"><img src="img/map/envelope.png" style="top:20%;left:70% " class="recom"
                        onmouseover="this.src='img/map/recom-G.png';"
                        onmouseout="this.src='img/map/envelope.png';" /></a>

                <a href="product_detail.jsp?pid=21"><img src="img/map/envelope.png" style="top:60%;left:45%" class="recom"
                        onmouseover="this.src='img/map/recom-F.png';"
                        onmouseout="this.src='img/map/envelope.png';" /></a>

                <a href="product_detail.jsp?pid=25"><img src="img/map/letter.png" style="top:65%;left:80%" class="recom"
                        onmouseover="this.src='img/map/recom-I.png';" onmouseout="this.src='img/map/letter.png';" /></a>

                <a href="product_detail.jsp?pid=10"><img src="img/map/compass.png" style="top:105%;left:10%;" class="img-fluid recom"
                        id="compass" onmouseover="this.src='img/map/recom-A.png';"
                        onmouseout="this.src='img/map/compass.png';" /></a>

                <a href="product_detail.jsp?pid=4"><img src="img/map/envelope.png" style="top:30%;left:10%;" class="img-fluid recom"
                        onmouseover="this.src='img/map/recom-USA.png';"
                        onmouseout="this.src='img/map/envelope.png';" /></a>

            </div>
            <map name="Map">
                <area shape="poly"
                    coords="1590,609,1619,621,1674,619,1676,627,1679,637,1682,648,1686,661,1678,668,1664,676,1651,684,1635,688,1614,688,1606,691,1601,696,1589,697,1558,681,1565,667,1556,652,1552,629,1580,620"
                    href="french.jsp" alt="F">
                <area shape="poly"
                    coords="1650,543,1663,550,1668,542,1676,548,1690,549,1696,553,1713,553,1720,546,1720,522,1735,530,1747,541,1749,568,1746,596,1744,618,1746,652,1732,650,1710,652,1689,657,1677,620,1649,617,1634,618,1622,597,1632,587,1633,578,1629,572,1634,554"
                    href="germany.jsp" alt="G">
                <area shape="poly"
                    coords="608,620,654,611,686,617,720,605,766,606,794,589,828,582,869,586,918,577,922,602,926,620,934,618,937,601,938,576,966,571,1004,571,1040,574,1070,574,1095,586,1075,618,1059,629,1050,625,1035,633,1020,649,1026,656,1040,648,1049,657,1054,665,1063,673,1063,681,1075,696,1066,707,1057,717,1048,724,1038,718,1034,693,1027,686,1022,705,1027,715,1032,721,1026,726,1010,717,1002,720,984,743,971,762,966,785,963,810,957,816,947,824,938,845,938,871,946,891,946,910,940,914,914,893,914,874,898,864,882,858,881,874,873,879,836,869,813,864,764,853,730,835,685,837,658,809,645,786,643,762,635,721,635,685,638,667,623,654,614,654,607,642"
                    href="usa.jsp" alt="USA">
                <area shape="poly"
                    coords="1679,673,1697,661,1724,654,1742,659,1759,667,1774,681,1765,695,1754,713,1759,727,1750,726,1737,729,1732,720,1729,724,1738,759,1742,772,1734,772,1729,781,1722,797,1718,790,1726,769,1719,750,1706,731,1706,712,1693,703,1678,681"
                    href="italy.jsp" alt="I">
                <area shape="poly"
                    coords="1014,1415,1047,1422,1060,1441,1086,1453,1072,1473,1074,1511,1059,1534,1052,1553,1037,1557,1031,1571,1017,1581,1006,1601,1002,1625,994,1636,998,1672,986,1685,972,1700,955,1668,961,1624,970,1565,980,1537,978,1494,977,1475,1002,1443"
                    href="argentina.jsp" alt="O">
            </map>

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
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.1/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-gtEjrD/SeCtmISkJkNUaaKMoLD0//ElJ19smozuHV6z3Iehds+3Ulb9Bn9Plx0x4" crossorigin="anonymous">
        </script>
    <script src="js/nav.js"></script>
</body>

</html>