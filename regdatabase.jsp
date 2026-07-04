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
		MultipartRequest m = new MultipartRequest(request, "C:\\Users\\vnkat\\eclipse-workspace\\hospital\\WebContent\\image",
				1024 * 1024 * 1024);
		String name = m.getParameter("sname");
		String address = m.getParameter("address");
		String city = m.getParameter("city");
		String dob = m.getParameter("dob");
		String mobile = m.getParameter("mobile");
		String photo = "image/" + m.getFilesystemName("photo");
		String email = m.getParameter("email");
		String pass = m.getParameter("pass");
		String cpass = m.getParameter("cpass");
		Class.forName("com.mysql.jdbc.Driver");
		Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/hospital_advertieser", "root",
				"root");
		String sql = "select email,pass from reg where email=? and pass=?";

		PreparedStatement ps = con.prepareStatement(sql);
		ps.setString(1, email);
		ps.setString(2, pass);
		ResultSet rs = ps.executeQuery();
		if (!rs.next()) {

			String sql1 = "insert into reg (sname,address,city,dob,mobile,photo,email,pass,cpass)values(?,?,?,?,?,?,?,?,?)";
			ps = con.prepareStatement(sql1);
			ps.setString(1, name);
			ps.setString(2, address);
			ps.setString(3, city);
			ps.setString(4, dob);
			ps.setString(5, mobile);
			ps.setString(6, photo);
			ps.setString(7, email);
			ps.setString(8, pass);
			ps.setString(9, cpass);
			int done = ps.executeUpdate();
			if (done > 0) {
	%>
	<script>
		alert("successfull");
		location.href = "login.jsp";
	</script>

	<%
		} else {
	%>
	<script>
		alert("Faild");
		location.href = "login.jsp";
	</script>
	<%
		}
	%>
	<%
		} else {
	%>
	<script>
		alert("Email already exist please use another email");
		location.href = "login.jsp";
	</script>
	<%
		}
	%>

</body>
</html>