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
String dname=request.getParameter("dname");
String hname=request.getParameter("hname");
String pname=request.getParameter("pname");
String date=request.getParameter("date");
String mobile=request.getParameter("mobile");
String address=request.getParameter("address");
Class.forName("com.mysql.jdbc.Driver");
Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/hospital_advertieser","root","root");
PreparedStatement ps=con.prepareStatement("insert into appointment(dname,hname,pname,date,mobile,address)values(?,?,?,?,?,?)");
ps.setString(1, dname);
ps.setString(2, hname);
ps.setString(3, pname);
ps.setString(4, date);
ps.setString(5, mobile);
ps.setString(6, address);
int done=ps.executeUpdate();
if(done>0){
	out.print("Thank you..<a href='index.jsp'>Go to Home</a>");
}
else{
%>
<script>
alert("faild.. please try again");
location.href="doctor.jsp";
</script>
<%} %>
</body>
</html>