<%@ page import="java.util.*, java.text.*" %>
<%
    String username = (String) session.getAttribute("username");
    if(username == null){
        username = "User";
    }

    Integer visitCount = (Integer) session.getAttribute("visitCount");
    if(visitCount == null){
        visitCount = 1;
    } else {
        visitCount = visitCount + 1;
    }
    session.setAttribute("visitCount", visitCount);

    String lastLogin = (String) session.getAttribute("lastLoginTime");

    Date currentDate = new Date();
    SimpleDateFormat formatter = new SimpleDateFormat("dd-MM-yyyy HH:mm:ss");
    String currentTime = formatter.format(currentDate);

    session.setAttribute("lastLoginTime", currentTime);

    // ✅ Added Session ID
    String sessionId = session.getId();

    Calendar cal = Calendar.getInstance();
    int hour = cal.get(Calendar.HOUR_OF_DAY);

    String message = "";
    String slogan = "";

    if(hour < 12){
        message = "Good Morning";
        slogan = "Start your shopping with amazing deals!";
    }
    else if(hour < 17){
        message = "Good Afternoon";
        slogan = "Explore our best collections today!";
    }
    else if(hour < 21){
        message = "Good Evening";
        slogan = "Grab your favorites before they are gone!";
    }
    else{
        message = "Good Night";
        slogan = "Thank you for visiting our store!";
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login Details</title>

<style>
body{
    font-family: 'Segoe UI', sans-serif;
    margin:0;
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background: linear-gradient(to right, #f8fbff, #eef3f9);
}

.main-card{
    width:850px;
    background:#ffffff;
    border-radius:16px;
    box-shadow:0 10px 30px rgba(0,0,0,0.08);
    overflow:hidden;
    transition:0.3s ease;
}

.main-card:hover{
    transform:translateY(-4px);
}

.header{
    background:#ffffff;
    padding:25px;
    text-align:center;
    font-size:26px;
    font-weight:600;
    color:#2c3e50;
    border-bottom:1px solid #e6eaf0;
}

.tabs{
    display:flex;
    justify-content:center;
    background:#fafcff;
    border-bottom:1px solid #e6eaf0;
}

.tabs button{
    padding:16px 35px;
    background:none;
    border:none;
    cursor:pointer;
    font-size:16px;
    font-weight:600;
    color:#1e3a8a;
    transition:0.3s;
}

.tabs button:hover{
    color:#2563eb;
}

.tabs button.active{
    border-bottom:3px solid #2563eb;
    color:#2563eb;
}

.tab-content{
    display:none;
    padding:50px;
    min-height:250px;
    text-align:center;
    animation: fadeIn 0.4s ease-in-out;
}

.tab-content.active{
    display:block;
}

@keyframes fadeIn{
    from{opacity:0; transform:translateY(10px);}
    to{opacity:1; transform:translateY(0);}
}

h2{
    font-size:28px;
    color:#1e293b;
    margin-bottom:20px;
}

p{
    font-size:18px;
    color:#475569;
    margin:12px 0;
}

b{
    color:#2563eb;
    font-weight:600;
}
</style>

<script>
function openTab(tabName, btn){
    var i, content, tabs;

    content = document.getElementsByClassName("tab-content");
    for(i=0;i<content.length;i++){
        content[i].classList.remove("active");
    }

    tabs = document.querySelectorAll(".tabs button");
    tabs.forEach(t => t.classList.remove("active"));

    document.getElementById(tabName).classList.add("active");
    btn.classList.add("active");
}

window.onload = function(){
    document.getElementById("defaultOpen").click();
}
</script>

</head>

<body>
    <div class="main-card">
        <div class="header">
            Login Details
        </div>

<div class="container">

    <div class="tabs">
        <button id="defaultOpen" onclick="openTab('welcome', this)">Welcome</button>
        <button onclick="openTab('visit', this)">Visits</button>
        <button onclick="openTab('login', this)">Login Info</button>
    </div>

    <div id="welcome" class="tab-content">
        <h2><%= message %>, <%= username %></h2>
        <p><%= slogan %></p>
    </div>

    <div id="visit" class="tab-content">
        <h2>Visit Information</h2>
        <p><b>Total Visits:</b> <%= visitCount %></p>
    </div>

    <div id="login" class="tab-content">
        <h2>Login Details</h2>
        <p><b>Last Login:</b> 
        <%= (lastLogin == null) ? "This is your first login." : lastLogin %></p>
        <p><b>Current Login:</b> <%= currentTime %></p>
        <p><b>Session ID:</b> <%= sessionId %></p>  <!-- ✅ Added here -->
    </div>

</div>
    </div>

</body>
</html>
