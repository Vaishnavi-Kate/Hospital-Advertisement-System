<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@page import="java.sql.*"%>
<%@ page import="com.oreilly.servlet.MultipartRequest"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
	<%
		MultipartRequest m = new MultipartRequest(request,
				"C:\\Users\\vnkat\\eclipse-workspace\\hospital\\WebContent\\doctorphoto", 1024 * 1024 * 1024);
		String hname = m.getParameter("hname");
		String dname = m.getParameter("dname");
		String speciality = m.getParameter("speciality");
		String dphoto = "doctorphoto/" + m.getFilesystemName("dphoto");
		String email = m.getParameter("email");
		String mobile = m.getParameter("mobile");
		String address = m.getParameter("address");

		Class.forName("com.mysql.jdbc.Driver");
		Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/hospital_advertieser", "root",
				"root");
		String sql = "insert into doctor (hname,dname,speciality,dphoto,email,mobile,address)values(?,?,?,?,?,?,?)";
		PreparedStatement ps = con.prepareStatement(sql);
		ps.setString(1, hname);
		ps.setString(2, dname);
		ps.setString(3, speciality);
		ps.setString(4, dphoto);
		ps.setString(5, email);
		ps.setString(6, mobile);
		ps.setString(7, address);

		int done = ps.executeUpdate();

		if (done > 0) {
	%>
	<script>
		alert("successfull");
		location.href = "admin.jsp";
	</script>

	<%
		} else {
	%>
	<script>
		alert("Faild");
		location.href = "admin.jsp";
	</script>
	<%
		}
	%>


</body>
</html>