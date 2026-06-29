<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style type="text/css">

 *{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial, Helvetica, sans-serif;
}

body{
    background:linear-gradient(135deg,#74ebd5,#ACB6E5);
    min-height:100vh;
    padding:30px;
}

/* Back Button */

a button{
    background:#1976d2;
    color:white;
    border:none;
    padding:12px 25px;
    border-radius:8px;
    font-size:16px;
    font-weight:bold;
    cursor:pointer;
    transition:.3s;
    box-shadow:0 5px 12px rgba(0,0,0,.2);
}

a button:hover{
    background:#0d47a1;
    transform:translateY(-2px);
}

/* Table */

table{
    width:85%;
    margin:30px auto;
    border-collapse:collapse;
    background:white;
    border-radius:12px;
    overflow:hidden;
    box-shadow:0 10px 25px rgba(0,0,0,.2);
}

th{
    background:#1976d2;
    color:white;
    padding:15px;
    font-size:18px;
}

td{
    padding:15px;
    text-align:center;
    border-bottom:1px solid #ddd;
}

tr:nth-child(even){
    background:#f5f7fa;
}

tr:hover{
    background:#e3f2fd;
}

/* Inputs */

input[type="number"],
input[type="text"]{
    width:120px;
    padding:8px;
    border:1px solid #ccc;
    border-radius:6px;
    text-align:center;
    background:#fafafa;
    font-size:15px;
}

input[type="hidden"]{
    display:none;
}

/* Assign Button */

.addBtn{
    background:#28a745;
    color:white;
    border:none;
    padding:10px 18px;
    border-radius:6px;
    cursor:pointer;
    font-weight:bold;
    transition:.3s;
}

.addBtn:hover{
    background:#218838;
    transform:scale(1.05);
}

/* Assigned Button */

.addBtn:disabled{
    background:gray;
    cursor:not-allowed;
}

/* Message */

h2{
    text-align:center;
    color:red;
    margin-top:20px;
}

/* Responsive */

@media(max-width:768px){

    table{
        width:98%;
    }

    input[type="number"],
    input[type="text"]{
        width:90px;
        font-size:13px;
    }

    th,td{
        padding:10px;
    }

}
</style>
</head>
<body>
<% 

String idParam = request.getParameter("id");

if (idParam == null) {
    idParam = request.getParameter("student_id");
}

int studentid = Integer.parseInt(idParam);

Class.forName("com.mysql.cj.jdbc.Driver");
Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/studentmanagementsystem","root","Anush@8688");
Statement st = con.createStatement();
ResultSet rs1 =st.executeQuery("select * from batch");

%>
<a href="curdstudent.jsp"><button>Back</button></a>
<br>
 <br>
<table align="center" border="1">
   <tr>
   <th>Batch Id</th>
   <th>cource</th>
   <th>Timings</th>
   <th>Assign</th>
   
   <tr> 

<% 	
while(rs1.next()){
int batch_id=rs1.getInt("id");
String cource=rs1.getString("cource");
String timings=rs1.getString("timings");
%>
<tr>
     <form action="assignbatch.jsp">
    <td>
    <%= batch_id %>
    <input type="hidden" name="batch_id" value="<%= batch_id %>">
</td>
    <td><%= cource %></td>
    <td><%= timings %></td>
    
    <input type="hidden" name="student_id" value="<%= studentid %>">
    
    <%
    PreparedStatement st1 = con.prepareStatement("select * from combination where user_id=? and batch_id=?");
    st1.setInt(1, studentid);
    st1.setInt(2, batch_id);
    ResultSet rs = st1.executeQuery();
    if(rs.next()){
    	%>
    	<td>
    <button type="submit" class="addBtn" disabled>Assigned</button>
</td>
    		
    	<%	
    	}else{
    %>
<td>
    <button type="submit" class="addBtn">Assign</button>
</td>
    <% 
    	}
    %>
     
     
     
      </form>
 </tr>
 	
    <%	

}

%>
</table>
<%
String studentParam = request.getParameter("student_id");
String batchParam = request.getParameter("batch_id");

if(studentParam != null && batchParam != null){

    int student_id = Integer.parseInt(studentParam);
    int batch_id = Integer.parseInt(batchParam);

    
    PreparedStatement st1 = con.prepareStatement("select * from combination where user_id=? and batch_id=?");
    st1.setInt(1, student_id);
    st1.setInt(2, batch_id);
    ResultSet rs = st1.executeQuery();
    if(rs.next()){
    	
    		out.println("<h2> all ready aigned</h2>");
    		
    		
    	}else{
    		PreparedStatement ps = con.prepareStatement(
    		        "insert into combination(user_id , batch_id, role) values(?,?,?)"
    		    );

    		    ps.setInt(1, student_id);
    		    ps.setInt(2, batch_id);
    		    ps.setString(3, "student");

    	    int res = ps.executeUpdate();
    	   
    	    if(res == 1){
    	    	 response.sendRedirect("assignbatch.jsp?id=" + student_id);
    	       
    	    }
    		
    	}
    	
    		
    }
    
    
%>


</body>
</html>