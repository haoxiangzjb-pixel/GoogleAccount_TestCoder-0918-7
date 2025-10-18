<?php
/**
 * Form Processing Script
 * Handles form submissions and saves data
 */

// Set content type
header('Content-Type: text/html; charset=utf-8');

// Define the form fields we expect
$expected_fields = ['name', 'email', 'message'];

// Function to sanitize input
function sanitize_input($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Function to validate email
function validate_email($email) {
    return filter_var($email, FILTER_VALIDATE_EMAIL);
}

// Check if the request method is POST
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $errors = [];
    $form_data = [];

    // Process each expected field
    foreach ($expected_fields as $field) {
        if (isset($_POST[$field])) {
            $value = sanitize_input($_POST[$field]);
            
            // Special validation for email
            if ($field === 'email' && !empty($value) && !validate_email($value)) {
                $errors[] = "Invalid email format for field: $field";
            }
            
            $form_data[$field] = $value;
        } else {
            // Check if required field is missing
            if ($field === 'name' || $field === 'email') { // Making name and email required
                $errors[] = "Missing required field: $field";
            } else {
                $form_data[$field] = '';
            }
        }
    }

    // If no errors, save the data
    if (empty($errors)) {
        // Save to a text file (in a real application, you might use a database)
        $data_to_save = date('Y-m-d H:i:s') . " - ";
        $data_to_save .= "Name: " . $form_data['name'] . ", ";
        $data_to_save .= "Email: " . $form_data['email'] . ", ";
        $data_to_save .= "Message: " . $form_data['message'];
        $data_to_save .= "\n";
        
        // Attempt to save to file
        $log_file = 'form_submissions.txt';
        if (file_put_contents($log_file, $data_to_save, FILE_APPEND | LOCK_EX)) {
            echo "<h2>Form submitted successfully!</h2>";
            echo "<p>Thank you, " . $form_data['name'] . ", for your message. We'll contact you at " . $form_data['email'] . ".</p>";
        } else {
            echo "<h2>Error saving form data</h2>";
            echo "<p>Your form was processed but could not be saved to the server.</p>";
        }
    } else {
        // Display errors
        echo "<h2>Form submission errors:</h2><ul>";
        foreach ($errors as $error) {
            echo "<li>" . htmlspecialchars($error) . "</li>";
        }
        echo "</ul>";
        echo '<p><a href="#" onclick="window.history.back(); return false;">Go back to form</a></p>';
    }
} else {
    // Display the form if accessed via GET
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Sample Form</title>
        <style>
            body { font-family: Arial, sans-serif; max-width: 600px; margin: 50px auto; padding: 20px; }
            .form-group { margin-bottom: 15px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input, textarea { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; }
            textarea { height: 100px; }
            input[type="submit"] { background-color: #4CAF50; color: white; padding: 12px 20px; border: none; cursor: pointer; }
            input[type="submit"]:hover { background-color: #45a049; }
        </style>
    </head>
    <body>
        <h1>Contact Form</h1>
        <form method="post" action="">
            <div class="form-group">
                <label for="name">Name *</label>
                <input type="text" id="name" name="name" required>
            </div>
            
            <div class="form-group">
                <label for="email">Email *</label>
                <input type="email" id="email" name="email" required>
            </div>
            
            <div class="form-group">
                <label for="message">Message</label>
                <textarea id="message" name="message" placeholder="Enter your message here..."></textarea>
            </div>
            
            <input type="submit" value="Submit">
        </form>
    </body>
    </html>
    <?php
}
?>