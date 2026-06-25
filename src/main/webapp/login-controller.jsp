<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
String userEmail = request.getParameter("email");
String password = request.getParameter("password");
String role = request.getParameter("role");

/* Validate input */
if(userEmail == null || password == null || role == null ||
   userEmail.trim().equals("") || password.trim().equals("") || role.trim().equals("")){
    
    response.sendRedirect("login.jsp?error=empty");
    return;
}

String LOGIN_QUERY = "";

if(role.equals("admin")) {
    LOGIN_QUERY = "SELECT * FROM lms_admin WHERE email=? AND password=?";
} else if(role.equals("user")) {
    LOGIN_QUERY = "SELECT * FROM lms_user WHERE email=? AND password=?";
} else {
    response.sendRedirect("login.jsp?error=role");
    return;
}

try{
    Class.forName("oracle.jdbc.driver.OracleDriver");

    Connection conn = DriverManager.getConnection(
        "jdbc:oracle:thin:@localhost:1521:XE",
        "lms",
        "lms"
    );

    PreparedStatement ps = conn.prepareStatement(LOGIN_QUERY);
    ps.setString(1, userEmail);
    ps.setString(2, password);

    ResultSet rs = ps.executeQuery();
    if(rs.next()){
        System.out.println("Login Success");

        int loggedInUserId = rs.getInt(1);
        String loggedInUserName = rs.getString(2);
        String loggedInUserEmail = rs.getString(3);

        session.setAttribute("loggedInUserId", loggedInUserId);
        session.setAttribute("loggedInUserName", loggedInUserName);
        session.setAttribute("loggedInUserEmail", loggedInUserEmail);

        if(role.equals("admin")){
            response.sendRedirect("admin-home.jsp");
        } else if(role.equals("user")){
            response.sendRedirect("user-home.jsp");
        }

    } 
    else {
        response.sendRedirect("login.jsp?error=invalid");
    }
    
}catch(Exception e){
        e.printStackTrace();
        out.println("Error : " + e.getMessage());
    }
%>