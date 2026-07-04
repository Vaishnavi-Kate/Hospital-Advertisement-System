<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
     <%@page import="java.sql.*" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.3.1/jquery.min.js"></script>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>View Pathology Lab</title>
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
        <li class="breadcrumb-item active">View Pathology Lab</li>
    </ol>
    <!---->
    <div class="container">
    <div class="row">
    <table class="table table-bordered table-hover">
    <tr>
    <th>Photo</th>
    <th>Lab Name</th>
    <th>Speciality</th>
    <th>Address</th>
    <th>Email</th>
    <th>Mobile</th>
    <th>Update</th>
    <th>Delete</th>
    </tr>
    <tr>
    <%
    Class.forName("com.mysql.jdbc.Driver");
    Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/hospital_advertieser","root","root");
    PreparedStatement ps=con.prepareStatement("select *from pathology_lab order by id desc");
    ResultSet rs=ps.executeQuery();
    while(rs.next()){		
    %>
    <input type="hidden" name="id" value="<%=rs.getString(1)%>">
    <td><img src="<%=rs.getString(2)%>" style="height:100px;width:100px;"></td>
    <td><%=rs.getString(3)%></td>
      <td><%=rs.getString(4)%></td>
        <td><%=rs.getString(5)%></td>
          <td><%=rs.getString(6)%></td>
            <td><%=rs.getString(7)%></td>
              <td><a href="editpathologylab.jsp?id=<%=rs.getString(1)%>">Update</a></td>
              <td><a href="deletepathologylab.jsp?id=<%=rs.getString(1)%>" class="btn btn-danger">Delete</a></td>
    </tr>
    <%} %>
    </table>
    </div>
    </div>
    
    <br><br>
 <!-- footer -->
<jsp:include page="footer.jsp"></jsp:include>
<!-- //footer -->
</body>
</html>