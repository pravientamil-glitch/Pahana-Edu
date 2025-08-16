<%-- 
    Document   : buy
    Created on : Aug 11, 2025, 9:47:18 PM
    Author     : Soft
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <%
   String num1 = request.getParameter("num1");
String num2 = request.getParameter("num2");
int sum = 0;

if(num1 != null && !num1.equals("") && num2 != null && !num2.equals("")) {
    try {
        sum = Integer.parseInt(num1) + Integer.parseInt(num2);
    } catch(Exception e) {
out.println("Error: " + e.getMessage());
    }
}
%>

<form action="MyServlet20" method="post">
Number 1: <input type="text" name="num1" value="<%= (num1 != null) ? num1 : "" %>"><br>
Number 2: <input type="text" name="num2" value="<%= (num2 != null) ? num2 : "" %>"><br>
Sum: <input type="text" readonly value="<%= (num1 != null && num2 != null && !num1.equals("") && !num2.equals("")) ? sum : "" %>"><br>
<input type="submit" value="Calculate">
</form>
    </body>
</html>
