<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>My Profile | Mobile Accessories Hub</title>

<style>
body {
    margin: 0;
    font-family: "Segoe UI", sans-serif;
    background: linear-gradient(135deg, #112d4e, #3f72af);
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
}

/* MAIN CONTAINER */
.profile-container {
    width: 1000px;
    max-height: 90vh;
    background: rgba(255, 255, 255, 0.1);
    backdrop-filter: blur(20px);
    border-radius: 20px;
    display: flex;
    box-shadow: 0 25px 50px rgba(0,0,0,0.3);
    overflow-y: auto;
}
/* LEFT PANEL */
.left-panel {
    width: 35%;
    background: rgba(0,0,0,0.25);
    color: white;
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
}

.avatar {
    width: 120px;
    height: 120px;
    border-radius: 50%;
    background: white;
    color: #112d4e;
    display: flex;
    justify-content: center;
    align-items: center;
    font-size: 45px;
    font-weight: bold;
    margin-bottom: 20px;
}

.left-panel h2 {
    margin: 10px 0 5px;
}

.left-panel p {
    font-size: 14px;
    opacity: 0.8;
}

/* RIGHT PANEL */
.right-panel {
    width: 65%;
    background: white;
    padding: 50px;
    position: relative;
}

/* BACK BUTTON */
.back-btn {
    position: absolute;
    top: 20px;
    right: 30px;
    text-decoration: none;
    color: #3f72af;
    font-weight: bold;
}

/* FORM STYLING */
form {
    display: flex;
    flex-direction: column;
}

label {
    margin-top: 15px;
    font-weight: 600;
    color: #112d4e;
}

input {
    padding: 12px;
    border-radius: 10px;
    border: 1px solid #ddd;
    margin-top: 6px;
    font-size: 14px;
    transition: 0.3s;
}

input:focus {
    border-color: #3f72af;
    box-shadow: 0 0 8px rgba(63,114,175,0.4);
    outline: none;
}

/* UPDATE BUTTON */
.update-btn {
    margin-top: 25px;
    padding: 14px;
    border: none;
    border-radius: 30px;
    background: linear-gradient(135deg, #112d4e, #3f72af);
    color: white;
    font-size: 16px;
    font-weight: bold;
    cursor: pointer;
    transition: 0.3s;
    width: 100%;
}
.update-btn:hover {
    transform: scale(1.05);
    box-shadow: 0 10px 20px rgba(0,0,0,0.2);
}

/* DELETE SECTION */
.delete-section {
    margin-top: 12px;   /* reduced space */
    padding-top: 10px;
}

.delete-btn {
    margin-top: 6px;
    padding: 14px;
    border: none;
    border-radius: 30px;
    background: linear-gradient(135deg, #ff4d4d, #cc0000);
    color: white;
    font-size: 16px;
    font-weight: bold;
    cursor: pointer;
    transition: 0.3s;
    width: 100%;
}

.delete-btn:hover {
    transform: scale(1.05);
    box-shadow: 0 10px 20px rgba(0,0,0,0.2);
}
</style>
</head>

<body>

<div class="profile-container">

    <!-- LEFT SIDE -->
    <div class="left-panel">
        <div class="avatar">
            ${username.substring(0,1)}
        </div>
        <h2>${username}</h2>
        <p>${email}</p>
        <p>Premium Member</p>
    </div>

    <!-- RIGHT SIDE -->
    <div class="right-panel">

        <a href="product-catalog.jsp" class="back-btn">← Back to Shop</a>

        <h2 style="color:#112d4e;">Edit Profile</h2>

        <form action="update-profile" method="post">

            <label>Username</label>
            <input type="text" name="username" value="${username}" required>

            <label>Email</label>
            <input type="email" name="email" value="${email}" readonly>

            <label>Mobile</label>
            <input type="text" name="mobile" value="${mobile}" required>

            <label>New Password</label>
            <input type="password" name="password" placeholder="Enter new password">

            <button type="submit" class="update-btn">
                Save Changes
            </button>
        </form>

        <div class="delete-section">
            <form action="delete-profile" method="post">
                <button type="submit" class="delete-btn">
                    Delete Account
                </button>
            </form>
        </div>

    </div>

</div>

</body>
</html>