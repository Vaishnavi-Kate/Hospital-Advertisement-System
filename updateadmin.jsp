<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="java.sql.*" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%

String name=request.getParameter("name");
String email=request.getParameter("email");
String npass=request.getParameter("npass");
String cpass=request.getParameter("cpass");
String id=request.getParameter("id1");
String pass=request.getParameter("pass");
Class.forName("com.mysql.jdbc.Driver");
Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/hospital_advertieser","root","root");
PreparedStatement ps=con.prepareStatement("update admin set name=?,admin=?,pass=?,cpass=? where id=? and pass=?");
ps.setString(1, name);
ps.setString(2, email);
ps.setString(3, npass);
ps.setString(4, cpass);
ps.setString(5, id);
ps.setString(6, pass);
int done=ps.executeUpdate();
if(done>0){
	session.setAttribute("name1", name);
	 session.setAttribute("id1", id);	
%>
<script>
alert("successfully update record");
location.href="admin.jsp";
</script>
<%}else{ %>
<script>
alert("failed please check email and password");
location.href="admin.jsp";
</script>
<%} %>
</body>
</html>