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
    <title>Edit Product</title>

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
            background-image: url("img/m-bg.jpg") !important;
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
        main p  {
            color: black;
            font-size: 12px;
            margin-bottom: 0.5rem;
            
        }
        main table{
            width: 300px;
            color: black;
            font-size: 12px;
        }
        tbody, td, tfoot, th, thead, tr {
        border-color: inherit;
        border-style: double;
        border-width: 1px;
        }
        main td{
            padding: 0 10px;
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
            <div class="container p-5">
                <div class="row">
                        <h2 class="text-center mb-3" style="letter-spacing: .3rem; ">Edit Product Item</h2>
                        <form data-toggle="validator" role="form" class="px-4" action="bb_update.jsp" method="POST">
							<div class="row px-5">
                                    <div class="mb-1 px-4">
                                        <label for="inputPrice">產品編號</label>
                                        <input type="text" class="form-control" id="inputID" name="pid" required>
                                    </div>
                            </div>
                            <div class="row px-5">       
                                <div class="col-6 px-4">    
                                    <label for="inputKid">種類編號</label>
                                    <input type="text" class="form-control" id="inputItem" name="kind_id" required>
                                </div>
                                <div class="col-6 px-4">
                                    <label for="inputKind">種類</label>
                                    <input type="text" class="form-control" id="inputBrand" name="product_kind" required>
                                </div>
                            </div> 
							<div class="row px-5">
                                    <div class="mb-1 px-4">
                                        <label for="inputPrice">價格</label>
                                        <input type="text" class="form-control" id="inputID" name="product_price" required>
                                    </div>
                            </div>
                            <div class="row px-5">       
                                <div class="col-3 px-4">  
                                    <label for="inputP1">圖片1</label>
                                    <input type="text" class="form-control" id="inputP1" placeholder="ec1.png" name="pic1" required>
                                </div>
                                <div class="col-3 px-4">
                                    <label for="inputP2">圖片2</label>
                                    <input type="text" class="form-control" id="inputP2" placeholder="ec1-1.png" name="pic2" required>
                                </div>
                                <div class="col-3 px-4">
                                    <label for="inputP3">圖片3</label>
                                    <input type="text" class="form-control" id="inputP3" placeholder="ec1-2.png" name="pic3" required>
                                </div>
                                <div class="col-3 px-4">
                                    <label for="inputQ">庫存(瓶)</label>
                                    <input type="text" class="form-control" id="inputQ" name="inventory" required>
                                </div>
                            </div>
                            <div class="row px-5">       
                                <div class="col-6 px-4">    
                                    <label for="inputItem">品名</label>
                                    <input type="text" class="form-control" id="inputItem" name="product_name" required>
                                </div>
                                <div class="col-6 px-4">
                                    <label for="inputBrand">品牌</label>
                                    <input type="text" class="form-control" id="inputBrand" name="product_brand" required>
                                </div>
                            </div> 

                            <div class="row px-5">       
                                <div class="col-6 px-4">  
                                    <label for="inputPlace">產地</label>
                                    <input type="text" class="form-control" id="inputPlace" name="product_area" required>
                                </div>
                                <div class="col-6 px-4">
                                        <label for="inputAD">年份</label>
                                        <input type="text" class="form-control" id="inputAD" placeholder="無標示請填NV" name="product_year" required>
                                </div>
                            </div> 

                            <div class="row px-5">       
                                <div class="col-6 px-4">  
                                    <label for="inputABV">酒精度</label>
                                    <input type="text" class="form-control" id="inputABV"name="product_alcohol" required>
                                </div>
                                <div class="col-6 px-4">
                                        <label for="inputvolume">容量</label>
                                        <input type="text" class="form-control" id="inputvolume" placeholder="以ml計算" name="product_capacity" required>
                                </div>
                            </div>
                            <div class="row px-5">
                                <div class="mb-1 px-4">
                                    <label for="inputColor">顏色</label>
                                    <input type="text" class="form-control" id="inputColor" name="product_color" required>
                                </div>
                            </div>
                            <div class="row px-5">
                                <div class="mb-1 px-4">
                                    <label for="inputFlavor">風味</label>
                                    <input type="text" class="form-control" id="inputFlavor" name="product_flavor" required>
                                </div>
                            </div>
                            <div class="row px-5">
                                <div class="mb-1 px-4">
                                    <label for="inputAroma">香氣</label>
                                    <input type="text" class="form-control" id="inputAroma" name="product_smell" required>
                                </div>
                            </div>
                            <div class="row px-5">
                                <div class="mb-1 px-4">
                                    <label for="inputCD">商品敘述</label>
                                    <textarea type="textarea"  id="inputCD" class="form-control" style="height:200px;" name="product_note" required></textarea>
                                </div>
                            </div>
                            <div class="row px-5">
                                <div class="mb-1 px-4">
                                    <label for="inputBD">品牌敘述</label>
                                    <textarea id="inputBD" class="form-control" style="height:200px;" name="brand_note" required></textarea>
                                </div>
                            </div>   
                            
                            <div class="container px-4 my-3">
                                <button type="submit" class="btn btn-primary text-center float-end m-1 px-5">Submit</button>
                                <button type="reset"
                                    class="btn btn-secondary text-center  float-end m-1 px-5">Reset</button>
                            </div>
                        </form>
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