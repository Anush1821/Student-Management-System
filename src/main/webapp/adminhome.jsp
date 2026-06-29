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
height:60px;
background-color:white;
width: 100vw;
box-shadow: 2px 1px 6px 1px menutext;
display: flex;
align-items: center;

}


button{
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


button:hover{
border-bottom:2px solid blue;
cursor: pointer;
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