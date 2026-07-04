<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<link rel="stylesheet"
	href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/css/bootstrap.min.css">
<script
	src="https://ajax.googleapis.com/ajax/libs/jquery/3.3.1/jquery.min.js"></script>
<script
	src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/js/bootstrap.min.js"></script>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
</head>
<body>

	<nav class="navbar navbar-expand-lg navbar-light">
	<div class="logo-w3">
		<h1>
			<a class="navbar-brand" href="index.jsp"> <font size="5"><i
					class="fab fa-hubspot"></i>Hospitals Record System</font></a>
		</h1>
	</div>
	<div class="navbar-header">
		<button class="navbar-toggler" type="button" data-toggle="collapse"
			data-target="#navbarSupportedContent"
			aria-controls="navbarSupportedContent" aria-expanded="false"
			aria-label="Toggle navigation">
			<span class="navbar-toggler-icon"> </span>

		</button>
	</div>
	<div class="collapse navbar-collapse" id="navbarSupportedContent">
		<font size="3">
			<ul class="nav navbar-nav ml-lg-auto text-center">
				<li class="nav-item "><a class="nav-link" href="index.jsp">Home
						<span class="sr-only">(current)</span>
				</a></li>
				<li class="nav-item"><a class="nav-link" href="about.jsp">About</a>
				</li>
				<li class="nav-item"><a class="nav-link" href="hospital.jsp">Hospital</a>
				</li>

				<li class="nav-item"><a class="nav-link" href="doctor.jsp">Doctor</a>
				</li>
				<li class="nav-item"><a class="nav-link" href="blood_bank.jsp">Blood
						Bank</a></li>
				<li class="nav-item"><a class="nav-link"
					href="pathology_lab.jsp">Pathology Lab</a></li>
				<li class="nav-item"><a class="nav-link" href="gallery.jsp">Gallery</a>
				</li>

				<li class="nav-item"><a class="nav-link" href="contact.jsp">Contact</a>
				</li>
			</ul>
		</font>
	</div>

	<%
		if (session.getAttribute("name") != null) {
			String name = session.getAttribute("name").toString();
			String id = session.getAttribute("id").toString();
	%> <a
		href="viewprofile.jsp?id=<%=session.getAttribute("id")%>"
		title="view profile"> <%
 	out.print(name);
 %></a> <a href="logout.jsp"><button
			style="background-position: right top; float: right;"
			class="btn btn-danger btn-sm">Logout</button></a> <%
 	} else if (session.getAttribute("name1") != null) {
 		String name1 = session.getAttribute("name1").toString();
 		String id1 = session.getAttribute("id1").toString();
 %> <a
		href="viewprofileadmin.jsp?id1=<%=session.getAttribute("id1")%>"
		title="view profile"> <%
 	out.print(name1);
 %></a> <a href="logout.jsp"><button
			style="background-position: right top; float: right;"
			class="btn btn-danger btn-sm">Logout</button></a> <%
 	} else {
 %> <a
		href="login.jsp"><button
			style="background-position: right top; margin-right: -10px;"
			class="btn btn-danger btn-lg">Login</button></a> <%
 	}
 %> </nav>
</body>
</html>