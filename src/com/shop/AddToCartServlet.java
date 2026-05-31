package com.shop;

import java.io.IOException;
import java.util.ArrayList;
import javax.servlet.ServletException;
import javax.servlet.http.*;

public class AddToCartServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String product = request.getParameter("productName");
        String price = request.getParameter("price");

        HttpSession session = request.getSession();
         @SuppressWarnings("unchecked")
        ArrayList<String> cart = (ArrayList<String>) session.getAttribute("cart");

        if (cart == null) {
            cart = new ArrayList<>();
        }

        // store product with price together
        cart.add(product + ":" + price);

        session.setAttribute("cart", cart);

        response.sendRedirect("product-catalog.jsp");
    }
}































































































































































