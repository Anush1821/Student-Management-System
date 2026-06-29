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
</style>
</head>
<body>
	
<%
String name=(String)session.getAttribute("name");
%>
<nav>
<a href="hrhome.jsp"><button id="home">Home</button></a>
<a href="profilepage.jsp">
<% 
String hr="hr";

session.setAttribute("roles2",hr);
%>
<button id="logout">Profile</button></a>
<a href="batchtrainername.jsp"><button id="logout">View All Batchs</button></a>

<a href=viewstudent.jsp ><button>View Students</button></a>
<a href="loginpage.jsp"><button id="logout">Logout</button></a>
</nav>



<div>

<h2>Hello Trainer...<%= name %></h2>
<p>Welcome to Trainer Page</p>
</div>


</body>
</html>