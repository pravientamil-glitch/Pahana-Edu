<%-- 
    Document   : salse
    Created on : Aug 10, 2025, 7:32:05 PM
    Author     : Soft
--%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.ResultSet"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Sales details</title>
        <link rel="stylesheet" type="text/css" href="style11.css"/>
    </head>
    <body>
        <br><a href="SalesDetails.html"><button id="ad" >Add</button></a>
        <a href="search.html"><button id="ad" >Search</button></a></br>
        <div id="Log">
          
        </div>

        
        <table id="ta" border="2">
            <tr>
                
                <th>ID</th><!-- comment -->
                <th>Name of Book</th><!-- comment -->
                <th>Name of Customer</th><!-- comment -->
                <th>Account</th><!-- comment -->
                <th>Price</th>
                <th>Qty</th>
                <th>Operation</th>
            </tr>
        <%
            try{
            Class.forName("com.mysql.jdbc.Driver");
            Connection con = DriverManager.getConnection ("jdbc:mysql://localhost:3306/flo","root","");
            Statement st = con.createStatement();
            String sql = "SELECT *FROM sale_of_book";
            ResultSet rs = st.executeQuery(sql);
            while(rs.next()){
            %>
            <tr>
              <td><%=rs.getInt("id")%></td>
                <td><%=rs.getString("bookname")%></td>
                <td><%=rs.getString("customername")%></td>
                <td><%=rs.getString("account")%></td>
                <td><%=rs.getString("price")%></td>
                <td><%=rs.getString("qty")%></td>
                  

                <td><a href="update2.jsp?id=<%=rs.getInt("id")%>"><button id="update">Update</button></a>
                <a href="MyServlet11?id=<%=rs.getInt("id")%>" onclick="return confirm('Are you sure you want to delete this record?');"><button id="delete">Delete</button></a></td>
                
                
            </tr>
            <%
            }
            }
            catch(Exception e){
            }
            %>
        </table>
    </body>
</html>
