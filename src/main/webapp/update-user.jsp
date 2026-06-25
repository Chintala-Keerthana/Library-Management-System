<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.DriverManager"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update User</title>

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
.card{
    margin-top:40px;
    width:450px;
    background:white;
    padding:25px;
    border-radius:15px;
    box-shadow:0 10px 20px rgba(0,0,0,0.1);
}

.card h3{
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

/* BUTTONS */
.btn{
    width:100%;
    padding:10px;
    border:none;
    border-radius:8px;
    font-weight:bold;
    cursor:pointer;
}

.btn-update{
    background:#03A9F4;
    color:white;
}

.btn-update:hover{
    background:#0288D1;
}

.btn-reset{
    background:#E5E7EB;
    margin-top:10px;
}
</style>
</head>

<body>

<!-- HEADER -->
<div class="header">
    <i class="bi bi-pencil-square"></i>
    <h1>PST Library Management System</h1>
    <h2>Update User</h2>
</div>

<%
String GET_USER_BY_ID = "select * from lms_user where user_id = ?";

String uId = request.getParameter("userId");
int userId = Integer.parseInt(uId);

int lmsUserId = 0;
String userName = "";
String email = "";
String password = "";

try{
    Class.forName("oracle.jdbc.driver.OracleDriver");
    Connection conn = DriverManager.getConnection(
        "jdbc:oracle:thin:@localhost:1521:XE", "lms", "lms");

    PreparedStatement ps = conn.prepareStatement(GET_USER_BY_ID);
    ps.setInt(1, userId);

    ResultSet rs = ps.executeQuery();

    if(rs.next()){
        lmsUserId = rs.getInt(1);
        userName = rs.getString(2);
        email = rs.getString(3);
        password = rs.getString(4);
    }

}catch(Exception e){
    e.printStackTrace();
}
%>

<!-- FORM -->
<div class="card">

    <h3>Edit User Details</h3>

    <form action="update-user-controller.jsp">

        <table>

            <tr>
                <td>User ID</td>
                <td>
                    <input type="text" value="<%=lmsUserId%>" disabled>
                    <input type="hidden" name="userId" value="<%=lmsUserId%>">
                </td>
            </tr>

            <tr>
                <td>Name</td>
                <td><input type="text" name="userName" value="<%=userName%>"></td>
            </tr>

            <tr>
                <td>Email</td>
                <td><input type="email" name="email" value="<%=email%>"></td>
            </tr>

            <tr>
                <td>Password</td>
                <td><input type="text" name="password" value="<%=password%>"></td>
            </tr>

            <tr>
                <td colspan="2">
                    <button class="btn btn-update" type="submit">
                        <i class="bi bi-check-circle"></i> Update User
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