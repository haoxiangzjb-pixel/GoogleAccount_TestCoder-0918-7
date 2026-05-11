<?php
/**
 * MySQL Database Connection Script
 * This script demonstrates how to connect to a MySQL database using PDO.
 */

// Database configuration
$host = 'localhost';
$dbname = 'your_database_name';
$username = 'your_username';
$password = 'your_password';
$charset = 'utf8mb4';

// Data Source Name (DSN)
$dsn = "mysql:host=$host;dbname=$dbname;charset=$charset";

// PDO options for secure connection
$options = [
    PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,  // Throw exceptions on errors
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,        // Fetch results as associative arrays
    PDO::ATTR_EMULATE_PREPARES   => false,                   // Use native prepared statements
];

try {
    // Create a new PDO instance (connect to the database)
    $pdo = new PDO($dsn, $username, $password, $options);
    
    // Connection successful
    echo "Successfully connected to the MySQL database!\n";
    
    // Example: You can now perform database operations
    // $stmt = $pdo->query("SELECT VERSION()");
    // $version = $stmt->fetch();
    // echo "MySQL Version: " . $version['VERSION()'] . "\n";
    
} catch (PDOException $e) {
    // Handle connection errors
    echo "Database connection failed: " . $e->getMessage() . "\n";
    exit(1);
}
?>
