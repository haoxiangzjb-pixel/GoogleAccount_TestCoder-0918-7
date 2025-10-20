<?php
// PHP script to handle form processing
// This script demonstrates how to process form data and save it

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Define the form processing function
function processForm() {
    // Check if the request method is POST
    if ($_SERVER['REQUEST_METHOD'] === 'POST') {
        // Initialize an array to store form data
        $formData = [];
        
        // Process each form field
        foreach ($_POST as $key => $value) {
            // Sanitize the input to prevent XSS
            $formData[$key] = htmlspecialchars(trim($value), ENT_QUOTES, 'UTF-8');
        }
        
        // Save form data to a file
        $filename = 'form_data_' . date('Y-m-d') . '.txt';
        $logEntry = date('Y-m-d H:i:s') . ' - ' . json_encode($formData) . "\n";
        file_put_contents($filename, $logEntry, FILE_APPEND | LOCK_EX);
        
        // Return success message
        return 'Form processed successfully! Data saved.';
    }
    
    // If not a POST request, show the form
    return showForm();
}

// Function to display the form
function showForm() {
    $html = '
    <!DOCTYPE html>
    <html>
    <head>
        <title>Form Handler</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 50px; }
            .form-container { max-width: 500px; margin: 0 auto; }
            .form-group { margin-bottom: 15px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input, textarea, select { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; }
            button { background-color: #4CAF50; color: white; padding: 10px 15px; border: none; border-radius: 4px; cursor: pointer; }
            button:hover { background-color: #45a049; }
        </style>
    </head>
    <body>
        <div class="form-container">
            <h2>Sample Form</h2>
            <form method="POST" action="">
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
                    <select id="subject" name="subject">
                        <option value="general">General Inquiry</option>
                        <option value="support">Support</option>
                        <option value="feedback">Feedback</option>
                        <option value="other">Other</option>
                    </select>
                </div>
                
                <div class="form-group">
                    <label for="message">Message:</label>
                    <textarea id="message" name="message" rows="5" required></textarea>
                </div>
                
                <button type="submit">Submit</button>
            </form>
        </div>
    </body>
    </html>';
    
    return $html;
}

// Call the processForm function to handle the request
echo processForm();
?>
