package com.shop;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class ChatbotServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

String message = request.getParameter("message").toLowerCase();
String reply = "";

// Greetings
if(message.contains("hello") || message.contains("hi")){
    reply = "Hello Welcome to our Mobile Accessories Shop!";
}

// Products
else if(message.contains("earphone")){
    reply = "We have wired and wireless earphones available.";
}
else if(message.contains("charger")){
    reply = "We offer fast chargers and Type-C chargers.";
}
else if(message.contains("cable")){
    reply = "We have USB, Type-C, and Lightning cables.";
}
else if(message.contains("powerbank")){
    reply = "We have 10000mAh and 20000mAh powerbanks.";
}

// Orders & Delivery
else if(message.contains("delivery")){
    reply = "Delivery takes 3-5 working days.";
}
else if(message.contains("track") || message.contains("order status")){
    reply = "You can track your order in the Orders section.";
}

// Payment
else if(message.contains("payment")){
    reply = "We accept UPI, Debit Card, Credit Card and COD.";
}

// Offers
else if(message.contains("offer") || message.contains("discount")){
    reply = "Check our homepage for latest deals and offers!";
}

// Return / Refund
else if(message.contains("return") || message.contains("refund")){
    reply = "You can return products within 7 days of delivery.";
}

// Contact
else if(message.contains("contact")){
    reply = "Contact us at support@mobileshop.com";
}

// Default
else{
    reply = "Sorry, I didn’t understand. Please ask about products, delivery, payment, or orders.";
}
        response.setContentType("text/plain");
        response.getWriter().write(reply);
    }
}