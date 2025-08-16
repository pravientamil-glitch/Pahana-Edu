<%-- 
    Document   : customerview
    Created on : Aug 13, 2025, 8:49:35 PM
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
        <title>Book</title>
    </head>
    <body>
         <div id="Log">
          
        </div>

        
        <table id="ta" border="2">
            <tr>
                
                <th>ID</th><!-- comment -->
                <th>Name</th><!-- comment -->
                <th>Price</th><!-- comment -->
                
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
                
            </tr>
            <%
            }
            }
            catch(Exception e){
            }
            %>
        </table>
    </body>
    </body>
</html>
