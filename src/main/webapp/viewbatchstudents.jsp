<%@page import="javax.swing.text.Document"%>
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
</head>
<style>
*{
padding:0;
margin:0;
box-sizing: border-box;
}
nav{
height:60px;
background-color:white;
width: 100vw;
box-shadow: 2px 1px 6px 1px menutext;
display: flex;
align-items: center;
 
		  padding: 0 20px;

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
			
	
	
	input{
	border: none;
	width: 50px;
	}	
	
		#back{
		 margin-top: 300px;
		 margin-left: 1040px;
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
<body>

<% 
int b_id= Integer.parseInt(request.getParameter("id"));
int u_id= Integer.parseInt(request.getParameter("user_id"));
String Trainer_name=request.getParameter("name");
String cource = request.getParameter("cource");

Class.forName("com.mysql.cj.jdbc.Driver");
Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/studentmanagementsystem","root","Anush@8688");
PreparedStatement ps = con.prepareStatement("select * from user where id in (select user_id from combination where batch_id=? and role=?)");
ps.setInt(1,b_id);
ps.setString(2, "student");
ResultSet rs= ps.executeQuery();
%>
<div align="center">

<h1><%=cource %> Batch - <%=Trainer_name %> </h1>

</div>


<br>
<table align="center" border="1">
  <tr>
  <th>user_id</th>
  <th>Name</th>
  <th>Email</th>
  <th>Password</th>
  <th>Number</th>
   <th>requriment</th>
  <tr> 

<% 	
while(rs.next()){
	 int uid=rs.getInt("id");
		String name=rs.getString("name");
		String email=rs.getString("email");
		String password=rs.getString("password");
		long number=rs.getLong("number");
		%>
		 <tr>
		 <form action="viewbatchstudents.jsp">
		 
		   <td><input type="number" name="id" value="<%= uid%>"  readonly="readonly"> </td>
		         <td><%= name%> </td> 
		         <td> <%= email %>    </td>
		           <td><%= password%> </td> 
		             <td><%= number%> </td> 
		         <td> <button type="button" class="addBtn">Add to Requirement</button></td> 
		 
		 </form>
		    </tr>
		    	
		    <%	
			}
%>

</table>
<a href="batchdetails.jsp?uid=<%= b_id%>&id=<%= u_id%>&name=<%= Trainer_name%>"><button id="back">back</button></a>
<script>
let buttons = document.querySelectorAll(".addBtn");

buttons.forEach(button => {
    button.addEventListener("click", function () {
        this.innerText = "Added";
    });
});
</script>

</body>
</html>