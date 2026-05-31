package com.shop;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class UserLogin extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try {

            /* ==========================
               Admin Hardcoded Check
            ========================== */
if(email != null && password != null &&
   email.trim().equalsIgnoreCase("admin@gmail.com") &&
   password.trim().equals("admin123")){

    System.out.println("Admin login success");

    HttpSession session = request.getSession();
    session.setAttribute("admin", "Admin");

    response.sendRedirect("http://localhost/mobile_admin/dashboard.php?admin=true");
    return;
}            /* ==========================
                Normal User Check
            ========================== */

            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM users WHERE email=? AND password=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                HttpSession session = request.getSession();
                session.setAttribute("username", rs.getString("username"));
                session.setAttribute("email", email);

                response.sendRedirect("product-catalog.jsp");

            } else {
                response.getWriter().println("Invalid Email or Password");
            }

        } catch (Exception e) {
            e.printStackTrace(response.getWriter());
        }
    }
}