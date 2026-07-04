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
        <li class="breadcrumb-item active">Admin Profile</li>
    </ol>
    <div class="container">
    <div class="row">
    <%
    String id=request.getParameter("id1");
    Class.forName("com.mysql.jdbc.Driver");
    Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/hospital_advertieser","root","root");
    PreparedStatement ps=con.prepareStatement("select *from admin where id=?");
    ps.setString(1, id);
    ResultSet rs=ps.executeQuery();
    while(rs.next()){
    %>
    <div class="col-md-5">
    <input type="hidden" name="id" value="<%=rs.getString(1) %>">
   Admin Name:&nbsp;&nbsp;&nbsp;<b> <%=rs.getString(2) %></b><br><br>
   Email:&nbsp;&nbsp;&nbsp;<b> <%=rs.getString(3) %></b><br><br>
   <a href="viewprofileadmin.jsp?id=<%=rs.getString(1) %>" class="btn btn-info">Change Password</a>
  </div>
   <%} %>
    </div><br><br>
     </div>
     
       <div class="container">
    <div class="row">
       <%
    String id1=request.getParameter("id");
    Class.forName("com.mysql.jdbc.Driver");
    Connection con1=DriverManager.getConnection("jdbc:mysql://localhost:3306/hospital_advertieser","root","root");
    PreparedStatement ps1=con1.prepareStatement("select *from admin where id=?");
    ps1.setString(1, id1);
    ResultSet rs1=ps1.executeQuery();
    while(rs1.next()){
    %>
     <div class="col-md-5">
    <form action="updateadmin.jsp" class="form-group">
     <input type="hidden" name="id1" value="<%=rs1.getString(1) %>">
    Admin Name:
    <input type="text" name="name"value="<%=rs1.getString(2) %>"  class="form-control" required><br>
    Email:
    <input type="text" name="email" value="<%=rs1.getString(3) %>" class="form-control" required><br>
    Old Password:
      <input type="password" name="pass"  class="form-control" required><br>
      New Password:
        <input type="password" name="npass"  class="form-control" required><br>
        Confirm Password:
        <input type="password" name="cpass"  class="form-control" required><br> 
         <input type="submit" Value="Submit"  class="form-control btn btn-success"><br>
    </form>
    <%} %>
    </div>
   </div></div>
    <br><br>
 <jsp:include page="footer.jsp"></jsp:include>
</body>
</html>