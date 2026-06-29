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
int id = (Integer) session.getAttribute("id");
%>
<nav>
<a href="trainerhome.jsp"><button id="home">Home</button></a>
<a href="profilepage.jsp">
<%
String trainer="trainer";
session.setAttribute("roles2",trainer);
%>
<button id="logout">Profile</button></a>
<a href="loginpage.jsp"><button id="logout">Logout</button></a>
<a href="trainerstudentbatch.jsp"><button id="logout">View Batch</button></a>
</nav>
<div>
<h2>Helloooooo trainer...<%= name %></h2>
<p>Welocme to Trainer Page</p>
</div>



</body>
</html>