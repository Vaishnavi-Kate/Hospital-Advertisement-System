<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@page import="java.sql.*" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta name="viewport" content="width=device-width, initial-scale=1">
    <meta charset="utf-8">
    <meta name="keywords" content="Medication a Responsive web template, Bootstrap Web Templates, Flat Web Templates, Android Compatible web template, 
Smartphone Compatible web template, free webdesigns for Nokia, Samsung, LG, SonyEricsson, Motorola web design" />
    <script>
        addEventListener("load", function() {
            setTimeout(hideURLbar, 0);
        }, false);

        function hideURLbar() {
            window.scrollTo(0, 1);
        }

    </script>
    <link href="css/bootstrap.css" rel='stylesheet' type='text/css' />
    <link href="css/examples.css" rel="stylesheet" type="text/css">
    <link href="css/slider-pro.css" rel='stylesheet' type='text/css' />
    <link rel="stylesheet" href="css/owl.carousel.css" type="text/css" media="all">
    <link rel="stylesheet" href="css/owl.theme.css" type="text/css" media="all">
    <link href="css/style.css" rel='stylesheet' type='text/css' />
    <link href="css/fontawesome-all.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css?family=Oswald:200,300,400,500,600,700" rel="stylesheet">
<title>Ambulance Add</title>
</head>
<body>
<div class="header-top-w3layouts">
        <header>
            <jsp:include page="header.jsp"></jsp:include>
        </header>
    </div>
     <!-- banner-inner -->
    <div class="inner-page">


    </div>
    <!--// banner-inner -->
    <ol class="breadcrumb">
    
        <li class="breadcrumb-item">
            <a href="admin.jsp">Admin</a>
        </li>
        <li class="breadcrumb-item active">Ambulance</li>
    </ol>
    <div class="container">
    <h2><center><b>Add Ambulance</b></center></h2><br><br>
    <div class="row">
     <div class="col-md-6 offset-md-3">
    <form action="ambulancedatabase.jsp" method="post" enctype="multipart/form-data" class="form-horizental">
     Ambulance Photo:
    <input type="file" name="photo" class="form-control" ><br>
    Ambulance Name:
    <input type="text" name="aname" placeholder="Enter Ambulance Name" class="form-control" required><br>
    Driver Name:
      <input type="text" name="dname" placeholder="Enter Driver Name" class="form-control" required><br>
      Van Number:
        <input type="text" name="vnumber" placeholder="Enter Van Number" class="form-control" required><br>
         Time:
          <input type="text" name="time" placeholder="Enter Time " class="form-control" required><br>
      Mobile:
        <input type="tel" name="mobile" placeholder="Enter Mobile Number" class="form-control" required><br>  
    Address:
    <textarea name="address" placeholder="Enter Address" class="form-control"></textarea><br>
     <div class="form-inline">
         <input type="submit" value="Submit" class="form-control btn btn-info">&nbsp;&nbsp;&nbsp;
          <input type="reset" value="Cancel" class="form-control  btn btn-warning"> 
     </div>
    </form>
    </div>
    </div>
    </div>
    <br><br>
     <jsp:include page="footer.jsp"></jsp:include>
</body>
</html>