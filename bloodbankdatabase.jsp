<%@page import="com.oreilly.servlet.MultipartRequest"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*"%>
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
				"C:\\Users\\vnkat\\eclipse-workspace\\hospital\\WebContent\\bloodphoto", 1024 * 1024 * 1024);
		String bankname = m.getParameter("bankname");
		String time = m.getParameter("time");
		String daddress = m.getParameter("daddress");
		String photo = "bloodphoto/" + m.getFilesystemName("photo");
		String mobile = m.getParameter("mobile");
		String email = m.getParameter("email");
		String address = m.getParameter("address");
		Class.forName("com.mysql.jdbc.Driver");
		Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/hospital_advertieser", "root",
				"root");
		String query = "insert into bloodbank (bankname,time,daddress,photo,mobile,email,address)values(?,?,?,?,?,?,?)";
		PreparedStatement ps = con.prepareStatement(query);
		ps.setString(1, bankname);
		ps.setString(2, time);
		ps.setString(3, daddress);
		ps.setString(4, photo);
		ps.setString(5, mobile);
		ps.setString(6, email);
		ps.setString(7, address);
		int done = ps.executeUpdate();
		if (done > 0) {
	%>
	<script>
		alert("successfull");
		location.href = "bloodbankadd.jsp";
	</script>
	<%
		} else {
	%>
	<script>
		alert("faild");
		location.href = "bloodbankadd.jsp";
	</script>
	<%
		}
	%>
</body>
</html>