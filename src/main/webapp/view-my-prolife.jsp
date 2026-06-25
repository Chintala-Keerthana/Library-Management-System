<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View My Profile</title>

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
    width:600px;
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
    font-size:75px;
    color:#03A9F4;
}

.header h1{
    margin-top:10px;
    color:#0F172A;
}

table{
    width:100%;
    border-collapse:collapse;
}

td{
    padding:15px;
    border-bottom:1px solid #e2e8f0;
}

.label{
    font-weight:bold;
    color:#334155;
    width:40%;
}

.value{
    color:#0F172A;
}

.back-btn{
    display:block;
    width:200px;
    margin:25px auto 0;
    text-align:center;
    text-decoration:none;
    background:#03A9F4;
    color:white;
    padding:12px;
    border-radius:8px;
    font-weight:600;
    transition:0.3s;
}

.back-btn:hover{
    background:#0288D1;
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

<%
String GET_USER_BY_ID = "select * from lms_user where user_id = ?";

Object userObj = session.getAttribute("loggedInUserId");

if(userObj == null){
    response.sendRedirect("login.jsp");
    return;
}

int userId = Integer.parseInt(userObj.toString());

try{
    Class.forName("oracle.jdbc.driver.OracleDriver");

    Connection conn = DriverManager.getConnection(
            "jdbc:oracle:thin:@localhost:1521:XE",
            "lms",
            "lms");

    PreparedStatement ps = conn.prepareStatement(GET_USER_BY_ID);

    ps.setInt(1, userId);

    ResultSet rs = ps.executeQuery();

   
    	if(rs.next()){

    	   
%>

<div class="container">

    <div class="header">
        <i class="bi bi-person-vcard-fill"></i>
        <h1>My Profile</h1>
    </div>

    <table>
        <tr>
            <td class="label"><i class="bi bi-hash"></i> User ID</td>
            <td class="value"><%=rs.getInt(1)%></td>
        </tr>

        <tr>
            <td class="label"><i class="bi bi-person-fill"></i> User Name</td>
            <td class="value"><%=rs.getString(2)%></td>
        </tr>

        <tr>
            <td class="label"><i class="bi bi-envelope-fill"></i> Email</td>
            <td class="value"><%=rs.getString(3)%></td>
        </tr>

        <tr>
            <td class="label"><i class="bi bi-lock-fill"></i> Password</td>
            <td class="value"><%=rs.getString(4)%></td>
        </tr>
    </table>

    <a href="user-home.jsp" class="back-btn">
        <i class="bi bi-arrow-left-circle-fill"></i> Back
    </a>

    <div class="footer">
        PST Library Management System
    </div>

</div>

<%
    	}
    	else{
%>

    	<h2>User Not Found</h2>

<%
    	}
    
}catch(Exception e){
    e.printStackTrace();
}
%>

</body>
</html>