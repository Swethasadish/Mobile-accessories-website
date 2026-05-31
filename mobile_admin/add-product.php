<?php
include 'db.php';

if (isset($_POST['add'])) {

    $name = $_POST['name'];
    $description = $_POST['description'];
    $price = $_POST['price'];
    $image = $_POST['image'];

    // ---------------- DATABASE INSERT (UNCHANGED) ----------------
    $sql = "INSERT INTO products (name, description, price, image) 
            VALUES ('$name', '$description', '$price', '$image')";

    if ($conn->query($sql) === TRUE) {

        // ---------------- JSON FILE UPDATE (NEW, SAFE) ----------------
        $newProduct = [
            "name" => $name,
            "price" => $price,
            "image" => $image
        ];

        $jsonFile = 'products.json';
        $products = [];

        if (file_exists($jsonFile)) {
            $products = json_decode(file_get_contents($jsonFile), true);
        }

        $products[] = $newProduct;

        file_put_contents(
            $jsonFile,
            json_encode($products, JSON_PRETTY_PRINT)
        );

        echo "<script>alert('Product Added Successfully! 🎉');</script>";

    } else {
        echo "Error: " . $conn->error;
    }
}
?>

<!DOCTYPE html>
<html>
<head>
    <title>Add Product</title>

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
        background: linear-gradient(to right, #eef2ff, #fdf2f8);
    }

    .form-container{
        width:600px;
        background:#ffffff;
        padding:45px;
        border-radius:15px;
        box-shadow:0 15px 35px rgba(0,0,0,0.08);
    }

    .form-container h2{
        text-align:center;
        margin-bottom:30px;
        font-weight:600;
        color:#2c3e50;
    }

    .input-group{
        margin-bottom:20px;
    }

    .input-group label{
        display:block;
        margin-bottom:6px;
        font-size:14px;
        font-weight:500;
        color:#444;
    }

    .input-group input{
        width:100%;
        padding:12px;
        border-radius:8px;
        border:1px solid #ddd;
        outline:none;
        transition:0.3s;
        font-size:14px;
    }

    .input-group input:focus{
        border-color:#6c63ff;
        box-shadow:0 0 5px rgba(108,99,255,0.3);
    }

    .add-btn{
        width:100%;
        padding:12px;
        border:none;
        border-radius:8px;
        background:#6c63ff;
        color:#fff;
        font-size:15px;
        cursor:pointer;
        transition:0.3s;
        font-weight:500;
    }

    .add-btn:hover{
        background:#5848e5;
        transform:translateY(-3px);
        box-shadow:0 8px 20px rgba(0,0,0,0.1);
    }

    .top-bar{
        width:100%;
        height:8px;
        background:linear-gradient(to right,#6c63ff,#ff6584);
        border-radius:15px 15px 0 0;
        margin:-45px -45px 35px -45px;
    }
</style>
</head>

<body>

<div class="form-container">

    <div class="top-bar"></div>

    <h2>Add New Product 📦</h2>

    <form method="post">

        <div class="input-group">
            <label>Product Name 🏷</label>
            <input type="text" name="name" required>
        </div>

        <div class="input-group">
            <label>Description 📝</label>
            <input type="text" name="description" required>
        </div>

        <div class="input-group">
            <label>Price 💰</label>
            <input type="text" name="price" required>
        </div>

        <div class="input-group">
            <label>Image URL 🖼</label>
            <input type="text" name="image" required>
        </div>

        <input type="submit" name="add" value="Add Product 🚀" class="add-btn">

    </form>

</div>

</body>
</html>