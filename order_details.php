<?php
    include("../includes/config.php");
    session_start();
    
    if(!isset($_SESSION['customer_login']) || $_SESSION['customer_login'] !== true) {
        header('Location:login.php');
        exit;
    }
    
    $customer_id = $_SESSION['customer_id'];
    
    if(!isset($_GET['id'])) {
        header('Location:view_orders.php');
        exit;
    }
    
    $order_id = mysqli_real_escape_string($con, $_GET['id']);
    
    // Get order details
    $query_order = "SELECT co.*, r.username as retailer_name, r.phone as retailer_phone, 
                           r.email as retailer_email, r.address as retailer_address 
                    FROM customer_orders co 
                    LEFT JOIN retailer r ON co.retailer_id = r.retailer_id 
                    WHERE co.customer_order_id='$order_id' AND co.customer_id='$customer_id'";
    $result_order = mysqli_query($con, $query_order);
    
    if(mysqli_num_rows($result_order) == 0) {
        header('Location:view_orders.php');
        exit;
    }
    
    $order_data = mysqli_fetch_array($result_order);
    
    // Get order items
    $query_items = "SELECT oi.*, p.pro_name, m.man_name 
                   FROM customer_order_items oi 
                   LEFT JOIN products p ON oi.product_id = p.pro_id 
                   LEFT JOIN manufacturer m ON p.manufacturer_id = m.man_id 
                   WHERE oi.customer_order_id='$order_id'";
    $result_items = mysqli_query($con, $query_items);
?>
<!DOCTYPE html>
<html>
<head>
    <title>Order Details</title>
    <link rel="stylesheet" href="../includes/main_style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">
    <script src="https://pay.google.com/gp/p/js/pay.js"></script>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    
</head>
<script type="text/javascript">     
        function PrintDiv() {    
           var divToPrint = document.getElementById('divToPrint');
           var popupWin = window.open('', '_blank', 'width=300,height=300');
           popupWin.document.open();
           popupWin.document.write('<html><body onload="window.print()">' + divToPrint.innerHTML + '</html>');
            popupWin.document.close();
                }
     </script>

