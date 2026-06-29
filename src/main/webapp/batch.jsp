<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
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

<a href="hrhome.jsp"> <button>Home</button></a>
<% 
Class.forName("com.mysql.cj.jdbc.Driver");
Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/studentmanagementsystem","root","Anush@8688");

 PreparedStatement ps1= con.prepareStatement("select * from batch");
 ResultSet rs=ps1.executeQuery();


	
	 %>
	 
	 <br>
      <br>
<table align="center" border="1">
        <tr>
        <th>Batch ID</th>
        <th>Cource</th>
        <th>Timings</th>
        <th>Trainer Name</th>
        <tr> 
	
<% 	
while(rs.next()){
	int id=rs.getInt("id");
	String cource=rs.getString("cource");
	String timings=rs.getString("timings");
	
	PreparedStatement ps2=con.prepareStatement("select name from user where id in(select user_id from combination where batch_id=? and role=?)");
	ps2.setInt(1, id);
	ps2.setString(2, "trainer");
	ResultSet rs2= ps2.executeQuery();
	while(rs2.next()){
		String tname=rs2.getString("name");
	
	
	%>
 <tr>
         <td> <%= id%> </td>
         <td><%= cource%> </td> 
         <td> <%= timings %>    </td> 
         <td> <%= tname%> </td>  
              </tr>
    	
    <%	
	}
}

%>
</table>

</body>
</html>