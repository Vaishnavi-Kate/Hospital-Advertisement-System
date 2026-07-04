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
String id=request.getParameter("id");
Class.forName("com.mysql.jdbc.Driver");
Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/hospital_advertieser","root","root");
String sql="delete from pathology_lab where id=?";
PreparedStatement ps=con.prepareStatement(sql);
ps.setString(1, id);
int done=ps.executeUpdate();
if(done>0){
	%>
	<script>
	alert("successfully delete");
	location.href="viewpathologylab.jsp";
	</script>
<%}else{ %>
	<script>
	alert("failed");
	location.href="viewpathologylab.jsp";
	</script>






<%}%>
</body>
</html>