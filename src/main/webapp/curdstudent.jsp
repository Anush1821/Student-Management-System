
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
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial, Helvetica, sans-serif;
}

body{
    background:linear-gradient(135deg,#dfe9f3,#ffffff);
    padding:40px;
}

h2{
    text-align:center;
    color:#2c3e50;
    margin-bottom:20px;
}

form{
    text-align:center;
}

select,
input[type=text],
input[type=number],
input[type=email],
input[type=password]{

    padding:10px;
    border:1px solid #ccc;
    border-radius:6px;
    outline:none;
    transition:.3s;
}

select:focus,
input:focus{
    border-color:#3498db;
    box-shadow:0px 0px 6px rgba(52,152,219,.5);
}

button{

    padding:10px 18px;
    background:#3498db;
    color:white;
    border:none;
    border-radius:6px;
    cursor:pointer;
    transition:.3s;
    font-size:15px;

}

button:hover{
    background:#2980b9;
}

a{
    text-decoration:none;
}

table{

    width:95%;
    margin:auto;
    border-collapse:collapse;
    background:white;
    box-shadow:0px 5px 15px rgba(0,0,0,.15);

}

table th{

    background:#3498db;
    color:white;
    padding:12px;

}

table td{

    padding:10px;
    text-align:center;
    border-bottom:1px solid #ddd;

}

table tr:nth-child(even){

    background:#f8f9fa;

}

table tr:hover{

    background:#eef6ff;

}

td input{

    width:100%;
    border:none;
    background:transparent;
    text-align:center;
    padding:8px;

}

td input:focus{

    border:1px solid #3498db;
    background:white;

}

.action-buttons{

    text-align:center;
    margin:20px 0;

}

.action-buttons a{

    margin:0 10px;

}

.update-btn{

    background:#27ae60;

}

.update-btn:hover{

    background:#219150;

}

.delete-btn{

    background:#e74c3c;

}

.delete-btn:hover{

    background:#c0392b;

}

.search-box{

    width:700px;
    height:200px;
    margin:auto;
    background:white;
    padding:25px;
    border-radius:10px;
    box-shadow:0 5px 15px rgba(0,0,0,.15);
    margin-bottom:30px;

}

</style>
</head>
<body>
<div class="search-box">
<form action = "curdstudent.jsp" method="post">
<h2>Searching a Student</h2>
<select name="trem" >
<option   value="sid" >search Student by Id</option>
<option value="sname">search Student by name</option>
</select>
<input type="text" name="searchterm">

<button>Search</button>

</form>
<div class="action-buttons">
<a href="adduser.jsp">
<%
String student="student";
session.setAttribute("roles",student);

%>
<button>Add A Student</button></a>


<a href="adminhome.jsp"><button>Back</button></a>
</div>

</div>

<%

String updatedemail = request.getParameter("email");
String updatedpassword = request.getParameter("password");
String updatedname = request.getParameter("name");

 String sname =request.getParameter("searchterm");
String type=request.getParameter("trem");

Class.forName("com.mysql.cj.jdbc.Driver");
Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/studentmanagementsystem","root","Anush@8688");

if(type != null && sname != null && !sname.trim().isEmpty()){

     
	if(type.equals("sid")){
		int sid=Integer.parseInt(sname);
		
		
		PreparedStatement ps2=con.prepareStatement("select * from user where id=? and role=?");
		ps2.setInt(1, sid);
		ps2.setString(2, "student");
		ResultSet rs1= ps2.executeQuery();
		
		
		 %>
		 
		 <br>
	      <br>
	<table align="center" border="1">
	        <tr>
	        <th>Student ID</th>
	        <th>Name</th>
	        <th>Email</th>
	        <th>Password</th>
	         <th>Number</th>
	         <th>Update</th>
	         <th>Delete</th>
	         <th>Assign</th>
	        
	        <tr> 
		
	<% 	
	while(rs1.next()){
		int id=rs1.getInt("id");
		String name=rs1.getString("name");
		String email=rs1.getString("email");
		String password=rs1.getString("password");
		long number = rs1.getLong("number");
	%>
	 <tr>
	          <form action="curdstudent.jsp">
	         <td> <input type="number" name="id" value="<%= id%>"> </td>
	         <td><input type="text" name="name" value="<%= name%>"> </td> 
	         <td> <input type="email" name="email" value="<%= email%>">     </td> 
	         <td> <input type="password" name="password" value="<%= password%>"> </td> 
	         <td> <input type="number" name="number" value="<%= number%>">  </td> 
	         <td><button class="update-btn" type="submit">Update</button></td>
	           </form>
	                
	           <td>
	           <form action="admindeleteoperation">
	              <input type="hidden" name="id" value="<%= id%>">
	              <input type="hidden" name="role" value="student">
	            <button class="delete-btn" type="submit">Delete</button>
	              </form>
	             
	             </td>
	              <td>
	           <form action="assignbatch.jsp">
	              <input type="hidden" name="id" value="<%= id%>">
	              <input type="hidden" name="role" value="student">
	             <button type="submit">Assign Batch</button>
	              </form>
	             
	             </td>
          
	              </tr>

	    	
	    <%	

	}

	%>
	</table>
	<% 
		
		
		
		
	}
	else{
	 PreparedStatement ps1= con.prepareStatement("select * from user where name=? and role=?");
	 ps1.setString(1, sname);
	 ps1.setString(2,"student" );
	 
	 ResultSet rs= ps1.executeQuery();
	
	 %>
	 
	 <br>
      <br>
<table align="center" border="1">
        <tr>
        <th>Student ID</th>
        <th>Name</th>
        <th>Email</th>
        <th>Password</th>
         <th>Number</th>
         <th>Update</th>
	         <th>Delete</th>
	         <th>Assign</th>
        <tr> 
	
<% 	
while(rs.next()){
	int id=rs.getInt("id");
	String name=rs.getString("name");
	String email=rs.getString("email");
	String password=rs.getString("password");
	long number = rs.getLong("number");
%>
 <tr>
          <form action="curdstudent.jsp">
         <td> <input type="number" name="id" value="<%= id%>"> </td>
         <td><input type="text" name="name" value="<%= name%>"> </td> 
         <td> <input type="email" name="email" value="<%= email%>">     </td> 
         <td> <input type="password" name="password" value="<%= password%>"> </td> 
         <td> <input type="number" name="number" value="<%= number%>">  </td> 
        <td><button class="update-btn" type="submit">Update</button></td>
           </form>
           <td>
           
           <form action="admindeleteoperation">
	              <input type="hidden" name="id" value="<%= id%>">
	               <input type="hidden" name="role" value="student">
	             <button class="delete-btn" type="submit">Delete</button>
	              </form>
	             </td>
	             
	             
	              <td>
	           <form action="assignbatch.jsp">
	              <input type="hidden" name="id" value="<%= id%>">
	              <input type="hidden" name="role" value="student">
	             <button type="submit">Assign Batch</button>
	              </form>
	             
	             </td>
              </tr>

    	
    <%	

}

%>
</table>
<% 
	}
}




	

else if(updatedname != null && updatedemail!=null && updatedpassword!=null ){
	
	int id = Integer.parseInt(request.getParameter("id"));
	 long updatednumber = Long.parseLong(request.getParameter("number"));
	 
	

	    PreparedStatement ps = con.prepareStatement("update user set email=?,password=?,name=? , number=? where id= ?");
	    ps.setString(1, updatedemail);
	    ps.setString(2, updatedpassword);
	    ps.setString(3, updatedname);
	    ps.setLong(4, updatednumber);
	    ps.setInt(5, id);
	    
	    
	   int res=ps.executeUpdate();
	    if(res==1){
	    	response.sendRedirect("curdstudent.jsp");
	    }
	

   }


else  {
    
    PreparedStatement ps = con.prepareStatement("select * from user where role=?");
    ps.setString(1, "student");
    ResultSet rs = ps.executeQuery();
    
    
    %>
    <br>
      <br>
<table align="center" border="1">
        <tr>
        <th>Student ID</th>
        <th>Name</th>
        <th>Email</th>
        <th>Password</th>
         <th>Number</th>
         <th>Update</th>
	         <th>Delete</th>
	         <th>Assign</th>
        <tr>
    
    
    <% 
    while(rs.next()){
    	int id=rs.getInt("id");
    	String name=rs.getString("name");
    	String email=rs.getString("email");
    	String password=rs.getString("password");
    	long number = rs.getLong("number");
    %>	
         
        
          <tr>
          <form action="curdstudent.jsp">
         <td> <input type="number" name="id" value="<%= id%>"> </td>
         <td><input type="text" name="name" value="<%= name%>"> </td> 
         <td> <input type="email" name="email" value="<%= email%>">     </td> 
         <td> <input type="password" name="password" value="<%= password%>"> </td> 
         <td> <input type="number" name="number" value="<%= number%>">  </td> 
        <td><button class="update-btn" type="submit">Update</button></td>
           </form>
           
           <td>
           <form action="admindeleteoperation">
	              <input type="hidden" name="id" value="<%= id%>">
	               <input type="hidden" name="role" value="student">
	             <button class="delete-btn" type="submit">Delete</button>
	              </form>
           </td>
            <td>
	           <form action="assignbatch.jsp">
	              <input type="hidden" name="id" value="<%= id%>">
	              <input type="hidden" name="role" value="student">
	             <button type="submit">Assign Batch</button>
	              </form>
	             
	             </td>
              </tr>

    	
    <%	
    
    }
}  
    %>
</table>


</body>
</html>