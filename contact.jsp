<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="zxx">

<head>
    <title>Contact</title>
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
					<li class="breadcrumb-item active">Contact</li>
				</ol>
	
<!-- contact -->
<section class="banner-bottom-w3layouts contact py-md-5 py-3">
        <div class="inner-sec-w3ls py-md-5 py-3">
            <h3 class="tittle-wthree text-center mb-lg-5 mb-3">
                <span>Get Intouch</span>Contact Us</h3>
			<div class="map">
				
				    <iframe src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3785.9683626070464!2d76.5606726152502!3d18.394290977824024!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3bcf83c3007dfa5b%3A0x140f475bd9771cd0!2sPuranmal+Lahoti+Government+Polytechnic!5e0!3m2!1sen!2sin!4v1548744335259" allowfullscreen></iframe>
				    <br><br> <br><br> <br><br> <br>
				    <div class="main_grid_contact">
					<div class="form">
						<h4 class="mb-4 text-center">Send us a message</h4>
						<form action="feedbackdatabase.jsp" method="post">
							<div class="form-group">
								<label class="my-2">Name</label>
								<input class="form-control" type="text" name="name" placeholder="Enter Name" required="">
							</div>
							<div class="form-group">
								<label>Phone</label>
								<input class="form-control" type="number" name="phone" placeholder="Enter Mobile" required="">
							</div>
							<div class="form-group">
								<label>Email</label>
								<input class="form-control" type="email" name="email" placeholder="Enter Email" required="">
							</div>
							<div class="form-group">
								<label>Message</label>
								<textarea id="textarea" placeholder="Enter message" name="message"></textarea>
							</div>
							<div class="input-group1">
							<%if(session.getAttribute("name")!=null){ %>
								<input class="form-control" type="submit" value="Submit">
								<%}else{ %>
								  <a href="login.jsp" class="btn btn-info">Login</a>
								<%} %>
							</div>
						</form>
					</div>
				</div>
				    </div>
				
			
			<div class="container">
				<div class="address row">
					<div class="col-lg-4 address-grid">
						<div class="row address-info">
							<div class="col-md-3 address-left text-center">
								<i class="far fa-map"></i>
							</div>
							<div class="col-md-9 address-right text-left">
								<h6 class="ad-info text-uppercase mb-2">Address</h6>
								<p>MSH 3, Narayan Nagar, Latur, Maharashtra 413531

								</p>
							</div>
						</div>
					</div>
					<div class="col-lg-4 address-grid">
						<div class="row address-info">
							<div class="col-md-3 address-left text-center">
								<i class="far fa-envelope"></i>
							</div>
							<div class="col-md-9 address-right text-left">
								<h6 class="ad-info text-uppercase mb-2">Email</h6>
								<p>Email :
									<a href="mailto:example@email.com"> mail@example.com</a>
								</p>
							</div>

						</div>
					</div>
					<div class="col-lg-4 address-grid">
						<div class="row address-info">
							<div class="col-md-3 address-left text-center">
								<i class="fas fa-mobile-alt"></i>
							</div>
							<div class="col-md-9 address-right text-left">
								<h6 class="ad-info text-uppercase mb-2">Phone</h6>
								<p>02382 252 004</p>

							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</section>
	<!-- //contact -->
 <!-- footer -->
<jsp:include page="footer.jsp"></jsp:include>
<!-- //footer -->

    <!-- js -->
    <script src="js/jquery-2.2.3.min.js"></script>
    <!-- //js -->
    <script src="js/bootstrap.js"></script>
    <!--/ start-smoth-scrolling -->
    <script src="js/move-top.js"></script>
    <script src="js/easing.js"></script>
    <script>
        jQuery(document).ready(function ($) {
            $(".scroll").click(function (event) {
                event.preventDefault();
                $('html,body').animate({
                    scrollTop: $(this.hash).offset().top
                }, 900);
            });
        });
    </script>
    <script>
        $(document).ready(function () {
            /*
            						var defaults = {
            							  containerID: 'toTop', // fading element id
            							containerHoverID: 'toTopHover', // fading element hover id
            							scrollSpeed: 1200,
            							easingType: 'linear' 
            						 };
            						*/

            $().UItoTop({
                easingType: 'easeOutQuart'
            });

        });
    </script>
    <!--// end-smoth-scrolling -->
</body>

</html>