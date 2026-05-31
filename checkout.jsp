<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.util.*" %>

<%
    @SuppressWarnings("unchecked")
    ArrayList<String> cart = (ArrayList<String>) session.getAttribute("cart");
    int total = 0;
%>

<!DOCTYPE html>
<html>
<head>
<title>Secure Checkout</title>

<script>
function validateMobile(input){
    input.value = input.value.replace(/\D/g,''); // allow only digits
    if(input.value.length > 10){
        input.value = input.value.slice(0,10);
    }
}
</script>

<style>
body{
    margin:0;
    font-family:"Poppins","Segoe UI",sans-serif;
    background:linear-gradient(135deg,#eef2f7,#dbe4f0);
}

.header{
    padding:26px 50px;
    font-size:26px;
    font-weight:600;
    color:white;
    background:linear-gradient(135deg,#112d4e,#3f72af);
    box-shadow:0 6px 18px rgba(0,0,0,0.25);
}

.checkout-wrapper{
    width:85%;
    margin:50px auto;
    display:grid;
    grid-template-columns: 1.2fr 0.8fr;
    gap:40px;
}

.card{
    background:white;
    border-radius:20px;
    padding:35px;
    box-shadow:0 12px 30px rgba(0,0,0,0.18);
}

.card-title{
    font-size:22px;
    font-weight:600;
    color:#112d4e;
    margin-bottom:25px;
}

.order-item{
    display:flex;
    justify-content:space-between;
    align-items:center;
    padding:18px 0;
    border-bottom:1px dashed #ddd;
}

.order-item:last-child{
    border-bottom:none;
}

.order-name{
    font-weight:500;
    font-size:16px;
}

.order-price{
    font-weight:600;
    color:#3f72af;
}

.total-box{
    margin-top:30px;
    padding:22px;
    border-radius:16px;
    background:linear-gradient(135deg,#f8fbff,#eef3fa);
    display:flex;
    justify-content:space-between;
    font-size:20px;
    font-weight:600;
    color:#112d4e;
}

label{
    font-weight:600;
    margin-top:20px;
    display:block;
}

input, textarea{
    width:100%;
    margin-top:8px;
    padding:14px;
    border-radius:12px;
    border:1px solid #ccc;
    font-size:14px;
    outline:none;
}

input:focus, textarea:focus{
    border-color:#3f72af;
}

.checkout-btn{
    margin-top:30px;
    width:100%;
    padding:16px;
    border:none;
    border-radius:40px;
    font-size:17px;
    font-weight:600;
    color:white;
    cursor:pointer;
    background:linear-gradient(135deg,#112d4e,#3f72af);
    box-shadow:0 6px 18px rgba(0,0,0,0.35);
    transition:transform 0.3s ease;
}

.checkout-btn:hover{
    transform:scale(1.03);
}

.empty{
    text-align:center;
    font-size:20px;
    padding:50px;
}

.payment-options {
    margin-top: 15px;
}

.radio-option {
    display: flex;
    align-items: center;
    gap: 10px;
    margin-bottom: 12px;
    font-size: 16px;
    cursor: pointer;
}

.radio-option input[type="radio"] {
    width: 18px;
    height: 18px;
    cursor: pointer;
}
</style>
</head>

<body>

<div class="header">Secure Checkout</div>

<div class="checkout-wrapper">

<%
if(cart == null || cart.isEmpty()){
%>
    <div class="card empty">
        Your cart is empty.
    </div>
<%
}else{
%>

<!-- ORDER SUMMARY -->
<div class="card">
    <div class="card-title">Order Summary</div>

<%
    for(String item : cart){

        String name = item;
        int price = 0;

        if(item.contains(":")){
            String[] parts = item.split(":");
            name = parts[0];
            price = Integer.parseInt(parts[1]);
        }

        total += price;
%>
    <div class="order-item">
        <div class="order-name"><%= name %></div>
        <div class="order-price">₹ <%= price %></div>
    </div>
<%
    }
%>

    <div class="total-box">
        <span>Total Payable</span>
        <span>₹ <%= total %></span>
    </div>
</div>

<!-- CUSTOMER DETAILS -->
<div class="card">
    <div class="card-title">Delivery Details</div>

    <form action="payment.jsp" method="post">
        <input type="hidden" name="totalAmount" value="<%= total %>">

        <label>Full Name</label>
        <input type="text" name="name" placeholder="Enter your name" required>

        <label>Mobile Number</label>
        <input type="text" name="mobile"
               placeholder="Enter mobile number"
               maxlength="10"
               pattern="[0-9]{10}"
               oninput="validateMobile(this)"
               required>

        <label>Delivery Address</label>
        <textarea name="address" rows="4" placeholder="Enter delivery address" required></textarea>

<h3>Select Payment Method</h3>

<div class="payment-options">

    <label class="radio-option">
        <input type="radio" name="paymentMethod" value="Credit Card" required>
        <span>Credit Card</span>
    </label>

    <label class="radio-option">
        <input type="radio" name="paymentMethod" value="Debit Card">
        <span>Debit Card</span>
    </label>
     
    <label class="radio-option">
    <input type="radio" name="paymentMethod" value="UPI">
    <span>UPI</span>
    </label>
    
    <label class="radio-option">
        <input type="radio" name="paymentMethod" value="Cash on Delivery">
        <span>Cash on Delivery</span>
    </label>

</div>

        <button type="submit" class="checkout-btn">
            Continue to Payment →
        </button>
    </form>
</div>

<%
}
%>

</div>

</body>
</html>