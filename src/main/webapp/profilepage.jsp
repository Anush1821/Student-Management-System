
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
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial, sans-serif;
}

body{
    height:100vh;
    display:flex;
    justify-content:center;
    flex-direction:column;
    align-items:center;
    background: linear-gradient(to right, #74ebd5, #ACB6E5);
}

.container{
height:500px auto;
   margin-top:20px;
    background:white;
    padding:30px;
    width:350px;
    border-radius:15px;
    box-shadow:0 10px 25px rgba(0,0,0,0.2);
}

h1{
    text-align:center;
    margin-bottom:25px;
    color:#333;
}

.input-group{
    margin-bottom:15px;
}

label{
    display:block;
    margin-bottom:5px;
    font-weight:bold;
    color:#555;
}

input{
    width:100%;
    padding:12px;
    border:1px solid #ccc;
    border-radius:8px;
    outline:none;
    transition:0.3s;
}

input:focus{
    border-color:#667eea;
    box-shadow:0 0 8px rgba(102,126,234,0.4);
}
.put,
#delete{
    width:120px;
    height:40px;
    border:none;
    border-radius:8px;
    color:black;
    font-size:16px;
    cursor:pointer;
}

.put{
    background:#667eea;
}

#delete{
    background:#e74c3c;
    margin-left:0;
}

.put:hover{
    background:#5563d6;
    transform:scale(1.03);
}
a{
	text-decoration: none;
}
nav{
height:60px;
margin-top:-55px;
background-color:white;
width: 100vw;
box-shadow: 2px 1px 6px 1px menutext;
display: flex;
align-items: center;

}

.navbutton{
height: 60px;
width:110px;
background-color: white;
border: none;
color: black;
border-bottom: 2px solid transparent;
font: bold;
font-size: 15px;
}


.navbutton:hover{
border-bottom:2px solid blue;
cursor: pointer;
}
.button-group{
    display:flex;
    justify-content:center;
    gap:15px;
    margin-top:20px;
}

</style>
</head>
<body>
<%
String name = (String)session.getAttribute("name");
String email = (String)session.getAttribute("email");
String password = (String)session.getAttribute("password");
long number = (Long)session.getAttribute("number");
String role=(String)session.getAttribute("roles2");

%>


</head>
<body>
<nav>
<%if(role.equals("hr")){
	%>	
<a href="hrhome.jsp"><button class="navbutton" id="home">Home</button></a>	
<a href="profilepage.jsp">
<% 
String hr="hr";

session.setAttribute("roles2",hr);
%>
<button class="navbutton" id="profile">Profile</button></a>
<a href="batchtrainername.jsp"><button class="navbutton"  id="viewallbatches">View All Batchs</button></a>

<a href=viewstudent.jsp ><button class="navbutton" >View Students</button></a>


<% 
}else if(role.equals("student")){
	
%>	
<a href="home.jsp"><button class="navbutton" id="home">Home</button></a>

<a href="profilepage.jsp">

<%
String student="student";
session.setAttribute("roles2",student);

%>
<button class="navbutton" id="home">Profile</button></a>

<a href="trainerstudentbatch.jsp"><button class="navbutton" id="home">View Batch</button></a>

<% 	
}else if(role.equals("trainer")){
%>	
<a href="trainerhome.jsp"><button class="navbutton" id="home">Home</button></a>	
<a href="profilepage.jsp">
<%
String trainer="trainer";
session.setAttribute("roles2",trainer);
%>
<button class="navbutton" id="home">Profile</button></a>
<a href="trainerstudentbatch.jsp"><button class="navbutton" id="home">View Batch</button></a>
<%	
}else if(role.equals("admin")){
%>
	
<a href="adminhome.jsp"><button class="navbutton" id="home">Home</button></a>	
<a href="profilepage.jsp">
<%

String admin="admin";
session.setAttribute("roles2",admin);
%>
<button class="navbutton" id="logout">Profile</button></a>
<a href="curdstudent.jsp"><button class="navbutton">view Students</button></a>
<a href="curdhr.jsp"><button class="navbutton">view Hrs</button></a>
<a href="curdbatch.jsp"><button class="navbutton">view Batches</button></a>
<a href="curdtrainer.jsp"><button class="navbutton">view Trainers</button></a>
	
<%	
}else{
%>	
	<a href="home.jsp"><button class="navbutton" id="home">Home</button></a>
	
<% 	
}
%>







<a href="loginpage.jsp"><button class="navbutton" id="logout">Logout</button></a>

</nav>
	<div class="container">
	
	
	    <h1>Profile</h1>

	    <form action="profilepage.jsp" method="post">

	        <div class="input-group">
	            <label>Name</label>
	            <input type="text" name="name" value="<%=name %>" >
	        </div>
			
			<div class="input-group">
			            <label>Phone Number</label>
			            <input type="text" name="number" value="<%=number%>">
			        </div>

	        <div class="input-group">
	            <label>Email</label>
	            <input type="text" name="email" value="<%=email%>">
	        </div>

	        <div class="input-group">
	            <label>Password</label>
	            <input type="password" name="password" value="<%=password%>">
	        </div>
	       
              <div class="button-group">
                   <button class="put" type="submit">Update</button>
                 </form>

                    <a href="remove">
                   <button type="button" id="delete">Delete</button>
                       </a>
                       </div>	        
         
	</div>



    <%
    
       
        
    String updatedemail = request.getParameter("email");
	 String updatedpassword = request.getParameter("password");
    String updatedname = request.getParameter("name");
   

   	
	 
    if(updatedname != null && updatedemail!=null && updatedpassword!=null){
    	
    	 int id= (Integer)session.getAttribute("id");
    	 long updatednumber = Long.parseLong(request.getParameter("number"));
    	 
    	
    	 
    	    Class.forName("com.mysql.cj.jdbc.Driver");

    	    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/studentmanagementsystem","root","Anush@8688");
    	 

    	    PreparedStatement ps = con.prepareStatement("update user set email=?,password=?,name=? , number=? where id= ? and role=?");
    	    ps.setString(1, updatedemail);
    	    ps.setString(2, updatedpassword);
    	    ps.setString(3, updatedname);
    	    ps.setLong(4, updatednumber);
    	    ps.setInt(5, id);
    	    ps.setString(6,role);
    	    
    	    
    	   int res=ps.executeUpdate();
    	    if(res==1){
    	    	session.setAttribute("name", updatedname);
    	    	session.setAttribute("email", updatedemail);
    	    	session.setAttribute("password", updatedpassword);
    	    	session.setAttribute("number", updatednumber);
    	    	response.sendRedirect("profilepage.jsp");
    	    }
    	
    
         }
    
    
    
    
    
    
    %>


</body>
</html>