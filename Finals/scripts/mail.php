<?php
include('cred/1connect.php');
include('../api/snippets/php_debug.php');

// Suplier id where mail is sent
$supid = 1;

// Fetch supplier email
$result = $conn->query("SELECT mail 
    FROM supplier 
    WHERE id = $supid
");

// if no result for supplier id thed kill process
if (!$result) {
    die("Error executing query: " . $conn->error);
}

$row = $result->fetch_assoc();

// if supplier id is invalid
if (!$row) {
    die("Defined supplier not found");
}

// get response from query for supplier id and put it in variable mail
$mail = $row['mail'];

// Main query that is sent to supplier
$result = $conn->query("SELECT
inventory_status.name,
(min_max.max - inventory_status.total_quantity) AS 'qty'
FROM
inventory_status
LEFT JOIN min_max ON inventory_status.id = min_max.item_id
WHERE
inventory_status.supplier_id = $supid AND inventory_status.total_quantity <= min_max.min AND inventory_status.total_quantity != min_max.max
");

// if no response then kill process
if (!$result) {
    die("Error executing query: " . $conn->error);
}

// Initialize an empty string to hold the concatenated results
$status = "";


// Initialize the HTML table string
$htmlTable = "<table border='1' cellspacing='0' cellpadding='5'>";
$htmlTable .= "<tr><th>Kasett</th><th>Kogus</th></tr>";

// Loop through all rows and append them to the table
while ($row = $result->fetch_assoc()) {
    $htmlTable .= "<tr><td>" . $row['name'] . "</td><td>" . $row['qty'] . "</td></tr>";
}

// Close the table
$htmlTable .= "</table>";

// Check if any status was found
if (empty($htmlTable)) {
    die("No status found for defined supplier");
}

// Sender and recipient details
$sender = "ink-status@jeldwen.com";
$recipient = $mail;


// Email content
$subject = "Jeld-Wen Printeri Tarvikute Staatus";
$body = "Tere<br><br>Palun tarnida juurde neid tooteid:<br><br>" . $htmlTable;

// Convert email body to a format suitable for SMTP
$body = str_replace("\n.", "\n..", $body);
$body = str_replace("\n", "\r\n", $body);

// Headers
$headers = "From: $sender\r\n";
$headers .= "MIME-Version: 1.0\r\n";
$headers .= "Content-Type: text/html; charset=UTF-8\r\n"; // Set content type to HTML
// Convert headers to a format suitable for SMTP
$headers = str_replace("\n", "\r\n", $headers);

// Open a socket connection to the SMTP server
$smtp_server = "eusmtp02";
$smtp_port = 25;
$smtp_connection = fsockopen($smtp_server, $smtp_port);

if (!$smtp_connection) {
    die("Failed to connect to SMTP server");
}

// Send the SMTP commands
fwrite($smtp_connection, "HELO $smtp_server\r\n");
$response = fgets($smtp_connection, 4096);

fwrite($smtp_connection, "MAIL FROM:<$sender>\r\n");
$response = fgets($smtp_connection, 4096);

fwrite($smtp_connection, "RCPT TO:<$recipient>\r\n");
$response = fgets($smtp_connection, 4096);

fwrite($smtp_connection, "DATA\r\n");
$response = fgets($smtp_connection, 4096);

fwrite($smtp_connection, "Subject: $subject\r\n");
fwrite($smtp_connection, "$headers\r\n");
fwrite($smtp_connection, "$body\r\n");
fwrite($smtp_connection, ".\r\n");
$response = fgets($smtp_connection, 4096);

fwrite($smtp_connection, "QUIT\r\n");
$response = fgets($smtp_connection, 4096);

// Close the socket connection
fclose($smtp_connection);

// Close the database connection
$conn->close();

// Status message on php file
echo "Email sent successfully" . '<br>' . $status;
