<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
     <%@page import="java.sql.*" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.3.1/jquery.min.js"></script>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Add Blood Bank Detail</title>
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
    <link href="css/style.css" rel='stylesheet' type='text/css' />
    <link href="css/fontawesome-all.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css?family=Oswald:200,300,400,500,600,700" rel="stylesheet">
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
        <li class="breadcrumb-item active">Add Blood Bank Detail</li>
    </ol>
    <!---->
    <div class="container">
    <center><h2>Add Blood Bank</h2></center><br><br>
    <div class="row">
    <div class="col-md-6 offset-md-3">
<form action="bloodbankdatabase.jsp" method="post" enctype="Multipart/form-data" class="form-group">
Blood Bank Name:*
<input type="text" name="bankname" placeholder="enter blood bank name" class="form-control" required><br>
Blood Bank Time:*
<input type="text" name="time" placeholder="enter bank time" class="form-control" value="24 hours" required><br>
Blood Donation Addresses:*
<textarea name="daddress" placeholder="enter donation center" class="form-control" required></textarea><br>

Photo:*
<input type="file" name="photo" class="form-control" required><br>
Mobile Number:*
<input type="number" name="mobile" placeholder="enter mobile number" class="form-control" required><br>
Email:*
<input type="email" name="email" placeholder="enter email" class="form-control" required><br>
Blood Bank Addresses:*
<textarea name="address" placeholder="enter bank address" class="form-control" required></textarea><br>
<div class="form-inline">
<input type="submit" class="form-control btn btn-info">&nbsp;&nbsp;&nbsp;&nbsp;
<input type="reset" class="form-control btn btn-danger">
</div>
</form>
    </div>
    </div>
    </div>
    <br><br>
<jsp:include page="footer.jsp"></jsp:include>
</body>
</html>