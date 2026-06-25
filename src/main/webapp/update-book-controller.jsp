<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
String bookIdStr = request.getParameter("bookId");
String bookName = request.getParameter("bookName");
String authorName = request.getParameter("authorName");
String stockStr = request.getParameter("availability");

try {

    int bookId = Integer.parseInt(bookIdStr);
    int stock = Integer.parseInt(stockStr);

    String UPDATE_BOOK =
        "UPDATE BOOK SET BOOK_NAME=?, AUTHOR_NAME=?, STOCK=? WHERE BOOK_ID=?";

    Class.forName("oracle.jdbc.driver.OracleDriver");

    Connection conn = DriverManager.getConnection(
            "jdbc:oracle:thin:@localhost:1521:XE",
            "lms",
            "lms");

    PreparedStatement ps = conn.prepareStatement(UPDATE_BOOK);

    ps.setString(1, bookName);
    ps.setString(2, authorName);
    ps.setInt(3, stock);
    ps.setInt(4, bookId);

    int result = ps.executeUpdate();

    ps.close();
    conn.close();

    if(result > 0){
        response.sendRedirect("books-controller.jsp?msg=Book Updated Successfully&color=green");
    } else {
        response.sendRedirect("books-controller.jsp?msg=Book Update Failed&color=red");
    }

} catch(Exception e){
    response.sendRedirect("books-controller.jsp?msg=" + e.getMessage() + "&color=red");
}

%>
