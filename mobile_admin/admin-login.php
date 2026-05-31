<?php
session_start();
include 'db.php';

$error = "";

if(isset($_POST['login'])){

    $username = $_POST['username'];
    $password = $_POST['password'];

    $sql = "SELECT * FROM admin WHERE username='$username' AND password='$password'";
    $result = $conn->query($sql);

    if($result->num_rows > 0){
        $_SESSION['admin'] = $username;
        header("Location: dashboard.php");
        exit();
    } else {
        $error = "Invalid Username or Password!";
    }
}
?>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Login</title>

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap" rel="stylesheet">

    <style>
        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
            font-family:'Poppins',sans-serif;
        }

        body{
            height:100vh;
            display:flex;
            justify-content:center;
            align-items:center;
            background: linear-gradient(135deg, #667eea, #764ba2, #ff758c);
            background-size: 300% 300%;
            animation: gradientMove 8s ease infinite;
        }

        @keyframes gradientMove {
            0%{ background-position:0% 50%; }
            50%{ background-position:100% 50%; }
            100%{ background-position:0% 50%; }
        }

        .login-box{
            width:450px; /* bigger */
            padding:50px;
            border-radius:20px;
            background: rgba(255,255,255,0.15); /* transparent */
            backdrop-filter: blur(12px);
            box-shadow: 0 15px 40px rgba(0,0,0,0.2);
            text-align:center;
            color:#fff;
        }

        .login-box h2{
            margin-bottom:30px;
            font-weight:600;
            letter-spacing:1px;
        }

        .input-group{
            text-align:left;
            margin-bottom:22px;
        }

        .input-group label{
            font-size:14px;
            margin-bottom:6px;
            display:block;
        }

        .input-group input{
            width:100%;
            padding:12px;
            border-radius:10px;
            border:none;
            outline:none;
            font-size:14px;
        }

        .input-group input:focus{
            box-shadow:0 0 8px rgba(255,255,255,0.6);
        }

        .login-btn{
            width:100%;
            padding:12px;
            border:none;
            border-radius:10px;
            background: linear-gradient(90deg,#ff758c,#ff7eb3);
            color:#fff;
            font-size:15px;
            cursor:pointer;
            transition:0.3s;
            margin-top:10px;
        }

        .login-btn:hover{
            transform:translateY(-4px);
            box-shadow:0 10px 20px rgba(0,0,0,0.3);
        }

        .error{
            background:rgba(255,0,0,0.2);
            padding:8px;
            border-radius:6px;
            margin-bottom:15px;
            font-size:13px;
        }

        .footer-text{
            margin-top:20px;
            font-size:12px;
            opacity:0.9;
        }

    </style>
</head>

<body>

<div class="login-box">

    <h2>Admin Login 🔐</h2>

    <?php if($error != "") { ?>
        <div class="error"><?php echo $error; ?></div>
    <?php } ?>

    <form method="post">

        <div class="input-group">
            <label>Username 👤</label>
            <input type="text" name="username" required>
        </div>

        <div class="input-group">
            <label>Password 🔑</label>
            <input type="password" name="password" required>
        </div>

        <input type="submit" name="login" value="Login 🚀" class="login-btn">

    </form>

    <div class="footer-text">
        Mobile Store Admin Panel
    </div>

</div>

</body>
</html>