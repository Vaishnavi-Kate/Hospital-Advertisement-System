<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="zxx">

<head>
    <title>Appointment</title>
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
            <a href="index.jsp">Home</a>
        </li>
        <li class="breadcrumb-item active">Appointment</li>
    </ol>
     <%if(session.getAttribute("name")!=null){ %>
    <div class="container">
    <div class="row">
    <div class="col-md-6 offset-md-3">
      <%
    String id=request.getParameter("id");
    Class.forName("com.mysql.jdbc.Driver");
    Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/hospital_advertieser","root","root");
    String sql="select *from doctor where id=?";
    PreparedStatement ps=con.prepareStatement(sql);
    ps.setString(1, id);
    ResultSet rs=ps.executeQuery();
    while(rs.next())
    {
    %> 
    <form action="appointmentdatabase.jsp" class="form-group">
    
     Doctor Name:
    <input type="text" name="dname"value="<%=rs.getString(3) %>" class="form-control" readonly><br>
     Hospital Name:
    <input type="text" name="hname" value="<%=rs.getString(2) %>" class="form-control" readonly><br>
    <%} %>
    Patient Name:
    <input type="text" name="pname" class="form-control" required><br>
    Appointment Date:
    <input type="date" name="date" class="form-control" required><br>
    Mobile Number:
    <input type="number" name="mobile" class="form-control" required><br>
    Address:
    <textarea name="address" class="form-control" required></textarea><br>
     <input type="submit" Value="Submit" class="form-control btn btn-info" ><br><br>
     <input type="reset" Value="Cancel" class="form-control btn btn-danger"" ><br>
    </form>
    </div>
    </div>
    </div>
    <%}else {%>
    <script>
    alert("login first");
    location.href="login.jsp";
    
    </script>
<%} %>
    <br><br>
    <jsp:include page="footer.jsp"></jsp:include>
</body>
</html>