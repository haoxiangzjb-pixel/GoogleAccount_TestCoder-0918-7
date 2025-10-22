<?php
// PHP script to handle form processing
// This script processes form data and saves it to a file

// Function to generate a random string
function generateRandomString($length = 10) {
    $characters = '0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
    $randomString = '';
    for ($i = 0; $i < $length; $i++) {
        $randomString .= $characters[rand(0, strlen($characters) - 1)];
    }
    return $randomString;
}

// Check if form was submitted
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Collect form data
    $formData = array();
    
    // Process all POST data
    foreach ($_POST as $key => $value) {
        $formData[$key] = htmlspecialchars($value, ENT_QUOTES, 'UTF-8');
    }
    
    // Create a random filename
    $randomFileName = "form_data_" . generateRandomString() . ".txt";
    $filePath = $randomFileName;
    
    // Save form data to file
    $dataToSave = "Form Submission Data:\n";
    $dataToSave .= "Date: " . date('Y-m-d H:i:s') . "\n";
    $dataToSave .= "------------------------\n";
    
    foreach ($formData as $field => $value) {
        $dataToSave .= "$field: $value\n";
    }
    
    $dataToSave .= "\n";
    
    // Write to file
    if (file_put_contents($filePath, $dataToSave)) {
        echo "<h2>Form submitted successfully!</h2>";
        echo "<p>Data saved to file: <strong>$randomFileName</strong></p>";
        echo "<p>File contents:</p>";
        echo "<pre>$dataToSave</pre>";
    } else {
        echo "<p>Error: Could not save data to file.</p>";
    }
} else {
    // Display a simple form for testing
    echo '<!DOCTYPE html>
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
    </html>';
}
?>