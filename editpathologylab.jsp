<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
     <%@page import="java.sql.*" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.3.1/jquery.min.js"></script>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Edit Pathology Lab</title>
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
        <li class="breadcrumb-item active">Add Pathology Lab</li>
    </ol>
    <!---->
    <div class="container">
    <center><b><u><h3>Add Pathology Lab</h3></u></b></center><br><br>
    <div class="row">
    <%
    String id=request.getParameter("id");
    Class.forName("com.mysql.jdbc.Driver");
    Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/hospital_advertieser","root","root");
    PreparedStatement ps=con.prepareStatement("select *from pathology_lab where id=?");
    ps.setString(1,id);
    ResultSet rs=ps.executeQuery();
    while(rs.next()){		
    %>
     <div class="col-md-3 ">
    	 <fieldset style="border:2px solid black;width:221px;">
    <br>
      <form action="photoupdatepathology.jsp" method="post" enctype="multipart/form-data" class="form-group">
      
       <input type="hidden" name="id" value="<%=rs.getString(1)%>">
      <img src="<%=rs.getString(2)%>" style="height:100px;width:100px;margin-left:20px;"><br>
     <input type="file" name="photo"  required><br><br>
     <input type="submit" value="submit photo">
     </form>
     </fieldset><br>
     </div>
    <div class="col-md-6">
    <form action="updatepathologylab.jsp" method="post" enctype="multipart/form-data" class="form-group">
       <input type="hidden" name="id" value="<%=rs.getString(1)%>">
    Lab Name:
    <input type="text" name="labname" value="<%=rs.getString(3)%>" placeholder="enter lab name" class="form-control" required><br>
     Specialty:
   <textarea name="speciality" placeholder="enter Speciality of lab" class="form-control"required><%=rs.getString(4)%></textarea><br>
   Address:
   <textarea name="address" placeholder="enter address of lab" class="form-control"required><%=rs.getString(5)%></textarea><br>
   Email:
    <input type="email" name="email" value="<%=rs.getString(6)%>"placeholder="enter Email" class="form-control"required><br>
    Mobile:
    <input type="number" name="mobile"value="<%=rs.getString(7)%>" placeholder="enter Mobile Number" class="form-control"required><br>
    <div class="form-inline">
    <input type="Submit" value="Submit"  class="form-control btn btn-success">&nbsp;&nbsp;&nbsp;
     <input type="Reset" value="Cancel"  class="form-control btn btn-danger">
    </div>
    <%} %>
    </form>
    </div>
    </div>
    </div>
    <br><br>
     <!-- footer -->
<jsp:include page="footer.jsp"></jsp:include>
<!-- //footer -->

</body>
</html>