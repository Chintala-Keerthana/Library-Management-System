<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View All Users</title>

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
    padding:30px;
}

.container{
    width:95%;
    max-width:1200px;
    margin:auto;
    background:white;
    padding:30px;
    border-radius:20px;
    box-shadow:0 10px 25px rgba(0,0,0,0.15);
}

h1{
    text-align:center;
    color:#0F172A;
    margin-bottom:10px;
}

h2{
    text-align:center;
    color:#475569;
    margin-bottom:25px;
}

table{
    width:100%;
    border-collapse:collapse;
    border-radius:12px;
    overflow:hidden;
}

th{
    background:#03A9F4;
    color:white;
    padding:14px;
    text-align:center;
}

td{
    padding:12px;
    text-align:center;
    border-bottom:1px solid #e5e7eb;
}

tr:nth-child(even){
    background:#f8fafc;
}

tr:hover{
    background:#e0f2fe;
    transition:0.3s;
}

.no-records{
    text-align:center;
    color:#EF4444;
    font-size:18px;
    font-weight:bold;
    margin-top:20px;
}

.footer{
    text-align:center;
    margin-top:20px;
    color:#64748B;
    font-size:14px;
}

.backlink{
    text-align:center;
    margin-top:25px;
}

.backlink a{
    text-decoration:none;
    background:#03A9F4;
    color:white;
    padding:10px 25px;
    border-radius:8px;
    font-weight:bold;
    display:inline-block;
}

.backlink a:hover{
    background:#0288D1;
}
</style>

</head>

<body>

<div class="container">

    <h1>
        <i class="bi bi-book-half"></i>
        PST Library Management System
    </h1>

    <h2>
        <i class="bi bi-people-fill"></i>
        Registered Users
    </h2>

<%
String GET_ALL_USERS = "SELECT * FROM LMS_USER";

try{
    Class.forName("oracle.jdbc.driver.OracleDriver");

    Connection conn = DriverManager.getConnection(
            "jdbc:oracle:thin:@localhost:1521:XE",
            "lms",
            "lms");

    PreparedStatement ps = conn.prepareStatement(GET_ALL_USERS);

    ResultSet rs = ps.executeQuery();

    boolean hasRecords = false;
%>

<table>
    <tr>
        <th>User ID</th>
        <th>User Name</th>
        <th>Email</th>
        <th>Password</th>
    </tr>

<%
while(rs.next()){
    hasRecords = true;
%>

    <tr>
        <td><%= rs.getInt(1) %></td>
        <td><%= rs.getString(2) %></td>
        <td><%= rs.getString(3) %></td>
        <td><%= rs.getString(4) %></td>
    </tr>

<%
}
%>

</table>

<%
if(!hasRecords){
%>

    <div class="no-records">
        No Users Found!
    </div>

<%
}

rs.close();
ps.close();
conn.close();

}catch(Exception e){
%>

    <h3 style="color:red;text-align:center;">
        Error : <%= e.getMessage() %>
    </h3>

<%
}
%>

    <div class="footer">
        © 2026 PST Library Management System
    </div>

    <div class="backlink">
        <a href="admin-home.jsp">
            <i class="bi bi-arrow-left"></i> Back
        </a>
    </div>

</div>

</body>
</html>