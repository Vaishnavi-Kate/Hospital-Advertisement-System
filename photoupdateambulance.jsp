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
				"C:\\Users\\vnkat\\eclipse-workspace\\hospital\\WebContent\\ambulancephoto", 1024 * 1024 * 1024);

		String photo = "ambulancephoto/" + m.getFilesystemName("photo");

		String id = m.getParameter("id");
		Class.forName("com.mysql.jdbc.Driver");
		Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/hospital_advertieser", "root",
				"root");
		String sql = "update  ambulance set photo=? where id=?";
		PreparedStatement ps = con.prepareStatement(sql);

		ps.setString(1, photo);

		ps.setString(2, id);
		int done = ps.executeUpdate();

		if (done > 0) {
	%>
	<script>
		alert("successfull");
		location.href = "viewambulance.jsp";
	</script>

	<%
		} else {
	%>
	<script>
		alert("Faild");
		location.href = "viewambulance.jsp";
	</script>
	<%
		}
	%>


</body>
</html>