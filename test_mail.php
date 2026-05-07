<?php
include('mail_config.php');

$test_email = "your-personal-email@gmail.com"; // Replace with your actual email to check
$subject = "SewaSathi Connection Test";
$message = "<h1>It Works!</h1><p>This is a test email from your SewaSathi project.</p>";

if(sendEmail($test_email, $subject, $message)) {
    echo "Success! Check your inbox (and spam folder).";
} else {
    echo "Email failed. Check your App Password and file paths.";
}
?>