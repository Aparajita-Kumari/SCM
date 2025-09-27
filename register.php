<?php
    include("../includes/config.php");
    session_start();
    
    if(isset($_SESSION['customer_login'])) {
        if($_SESSION['customer_login'] == true) {
            header('Location:index.php');
        }
    }
    
    // Fetch areas for dropdown
    $query_areas = "SELECT * FROM area ORDER BY area_name";
    $result_areas = mysqli_query($con, $query_areas);
    
    if(isset($_POST['register'])) {
        $username = mysqli_real_escape_string($con, $_POST['username']);
        $password = md5($_POST['password']);
        $name = mysqli_real_escape_string($con, $_POST['name']);
        $email = mysqli_real_escape_string($con, $_POST['email']);
        $phone = mysqli_real_escape_string($con, $_POST['phone']);
        $address = mysqli_real_escape_string($con, $_POST['address']);
        $area_id = mysqli_real_escape_string($con, $_POST['area_id']);
        
        // Check if username exists
        $check_username = mysqli_query($con, "SELECT * FROM customer WHERE username='$username'");
        if(mysqli_num_rows($check_username) > 0) {
            $error = "Username already exists";
        }
        // Check if email exists
        else {
            $check_email = mysqli_query($con, "SELECT * FROM customer WHERE email='$email'");
            if(mysqli_num_rows($check_email) > 0) {
                $error = "Email already exists";
            }
            else {
                $query_register = "INSERT INTO customer (username, password, name, email, phone, address, area_id) 
                                 VALUES ('$username', '$password', '$name', '$email', '$phone', '$address', '$area_id')";
                if(mysqli_query($con, $query_register)) {
                    $success = "Registration successful! Please login.";
                }
                else {
                    $error = "Registration failed. Please try again.";
                }
            }
        }
    }
?>
<!DOCTYPE html>
<html>
<head>
    <title>Customer Registration</title>
    <link rel="stylesheet" href="../includes/main_style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">
    <style>
        <style>
		.signup-container {
			width: 500px;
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
        .register-box {
            max-width: 500px;
            margin: 50px auto;
            padding: 20px;
            background: #fff;
            border-radius: 8px; 
        }
        .register-form {
            display: flex;
            flex-direction: column;
            gap: 15px;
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
        <h2>Customer Registration</h2>
        <div class="register-box">
            <?php if(isset($error)) { ?>
                <p class="error"><?php echo $error; ?></p>
            <?php } ?>
            <?php if(isset($success)) { ?>
                <p class="success"><?php echo $success; ?></p>
            <?php } ?>
            <form action="" method="POST" class="register-form">
                <div class="form-group">
                    <label for="username">Username:</label>
                    <input type="text" name="username" id="username" required>
                </div>
                <div class="form-group">
                    <label for="password">Password:</label>
                    <input type="password" name="password" id="password" required>
                </div>
                <div class="form-group">
                    <label for="name">Full Name:</label>
                    <input type="text" name="name" id="name" required>
                </div>
                <div class="form-group">
                    <label for="email">Email:</label>
                    <input type="email" name="email" id="email" required>
                </div>
                <div class="form-group">
                    <label for="phone">Phone:</label>
                    <input type="text" name="phone" id="phone" required>
                </div>
                <div class="form-group">
                    <label for="address">Address:</label>
                    <textarea name="address" id="address" required></textarea>
                </div>
                <div class="form-group">
                    <label for="area_id">Area:</label>
                    <select name="area_id" id="area_id" required>
                        <option value="">Select Area</option>
                        <?php while($row_area = mysqli_fetch_array($result_areas)) { ?>
                            <option value="<?php echo $row_area['area_id']; ?>">
                                <?php echo $row_area['area_name'] . ' (' . $row_area['area_code'] . ')'; ?>
                            </option>
                        <?php } ?>
                    </select>
                </div>
                <div class="form-group">
                    <input type="submit" name="register" value="Register" class="submit_button">
                </div>
                <div class="form-group">
                    <p>Already have an account? <a href="../index.php">Login here</a></p>
                </div>
            </form>
        </div>
    </div>
    
</body>
</html> 