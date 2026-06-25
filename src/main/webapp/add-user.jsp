<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add User</title>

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
    background:linear-gradient(135deg,#E0F7FA,#B3E5FC,#81D4FA);
    display:flex;
    flex-direction:column;
    align-items:center;
}

/* HEADER */
.header{
    width:90%;
    text-align:center;
    background:white;
    padding:25px;
    border-radius:20px;
    box-shadow:0 10px 25px rgba(0,0,0,0.15);
    margin-top:30px;
}

.header i{
    font-size:60px;
    color:#03A9F4;
}

.header h1{
    color:#0F172A;
}

.header h2{
    color:#475569;
    margin-top:8px;
}

/* FORM CARD */
.form-card{
    margin-top:40px;
    width:400px;
    background:white;
    padding:25px;
    border-radius:15px;
    box-shadow:0 10px 20px rgba(0,0,0,0.1);
}

.form-card h3{
    text-align:center;
    margin-bottom:20px;
    color:#0F172A;
}

table{
    width:100%;
}

td{
    padding:10px;
}

input{
    width:100%;
    padding:10px;
    border:1px solid #ccc;
    border-radius:8px;
}

.btn{
    width:100%;
    padding:10px;
    border:none;
    border-radius:8px;
    font-weight:bold;
    cursor:pointer;
}

.btn-add{
    background:#03A9F4;
    color:white;
}

.btn-add:hover{
    background:#0288D1;
}

.btn-reset{
    background:#E5E7EB;
    margin-top:10px;
}

.btn-reset:hover{
    background:#d1d5db;
}
</style>

</head>

<body>

<!-- HEADER -->
<div class="header">
    <i class="bi bi-person-plus-fill"></i>
    <h1>PST Library Management System</h1>
    <h2>Add User</h2>
</div>

<!-- FORM -->
<div class="form-card">

    <h3>User Details</h3>

    <form action="add-user-controller.jsp" method="post">

        <table>
            <tr>
                <td>Name</td>
                <td><input type="text" name="userName" required></td>
            </tr>

            <tr>
                <td>Email</td>
                <td><input type="email" name="email" required></td>
            </tr>

            <tr>
                <td>Password</td>
                <td><input type="password" name="password" required></td>
            </tr>

            <tr>
                <td colspan="2">
                    <button class="btn btn-add" type="submit">
                        <i class="bi bi-check-circle"></i> Add User
                    </button>
                </td>
            </tr>

            <tr>
                <td colspan="2">
                    <button class="btn btn-reset" type="reset">
                        Clear
                    </button>
                </td>
            </tr>

        </table>

    </form>

</div>

</body>
</html>