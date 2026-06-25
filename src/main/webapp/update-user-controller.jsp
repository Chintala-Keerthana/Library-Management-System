<%@page import="java.sql.Connection"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Result</title>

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

/* CARD */
.card{
    background:white;
    padding:30px;
    border-radius:15px;
    box-shadow:0 10px 25px rgba(0,0,0,0.2);
    text-align:center;
    width:420px;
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
    margin-top:8px;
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
String uId = request.getParameter("userId");
int userId = Integer.parseInt(uId);

String userName = request.getParameter("userName");
String email = request.getParameter("email");
String password = request.getParameter("password");

String UPDATE_USER ="update lms_user set name=?, email=?, password=? where user_id=?";

boolean success = false;

try{
    Class.forName("oracle.jdbc.driver.OracleDriver");
    Connection conn = DriverManager.getConnection(
        "jdbc:oracle:thin:@localhost:1521:XE", "lms", "lms");

    PreparedStatement ps = conn.prepareStatement(UPDATE_USER);
    ps.setString(1, userName);
    ps.setString(2, email);
    ps.setString(3, password);
    ps.setInt(4, userId);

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
        <h2>User Updated Successfully</h2>
        <p>User ID <%=userId%> updated.</p>

        <a class="btn-home" href="admin-home.jsp">
            <i class="bi bi-house"></i> Home
        </a>

        <a class="btn-back" href="update-user-search.jsp">
            Back
        </a>
    </div>

<% } else { %>

    <div class="error">
        <i class="bi bi-x-circle-fill"></i>
        <h2>Update Failed</h2>
        <p>Please try again.</p>

        <a class="btn-home" href="admin-home.jsp">
            Home
        </a>

        <a class="btn-back" href="update-user-search.jsp">
            Back
        </a>
    </div>

<% } %>

</div>

</body>
</html>