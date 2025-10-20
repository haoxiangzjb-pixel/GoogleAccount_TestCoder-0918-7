<?php
/**
 * Form Processing Script
 * Handles form submission, validates input, sanitizes data, and processes it
 */

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Define allowed methods
$allowed_methods = ['GET', 'POST'];
if (!in_array($_SERVER['REQUEST_METHOD'], $allowed_methods)) {
    http_response_code(405);
    die('Method not allowed');
}

// Initialize variables
$errors = [];
$success = false;
$form_data = [];

// Process form if submitted via POST
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Sanitize and validate form data
    $form_data = [
        'name' => sanitize_input($_POST['name'] ?? ''),
        'email' => sanitize_input($_POST['email'] ?? ''),
        'message' => sanitize_input($_POST['message'] ?? ''),
        'subject' => sanitize_input($_POST['subject'] ?? '')
    ];

    // Validation
    if (empty($form_data['name'])) {
        $errors[] = 'Name is required';
    } elseif (strlen($form_data['name']) < 2) {
        $errors[] = 'Name must be at least 2 characters long';
    }

    if (empty($form_data['email'])) {
        $errors[] = 'Email is required';
    } elseif (!filter_var($form_data['email'], FILTER_VALIDATE_EMAIL)) {
        $errors[] = 'Invalid email format';
    }

    if (empty($form_data['subject'])) {
        $errors[] = 'Subject is required';
    } elseif (strlen($form_data['subject']) < 3) {
        $errors[] = 'Subject must be at least 3 characters long';
    }

    if (empty($form_data['message'])) {
        $errors[] = 'Message is required';
    } elseif (strlen($form_data['message']) < 10) {
        $errors[] = 'Message must be at least 10 characters long';
    }

    // If no errors, process the form
    if (empty($errors)) {
        // Here you would typically save to database, send email, etc.
        // For this example, we'll just simulate processing
        $success = process_form($form_data);
        
        if (!$success) {
            $errors[] = 'An error occurred while processing your form';
        }
    }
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
 * Process the form data
 * In a real application, this might save to a database or send an email
 */
function process_form($data) {
    // Simulate form processing
    // In a real application, you might:
    // - Save to database
    // - Send an email
    // - Write to a file
    // - Call an API
    
    // For demonstration, we'll just return true to indicate success
    return true;
}

?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Form Handler</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 600px; margin: 50px auto; padding: 20px; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; font-weight: bold; }
        input, textarea { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; }
        textarea { height: 120px; resize: vertical; }
        button { background-color: #4CAF50; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; }
        button:hover { background-color: #45a049; }
        .error { color: red; margin-bottom: 10px; }
        .success { color: green; margin-bottom: 10px; }
    </style>
</head>
<body>
    <h1>Contact Form</h1>
    
    <?php if (!empty($errors)): ?>
        <div class="error">
            <p><strong>Please fix the following errors:</strong></p>
            <ul>
                <?php foreach ($errors as $error): ?>
                    <li><?php echo htmlspecialchars($error); ?></li>
                <?php endforeach; ?>
            </ul>
        </div>
    <?php endif; ?>
    
    <?php if ($success): ?>
        <div class="success">
            <p><strong>Form submitted successfully!</strong></p>
        </div>
    <?php endif; ?>
    
    <form method="post" action="">
        <div class="form-group">
            <label for="name">Name *</label>
            <input type="text" id="name" name="name" value="<?php echo htmlspecialchars($form_data['name'] ?? ''); ?>" required>
        </div>
        
        <div class="form-group">
            <label for="email">Email *</label>
            <input type="email" id="email" name="email" value="<?php echo htmlspecialchars($form_data['email'] ?? ''); ?>" required>
        </div>
        
        <div class="form-group">
            <label for="subject">Subject *</label>
            <input type="text" id="subject" name="subject" value="<?php echo htmlspecialchars($form_data['subject'] ?? ''); ?>" required>
        </div>
        
        <div class="form-group">
            <label for="message">Message *</label>
            <textarea id="message" name="message" required><?php echo htmlspecialchars($form_data['message'] ?? ''); ?></textarea>
        </div>
        
        <button type="submit">Submit</button>
    </form>
</body>
</html>