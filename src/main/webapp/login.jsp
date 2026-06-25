<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login</title>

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
    background:#fff;
    padding:40px;
    border-radius:20px;
    box-shadow:0 15px 35px rgba(0,0,0,0.15);
}

.header{
    text-align:center;
    margin-bottom:30px;
}

.header i{
    font-size:70px;
    color:#03A9F4;
}

.header h1{
    margin-top:10px;
    color:#0F172A;
    font-size:30px;
}

.header h3{
    margin-top:10px;
    color:#475569;
}

table{
    width:100%;
}

td{
    padding:10px;
}

label{
    font-weight:600;
    color:#334155;
}

input[type="text"],
input[type="password"],
select{
    width:100%;
    padding:12px;
    border:1px solid #cbd5e1;
    border-radius:8px;
    font-size:15px;
    outline:none;
}

input[type="text"]:focus,
input[type="password"]:focus,
select:focus{
    border-color:#03A9F4;
}

.btn{
    width:100%;
    padding:12px;
    border:none;
    border-radius:8px;
    font-size:16px;
    cursor:pointer;
    transition:0.3s;
}

.login-btn{
    background:#03A9F4;
    color:white;
}

.login-btn:hover{
    background:#0288D1;
}

.clear-btn{
    background:#e2e8f0;
    color:#334155;
}

.clear-btn:hover{
    background:#cbd5e1;
}

.footer{
    text-align:center;
    margin-top:20px;
    color:#64748B;
    font-size:14px;
}
</style>

</head>
<body>

<div class="container">

    <div class="header">
        <i class="bi bi-book-half"></i>
        <h1>PST Library Management System</h1>
        <h3>Login</h3>
    </div>

    <form action="login-controller.jsp">

        <table>

            <tr>
                <td><label><i class="bi bi-envelope-fill"></i> Email</label></td>
                <td><input type="text" name="email" placeholder="Enter Email"></td>
            </tr>

            <tr>
                <td><label><i class="bi bi-lock-fill"></i> Password</label></td>
                <td><input type="password" name="password" placeholder="Enter Password"></td>
            </tr>

            <tr>
                <td><label><i class="bi bi-person-badge-fill"></i> Login As</label></td>
                <td>
                    <select name="role">
                        <option value="">--- Select Role ---</option>
                        <option value="admin">ADMIN</option>
                        <option value="user">USER</option>
                    </select>
                </td>
            </tr>

            <tr>
                <td>
                    <input type="submit" value="Login" class="btn login-btn">
                </td>
                <td>
                    <input type="reset" value="Clear" class="btn clear-btn">
                </td>
            </tr>

        </table>

    </form>

    <div class="footer">
        Smart • Secure • Simple
    </div>

</div>

</body>
</html>