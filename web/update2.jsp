<%-- 
    Document   : update2
    Created on : Aug 10, 2025, 10:49:41 PM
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
        <title>Update sales</title>
        <link rel="stylesheet" type="text/css" href="style14.css"/> 
    </head>
    <body>
         <%
    int id = Integer.parseInt(request.getParameter("id"));

    Class.forName("com.mysql.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/flo", "root", "");
    PreparedStatement ps = con.prepareStatement("SELECT * FROM sale_of_book WHERE id=?");
    ps.setInt(1, id);
    ResultSet rs = ps.executeQuery();

    if(rs.next()) {
%>
    <center>
        <div id="Log">
<form action="MyServlet10" method="post">
    <table>
        <div id="Log1">
            <h1 style="color:white;">Modify Detail</h1><br>
            <tr>
    <input type="hidden" name="id" value="<%= rs.getInt("id") %>">
    </tr>
    <tr>
        <th id="pass">Name of Book: </th><th><input type="text" name="bname" value="<%= rs.getString("bookname") %>"></th>
    </tr>
    <tr>
        <th id="pass">Name of Customer: </th><th><input type="text" name="cname" value="<%= rs.getString("customername") %>"></th>
    </tr>
    <tr>
        <th id="pass">Account: </th><th><input type="number" name="account" value="<%= rs.getString("account") %>"></th>
    </tr>
    <tr>
        <th id="pass"> Price:</th><th> <input type="number" name="price" value="<%= rs.getString("price") %>"></th>
    </tr><!-- <\ -->
    <tr>
        <th id="pass"> Qty:</th><th> <input type="number" name="qty" value="<%= rs.getString("qty") %>"></th>
    </tr><
    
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
