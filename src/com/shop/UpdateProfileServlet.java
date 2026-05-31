package com.shop;
import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class UpdateProfileServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("email") == null) {
            response.sendRedirect("logi.html");
            return;
        }

        String oldEmail = (String) session.getAttribute("email");

        String username = request.getParameter("username");
        String mobile = request.getParameter("mobile");
        String password = request.getParameter("password");

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "UPDATE users SET username=?, password=?, mobile=? WHERE email=?"
            );

            // Correct parameter order
            ps.setString(1, username);
            ps.setString(2, password);
            ps.setString(3, mobile);
            ps.setString(4, oldEmail);

            int i = ps.executeUpdate();

            if (i > 0) {
                session.setAttribute("username", username);
                response.sendRedirect("view-profile");
            } else {
                response.getWriter().println("Update failed!");
            }

            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}