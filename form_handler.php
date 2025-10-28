<?php
/**
 * Form Processing Script
 * Handles form submission and processes the data
 */

// Check if form was submitted
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Process form data
    $formData = [];
    
    // Example: Process common form fields
    if (isset($_POST['name'])) {
        $formData['name'] = htmlspecialchars($_POST['name']);
    }
    
    if (isset($_POST['email'])) {
        $formData['email'] = filter_var($_POST['email'], FILTER_SANITIZE_EMAIL);
    }
    
    if (isset($_POST['message'])) {
        $formData['message'] = htmlspecialchars($_POST['message']);
    }
    
    // Additional fields can be processed here
    
    // Validate required fields
    $errors = [];
    if (empty($formData['name'])) {
        $errors[] = "Name is required";
    }
    
    if (empty($formData['email']) || !filter_var($formData['email'], FILTER_VALIDATE_EMAIL)) {
        $errors[] = "Valid email is required";
    }
    
    // If no errors, process the data
    if (empty($errors)) {
        // Example: Save to file, database, or send email
        $timestamp = date('Y-m-d H:i:s');
        $logEntry = "[$timestamp] Form submission from {$formData['name']} ({$formData['email']}): {$formData['message']}\n";
        
        // Append to a log file (or you could save to database)
        file_put_contents('form_submissions.log', $logEntry, FILE_APPEND | LOCK_EX);
        
        // Success response
        $successMessage = "Form submitted successfully!";
    }
}

// Generate a random filename for this script
$randomFileName = 'form_handler_' . bin2hex(random_bytes(8)) . '.php';
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Form Handler</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 600px; margin: 0 auto; padding: 20px; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; font-weight: bold; }
        input, textarea { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; }
        button { background-color: #4CAF50; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; }
        button:hover { background-color: #45a049; }
        .error { color: red; margin-bottom: 10px; }
        .success { color: green; margin-bottom: 10px; }
    </style>
</head>
<body>
    <h1>Form Handler Example</h1>
    
    <?php if (isset($errors) && !empty($errors)): ?>
        <div class="error">
            <ul>
                <?php foreach ($errors as $error): ?>
                    <li><?php echo $error; ?></li>
                <?php endforeach; ?>
            </ul>
        </div>
    <?php endif; ?>
    
    <?php if (isset($successMessage)): ?>
        <div class="success"><?php echo $successMessage; ?></div>
    <?php endif; ?>
    
    <form method="POST" action="">
        <div class="form-group">
            <label for="name">Name:</label>
            <input type="text" id="name" name="name" value="<?php echo isset($formData['name']) ? $formData['name'] : ''; ?>" required>
        </div>
        
        <div class="form-group">
            <label for="email">Email:</label>
            <input type="email" id="email" name="email" value="<?php echo isset($formData['email']) ? $formData['email'] : ''; ?>" required>
        </div>
        
        <div class="form-group">
            <label for="message">Message:</label>
            <textarea id="message" name="message" rows="5"><?php echo isset($formData['message']) ? $formData['message'] : ''; ?></textarea>
        </div>
        
        <button type="submit">Submit</button>
    </form>
    
    <p><strong>Random filename for this script:</strong> <?php echo $randomFileName; ?></p>
</body>
</html>