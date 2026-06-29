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


      <div class="container">
	    <h1>Add Batch</h1>

	    <form action="addbatch.jsp" method="post">
			
			<div class="input-group">
				            <label>Batch ID</label>
				            <input type="number" name="id" value="1">
				        </div>

	        <div class="input-group">
	            <label>Cource</label>
	            <input type="text" name="name" value="java" >
	        </div>
			
			

	        <div class="input-group">
	            <label>Timings</label>
	            <input type="text" name="email" value="anuh@gmail.com">
	        </div>
	        <div class="button-group">
                   <button class="put" type="submit">Add Batch</button>
                 </form>
                 <a href="curdbatch.jsp">
                   <button type="button" id="delete">Back</button>
                       </a>
              </div>
	        
	        <%
	      
	        String cource = request.getParameter("name");
	        String timings = request.getParameter("email");
	        



	        if(cource != null && timings!=null){
	        int id= Integer.parseInt(request.getParameter("id"));

	        String role = request.getParameter("role");
	          Class.forName("com.mysql.cj.jdbc.Driver");
	          Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/studentmanagementsystem?user=root&password=Anush@8688");
	          PreparedStatement ps = con.prepareStatement("insert into batch values(?,?,?)");
	          ps.setInt(1, id);
	          ps.setString(2, cource);
	          ps.setString(3, timings);
	   
	          
	          int res= ps.executeUpdate();
	          if(res==1){
	        	  response.sendRedirect("curdbatch.jsp");
	          }
	        
	        }
	        %>
	       

</body>
</html>