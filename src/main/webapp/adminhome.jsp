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
div{
display: flex;
flex-direction: column;
align-items: center;
margin: 250px auto;
}
body{
    background-image: url("background.jpg");
    background-size: cover;
    background-repeat: no-repeat;
    background-position: center;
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
</style>
</head>
<body>
<% String name = (String)session.getAttribute("name"); %>
<nav>
<a href="adminhome.jsp"><button id="home">Home</button></a>
<a href="profilepage.jsp">
<%

String admin="admin";
session.setAttribute("roles2",admin);
%>
<button id="logout">Profile</button></a>
<a href="curdstudent.jsp"><button>view Students</button></a>
<a href="curdhr.jsp"><button>view Hrs</button></a>
<a href="curdbatch.jsp"><button>view Batches</button></a>
<a href="curdtrainer.jsp"><button>view Trainers</button></a>
<a href="loginpage.jsp"><button id="logout">Logout</button></a>




</nav>
<div>
<h2>hai Admin <%= name %></h2>
<p>Welcome to Admin Page</p>
</div>



</body>
</html>