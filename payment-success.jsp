<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="java.sql.*" %>
<%@ page import="com.shop.DBConnection" %>

<%
    String totalAmount = request.getParameter("totalAmount");
    String name = request.getParameter("name");
    String mobile = request.getParameter("mobile");
    String address = request.getParameter("address");
    String paymentMethod = request.getParameter("paymentMethod");

    if(paymentMethod == null){
        paymentMethod = "Cash on Delivery";
    }

    @SuppressWarnings("unchecked")
    ArrayList<String> cart = (ArrayList<String>) session.getAttribute("cart");

    int orderId = 0;

    try {
        Connection con = DBConnection.getConnection();

        String sql = "INSERT INTO orders(customer_name, mobile, address, total_amount, payment_method) VALUES(?,?,?,?,?)";
        PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);

        ps.setString(1, name);
        ps.setString(2, mobile);
        ps.setString(3, address);
        ps.setInt(4, Integer.parseInt(totalAmount));
        ps.setString(5, paymentMethod);

        ps.executeUpdate();

        ResultSet rs = ps.getGeneratedKeys();
        if (rs.next()) {
            orderId = rs.getInt(1);
        }

        if (cart != null) {
            for (String item : cart) {
                if (item.contains(":")) {
                    String[] parts = item.split(":");
                    String productName = parts[0];
                    int price = Integer.parseInt(parts[1]);

                    String itemSql = "INSERT INTO order_items(order_id, product_name, price) VALUES(?,?,?)";
                    PreparedStatement ps2 = con.prepareStatement(itemSql);

                    ps2.setInt(1, orderId);
                    ps2.setString(2, productName);
                    ps2.setInt(3, price);

                    ps2.executeUpdate();
                }
            }
        }

        session.removeAttribute("cart");

    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Payment Successful</title>
    <style>
        body{
            margin:0;
            font-family:"Poppins","Segoe UI",sans-serif;
            background:linear-gradient(135deg,#eef2f7,#dbe4f0);
            display:flex;
            justify-content:center;
            align-items:center;
            height:100vh;
        }

        .success-box{
            background:white;
            padding:50px;
            border-radius:20px;
            text-align:center;
            box-shadow:0 15px 40px rgba(0,0,0,0.2);
            width:450px;
        }

        .success-icon{
            font-size:60px;
            color:green;
            margin-bottom:20px;
        }

        h2{
            margin:0;
            color:#112d4e;
        }

        p{
            margin-top:15px;
            color:#555;
        }

        .btn{
            margin-top:30px;
            padding:14px 30px;
            border:none;
            border-radius:30px;
            background:linear-gradient(135deg,#112d4e,#3f72af);
            color:white;
            font-size:15px;
            cursor:pointer;
            text-decoration:none;
            display:inline-block;
        }

        .btn:hover{
            opacity:0.9;
        }
    </style>
</head>
<body>

<div class="success-box">
    <div class="success-icon">✔</div>
    <h2>Payment Successful!</h2>
    <p>Your order has been placed successfully.</p>
    <p><strong>Order ID:</strong> <%= orderId %></p>
    <p><strong>Total Paid:</strong> ₹ <%= totalAmount %></p>
    <p><strong>Payment Method:</strong> <%= paymentMethod %></p>

    <a href="product-catalog.jsp" class="btn">Continue Shopping</a>
</div>

</body>
</html>