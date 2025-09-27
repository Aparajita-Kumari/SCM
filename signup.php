<?php
	include("../includes/config.php");
	session_start();
	if(isset($_SESSION['customer_login'])) {
		header('Location:index.php');
	}
	$error = "";
	if(isset($_POST['signup'])) {
		$name = $_POST['name'];
		$email = $_POST['email'];
		$phone = $_POST['phone'];
		$address = $_POST['address'];
		$username = $_POST['username'];
		$password = $_POST['password'];
		$confirm_password = $_POST['confirm_password'];

		// Validate form data
		if(empty($name) || empty($email) || empty($phone) || empty($address) || empty($username) || empty($password)) {
			$error = "All fields are required";
		} elseif($password != $confirm_password) {
			$error = "Passwords do not match";
		} else {
			// Check if username already exists
			$query_checkUsername = "SELECT * FROM customer WHERE username='$username'";
			$result_checkUsername = mysqli_query($con, $query_checkUsername);
			if(mysqli_num_rows($result_checkUsername) > 0) {
				$error = "Username already exists";
			} else {
				// Check if email already exists
				$query_checkEmail = "SELECT * FROM customer WHERE email='$email'";
				$result_checkEmail = mysqli_query($con, $query_checkEmail);
				if(mysqli_num_rows($result_checkEmail) > 0) {
					$error = "Email already exists";
				} else {
					// Insert new customer
					$query_insertCustomer = "INSERT INTO customer (name, email, phone, address, username, password) 
											VALUES ('$name', '$email', '$phone', '$address', '$username', '$password')";
					if(mysqli_query($con, $query_insertCustomer)) {
						header('Location:index.php?signup=success');
					} else {
						$error = "Error creating account. Please try again.";
					}
				}
			}
		}
	}
?>
<!DOCTYPE html>
<html>
<head>
	<title>Customer Sign Up</title>
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<link rel="stylesheet" href="../includes/main_style.css">
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
	<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">
	<style>
		.signup-container {
			max-width: 500px;
			margin: 50px auto;
			padding: 20px;
			background: #fff;
			border-radius: 8px;
			box-shadow: 0 2px 4px rgba(0,0,0,0.1);
		}
		.signup-container h2 {
			text-align: center;
			margin-bottom: 20px;
			color: #333;
		}
		.form-group {
			margin-bottom: 15px;
		}
		.form-group label {
			display: block;
			margin-bottom: 5px;
			color: #666;
		}
		.form-group input {
			width: 100%;
			padding: 8px;
			border: 1px solid #ddd;
			border-radius: 4px;
		}
		.error-message {
			color: #dc3545;
			margin-bottom: 15px;
			text-align: center;
		}
		.login-link {
			text-align: center;
			margin-top: 20px;
		}
		.login-link a {
			color: #007bff;
			text-decoration: none;
		}
		.login-link a:hover {
			text-decoration: underline;
		}
	</style>
</head>
<body>
	<?php include("../includes/header.inc.php"); ?>
	<div class="signup-container">
		<h2>Customer Sign Up</h2>
		<?php if($error != "") { ?>
			<div class="error-message"><?php echo $error; ?></div>
		<?php } ?>
		<form method="post" action="">
			<div class="form-group">
				<label>Full Name</label>
				<input type="text" name="name" required>
			</div>
			<div class="form-group">
				<label>Email</label>
				<input type="email" name="email" required>
			</div>
			<div class="form-group">
				<label>Phone</label>
				<input type="tel" name="phone" required>
			</div>
			<div class="form-group">
				<label>Address</label>
				<input type="text" name="address" required>
			</div>
			<div class="form-group">
				<label>Username</label>
				<input type="text" name="username" required>
			</div>
			<div class="form-group">
				<label>Password</label>
				<input type="password" name="password" required>
			</div>
			<div class="form-group">
				<label>Confirm Password</label>
				<input type="password" name="confirm_password" required>
			</div>
			<div class="form-group">
				<input type="submit" name="signup" value="Sign Up" class="submit_button">
			</div>
		</form>
		<div class="login-link">
			Already have an account? <a href="index.php">Login here</a>
		</div>
	</div>
	<?php include("../includes/footer.inc.php"); ?>
</body>
</html> 