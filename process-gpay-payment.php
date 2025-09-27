<?php
include("../includes/config.php");
session_start();

if (!isset($_SESSION['customer_login']) || $_SESSION['customer_login'] !== true) {
    http_response_code(403);
    echo json_encode(['success' => false, 'message' => 'Unauthorized']);
    exit;
}

// Get POST data
$data = json_decode(file_get_contents('php://input'), true);
$order_id = mysqli_real_escape_string($con, $data['orderId']);
$payment_data = $data['paymentData'];

// Verify the order belongs to the customer
$query = "SELECT * FROM customer_orders WHERE customer_order_id='$order_id' AND customer_id='{$_SESSION['customer_id']}'";
$result = mysqli_query($con, $query);

if (mysqli_num_rows($result) == 0) {
    http_response_code(404);
    echo json_encode(['success' => false, 'message' => 'Order not found']);
    exit;
}

// Here you would typically:
// 1. Validate the payment with Google Pay API
// 2. Process the payment through your payment processor
// 3. Update your database with payment details

try {
    // Process payment (implement your payment processing logic here)
    
    // Update order status
    mysqli_query($con, "UPDATE customer_orders SET 
        status='1',
        payment_id='" . mysqli_real_escape_string($con, $payment_data['paymentMethodData']['tokenizationData']['token']) . "',
        payment_date=NOW() 
        WHERE customer_order_id='$order_id'");

    echo json_encode([
        'success' => true,
        'message' => 'Payment processed successfully'
    ]);
} catch (Exception $e) {
    http_response_code(500);
    echo json_encode([
        'success' => false,
        'message' => 'Payment processing failed'
    ]);
} 