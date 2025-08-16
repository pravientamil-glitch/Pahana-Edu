/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

import jakarta.servlet.RequestDispatcher;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

/**
 *
 * @author Soft
 */
@WebServlet(urlPatterns = {"/MyServlet9"})
public class MyServlet9 extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet MyServlet9</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet MyServlet9 at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
              response.setContentType("text/html") ;
      PrintWriter out = response.getWriter();
        
        String bname = request.getParameter("bname");
        String cname = request.getParameter("cname");
          String account = request.getParameter("account");
            String price = request.getParameter("price");
              String qty = request.getParameter("qty");
                
        
        try{
            Class.forName("com.mysql.jdbc.Driver");
             Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/flo","root","");

String sql = "INSERT INTO sale_of_book(bookname,customername,account,price,qty)VALUES(?,?,?,?,?)";
if(bname.equals("")){
    out.println("<center><h2 style=color:red;>Please enter name....</h2></center>");
      RequestDispatcher dis = request.getRequestDispatcher("SalesDetails.html");
      dis.include(request, response);
}
else if(cname.equals("")){
    out.println("<center><h2 style=color:red;>Please enter email....</h2></center>");
      RequestDispatcher dis = request.getRequestDispatcher("SalesDetails.html");
      dis.include(request, response);
}
else if(account.equals("")){
    out.println("<center><h2 style=color:red;>Please enter phone....</h2></center>");
      RequestDispatcher dis = request.getRequestDispatcher("SalesDetails.html");
      dis.include(request, response);
}
else if(price.equals("")){
    out.println("<center><h2 style=color:red;>Please enter address....</h2></center>");
      RequestDispatcher dis = request.getRequestDispatcher("SalesDetails.html");
      dis.include(request, response);
}
else if(qty.equals("")){
    out.println("<center><h2 style=color:red;>Please enter bank....</h2></center>");
      RequestDispatcher dis = request.getRequestDispatcher("SalesDetails.html");
      dis.include(request, response);
}

else{
PreparedStatement pst = con.prepareStatement(sql);
pst.setString(1,bname);
pst.setString(2,cname);
pst.setString(3,account);
pst.setString(4,price);
pst.setString(5,qty);
pst.execute();
out.println("<center><h2 style=color:red;>Entry Success</h2></center>");
      RequestDispatcher dis = request.getRequestDispatcher("salse.jsp");
      dis.include(request, response);
}
}
catch(Exception e){
 System.out.println(e.getMessage());
}
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
