<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@page import="java.sql.*"%>
<%@page import="com.oreilly.servlet.MultipartRequest"%>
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
		String aname = m.getParameter("aname");
		String dname = m.getParameter("dname");
		String vnumber = m.getParameter("vnumber");
		String time = m.getParameter("time");
		String mobile = m.getParameter("mobile");
		String address = m.getParameter("address");
		Class.forName("com.mysql.jdbc.Driver");
		Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/hospital_advertieser", "root",
				"root");
		PreparedStatement ps = con.prepareStatement(
				"insert into ambulance(photo,aname,dname,vnumber,time,mobile,address)values(?,?,?,?,?,?,?)");
		ps.setString(1, photo);
		ps.setString(2, aname);
		ps.setString(3, dname);
		ps.setString(4, vnumber);
		ps.setString(5, time);
		ps.setString(6, mobile);
		ps.setString(7, address);
		int done = ps.executeUpdate();
		if (done > 0) {
	%>
	<script>
		alert("successfull");
		location.href = "ambulanceadd.jsp";
	</script>
	<%
		} else {
	%>
	<script>
		alert("faild");
		location.href = "ambulanceadd.jsp";
	</script>
	<%
		}
	%>
</body>
</html>