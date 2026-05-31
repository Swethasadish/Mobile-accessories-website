<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="javax.xml.parsers.*" %>
<%@ page import="org.w3c.dom.*" %>
<%@ page import="java.io.*" %>

<%
    /* -------- READ XML CATEGORIES -------- */
    File xmlFile = new File(application.getRealPath("/") + "categories.xml");

    DocumentBuilderFactory factory = DocumentBuilderFactory.newInstance();
    DocumentBuilder builder = factory.newDocumentBuilder();
    Document doc = builder.parse(xmlFile);

    NodeList categoryNodes = doc.getElementsByTagName("category");

    /* -------- READ SELECTED CATEGORY -------- */
    String selectedCategory = request.getParameter("category");

    /* -------- READ HIGHLIGHT FROM SEARCH -------- */
    String highlight = request.getParameter("highlight");

    /* -------- FIX: CLEAN HIGHLIGHT SAFELY (JAVA SIDE) -------- */
    String safeHighlight = "";
    if (highlight != null) {
        safeHighlight = highlight.replaceAll("\\s+", "");
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Product Catalog | Mobile Accessories Hub</title>

    <style>
        body {
            margin: 0;
            font-family: "Segoe UI", sans-serif;
            background: #f4f6f9;
        }
        .navbar {
            height: 70px;
            background: linear-gradient(135deg, #112d4e, #3f72af);
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 30px;
            color: white;
            box-shadow: 0 6px 15px rgba(0,0,0,0.25);
        }
        .nav-left { font-size: 18px; font-weight: 600; }
        .nav-right { display: flex; align-items: center; gap: 20px; }
        .nav-right a { color: white; text-decoration: none; font-size: 15px; font-weight: 500; cursor:pointer; }
        .search-box { padding: 6px 12px; border-radius: 20px; border: none; outline: none; }
        .logout { background: #ff4d4d; padding: 6px 14px; border-radius: 20px; font-weight: 600; }

        .container { padding: 30px; }
        h2 { margin-bottom: 20px; color: #112d4e; }

        .products {
            display: grid;
            grid-template-columns: repeat(5, 1fr);
            gap: 25px;
        }

        .product-card {
            background: white;
            padding: 18px;
            border-radius: 14px;
            box-shadow: 0 8px 18px rgba(0,0,0,0.15);
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            height: 500px;
        }

        .product-card img {
            width: 100%;
            height: 260px;
            object-fit: cover;
            border-radius: 10px;
        }

        .product-card h4 { margin: 10px 0 5px; font-size: 15px; }
        .desc { font-size: 13px; color: #555; margin-bottom: 6px; }
        .rating { color: #f4b400; font-size: 14px; margin-bottom: 6px; }
        .price { color: #3f72af; font-weight: bold; margin-bottom: 8px; }
        .offer { color: red; font-size: 13px; font-weight: 600; margin-bottom: 5px; }
        .delivery { color: green; font-size: 13px; margin-bottom: 8px; }

        .product-card button {
            width: 80%;
            margin: 0 auto 10px auto;
            padding: 8px;
            border: none;
            border-radius: 20px;
            background: linear-gradient(135deg, #112d4e, #3f72af);
            color: white;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            display: block;
        }

        .star { color: #f4b400; font-size: 14px; }
        .star.empty { color: #ccc; }

/* Floating Blue Button */
#chatButton{
    width:60px;
    height:60px;
    background:#007bff;
    color:white;
    font-size:28px;
    display:flex;
    align-items:center;
    justify-content:center;
    border-radius:50%;
    position:fixed;
    bottom:20px;
    right:20px;
    cursor:pointer;
    box-shadow:0 4px 10px rgba(0,0,0,0.3);
}

/* Chat Box */
#chatBox{
    width:300px;
    height:400px;
    background:white;
    position:fixed;
    bottom:90px;
    right:20px;
    border-radius:10px;
    box-shadow:0 4px 15px rgba(0,0,0,0.3);
    display:none;
    flex-direction:column;
}

#chatHeader{
    background:#007bff;
    color:white;
    padding:10px;
    border-radius:10px 10px 0 0;
    font-weight:bold;
}

#chatBody{
    flex:1;
    padding:10px;
    overflow-y:auto;
    font-size:14px;
}
    </style>
</head>

<body>

<%
    /* -------- SESSION CHECK -------- */
    HttpSession sessionObj = request.getSession(false);
    if(sessionObj == null || sessionObj.getAttribute("email") == null){
        response.sendRedirect("logi.html");
        return;
    }
    String userEmail = (String) sessionObj.getAttribute("email");
%>

<!-- NAVBAR -->
<div class="navbar">
    <div class="nav-left">Welcome <%= userEmail %> 👋</div>

    <div class="nav-right">

        <!-- CATEGORIES DROPDOWN -->
        <div style="position: relative;">
            <a onclick="toggleCategories()">Categories ▼</a>

            <div id="catBox" style="
                position:absolute;
                top:30px;
                left:0;
                background:white;
                color:black;
                padding:10px;
                border-radius:8px;
                box-shadow:0 6px 15px rgba(0,0,0,0.2);
                display:none;
                min-width:180px;
                z-index:1000;
            ">
                <% for(int i = 0; i < categoryNodes.getLength(); i++) {
                    Element el = (Element) categoryNodes.item(i);
                %>
                    <div style="padding:8px 10px;">
                        <a href="product-catalog.jsp?category=<%= el.getTextContent() %>"
                           style="text-decoration:none;color:black;">
                            <%= el.getTextContent() %>
                        </a>
                    </div>
                <% } %>
            </div>
        </div>

        <select id="priceFilter" style="padding:5px;border-radius:6px;">
    <option value="">All Prices</option>
    <option value="1">Below ₹500</option>
    <option value="2">₹500 - ₹1000</option>
    <option value="3">Above ₹1000</option>
</select>

        <form action="http://localhost/mobile_admin/search.php" method="get">
            <input type="text" name="query" class="search-box" placeholder="Search products">
            <button type="submit">Search</button>
        </form>

        <a href="login-details.jsp">🙋🏻‍♀️</a>
        <a href="view-cart">Cart</a>
        <a href="orders.jsp">Orders</a>
        <a href="view-profile">Profile</a>
        <a href="terms.jsp">Terms & Conditions</a>
        <a class="logout" href="logout.jsp">Logout</a>
    </div>
</div>

<!-- PRODUCT CATALOG -->
<div class="container">

    <h2>
        <% if(selectedCategory != null){ %>
            Showing results for: <%= selectedCategory %>
        <% } else { %>
            Recommended for you
        <% } %>
    </h2>

    <div class="products" id="productContainer">

<%
    String url = "jdbc:mysql://localhost:3306/mobile_accessories";
    String user = "root";
    String pass = "sitaram2**5";

    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection(url, user, pass);

        if(selectedCategory != null){
            ps = con.prepareStatement("SELECT * FROM products WHERE name LIKE ?");
            ps.setString(1, "%" + selectedCategory + "%");
        } else {
            ps = con.prepareStatement("SELECT * FROM products");
        }

        rs = ps.executeQuery();
        int i = 0;

        while(rs.next()){
            String name = rs.getString("name");
            int price = rs.getInt("price");
            String image = rs.getString("image");
%>

        <div class="product-card" id="product-<%= name.replaceAll("\\s+", "") %>">
            <div class="product-info">
                <img src="images/<%= image %>">
                <h4><%= name %></h4>
                <div class="desc">Premium quality accessory</div>

                <div class="rating">
                    <% if(i % 2 == 0) { %>
                        ★★★★☆ (4.5)
                    <% } else { %>
                        ★★★☆☆ (3)
                    <% } %>
                </div>

                <div class="price">₹ <%= price %></div>

                <% if(price > 1000) { %>
                    <div class="offer">Limited Time Deal</div>
                <% } %>

                <% if(price > 500) { %>
                    <div class="delivery">Fast Delivery Available</div>
                <% } %>
            </div>

            <form action="add-to-cart" method="post">
                <input type="hidden" name="productName" value="<%= name %>">
                <input type="hidden" name="price" value="<%= price %>">
                <button type="submit">Add to Cart</button>
            </form>
        </div>

<%
            i++;
        }
    } catch(Exception e){
        out.println(e);
    } finally {
        if(rs!=null) rs.close();
        if(ps!=null) ps.close();
        if(con!=null) con.close();
    }
%>

    </div>
</div>

<script>
function toggleCategories(){
    var box = document.getElementById("catBox");
    box.style.display = (box.style.display === "block") ? "none" : "block";
}

/* ===== AUTO SCROLL FROM SEARCH (FIXED) ===== */
const highlight = "<%= safeHighlight %>";
if (highlight) {
    const product = document.getElementById("product-" + highlight);
    if (product) {
        product.scrollIntoView({ behavior: "smooth", block: "center" });
        product.style.boxShadow = "0 0 25px #3f72af";
    }
}
</script>

<script>
document.getElementById("priceFilter").addEventListener("change", function(){

    var price = this.value;

    var xhr = new XMLHttpRequest();
    xhr.open("POST", "<%= request.getContextPath() %>/PriceFilterServlet", true);
    xhr.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");

    xhr.onload = function(){
        if(this.status == 200){
            document.getElementById("productContainer").innerHTML = this.responseText;
        }
    };

    xhr.send("price=" + price);
});
</script>
<script>
function toggleChat(){
    var box = document.getElementById("chatBox");
    box.style.display = box.style.display === "flex" ? "none" : "flex";
}
</script>
<script>
    function sendMessage(){

    var msg = document.getElementById("userMessage").value;

    if(msg.trim() === "") return;

    var chatBody = document.getElementById("chatBody");  // ✅ FIXED ID

    // Show user message
    chatBody.innerHTML += "<p><b>You:</b> " + msg + "</p>";

    var xhr = new XMLHttpRequest();
    xhr.open("POST", "<%= request.getContextPath() %>/ChatbotServlet", true); // ✅ safer path
    xhr.setRequestHeader("Content-type", "application/x-www-form-urlencoded");

    xhr.onreadystatechange = function(){
        if(xhr.readyState == 4 && xhr.status == 200){
            chatBody.innerHTML += "<p><b>Bot:</b> " + xhr.responseText + "</p>";
            chatBody.scrollTop = chatBody.scrollHeight;
        }
    };

    xhr.send("message=" + encodeURIComponent(msg)); // ✅ important

    document.getElementById("userMessage").value = "";
}
</script>
<!-- Floating Chat Button -->
<div id="chatButton" onclick="toggleChat()">💬</div>

<!-- Chat Box -->
<div id="chatBox">
    <div id="chatHeader">Chat Support</div>
    <div id="chatBody"></div>

    <div style="display:flex;">
        <input type="text" id="userMessage" placeholder="Type message..." style="flex:1;">
        <button onclick="sendMessage()">Send</button>
    </div>
</div>
</body>
</html>