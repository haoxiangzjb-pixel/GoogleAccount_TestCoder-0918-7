<?php
// PHP script to handle form processing
// This script processes form data, validates it, and saves it to a file

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Define the target file for saving form data
$data_file = 'form_data.txt';

// Function to sanitize input data
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Check if the form was submitted using POST method
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Initialize an array to store form data
    $formData = array();
    
    // Process each form field if it exists
    if (isset($_POST['name'])) {
        $formData['name'] = sanitizeInput($_POST['name']);
    }
    
    if (isset($_POST['email'])) {
        $formData['email'] = sanitizeInput($_POST['email']);
        // Validate email format
        if (!filter_var($formData['email'], FILTER_VALIDATE_EMAIL)) {
            $errors[] = "Invalid email format";
        }
    }
    
    if (isset($_POST['message'])) {
        $formData['message'] = sanitizeInput($_POST['message']);
    }
    
    // If there are no validation errors, save the data
    if (empty($errors)) {
        // Prepare data for saving
        $output = "Name: " . $formData['name'] . "\n";
        $output .= "Email: " . $formData['email'] . "\n";
        $output .= "Message: " . $formData['message'] . "\n";
        $output .= "Submitted at: " . date('Y-m-d H:i:s') . "\n";
        $output .= "--------------------------\n";
        
        // Write the data to the file
        if (file_put_contents($data_file, $output, FILE_APPEND | LOCK_EX)) {
            $success_message = "Form data submitted successfully!";
        } else {
            $error_message = "Error saving form data.";
        }
    }
}

// Generate a random filename for this script
$random_filename = 'form_handler_' . bin2hex(random_bytes(8)) . '.php';
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Form Handler</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; background-color: #f4f4f4; }
        .container { max-width: 600px; margin: 0 auto; background-color: white; padding: 20px; border-radius: 5px; box-shadow: 0 0 10px rgba(0,0,0,0.1); }
        input[type=text], input[type=email], textarea { width: 100%; padding: 10px; margin: 10px 0; border: 1px solid #ddd; border-radius: 4px; }
        input[type=submit] { background-color: #4CAF50; color: white; padding: 12px 20px; border: none; border-radius: 4px; cursor: pointer; }
        input[type=submit]:hover { background-color: #45a049; }
        .message { padding: 10px; margin: 10px 0; border-radius: 4px; }
        .success { background-color: #dff0d8; color: #3c763d; border: 1px solid #d6e9c6; }
        .error { background-color: #f2dede; color: #a94442; border: 1px solid #ebccd1; }
    </style>
</head>
<body>
    <div class="container">
        <h2>Form Handler Script</h2>
        
        <?php if (isset($success_message)): ?>
            <div class="message success"><?php echo $success_message; ?></div>
        <?php endif; ?>
        
        <?php if (isset($error_message)): ?>
            <div class="message error"><?php echo $error_message; ?></div>
        <?php endif; ?>
        
        <?php if (isset($errors) && !empty($errors)): ?>
            <div class="message error">
                <?php foreach ($errors as $error): ?>
                    <p><?php echo $error; ?></p>
                <?php endforeach; ?>
            </div>
        <?php endif; ?>
        
        <form method="post" action="<?php echo htmlspecialchars($_SERVER["PHP_SELF"]); ?>">
            <label for="name">Name:</label>
            <input type="text" id="name" name="name" required>
            
            <label for="email">Email:</label>
            <input type="email" id="email" name="email" required>
            
            <label for="message">Message:</label>
            <textarea id="message" name="message" rows="5" required></textarea>
            
            <input type="submit" value="Submit">
        </form>
        
        <h3>About this script</h3>
        <p>This script handles form submissions, sanitizes input, validates data, and saves it to a file.</p>
        <p>Current script filename: <?php echo basename(__FILE__); ?></p>
        <p>Random filename generated: <?php echo $random_filename; ?></p>
    </div>
</body>
</html>