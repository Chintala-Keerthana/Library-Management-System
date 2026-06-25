<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Date"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Book</title>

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
    background:linear-gradient(135deg,#c9e8f4,#7ec8ee);
    padding:35px;
}

.hero-card{
    width:90%;
    margin:0 auto 40px auto;
    background:white;
    border-radius:25px;
    padding:40px;
    text-align:center;
    box-shadow:0 8px 20px rgba(0,0,0,0.08);
}

.hero-icon{
    font-size:65px;
    color:#1da1f2;
    margin-bottom:15px;
}

.hero-card h1{
    color:#0f172a;
    margin-bottom:10px;
    font-size:28px;
}

.hero-card h2{
    color:#475569;
    font-size:22px;
}

.form-card{
    width:500px;
    margin:auto;
    background:white;
    border-radius:20px;
    padding:35px;
    box-shadow:0 8px 20px rgba(0,0,0,0.08);
}

.form-card h3{
    text-align:center;
    margin-bottom:25px;
    color:#0f172a;
    font-size:20px;
}

table{
    width:100%;
}

td{
    padding:12px 8px;
}

label{
    color:#1e293b;
    font-size:18px;
}

input[type="text"],
input[type="number"]{
    width:100%;
    padding:12px;
    border:1px solid #d1d5db;
    border-radius:10px;
    font-size:15px;
}

input[type="text"]:focus,
input[type="number"]:focus{
    outline:none;
    border-color:#1da1f2;
}

.btn-primary{
    width:100%;
    padding:12px;
    border:none;
    border-radius:10px;
    background:#1da1f2;
    color:white;
    font-size:17px;
    font-weight:bold;
    cursor:pointer;
}

.btn-primary:hover{
    background:#0284c7;
}

.btn-secondary{
    width:100%;
    padding:12px;
    border:none;
    border-radius:10px;
    background:#d1d5db;
    color:black;
    font-size:17px;
    font-weight:bold;
    cursor:pointer;
}

.btn-secondary:hover{
    background:#bfc5cc;
}

.book-id{
    font-weight:bold;
    color:#1da1f2;
}
</style>

</head>
<body>

<%
String val = request.getParameter("bookId");
int bookId = Integer.parseInt(val);

String GET_BOOK_BY_ID = "select * from book where book_id=?";

int existingBookId = 0;
String existingBookName = "";
String existingAuthorName = "";
int existingAvailability = 0;
Date existingCreatedDate = null;

try{
    Class.forName("oracle.jdbc.driver.OracleDriver");

    Connection conn = DriverManager.getConnection(
            "jdbc:oracle:thin:@localhost:1521:XE",
            "lms",
            "lms");

    PreparedStatement ps = conn.prepareStatement(GET_BOOK_BY_ID);
    ps.setInt(1, bookId);

    ResultSet rs = ps.executeQuery();

    if(rs.next()){
        existingBookId = rs.getInt(1);
        existingBookName = rs.getString(2);
        existingAuthorName = rs.getString(3);
        existingAvailability = rs.getInt(4);
        existingCreatedDate = rs.getDate(5);
    }

}catch(Exception e){
    e.printStackTrace();
}
%>

<div class="hero-card">
    <i class="bi bi-pencil-square hero-icon"></i>

    <h1>PST Library Management System</h1>

    <h2>Update Book</h2>
</div>

<div class="form-card">

    <h3>Book Details</h3>

    <form action="update-book-controller.jsp" method="post">

        <input type="hidden" name="bookId" value="<%=existingBookId%>">

        <table>

            <tr>
                <td><label>Book ID</label></td>
                <td class="book-id"><%=existingBookId%></td>
            </tr>

            <tr>
                <td><label>Book Name</label></td>
                <td>
                    <input type="text"
                           name="bookName"
                           value="<%=existingBookName%>"
                           required>
                </td>
            </tr>

            <tr>
                <td><label>Author Name</label></td>
                <td>
                    <input type="text"
                           name="authorName"
                           value="<%=existingAuthorName%>"
                           required>
                </td>
            </tr>

            <tr>
                <td><label>Stock</label></td>
                <td>
                    <input type="number"
                           name="availability"
                           value="<%=existingAvailability%>"
                           required>
                </td>
            </tr>

            <tr>
                <td><label>Created Date</label></td>
                <td><%=existingCreatedDate%></td>
            </tr>

            <tr>
                <td colspan="2">
                    <input type="submit"
                           value="⟳ Update Book"
                           class="btn-primary">
                </td>
            </tr>

            <tr>
                <td colspan="2">
                    <input type="reset"
                           value="Clear"
                           class="btn-secondary">
                </td>
            </tr>

        </table>

    </form>

</div>

</body>
</html>