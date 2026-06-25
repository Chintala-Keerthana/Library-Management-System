<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Home</title>

<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Segoe UI',sans-serif;
}

body{
    min-height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:linear-gradient(135deg,#E0F7FA,#B3E5FC,#81D4FA);
}

.container{
    width:550px;
    background:white;
    padding:40px;
    border-radius:20px;
    text-align:center;
    box-shadow:0 15px 35px rgba(0,0,0,0.15);
}

.icon{
    font-size:75px;
    color:#03A9F4;
    margin-bottom:15px;
}

h1{
    color:#0F172A;
    margin-bottom:30px;
    font-size:30px;
}

.menu{
    display:flex;
    flex-direction:column;
    gap:15px;
}

.menu a{
    text-decoration:none;
    background:#03A9F4;
    color:white;
    padding:14px;
    border-radius:10px;
    font-size:17px;
    font-weight:600;
    transition:0.3s;
}

.menu a:hover{
    background:#0288D1;
    transform:translateY(-3px);
}

.footer{
    margin-top:25px;
    color:#64748B;
    font-size:14px;
}
</style>

</head>
<body>

<div class="container">

    <div class="icon">
        <i class="bi bi-person-circle"></i>
    </div>

    <h1>
        Welcome, <%=session.getAttribute("loggedInUserName") %>
    </h1>

    <div class="menu">

        <a href="view-my-prolife.jsp">
            <i class="bi bi-person-vcard-fill"></i>
            View My Profile
        </a>

        <a href="#">
            <i class="bi bi-pencil-square"></i>
            Update My Profile
        </a>

        <a href="logout.jsp">
            <i class="bi bi-box-arrow-right"></i>
            Logout
        </a>

    </div>

    <div class="footer">
        PST Library Management System
    </div>

</div>

</body>
</html>