<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
     <%@page import="java.sql.*" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%
String email=request.getParameter("email");
String pass=request.getParameter("pass");
Class.forName("com.mysql.jdbc.Driver");
Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/hospital_advertieser","root","root");
String sql="select* from reg where email=? and pass=?";
PreparedStatement ps=con.prepareStatement(sql);
ps.setString(1, email);
ps.setString(2, pass);

ResultSet rs=ps.executeQuery();
if(rs.next()){
	 session.setAttribute("name", rs.getString(2));
	 session.setAttribute("id", rs.getString(1));
	%>
	<script>
	alert("login success");
	location.href="index.jsp";
	</script>
	<%}else{
		String admin=request.getParameter("email");
		String pass1=request.getParameter("pass");
		String sql1="select* from admin where admin=? and pass=?";
		PreparedStatement ps1=con.prepareStatement(sql1);
		ps1.setString(1, admin);
		ps1.setString(2, pass1);
		ResultSet rs1=ps1.executeQuery();
		 if ( rs1.next()){
			 session.setAttribute("name1", rs1.getString(2));
			 session.setAttribute("id1", rs1.getString(1));
	%>
	<script>
	alert("Success");
	location.href="admin.jsp";
	</script>
<%}else{ %>

<script>
	alert("Faild please check email and password!!");
	location.href="login.jsp";
	</script>
<%}} %>
</body>
</html>