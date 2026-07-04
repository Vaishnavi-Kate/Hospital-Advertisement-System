<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="zxx">

<head>
    <title>Gallery</title>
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
    <link rel="stylesheet" href="css/lightcase.css">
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

    <div class="inner-page">
    </div>
    <ol class="breadcrumb">
        <li class="breadcrumb-item">
            <a href="index.jsp">Home</a>
        </li>
        <li class="breadcrumb-item active">Gallery</li>
    </ol>
    <!---->
    <!--banner-bottom-w3layouts-->
    <section class="banner-bottom-w3layouts py-md-5 py-4">
        <div class="container">
            <div class="inner-sec-w3ls py-md-5 py-4">
                <h3 class="tittle-wthree text-center mb-lg-5 mb-3">
                    <span>Our</span>Gallery</h3>

                <div class="gallery-lightbox mt-5">
                  <!--   <div class="row">
                        <div class="col-md-6 project-img">
                            <a href="images/g1.jpg" id="example2" class="showcase img-fluid" data-rel="lightcase:myCollection:slideshow" title="Cayton Heath">
							<img src="images/g1.jpg" class="img-fluid" alt="">
						</a>
                        </div>
                        <div class="col-md-6 project-img">
                            <a href="images/g3.jpg" id="example3" class="showcase img-fluid" data-rel="lightcase:myCollection:slideshow" title="Scott Webb">
							<img src="images/g3.jpg" class="img-fluid" alt="">
						</a>
                        </div>
                    </div>
                    <div class="row my-4">
                        <div class="col-md-4 project-img">
                            <a href="images/g4.jpg" id="example2" class="showcase img-fluid" data-rel="lightcase:myCollection:slideshow" title="Cayton Heath">
							<img src="images/g4.jpg" class="img-fluid" alt="">
						</a>
                        </div>
                        <div class="col-md-4 project-img">
                            <a href="images/g5.jpg" id="example3" class="showcase img-fluid" data-rel="lightcase:myCollection:slideshow" title="Scott Webb">
							<img src="images/g5.jpg" class="img-fluid" alt="">
						</a>
                        </div>
                        <div class="col-md-4 project-img">
                            <a href="images/g6.jpg" id="example3" class="showcase img-fluid" data-rel="lightcase:myCollection:slideshow" title="Scott Webb">
							<img src="images/g6.jpg" class="img-fluid" alt="">
						</a>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-md-6 project-img">
                            <a href="images/g3.jpg" id="example4" class="showcase img-fluid" data-rel="lightcase:myCollection:slideshow" title="Roberto Nickson">
							<img src="images/g3.jpg" class="img-fluid" alt="">
						</a>
                        </div>
                        <div class="col-md-6 project-img">
                            <a href="images/g4.jpg" id="example2" class="showcase img-fluid" data-rel="lightcase:myCollection:slideshow" title="Cayton Heath">
							<img src="images/g4.jpg" class="img-fluid" alt="">
						</a>

                        </div>


                    </div> -->
                    <div class="container">
                      <div class="row">
                     
                     <%
    Class.forName("com.mysql.jdbc.Driver");
    Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/hospital_advertieser","root","root");
    String sql="select * from gallery";
    PreparedStatement ps=con.prepareStatement(sql);
    ResultSet rs=ps.executeQuery();
    int cnt=1;
    while(rs.next()){
    %>
     <div class="col-md-3">
    <img src="<%=rs.getString(2) %>" style="height:200px;width:200px;" alt="<%=rs.getString(3) %>" title="<%=rs.getString(3) %>">
  <br><br><br><br>
    </div>      <%} %>
    </div>
    
    </div>
                </div>
            </div>
        </div>
    </section>
    <!--//banner-bottom-w3layouts-->
<!-- footer -->
<jsp:include page="footer.jsp"></jsp:include>
<!-- //footer -->
   
    <!-- js -->
    <script src="js/jquery-2.2.3.min.js"></script>
    <script src="js/lightcase.js"></script>
    <script src="js/jquery.events.touch.js"></script>

    <script>
        $('.showcase').lightcase();
    </script>

    <!-- //js -->
    <script src="js/bootstrap.js"></script>
    <!--/ start-smoth-scrolling -->
    <script src="js/move-top.js"></script>
    <script src="js/easing.js"></script>
    <script>
        jQuery(document).ready(function($) {
            $(".scroll").click(function(event) {
                event.preventDefault();
                $('html,body').animate({
                    scrollTop: $(this.hash).offset().top
                }, 900);
            });
        });
    </script>
    <script>
        $(document).ready(function() {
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