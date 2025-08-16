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
@WebServlet(urlPatterns = {"/MyServlet10"})
public class MyServlet10 extends HttpServlet {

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
            out.println("<title>Servlet MyServlet10</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet MyServlet10 at " + request.getContextPath() + "</h1>");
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
        int id = Integer.parseInt(request.getParameter("id"));
        String bname = request.getParameter("bname");
        String cname = request.getParameter("cname");
        String account = request.getParameter("account");
        String price = request.getParameter("price");
        String qty = request.getParameter("qty");
     

        try {
  Class.forName("com.mysql.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/flo", "root", "");
            PreparedStatement ps = con.prepareStatement(
                "UPDATE sale_of_book SET bookname=?,customername=?,account=?, price=?,qty=? WHERE id=?"
            );
            ps.setString(1, bname);
            ps.setString(2, cname);
            ps.setString(3, account);
            ps.setString(4, price);
            ps.setString(5, qty);
            ps.setInt(6, id);

            int i = ps.executeUpdate();
            if (i > 0) {
                out.println("<center><h2 style=color:red;>Update Success....</h2></center>");
      RequestDispatcher dis = request.getRequestDispatcher("salse.jsp");
      dis.include(request, response);
                // back to list page
            } else {
                             out.println("<center><h2 style=color:red;>Update Failed....</h2></center>");
      RequestDispatcher dis = request.getRequestDispatcher("salse.jsp");
      dis.include(request, response);
            }
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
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
