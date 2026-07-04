<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="zxx">

<head>
    <title>Login</title>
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
        <li class="breadcrumb-item active">Login</li>
    </ol>
    
   <!-- Start Main Containet -->
    <div class="container">
    
    <div class="col-md-12">
    <div class="row">
     <!--Start Registration Form  -->
    <div class="col-md-6">
    <form action="regdatabase.jsp" method="post" enctype="multipart/form-data" class="form-group">
    <h2>Registration Form</h2><br>
    Enter Name:*
    <input type="text" name="sname" placeholder="Enter Name" class="form-control" required><br>
    Enter Address:*
    <textarea name="address" placeholder="Enter Address" class="form-control" required></textarea><br>
     City:*
    <input type="text" name="city" placeholder="Enter city" class="form-control" required><br>
    DOB:*
    <input type="date" name="dob" class="form-control" required><br>
    Mobile:*
    <input type="tel" name="mobile" placeholder="enter mobile" pattern="[0-9]{10}"maxlength="10" class="form-control" required><br>
    Photo:
    <input type="file" name="photo" class="form-control"><br>
   Email:*
   <input type="email" name="email" placeholder="Enter email" class="form-control" required><br>
   Password:*
   <input type="password" name="pass" id="pass" placeholder="enter password" class="form-control" required><br>
  Confirm Password:*
   <input type="password" name="cpass" id="cpass" placeholder="enter password" class="form-control"required><br>
   <input type="submit" value="submit" class="form-control btn btn-primary" onclick="return pass1()"><br><br>
    <input type="reset" value="Cancel" class="form-control btn btn-danger">
    
    </form>
  
<!-- Start Password Confirmation -->
 <script>
function pass1(){
	var pass=document.getElementById("pass").value;
	var cpass=document.getElementById("cpass").value;
	if(pass == cpass){
		return true;
	}
	else{
		alert("password doesn't match plese try again!!");
		return false;
	}
}
</script>

<!-- End Password Confirmation -->

    </div>
      <!--End Registration Form  -->
        <div class="col-md-1">
     
    </div>
    <!-- Login form start -->
    <div class="col-md-5">
    <center><h2>Login</h2></center><br>
    <form action="logincheck.jsp" method="post" class="form-group">
    User Email:*
    <input type="email" name="email" placeholder="Email" class="form-control"required><br>
    Password:*
    <input type="password" name="pass" placeholder="enter password" class="form-control"required><br>
    <input type="submit" class="btn btn-info" style="width:50%;">
     <input type="reset" class="btn btn-danger" value="Cancel" style="width:49%;">
     </form>
    </div>
    <!-- end login form -->
    </div>
    
    </div>
    </div>
     <!-- End Main Containet -->
      
      
      
      <br><br>
     <!-- footer -->
<jsp:include page="footer.jsp"></jsp:include>
<!-- //footer -->





</body>
</html>