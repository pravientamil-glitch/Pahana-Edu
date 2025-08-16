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
import java.sql.ResultSet;
import java.sql.Statement;

/**
 *
 * @author Soft
 */
@WebServlet(urlPatterns = {"/MyServlet20"})
public class MyServlet20 extends HttpServlet {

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
            out.println("<title>Servlet MyServlet20</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet MyServlet20 at " + request.getContextPath() + "</h1>");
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
      
       int price= Integer.parseInt(request.getParameter("price"));
        int  qty = Integer.parseInt(request.getParameter("qty"));
        int total = price*qty;
        String name = request.getParameter("name");
         String account = request.getParameter("account");
        try{
            Class.forName("com.mysql.jdbc.Driver");
             Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/flo","root","");
            

String sql = "INSERT INTO purchase(price,qty,total,name,account)VALUES(?,?,?,?,?)";

PreparedStatement ps = con.prepareStatement(sql);

if(name.equals("")){
     out.println("<center><h2 style=color:red;> Please mention name of book</h2></center>");
      RequestDispatcher dis = request.getRequestDispatcher("NewPage.jsp");
      dis.include(request, response);
}
else if(account.equals("")){
    out.println("<center><h2 style=color:red;> Please enter your account number</h2></center>");
      RequestDispatcher dis = request.getRequestDispatcher("NewPage.jsp");
      dis.include(request, response);
}
else{
      ps.setInt(1, price);
      ps.setInt(2, qty);
      ps.setInt(3, total);
      ps.setString(4, name);
       ps.setString(5, account);
      ps.executeUpdate();
     con.close();
    out.println("<center><h2 style=color:red;> Thankyou for your payment</h2></center>");
      RequestDispatcher dis = request.getRequestDispatcher("NewPage.jsp");
      dis.include(request, response);
}
    }catch(Exception ex){
        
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
