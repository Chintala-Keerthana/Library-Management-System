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
<title>Delete Book Controller</title>
</head>
<body>
    <%
    String val = request.getParameter("bookId");
    int bookId = Integer.parseInt(val);
    String DELETE_BOOK = "delete from book where book_id= ?"; 
    
    try{
    	Class.forName("oracle.jdbc.driver.OracleDriver");

		Connection conn = DriverManager.getConnection(
				"jdbc:oracle:thin:@localhost:1521:XE",
				"lms",
				"lms");

		PreparedStatement ps = conn.prepareStatement(DELETE_BOOK);
		ps.setInt(1, bookId);
		int i = ps.executeUpdate();
		if (i > 0){
			response.sendRedirect("books-controller.jsp?msg=Successfuly book deleted&color=green");
		} else{
			response.sendRedirect("books-controller.jsp?msg=Book deletion failed&color=red");
		}

    }catch(Exception e){
    	e.printStackTrace();
    	response.sendRedirect("books-controller.jsp?msg=Book deletion failed&color=red");
    }
    
    %>
</body>
</html>