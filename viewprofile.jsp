<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="zxx">

<head>
    <title>About</title>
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
        <li class="breadcrumb-item active">Profile</li>
    </ol>
    <!----><br><br>
    <div class="container">
    <div class="row">
    <div class="col-md-11">
    <table class="table table-bordered ">
    <tr>
    <th>Image</th>
    <th>Name</th>
     <th>Address</th>
      <th>City</th>
       <th>Dob</th>
        <th>Mobile</th>
         <th>Email</th>
    </tr>
    <tr>
    <%
    String id=session.getAttribute("id").toString();
    Class.forName("com.mysql.jdbc.Driver");
    Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/hospital_advertieser","root","root");
    String sql="select *from reg where id=?";		
    PreparedStatement ps=con.prepareStatement(sql);
    ps.setString(1, id);
    ResultSet rs=ps.executeQuery();
    while(rs.next()){
    %>
   <input type="hidden" name="id" value=" <%=rs.getString(1) %>">
   <td><img src=" <%=rs.getString(7) %>" style="width:100px;height:100px;"></td>
    <td> <%=rs.getString(2) %></td>
     <td> <%=rs.getString(3) %></td>
      <td> <%=rs.getString(4) %></td>
       <td> <%=rs.getString(5) %></td>
        <td> <%=rs.getString(6) %></td>
         <td> <%=rs.getString(8) %></td>
         </tr>
        
    </table>
     <a href="editprofile.jsp?id=<%=rs.getString(1)%>" class="btn btn-info">Update</a>
    <%} %>
    </div>
    </div>
    </div>
    <br><br>
 <!-- footer -->
<jsp:include page="footer.jsp"></jsp:include>
<!-- //footer -->
</body>
</html>