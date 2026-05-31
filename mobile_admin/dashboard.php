<?php
session_start();
include 'db.php'; // your DB connection

if(!isset($_SESSION['admin'])){
    $_SESSION['admin'] = "Admin";
}
// Fetch total registered users
$total_users_result = $conn->query("SELECT COUNT(*) as total FROM users");
$total_users = $total_users_result->fetch_assoc()['total'];

// Fetch user details
$user_details_result = $conn->query("SELECT id, username, email, mobile FROM users");
?>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap" rel="stylesheet">

    <style>
        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
            font-family:'Poppins',sans-serif;
        }

        body{
            display:flex;
            background:linear-gradient(to right,#eef2f3,#dfe9f3);
        }

        /* ===== Sidebar ===== */
        .sidebar{
            width:250px;
            height:100vh;
            background:linear-gradient(180deg,#1f2c3c,#2c3e50);
            padding:30px 20px;
            position:fixed;
        }

        .sidebar h2{
            color:#fff;
            text-align:center;
            margin-bottom:40px;
            font-weight:600;
            letter-spacing:1px;
        }

        .sidebar a{
            display:block;
            color:#ddd;
            text-decoration:none;
            padding:12px 15px;
            margin-bottom:15px;
            border-radius:10px;
            transition:0.3s;
        }

        .sidebar a:hover{
            background:#ffffff20;
            color:#fff;
            padding-left:22px;
        }

        /* ===== Main ===== */
        .main{
            margin-left:250px;
            width:100%;
        }

        /* ===== Header ===== */
        .header{
            background:#fff;
            padding:20px 40px;
            display:flex;
            justify-content:space-between;
            align-items:center;
            box-shadow:0 4px 12px rgba(0,0,0,0.08);
        }

        .header h3{
            color:#2c3e50;
            font-weight:600;
        }

        .admin-name{
            background:linear-gradient(90deg,#4facfe,#00f2fe);
            color:#fff;
            padding:8px 18px;
            border-radius:20px;
            font-size:14px;
        }

        /* ===== Dashboard Content ===== */
        .dashboard-content{
            padding:40px;
        }

        .cards{
            display:flex;
            gap:30px;
            flex-wrap:wrap;
            margin-bottom:40px;
        }

        .card{
            background:#fff;
            padding:30px;
            width:260px;
            border-radius:15px;
            box-shadow:0 10px 25px rgba(0,0,0,0.08);
            transition:0.3s;
            border-top:5px solid #4facfe;
        }

        .card:nth-child(2){
            border-top:5px solid #f093fb;
        }

        .card:nth-child(3){
            border-top:5px solid #43e97b;
        }

        .card:nth-child(4){
            border-top:5px solid #ffa500;
        }

        .card:hover{
            transform:translateY(-8px);
            box-shadow:0 15px 30px rgba(0,0,0,0.15);
        }

        .card h4{
            margin-bottom:10px;
            font-weight:600;
            color:#2c3e50;
        }

        .card p{
            font-size:14px;
            color:#555;
        }

        table{
            width:100%;
            border-collapse:collapse;
            margin-top:20px;
            background:#fff;
            box-shadow:0 10px 25px rgba(0,0,0,0.08);
            border-radius:10px;
            overflow:hidden;
        }

        table th, table td{
            padding:12px 15px;
            text-align:left;
            border-bottom:1px solid #ddd;
        }

        table th{
            background:#4facfe;
            color:#fff;
        }

        table tr:hover{
            background:#f1f1f1;
        }

        h3{
            margin-bottom:20px;
            color:#2c3e50;
        }

    </style>
</head>

<body>

<!-- Sidebar -->
<div class="sidebar">
    <h2>Admin Panel 🚀</h2>

    <a href="dashboard.php">📊 Dashboard</a>
    <a href="add-product.php">➕ Add Product</a>
    <a href="view-products.php">📦 View Products</a>
    <a href="logout.php">🚪 Logout</a>
</div>

<!-- Main Section -->
<div class="main">

    <div class="header">
        <h3>Dashboard Overview ✨</h3>
        <div class="admin-name">
Welcome, <?php echo isset($_SESSION['admin']) ? $_SESSION['admin'] : "Admin"; ?> 👋
        </div>
    </div>

    <div class="dashboard-content">
        <div class="cards">

            <div class="card">
                <h4>➕ Add Products</h4>
                <p>Create and upload new mobile products to the catalog.</p>
            </div>

            <div class="card">
                <h4>📦 View Products</h4>
                <p>Manage, update or delete existing products easily.</p>
            </div>

            <div class="card">
                <h4>✅ System Status</h4>
                <p>Admin panel running successfully.</p>
            </div>

            <div class="card">
                <h4>👥 Registered Users</h4>
                <p>Total Users: <?php echo $total_users; ?></p>
            </div>

        </div>

        <!-- User Details Table -->
        <h3>Registered Users Details</h3>
        <table>
            <tr>
                <th>ID</th>
                <th>Username</th>
                <th>Email</th>
                <th>Mobile</th>
            </tr>
            <?php while($user = $user_details_result->fetch_assoc()){ ?>
            <tr>
                <td><?php echo $user['id']; ?></td>
                <td><?php echo $user['username']; ?></td>
                <td><?php echo $user['email']; ?></td>
                <td><?php echo $user['mobile']; ?></td>
            </tr>
            <?php } ?>
        </table>

    </div>

</div>

</body>
</html>