<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>PST Library Management System</title>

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
    width:500px;
    text-align:center;
    background:white;
    padding:50px;
    border-radius:20px;
    box-shadow:0 15px 35px rgba(0,0,0,0.15);
}

.icon{
    font-size:80px;
    color:#03A9F4;
    margin-bottom:15px;
}

h1{
    color:#0F172A;
    margin-bottom:15px;
    font-size:34px;
}

.subtitle{
    color:#475569;
    margin-bottom:35px;
    font-size:18px;
}

.login-btn{
    display:inline-block;
    text-decoration:none;
    background:#03A9F4;
    color:white;
    padding:14px 40px;
    border-radius:30px;
    font-size:18px;
    font-weight:600;
    transition:0.3s;
    box-shadow:0 8px 20px rgba(3,169,244,0.3);
}

.login-btn:hover{
    background:#0288D1;
    transform:translateY(-3px);
    box-shadow:0 12px 25px rgba(2,136,209,0.4);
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
        <i class="bi bi-book-half"></i>
    </div>

    <h1>PST Library Management System</h1>

    <a href="./login.jsp" class="login-btn">
        <i class="bi bi-box-arrow-in-right"></i> Login
    </a>

    <div class="footer">
        Smart • Secure • Simple
    </div>

</div>

</body>
</html>