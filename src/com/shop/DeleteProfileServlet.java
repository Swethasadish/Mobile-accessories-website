package com.shop;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class DeleteProfileServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if(session == null || session.getAttribute("email") == null){
            response.sendRedirect("logi.html");
            return;
        }

        String email = (String) session.getAttribute("email");

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "DELETE FROM users WHERE email=?"
            );

            ps.setString(1, email);

            int i = ps.executeUpdate();

            if(i > 0){
                session.invalidate();
                response.sendRedirect("logi.html");
            }

        } catch(Exception e){
            e.printStackTrace(response.getWriter());
        }
    }
}