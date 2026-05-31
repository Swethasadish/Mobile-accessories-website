<?php
$host = "localhost";
$port = "3306";
$username = "root";
$password = "sitaram2**5";
$database = "mobile_accessories";

$conn = new mysqli($host, $username, $password, $database, $port);

if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}
?>