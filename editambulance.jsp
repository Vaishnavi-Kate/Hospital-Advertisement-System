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
<title>Update Ambulance</title>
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
        <li class="breadcrumb-item active">Update Ambulance</li>
    </ol>
    <div class="container">
    <h2><center><b>Update Ambulance</b></center></h2><br><br>
    <div class="row">
     <%
    String id=request.getParameter("id");
    Class.forName("com.mysql.jdbc.Driver");
    Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/hospital_advertieser","root","root");
    String sql="select *from ambulance where id=?";
    PreparedStatement ps=con.prepareStatement(sql);
    ps.setString(1, id);
    ResultSet rs=ps.executeQuery();
   
    while(rs.next()){
    	%>
    	 <div class="col-md-3 ">
    	 <fieldset style="border:2px solid black;width:221px;">
    <br>
      <form action="photoupdateambulance.jsp" method="post" enctype="multipart/form-data" class="form-group">
      
       <input type="hidden" name="id" value="<%=rs.getString(1)%>">
      <img src="<%=rs.getString(2)%>" style="height:100px;width:100px;margin-left:20px;"><br>
     <input type="file" name="photo"  required><br><br>
     <input type="submit" value="submit photo">
     </form>
     </fieldset><br>
     </div>
     <div class="col-md-6">
    <form action="updateambulance.jsp" method="post" enctype="multipart/form-data" class="form-horizental">
    <input type="hidden" name="id" value="<%=rs.getString(1)%>">
    Ambulance Name:
    <input type="text" name="aname"value="<%=rs.getString(3)%>" placeholder="Enter Ambulance Name" class="form-control" required><br>
    Driver Name:
      <input type="text" name="dname"value="<%=rs.getString(4)%>" placeholder="Enter Driver Name" class="form-control" required><br>
      Van Number:
        <input type="text" name="vnumber"value="<%=rs.getString(5)%>" placeholder="Enter Van Number" class="form-control" required><br>
         Time:
          <input type="text" name="time" value="<%=rs.getString(6)%>"placeholder="Enter Time " class="form-control" required><br>
      Mobile:
        <input type="tel" name="mobile" value="<%=rs.getString(7)%>"placeholder="Enter Mobile Number" class="form-control" required><br>  
    Address:
    <textarea name="address" placeholder="Enter Address" class="form-control"><%=rs.getString(8)%></textarea><br>
     <div class="form-inline">
         <input type="submit" value="Submit" class="form-control btn btn-info">&nbsp;&nbsp;&nbsp;
          <input type="reset" value="Cancel" class="form-control  btn btn-warning"> 
     </div>
     <%} %>
    </form>
    </div>
    </div>
    </div>
    <br><br>
     <jsp:include page="footer.jsp"></jsp:include>
</body>
</html>