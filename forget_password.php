<?php
	include("includes/config.php");
	session_start();
	$error = "";
	$success = "";

	if(isset($_POST['reset_password'])) {
		$user_type = $_POST['user_type'];
		$email = $_POST['email'];
		$username = $_POST['username'];

		if(empty($email) || empty($username)) {
			$error = "All fields are required";
		} else {
			// Check if user exists based on type
			switch($user_type) {
				case 'manufacturer':
					$table = 'manufacturer';
					$id_field = 'man_id';
					$name_field = 'man_name';
					$mail_field = 'man_email';
					break;
				case 'retailer':
					$table = 'retailer';
					$id_field = 'retailer_id';
					$name_field = 'retailer_name';
					$mail_field = 'retailer_email';
					break;
				case 'customer':
					$table = 'customer';
					$id_field = 'customer_id';
					$name_field = 'name';
					$mail_field = 'email';
					break;
			}

			$query_checkUser = "SELECT * FROM $table WHERE $mail_field='$email' AND username='$username'";
			$result_checkUser = mysqli_query($con, $query_checkUser);

			if(mysqli_num_rows($result_checkUser) > 0) {
				$row = mysqli_fetch_array($result_checkUser);
				
				// Generate a random password
				$new_password = substr(md5(rand()), 0, 8);
				echo $new_password;
				
				// Update the password in database
				$query_updatePassword = "UPDATE $table SET password='$new_password' WHERE $id_field='".$row[$id_field]."'";
				
				if(mysqli_query($con, $query_updatePassword)) {
					// Send email with new password
					$to = $email;
					$subject = "Password Reset - SCM System";
					$message = "Hello ".$row[$name_field].",\n\n";
					$message .= "Your password has been reset. Your new password is: $new_password\n\n";
					$message .= "Please login and change your password immediately.\n\n";
					$message .= "Regards,\nSCM System";
					$headers = "From: noreply@scmsystem.com";
					
					if(mail($to, $subject, $message, $headers)) {
						$success = "Password has been reset. Please check your email for the new password.";
					} else {
						$error = "Password reset successful but email could not be sent. Please contact support.";
					}
				} else {
					$error = "Error resetting password. Please try again.";
				}
			} else {
				$error = "No account found with the provided email and username.";
			}
		}
	}
?>
<!DOCTYPE html>
<html>
<head>
	<title>Forgot Password</title>
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<link rel="stylesheet" href="includes/main_style.css">
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
	<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">
	<style>
		.forgot-password-container {
			max-width: 500px;
			margin: 50px auto;
			padding: 20px;
			background: #fff;
			border-radius: 8px;
			box-shadow: 0 2px 4px rgba(0,0,0,0.1);
		}
		.forgot-password-container h2 {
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
		.form-group select, .form-group input {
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
		.success-message {
			color: #28a745;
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
	<?php include("includes/header.inc.php"); ?>
	<br><br><br>
	<div class="forgot-password-container">
		<h2>Forgot Password</h2>
		<?php if($error != "") { ?>
			<div class="error-message"><?php echo $error; ?></div>
		<?php } ?>
		<?php if($success != "") { ?>
			<div class="success-message"><?php echo $success; ?></div>
		<?php } ?>
		<form method="post" action="">
			<div class="form-group">
				<label>User Type</label>
				<select name="user_type" required>
					<option value="">Select User Type</option>
					<option value="manufacturer">Manufacturer</option>
					<option value="retailer">Retailer</option>
					<option value="customer">Customer</option>
				</select>
			</div>
			<div class="form-group">
				<label>Email</label>
				<input type="email" name="email" required>
			</div>
			<div class="form-group">
				<label>Username</label>
				<input type="text" name="username" required>
			</div>
			<div class="form-group">
				<input type="submit" name="reset_password" value="Reset Password" class="submit_button">
			</div>
		</form>
		<div class="login-link">
			Remember your password? <a href="index.php">Login here</a>
		</div>
	</div>
	
	
</body>
</html> 