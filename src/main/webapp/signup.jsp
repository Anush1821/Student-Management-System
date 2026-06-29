<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

<% 
String name = request.getParameter("name");
String email = request.getParameter("email");
String password = request.getParameter("password");
long number= Long.parseLong(request.getParameter("number"));
int id= Integer.parseInt(request.getParameter("id"));
String role = request.getParameter("role");




  Class.forName("com.mysql.cj.jdbc.Driver");
  Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/studentmanagementsystem?user=root&password=Anush@8688");
  PreparedStatement ps = con.prepareStatement("insert into user values(?,?,?,?,?,?)");
  ps.setString(1, name);
  ps.setString(2, email);
  ps.setString(3, password);
  ps.setLong(4, number);
  ps.setInt(5, id);
  ps.setString(6, role);
  
  int res= ps.executeUpdate();
  if(res==1){
	  
	 response.sendRedirect("loginpage.jsp");
	 
  }else{
	  response.sendRedirect("signup.html");
  }
  
  ps.close();
  con.close();

  
	%>
  
   


</body>
</html>