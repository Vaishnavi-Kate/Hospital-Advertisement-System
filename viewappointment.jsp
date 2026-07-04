<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="zxx">

<head>
    <title>View Appointment</title>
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

    <!---->
     <ol class="breadcrumb">
        <li class="breadcrumb-item">
            <a href="admin.jsp">Admin</a>
        </li>
        <li class="breadcrumb-item active">Appointment</li>
    </ol>
    <div class="container">
    <div class="row">
    <div class="col-md-12">
    <table class="table table-bordered table-hover">
    <tr>
    <th>Doctor Name</th>
    <th>Hospital Name</th>
    <th>Pation Name</th>
    <th> Appointment Date</th>
    <th>Mobile</th>
    <th>Address</th>
    </tr>
    <tr>
    <%
    Class.forName("com.mysql.jdbc.Driver");
    Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/hospital_advertieser","root","root");
    PreparedStatement ps=con.prepareStatement("select *from appointment order by id desc");
    ResultSet rs=ps.executeQuery();
    while(rs.next()){
    %>
    <td><%=rs.getString(2) %></td>
    <td><%=rs.getString(3) %></td>
    <td><%=rs.getString(4) %></td>
    <td><%=rs.getString(5) %></td>
     <td><%=rs.getString(6) %></td>
      <td><%=rs.getString(7) %></td>
    </tr>
    <%} %>
    </table>
    </div>
    </div>
    </div>
    <br><br>
    <jsp:include page="footer.jsp"></jsp:include>
</body>
</html>