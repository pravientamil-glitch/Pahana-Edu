<%-- 
    Document   : NewPage
    Created on : Aug 12, 2025, 6:24:48 PM
    Author     : Soft
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    <h1 >Purchase your Book</h1>
    <link rel="stylesheet" type="text/css" href="style15.css"/>
    </head>
    <body>
        <div id="Log">
    </div>
         <%
     
     String  price = request.getParameter("price");
     String  qty = request.getParameter("qty");
     int total = 0;
     String name = request.getParameter("name");
     String account = request.getParameter("account");

if(price != null && !price.equals("") && qty != null && !qty.equals("")) {
    try {
        total = Integer.parseInt(price) * Integer.parseInt(qty);
    } catch(Exception e) {
out.println("Error: " + e.getMessage());
    }
}
%>

<form action="MyServlet20" method="post">
    <center>  <table>
    
           
         <tr>
             <th id="pass">    Price: <input type="number" name="price" value="<%= (price != null) ? price : "" %>"></th><br>
         </tr>
         <tr>
             <th id="pass">     Qty: <input type="number" name="qty" value="<%= (qty != null) ? qty : "" %>"></th><br>
         </tr><!-- < -->
         <tr>
             <th id="pass">   Total: <input type="number" name="total" sureadonly value="<%= (price != null && qty != null)? total: "" %>"></th><br>
         </tr>
         <tr>
        <th id="pass">         Book: </th><th><input type="text" id="name" name="name"/></th><br><!-- comment -->
      </tr>  
          <tr>
         <th id="pass">     Account: </th><th><input type="text" id="account" name="account"/></th><br>
         </tr>
         
             </table>
<input type="submit" id="submit" value="Buy">
   
</form></canter>
    </body>
</html>
