package com.shop;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class PriceFilterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String priceFilter = request.getParameter("price");

        response.setContentType("text/html;charset=UTF-8");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();

        String url = "jdbc:mysql://localhost:3306/mobile_accessories";
        String user = "root";
        String pass = "sitaram2**5";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(url, user, pass);

            String sql = "SELECT * FROM products WHERE 1";

            if (priceFilter != null && !priceFilter.equals("")) {

                if (priceFilter.equals("1")) {
                    sql += " AND price < 500";
                } 
                else if (priceFilter.equals("2")) {
                    sql += " AND price BETWEEN 500 AND 1000";
                } 
                else if (priceFilter.equals("3")) {
                    sql += " AND price > 1000";
                }
            }

            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            int i = 0;

            while (rs.next()) {

                String name = rs.getString("name");
                int price = rs.getInt("price");
                String image = rs.getString("image");

                out.println("<div class='product-card' id='product-" 
                        + name.replaceAll("\\s+", "") + "'>");

                out.println("<div class='product-info'>");
                out.println("<img src='images/" + image + "'>");
                out.println("<h4>" + name + "</h4>");
                out.println("<div class='desc'>Premium quality accessory</div>");

            
                if (i % 2 == 0) {
                    out.println("<div class='rating'>&#9733;&#9733;&#9733;&#9733;&#9734; (4.5)</div>");
                } else {
                    out.println("<div class='rating'>&#9733;&#9733;&#9733;&#9734;&#9734; (3)</div>");
                }

                //  Price (₹ fixed using HTML entity)
                out.println("<div class='price'>&#8377; " + price + "</div>");

                //  Offer
                if (price > 1000) {
                    out.println("<div class='offer'>Limited Time Deal</div>");
                }

                //  Delivery
                if (price > 500) {
                    out.println("<div class='delivery'>Fast Delivery Available</div>");
                }

                out.println("</div>");

                //  Add to Cart
                out.println("<form action='add-to-cart' method='post'>");
                out.println("<input type='hidden' name='productName' value='" + name + "'>");
                out.println("<input type='hidden' name='price' value='" + price + "'>");
                out.println("<button type='submit'>Add to Cart</button>");
                out.println("</form>");

                out.println("</div>");

                i++;
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}