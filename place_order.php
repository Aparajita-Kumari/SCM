<?php
    include("../includes/config.php");
    session_start();
    
    if(!isset($_SESSION['customer_login']) || $_SESSION['customer_login'] !== true) {
        header('Location:login.php');
        exit;
    }
    
    $customer_id = $_SESSION['customer_id'];
    
    // Get customer area
    $query_customer = "SELECT area_id FROM customer WHERE customer_id='$customer_id'";
    $result_customer = mysqli_query($con, $query_customer);
    $customer_data = mysqli_fetch_array($result_customer);
    $customer_area = $customer_data['area_id'];
    
    // Get retailers in customer's area
    $query_retailers = "SELECT * FROM retailer WHERE area_id='$customer_area'";
    $result_retailers = mysqli_query($con, $query_retailers);
    
    // Handle retailer selection
    $selected_retailer = isset($_GET['retailer']) ? $_GET['retailer'] : '';
    
    if($selected_retailer) {
        // Get products from selected retailer
        $query_products = "SELECT p.*, m.man_name 
                         FROM products p 
                         LEFT JOIN manufacturer m ON p.manufacturer_id = m.man_id 
                         ORDER BY p.pro_name";
        $result_products = mysqli_query($con, $query_products);
    }
    
    // Handle order submission
    if(isset($_POST['place_order'])) {
        $retailer_id = mysqli_real_escape_string($con, $_POST['retailer_id']);
        $products = isset($_POST['products']) ? $_POST['products'] : array();
        $quantities = isset($_POST['quantity']) ? $_POST['quantity'] : array();
        
        if(empty($products)) {
            $error = "Please select at least one product";
        } else {
            // Calculate total amount
            $total_amount = 0;
            foreach($products as $product_id) {
                $quantity = $quantities[$product_id];
                $query_price = "SELECT pro_price FROM products WHERE pro_id='$product_id'";
                $result_price = mysqli_query($con, $query_price);
                $row_price = mysqli_fetch_array($result_price);
                $total_amount += $row_price['pro_price'] * $quantity;
            }
            
            // Create order
            $query_order = "INSERT INTO customer_orders (customer_id, retailer_id, total_amount) 
                           VALUES ('$customer_id', '$retailer_id', '$total_amount')";
            if(mysqli_query($con, $query_order)) {
                $order_id = mysqli_insert_id($con);
                
                // Add order items
                foreach($products as $product_id) {
                    $quantity = $quantities[$product_id];
                    $query_price = "SELECT pro_price FROM products WHERE pro_id='$product_id'";
                    $result_price = mysqli_query($con, $query_price);
                    $row_price = mysqli_fetch_array($result_price);
                    $price = $row_price['pro_price'];
                    
                    $query_item = "INSERT INTO customer_order_items (customer_order_id, product_id, quantity, price) 
                                  VALUES ('$order_id', '$product_id', '$quantity', '$price')";
                    mysqli_query($con, $query_item);
                }
                
                $success = "Order placed successfully!";
                header("Location: order_details.php?id=" . $order_id);
                exit;
            } else {
                $error = "Failed to place order. Please try again.";
            }
        }
    }
?>
<!DOCTYPE html>
<html>
<head>
    <title>Place Order</title>
    <link rel="stylesheet" href="../includes/main_style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">
    <script>
        function updateTotal() {
            let total = 0;
            document.querySelectorAll('.product-row').forEach(row => {
                const checkbox = row.querySelector('input[type="checkbox"]');
                if(checkbox.checked) {
                    const price = parseFloat(row.querySelector('.product-price').dataset.price);
                    const quantity = parseInt(row.querySelector('input[type="number"]').value);
                    total += price * quantity;
                }
            });
            document.getElementById('total-amount').textContent = total.toFixed(2);
        }
    </script>
</head>
<body>
    <?php 
        include("../includes/header.inc.php");
        include("../includes/nav_customer.inc.php");
        include("../includes/aside_customer.inc.php");
    ?>
    <div class="main-content">
        <h2>Place New Order</h2>
        <div class="order-section">
            <?php if(isset($error)) { ?>
                <p class="error"><?php echo $error; ?></p>
            <?php } ?>
            
            <!-- Retailer Selection -->
            <form method="GET" class="retailer-form">
                <div class="form-group">
                    <label for="retailer">Select Retailer:</label>
                    <select name="retailer" id="retailer" onchange="this.form.submit()" required>
                        <option value="">Choose a retailer</option>
                        <?php while($row_retailer = mysqli_fetch_array($result_retailers)) { ?>
                            <option value="<?php echo $row_retailer['retailer_id']; ?>" 
                                <?php if($selected_retailer == $row_retailer['retailer_id']) echo 'selected'; ?>>
                                <?php echo $row_retailer['username']; ?>
                            </option>
                        <?php } ?>
                    </select>
                </div>
            </form>
            
            <?php if($selected_retailer) { ?>
            <!-- Product Selection -->
            <form method="POST" class="order-form">
                <input type="hidden" name="retailer_id" value="<?php echo $selected_retailer; ?>">
                
                <table class="table_displayData">
                    <tr>
                        <th>Select</th>
                        <th>Product</th>
                        <th>Manufacturer</th>
                        <th>Price</th>
                        <th>Quantity</th>
                    </tr>
                    <?php while($row_product = mysqli_fetch_array($result_products)) { ?>
                    <tr class="product-row">
                        <td>
                            <input type="checkbox" name="products[]" 
                                   value="<?php echo $row_product['pro_id']; ?>"
                                   onchange="updateTotal()">
                        </td>
                        <td><?php echo $row_product['pro_name']; ?></td>
                        <td><?php echo $row_product['man_name']; ?></td>
                        <td class="product-price" data-price="<?php echo $row_product['pro_price']; ?>">
                            ₹<?php echo $row_product['pro_price']; ?>
                        </td>
                        <td>
                            <input type="number" name="quantity[<?php echo $row_product['pro_id']; ?>]" 
                                   value="1" min="1" onchange="updateTotal()">
                        </td>
                    </tr>
                    <?php } ?>
                </table>
                
                <div class="order-summary">
                    <h3>Order Total: ₹<span id="total-amount">0.00</span></h3>
                    <input type="submit" name="place_order" value="Place Order" class="submit_button">
                </div>
            </form>
            <?php } ?>
        </div>
    </div>
    <?php include("../includes/footer.inc.php"); ?>
</body>
</html> 