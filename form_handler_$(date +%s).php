<?php
/**
 * Form Processing Script
 * Handles form submission, validates input, sanitizes data, and saves to a file
 */

// Generate a random filename for the script
$random_filename = 'form_handler_' . time() . '_' . rand(1000, 9999) . '.php';

// Process form data when form is submitted
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Define allowed fields to prevent processing unexpected data
    $allowed_fields = ['name', 'email', 'message', 'subject'];
    
    // Initialize an array to store sanitized form data
    $form_data = array();
    
    // Process each allowed field
    foreach ($allowed_fields as $field) {
        if (isset($_POST[$field])) {
            // Sanitize input data
            $form_data[$field] = sanitize_input($_POST[$field]);
        }
    }
    
    // Validate required fields
    $errors = array();
    
    if (empty($form_data['name'])) {
        $errors[] = "Name is required.";
    }
    
    if (empty($form_data['email'])) {
        $errors[] = "Email is required.";
    } elseif (!filter_var($form_data['email'], FILTER_VALIDATE_EMAIL)) {
        $errors[] = "Invalid email format.";
    }
    
    if (empty($form_data['message'])) {
        $errors[] = "Message is required.";
    }
    
    // If no errors, save the data
    if (empty($errors)) {
        $result = save_form_data($form_data);
        
        if ($result) {
            echo "<h2>Form submitted successfully!</h2>";
            echo "<p>Thank you, " . htmlspecialchars($form_data['name']) . ", for your message.</p>";
        } else {
            echo "<h2>Error saving form data!</h2>";
            echo "<p>Please try again later.</p>";
        }
    } else {
        // Display errors
        echo "<h2>Please fix the following errors:</h2><ul>";
        foreach ($errors as $error) {
            echo "<li>" . htmlspecialchars($error) . "</li>";
        }
        echo "</ul>";
        echo '<a href="#" onclick="history.back()">Go back to form</a>';
    }
} else {
    // Display the form if no POST data
    display_form();
}

/**
 * Sanitize input data
 */
function sanitize_input($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

/**
 * Save form data to a file
 */
function save_form_data($data) {
    $timestamp = date('Y-m-d H:i:s');
    $entry = "Time: $timestamp\n";
    foreach ($data as $key => $value) {
        $entry .= ucfirst($key) . ": " . $value . "\n";
    }
    $entry .= "---\n\n";
    
    // Save to a data file
    $file = 'form_submissions.txt';
    return file_put_contents($file, $entry, FILE_APPEND | LOCK_EX) !== false;
}

/**
 * Display the HTML form
 */
function display_form() {
?>
<!DOCTYPE html>
<html>
<head>
    <title>Sample Form</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 600px; margin: 0 auto; padding: 20px; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; font-weight: bold; }
        input, textarea { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; }
        textarea { height: 100px; }
        button { background-color: #4CAF50; color: white; padding: 10px 15px; border: none; border-radius: 4px; cursor: pointer; }
        button:hover { background-color: #45a049; }
    </style>
</head>
<body>
    <h1>Contact Form</h1>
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
            <label for="subject">Subject:</label>
            <input type="text" id="subject" name="subject">
        </div>
        
        <div class="form-group">
            <label for="message">Message:</label>
            <textarea id="message" name="message" required></textarea>
        </div>
        
        <button type="submit">Submit</button>
    </form>
</body>
</html>
<?php
}
?>