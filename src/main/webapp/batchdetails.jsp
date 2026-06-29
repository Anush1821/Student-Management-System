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

body{
background-color: menu;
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
	 border: none;
	 background-color: white;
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
		#back{
		 margin-top: 300px;
		 margin-left: 1030px;
		  width:100px;
		  position:fixed;
    height:50px;
    border:none;
    border-radius:10px;
    background-color:#1976d2;
    color:white;
    font-size:18px;
    font-weight:bold;
    cursor:pointer;
    transition:0.3s;
    box-shadow:0 4px 10px rgba(0,0,0,0.2);
		}
		#back:hover{
    background-color:#0d47a1;
    transform:translateY(5px);
}	

</style>
</head>
<body>


<%
int id = Integer.parseInt(request.getParameter("id"));
String name = request.getParameter("name");
Class.forName("com.mysql.cj.jdbc.Driver");
Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/studentmanagementsystem","root","Anush@8688");
PreparedStatement ps = con.prepareStatement("select * from batch where id in (select batch_id from combination where user_id=?)");
ps.setInt(1, id);
ResultSet rs= ps.executeQuery();




%>
<div align="center">
<h1><%= name %> Handling Batches</h1>

</div>


 <br>
<table align="center" border="1">
   <tr>
   <th>Batch ID</th>
   <th>Cource</th>
   <th>Timings</th>
   <th>view Student</th>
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
		         <td> <a href="viewbatchstudents.jsp?id=<%= uid%>&user_id=<%= id%>&cource=<%= cource%>&name=<%= name%>"><button>View All Students</button></a> </td> 
		              </tr>
		    	
		    <%	
			}
%>
</table>
	<a href="batchtrainername.jsp"><button id="back">Back</button></a>

</body>
</html>