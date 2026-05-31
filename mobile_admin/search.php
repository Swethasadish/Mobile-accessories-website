<?php
// ===============================
// GENERAL PHP SEARCH (NO DATABASE)
// ===============================

// Read products from JSON file
$file = 'products.json';
$products = [];

if (file_exists($file)) {
    $products = json_decode(file_get_contents($file), true);
}

// Search function
function searchProducts($products, $keyword) {
    $results = [];

    foreach ($products as $product) {
        if (stripos($product['name'], $keyword) !== false) {
            $results[] = $product;
        }
    }
    return $results;
}

// Get search keyword
$keyword = $_GET['query'] ?? '';
$results = [];

if (!empty($keyword)) {
    $results = searchProducts($products, $keyword);
}
?>

<!DOCTYPE html>
<html>
<head>
    <title>Search Results</title>
    <style>
        body {
            font-family: Segoe UI, sans-serif;
            background: #f4f6f9;
            padding: 30px;
        }
        h2 { color: #112d4e; }

        .products {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
        }

        .card {
            background: white;
            padding: 20px;
            border-radius: 12px;
            box-shadow: 0 6px 15px rgba(0,0,0,0.15);
            text-align: center;
        }

        .card img {
            width: 100%;
            height: 300px;
            object-fit: cover;
            border-radius: 8px;
        }

        .price {
            color: #3f72af;
            font-weight: bold;
            margin: 8px 0;
        }

        .view-btn {
            display: inline-block;
            margin-top: 10px;
            padding: 8px 16px;
            background: linear-gradient(135deg, #112d4e, #3f72af);
            color: white;
            text-decoration: none;
            border-radius: 20px;
            font-weight: 600;
        }

        .back {
            display: inline-block;
            margin-bottom: 20px;
            text-decoration: none;
            color: white;
            background: #112d4e;
            padding: 6px 14px;
            border-radius: 20px;
        }
    </style>
</head>

<body>

<a href="http://localhost:8080/mobile_accessories/product-catalog.jsp" class="back">
    ← Back to Catalog
</a>

<h2>Search Results for "<?php echo htmlspecialchars($keyword); ?>"</h2>

<?php if (empty($keyword)) { ?>
    <p>Please enter a search keyword.</p>

<?php } elseif (empty($results)) { ?>
    <p>No products found.</p>

<?php } else { ?>
    <div class="products">
        <?php foreach ($results as $product) { ?>
            <div class="card">
                <img src="images/<?php echo $product['image']; ?>">
                <h4><?php echo $product['name']; ?></h4>
                <div class="price">₹ <?php echo $product['price']; ?></div>

                <!-- VIEW IN CATALOG -->
                <a class="view-btn"
                   href="http://localhost:8080/mobile_accessories/product-catalog.jsp?highlight=<?php
                        echo urlencode($product['name']);
                   ?>">
                    View in Catalog
                </a>
            </div>
        <?php } ?>
    </div>
<?php } ?>

</body>
</html>