<?php
/**
 * MySQL Database Connection Script
 * This script demonstrates how to connect to a MySQL database using PHP
 */

// Database configuration
$host = 'localhost';        // Hostname of the MySQL server
$username = 'your_username'; // MySQL username
$password = 'your_password'; // MySQL password
$database = 'your_database'; // Database name
$port = 3306;              // Port number (default is 3306)

try {
    // Create a new PDO instance
    $pdo = new PDO("mysql:host=$host;port=$port;dbname=$database", $username, $password);
    
    // Set the PDO error mode to exception
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    
    // Optional: Set character set
    $pdo->exec("SET CHARACTER SET utf8");
    
    echo "Connected successfully to MySQL database!\n";
    
    // You can now use $pdo for database operations
    // Example: $result = $pdo->query("SELECT * FROM your_table");
    
} catch(PDOException $e) {
    // Handle connection errors
    echo "Connection failed: " . $e->getMessage() . "\n";
    exit(1);
}

// Close the connection when done (optional, as it will close automatically at the end of the script)
// $pdo = null;
?>