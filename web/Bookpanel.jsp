<%-- 
    Document   : Bookpanel
    Created on : Aug 9, 2025, 11:26:55 AM
    Author     : Soft
--%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.ResultSet"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Book Details</title>
    </head>
    <body>
       <br><a href="BookDetails.html"><button id="ad" >Add</button></a></br>
        
        <div id="Log">
          
        </div>

        
        <table id="ta" border="2">
            <tr>
                
                <th>ID</th><!-- comment -->
                <th>Name</th><!-- comment -->
                <th>Price</th><!-- comment -->
                <th>Operation</th>
            </tr>
        <%
            try{
            Class.forName("com.mysql.jdbc.Driver");
            Connection con = DriverManager.getConnection ("jdbc:mysql://localhost:3306/flo","root","");
            Statement st = con.createStatement();
            String sql = "SELECT *FROM bookdata";
            ResultSet rs = st.executeQuery(sql);
            while(rs.next()){
            %>
            <tr>
              <td><%=rs.getString("id")%></td>
                <td><%=rs.getString("name")%></td>
                <td><%=rs.getString("price")%></td>
                <td><a href="update1.jsp?bookid=<%=rs.getString("id")%>"><button id="update">Update</button></a>
                <a href="MyServlet6?bookid=<%=rs.getString("id")%>" onclick="return confirm('Are you sure you want to delete this record?');"><button id="delete">Delete</button></a></td>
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
