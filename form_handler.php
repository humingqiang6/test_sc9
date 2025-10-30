<?php
// PHP script to handle form processing
// This script processes form data and saves it to a file

// Function to generate a random filename
function generateRandomFilename($extension = 'txt') {
    $characters = '0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
    $randomString = '';
    for ($i = 0; $i < 10; $i++) {
        $randomString .= $characters[rand(0, strlen($characters) - 1)];
    }
    return $randomString . '.' . $extension;
}

// Check if form was submitted
if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    // Collect form data
    $formData = array();
    
    // Process all POST data
    foreach ($_POST as $key => $value) {
        $formData[$key] = htmlspecialchars($value, ENT_QUOTES, 'UTF-8');
    }
    
    // Generate a random filename for saving the form data
    $randomFileName = '/workspace/' . generateRandomFilename('txt');
    
    // Save form data to the randomly named file
    $fileContent = "Form Data Submission - " . date('Y-m-d H:i:s') . "\n";
    $fileContent .= "----------------------------------------\n";
    
    foreach ($formData as $field => $value) {
        $fileContent .= $field . ": " . $value . "\n";
    }
    
    $fileContent .= "----------------------------------------\n";
    
    // Write to file
    file_put_contents($randomFileName, $fileContent);
    
    // Success message
    echo "<h2>Form processed successfully!</h2>";
    echo "<p>Form data saved to: <strong>" . basename($randomFileName) . "</strong></p>";
    echo "<p>Data saved at: " . date('Y-m-d H:i:s') . "</p>";
    
    // Display the submitted data
    echo "<h3>Submitted Data:</h3><ul>";
    foreach ($formData as $field => $value) {
        echo "<li><strong>" . $field . ":</strong> " . $value . "</li>";
    }
    echo "</ul>";
    
} else {
    // Display a sample form for testing
    echo '<h2>Sample Form for Testing</h2>';
    echo '<form method="POST" action="">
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
          </form>';
}
?>