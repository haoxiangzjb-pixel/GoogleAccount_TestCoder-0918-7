<?php
// PHP script to handle form processing
// This script processes form data and saves it to a file

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Collect form data
    $name = isset($_POST['name']) ? htmlspecialchars($_POST['name']) : '';
    $email = isset($_POST['email']) ? htmlspecialchars($_POST['email']) : '';
    $message = isset($_POST['message']) ? htmlspecialchars($_POST['message']) : '';
    
    // Validate required fields
    if (empty($name) || empty($email)) {
        http_response_code(400);
        echo "Name and email are required fields.";
        exit;
    }
    
    // Basic email validation
    if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        http_response_code(400);
        echo "Invalid email format.";
        exit;
    }
    
    // Prepare data for saving
    $data = [
        'name' => $name,
        'email' => $email,
        'message' => $message,
        'timestamp' => date('Y-m-d H:i:s')
    ];
    
    // Create a unique filename with timestamp and random component
    $random_filename = 'form_data_' . date('Y-m-d_H-i-s') . '_' . bin2hex(random_bytes(4)) . '.json';
    
    // Save form data to file
    $file_path = __DIR__ . '/' . $random_filename;
    $json_data = json_encode($data, JSON_PRETTY_PRINT);
    
    if (file_put_contents($file_path, $json_data)) {
        echo "Form data successfully saved to: " . $random_filename;
    } else {
        http_response_code(500);
        echo "Error saving form data.";
    }
} else {
    // Display a simple form for testing
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Form Processing Example</title>
    </head>
    <body>
        <h2>Sample Form</h2>
        <form method="post" action="">
            <p>
                <label for="name">Name:</label><br>
                <input type="text" id="name" name="name" required>
            </p>
            <p>
                <label for="email">Email:</label><br>
                <input type="email" id="email" name="email" required>
            </p>
            <p>
                <label for="message">Message:</label><br>
                <textarea id="message" name="message"></textarea>
            </p>
            <p>
                <input type="submit" value="Submit">
            </p>
        </form>
    </body>
    </html>
    <?php
}
?>