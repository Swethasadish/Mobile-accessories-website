package com.shop;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class ViewProfileServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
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
                "SELECT * FROM users WHERE email=?"
            );

            ps.setString(1, email);

            ResultSet rs = ps.executeQuery();

            if(rs.next()){
                request.setAttribute("username", rs.getString("username"));
                request.setAttribute("email", rs.getString("email"));
                request.setAttribute("mobile", rs.getString("mobile"));

                RequestDispatcher rd = request.getRequestDispatcher("/view-profile.jsp");
                rd.forward(request, response);
            }

        } catch(Exception e){
            e.printStackTrace(response.getWriter());
        }
    }
}