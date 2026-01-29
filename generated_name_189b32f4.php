<?php
/**
 * PHP script to connect to a MySQL database
 * 
 * Database configuration:
 * - Host: localhost
 * - Username: your_username
 * - Password: your_password
 * - Database: your_database
 */

// Database configuration
$host = 'localhost';
$username = 'your_username';
$password = 'your_password';
$database = 'your_database';

// Create connection
$conn = new mysqli($host, $username, $password, $database);

// Check connection
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

echo "Connected successfully to MySQL database: " . $database . "\n";

// Example: Perform a simple query
$sql = "SELECT 1 as test";
$result = $conn->query($sql);

if ($result && $result->num_rows > 0) {
    echo "Query executed successfully.\n";
} else {
    echo "Query returned no results.\n";
}

// Close connection
$conn->close();
?>
