<?php
	include("../includes/config.php");
	session_start();
	
	if(isset($_SESSION['admin_login']) && $_SESSION['admin_login'] == true) {
		if(isset($_GET['manufacturer_id'])) {
			$manufacturer_id = $_GET['manufacturer_id'];
			
			$query = "SELECT product_id, product_name FROM products WHERE man_id = '$manufacturer_id'";
			$result = mysqli_query($con, $query);
			
			$products = [];
			while($row = mysqli_fetch_assoc($result)) {
				$products[] = $row;
			}
			
			header('Content-Type: application/json');
			echo json_encode($products);
		}
	}
?> 