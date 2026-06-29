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
height:60px;
background-color:white;
width: 100vw;
box-shadow: 2px 1px 6px 1px menutext;
display: flex;
align-items: center;

}


.but{
height: 62px;
width:110px;
background-color: white;
border: none;
color: black;
border-bottom: 2px solid transparent;
}

body{
background-color: menu;
}


.but:hover{
border-bottom:2px solid blue;
cursor: pointer;
}



.trainer-container{
    display:flex;
    flex-wrap:wrap;
    justify-content:center;
    gap:20px;
    margin-top:40px;
}

.trainer-card{
    display:flex;
}

.trainer-btn{
    width:180px;
    height:70px;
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

.trainer-btn:hover{
    background-color:#0d47a1;
    transform:translateY(5px);
}
</style>
</head>

<body>


<nav>
<a href="hrhome.jsp"><button  class="but" id="home">Home</button></a>
<a href="profilepage.jsp">
<% 
String hr="hr";

session.setAttribute("roles2",hr);
%>
<button class="but" id="logout">Profile</button></a>
<a href="batchtrainername.jsp"><button  class="but" id="logout">View All Batchs</button></a>

<a href=viewstudent.jsp ><button class="but">View Students</button></a>
<a href="loginpage.jsp"><button   class="but" id="logout">Logout</button></a>
</nav>
<div class="trainer-container">
<%

Class.forName("com.mysql.cj.jdbc.Driver");
Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/studentmanagementsystem","root","Anush@8688");

 PreparedStatement ps1= con.prepareStatement("select * from user where id in (select user_id from combination where role=?)");
 ps1.setString(1, "trainer");
 ResultSet rs=ps1.executeQuery();
while(rs.next()){
	int trainer_id=rs.getInt("id");	
	String name = rs.getString("name");
	%>
	 <div class="trainer-card">
	<a href="batchdetails.jsp?id=<%=trainer_id%>&name=<%= name%>">
	
     
	  <button class="trainer-btn"><%=name %> Batch</button>
	  
	  
	  </a>
	  
     </div>
	
	<% 
	
	
}

%>
</div>


</body>
</html>