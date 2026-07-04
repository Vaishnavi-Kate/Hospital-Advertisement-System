<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="zxx">

<head>
    <title>Doctor</title>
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
        <li class="breadcrumb-item active">Doctors</li>
    </ol>
     <section class="banner-bottom-w3layouts py-md-5 py-4">
        <div class="container">
           
                    <center><h2><span>Our</span>Doctors</h2></center><br><br>
                      <div class="row ">
                   
                           
<%
Class.forName("com.mysql.jdbc.Driver");
Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/hospital_advertieser","root","root");
String sql="select * from doctor order by id desc";
PreparedStatement ps=con.prepareStatement(sql);
ResultSet rs=ps.executeQuery();

while(rs.next()){

%>

    <!--banner-bottom-w3layouts-->
   
                        <div class="col-lg-3">
                             <input type="hidden" name="id" value="<%=rs.getString(1) %>">
                                   <a href="doctordetail.jsp?id=<%=rs.getString(1) %>">
                                    <img src="<%=rs.getString(5) %>" alt=" " class="img-fluid rounded-circle">
                                    
                              <center> <%=rs.getString(3) %></center>
                                <center> <%=rs.getString(2) %></center>
                                    <%if(session.getAttribute("name")!=null){ %>
         <p class="btn btn-info" style="margin-left:30%;">Appointment</p>
         <%}else{ %>
         <a href="login.jsp" class="btn btn-info" style="margin-left:40%;">Login</a>
         <%} %>	
                                </a>
                                
                         <br> <br>     
                      
                    </div>
                   <%} %>
                 
                 
                </div>
             
            </div>
        </div>
       
    </section>
    <!--//banner-bottom-w3layouts-->
    <!-- footer -->
<jsp:include page="footer.jsp"></jsp:include>

</body>

</html>