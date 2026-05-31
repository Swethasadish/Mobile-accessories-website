<?php
include 'db.php';

$sql = "SELECT * FROM products";
$result = $conn->query($sql);
?>

<!DOCTYPE html>
<html>
<head>
    <title>View Products</title>

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap" rel="stylesheet">

    <style>
        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
            font-family:'Poppins',sans-serif;
        }

        body{
            background: linear-gradient(to right, #eef2ff, #fdf2f8);
            padding:40px;
        }

        .container{
            max-width:1100px;
            margin:auto;
            background:#fff;
            padding:30px;
            border-radius:15px;
            box-shadow:0 15px 35px rgba(0,0,0,0.08);
        }

        h2{
            text-align:center;
            margin-bottom:25px;
            color:#2c3e50;
        }

        table{
            width:100%;
            border-collapse:collapse;
        }

        table thead{
            background:#6c63ff;
            color:#fff;
        }

        table th, table td{
            padding:12px;
            text-align:center;
        }

        table th{
            font-weight:500;
        }

        table tbody tr{
            border-bottom:1px solid #eee;
            transition:0.3s;
        }

        table tbody tr:hover{
            background:#f5f7ff;
        }

        .btn{
            padding:6px 12px;
            border-radius:6px;
            text-decoration:none;
            color:#fff;
            font-size:13px;
            margin:0 3px;
            transition:0.3s;
        }

        .delete-btn{
            background:#ff4d6d;
        }

        .delete-btn:hover{
            background:#e63950;
        }

        .update-btn{
            background:#00b894;
        }

        .update-btn:hover{
            background:#019875;
        }

    </style>
</head>

<body>

<div class="container">

<h2>All Products 📦</h2>

<table>
<thead>
<tr>
    <th>ID</th>
    <th>Name</th>
    <th>Description</th>
    <th>Price 💰</th>
    <th>Image</th>
    <th>Action ⚙</th>
</tr>
</thead>

<tbody>

<?php
while($row = $result->fetch_assoc()) {
    echo "<tr>";
    echo "<td>".$row['id']."</td>";
    echo "<td>".$row['name']."</td>";
    echo "<td>".$row['description']."</td>";
    echo "<td>₹ ".$row['price']."</td>";
    echo "<td>".$row['image']."</td>";
    echo "<td>
        <a class='btn delete-btn' href='delete-product.php?id=".$row['id']."'>Delete</a>
        <a class='btn update-btn' href='update-product.php?id=".$row['id']."'>Update</a>
      </td>";
    echo "</tr>";
}
?>

</tbody>
</table>

</div>

</body>
</html>