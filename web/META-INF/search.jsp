<%-- 
    Document   : search
    Created on : Aug 8, 2025, 7:35:48 AM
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
        <title>search customer</title>
    </head>
    
    <body>
         <table id="ta" border="2">
            <tr>
                
                <th>ID</th><!-- comment -->
                <th>Name</th><!-- comment -->
                <th>Email</th><!-- comment -->
                <th>Phone</th><!-- comment -->
                <th>Address</th><!-- comment -->
                <th>Bank</th>
                <th>Account</th>
               
            </tr>
                 <%
            try{
            Class.forName("com.mysql.jdbc.Driver");
            Connection con = DriverManager.getConnection ("jdbc:mysql://localhost:3306/flo","root","");
            Statement st = con.createStatement();
            String user = request.getParameter("user");
            String sql = "SELECT *FROM crud WHERE id LIKE'+user+' OR name LIKE'+user+' ";
            ResultSet rs = st.executeQuery(sql);
            while(rs.next()){
            %>
            <tr>
              <td><%=rs.getInt("id")%></td>
                <td><%=rs.getString("name")%></td>
                <td><%=rs.getString("email")%></td>
                <td><%=rs.getString("phone")%></td>
                <td><%=rs.getString("address")%></td>
                <td><%=rs.getString("bank")%></td>
                <td><%=rs.getString("account")%></td>     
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
