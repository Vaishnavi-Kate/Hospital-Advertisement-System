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
MultipartRequest m=new MultipartRequest(request,"C:\\Users\\sai\\workspace\\HA1\\WebContent\\hospital_img",1024*1024*1024);
String hname=m.getParameter("hname");
/* int i= 0;
int count=Integer.parseInt(m.getParameter("count"));
for(i =0;i<=count;i++){
	 */
//String dname=m.getParameter("dname");
String speciality=m.getParameter("speciality");
//String hphoto="hospital_img/"+m.getFilesystemName("hphoto");
String email=m.getParameter("email");
String mobile=m.getParameter("mobile");
String address=m.getParameter("address");
String otime=m.getParameter("otime");
String ctime=m.getParameter("ctime");
String holiday=m.getParameter("holiday");
String fees=m.getParameter("fees");
String facilities=m.getParameter("facilities");
String id=m.getParameter("id");
Class.forName("com.mysql.jdbc.Driver");
Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/hospital_advertieser","root","root");
String sql="update  hospital set hname=?,speciality=?,email=?,mobile=?,address=?,otime=?,ctime=?,holiday=?,fees=?,facilities=? where id=?";
PreparedStatement ps=con.prepareStatement(sql);
ps.setString(1, hname);
//ps.setString(2, dname);
ps.setString(2, speciality);
//ps.setString(3, hphoto);
ps.setString(3, email);
ps.setString(4, mobile);
ps.setString(5, address);
ps.setString(6, otime);
ps.setString(7, ctime);
ps.setString(8, holiday);
ps.setString(9, fees);
ps.setString(10, facilities);
ps.setString(11, id);
int done=ps.executeUpdate();

if(done>0){
	%>
	<script>
	alert("successfull");
	location.href="viewhospital.jsp";
	</script>
	
	<%}else{ %>
	<script>
	alert("Faild");
	location.href="viewhospital.jsp";
	</script>
<%}%>


</body>
</html>