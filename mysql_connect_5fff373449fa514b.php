<?php
/**
 * MySQL Database Connection Script
 * This script demonstrates how to connect to a MySQL database using PHP
 */

// Database configuration
$servername = "localhost"; // or your MySQL server address
$username = "your_username"; // your MySQL username
$password = "your_password"; // your MySQL password
$database = "your_database"; // your database name

try {
    // Create connection using MySQLi
    $conn = new mysqli($servername, $username, $password, $database);
    
    // Check connection
    if ($conn->connect_error) {
        throw new Exception("Connection failed: " . $conn->connect_error);
    }
    
    echo "Connected successfully to MySQL database using MySQLi\n";
    
    // Alternative: PDO connection
    $pdo = new PDO("mysql:host=$servername;dbname=$database", $username, $password);
    // Set the PDO error mode to exception
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    echo "Connected successfully to MySQL database using PDO\n";
    
    // Example query to test the connection
    $result = $conn->query("SELECT VERSION() as mysql_version");
    if ($result) {
        $row = $result->fetch_assoc();
        echo "MySQL Server Version: " . $row['mysql_version'] . "\n";
    }
    
    // Close connections
    $conn->close();
    $pdo = null;
    
} catch(PDOException $e) {
    echo "Connection failed (PDO): " . $e->getMessage() . "\n";
} catch(Exception $e) {
    echo "Connection failed (MySQLi): " . $e->getMessage() . "\n";
}

?>