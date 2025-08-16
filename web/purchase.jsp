<%-- 
    Document   : purchase
    Created on : Aug 11, 2025, 11:20:51 PM
    Author     : Soft
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <link rel="stylesheet" type="text/css" href="style1.css"/>
    </head>
    <body>
        <%
     String  bname = request.getParameter("bookname");
     String  cname = request.getParameter("customername");
     String  account = request.getParameter("account");
   String price = request.getParameter("price");
String qty = request.getParameter("qty");
int total = 0;

if(price != null && !price.equals("") && qty != null && !qty.equals("")) {
    try {
        total = Integer.parseInt(price) * Integer.parseInt(qty);
    } catch(Exception e) {
out.println("Error: " + e.getMessage());
    }
}
%>

<form action="MyServlet20" method="post">
    <tr>
        <th id="pass">Name of Book: </th><th><input type="text" id="bname" name="bname"/></th><br><!-- comment -->
      </tr>      
       <tr>
        <th id="pass">Name of Customer: </th><th><input type="text" id="cname" name="cname"/></th><br>
         </tr>
        <tr>
         <th id="pass">Account: </th><th><input type="number" id="account" name="account"/></th><br>
         </tr>
         <tr>
             <th id="pass">Price: <input type="text" name="price" value="<%= (price != null) ? price : "" %>"></th><br>
         </tr>
         <tr>
             <th id="pass">Qty: <input type="text" name="qty" value="<%= (qty != null) ? qty : "" %>"></th><br>
         </tr><!-- < -->
         <tr>
             <th id="pass">Total <input type="text" name="total" sureadonly value="<%= (price != null && qty != null && !price.equals("") && !qty.equals("")) ? total : "" %>"></th><br>
         </tr>
<input type="submit" value="Calculate">
</form>
    </body>
</html>
