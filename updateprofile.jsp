<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@page import="java.sql.*" %>
    <%@ page import="com.oreilly.servlet.MultipartRequest" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%
MultipartRequest m=new MultipartRequest(request,"C:\\Users\\sai\\workspace\\HA1\\WebContent\\image",1024*1024*1024);

String name=m.getParameter("sname");
String address=m.getParameter("address");
String city=m.getParameter("city");
String dob=m.getParameter("dob");
String mobile=m.getParameter("mobile");
String id=m.getParameter("id");
Class.forName("com.mysql.jdbc.Driver");
Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/hospital_advertieser","root","root");

String sql="update  reg set sname=?,address=?,city=?,dob=?,mobile=? where id=?";
PreparedStatement ps=con.prepareStatement(sql);
 ps=con.prepareStatement(sql);
ps.setString(1, name);
ps.setString(2, address);
ps.setString(3, city);
ps.setString(4, dob);
ps.setString(5, mobile);
ps.setString(6, id);
int done=ps.executeUpdate();
if(done>0){
	%>
	<script>
	alert("successfull");
	location.href="viewprofile.jsp";
	</script>
	
	<%}else{ %>
	<script>
	alert("Faild");
	location.href="viewprofile.jsp";
	</script>

<%} %>


</body>
</html>