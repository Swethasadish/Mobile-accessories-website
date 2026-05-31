<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.shop.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
<title>My Orders</title>

<style>
body{
    font-family: Arial, sans-serif;
    background:#f4f6f9;
    margin:0;
    padding:20px;
}

h2{
    text-align:center;
    margin-bottom:30px;
}

.order-card{
    background:#fff;
    padding:20px;
    margin-bottom:25px;
    border-radius:10px;
    box-shadow:0 4px 12px rgba(0,0,0,0.08);
}

.order-header{
    display:flex;
    justify-content:space-between;
    align-items:center;
}

.order-id{
    font-size:18px;
    font-weight:bold;
}

.status{
    padding:6px 12px;
    border-radius:20px;
    font-size:13px;
    font-weight:bold;
    color:#fff;
}

.placed{ background:#28a745; }
.cancelled{ background:#dc3545; }

.order-details{
    margin-top:15px;
    line-height:1.6;
}

.products{
    margin-top:10px;
    padding-left:15px;
}

.cancel-btn{
    margin-top:15px;
    padding:8px 15px;
    background:#dc3545;
    border:none;
    color:#fff;
    border-radius:5px;
    cursor:pointer;
}

.cancel-btn:hover{
    background:#b02a37;
}

.order-card{
    animation: fadeIn 0.5s ease-in-out;
}

@keyframes fadeIn{
    from{opacity:0; transform:translateY(10px);}
    to{opacity:1; transform:translateY(0);}
}
</style>

</head>
<body>

<h2>My Orders</h2>

<%
Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

try {
    con = DBConnection.getConnection();
    ps = con.prepareStatement("SELECT * FROM orders ORDER BY order_id DESC");
    rs = ps.executeQuery();

    while(rs.next()) {

        int orderId = rs.getInt("order_id");
        String status = rs.getString("status");
%>

<div class="order-card">

    <div class="order-header">
        <div class="order-id">Order #<%= orderId %></div>
        <div class="status <%= status.equals("Cancelled") ? "cancelled" : "placed" %>">
            <%= status %>
        </div>
    </div>
     <a href="<%= request.getContextPath() %>/InvoiceServlet?orderId=<%= orderId %>">
    <button>Download Invoice</button>
</a>
    <div class="order-details">
        <strong>Name:</strong> <%= rs.getString("customer_name") %><br>
        <strong>Mobile:</strong> <%= rs.getString("mobile") %><br>
        <strong>Address:</strong> <%= rs.getString("address") %><br>
        <strong>Total:</strong> ₹ <%= rs.getInt("total_amount") %><br>
        <strong>Payment:</strong> <%= rs.getString("payment_method") %><br>

        <div class="products">
            <strong>Products:</strong><br>

<%
        PreparedStatement ps2 = con.prepareStatement(
            "SELECT product_name, price FROM order_items WHERE order_id=?"
        );
        ps2.setInt(1, orderId);
        ResultSet rs2 = ps2.executeQuery();

        while(rs2.next()) {
%>
            • <%= rs2.getString("product_name") %> - ₹ <%= rs2.getInt("price") %><br>
<%
        }

        rs2.close();
        ps2.close();
%>
        </div>

<%
        if("Placed".equals(status)) {
%>
        <form action="<%= request.getContextPath() %>/CancelOrderServlet" method="post">
            <input type="hidden" name="orderId" value="<%= orderId %>">
            <button type="submit" class="cancel-btn">Cancel Order</button>
        </form>
<%
        }
%>

    </div>
</div>

<%
    }

} catch(Exception e) {
    e.printStackTrace();
}
finally {
    try {
        if(rs!=null) rs.close();
        if(ps!=null) ps.close();
        if(con!=null) con.close();
    } catch(Exception e){}
}
%>

</body>
</html>