<?php
    include("../includes/config.php");
    session_start();
    
    if(isset($_SESSION['customer_login'])) {
        if($_SESSION['customer_login'] == true) {
            header('Location:index.php');
        }
    }
    
    if(isset($_POST['login'])) {
        $username = mysqli_real_escape_string($con, $_POST['username']);
        $password = md5($_POST['password']);
        
        $query_check = "SELECT * FROM customer WHERE username='$username' AND password='$password' AND status=1";
        $result_check = mysqli_query($con, $query_check);
        
        if(mysqli_num_rows($result_check) == 1) {
            $row_check = mysqli_fetch_array($result_check);
            $_SESSION['customer_login'] = true;
            $_SESSION['customer_id'] = $row_check['customer_id'];
            $_SESSION['sessUsername'] = $row_check['username'];
            header('Location:index.php');
        }
        else {
            $error = "Invalid username or password";
        }
    }
?>
<!DOCTYPE html>
<html>
<head>
    <title>Customer Login</title>
    <link rel="stylesheet" href="../includes/main_style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">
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
        .login-box {
            max-width: 500px;
            margin: 50px auto;
            padding: 20px;
            background: #fff;
            border-radius: 8px; 
        }
        .login-form {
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
        <h2>Customer Login</h2>
        <div class="login-box">
            <?php if(isset($error)) { ?>
                <p class="error"><?php echo $error; ?></p>
            <?php } ?>
            <form action="" method="POST" class="login-form">
                <div class="form-group">
                    <label for="username">Username:</label>
                    <input type="text" name="username" id="username" required>
                </div>
                <div class="form-group">
                    <label for="password">Password:</label>
                    <input type="password" name="password" id="password" required>
                </div>
                <div class="form-group">
                    <input type="submit" name="login" value="Login" class="submit_button">
                </div>
                <div class="form-group">
                    <p>Don't have an account? <a href="register.php">Register here</a></p>
                </div>
            </form>
        </div>
    </div>
    <?php include("../includes/footer.inc.php"); ?>
</body>
</html> 