<?php
// One-time migration: MySQL -> JSON
include 'db.php';

$products = [];

// Fetch all products from database
$sql = "SELECT name, price, image FROM products";
$result = $conn->query($sql);

if ($result->num_rows > 0) {
    while ($row = $result->fetch_assoc()) {
        $products[] = [
            "name" => $row['name'],
            "price" => $row['price'],
            "image" => $row['image']
        ];
    }
}

// Write to JSON file
file_put_contents(
    'products.json',
    json_encode($products, JSON_PRETTY_PRINT)
);

echo "✅ Migration completed successfully!<br>";
echo "Total products migrated: " . count($products);
?>