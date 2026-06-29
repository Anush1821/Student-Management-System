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

font: bold;
font-size: 15px;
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

<a href="home.jsp"><button id="home">Home</button></a>
<a href="profilepage.jsp">

<%
String student="student";
session.setAttribute("roles2",student);

%>
<button id="logout">Profile</button></a>

<a href="trainerstudentbatch.jsp"><button id="logout">View Batch</button></a>
<a href="loginpage.jsp"><button id="logout">Logout</button></a>

</nav>
<div >

<h2>Helloooooo.....<%= name %></h2>
<p>welcome to J spider Instute</p>

</div>



</body>
</html>