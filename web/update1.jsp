<%-- 
    Document   : update1
    Created on : Aug 9, 2025, 5:55:22 PM
    Author     : Soft
--%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.ResultSet"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title></title>
    </head>
    <body>
        <%
    String id = request.getParameter("id");

    Class.forName("com.mysql.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/flo", "root", "");
    PreparedStatement ps = con.prepareStatement("SELECT * FROM bookdata WHERE id=?");
    ps.setString(1, id);
    ResultSet rs = ps.executeQuery();

    if(rs.next()) {
%>
    <center>
        <div id="Log">
<form action="MyServlet5" method="post">
    <table>
        <div id="Log1">
            <h1 style="color:white;">Modify Detail</h1><br>
            <tr>
    <input type="hidden" name="id" value="<%= rs.getString("id") %>">
    </tr>
    <tr>
        <th id="pass">Name: </th><th><input type="text" name="name" value="<%= rs.getString("name") %>"></th>
    </tr>
    <tr>
        <th id="pass"> Price:</th><th> <input type="text" name="email" value="<%= rs.getString("price") %>"></th>
    </tr><!-- <\ -->
    
    </table>
     <input type="submit" id="update" value="Update">
</form>
    </center>
<%
    } else {
        out.print("Record not found!");
    }
    con.close();
%>
    </body>
</html>
