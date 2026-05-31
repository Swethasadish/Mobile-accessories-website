<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.util.*" %>

<%
    @SuppressWarnings("unchecked")
    ArrayList<String> cart = (ArrayList<String>) session.getAttribute("cart");

    String paymentMethod = request.getParameter("paymentMethod");

    int total = 0;
    if(cart != null){
        for(String item : cart){
            if(item.contains(":")){
                String[] parts = item.split(":");
                total += Integer.parseInt(parts[1]);
            }
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Payment | Mobile Accessories Hub</title>

    <script>
        function formatCardNumber(input){
            let value = input.value.replace(/\D/g, ""); // remove non-digits

            if(value.length > 16){
                value = value.substring(0,16);
            }

            // add hyphen after every 4 digits
            let formatted = value.match(/.{1,4}/g);
            if(formatted){
                input.value = formatted.join("-");
            } else {
                input.value = value;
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

        .payment-wrapper{
            width:85%;
            margin:50px auto;
            display:grid;
            grid-template-columns:1.2fr 0.8fr;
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

        input, select{
            width:100%;
            margin-top:8px;
            padding:14px;
            border-radius:12px;
            border:1px solid #ccc;
            font-size:14px;
            outline:none;
        }

        input:focus, select:focus{
            border-color:#3f72af;
        }

        .pay-btn{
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

        .pay-btn:hover{
            transform:scale(1.03);
        }

        .empty{
            text-align:center;
            font-size:20px;
            padding:50px;
        }
    </style>
</head>
<body>

<div class="header">Secure Payment</div>

<div class="payment-wrapper">

<%
if(cart == null || cart.isEmpty()){
%>
    <div class="card empty">
        Your cart is empty. Please add products before proceeding to payment.
    </div>
<%
}else{
%>

<!-- ORDER SUMMARY -->
<div class="card">
    <div class="card-title">Order Summary</div>

<%
    for(String item : cart){
        String nameItem = item;
        int price = 0;

        if(item.contains(":")){
            String[] parts = item.split(":");
            nameItem = parts[0];
            price = Integer.parseInt(parts[1]);
        }
%>
    <div class="order-item">
        <div class="order-name"><%= nameItem %></div>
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

<!-- PAYMENT FORM -->
<div class="card">
    <div class="card-title">Payment Details</div>

    <form action="payment-success.jsp" method="post">

        <input type="hidden" name="name" value="<%= request.getParameter("name") %>">
        <input type="hidden" name="mobile" value="<%= request.getParameter("mobile") %>">
        <input type="hidden" name="address" value="<%= request.getParameter("address") %>">
        <input type="hidden" name="paymentMethod" value="<%= paymentMethod %>">
        <input type="hidden" name="totalAmount" value="<%= total %>">

<%
if(paymentMethod != null &&
   (paymentMethod.equals("Credit Card") || paymentMethod.equals("Debit Card"))){
%>

        <label>Cardholder Name</label>
        <input type="text" name="cardName" required>

        <label>Card Number</label>
        <input type="text" name="cardNumber" required maxlength="19" oninput="formatCardNumber(this)">

        <label>Expiry Month</label>
        <select name="expiryMonth" required>
            <option value="">Select Month</option>
            <% for(int m=1;m<=12;m++){ %>
                <option value="<%=m%>"><%=m%></option>
            <% } %>
        </select>

        <label>Expiry Year</label>
        <select name="expiryYear" required>
            <option value="">Select Year</option>
            <% int year = Calendar.getInstance().get(Calendar.YEAR); %>
            <% for(int y=year;y<=year+10;y++){ %>
                <option value="<%=y%>"><%=y%></option>
            <% } %>
        </select>

        <label>CVV</label>
        <input type="password" name="cvv" required maxlength="3">

        <button type="submit" class="pay-btn">
            Pay ₹ <%= total %>
        </button>

<%
}
else if(paymentMethod != null && paymentMethod.equals("UPI")){
%>

    <label>UPI ID</label>
    <input type="text" name="upiId" placeholder="example@upi" required>

    <button type="submit" class="pay-btn">
        Pay ₹ <%= total %>
    </button>

<%
}
else{
%>

        <p>You have selected <strong>Cash on Delivery</strong>.</p>
        <p>Please confirm your order.</p>

        <button type="submit" class="pay-btn">
            Confirm Order (₹ <%= total %>)
        </button>

<%
}
%>

    </form>
</div>

<%
}
%>

</div>

</body>
</html>