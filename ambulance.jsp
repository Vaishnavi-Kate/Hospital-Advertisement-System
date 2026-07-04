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
<title>View Ambulance </title>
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
            <a href="index.jsp">Home</a>
        </li>
        <li class="breadcrumb-item active">View Ambulance </li>
    </ol>
    <div class="container">
    <h2><center><b>View Ambulance</b></center></h2><br><br>
    <div class="row">
    
   
     <%
    Class.forName("com.mysql.jdbc.Driver");
    Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/hospital_advertieser","root","root");
    PreparedStatement ps=con.prepareStatement("select *from ambulance order by id desc");
    ResultSet rs=ps.executeQuery();
    while(rs.next()){
    %>
     <div class="col-md-12">
    <fieldset style="border:2px solid black;">
   <br><br> 
    
     
      <img src="<%=rs.getString(2)%>" style="height:170px;width:170px;float:left;margin-left:10%;">
     <p style="margin-left:40%;color:black;"><b><font size="4"><%=rs.getString(3)%></font></b></p><br>
     <div style="margin-left:40%;">
     Driver Name:&nbsp;&nbsp;&nbsp;<b><%=rs.getString(4)%></b><br>
     Van Number:&nbsp;&nbsp;&nbsp;<b><%=rs.getString(5)%></b><br>
     Time:&nbsp;&nbsp;&nbsp;<b><%=rs.getString(6)%></b><br>
     Mobile:&nbsp;&nbsp;&nbsp;<b><%=rs.getString(7)%></b><br>
     Address:&nbsp;&nbsp;&nbsp;<b><%=rs.getString(8)%></b>
     <br> <br>
     </div>
     </fieldset>
     <br><br> 
    </div>
    
   
     <%} %>
</div>
</div>
 <br><br>
     <jsp:include page="footer.jsp"></jsp:include>
</body>
</html>