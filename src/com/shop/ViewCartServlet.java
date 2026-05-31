package com.shop;


import java.io.IOException;
import java.util.ArrayList;
import javax.servlet.ServletException;
import javax.servlet.http.*;

public class ViewCartServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        @SuppressWarnings("unchecked")
        ArrayList<String> cart = (ArrayList<String>) session.getAttribute("cart");

        // send cart data to JSP
        request.setAttribute("cartItems", cart);

        // forward to cart.jsp (UI page)
        request.getRequestDispatcher("cart.jsp").forward(request, response);
    }
}
