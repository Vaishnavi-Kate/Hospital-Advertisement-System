<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@page import="java.sql.*" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>

<title>Pathology Lab Detail</title>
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
        <li class="breadcrumb-item active">Pathology Lab</li>
    </ol>
   
    <!---->  <br> <br> <br>
    
    <div class="container">
    
    <div class="row">
     <%
    String id=request.getParameter("id");
    int id1=request.hashCode();
Class.forName("com.mysql.jdbc.Driver");
Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/hospital_advertieser","root","root");
String sql="select * from pathology_lab where id=?";
PreparedStatement ps=con.prepareStatement(sql);
ps.setString(1, id);
ResultSet rs=ps.executeQuery();

while(rs.next()){

%>
 <div class="col-md-3">
<img src="<%=rs.getString(2) %>" style="height:200px; width:200px;">
</div>
<div class="col-md-9">
<h2><u><b><%=rs.getString(3) %></b></u></h2><br><br>
Speciality:&nbsp;&nbsp;&nbsp;<b><%=rs.getString(4) %></b><br><br><br><br>
<h4><b><u>Contact:</u></b></h4><br>
Email:&nbsp;&nbsp;&nbsp;<b><%=rs.getString(6)%></b><br><br>
Mobile:&nbsp;&nbsp;&nbsp;<b><%=rs.getString(7)%></b>
<br><br>
Address:&nbsp;&nbsp;&nbsp;<b><%=rs.getString(5)%></b>
</div>
<%} %>
</div>
</div>
<br><br>
  <!-- footer -->
<jsp:include page="footer.jsp"></jsp:include>

<!-- //footer -->
</body>
</html>