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
        <li class="breadcrumb-item active">About</li>
    </ol>
    <!---->
    <!--banner-bottom-w3layouts-->
    <section class="banner-bottom-w3layouts py-md-5 py-4">
        <div class="container">
            <div class="inner-sec-w3ls py-md-5 py-4">
                <h3 class="tittle-wthree text-center mb-lg-5 mb-3">
                    <span>Visit</span>Welcome to our Website</h3>
                <div class="row mt-lg-5 mt-4">
                    <div class="col-lg-6 about-img">
                        <img src="images/g1.jpg" alt="" class="img-fluid">
                    </div>
                    <div class="col-lg-6 aboutright">
                       <h3>Doctor</h3>
                       
                        <h4>Best of Care, Close to Home..</h4>
                        <p>A doctor is someone who is qualified in medicine and treats people who are ill. 
                        After providing diagnoses, a doctor treats patients who are suffering from diseases and injuries. A doctor, also called a physician,
                         has either the initials M.D. (medical doctor) or D.O. (doctor of osteopathic medicine) after his her name.
                        </p>
                    </div>
                </div>
                  <div class="row mt-lg-5 mt-4" >
                    <div class="col-lg-6 about-img">
                        <img src="aboutimage/hospital1.jpg" alt="" class="img-fluid" style="float:right;">
                    </div>
                    <div class="col-lg-6 aboutright">
                       <h3>Hospital</h3>
                       
                        
                        <p>A hospital is a health care institution providing patient treatment with specialized medical and nursing staff and medical equipment.
                        A hospital information system (HIS) is an element of health informatics that focuses mainly on the administrational needs of hospitals.

                         In other words, it is a computer system that can manage all the information to allow health care providers to do their jobs effectively. 
                            These systems have been around since they were first introduced in the 1960s and have evolved with time and the modernization of healthcare facilities.
                        
                        </p>
                        
                    </div>
                </div>
                 <img src="aboutimage/bloodbank2.jpg" alt="" style=" height:500px;width:300px;">
                  <img src="aboutimage/pathology2.jpg" alt="" style=" height:300px;width:300px;">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                    <img src="aboutimage/doctor3.jpg" alt="" style=" height:300px;width:300px;">
            </div>
        </div>
    </section>
    <!--//banner-bottom-w3layouts-->
    <section class="course-selection">
        <div class="dotts py-lg-5 py-3">
            <div class="container">
                <div class="row justify-content-between align-items-center">
                    <div class="col-lg-6 course-left py-lg-5 py-3">
                        <h3 class="course">
                            Get Your Free
                            <br>Latur Hospital Information
                        </h3>
                        <p class="para my-4">
                           This website is used to get information about Hospitals,Doctors,Blood Bank,Pathology Lab.
                        </p>
                       
                    </div>
                    <div class="col-lg-4 course-right">
                        <form action="feedbackdatabase.jsp" method="post">
                            <h4 class="text-white text-center mb-3">Message</h4>
                            <input type="text" class="form-control" name="name" placeholder="Your Name" onfocus="this.placeholder = ''" onblur="this.placeholder = 'Your Name'">
                            <input type="text" class="form-control" name="phone" placeholder="Your Phone Number" onfocus="this.placeholder = ''" onblur="this.placeholder = 'Your Phone Number'">
                            <input type="email" class="form-control" name="email" placeholder="Your Email Address" onfocus="this.placeholder = ''" onblur="this.placeholder = 'Your Email Address'">
                            <textarea name="message" class="form-control" placeholder="Enter Massage.."></textarea>
                            <%if(session.getAttribute("name")!=null){ %>
                            <input class="form-control mt-3" type="submit" value="Send">
                            <%}else{ %>
                              <br>
                            <a href="login.jsp" class="btn btn-info">Login</a>
                            <%} %>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </section>
    <!--banner-bottom-w3layouts-->
   
    

  <br><br>
 <!-- footer -->
<jsp:include page="footer.jsp"></jsp:include>
<!-- //footer -->

</body>

</html>
