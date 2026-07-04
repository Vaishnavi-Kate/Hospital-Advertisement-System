<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
     <%@page import="java.sql.*" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.3.1/jquery.min.js"></script>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Edit Hospital</title>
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
        <li class="breadcrumb-item active">Update Hospitals</li>
    </ol>
    <!---->
    <div class="container">
     <h3>Update Hospital</h3><br>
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
    <fieldset style="border:2px solid black;width:221px;">
    <br>
      <form action="photoupdatehospital.jsp" method="post" enctype="multipart/form-data" class="form-group">
      
       <input type="hidden" name="id" value="<%=rs.getString(1)%>">
      <img src="<%=rs.getString(4)%>" style="height:100px;width:100px;margin-left:20px;"><br>
     <input type="file" name="hphoto"  required><br><br>
     <input type="submit" value="submit photo">
     </form>
     </fieldset><br>
 <form action="updatehospital.jsp" method="post" enctype="multipart/form-data" class="form-group">
    <div class="row">
     <div class="col-md-5">
    <input type="hidden" name="id" value="<%=rs.getString(1)%>">
    Hospital Name:*
    <input type="text" name="hname" placeholder="Enter hospital name" value="<%=rs.getString(2)%>"class="form-control" required><br>
    <!--  <div class="col-md-11" id="add">
     <br>
    Doctor Name:*
    <input type="text" name="count" id="count" placeholder="Enter count name" class="form-control" required>
     <input type="text" name="dname0" id="dname" placeholder="Enter Doctor name" class="form-control" required>
     </div>
     <div class="col-md-1">
     <br> <br>
     <button id="btn" type="button" style="background-color:blue;color:white;">+</button><br>
     </div> -->
     
     <br>
     Speciality:*
     <textarea name="speciality" placeholder="Enter speciality"class="form-control" required><%=rs.getString(3)%></textarea><br>
    
     Hospital Email:*
     <input type="email" name="email" id="email" placeholder="Enter Hospital email"  value="<%=rs.getString(5)%>"class="form-control" required><br>
     Mobile:*
     <input type="number" name="mobile" id="mobile" placeholder="Enter Hospital mobile" value="<%=rs.getString(6)%>" class="form-control" required><br>
     Hospital Address:*
      <textarea name="address" placeholder="Enter Hospital Address"  class="form-control" required><%=rs.getString(7)%></textarea><br>
     </div>
     <div class="col-md-1">
     </div>
     <div class="col-md-5">
     Hospital opening time:*
     <input type="text" name="otime" placeholder="Enter opening time" value="<%=rs.getString(8)%>" class="form-control" required><br>
     Hospital Closing Time:*
     <input type="text" name="ctime" placeholder="Enter closing time" value="<%=rs.getString(9)%>" class="form-control" required><br>
     Holiday:*
    <input type="text" name="holiday" placeholder="Enter holiday day" value="<%=rs.getString(10)%>" class="form-control" required><br>
    Checking fees:*
     <input type="text" name="fees" placeholder="Enter Checking fees " value="<%=rs.getString(11)%>" class="form-control" required><br>
    Facilities:*
     <textarea name="facilities" placeholder="Enter description"  col="50" rows="3" class="form-control" required><%=rs.getString(12)%></textarea><br>
    </div>
    <%} %>
      </div>
      <input type="submit" value="update" class="form-control btn-success"><br>
        <input type="reset" value="Cancel" class="form-control btn-danger	">
    </form>
    
   
    </div>
     <!-- Start Doctor List -->
   <!--  <script>
    $(document).ready(function(){
    	var x=0;
    	var count=0;
    	$("#btn").click(function(){
    		x++;
    		count++;
    		$("#add").append('<input type="text" name="dname'+x+'" id="dname'+x+'" placeholder="Enter Doctor name"  required> <button id="btnn'+x+'" type="button" style="background-color:red;color:white;">-</button>');
    		$("#count").val(count);
    		$("#btnn"+x+"").click(function(){
        	$("#btnn"+x+",#dname"+x+"").remove(); 
        	x--;
        	count--;
        	$("#count").val(count);
    	});
    	});
    	});
    	
   
    </script> -->
   <!-- End Doctor List -->
    
    
      <!-- footer -->
<jsp:include page="footer.jsp"></jsp:include>
<!-- //footer -->
</body>
</html>