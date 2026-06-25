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
<title>Delete User</title>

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
.box{
    width:450px;
    background:white;
    padding:25px;
    text-align:center;
    border-radius:15px;
    box-shadow:0 10px 25px rgba(0,0,0,0.2);
}

h2{
    color:#0F172A;
}

h3{
    color:#475569;
    margin-bottom:15px;
}

table{
    width:100%;
}

td{
    padding:8px;
}

label{
    font-weight:500;
    color:#334155;
}

/* BUTTONS */
input[type="submit"]{
    background:#EF4444;
    color:white;
    padding:10px 15px;
    border:none;
    border-radius:8px;
    cursor:pointer;
    font-weight:bold;
}

input[type="submit"]:hover{
    background:#DC2626;
}

input[type="reset"]{
    background:#E5E7EB;
    color:#0F172A;
    padding:10px 15px;
    border:none;
    border-radius:8px;
    cursor:pointer;
    font-weight:bold;
}

a{
    display:inline-block;
    margin-top:15px;
    text-decoration:none;
    background:#03A9F4;
    color:white;
    padding:10px 20px;
    border-radius:8px;
    font-weight:bold;
}

a:hover{
    background:#0288D1;
}

.notfound{
    color:red;
    font-weight:bold;
}
</style>
</head>

<body>

<%
String GET_USER_BY_ID =
"SELECT USER_ID, NAME, EMAIL, PASSWORD FROM LMS_USER WHERE USER_ID = ?";

String uId = request.getParameter("userId");

int lmsUserId = 0;
String userName = "";
String email = "";
String password = "";
boolean found = false;

try {

    if(uId != null && !uId.trim().isEmpty()){

        int userId = Integer.parseInt(uId);

        Class.forName("oracle.jdbc.driver.OracleDriver");

        Connection conn = DriverManager.getConnection(
            "jdbc:oracle:thin:@localhost:1521:XE",
            "lms",
            "lms"
        );

        PreparedStatement ps = conn.prepareStatement(GET_USER_BY_ID);
        ps.setInt(1, userId);

        ResultSet rs = ps.executeQuery();

        if(rs.next()){
            lmsUserId = rs.getInt("USER_ID");
            userName = rs.getString("NAME");
            email = rs.getString("EMAIL");
            password = rs.getString("PASSWORD");
            found = true;
        }

        rs.close();
        ps.close();
        conn.close();
    }

}catch(Exception e){
    out.println("<h3 style='color:red;'>Error: "+e.getMessage()+"</h3>");
}
%>

<div class="box">

    <i class="bi bi-trash-fill" style="font-size:50px;color:#EF4444;"></i>

    <h2>PST Library Management System</h2>
    <h3>Delete User</h3>

    <% if(found){ %>

    <form action="delete-user-controller.jsp" method="post">

        <table>

            <tr>
                <td>User ID</td>
                <td>
                    <label><%=lmsUserId%></label>
                    <input type="hidden" name="userId" value="<%=lmsUserId%>">
                </td>
            </tr>

            <tr>
                <td>Name</td>
                <td><label><%=userName%></label></td>
            </tr>

            <tr>
                <td>Email</td>
                <td><label><%=email%></label></td>
            </tr>

            <tr>
                <td>Password</td>
                <td><label><%=password%></label></td>
            </tr>

            <tr>
                <td colspan="2">
                    <input type="submit" value="Delete User">
                    <input type="reset" value="Clear">
                </td>
            </tr>

        </table>

    </form>

    <% } else { %>

        <div class="notfound">
            User Not Found ❌
        </div>

    <% } %>

    <a href="delete-search-user.jsp">
        <i class="bi bi-arrow-left"></i> Back
    </a>

</div>

</body>
</html>