<body>
    <?php 
        include("../includes/header.inc.php");
        include("../includes/nav_customer.inc.php");
        include("../includes/aside_customer.inc.php");
    ?>
    <div class="main-content" id="divToPrint">
    <style>
        @media print {
        .noprint{
            display: none;
        }
    }
    </style>
        <h2>Order Details - #<?php echo $order_id; ?></h2>
        <div class="order-details-section">
            <!-- Order Summary -->
            <div class="order-summary">
                <h3>Order Information</h3>
                <table class="info-table">
                    <tr>
                        <th>Order Date:</th>
                        <td><?php echo date("d-m-Y H:i", strtotime($order_data['order_date'])); ?></td>
                    </tr>
                    <tr>
                        <th>Status:</th>
                        <td>
                            <?php
                                if($order_data['status'] == 0) {
                                    echo "<span class='status-pending'>Pending</span>";
                                } else {
                                    echo "<span class='status-completed'>Completed</span>";
                                }
                            ?>
                        </td>
                    </tr>
                    <tr>
                        <th>Total Amount:</th>
                        <td>₹<?php echo number_format($order_data['total_amount'], 2); ?></td>
                    </tr>
                </table>
                
                <h3>Retailer Information</h3>
                <table class="info-table">
                    <tr>
                        <th>Name:</th>
                        <td><?php echo $order_data['retailer_name']; ?></td>
                    </tr>
                    <tr>
                        <th>Phone:</th>
                        <td><?php echo $order_data['retailer_phone']; ?></td>
                    </tr>
                    <tr>
                        <th>Email:</th>
                        <td><?php echo $order_data['retailer_email']; ?></td>
                    </tr>
                    <tr>
                        <th>Address:</th>
                        <td><?php echo $order_data['retailer_address']; ?></td>
                    </tr>
                </table>
            </div>
            
            <!-- Order Items -->
            <div class="order-items">
                <h3>Order Items</h3>
                <table class="table_displayData">
                    <tr>
                        <th>Product</th>
                        <th>Manufacturer</th>
                        <th>Quantity</th>
                        <th>Price</th>
                        <th>Subtotal</th>
                    </tr>
                    <?php while($row_item = mysqli_fetch_array($result_items)) { ?>
                    <tr>
                        <td><?php echo $row_item['pro_name']; ?></td>
                        <td><?php echo $row_item['man_name']; ?></td>
                        <td><?php echo $row_item['quantity']; ?></td>
                        <td>₹<?php echo number_format($row_item['price'], 2); ?></td>
                        <td>₹<?php echo number_format($row_item['price'] * $row_item['quantity'], 2); ?></td>
                    </tr>
                    <?php } ?>
                    <tr class="total-row">
                        <td colspan="4" align="right"><strong>Total:</strong></td>
                        <td><strong>₹<?php echo number_format($order_data['total_amount'], 2); ?></strong></td>
                    </tr>
                </table>
            </div>
            
            <div class="actions noprint">
                <a href="view_orders.php" class="back-button">Back to Orders</a>
                <?php if($order_data['status'] == 0) { ?>
                    <button onclick="PrintDiv();return false" class="print-button">Print Order</button>
                    <div id="container"></div>
                <?php } ?>
            </div>
        </div>
    </div>

    <?php if($order_data['status'] == 0) { ?>
    <script>
        const baseRequest = {
            apiVersion: 2,
            apiVersionMinor: 0
        };

        const tokenizationSpecification = {
            type: 'PAYMENT_GATEWAY',
            parameters: {
                gateway: 'example',
                gatewayMerchantId: 'YOUR_GATEWAY_MERCHANT_ID'
            }
        };

        const allowedCardNetworks = ["AMEX", "DISCOVER", "INTERAC", "JCB", "MASTERCARD", "VISA"];
        const allowedCardAuthMethods = ["PAN_ONLY", "CRYPTOGRAM_3DS"];

        const baseCardPaymentMethod = {
            type: 'CARD',
            parameters: {
                allowedAuthMethods: allowedCardAuthMethods,
                allowedCardNetworks: allowedCardNetworks
            }
        };

        const cardPaymentMethod = Object.assign(
            {tokenizationSpecification: tokenizationSpecification},
            baseCardPaymentMethod
        );

        let paymentsClient = null;

        function getGoogleIsReadyToPayRequest() {
            return Object.assign({}, baseRequest, {
                allowedPaymentMethods: [baseCardPaymentMethod]
            });
        }

        function getGooglePaymentDataRequest() {
            const paymentDataRequest = Object.assign({}, baseRequest);
            paymentDataRequest.allowedPaymentMethods = [cardPaymentMethod];
            paymentDataRequest.transactionInfo = {
                totalPriceStatus: 'FINAL',
                totalPrice: '<?php echo $order_data['total_amount']; ?>',
                currencyCode: 'INR',
                countryCode: 'IN'
            };
            paymentDataRequest.merchantInfo = {
                merchantName: 'Your Store Name',
                merchantId: 'YOUR_MERCHANT_ID'
            };
            return paymentDataRequest;
        }

        function onGooglePayLoaded() {
            const paymentsClient = new google.payments.api.PaymentsClient({
                environment: 'TEST' // Change to 'PRODUCTION' when going live
            });

            paymentsClient.isReadyToPay(getGoogleIsReadyToPayRequest())
                .then(function(response) {
                    if (response.result) {
                        const button = paymentsClient.createButton({
                            onClick: onGooglePaymentButtonClicked,
                            allowedPaymentMethods: [baseCardPaymentMethod]
                        });
                        document.getElementById('container').appendChild(button);
                    }
                })
                .catch(function(err) {
                    console.error('Error determining readiness to pay: ', err);
                });
        }

        function onGooglePaymentButtonClicked() {
            const paymentsClient = new google.payments.api.PaymentsClient({
                environment: 'TEST' // Change to 'PRODUCTION' when going live
            });

            paymentsClient.loadPaymentData(getGooglePaymentDataRequest())
                .then(function(paymentData) {
                    // Handle successful payment
                    processPayment(paymentData);
                })
                .catch(function(err) {
                    console.error('Error processing payment: ', err);
                });
        }

        function processPayment(paymentData) {
            // Send payment token to your server
            fetch('process-gpay-payment.php', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify({
                    paymentData: paymentData,
                    orderId: '<?php echo $order_id; ?>'
                })
            })
            .then(response => response.json())
            .then(data => {
                if (data.success) {
                    window.location.href = 'order_details.php?id=<?php echo $order_id; ?>&payment_success=1';
                } else {
                    alert('Payment failed: ' + data.message);
                }
            })
            .catch(error => {
                console.error('Error:', error);
                alert('Payment processing failed');
            });
        }

        // Load Google Pay button
        window.onload = function() {
            onGooglePayLoaded();
        };
    </script>
    <?php } ?>
    
    <?php include("../includes/footer.inc.php"); ?>
</body>
</html> 