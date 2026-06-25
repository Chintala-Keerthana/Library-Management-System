<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add User Result</title>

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
    justify-content:center;
    align-items:center;
}

/* RESULT CARD */
.card{
    background:white;
    padding:30px;
    border-radius:15px;
    box-shadow:0 10px 25px rgba(0,0,0,0.2);
    text-align:center;
    width:400px;
}

.success i{
    font-size:60px;
    color:#22C55E;
}

.error i{
    font-size:60px;
    color:#EF4444;
}

h2{
    margin-top:10px;
    color:#0F172A;
}

p{
    margin-top:10px;
    color:#475569;
}

/* BUTTONS */
a{
    display:inline-block;
    margin-top:15px;
    text-decoration:none;
    padding:10px 20px;
    border-radius:8px;
    font-weight:bold;
}

.btn-home{
    background:#03A9F4;
    color:white;
}

.btn-home:hover{
    background:#0288D1;
}

.btn-back{
    background:#E5E7EB;
    color:#0F172A;
}

.btn-back:hover{
    background:#d1d5db;
}
</style>
</head>

<body>

<%
String name = request.getParameter("userName");
String email = request.getParameter("email");
String password = request.getParameter("password");


String ADD_USER = "insert into lms_user values(lms_user_id_seq.nextval, ?, ?, ?)";

boolean success = false;

try{
    Class.forName("oracle.jdbc.driver.OracleDriver");
    Connection conn = DriverManager.getConnection(
        "jdbc:oracle:thin:@localhost:1521:XE", "lms", "lms");

    PreparedStatement ps = conn.prepareStatement(ADD_USER);
    ps.setString(1, name);
    ps.setString(2, email);
    ps.setString(3, password);

    int i = ps.executeUpdate();

    if(i > 0){
        success = true;
    }

}catch(Exception e){
    success = false;
}
%>

<div class="card">

<% if(success){ %>
    <div class="success">
        <i class="bi bi-check-circle-fill"></i>
        <h2>User Added Successfully</h2>
        <p><%=name%> has been added to system.</p>

        <a class="btn-home" href="admin-home.jsp">
            <i class="bi bi-house"></i> Home
        </a>

        <a class="btn-back" href="add-user.jsp">
            Back
        </a>
    </div>

<% } else { %>

    <div class="error">
        <i class="bi bi-x-circle-fill"></i>
        <h2>Insertion Failed</h2>
        <p>Please try again.</p>

        <a class="btn-home" href="admin-home.jsp">
            Home
        </a>

        <a class="btn-back" href="add-user.jsp">
            Back
        </a>
    </div>

<% } %>

</div>

</body>
</html>