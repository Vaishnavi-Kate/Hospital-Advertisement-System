<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
     <%@page import="java.sql.*" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.3.1/jquery.min.js"></script>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Add Doctor</title>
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
        <li class="breadcrumb-item active">Add Doctor</li>
    </ol>
    <!---->
    <div class="container">
    <center> <h3><u>Add Doctor</u></h3></center><br>
     
 <form action="doctoradddatabase.jsp" method="post" enctype="multipart/form-data" class="form-group">
   <div class="row">
     <div class="col-md-6 offset-md-4">
    
    Hospital Name:*
    <input type="text" name="hname" placeholder="Enter hospital name" class="form-control" required><br>
  
     Doctor Name:*
    <input type="text" name="dname" placeholder="Enter Doctor name" class="form-control" required><br>
   
     
     
     Speciality:*
     <textarea name="speciality" placeholder="Enter speciality" class="form-control" required></textarea><br>
     
     Photo:*
     <input type="file" name="dphoto" class="form-control" required><br>
     Doctor Email:*
     <input type="email" name="email" id="email" placeholder="Enter doctor email" class="form-control" required><br>
     Mobile:*
     <input type="number" name="mobile" id="mobile" placeholder="Enter doctor mobile" class="form-control" required><br>
     Doctor/Hospital Address:*
      <textarea name="address" placeholder="Enter Doctor/Hospital Address" class="form-control" required></textarea><br>
    </div>
       </div>  
      <input type="submit" class="form-control btn-success"><br>
        <input type="reset" value="Cancel" class="form-control btn-danger">
      
    </form>
    
   </div>
    
   
    	
   
  
  
    
      <!-- footer -->
<jsp:include page="footer.jsp"></jsp:include>
<!-- //footer -->
</body>
</html>