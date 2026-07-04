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

String name=request.getParameter("name");
String phone=request.getParameter("phone");
String email=request.getParameter("email");
String message=request.getParameter("message");

Class.forName("com.mysql.jdbc.Driver");
Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/hospital_advertieser","root","root");
String sql="insert into feedback (name,phone,email,message)values(?,?,?,?)";
PreparedStatement ps=con.prepareStatement(sql);
ps.setString(1, name);
ps.setString(2, phone);
ps.setString(3, email);
ps.setString(4, message);


int done=ps.executeUpdate();

if(done>0){
	%>
	<script>
	alert("successfull");
	location.href="index.jsp";
	</script>
	
	<%}else{ %>
	<script>
	alert("Faild");
	location.href="index.jsp";
	</script>
<%}%>


</body>
</html>