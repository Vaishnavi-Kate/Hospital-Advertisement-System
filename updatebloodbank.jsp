<%@page import="com.oreilly.servlet.MultipartRequest"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="java.sql.*" %>
    <%@ page import="com.oreilly.servlet.MultipartRequest" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%
MultipartRequest m=new MultipartRequest(request,"C:/Users/sai/workspace/HA1/WebContent/bloodphoto",1024*1024*1024);
String bankname=m.getParameter("bankname");
String time=m.getParameter("time");
String daddress=m.getParameter("daddress");
//String photo="bloodphoto/"+m.getFilesystemName("photo");
String mobile=m.getParameter("mobile");
String email=m.getParameter("email");
String address=m.getParameter("address");
String id=m.getParameter("id");
Class.forName("com.mysql.jdbc.Driver");
Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/hospital_advertieser","root","root");
String query="update  bloodbank set bankname=?,time=?,daddress=?,mobile=?,email=?,address=? where id=?";
PreparedStatement ps=con.prepareStatement(query);
ps.setString(1, bankname);
ps.setString(2, time);
ps.setString(3, daddress);
//ps.setString(4, photo);
ps.setString(4, mobile);
ps.setString(5, email);
ps.setString(6, address);
ps.setString(7, id);
int done=ps.executeUpdate();
if(done>0){
	%>
<script>
alert("successfull");
location.href="viewbloodbank.jsp";
</script>
<%}else{ %>
<script>
alert("faild");
location.href="viewbloodbank.jsp";
</script>
<%} %>
</body>
</html>