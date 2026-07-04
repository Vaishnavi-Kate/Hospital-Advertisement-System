<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="zxx">

<head>
    <title>Update profile</title>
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
        <li class="breadcrumb-item active">Update</li>
    </ol>
    
   <!-- Start Main Containet -->
  <div class="container">
  <div class="row">
    <%
    String id=request.getParameter("id");
     Class.forName("com.mysql.jdbc.Driver");
    Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/hospital_advertieser","root","root");
    String sql="select *from reg where id=?";		
    PreparedStatement ps=con.prepareStatement(sql);
    ps.setString(1, id);
    ResultSet rs=ps.executeQuery();
    while(rs.next()){
    %>
     <div class="col-md-3 ">
     <fieldset style="border:2px solid black;width:221px;">
    <br>
      <form action="photoupdateprofile.jsp" method="post" enctype="multipart/form-data" class="form-group">
      
       <input type="hidden" name="id" value="<%=rs.getString(1)%>">
      <img src="<%=rs.getString(7)%>" style="height:100px;width:100px;margin-left:20px;"><br>
     <input type="file" name="photo" required><br><br>
     <input type="submit" value="submit photo">
     </form>
     </fieldset>
     </div><br>
       <div class="col-md-6 ">
    <form action="updateprofile.jsp" method="post" enctype="multipart/form-data" class="form-group">
    <input type="hidden" name="id" value="<%=rs.getString(1)%>">
    <h2>Update Profile Form</h2><br>
    Enter Name:*
    <input type="text" name="sname" placeholder="Enter Name" value="<%=rs.getString(2) %>"class="form-control" required><br>
    Enter Address:*
    <textarea name="address" placeholder="Enter Address" class="form-control" required><%=rs.getString(3) %></textarea><br>
     City:*
    <input type="text" name="city" placeholder="Enter city" value="<%=rs.getString(4) %>"class="form-control" required><br>
    DOB:*
    <input type="date" name="dob" class="form-control"value="<%=rs.getString(5) %>" required><br>
    Mobile:*
    <input type="tel" name="mobile" placeholder="enter mobile"value="<%=rs.getString(6) %>" pattern="[0-9]{10}"maxlength="10" class="form-control" required><br>
  
   <input type="submit" value="submit" class="form-control btn btn-primary" onclick="return pass1()"><br><br>
    <input type="reset" value="Cancel" class="form-control btn btn-danger">
    <%} %>
    </form>
    </div>
    </div>
    </div>
     <!-- footer -->
<jsp:include page="footer.jsp"></jsp:include>
<!-- //footer -->
</body>
</html>