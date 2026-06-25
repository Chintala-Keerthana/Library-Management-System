<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.PreparedStatement"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Books Controller</title>

<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">

</head>
<style>
body{
    min-height:100vh;
    background:linear-gradient(135deg,#E0F7FA,#B3E5FC,#81D4FA);
    padding:30px;
    font-family:'Segoe UI',sans-serif;
}

.container{
    width:95%;
    max-width:1300px;
    margin:auto;
}

.header{
    text-align:center;
    background:white;
    padding:25px;
    border-radius:20px;
    box-shadow:0 10px 25px rgba(0,0,0,0.15);
    margin-bottom:25px;
}

.header h1{
    color:#0F172A;
}

.header h2{
    color:#475569;
    margin-top:8px;
}

.table-container{
    background:white;
    padding:25px;
    border-radius:20px;
    box-shadow:0 10px 25px rgba(0,0,0,0.15);
}

table{
    width:100%;
    border-collapse:collapse;
}

th,td{
    padding:12px;
    text-align:center;
    border-bottom:1px solid #ddd;
}

tr:nth-child(even){
    background:#f8fafc;
}

tr:hover{
    background:#e0f2fe;
}

.top-bar{
    text-align:right;
    margin-bottom:20px;
}

.add-new-button{
    text-decoration:none;
    color:white;
    padding:10px 20px;
    border-radius:8px;
    font-weight:bold;
    display:inline-block;
}

.action-btn{
    text-decoration:none;
    font-size:18px;
    margin:0 5px;
}

.view{
    color:#0d6efd;
}

.edit{
    color:#198754;
}

.delete{
    color:#dc3545;
}

th{
    background:#03A9F4;
    color:white;
}

.add-new-button{
    background:#03A9F4;
}

.add-new-button:hover{
    background:#0288D1;
}
</style>

<body>

<div class="container">

    <div class="header">
        <i class="bi bi-book-half" style="font-size:60px;color:#03A9F4;"></i>
        <h1>PST Library Management System</h1>
        <h2>Books Management</h2>
    </div>

    <%
        String message = request.getParameter("msg") == null ? "" : request.getParameter("msg");
        String color = request.getParameter("color") == null ? "" : request.getParameter("color");
    %>

    <div style="text-align:center;margin-bottom:20px;">
       <h3 style="color:<%=color%>"><%=message%></h3>
    </div>

    <div class="top-bar">
        <a href="add-book.jsp" class="add-new-button">
            <i class="bi bi-plus-circle-fill"></i>
            Add New Book
        </a>
    </div>

    <div class="table-container">
<%
String GET_ALL_BOOKS = "SELECT * FROM BOOK";

try {
	Class.forName("oracle.jdbc.driver.OracleDriver");

	Connection conn = DriverManager.getConnection(
			"jdbc:oracle:thin:@localhost:1521:XE",
			"lms",
			"lms");

	PreparedStatement ps = conn.prepareStatement(GET_ALL_BOOKS);
	ResultSet rs = ps.executeQuery();
%>

<table>
	<tr>
		<th>BOOK_ID</th>
		<th>BOOK_NAME</th>
		<th>AUTHOR</th>
		<th>AVAILABILITY</th>
		<th>DATE</th>
		<th>ACTIONS</th>
	</tr>

	<%
	while(rs.next()){
	%>

	<tr>
		<td><%= rs.getInt(1) %></td>
		<td><%= rs.getString(2) %></td>
		<td><%= rs.getString(3) %></td>
		<td><%= rs.getInt(4) %></td>
		<td><%= rs.getDate(5) %></td>

		<td>
			<a href="#" class="action-btn view" title="View">
				<i class="bi bi-eye-fill"></i>
			</a>

			<a href="update-book.jsp?bookId=<%= rs.getInt(1) %>" class="action-btn edit" title="Edit">
				<i class="bi bi-pencil-square"></i>
			</a>

			<a href="delete-book-controller.jsp?bookId=<%= rs.getInt(1) %>" class="action-btn delete" title="Delete">
				<i class="bi bi-trash3-fill"></i>
			</a>
		</td>
	</tr>

	<%
	}
	rs.close();
	ps.close();
	conn.close();

} catch(Exception e) {
	e.printStackTrace();
}
%>

</table>

</div>  <!-- table-container close -->

<div style="text-align:center;margin-top:20px;">
    <a href="admin-home.jsp"
       style="text-decoration:none;
              background:#03A9F4;
              color:white;
              padding:10px 25px;
              border-radius:8px;
              font-weight:bold;">
        <i class="bi bi-arrow-left"></i> Back
    </a>
</div>

</div>  <!-- container close -->

</body>
</html>w