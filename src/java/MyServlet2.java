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
@WebServlet(urlPatterns = {"/MyServlet2"})
public class MyServlet2 extends HttpServlet {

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
        response.setContentType("text/html");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet MyServlet2</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet MyServlet2 at " + request.getContextPath() + "</h1>");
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
        
        String name = request.getParameter("name");
        String email = request.getParameter("email");
          String phone = request.getParameter("phone");
            String address = request.getParameter("address");
              String bank = request.getParameter("bank");
                String account = request.getParameter("account");
        
        try{
            Class.forName("com.mysql.jdbc.Driver");
             Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/flo","root","");

String sql = "INSERT INTO crud(name,email,phone,address,bank,account)VALUES(?,?,?,?,?,?)";
if(name.equals("")){
    out.println("<center><h2 style=color:red;>Please enter name....</h2></center>");
      RequestDispatcher dis = request.getRequestDispatcher("CustomerDetails.html");
      dis.include(request, response);
}
else if(email.equals("")){
    out.println("<center><h2 style=color:red;>Please enter email....</h2></center>");
      RequestDispatcher dis = request.getRequestDispatcher("CustomerDetails.html");
      dis.include(request, response);
}
else if(phone.equals("")){
    out.println("<center><h2 style=color:red;>Please enter phone....</h2></center>");
      RequestDispatcher dis = request.getRequestDispatcher("CustomerDetails.html");
      dis.include(request, response);
}
else if(address.equals("")){
    out.println("<center><h2 style=color:red;>Please enter address....</h2></center>");
      RequestDispatcher dis = request.getRequestDispatcher("CustomerDetails.html");
      dis.include(request, response);
}
else if(bank.equals("")){
    out.println("<center><h2 style=color:red;>Please enter bank....</h2></center>");
      RequestDispatcher dis = request.getRequestDispatcher("CustomerDetails.html");
      dis.include(request, response);
}
else if(account.equals("")){
    out.println("<center><h2 style=color:red;>Please enter account....</h2></center>");
      RequestDispatcher dis = request.getRequestDispatcher("CustomerDetails.html");
      dis.include(request, response);
}
else{
PreparedStatement pst = con.prepareStatement(sql);
pst.setString(1,name);
pst.setString(2,email);
pst.setString(3,phone);
pst.setString(4,address);
pst.setString(5,bank);
pst.setString(6,account);
pst.execute();
out.println("<center><h2 style=color:red;>Entry Success</h2></center>");
      RequestDispatcher dis = request.getRequestDispatcher("Panel.jsp");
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
