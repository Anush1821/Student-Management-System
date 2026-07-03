<%@page import="java.sql.ResultSet"%>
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
<style>

*{
padding:0;
margin:0;
box-sizing: border-box;
}
nav{
    display: flex;
    justify-content: center;
    align-items: center;
    gap: 20px;
    background: #1f2937;
    padding: 15px;
    
    box-shadow: 0 4px 10px rgba(0,0,0,0.3);
}

nav a{
    text-decoration: none;
}

nav button{
    background: transparent;
    color: white;
    border: 2px solid white;
    padding: 10px 20px;
    font-size: 16px;
    border-radius: 25px;
    cursor: pointer;
    transition: 0.3s;
}

nav button:hover{
    background: #00bcd4;
    color: black;
    transform: translateY(-3px);
    box-shadow: 0 4px 8px rgba(0,0,0,0.4);
}

#Logout{
    background: crimson;
    color: white;
    border: none;
}

#Logout:hover{
    background: darkred;
}

#home{
    background: #28a745;
    border: none;
}

#home:hover{
    background: #1f8a38;
}

 table{
		 border-collapse: collapse;
		 margin: 30px auto;
		 background-color: white;
					    }
					
					       th, td{
					           padding: 10px 20px;
					         text-align: center;
					    }
					
					        th{
					        background-color: #333;
		 color: white;
		  }
		
		      button{
	 padding: 5px 10px;
	 cursor: pointer;
	 }
	
	   .message{
		 text-align: center;
		 margin-top: 50px;
		 }
				
		tabel{
height: 400px;
					}

        body{
					     background: linear-gradient(to right, #74ebd5, #ACB6E5);
					
			}		
			
					
</style>
</head>
<body>



<%
int id= (Integer)session.getAttribute("id");
String role = (String)session.getAttribute("role");

if(role.equals("trainer")){
	
%>
<nav>
<a href="trainerhome.jsp"><button id="home">Home</button></a>
<a href="profilepage.jsp">
<%
String trainer="trainer";
session.setAttribute("roles2",trainer);
%>
<button id="logout">Profile</button></a>

<a href="trainerstudentbatch.jsp"><button id="logout">View Batch</button></a>
<a href="loginpage.jsp"><button id="logout">Logout</button></a>
</nav>
<% 
Class.forName("com.mysql.cj.jdbc.Driver");
Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/studentmanagementsystem","root","Anush@8688");
PreparedStatement ps = con.prepareStatement("select * from batch where id in (select batch_id from combination where user_id=?)");
ps.setInt(1, id);
ResultSet rs = ps.executeQuery();

%>

<br>
 <br>
<table align="center" border="1">
   <tr>
   <th>Batch ID</th>
   <th>Cource</th>
   <th>Timings</th>
   <tr> 

<% 
 while(rs.next()){
	 
	 int uid=rs.getInt("id");
		String cource=rs.getString("cource");
		String timings=rs.getString("timings");
	 
		%>
		 <tr>
		         <td> <%= uid%> </td>
		         <td><%= cource%> </td> 
		         <td> <%= timings %>    </td> 
		              </tr>
		    	
		    <%	
			}
 

%>
</table>
<%
}
else{
	%>
	<nav>

<a href="home.jsp"><button id="home">Home</button></a>
<a href="profilepage.jsp">

<%
String student="student";
session.setAttribute("roles2",student);

%>
<button id="logout">Profile</button></a>

<a href="trainerstudentbatch.jsp"><button id="logout">View Batch</button></a>
<a href="loginpage.jsp"><button id="logout">Logout</button></a>

</nav>
	
	<%
	
	Class.forName("com.mysql.cj.jdbc.Driver");
	Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/studentmanagementsystem","root","Anush@8688");

	 PreparedStatement ps1= con.prepareStatement("select * from batch where id in (select batch_id from combination where user_id=?)");
	 ps1.setInt(1, id);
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
		int b_id=rs.getInt("id");
		String cource=rs.getString("cource");
		String timings=rs.getString("timings");
		
		PreparedStatement ps2=con.prepareStatement("select name from user where id in(select user_id from combination where batch_id=? and role=?)");
		ps2.setInt(1, b_id);
		ps2.setString(2, "trainer");
		ResultSet rs2= ps2.executeQuery();
		while(rs2.next()){
			String tname=rs2.getString("name");
		
		
		%>
	 <tr>
	         <td> <%= b_id%> </td>
	         <td><%= cource%> </td> 
	         <td> <%= timings %>    </td> 
	         <td> <%= tname%> </td>  
	              </tr>
	    	
	    <%
		}
	}


	%>
	</table>
	
	<%	
} 
%>



</body>
</html>