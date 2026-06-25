<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Delete User Search</title>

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
    color:#EF4444;
}

.header h1{
    color:#0F172A;
}

.header h2{
    color:#475569;
    margin-top:8px;
}

/* CARD */
.card{
    margin-top:40px;
    width:380px;
    background:white;
    padding:25px;
    border-radius:15px;
    box-shadow:0 10px 20px rgba(0,0,0,0.1);
    text-align:center;
}

label{
    display:block;
    text-align:left;
    margin-bottom:8px;
    color:#334155;
    font-weight:500;
}

input{
    width:100%;
    padding:10px;
    border:1px solid #ccc;
    border-radius:8px;
    margin-bottom:15px;
}

/* BUTTON */
.btn{
    width:100%;
    padding:10px;
    border:none;
    border-radius:8px;
    font-weight:bold;
    cursor:pointer;
    background:#EF4444;
    color:white;
}

.btn:hover{
    background:#DC2626;
}

.card h3{
    margin-bottom:20px;
    color:#0F172A;
}
</style>
</head>

<body>

<!-- HEADER -->
<div class="header">
    <i class="bi bi-trash-fill"></i>
    <h1>PST Library Management System</h1>
    <h2>Delete User</h2>
</div>

<!-- CARD -->
<div class="card">

    <h3>Search User ID</h3>

    <form action="delete-user.jsp">

        <label>User ID</label>
        <input type="text" name="userId" placeholder="Enter user id" required/>

        <button class="btn" type="submit">
            <i class="bi bi-search"></i> Search
        </button>

    </form>

</div>

</body>
</html>