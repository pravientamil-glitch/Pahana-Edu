<%-- 
    Document   : update
    Created on : Aug 5, 2025, 7:25:34 PM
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
         <link rel="stylesheet" type="text/css" href="style4.css"/>
        <title>modify Page</title>
    </head>
    <body>
      
<%
    int id = Integer.parseInt(request.getParameter("id"));

    Class.forName("com.mysql.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/flo", "root", "");
    PreparedStatement ps = con.prepareStatement("SELECT * FROM crud WHERE id=?");
    ps.setInt(1, id);
    ResultSet rs = ps.executeQuery();

    if(rs.next()) {
%>
    <center>
        <div id="Log">
<form action="MyServlet3" method="post">
    <table>
        <div id="Log1">
            <h1 style="color:white;">Modify Detail</h1><br>
            <tr>
    <input type="hidden" name="id" value="<%= rs.getInt("id") %>">
    </tr>
    <tr>
        <th id="pass">Name: </th><th><input type="text" name="name" value="<%= rs.getString("name") %>"></th>
    </tr>
    <tr>
        <th id="pass"> Email:</th><th> <input type="text" name="email" value="<%= rs.getString("email") %>"></th>
    </tr><!-- <\ -->
    <tr>
        <th id="pass">Phone:</th><th> <input type="text" name="phone" value="<%= rs.getString("phone") %>"></th>
    </tr>
    <tr>
        <th id="pass">Address: </th><th><input type="text" name="address" value="<%= rs.getString("address") %>"></th>
    </tr><!-- comment -->
    <tr>
        <th id="pass">Bank:</th><th> <input type="text" name="bank" value="<%= rs.getString("bank") %>"></th>
    </tr>
    <tr>
        <th id="pass">Account: </th><th><input type="text" name="account" value="<%= rs.getString("account") %>"></th>
    </tr>
    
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
</div>
    </body>
</html>
