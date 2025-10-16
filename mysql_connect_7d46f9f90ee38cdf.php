<?php
/**
 * PHP Script to Connect to MySQL Database
 * This script demonstrates various ways to connect to a MySQL database
 */

// Method 1: Using MySQLi (Procedural)
function connectWithMySQLiProcedural() {
    $servername = "localhost";
    $username = "your_username";
    $password = "your_password";
    $database = "your_database";
    
    // Create connection
    $conn = mysqli_connect($servername, $username, $password, $database);
    
    // Check connection
    if (!$conn) {
        die("Connection failed: " . mysqli_connect_error());
    }
    echo "Connected successfully using MySQLi (Procedural)\n";
    
    // Close connection
    mysqli_close($conn);
}

// Method 2: Using MySQLi (Object-Oriented)
function connectWithMySQLiOOP() {
    $servername = "localhost";
    $username = "your_username";
    $password = "your_password";
    $database = "your_database";
    
    // Create connection
    $conn = new mysqli($servername, $username, $password, $database);
    
    // Check connection
    if ($conn->connect_error) {
        die("Connection failed: " . $conn->connect_error);
    }
    echo "Connected successfully using MySQLi (Object-Oriented)\n";
    
    // Close connection
    $conn->close();
}

// Method 3: Using PDO
function connectWithPDO() {
    $servername = "localhost";
    $username = "your_username";
    $password = "your_password";
    $database = "your_database";
    
    try {
        $pdo = new PDO("mysql:host=$servername;dbname=$database", $username, $password);
        // Set the PDO error mode to exception
        $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
        echo "Connected successfully using PDO\n";
    } catch(PDOException $e) {
        echo "Connection failed: " . $e->getMessage();
    }
}

// Uncomment the method you want to use:
// connectWithMySQLiProcedural();
// connectWithMySQLiOOP();
// connectWithPDO();

echo "MySQL connection script created successfully!\n";
?>