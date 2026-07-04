<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
     <%@page import="java.sql.*" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.3.1/jquery.min.js"></script>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>View Detail Hospital</title>
 
  
 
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
         <li class="breadcrumb-item">
            <a href="viewhospital.jsp">View Hospital</a>
        </li>
        <li class="breadcrumb-item active">View Hospital Detail</li>
    </ol>
    <br><br>
    <div class="container">
    <div class="row" style="background-color: rgba(2, 100, 111, 0.69) ;">
    <div class="col-md-3">
    <%
    String id=request.getParameter("id");
    Class.forName("com.mysql.jdbc.Driver");
    Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/hospital_advertieser","root","root");
    String sql="select * from hospital where id=?";
    PreparedStatement ps=con.prepareStatement(sql);
    ps.setString(1, id);
    ResultSet rs=ps.executeQuery();
    while(rs.next()){
    
    
    %>
       
    <img src="<%=rs.getString(4)%>" style="width:150px;height:150px;">
    </div>
     <div class="col-md-9">
    	<b><font size="6"><%=rs.getString(2)%></font></b><br><br>
   Speciality:&nbsp;&nbsp;&nbsp;&nbsp;<b> <%=rs.getString(3)%></b><br><br>
    Opening Time:&nbsp;&nbsp;&nbsp;&nbsp;<b><%=rs.getString(8)%></b><br>
      Closing Time:&nbsp;&nbsp;&nbsp;&nbsp;<b><%=rs.getString(9)%></b><br><br>
       Holiday:&nbsp;&nbsp;&nbsp;&nbsp;<b><%=rs.getString(10)%></b><br>
        Checking fees:&nbsp;&nbsp;&nbsp;&nbsp;<b><%=rs.getString(11)%></b><br><br>
          Facilities:&nbsp;&nbsp;&nbsp;&nbsp;<b><%=rs.getString(12)%></b><br><br>
    Email:&nbsp;&nbsp;<b><%=rs.getString(5)%></b><br>
    Contact:&nbsp;&nbsp;<b><%=rs.getString(6)%></b><br><br>
     Address:&nbsp;&nbsp;<b><%=rs.getString(7)%></b><br><br>
  <input type="hidden" name="id" value="<%=rs.getString(1)%>">
    <a href="edithospital.jsp?id=<%=rs.getString(1)%>" class="btn btn-danger">Update</a>
    <%} %>
    </div>
    </div>
    </div><br><br>
<jsp:include page="footer.jsp"></jsp:include>
</body>
</html>