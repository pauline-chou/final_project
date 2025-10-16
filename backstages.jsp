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
    <title>Member</title>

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
            letter-spacing: .2rem;
        }
        main li,main a{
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
    <%
		if(session.getAttribute("account")==null){
	
			out.println("<script>alert('請先登入！'); window.location='index.jsp'</script>") ;
	
		}
		else{
	%>
	<header>
        <div class="navbar navbar-dark">
            <div class="container">
                <div class="row">
                    <div class="col-9">
                        <a href="backstages.jsp" class="navbar-brand d-flex align-items-center">
                            <img src="img/logo.svg" class="img-fluid" width="50%" alt="">
                        </a>
                    </div>
                </div>
            </div>
        </div>    
    </header>
    <main>
        <section class="p-7">
            <div class="container p-5 fs-3">
                <div class="row px-3">
                    <h2 class="text-center my-4" style="letter-spacing: .3rem; ">Admin</h2>
                    <div class="mb-1 px-6">
                        <div class="row px-6">
                            <ul>
                                <li><a href="b_add.jsp">Add</a></li>
                                <li><a href="b_delete.jsp" >Delete</a></li>
                                <li><a href="b_update.jsp">Update</a></li>
                                <li><a href="b_orders.jsp" >Order</a></li>                                    
                                <li style="color: rgb(107, 102, 102);">Product Information:<br><a href="b_productInfoS.jsp" >-Sparkling</a><br><a href="b_productInfoR.jsp" >-Red</a><br><a href="b_productInfoW.jsp" >-White</a></li>
                                <li><a href="b_memberpf.jsp">Member Profile </a></li>
                            </ul>                                      
                        </div>
                    <a href="return.jsp"><button  class="btn btn-primary text-center float-end m-2 px-5 py-3">Log Out</button></a>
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
	
		<%}%>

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