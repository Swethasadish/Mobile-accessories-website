<?php
include 'db.php';

// Check if ID exists
$id = isset($_GET['id']) ? intval($_GET['id']) : 0;

if ($id <= 0) {
    die("Invalid Product ID!");
}

// Fetch product
$result = $conn->query("SELECT * FROM products WHERE id=$id");

if ($result && $result->num_rows > 0) {
    $row = $result->fetch_assoc();
} else {
    die("Product not found!");
}

// Update logic
if (isset($_POST['update'])) {

    $name = $_POST['name'];
    $description = $_POST['description'];
    $price = $_POST['price'];
    $image = $_POST['image'];

    $sql = "UPDATE products SET 
            name='$name',
            description='$description',
            price='$price',
            image='$image'
            WHERE id=$id";

    if ($conn->query($sql) === TRUE) {
        header("Location: view-products.php");
        exit();
    } else {
        echo "Error updating record: " . $conn->error;
    }
}
?>

<!DOCTYPE html>
<html>
<head>
    <title>Update Product</title>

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
            background: linear-gradient(to right, #e0f7fa, #fce4ec);
        }

        .form-container{
            width:600px;
            background:#ffffff;
            padding:45px;
            border-radius:15px;
            box-shadow:0 15px 35px rgba(0,0,0,0.08);
        }

        h2{
            text-align:center;
            margin-bottom:30px;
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
        }

        .input-group input:focus{
            border-color:#00b894;
            box-shadow:0 0 6px rgba(0,184,148,0.3);
        }

        .update-btn{
            width:100%;
            padding:12px;
            border:none;
            border-radius:8px;
            background:#00b894;
            color:#fff;
            font-size:15px;
            cursor:pointer;
            transition:0.3s;
            font-weight:500;
        }

        .update-btn:hover{
            background:#019875;
            transform:translateY(-3px);
            box-shadow:0 8px 20px rgba(0,0,0,0.1);
        }

        .back-btn{
            display:block;
            text-align:center;
            margin-top:15px;
            text-decoration:none;
            color:#6c63ff;
            font-size:14px;
        }

    </style>
</head>

<body>

<div class="form-container">

    <h2>Update Product ✏️</h2>

    <form method="post">

        <div class="input-group">
            <label>Product Name 🏷</label>
            <input type="text" name="name"
            value="<?php echo htmlspecialchars($row['name']); ?>" required>
        </div>

        <div class="input-group">
            <label>Description 📝</label>
            <input type="text" name="description"
            value="<?php echo htmlspecialchars($row['description']); ?>" required>
        </div>

        <div class="input-group">
            <label>Price 💰</label>
            <input type="text" name="price"
            value="<?php echo htmlspecialchars($row['price']); ?>" required>
        </div>

        <div class="input-group">
            <label>Image URL 🖼</label>
            <input type="text" name="image"
            value="<?php echo htmlspecialchars($row['image']); ?>" required>
        </div>

        <input type="submit" name="update" value="Update Product 🚀" class="update-btn">

    </form>

    <a href="view-products.php" class="back-btn">← Back to Products</a>

</div>

</body>
</html>