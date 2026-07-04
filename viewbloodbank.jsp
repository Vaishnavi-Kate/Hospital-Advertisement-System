<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
     <%@page import="java.sql.*" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.3.1/jquery.min.js"></script>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>View Blood Bank</title>
 
  
 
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
        <li class="breadcrumb-item active">View Blood Bank Detail</li>
    </ol>
    <!---->
    <div class="container">
    <center><h2> Blood Bank Detail</h2></center>
    <div class="row">
    <table class="table table-bordered table-hover">
    <tr>
    <th>ID</th>
     <th>Image</th>
      <th>Bank Name</th>
       <th>Time</th>
        <th>Donation Address</th>
         <th>Mobile</th>
          <th>Email</th>
           <th>Bank Address</th>
            <th>Update</th>
            <th>Delete</th>
            </tr>
            <tr>
    <%
    Class.forName("com.mysql.jdbc.Driver");
    Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/hospital_advertieser","root","root");
    String sql="select *from bloodbank order by id desc";
    PreparedStatement ps=con.prepareStatement(sql);
    ResultSet rs=ps.executeQuery();
    int cnt=1;
    while(rs.next()){
    	%>
   <td><%=cnt %></td>
   <input type="hidden" value="<%=rs.getString(1)%>" name="id">
    <td><img src="<%=rs.getString(5) %>" style="height:100px; width:100px;"></td>
    <td><%=rs.getString(2) %></td>
    <td><%=rs.getString(3) %></td>
    <td><%=rs.getString(4) %></td>
    <td><%=rs.getString(6) %></td>
    <td><%=rs.getString(7) %></td>
    <td><%=rs.getString(8) %></td>
    <td><a href="editbloodbank.jsp?id=<%= rs.getString(1) %>" class="btn btn-info">Update</a></td>
    <td><a href="deletebloodbank.jsp?id=<%= rs.getString(1) %>"  class="btn btn-warning">Delete</a></td>
    </tr>
    <%cnt++;} %>
    </table>
    </div>
    </div>
    <br>
     <!-- footer -->
<jsp:include page="footer.jsp"></jsp:include>
<!-- //footer -->
</body>
</html>