<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.PreparedStatement"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add New Book</title>
</head>
<body>
    <%
    String ADD_BOOK = "INSERT INTO BOOK VALUES (BOOK_ID_SEQ.NEXTVAL, ?, ?, ?, SYSDATE)";
    String bookName = request.getParameter("bookName");
    String authorName = request.getParameter("authorName");
    int stock = Integer.parseInt(request.getParameter("stock"));
    
    try {
    	Class.forName("oracle.jdbc.driver.OracleDriver");

    	Connection conn = DriverManager.getConnection(
    			"jdbc:oracle:thin:@localhost:1521:XE",
    			"lms",
    			"lms");
    	PreparedStatement ps = conn.prepareStatement(ADD_BOOK);
    	ps.setString(1, bookName);
    	ps.setString(2, authorName);
    	ps.setInt(3, stock);
    	int i = ps.executeUpdate();
    	if(i > 0){
			response.sendRedirect("books-controller.jsp?msg=Successfully Book Added&color=green");
    	} else {
    		response.sendRedirect("books-controller.jsp?msg=Book Insertion Failed&color=red");
    	}
    	
    } catch(Exception e) {
    	e.printStackTrace();
		response.sendRedirect("books-controller.jsp?msg=Book Insertion Failed&color=red");

    }
    %>
</body>
</html>