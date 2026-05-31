package com.shop;

import java.io.IOException;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.http.*;

import com.lowagie.text.*;
import com.lowagie.text.pdf.*;

public class InvoiceServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {

            int orderId = Integer.parseInt(request.getParameter("orderId"));

            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                    "SELECT * FROM orders WHERE order_id=?"
            );
            ps.setInt(1, orderId);
            ResultSet rs = ps.executeQuery();

            response.setContentType("application/pdf");
            response.setHeader("Content-Disposition",
                    "attachment; filename=Invoice_" + orderId + ".pdf");

            Document document = new Document();
            PdfWriter.getInstance(document, response.getOutputStream());

            document.open();

            Font titleFont = new Font(Font.HELVETICA, 18, Font.BOLD);
            Font normalFont = new Font(Font.HELVETICA, 12);

            Paragraph title = new Paragraph("INVOICE", titleFont);
            title.setAlignment(Element.ALIGN_CENTER);
            document.add(title);

            document.add(new Paragraph(" "));
            document.add(new Paragraph("Order ID: " + orderId, normalFont));

            if (rs.next()) {

                document.add(new Paragraph("Customer Name: " + rs.getString("customer_name"), normalFont));
                document.add(new Paragraph("Mobile: " + rs.getString("mobile"), normalFont));
                document.add(new Paragraph("Total Amount: Rs. " + rs.getInt("total_amount"), normalFont));
                document.add(new Paragraph("Status: " + rs.getString("status"), normalFont));
            }

            document.add(new Paragraph(" "));
            document.add(new Paragraph("Thank you for shopping with us!", normalFont));

            document.close();

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}