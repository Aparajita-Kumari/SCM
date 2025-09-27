<?php
	include("../includes/config.php");
	session_start();
	if(isset($_SESSION['manufacturer_login'])) {
		if($_SESSION['manufacturer_login'] == true) {
			$querySelectProduct = "SELECT * FROM products,unit WHERE products.unit=unit.id";
			$resultSelectProduct = mysqli_query($con,$querySelectProduct);
			if($_SERVER['REQUEST_METHOD'] == "POST") {
				if(isset($_POST['txtQuantity'])){
					$arrayQuantity = $_POST['txtQuantity'];
					foreach($arrayQuantity as $key => $value) {
						$queryUpdateStock = "UPDATE products SET quantity='$value' WHERE pro_id='$key'";
						$result = mysqli_query($con,$queryUpdateStock);
					}
					if(!$result) {
						$requireErr = "Updating Product Failed";
					}
					else {
						echo "<script> alert(\"Stock Updated Successfully\"); </script>";
						header('Refresh:0');
					}
				}
				
			}
		}
		else {
			header('Location:../index.php');
		}
	}
	else {
		header('Location:../index.php');
	}
?>
<!DOCTYPE html>
<html>
<head>
	<title> Admin: Home</title>
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<link rel="stylesheet" href="../includes/main_style.css">
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
	<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">
</head>
<body>
	<?php
		include("../includes/header.inc.php");
		include("../includes/nav_manufacturer.inc.php");
		include("../includes/aside_manufacturer.inc.php");
	?>
	<div class="main-content">
	<div class="data-section">
		<h1>Manage Stock</h1>
		<form action="" method="POST" class="form">
		<table class="table_displayData" style="margin-top:20px;">
			<tr>
				<th> Product ID </th>
				<th> Name </th>
				<th> Unit </th>
				<th> Quantity </th>
			</tr>
			<?php while($rowSelectProduct = mysqli_fetch_array($resultSelectProduct)){ ?>
			<tr>
				<td><?php echo $rowSelectProduct['pro_id']; ?></td>
				<td><?php echo $rowSelectProduct['pro_name']; ?></td>
				<td><?php echo $rowSelectProduct['unit_name']; ?></td>
				<td><input type="text" name="txtQuantity[<?php echo $rowSelectProduct['pro_id']; ?>]" value="<?php echo $rowSelectProduct['quantity']; ?>" size="10"/></td>
			</tr>
			<?php } ?>
		</table>
			<input id="btnSubmit" type="submit" value="Update Stock" class="submit_button" />
		</form>
	</div>
</div>
	<?php
		include("../includes/footer.inc.php");
	?>
</body>
</html>