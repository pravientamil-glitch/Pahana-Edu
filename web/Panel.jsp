<%-- 
    Document   : Panel
    Created on : Jul 20, 2025, 6:41:04 PM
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
        <link rel="stylesheet" type="text/css" href="style5.css"/>
        <title>JSP Page</title>
    </head>
    
    
    
    <body>
        
    </body>
    <body> 
        <br><a href="CustomerDetails.html"><button id="ad" >Add</button></a></br>
        
        <div id="Log">
          
        </div>

        
        <table id="ta" border="2">
            <tr>
                
                <th>ID</th><!-- comment -->
                <th>Name</th><!-- comment -->
                <th>Email</th><!-- comment -->
                <th>Phone</th><!-- comment -->
                <th>Address</th><!-- comment -->
                <th>Bank</th>
                <th>Account</th>
                <th>Operation</th>
            </tr>
        <%
            try{
            Class.forName("com.mysql.jdbc.Driver");
            Connection con = DriverManager.getConnection ("jdbc:mysql://localhost:3306/flo","root","");
            Statement st = con.createStatement();
            String sql = "SELECT *FROM crud";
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

                <td><a href="update.jsp?id=<%=rs.getInt("id")%>"><button id="update">Update</button></a>
                <a href="MyServlet4?id=<%=rs.getInt("id")%>" onclick="return confirm('Are you sure you want to delete this record?');"><button id="delete">Delete</button></a></td>
                
                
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
