<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*"%>

<!DOCTYPE html>
<html lang="zxx">

<head>
<title>Index</title>
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta charset="utf-8">
<meta name="keywords"
	content="Medication a Responsive web template, Bootstrap Web Templates, Flat Web Templates, Android Compatible web template, 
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
<link rel="stylesheet" href="css/owl.carousel.css" type="text/css"
	media="all">
<link rel="stylesheet" href="css/owl.theme.css" type="text/css"
	media="all">
<link href="css/nav.css" rel='stylesheet' type='text/css' />
<link href="css/style.css" rel='stylesheet' type='text/css' />
<link href="css/fontawesome-all.css" rel="stylesheet">
<link
	href="https://fonts.googleapis.com/css?family=Oswald:200,300,400,500,600,700"
	rel="stylesheet">
</head>

<body>
	<div class="header-top-w3layouts">
		<header>
			<jsp:include page="header.jsp"></jsp:include>
		</header>
	</div>

	<div class="inner-page"></div>
	<!---->
	<!--banner-bottom-w3layouts-->
	<section class="banner-bottom-w3layouts py-md-5 py-4">
		<div class="container">
			<div class="inner-sec-w3ls py-md-5 py-4">
				<h3 class="tittle-wthree text-center mb-lg-5 mb-3">
					<span>Visit</span>Welcome to our Latur Hospitals
				</h3>
				<div class="row mt-lg-5 mt-4">
					<div class="col-lg-6 about-img">
						<img src="images/g1.jpg" alt="" class="img-fluid">
					</div>
					<div class="col-md-6 aboutright">
						<h3>About Us</h3>

						<h4>Best of Care, Close to Home..</h4>

						<p>It is a online Hospital search information website to help
							for searching Hospitals, Doctor, Ambulance, BloodBank,
							PathologyLab and so on. A hospital is a health care institution
							providing patient treatment with specialized medical and nursing
							staff and medical equipment. A doctor is someone who is qualified
							in medicine and treats people who are ill.</p>
						<div class="read inner mt-4">
							<a href="about.jsp">Read More</a>
						</div>
					</div>
				</div>
			</div>
		</div>
	</section>

	<!--/news-->
	<section class="offer-service bg-light py-md-5 py-4">
		<div class="container">
			<div class="inner-sec-w3ls py-md-5 py-4">
				<h3 class="tittle-wthree text-center mb-lg-5 mb-3">
					<span>What we do</span>Our Facilites
				</h3>
				<div class="row">
					<div class="col-lg-4 service-in text-center">
						<div class="card">
							<div class="card-body">
								<font size="6"><i> +</i></font>
								<h5 class="card-title">Hospital</h5>
								<p class="card-text">
									A hospital is a health care institution providing patient
									treatment with specialized medical and nursing staff and
									medical equipment. <br> <a href="hospital.jsp"
										class="btn btn-info">View</a>
								</p>
							</div>
						</div>
					</div>
					<div class="col-lg-4 service-in text-center">
						<div class="card">
							<div class="card-body">
								<img src="images/team2.jpg" alt=" " class=" rounded-circle"
									style="width: 100px;" height="100">
								<h5 class="card-title">Doctor</h5>
								<p class="card-text">
									A doctor is someone who is qualified in medicine and treats
									people who are ill. <br> <a href="doctor.jsp"
										class="btn btn-warning">View</a>
								</p>
							</div>
						</div>

					</div>
					<div class="col-lg-4 service-in text-center">
						<div class="card">
							<div class="card-body">
								<img src="images/download 1.jpg" alt=" " class=" rounded-circle"
									style="width: 150px;" height="100">
								<h5 class="card-title">Blood Bank</h5>
								<p class="card-text">
									A blood bank is a center where blood gathered as a result of
									blood donation is stored and preserved for later use in blood
									transfusion. <br> <a href="blood_bank.jsp"
										class="btn btn-info">View</a>
								</p>
							</div>
						</div>

					</div>
					<div class="col-lg-4 service-in text-center">
						<div class="card">
							<div class="card-body">
								<img src="images/download.jpg" alt=" " class=" rounded-circle"
									style="width: 150px;" height="100">
								<h5 class="card-title">Pathology Lab</h5>
								<p class="card-text">
									Health care providers may be unfamiliar with the workings of
									the pathology laboratory. The delivery of a specimen to the
									pathology laboratory initiates a complex series of events
									resulting in a pathologic diagnosis/interpretation. <br> <a
										href="pathology_lab.jsp" class="btn btn-primary">View</a>
								</p>
							</div>
						</div>

					</div>
					<div class="col-lg-4 service-in text-center">
						<div class="card">
							<div class="card-body">
								<img src="images/4.png" alt=" " class=" rounded-circle"
									style="width: 150px;" height="100">
								<h5 class="card-title">Appointment</h5>
								<p class="card-text">
									An arrangement to meet someone at a particular time and place.
									<br> <a href="doctor.jsp" class="btn btn-info">View</a>
								</p>
							</div>
						</div>

					</div>
					<div class="col-lg-4 service-in text-center">
						<div class="card">
							<div class="card-body">
								<img src="images/images.png" alt=" " class=" rounded-circle"
									style="width: 150px;" height="100">
								<h5 class="card-title">Ambulance</h5>
								<p class="card-text">
									An ambulance is a vehicle which can transport medical patients
									to treatment,[1] and in some instances will also provide
									out-of-hospital medical care to the patient. <br> <a
										href="ambulance.jsp" class="btn btn-danger">View</a>
								</p>
							</div>
						</div>

					</div>
				</div>
			</div>
		</div>
	</section>
	<!--//news-->
	<!--//banner-bottom-w3layouts-->
	<section class="course-selection">
		<div class="dotts py-lg-5 py-3">
			<div class="container">
				<div class="row justify-content-between align-items-center">
					<div class="col-lg-6 course-left py-lg-5 py-3">
						<h3 class="course">
							Get You Free <br> Latur Hospital Information
						</h3>
						<p class="para my-4">This website is used to get information
							about Hospitals,Doctors,Blood Bank,Pathology Lab.</p>

					</div>
					<div class="col-lg-4 course-right">
						<form action="feedbackdatabase.jsp" method="post">
							<h4 class="text-white text-center mb-3">Message</h4>
							<input type="text" class="form-control" name="name"
								placeholder="Your Name" onfocus="this.placeholder = ''"
								onblur="this.placeholder = 'Your Name'"> <input
								type="text" class="form-control" name="phone"
								placeholder="Your Phone Number" onfocus="this.placeholder = ''"
								onblur="this.placeholder = 'Your Phone Number'"> <input
								type="email" class="form-control" name="email"
								placeholder="Your Email Address" onfocus="this.placeholder = ''"
								onblur="this.placeholder = 'Your Email Address'">
							<textarea name="message" class="form-control"
								placeholder="Enter Massage.."></textarea>
							<%
								if (session.getAttribute("name") != null) {
							%>
							<input class="form-control mt-3" type="submit" value="Send">
							<%
								} else {
							%>
							<br> <a href="login.jsp" class="btn btn-info">Login</a>
							<%
								}
							%>
						</form>
					</div>
				</div>
			</div>
		</div>
	</section>
	<!--banner-bottom-w3layouts-->
	<br>
	<br>
	<!-- footer -->
	<jsp:include page="footer.jsp"></jsp:include>
	<!-- //footer -->


</body>

</html>