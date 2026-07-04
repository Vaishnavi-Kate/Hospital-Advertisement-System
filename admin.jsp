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
<title>admin page</title>
<style>
.space{
line-height: 2.0;
letter-spacing: 0px;
}
</style>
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
    <%if(session.getAttribute("name1")!=null){ %>
        <li class="breadcrumb-item">
            <a href="index.jsp">Home</a>
        </li>
        <li class="breadcrumb-item active">Admin</li>
    </ol>
    <br>
   <!-- Start Main Containet -->
   <div class="container">
    <div class="row">
     <div class="col-md-9 col-xm-5 space">
   <a href="hospitaladd.jsp" class="btn btn-primary btn-lg">Add Hospital</a>&nbsp;&nbsp;
    <a href="doctoradd.jsp" class="btn btn-success btn-lg">Add Doctor</a>&nbsp;&nbsp;
     <a href="bloodbankadd.jsp" class="btn btn-danger btn-lg">Add Blood Bank</a>&nbsp;&nbsp;
      <a href="pathologylabadd.jsp" class="btn btn-info btn-lg">Add Pathology Lab</a>&nbsp;&nbsp;
       <a href="imageadd.jsp" class="btn btn-warning btn-lg">Add Gallery</a>&nbsp;&nbsp;
       <a href="ambulanceadd.jsp" class="btn btn-info btn-lg">Add Ambulance</a><br><br>
         <a href="viewhospital.jsp" class="btn btn-primary btn-lg">View Hospital</a>&nbsp;&nbsp;
           <a href="viewdoctor.jsp" class="btn btn-success btn-lg">View Doctor</a>&nbsp;&nbsp;
             <a href="viewbloodbank.jsp" class="btn btn-danger btn-lg">View Blood Bank</a>&nbsp;&nbsp;
               <a href="viewpathologylab.jsp" class="btn btn-primary btn-lg">View Pathology Lab</a>&nbsp;&nbsp;
                <a href="viewambulance.jsp" class="btn btn-info btn-lg">View Ambulance </a><br><br>
                 <a href="viewappointment.jsp" class="btn btn-info btn-lg">View Appointment</a>&nbsp;&nbsp;
        <a href="viewuser.jsp" class="btn btn-warning btn-lg">View User Registration</a>&nbsp;&nbsp;
         <a href="viewfeedback.jsp" class="btn btn-info btn-lg">View user Feedback</a>&nbsp;&nbsp;
         </div>
   </div>
   </div>
   <br><br>
   <%}else {%>
   <script>
   alert("don't hack website!!!");
   location.href="login.jsp";
   </script>
   <%} %>
   <jsp:include page="footer.jsp"></jsp:include>
</body>
</html>