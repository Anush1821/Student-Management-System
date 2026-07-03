<!DOCTYPE html>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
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
    flex-direction:column;
    justify-content:center;
    align-items:center;
    background:linear-gradient(135deg,#667eea,#764ba2);
    gap:10px;
}

.container{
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

#form{
    width:450px;
    margin:30px auto;
    background:#f8f9fa;
    padding:30px;
    border-radius:10px;
    box-shadow:0 0 10px rgba(0,0,0,0.1);
}


.role{
    text-align:center;
    margin-bottom:20px;
}

.role label{
    margin-right:15px;
    font-weight:bold;
}

.input-group{
    margin-bottom:20px;
}

.input-group label{
    display:block;
    margin-bottom:5px;
    font-weight:bold;
}

.input-group input{
    width:100%;
    padding:12px;
    border:1px solid #ccc;
    border-radius:8px;
}

.input-group input:focus{
    border-color:#3498db;
    outline:none;
}

button{
    width:100%;
    padding:12px;
    background:#3498db;
    color:white;
    border:none;
    border-radius:8px;
    font-size:16px;
    cursor:pointer;
}

button:hover{
    background:#2980b9;
}

.footer{
    text-align:center;
    margin-top:15px;
}
a{
text-decoration: none;
}
.scroll-bar{
width:300px;
overflow: hidden;
white-space: nowrap;

}

.scroll-bar h5{
color: red;
display: inline-block;
animation:scrollText 5s linear infinite;

}
@keyframes scrollText {
0%{
  transform:translateX(100%);
}
100%{
 transform:translateX(-100%);
}

}
</style>
</head>
<body>
<%
String msg = (String)request.getAttribute("msg");
if(msg!=null)
{

%>

<h2><%=msg %></h2>

<%
}
%>
	<div class="container">
		    <h1>Login</h1>

		    <form action="loginpage.jsp" method="post">

                 <div class="role">
                <label>
                    <input type="radio" name="role" value="admin" >
                    Admin
                </label>

                <label>
                    <input type="radio" name="role" value="student" checked required>
                    Student
                 </label>
                 <label>
                    <input type="radio" name="role" value="hr" >
                    Hr
                 </label>
                 <label>
                    <input type="radio" name="role" value="trainer" ">
                    Trainer
                 </label>
               </div>
		        <div class="input-group">
		            <label>Email</label>
		            <input type="text" name="email" value="anuh@gmail.com">
		        </div>

		        <div class="input-group">
		            <label>Password</label>
		            <input type="password" name="password" value="anush@123s">
		        </div>

		        <button type="submit">Login</button>	
		        <br>
		        <br>
		        <footer>
				<pre>                  if you don't have an account?
                              Go to <a href="Signup.html">Signup</a></pre>
			</footer>

		    </form>
		</div>
		
		
		<%
String email = request.getParameter("email");
String password = request.getParameter("password");
String role= request.getParameter("role"); 

     if(email!=null && password != null &&role!=null){

    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/studentmanagementsystem","root","Anush@8688");
 

    PreparedStatement ps = con.prepareStatement("select * from user where email=?");
    

    ps.setString(1, email);

    ResultSet rs = ps.executeQuery();

    if (rs.next()) {

        String dbPassword = rs.getString("password");
        

        if (password.equals(dbPassword)) {
        	
        	String dbrole=rs.getString("role");
        	
        	if(role.equals("student") && dbrole.equals("student")){
        		String db2role=rs.getString("role");
        		int id=rs.getInt("id");
            	String dbname = rs.getString("name");
                long number = rs.getLong("number");
                
              session.setAttribute("name", dbname);
           	  session.setAttribute("email", email);
           	  session.setAttribute("password",password);
           	  session.setAttribute("number", number);
              session.setAttribute("id", id);
              session.setAttribute("role", db2role);
              response.sendRedirect("home.jsp");
        		
        		
        		
        	}else if(role.equals("admin") && dbrole.equals("admin")){
        		
        		String db2role=rs.getString("role");
        		int id=rs.getInt("id");
            	String dbname = rs.getString("name");
                long number = rs.getLong("number");
                
              session.setAttribute("name", dbname);
           	  session.setAttribute("email", email);
           	  session.setAttribute("password",password);
           	  session.setAttribute("number", number);
              session.setAttribute("id", id);
              session.setAttribute("role", db2role);
        		
        		
        		response.sendRedirect("adminhome.jsp");
        		
        	}else if(role.equals("hr") && dbrole.equals("hr")){
        		
        		String db2role=rs.getString("role");
        		int id=rs.getInt("id");
            	String dbname = rs.getString("name");
                long number = rs.getLong("number");
                
              session.setAttribute("name", dbname);
           	  session.setAttribute("email", email);
           	  session.setAttribute("password",password);
           	  session.setAttribute("number", number);
              session.setAttribute("id", id);
              session.setAttribute("role", db2role);
        		response.sendRedirect("hrhome.jsp");
        		
        	}else if(role.equals("trainer") && dbrole.equals("trainer")){
        		
        		String db2role=rs.getString("role");
        		int id=rs.getInt("id");
            	String dbname = rs.getString("name");
                long number = rs.getLong("number");
                
              session.setAttribute("name", dbname);
           	  session.setAttribute("email", email);
           	  session.setAttribute("password",password);
           	  session.setAttribute("number", number);
              session.setAttribute("id", id);
              session.setAttribute("role", db2role);
        		
        		response.sendRedirect("trainerhome.jsp");
        	}else{
        		%>
                <div class="scroll-bar">
                  <h5>Wrong role, choose correct role</h5>
                </div>
               
               <%
        		
        	}	

        } else {
        	%>
            <div class="scroll-bar">
              <h5>please enter valid password</h5>
            </div>
           
           <%
        
        }

    } else {
         %>
         <div class="scroll-bar">
           <h5>please enter a valid email</h5>
         </div>
        
        <%
    }

    rs.close();
    ps.close();
    con.close();


     }
%>

</body>
</html>