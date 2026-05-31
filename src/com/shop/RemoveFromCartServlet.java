package com.shop;


import java.io.IOException;
import java.util.ArrayList;
import javax.servlet.ServletException;
import javax.servlet.http.*;

public class RemoveFromCartServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String product = request.getParameter("productName");

        HttpSession session = request.getSession();

        @SuppressWarnings("unchecked")
        ArrayList<String> cart = (ArrayList<String>) session.getAttribute("cart");

        if(cart != null){

            // remove item safely (name:price format)
            cart.removeIf(item -> item.startsWith(product + ":"));

            session.setAttribute("cart", cart);
        }

        response.sendRedirect("view-cart");
    }
}
