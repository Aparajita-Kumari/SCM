<?php
	include("../includes/config.php");
	session_start();
	if(isset($_SESSION['manufacturer_login'])) {
		if($_SESSION['manufacturer_login'] == true) {
			$id = $_SESSION['manufacturer_id'];
			$query_selectManufacturer = "SELECT * FROM manufacturer WHERE man_id='$id'";
			$result_selectManufacturer = mysqli_query($con,$query_selectManufacturer);
			$row_selectManufacturer = mysqli_fetch_array($result_selectManufacturer);

			// Get products for this manufacturer
			$query_products = "SELECT * FROM products";
			$result_products = mysqli_query($con, $query_products);

			// Get retailers for this manufacturer
			$query_retailers = "SELECT * FROM retailer";
			$result_retailers = mysqli_query($con, $query_retailers);

			// Initialize variables for chart data
			$chart_labels = [];
			$chart_data = [];
			$forecast_data = [];
			$selected_product = '';
			$selected_retailer = '';
			$time_period = 'monthly';
			$start_date = date('Y-m-d', strtotime('-1 year'));
			$end_date = date('Y-m-d');
			$stats = [
				'total_orders' => 0,
				'average_orders' => 0,
				'min_orders' => 0,
				'max_orders' => 0,
				'growth_rate' => 0
			];

			if(isset($_POST['generate_forecast'])) {
				$selected_product = $_POST['product_id'];
				////$selected_retailer = $_POST['retailer_id'];
				$time_period = $_POST['time_period'];
				$start_date = $_POST['start_date'];
				$end_date = $_POST['end_date'];

				// Get historical order data for the selected product
				$query_orders = "SELECT o.date, oi.quantity 
								FROM orders o 
								JOIN order_items oi ON o.order_id = oi.order_id 
								WHERE oi.pro_id = '$selected_product' 
								
								AND o.date BETWEEN '$start_date' AND '$end_date'
								ORDER BY o.date ASC";
				$result_orders = mysqli_query($con, $query_orders);

				// Process the data based on time period
				$data = [];
				$all_quantities = [];
				echo '<font size="4">Date &#8594; Quantity</font>';
				while($row = mysqli_fetch_array($result_orders)) {
					echo date_format(date_create($row['date']),"d-M-Y").' &#8594; '. $row['quantity'].'<br>';
					$date = strtotime($row['date']);
					if($time_period == 'monthly') {
						$key = date('M Y', $date);
					} elseif($time_period == 'quarterly') {
						$quarter = ceil(date('n', $date) / 3);
						$key = 'Q' . $quarter . ' ' . date('Y', $date);
					} else {
						$key = date('Y', $date);
					}
					
					if(!isset($data[$key])) {
						$data[$key] = 0;
					}
					$data[$key] += $row['quantity'];
					$all_quantities[] = $row['quantity'];
				}
				//print_r($result_orders['date']);
				
				//print_r($data);
				//print_r($all_quantities);

				// Calculate statistics
				if(!empty($all_quantities)) {
					$stats['total_orders'] = array_sum($all_quantities);
					$stats['average_orders'] = array_sum($all_quantities) / count($all_quantities);
					$stats['min_orders'] = min($all_quantities);
					$stats['max_orders'] = max($all_quantities);
					
					// Calculate growth rate
					$values = array_values($data);
					if(count($values) > 1) {
						$first_value = $values[0];
						$last_value = end($values);
						$stats['growth_rate'] = (($last_value - $first_value) / $first_value) * 100;
					}
				}

				// Generate forecast data (simple moving average)
				$forecast_data = [];
				$values = array_values($data);
				$periods = 3; // Number of periods for moving average
				
				for($i = 0; $i < count($values); $i++) {
					$sum = 0;
					$count = 0;
					for($j = max(0, $i - $periods + 1); $j <= $i; $j++) {
						$sum += $values[$j];
						$count++;
					}
					$forecast_data[] = $sum / $count;
				}
				echo 'Values: ';
				print_r($values);
				echo '<br>Forecast Data: ';
				print_r($forecast_data);
				// Prepare data for chart
				$chart_labels = array_keys($data);
				$chart_data = array_values($data);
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
	<title>Manufacturer: Product Sales Forecast</title>
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<link rel="stylesheet" href="../includes/main_style.css">
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
	<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">
	<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
	<style>
		.forecast-container {
			display: flex;
			flex-direction: column;
			gap: 20px;
		}
		.chart-container {
			width: 100%;
			height: 400px;
		}
		.forecast-controls {
			display: flex;
			flex-wrap: wrap;
			gap: 10px;
			align-items: center;
		}
		.forecast-controls select, .forecast-controls input[type="date"] {
			padding: 8px;
			border-radius: 4px;
			border: 1px solid #ccc;
		}
		.stats-container {
			display: grid;
			grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
			gap: 20px;
			margin-top: 20px;
		}
		.stat-card {
			background: #f8f9fa;
			padding: 15px;
			border-radius: 8px;
			box-shadow: 0 2px 4px rgba(0,0,0,0.1);
		}
		.stat-card h3 {
			margin: 0;
			font-size: 14px;
			color: #666;
		}
		.stat-card p {
			margin: 10px 0 0;
			font-size: 24px;
			font-weight: 600;
			color: #333;
		}
		.growth-positive {
			color: #28a745;
		}
		.growth-negative {
			color: #dc3545;
		}
	</style>
</head>
<body>
	
	<div class="main-content">
		<div class="data-section">
			<h2>Product Sales Forecast</h2>
			<div class="forecast-container">
				<div class="forecast-controls">
					<form method="post" action="">
						
						<select name="product_id" required>
							<option value="">Select Product</option>
							<?php
								while($row = mysqli_fetch_array($result_products)) {
									$selected = ($selected_product == $row['pro_id']) ? 'selected' : '';
									echo "<option value='" . $row['pro_id'] . "' $selected>" . $row['pro_name'] . "</option>";
								}
							?>
						</select>
						<select name="time_period" required>
							<option value="monthly" <?php echo ($time_period == 'monthly') ? 'selected' : ''; ?>>Monthly</option>
							<option value="quarterly" <?php echo ($time_period == 'quarterly') ? 'selected' : ''; ?>>Quarterly</option>
							<option value="yearly" <?php echo ($time_period == 'yearly') ? 'selected' : ''; ?>>Yearly</option>
						</select>
						<input type="date" name="start_date" value="<?php echo $start_date; ?>" required>
						<input type="date" name="end_date" value="<?php echo $end_date; ?>" required>
						<input type="submit" name="generate_forecast" value="Generate Forecast" class="submit_button">
					</form>
				</div>
				<div class="stats-container">
					<div class="stat-card">
						<h3>Total Orders</h3>
						<p><?php echo number_format($stats['total_orders']); ?></p>
					</div>
					<div class="stat-card">
						<h3>Average Orders</h3>
						<p><?php echo number_format($stats['average_orders'], 1); ?></p>
					</div>
					<div class="stat-card">
						<h3>Min Orders</h3>
						<p><?php echo number_format($stats['min_orders']); ?></p>
					</div>
					<div class="stat-card">
						<h3>Max Orders</h3>
						<p><?php echo number_format($stats['max_orders']); ?></p>
					</div>
					<div class="stat-card">
						<h3>Growth Rate</h3>
						<p class="<?php echo $stats['growth_rate'] >= 0 ? 'growth-positive' : 'growth-negative'; ?>">
							<?php echo number_format($stats['growth_rate'], 1); ?>%
						</p>
					</div>
				</div>
				<div class="chart-container">
					<canvas id="forecastChart"></canvas>
				</div>
			</div>
		</div>
	</div>
	<?php
		include("../includes/footer.inc.php");
	?>
	<script>
		const ctx = document.getElementById('forecastChart').getContext('2d');
		const forecastChart = new Chart(ctx, {
			type: 'line',
			data: {
				labels: <?php echo json_encode($chart_labels); ?>,
				datasets: [{
					label: 'Historical Sales',
					data: <?php echo json_encode($chart_data); ?>,
					borderColor: 'rgb(75, 192, 192)',
					tension: 0.1,
					fill: false
				},
				{
					label: 'Forecast (Moving Average)',
					data: <?php echo json_encode($forecast_data); ?>,
					borderColor: 'rgb(255, 99, 132)',
					borderDash: [5, 5],
					tension: 0.1,
					fill: false
				}]
			},
			options: {
				responsive: true,
				maintainAspectRatio: false,
				scales: {
					y: {
						beginAtZero: true,
						title: {
							display: true,
							text: 'Quantity Sold'
						}
					},
					x: {
						title: {
							display: true,
							text: 'Time Period'
						}
					}
				},
				plugins: {
					tooltip: {
						mode: 'index',
						intersect: false
					}
				}
			}
		});
	</script>
</body>
</html> 