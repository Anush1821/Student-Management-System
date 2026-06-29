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
    align-items:center;
    background:linear-gradient(135deg,#667eea,#764ba2);
}

.container{
	height: 500px auto;
    background:white;
    padding:20px;
    width:400px;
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
    color:white;
    font-size:16px;
    cursor:pointer;
}

.put{
    background:#667eea;
}

.put:hover{
    background:#5563d6;
    transform:scale(1.03);
}
a{
	text-decoration: none;
}
.button-group{
    display:flex;
    justify-content:center;
    gap:15px;
    margin-top:20px;
}
#delete{
    background:#e74c3c;
    margin-left:0;
}
</style>

</head>
<body>

<% 
String roles = (String)session.getAttribute("roles");
%>

      <div class="container">
	    <h1>Add <%=roles %></h1>

	    <form action="adduser.jsp" method="post">
			
			<div class="input-group">
				            <label>StudentId</label>
				            <input type="number" name="id" value="1">
				        </div>

	        <div class="input-group">
	            <label>Name</label>
	            <input type="text" name="name" value="Anush" >
	        </div>
			
			<div class="input-group">
			            <label>Phone Number</label>
			            <input type="text" name="number" value="8688993451">
			        </div>

	        <div class="input-group">
	            <label>Email</label>
	            <input type="text" name="email" value="anuh@gmail.com">
	        </div>

	        <div class="input-group">
	            <label>Password</label>
	            <input type="password" name="password" value="anush@123s">
	        </div>
	        <% if(roles.equals("hr")){
	        	%>
	        	<input type="hidden" name="role" value="hr">
	        	<div class="button-group">
                   <button class="put" type="submit">Add Hr</button>
                 </form>

                    <a href="curdhr.jsp">
                   <button type="button" id="delete">Back</button>
                       </a>
                       </div>
	        	<% 
	        	}else if(roles.equals("trainer")){
	        	%>	
	        		<input type="hidden" name="role" value="trainer">
	        		<div class="button-group">
                   <button class="put" type="submit">Add Trainer</button>
                 </form>

                    <a href="curdtrainer.jsp">
                   <button type="button" id="delete">Back</button>
                       </a>
                       </div>
	        	<% 	
	        	}else if(roles.equals("student")){
	        	
	        	%>
			<input type="hidden" name="role" value="student">
			<div class="button-group">
                   <button class="put" type="submit">Add Student</button>
                 </form>

                    <a href="curdstudent.jsp">
                   <button type="button" id="delete">Back</button>
                       </a>
                       </div>
			<%
	        	}else{
			%>
			
			<input type="hidden" name="role" value="admin">
			<div class="button-group">
                   <button class="put" type="submit">Add Admin</button>
                 </form>

                    <a href="adminhome.jsp">
                   <button type="button" id="delete">Back</button>
                       </a>
                       </div>
			
			<%
			} 
			%>
	         
	    
	</div>
     
<% 

String name = request.getParameter("name");
String email = request.getParameter("email");
String password = request.getParameter("password");



if(name != null && email!=null && password!=null){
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
  if(res==1 && role.equals("hr")){
	  
	 response.sendRedirect("curdhr.jsp");
	 
  }else if(res==1 && role.equals("student")){
	  response.sendRedirect("curdstudent.jsp");
	  
	  
  }else if(res==1 && role.equals("trainer")){
	  
	  response.sendRedirect("curdtrainer.jsp");
  }else if(res==1 && role.equals("admin")){
	  
	  response.sendRedirect("adminhome.jsp");
  }
  
  
  else{
	 out.println("<h6>Enter Data properly</h6>");
  }
  
  ps.close();
  con.close();

}
	%>

</body>
</html>