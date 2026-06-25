<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Home</title>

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
}

/* SIDEBAR */
.sidebar{
    top:0;
    left:0;
}
.sidebar{
    width:240px;
    height:100vh;
    position:fixed;
    background:#0F172A;   /* Professional Dark Navy */
    padding-top:20px;
    overflow-y:auto;
}

.sidebar a{
    display:block;
    color:white;
    text-decoration:none;
    padding:14px 20px;
    font-size:14px;
    border-bottom:1px solid rgba(255,255,255,0.08);
    transition:0.3s;
}

.sidebar a.active{
    background:#2563EB;
    color:white;
}
.sidebar a:hover{
    background:#2563EB;  /* Blue hover */
}
.sidebar b{
    color:#93C5FD;
    display:block;
    padding:10px 20px;
    font-size:13px;
    letter-spacing:0.5px;
}
/* MAIN CONTENT */
.main{
    margin-left:240px;
    padding:30px;
}

/* HEADER */
.header{
    text-align:center;
    background:white;
    padding:30px;
    border-radius:20px;
    box-shadow:0 10px 25px rgba(0,0,0,0.15);
    margin-bottom:30px;
}

.header i{
    font-size:70px;
    color:#03A9F4;
}

.header h1{
    color:#0F172A;
    margin-top:10px;
}

.header h2{
    color:#475569;
    margin-top:10px;
}

.section-title{
    color:#0F172A;
    margin-bottom:15px;
    font-size:24px;
}

.card-container{
    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(250px,1fr));
    gap:20px;
    margin-bottom:30px;
}

.card{
    background:white;
    padding:25px;
    border-radius:15px;
    text-align:center;
    box-shadow:0 10px 20px rgba(0,0,0,0.1);
    transition:0.3s;
}

.card:hover{
    transform:translateY(-5px);
}

.card i{
    font-size:45px;
    color:#03A9F4;
    margin-bottom:15px;
}

.card a{
    text-decoration:none;
    color:#0F172A;
    font-weight:600;
    display:block;
}

.logout{
    text-align:center;
    margin-top:20px;
}

.logout a{
    text-decoration:none;
    background:#03A9F4;
    color:white;
    padding:12px 30px;
    border-radius:8px;
    font-weight:bold;
}

.logout a:hover{
    background:#0288D1;
}
</style>

</head>

<body>

<!-- SIDEBAR -->
<div class="sidebar">

    <a href="admin-home.jsp"><i class="bi bi-house-door"></i> Home</a>

    <hr style="border:0.5px solid rgba(255,255,255,0.1);">

    <a href="#"><b>👥 USER MANAGEMENT</b></a>

    <a href="add-user.jsp"><i class="bi bi-person-plus-fill"></i> Add User</a>   
    <a href="update-user-search.jsp"><i class="bi bi-pencil-square"></i> Update User</a>
    <a href="delete-search-user.jsp"><i class="bi bi-trash-fill"></i> Delete User</a>
    <a href="view-all-users.jsp"><i class="bi bi-people-fill"></i> View All Users</a>

    <hr style="border:0.5px solid rgba(255,255,255,0.1);">

    <a href="#"><b>📚 BOOK MANAGEMENT</b></a>

    <a href="add-book.jsp"><i class="bi bi-journal-plus"></i> Add Book</a>
    <a href="update-book.jsp"><i class="bi bi-pencil"></i> Update Book</a>
    <a href="delete-book-controller.jsp"><i class="bi bi-journal-x"></i> Delete Book</a>
    <a href="books-controller.jsp"><i class="bi bi-book-half"></i> View All Books</a>

</div>

<!-- MAIN CONTENT -->
<div class="main">

<div class="header">
    <i class="bi bi-person-workspace"></i>
    <h1>PST Library Management System</h1>
    <h2>Welcome Admin</h2>
</div>

<h3 class="section-title">👥 User Management</h3>

<div class="card-container">

    <div class="card">
        <i class="bi bi-person-plus-fill"></i>
        <a href="add-user.jsp">Add User</a>
    </div>

    <div class="card">
        <i class="bi bi-pencil-square"></i>
        <a href="update-user-search.jsp">Update User</a>
    </div>

    <div class="card">
        <i class="bi bi-trash-fill"></i>
        <a href="delete-search-user.jsp">Delete User</a>
    </div>

    <div class="card">
        <i class="bi bi-people-fill"></i>
        <a href="view-all-users.jsp">View All Users</a>
    </div>

</div>

<h3 class="section-title">📚 Book Management</h3>

<div class="card-container">

    <div class="card">
        <i class="bi bi-book-half"></i>
        <a href="books-controller.jsp">Books Management</a>
    </div>

    <div class="card">
        <i class="bi bi-journal-plus"></i>
        <a href="add-book.jsp">Add Book</a>
    </div>

    <div class="card">
        <i class="bi bi-pencil-fill"></i>
        <a href="update-book.jsp">Update Book</a>
    </div>

    <div class="card">
        <i class="bi bi-journal-x"></i>
        <a href="delete-book-controller.jsp">Delete Book</a>
    </div>

</div>

<div class="logout">
    <a href="logout.jsp">
        <i class="bi bi-box-arrow-right"></i> Logout
    </a>
</div>

</div>

</body>
</html>