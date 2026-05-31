<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.util.*" %>

<!DOCTYPE html>
<html>
<head>
<title>Your Cart</title>

<style>
body{
    margin:0;
    font-family:"Segoe UI",sans-serif;
    background:#f4f6f9;
}

.header{
    background:linear-gradient(135deg,#112d4e,#3f72af);
    color:white;
    padding:22px 40px;
    font-size:24px;
    font-weight:600;
}

.container{
    width:70%;
    margin:40px auto;
}

.cart-box{
    background:white;
    padding:30px;
    border-radius:16px;
    box-shadow:0 8px 20px rgba(0,0,0,0.12);
}

.item{
    display:flex;
    justify-content:space-between;
    align-items:center;
    padding:18px 10px;
    border-bottom:1px solid #eee;
}

.item-left{
    display:flex;
    flex-direction:column;
}

.item-name{
    font-size:17px;
    font-weight:600;
}

.remove-btn{
    color:#e63946;
    text-decoration:none;
    font-size:13px;
    margin-top:5px;
}

.price{
    font-weight:bold;
    font-size:16px;
    color:#3f72af;
}

.total{
    text-align:right;
    font-size:24px;
    font-weight:bold;
    margin-top:25px;
    color:#112d4e;
}

.buttons{
    display:flex;
    justify-content:space-between;
    margin-top:35px;
}

.shop-btn{
    padding:12px 28px;
    border-radius:25px;
    background:#e0e0e0;
    text-decoration:none;
    color:black;
    font-weight:600;
}

.pay-btn{
    padding:14px 30px;
    border:none;
    border-radius:28px;
    background:linear-gradient(135deg,#112d4e,#3f72af);
    color:white;
    font-size:16px;
    font-weight:600;
    cursor:pointer;
    box-shadow:0 4px 12px rgba(0,0,0,0.2);
}
</style>
</head>

<body>

<div class="header">Your Shopping Cart</div>

<div class="container">
<div class="cart-box">

<%
List<String> cart = (List<String>) request.getAttribute("cartItems");
int total = 0;

if(cart == null || cart.size()==0){
%>
    <p style="font-size:18px;">Your cart is empty.</p>
<%
}else{
    for(String item : cart){

        String name = item;
        int price = 0;

        // SAFE parsing
        if(item.contains(":")){
            String parts[] = item.split(":");
            name = parts[0];
            price = Integer.parseInt(parts[1]);
        }

        total += price;
%>

<div class="item">

    <div class="item-left">
        <div class="item-name"><%= name %></div>
        <a class="remove-btn" href="remove-from-cart?productName=<%= name %>">Remove</a>
    </div>

    <div class="price">₹ <%= price %></div>

</div>

<%
    }
}
%>

<div class="total">
Total : ₹ <%= total %>
</div>

<div class="buttons">
    <a href="product-catalog.jsp" class="shop-btn">Continue Shopping</a>
    <form action="checkout.jsp" method="get">
    <button type="submit">Proceed to Checkout</button>
</form>
</div>

</div>
</div>

</body>
</html>
