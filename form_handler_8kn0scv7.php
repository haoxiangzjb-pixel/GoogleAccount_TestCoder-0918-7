<?php
// PHP script to handle form processing
// This script demonstrates how to process form data safely

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Function to sanitize input data
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Check if form was submitted via POST
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    
    // Process form fields (example fields: name, email, message)
    $name = isset($_POST["name"]) ? sanitizeInput($_POST["name"]) : "";
    $email = isset($_POST["email"]) ? sanitizeInput($_POST["email"]) : "";
    $message = isset($_POST["message"]) ? sanitizeInput($_POST["message"]) : "";
    
    // Validation example
    $errors = [];
    
    if (empty($name)) {
        $errors[] = "Name is required";
    }
    
    if (empty($email)) {
        $errors[] = "Email is required";
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = "Invalid email format";
    }
    
    if (empty($message)) {
        $errors[] = "Message is required";
    }
    
    // If no errors, process the data
    if (empty($errors)) {
        
        // Here you would typically save to database, send email, etc.
        // For this example, we'll just save to a file
        
        $data = "Name: " . $name . "\n";
        $data .= "Email: " . $email . "\n";
        $data .= "Message: " . $message . "\n";
        $data .= "Submitted at: " . date("Y-m-d H:i:s") . "\n";
        $data .= "------------------------\n";
        
        // Save to file
        $filename = "form_submissions.txt";
        file_put_contents($filename, $data, FILE_APPEND | LOCK_EX);
        
        // Success message
        echo "<h2>Form Submitted Successfully!</h2>";
        echo "<p>Thank you, <strong>" . $name . "</strong>, for your message.</p>";
        echo "<p>We'll contact you at <strong>" . $email . "</strong> soon.</p>";
        
    } else {
        // Display errors
        echo "<h2>There were errors with your submission:</h2>";
        echo "<ul>";
        foreach ($errors as $error) {
            echo "<li>" . $error . "</li>";
        }
        echo "</ul>";
        echo '<a href="#" onclick="window.history.back();">Go back and fix errors</a>';
    }
    
} else {
    // If not POST, show a simple form for testing
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Sample Form</title>
        <style>
            body { font-family: Arial, sans-serif; max-width: 600px; margin: 50px auto; }
            .form-group { margin-bottom: 15px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input, textarea { width: 100%; padding: 8px; box-sizing: border-box; }
            button { background: #007cba; color: white; padding: 10px 20px; border: none; cursor: pointer; }
            button:hover { background: #005a87; }
        </style>
    </head>
    <body>
        <h1>Sample Form</h1>
        <form method="post" action="">
            <div class="form-group">
                <label for="name">Name:</label>
                <input type="text" id="name" name="name" required>
            </div>
            
            <div class="form-group">
                <label for="email">Email:</label>
                <input type="email" id="email" name="email" required>
            </div>
            
            <div class="form-group">
                <label for="message">Message:</label>
                <textarea id="message" name="message" rows="5" required></textarea>
            </div>
            
            <button type="submit">Submit</button>
        </form>
    </body>
    </html>
    <?php
}
?>