<?php
// MySQL Database Connection Script

// Database configuration variables
$host = 'localhost';          // Database host
$db_name = 'your_database';   // Database name
$db_user = 'your_username';   // Database username
$db_pass = 'your_password';   // Database password
$charset = 'utf8mb4';         // Character set

// DSN (Data Source Name) for PDO connection
$dsn = "mysql:host=$host;dbname=$db_name;charset=$charset";

// Options for PDO connection
$options = [
    PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
    PDO::ATTR_EMULATE_PREPARES   => false,
];

try {
    // Create PDO connection
    $pdo = new PDO($dsn, $db_user, $db_pass, $options);
    echo "Successfully connected to the database!";
    
    // Optional: Test the connection with a simple query
    $test_query = $pdo->query('SELECT 1');
    if ($test_query) {
        echo "\nDatabase connection verified.";
    }
    
} catch (PDOException $e) {
    // Handle connection errors
    echo "Connection failed: " . $e->getMessage();
    exit(1); // Exit script if connection fails
}

// At the end of the script, you can use $pdo for database operations
// Remember to set the variables ($host, $db_name, $db_user, $db_pass) with actual values
?>