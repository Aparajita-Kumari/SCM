-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 15, 2025 at 03:28 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `scms`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `username` varchar(20) NOT NULL,
  `password` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `username`, `password`) VALUES
(1, 'admin', 'admin123'),
(2, 'rupa', 'rupa123'),
(3, 'laxmi', 'laxmi123'),
(4, 'khushboo', 'khushboo123');

-- --------------------------------------------------------

--
-- Table structure for table `area`
--

CREATE TABLE `area` (
  `area_id` int(11) NOT NULL,
  `area_name` varchar(50) NOT NULL,
  `area_code` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `area`
--

INSERT INTO `area` (`area_id`, `area_name`, `area_code`) VALUES
(1, 'katihar', 'KIR'),
(2, 'bhagalpur', 'BGP'),
(3, 'muzaffarpur', 'MFP'),
(4, 'patna', 'PNBE'),
(5, 'samastipur', 'SPJ');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `cat_id` int(11) NOT NULL,
  `cat_name` varchar(25) NOT NULL,
  `cat_details` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`cat_id`, `cat_name`, `cat_details`) VALUES
(1, 'Fast Food', ''),
(2, 'Bread Buns', ''),
(3, 'Counter Cakes', ''),
(4, 'Deserts', ''),
(5, 'Pastry Rs - 55', ''),
(6, 'Pastry Rs - 60', ''),
(7, 'Pastry Rs - 65', ''),
(8, 'Pastry Rs - 70', ''),
(9, 'Add On Items', ''),
(10, 'Cakes', ''),
(11, 'Cheese Cake', '');

-- --------------------------------------------------------

--
-- Table structure for table `customer`
--

CREATE TABLE `customer` (
  `customer_id` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `address` text NOT NULL,
  `area_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customer`
--

INSERT INTO `customer` (`customer_id`, `username`, `password`, `name`, `email`, `phone`, `address`, `area_id`, `created_at`, `status`) VALUES
(1, 'john_doe', '6e0b7076126a29d5dfcbd54835387b7b', 'John Doe', 'john@example.com', '9876543210', '123 Main Street, City', 1, '2025-03-02 10:26:38', 1),
(2, 'mary_smith', 'f387c152606d845d3c4fcb4137b0c084', 'Mary Smith', 'mary@example.com', '8765432109', '456 Park Avenue, Town', 2, '2025-03-02 10:26:38', 1),
(3, 'peter_jones', 'e3e7f312a36e128c29a42352bb4ff8d7', 'Peter Jones', 'peter@example.com', '7654321098', '789 Lake View, City', 1, '2025-03-02 10:26:38', 1),
(4, 'sarah_wilson', 'ec26202651ed221cf8f993668c459d46', 'Sarah Wilson', 'sarah@example.com', '6543210987', '321 Hill Road, Town', 3, '2025-03-02 10:26:38', 1),
(5, 'mike_brown', '4c3e1ec04215f69d6a8e9c023c9e4572', 'Mike Brown', 'mike@example.com', '5432109876', '654 River Side, City', 2, '2025-03-02 10:26:38', 1);

-- --------------------------------------------------------

--
-- Table structure for table `customer_orders`
--

CREATE TABLE `customer_orders` (
  `customer_order_id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `retailer_id` int(11) NOT NULL,
  `order_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` tinyint(1) NOT NULL DEFAULT 0,
  `total_amount` decimal(10,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customer_orders`
--

INSERT INTO `customer_orders` (`customer_order_id`, `customer_id`, `retailer_id`, `order_date`, `status`, `total_amount`) VALUES
(1, 1, 1, '2024-02-01 10:30:00', 1, 15000.00),
(2, 2, 2, '2024-02-02 11:45:00', 1, 8500.00),
(3, 3, 1, '2024-02-03 09:15:00', 1, 12000.00),
(4, 1, 2, '2024-02-04 14:20:00', 1, 9500.00),
(5, 4, 3, '2024-02-05 16:30:00', 1, 20000.00),
(6, 5, 2, '2024-02-06 13:10:00', 1, 7500.00),
(7, 2, 1, '2024-02-07 10:00:00', 1, 13500.00),
(8, 3, 3, '2024-02-08 15:45:00', 1, 16000.00),
(16, 1, 1, '2025-03-02 15:09:36', 1, 0.00),
(17, 1, 1, '2025-03-02 15:12:32', 1, 2542.68),
(18, 1, 1, '2025-03-02 15:14:27', 1, 2542.68),
(19, 1, 1, '2025-03-03 15:17:24', 1, 65.17),
(20, 1, 1, '2025-03-19 08:37:48', 1, 418.67);

-- --------------------------------------------------------

--
-- Table structure for table `customer_order_items`
--

CREATE TABLE `customer_order_items` (
  `order_item_id` int(11) NOT NULL,
  `customer_order_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customer_order_items`
--

INSERT INTO `customer_order_items` (`order_item_id`, `customer_order_id`, `product_id`, `quantity`, `price`) VALUES
(16, 18, 15, 4, 395.67),
(17, 18, 14, 2, 480.00),
(18, 19, 2, 1, 16.67),
(19, 19, 9, 1, 48.50),
(20, 20, 15, 1, 395.67),
(21, 20, 16, 1, 23.00);

-- --------------------------------------------------------

--
-- Table structure for table `distributor`
--

CREATE TABLE `distributor` (
  `dist_id` int(11) NOT NULL,
  `dist_name` varchar(25) NOT NULL,
  `dist_email` varchar(50) DEFAULT NULL,
  `dist_phone` varchar(10) NOT NULL,
  `dist_address` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `distributor`
--

INSERT INTO `distributor` (`dist_id`, `dist_name`, `dist_email`, `dist_phone`, `dist_address`) VALUES
(1, 'Avinash Sah', 'avinash45@gmail.com', '7980769792', 'Alpha Mall, Vastrapur, Patna'),
(2, 'Rahul Kumar', 'rahul45@gmail.com', '8099432197', 'Gota, S.G. Highway, Patna'),
(3, 'Pawan Gupta', 'pawan45@gmail.com', '8878025437', 'Modhera Stadium, Patna'),
(4, 'Pushpak Verma', 'pushpak45@gmail.com', '8012376544', 'Navrangpura, Patna'),
(5, 'Aniket Patel', 'aniket45@gmail.com', '9980745372', 'CTM, Patna');

-- --------------------------------------------------------

--
-- Table structure for table `invoice`
--

CREATE TABLE `invoice` (
  `invoice_id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `retailer_id` int(11) NOT NULL,
  `dist_id` int(11) NOT NULL,
  `date` date NOT NULL,
  `total_amount` decimal(10,3) NOT NULL,
  `comments` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `invoice`
--

INSERT INTO `invoice` (`invoice_id`, `order_id`, `retailer_id`, `dist_id`, `date`, `total_amount`, `comments`) VALUES
(1, 2, 4, 3, '2021-04-28', 5119.500, ''),
(2, 1, 2, 5, '2021-04-28', 4780.150, ''),
(3, 3, 1, 1, '2024-04-28', 8891.680, ''),
(4, 4, 5, 4, '2021-04-28', 7888.960, ''),
(5, 5, 5, 1, '2020-12-07', 8919.880, 'asd'),
(6, 5, 5, 1, '2025-04-10', 8919.880, ''),
(7, 7, 1, 2, '2025-04-10', 201.340, ''),
(8, 8, 1, 2, '2025-04-12', 2670.700, ''),
(9, 6, 1, 2, '2025-04-12', 50.010, ''),
(10, 9, 1, 5, '2025-04-12', 4326.290, ''),
(11, 10, 1, 4, '2025-04-12', 902.600, ''),
(12, 13, 2, 3, '2025-04-12', 2157.200, ''),
(13, 13, 2, 3, '2025-04-12', 2157.200, ''),
(14, 11, 4, 3, '2025-04-12', 2500.500, ''),
(15, 12, 2, 2, '2025-04-12', 2246.250, ''),
(16, 17, 3, 2, '2025-04-12', 2430.370, ''),
(17, 14, 2, 3, '2025-04-12', 672.000, ''),
(18, 18, 3, 3, '2025-04-12', 6208.350, ''),
(19, 15, 2, 2, '2025-04-12', 672.000, ''),
(20, 16, 3, 3, '2025-04-12', 8271.690, ''),
(21, 19, 3, 4, '2025-04-12', 1520.610, ''),
(22, 20, 5, 5, '2025-04-12', 3916.340, ''),
(23, 21, 1, 1, '2025-04-14', 3822.100, ''),
(24, 22, 1, 1, '2025-04-14', 3373.490, ''),
(25, 23, 1, 1, '2025-04-14', 3822.970, ''),
(26, 24, 1, 1, '2025-04-14', 9370.500, ''),
(27, 25, 1, 1, '2025-04-14', 10467.130, ''),
(28, 26, 1, 1, '2025-04-14', 10484.340, ''),
(29, 27, 1, 1, '2025-04-14', 2723.100, ''),
(30, 28, 1, 1, '2025-04-14', 10228.960, ''),
(31, 29, 1, 1, '2025-04-14', 6021.600, ''),
(32, 30, 1, 1, '2025-04-14', 4964.870, ''),
(33, 31, 1, 1, '2025-04-14', 9246.040, ''),
(34, 32, 1, 1, '2025-04-14', 8058.790, ''),
(35, 33, 1, 1, '2025-04-14', 10835.530, ''),
(36, 34, 1, 1, '2025-04-14', 13922.920, ''),
(37, 35, 1, 1, '2025-04-14', 12828.070, ''),
(38, 36, 1, 1, '2025-04-14', 9978.550, ''),
(39, 37, 1, 1, '2025-04-14', 9683.140, ''),
(40, 38, 1, 1, '2025-04-14', 5915.200, ''),
(41, 39, 1, 1, '2025-04-14', 16204.180, ''),
(42, 40, 1, 1, '2025-04-14', 12016.870, '');

-- --------------------------------------------------------

--
-- Table structure for table `invoice_items`
--

CREATE TABLE `invoice_items` (
  `invoice_items_id` int(11) NOT NULL,
  `invoice_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `invoice_items`
--

INSERT INTO `invoice_items` (`invoice_items_id`, `invoice_id`, `product_id`, `quantity`) VALUES
(1, 1, 4, 20),
(2, 1, 5, 5),
(3, 1, 7, 10),
(4, 1, 9, 10),
(5, 1, 12, 6),
(6, 1, 14, 5),
(7, 2, 1, 20),
(8, 2, 2, 15),
(9, 2, 5, 10),
(10, 2, 8, 5),
(11, 2, 10, 8),
(12, 2, 11, 10),
(13, 2, 13, 2),
(14, 2, 15, 3),
(15, 3, 1, 2),
(16, 3, 2, 4),
(17, 3, 3, 3),
(18, 3, 4, 8),
(19, 3, 5, 10),
(20, 3, 6, 12),
(21, 3, 8, 4),
(22, 3, 11, 10),
(23, 3, 13, 3),
(24, 3, 14, 5),
(25, 3, 15, 6),
(26, 4, 2, 12),
(27, 4, 4, 30),
(28, 4, 8, 4),
(29, 4, 11, 20),
(30, 4, 14, 8),
(39, 6, 1, 1),
(40, 6, 2, 3),
(41, 6, 3, 5),
(42, 6, 4, 15),
(43, 6, 6, 30),
(44, 6, 8, 45),
(45, 6, 12, 20),
(46, 6, 14, 5),
(47, 7, 1, 2),
(48, 7, 4, 4),
(49, 8, 1, 4),
(50, 8, 7, 5),
(51, 8, 15, 6),
(52, 9, 1, 1),
(53, 9, 2, 2),
(54, 10, 3, 4),
(55, 10, 11, 9),
(56, 10, 13, 3),
(57, 10, 14, 4),
(58, 10, 16, 1),
(59, 11, 2, 4),
(60, 11, 3, 6),
(61, 11, 4, 2),
(62, 11, 5, 5),
(63, 11, 6, 6),
(64, 12, 8, 5),
(65, 12, 9, 3),
(66, 12, 10, 7),
(67, 12, 11, 8),
(68, 12, 12, 3),
(69, 12, 16, 10),
(70, 13, 8, 5),
(71, 13, 9, 3),
(72, 13, 10, 7),
(73, 13, 11, 8),
(74, 13, 12, 3),
(75, 13, 16, 10),
(76, 14, 1, 25),
(77, 14, 2, 125),
(78, 15, 8, 5),
(79, 15, 9, 7),
(80, 15, 10, 4),
(81, 15, 11, 9),
(82, 15, 12, 4),
(83, 16, 1, 9),
(84, 16, 2, 5),
(85, 16, 3, 7),
(86, 16, 11, 16),
(87, 17, 12, 6),
(88, 18, 7, 10),
(89, 18, 13, 5),
(90, 18, 14, 8),
(91, 19, 12, 6),
(92, 20, 11, 10),
(93, 20, 12, 5),
(94, 20, 13, 7),
(95, 20, 14, 8),
(96, 21, 7, 5),
(97, 21, 8, 7),
(98, 21, 14, 2),
(99, 22, 1, 23),
(100, 22, 2, 14),
(101, 22, 3, 15),
(102, 22, 4, 12),
(103, 22, 5, 16),
(104, 22, 6, 16),
(105, 22, 7, 15),
(106, 23, 1, 10),
(107, 23, 2, 12),
(108, 23, 3, 8),
(109, 23, 4, 10),
(110, 23, 5, 10),
(111, 23, 6, 10),
(112, 23, 7, 10),
(113, 23, 8, 10),
(114, 23, 9, 10),
(115, 23, 10, 10),
(116, 24, 1, 8),
(117, 24, 2, 8),
(118, 24, 3, 10),
(119, 24, 4, 9),
(120, 24, 5, 7),
(121, 24, 6, 8),
(122, 24, 7, 10),
(123, 24, 8, 9),
(124, 24, 9, 8),
(125, 24, 10, 10),
(126, 25, 1, 12),
(127, 25, 2, 10),
(128, 25, 3, 9),
(129, 25, 4, 10),
(130, 25, 5, 8),
(131, 25, 6, 10),
(132, 25, 7, 12),
(133, 25, 8, 10),
(134, 25, 9, 8),
(135, 25, 10, 12),
(136, 26, 1, 10),
(137, 26, 2, 10),
(138, 26, 3, 12),
(139, 26, 5, 8),
(140, 26, 6, 10),
(141, 26, 7, 12),
(142, 26, 8, 5),
(143, 26, 9, 5),
(144, 26, 10, 5),
(145, 26, 11, 6),
(146, 26, 12, 6),
(147, 26, 13, 4),
(148, 26, 14, 4),
(149, 26, 15, 4),
(150, 26, 16, 4),
(151, 27, 1, 10),
(152, 27, 2, 10),
(153, 27, 3, 10),
(154, 27, 4, 10),
(155, 27, 5, 8),
(156, 27, 6, 10),
(157, 27, 7, 7),
(158, 27, 8, 8),
(159, 27, 9, 12),
(160, 27, 10, 10),
(161, 27, 11, 9),
(162, 27, 12, 8),
(163, 27, 13, 4),
(164, 27, 14, 4),
(165, 27, 15, 3),
(166, 27, 16, 10),
(167, 28, 1, 10),
(168, 28, 2, 8),
(169, 28, 3, 5),
(170, 28, 4, 8),
(171, 28, 5, 9),
(172, 28, 6, 7),
(173, 28, 7, 12),
(174, 28, 8, 5),
(175, 28, 9, 8),
(176, 28, 10, 15),
(177, 28, 11, 10),
(178, 28, 12, 7),
(179, 28, 13, 3),
(180, 28, 14, 3),
(181, 28, 15, 6),
(182, 28, 16, 10),
(183, 29, 1, 15),
(184, 29, 2, 18),
(185, 29, 3, 7),
(186, 29, 4, 13),
(187, 29, 5, 8),
(188, 29, 6, 9),
(189, 29, 7, 12),
(190, 30, 8, 12),
(191, 30, 9, 12),
(192, 30, 10, 10),
(193, 30, 11, 7),
(194, 30, 12, 8),
(195, 30, 13, 4),
(196, 30, 14, 6),
(197, 30, 15, 6),
(198, 30, 16, 9),
(199, 31, 2, 12),
(200, 31, 5, 5),
(201, 31, 8, 7),
(202, 31, 10, 13),
(203, 31, 12, 6),
(204, 31, 14, 8),
(205, 31, 16, 11),
(206, 32, 2, 10),
(207, 32, 4, 7),
(208, 32, 6, 8),
(209, 32, 8, 9),
(210, 32, 10, 14),
(211, 32, 12, 12),
(212, 32, 14, 3),
(213, 32, 16, 20),
(214, 33, 1, 7),
(215, 33, 3, 6),
(216, 33, 5, 8),
(217, 33, 7, 11),
(218, 33, 9, 10),
(219, 33, 10, 6),
(220, 33, 12, 8),
(221, 33, 13, 5),
(222, 33, 14, 6),
(223, 33, 15, 4),
(224, 34, 1, 10),
(225, 34, 2, 15),
(226, 34, 3, 8),
(227, 34, 4, 12),
(228, 34, 6, 11),
(229, 34, 8, 6),
(230, 34, 10, 16),
(231, 34, 11, 12),
(232, 34, 13, 7),
(233, 34, 15, 3),
(234, 34, 16, 9),
(235, 35, 1, 18),
(236, 35, 2, 6),
(237, 35, 3, 23),
(238, 35, 4, 11),
(239, 35, 5, 7),
(240, 35, 7, 10),
(241, 35, 8, 9),
(242, 35, 9, 5),
(243, 35, 10, 6),
(244, 35, 11, 5),
(245, 35, 12, 3),
(246, 35, 13, 6),
(247, 35, 14, 4),
(248, 35, 15, 5),
(249, 35, 16, 10),
(250, 36, 1, 15),
(251, 36, 2, 12),
(252, 36, 3, 15),
(253, 36, 4, 18),
(254, 36, 5, 10),
(255, 36, 6, 18),
(256, 36, 7, 18),
(257, 36, 8, 15),
(258, 36, 9, 14),
(259, 36, 10, 12),
(260, 36, 11, 10),
(261, 36, 12, 12),
(262, 36, 13, 4),
(263, 36, 14, 4),
(264, 36, 15, 5),
(265, 36, 16, 10),
(266, 37, 1, 16),
(267, 37, 2, 18),
(268, 37, 3, 10),
(269, 37, 4, 12),
(270, 37, 5, 15),
(271, 37, 6, 14),
(272, 37, 7, 18),
(273, 37, 8, 6),
(274, 37, 9, 12),
(275, 37, 10, 20),
(276, 37, 11, 7),
(277, 37, 12, 5),
(278, 37, 13, 11),
(279, 37, 14, 2),
(280, 37, 15, 2),
(281, 37, 16, 10),
(282, 38, 1, 10),
(283, 38, 2, 10),
(284, 38, 3, 10),
(285, 38, 4, 10),
(286, 38, 5, 10),
(287, 38, 6, 10),
(288, 38, 7, 10),
(289, 38, 8, 10),
(290, 38, 9, 10),
(291, 38, 10, 12),
(292, 38, 11, 12),
(293, 38, 12, 12),
(294, 38, 13, 2),
(295, 38, 14, 2),
(296, 38, 15, 3),
(297, 38, 16, 15),
(298, 39, 1, 14),
(299, 39, 2, 5),
(300, 39, 3, 8),
(301, 39, 4, 13),
(302, 39, 5, 9),
(303, 39, 6, 6),
(304, 39, 7, 12),
(305, 39, 8, 24),
(306, 39, 9, 6),
(307, 39, 10, 11),
(308, 39, 11, 12),
(309, 39, 12, 13),
(310, 39, 13, 2),
(311, 39, 14, 2),
(312, 39, 15, 2),
(313, 40, 1, 5),
(314, 40, 2, 6),
(315, 40, 3, 4),
(316, 40, 4, 3),
(317, 40, 5, 8),
(318, 40, 6, 2),
(319, 40, 7, 5),
(320, 40, 8, 4),
(321, 40, 9, 6),
(322, 40, 10, 3),
(323, 40, 11, 4),
(324, 40, 12, 6),
(325, 40, 13, 2),
(326, 40, 14, 2),
(327, 40, 15, 2),
(328, 40, 16, 20),
(329, 41, 1, 20),
(330, 41, 2, 12),
(331, 41, 3, 20),
(332, 41, 4, 20),
(333, 41, 5, 16),
(334, 41, 6, 20),
(335, 41, 7, 12),
(336, 41, 8, 7),
(337, 41, 9, 13),
(338, 41, 10, 8),
(339, 41, 11, 21),
(340, 41, 12, 9),
(341, 41, 13, 7),
(342, 41, 14, 6),
(343, 41, 15, 2),
(344, 41, 16, 30),
(345, 42, 1, 14),
(346, 42, 2, 16),
(347, 42, 3, 20),
(348, 42, 4, 20),
(349, 42, 5, 15),
(350, 42, 6, 12),
(351, 42, 7, 10),
(352, 42, 8, 8),
(353, 42, 9, 8),
(354, 42, 10, 20),
(355, 42, 11, 6),
(356, 42, 12, 13),
(357, 42, 13, 3),
(358, 42, 14, 2),
(359, 42, 15, 6);

-- --------------------------------------------------------

--
-- Table structure for table `manufacturer`
--

CREATE TABLE `manufacturer` (
  `man_id` int(11) NOT NULL,
  `man_name` varchar(25) NOT NULL,
  `man_email` varchar(50) DEFAULT NULL,
  `man_phone` varchar(10) NOT NULL,
  `username` varchar(20) NOT NULL,
  `password` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `manufacturer`
--

INSERT INTO `manufacturer` (`man_id`, `man_name`, `man_email`, `man_phone`, `username`, `password`) VALUES
(1, 'Puja Patidar', 'pujapatidar45@gmail.com', '9926411494', 'puja', 'puja123'),
(2, 'Anjali Choudhary', 'anjali45@gmail.com', '8980956231', 'anjali', 'anjali123'),
(3, 'Riya Das', 'riya45@gmail.com', '9934672300', 'riya', 'riya123'),
(4, 'Kajal Shah', 'kajal45@gmail.com', '9807634905', 'kajal', 'kajal123'),
(5, 'Aditi Joshi', 'aditi45@yahoo.co.in', '7634507610', 'aditi', 'aditi123'),
(6, 'Neha Gupta', 'neha45@gmail.com', '9876565421', 'neha', 'neha123');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL,
  `date` date NOT NULL,
  `retailer_id` int(11) NOT NULL,
  `approved` tinyint(1) NOT NULL,
  `status` tinyint(1) NOT NULL,
  `total_amount` decimal(10,3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`order_id`, `date`, `retailer_id`, `approved`, `status`, `total_amount`) VALUES
(1, '2024-04-16', 2, 1, 1, 4780.150),
(2, '2024-04-21', 4, 1, 1, 5119.500),
(3, '2024-04-28', 1, 1, 1, 8891.680),
(4, '2024-04-30', 5, 1, 1, 7888.960),
(5, '2024-05-05', 5, 1, 1, 8919.880),
(6, '2024-05-08', 1, 1, 1, 50.010),
(7, '2024-05-12', 1, 1, 1, 201.340),
(8, '2024-05-14', 1, 1, 1, 2670.700),
(9, '2024-05-16', 1, 1, 1, 4326.290),
(10, '2024-05-19', 1, 1, 1, 902.600),
(11, '2024-05-22', 4, 1, 1, 2500.500),
(12, '2024-05-24', 2, 1, 1, 2246.250),
(13, '2024-05-26', 2, 1, 1, 2157.200),
(14, '2024-05-28', 2, 1, 1, 672.000),
(15, '2024-05-31', 2, 1, 1, 672.000),
(16, '2024-06-02', 3, 1, 1, 8271.690),
(17, '2024-06-03', 3, 1, 1, 2430.370),
(18, '2024-06-05', 3, 1, 1, 6208.350),
(19, '2024-06-06', 3, 1, 1, 1520.610),
(20, '2024-06-08', 5, 1, 1, 3916.340),
(21, '2024-06-14', 1, 1, 1, 3822.100),
(22, '2024-06-21', 1, 1, 1, 3373.490),
(23, '2024-06-28', 1, 1, 1, 3822.970),
(24, '2024-07-05', 1, 1, 1, 9370.500),
(25, '2024-07-15', 1, 1, 1, 10467.130),
(26, '2024-07-24', 1, 1, 1, 10484.340),
(27, '2024-07-30', 1, 1, 1, 2723.100),
(28, '2024-08-04', 1, 1, 1, 10228.960),
(29, '2024-08-14', 1, 1, 1, 6021.600),
(30, '2024-08-24', 1, 1, 1, 4964.870),
(31, '2024-09-03', 1, 1, 1, 9246.040),
(32, '2024-09-12', 1, 1, 1, 8058.790),
(33, '2024-09-24', 1, 1, 1, 10835.530),
(34, '2024-10-06', 1, 1, 1, 13922.920),
(35, '2024-10-16', 1, 1, 1, 12828.070),
(36, '2024-10-23', 1, 1, 1, 9978.550),
(37, '2024-10-29', 1, 1, 1, 9683.140),
(38, '2024-11-04', 1, 1, 1, 5915.200),
(39, '2024-11-14', 1, 1, 1, 16204.180),
(40, '2024-11-19', 1, 1, 1, 12016.870);

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `order_items_id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `pro_id` int(11) NOT NULL,
  `quantity` int(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`order_items_id`, `order_id`, `pro_id`, `quantity`) VALUES
(1, 1, 1, 20),
(2, 1, 2, 15),
(3, 1, 5, 10),
(4, 1, 8, 5),
(5, 1, 10, 8),
(6, 1, 11, 10),
(7, 1, 13, 2),
(8, 1, 15, 3),
(9, 2, 4, 20),
(10, 2, 5, 5),
(11, 2, 7, 10),
(12, 2, 9, 10),
(13, 2, 12, 6),
(14, 2, 14, 5),
(15, 3, 1, 2),
(16, 3, 2, 4),
(17, 3, 3, 3),
(18, 3, 4, 8),
(19, 3, 5, 10),
(20, 3, 6, 12),
(21, 3, 8, 4),
(22, 3, 11, 10),
(23, 3, 13, 3),
(24, 3, 14, 5),
(25, 3, 15, 6),
(26, 4, 2, 12),
(27, 4, 4, 30),
(28, 4, 8, 4),
(29, 4, 11, 20),
(30, 4, 14, 8),
(31, 5, 1, 1),
(32, 5, 2, 3),
(33, 5, 3, 5),
(34, 5, 4, 15),
(35, 5, 6, 30),
(36, 5, 8, 45),
(37, 5, 12, 20),
(38, 5, 14, 5),
(39, 6, 1, 1),
(40, 6, 2, 2),
(41, 7, 1, 2),
(42, 7, 4, 4),
(43, 8, 1, 4),
(44, 8, 7, 5),
(45, 8, 15, 6),
(46, 9, 3, 4),
(47, 9, 11, 9),
(48, 9, 13, 3),
(49, 9, 14, 4),
(50, 9, 16, 1),
(51, 10, 2, 4),
(52, 10, 3, 6),
(53, 10, 4, 2),
(54, 10, 5, 5),
(55, 10, 6, 6),
(56, 11, 1, 25),
(57, 11, 2, 125),
(58, 12, 8, 5),
(59, 12, 9, 7),
(60, 12, 10, 4),
(61, 12, 11, 9),
(62, 12, 12, 4),
(63, 13, 8, 5),
(64, 13, 9, 3),
(65, 13, 10, 7),
(66, 13, 11, 8),
(67, 13, 12, 3),
(68, 13, 16, 10),
(69, 14, 12, 6),
(70, 15, 12, 6),
(71, 16, 11, 10),
(72, 16, 12, 5),
(73, 16, 13, 7),
(74, 16, 14, 8),
(75, 17, 1, 9),
(76, 17, 2, 5),
(77, 17, 3, 7),
(78, 17, 11, 16),
(79, 18, 7, 10),
(80, 18, 13, 5),
(81, 18, 14, 8),
(82, 19, 7, 5),
(83, 19, 8, 7),
(84, 19, 14, 2),
(85, 20, 1, 23),
(86, 20, 2, 14),
(87, 20, 3, 15),
(88, 20, 4, 12),
(89, 20, 5, 16),
(90, 20, 6, 16),
(91, 20, 7, 15),
(92, 21, 1, 10),
(93, 21, 2, 12),
(94, 21, 3, 8),
(95, 21, 4, 10),
(96, 21, 5, 10),
(97, 21, 6, 10),
(98, 21, 7, 10),
(99, 21, 8, 10),
(100, 21, 9, 10),
(101, 21, 10, 10),
(102, 22, 1, 8),
(103, 22, 2, 8),
(104, 22, 3, 10),
(105, 22, 4, 9),
(106, 22, 5, 7),
(107, 22, 6, 8),
(108, 22, 7, 10),
(109, 22, 8, 9),
(110, 22, 9, 8),
(111, 22, 10, 10),
(112, 23, 1, 12),
(113, 23, 2, 10),
(114, 23, 3, 9),
(115, 23, 4, 10),
(116, 23, 5, 8),
(117, 23, 6, 10),
(118, 23, 7, 12),
(119, 23, 8, 10),
(120, 23, 9, 8),
(121, 23, 10, 12),
(122, 24, 1, 10),
(123, 24, 2, 10),
(124, 24, 3, 12),
(125, 24, 5, 8),
(126, 24, 6, 10),
(127, 24, 7, 12),
(128, 24, 8, 5),
(129, 24, 9, 5),
(130, 24, 10, 5),
(131, 24, 11, 6),
(132, 24, 12, 6),
(133, 24, 13, 4),
(134, 24, 14, 4),
(135, 24, 15, 4),
(136, 24, 16, 4),
(137, 25, 1, 10),
(138, 25, 2, 10),
(139, 25, 3, 10),
(140, 25, 4, 10),
(141, 25, 5, 8),
(142, 25, 6, 10),
(143, 25, 7, 7),
(144, 25, 8, 8),
(145, 25, 9, 12),
(146, 25, 10, 10),
(147, 25, 11, 9),
(148, 25, 12, 8),
(149, 25, 13, 4),
(150, 25, 14, 4),
(151, 25, 15, 3),
(152, 25, 16, 10),
(153, 26, 1, 10),
(154, 26, 2, 8),
(155, 26, 3, 5),
(156, 26, 4, 8),
(157, 26, 5, 9),
(158, 26, 6, 7),
(159, 26, 7, 12),
(160, 26, 8, 5),
(161, 26, 9, 8),
(162, 26, 10, 15),
(163, 26, 11, 10),
(164, 26, 12, 7),
(165, 26, 13, 3),
(166, 26, 14, 3),
(167, 26, 15, 6),
(168, 26, 16, 10),
(169, 27, 1, 15),
(170, 27, 2, 18),
(171, 27, 3, 7),
(172, 27, 4, 13),
(173, 27, 5, 8),
(174, 27, 6, 9),
(175, 27, 7, 12),
(176, 28, 8, 12),
(177, 28, 9, 12),
(178, 28, 10, 10),
(179, 28, 11, 7),
(180, 28, 12, 8),
(181, 28, 13, 4),
(182, 28, 14, 6),
(183, 28, 15, 6),
(184, 28, 16, 9),
(185, 29, 2, 12),
(186, 29, 5, 5),
(187, 29, 8, 7),
(188, 29, 10, 13),
(189, 29, 12, 6),
(190, 29, 14, 8),
(191, 29, 16, 11),
(192, 30, 2, 10),
(193, 30, 4, 7),
(194, 30, 6, 8),
(195, 30, 8, 9),
(196, 30, 10, 14),
(197, 30, 12, 12),
(198, 30, 14, 3),
(199, 30, 16, 20),
(200, 31, 1, 7),
(201, 31, 3, 6),
(202, 31, 5, 8),
(203, 31, 7, 11),
(204, 31, 9, 10),
(205, 31, 10, 6),
(206, 31, 12, 8),
(207, 31, 13, 5),
(208, 31, 14, 6),
(209, 31, 15, 4),
(210, 32, 1, 10),
(211, 32, 2, 15),
(212, 32, 3, 8),
(213, 32, 4, 12),
(214, 32, 6, 11),
(215, 32, 8, 6),
(216, 32, 10, 16),
(217, 32, 11, 12),
(218, 32, 13, 7),
(219, 32, 15, 3),
(220, 32, 16, 9),
(221, 33, 1, 18),
(222, 33, 2, 6),
(223, 33, 3, 23),
(224, 33, 4, 11),
(225, 33, 5, 7),
(226, 33, 7, 10),
(227, 33, 8, 9),
(228, 33, 9, 5),
(229, 33, 10, 6),
(230, 33, 11, 5),
(231, 33, 12, 3),
(232, 33, 13, 6),
(233, 33, 14, 4),
(234, 33, 15, 5),
(235, 33, 16, 10),
(236, 34, 1, 15),
(237, 34, 2, 12),
(238, 34, 3, 15),
(239, 34, 4, 18),
(240, 34, 5, 10),
(241, 34, 6, 18),
(242, 34, 7, 18),
(243, 34, 8, 15),
(244, 34, 9, 14),
(245, 34, 10, 12),
(246, 34, 11, 10),
(247, 34, 12, 12),
(248, 34, 13, 4),
(249, 34, 14, 4),
(250, 34, 15, 5),
(251, 34, 16, 10),
(252, 35, 1, 16),
(253, 35, 2, 18),
(254, 35, 3, 10),
(255, 35, 4, 12),
(256, 35, 5, 15),
(257, 35, 6, 14),
(258, 35, 7, 18),
(259, 35, 8, 6),
(260, 35, 9, 12),
(261, 35, 10, 20),
(262, 35, 11, 7),
(263, 35, 12, 5),
(264, 35, 13, 11),
(265, 35, 14, 2),
(266, 35, 15, 2),
(267, 35, 16, 10),
(268, 36, 1, 10),
(269, 36, 2, 10),
(270, 36, 3, 10),
(271, 36, 4, 10),
(272, 36, 5, 10),
(273, 36, 6, 10),
(274, 36, 7, 10),
(275, 36, 8, 10),
(276, 36, 9, 10),
(277, 36, 10, 12),
(278, 36, 11, 12),
(279, 36, 12, 12),
(280, 36, 13, 2),
(281, 36, 14, 2),
(282, 36, 15, 3),
(283, 36, 16, 15),
(284, 37, 1, 14),
(285, 37, 2, 5),
(286, 37, 3, 8),
(287, 37, 4, 13),
(288, 37, 5, 9),
(289, 37, 6, 6),
(290, 37, 7, 12),
(291, 37, 8, 24),
(292, 37, 9, 6),
(293, 37, 10, 11),
(294, 37, 11, 12),
(295, 37, 12, 13),
(296, 37, 13, 2),
(297, 37, 14, 2),
(298, 37, 15, 2),
(299, 38, 1, 5),
(300, 38, 2, 6),
(301, 38, 3, 4),
(302, 38, 4, 3),
(303, 38, 5, 8),
(304, 38, 6, 2),
(305, 38, 7, 5),
(306, 38, 8, 4),
(307, 38, 9, 6),
(308, 38, 10, 3),
(309, 38, 11, 4),
(310, 38, 12, 6),
(311, 38, 13, 2),
(312, 38, 14, 2),
(313, 38, 15, 2),
(314, 38, 16, 20),
(315, 39, 1, 20),
(316, 39, 2, 12),
(317, 39, 3, 20),
(318, 39, 4, 20),
(319, 39, 5, 16),
(320, 39, 6, 20),
(321, 39, 7, 12),
(322, 39, 8, 7),
(323, 39, 9, 13),
(324, 39, 10, 8),
(325, 39, 11, 21),
(326, 39, 12, 9),
(327, 39, 13, 7),
(328, 39, 14, 6),
(329, 39, 15, 2),
(330, 39, 16, 30),
(331, 40, 1, 14),
(332, 40, 2, 16),
(333, 40, 3, 20),
(334, 40, 4, 20),
(335, 40, 5, 15),
(336, 40, 6, 12),
(337, 40, 7, 10),
(338, 40, 8, 8),
(339, 40, 9, 8),
(340, 40, 10, 20),
(341, 40, 11, 6),
(342, 40, 12, 13),
(343, 40, 13, 3),
(344, 40, 14, 2),
(345, 40, 15, 6);

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `pro_id` int(11) NOT NULL,
  `pro_name` varchar(25) NOT NULL,
  `pro_desc` text DEFAULT NULL,
  `manufacturer_id` int(11) NOT NULL,
  `pro_price` decimal(10,3) NOT NULL,
  `unit` int(11) NOT NULL,
  `pro_cat` int(11) NOT NULL,
  `quantity` int(6) DEFAULT NULL,
  `pro_photo` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`pro_id`, `pro_name`, `pro_desc`, `manufacturer_id`, `pro_price`, `unit`, `pro_cat`, `quantity`, `pro_photo`) VALUES
(1, 'Butter Puff', '', 4, 16.670, 2, 1, 796, 'ButterPuff.jpg'),
(2, 'Corn Puff', '', 2, 16.670, 2, 1, 802, 'CornPuff.jpg'),
(3, 'Garlic Cheese Roll', '', 3, 39.570, 2, 1, 815, 'GarlicCheeseRoll.jpg'),
(4, 'Butter Stuffed Bun', '', 4, 42.000, 2, 1, 814, 'ButterStuffedBun.jpg'),
(5, 'Paneer Tikka S. Bun', '', 2, 52.500, 2, 1, 839, 'PaneerTikkaSBun.jpg'),
(6, 'Burger Bun 4 PCS', '', 1, 42.000, 2, 2, 835, 'BurgerBun4PCS.jpg'),
(7, 'Hot Dog Bun 4 PCS', '', 3, 46.000, 2, 2, 819, 'HotDogBun4PCS.jpg'),
(8, 'Garlic Loaf', '', 4, 47.230, 2, 2, 836, 'GarlicLoaf.jpg'),
(9, 'Dabeli Bun 12 PCS', '', 3, 48.500, 2, 2, 853, 'DabeliBun12PCS.jpg'),
(10, 'Pizza Base 4 PCS', '', 2, 35.650, 2, 2, 787, 'PizzaBase4PCS.jpg'),
(11, 'Pizza Sauce', '', 1, 120.000, 1, 9, 879, 'PizzaSauce.jpg'),
(12, 'Sweet Onion Sauce', '', 2, 112.000, 1, 9, 872, 'SweetOnionSauce.jpg'),
(13, 'Strawberry Cake 1 KG', '', 3, 381.670, 1, 3, 936, 'StrawberryCake1KG.jpg'),
(14, 'Choco Chips Cake 1 KG', '', 4, 480.000, 1, 3, 942, 'ChocoChipsCake1KG.jpg'),
(15, 'Belgium Cake 1 KG', '', 2, 395.670, 1, 3, 947, 'BelgiumCake1KG.jpg'),
(16, 'Soup 34', 'asd', 3, 23.000, 2, 5, 832, 'SOUP34.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `retailer`
--

CREATE TABLE `retailer` (
  `retailer_id` int(11) NOT NULL,
  `username` varchar(25) NOT NULL,
  `password` varchar(25) NOT NULL,
  `address` varchar(200) NOT NULL,
  `area_id` int(11) NOT NULL,
  `phone` varchar(10) NOT NULL,
  `email` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `retailer`
--

INSERT INTO `retailer` (`retailer_id`, `username`, `password`, `address`, `area_id`, `phone`, `email`) VALUES
(1, 'sneha', 'sneha123', 'A4 Ali Abad Appt, Kajal Park Soci, katihar, Bihar', 1, '9978454323', 'sneha45@gmail.com'),
(2, 'kirti', 'kirti123', 'Opp. Shivalik Complex, samastipur, Bihar', 2, '9898906523', 'kirti45@gmail.com'),
(3, 'shruti', 'shruti123', 'B/H Kakariya Lake, bhagalpur, Bihar', 3, '8980941941', 'shruti45@gmail.com'),
(4, 'rashmi', 'rashmi123', 'Near Vejalpur Police Station, patna, Bihar', 5, '7865340091', 'rashmi45@gmail.com'),
(5, 'surbhi', 'surbhi123', 'C4-Pushpak Complex, samastipur, Bihar', 4, '7898902365', 'surbhi45@gmail.com');

-- --------------------------------------------------------

--
-- Table structure for table `unit`
--

CREATE TABLE `unit` (
  `id` int(11) NOT NULL,
  `unit_name` varchar(20) NOT NULL,
  `unit_details` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `unit`
--

INSERT INTO `unit` (`id`, `unit_name`, `unit_details`) VALUES
(1, 'KG', 'Kilo Gram'),
(2, 'PCS', 'Pieces'),
(3, 'LTR', 'Litre');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `area`
--
ALTER TABLE `area`
  ADD PRIMARY KEY (`area_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`cat_id`);

--
-- Indexes for table `customer`
--
ALTER TABLE `customer`
  ADD PRIMARY KEY (`customer_id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `area_id` (`area_id`);

--
-- Indexes for table `customer_orders`
--
ALTER TABLE `customer_orders`
  ADD PRIMARY KEY (`customer_order_id`),
  ADD KEY `customer_id` (`customer_id`),
  ADD KEY `retailer_id` (`retailer_id`);

--
-- Indexes for table `customer_order_items`
--
ALTER TABLE `customer_order_items`
  ADD PRIMARY KEY (`order_item_id`),
  ADD UNIQUE KEY `unique_order_product` (`customer_order_id`,`product_id`),
  ADD KEY `customer_order_id` (`customer_order_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `distributor`
--
ALTER TABLE `distributor`
  ADD PRIMARY KEY (`dist_id`);

--
-- Indexes for table `invoice`
--
ALTER TABLE `invoice`
  ADD PRIMARY KEY (`invoice_id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `retailer_id` (`retailer_id`),
  ADD KEY `dist_id` (`dist_id`);

--
-- Indexes for table `invoice_items`
--
ALTER TABLE `invoice_items`
  ADD PRIMARY KEY (`invoice_items_id`),
  ADD KEY `invoice_id` (`invoice_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `manufacturer`
--
ALTER TABLE `manufacturer`
  ADD PRIMARY KEY (`man_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`),
  ADD KEY `retailer_id` (`retailer_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`order_items_id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `pro_id` (`pro_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`pro_id`),
  ADD KEY `unit` (`unit`),
  ADD KEY `pro_cat` (`pro_cat`);

--
-- Indexes for table `retailer`
--
ALTER TABLE `retailer`
  ADD PRIMARY KEY (`retailer_id`),
  ADD KEY `area_code` (`area_id`),
  ADD KEY `area_id` (`area_id`),
  ADD KEY `area_id_2` (`area_id`),
  ADD KEY `area_id_3` (`area_id`),
  ADD KEY `area_id_4` (`area_id`);

--
-- Indexes for table `unit`
--
ALTER TABLE `unit`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `area`
--
ALTER TABLE `area`
  MODIFY `area_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `cat_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `customer`
--
ALTER TABLE `customer`
  MODIFY `customer_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `customer_orders`
--
ALTER TABLE `customer_orders`
  MODIFY `customer_order_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `customer_order_items`
--
ALTER TABLE `customer_order_items`
  MODIFY `order_item_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `distributor`
--
ALTER TABLE `distributor`
  MODIFY `dist_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `invoice`
--
ALTER TABLE `invoice`
  MODIFY `invoice_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT for table `invoice_items`
--
ALTER TABLE `invoice_items`
  MODIFY `invoice_items_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=360;

--
-- AUTO_INCREMENT for table `manufacturer`
--
ALTER TABLE `manufacturer`
  MODIFY `man_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `order_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `order_items_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=346;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `pro_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `retailer`
--
ALTER TABLE `retailer`
  MODIFY `retailer_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `unit`
--
ALTER TABLE `unit`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `customer`
--
ALTER TABLE `customer`
  ADD CONSTRAINT `customer_area_fk` FOREIGN KEY (`area_id`) REFERENCES `area` (`area_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `customer_orders`
--
ALTER TABLE `customer_orders`
  ADD CONSTRAINT `customer_orders_customer_fk` FOREIGN KEY (`customer_id`) REFERENCES `customer` (`customer_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `customer_orders_retailer_fk` FOREIGN KEY (`retailer_id`) REFERENCES `retailer` (`retailer_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `customer_order_items`
--
ALTER TABLE `customer_order_items`
  ADD CONSTRAINT `customer_order_items_order_fk` FOREIGN KEY (`customer_order_id`) REFERENCES `customer_orders` (`customer_order_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `customer_order_items_product_fk` FOREIGN KEY (`product_id`) REFERENCES `products` (`pro_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `invoice`
--
ALTER TABLE `invoice`
  ADD CONSTRAINT `invoice_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `invoice_ibfk_2` FOREIGN KEY (`retailer_id`) REFERENCES `retailer` (`retailer_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `invoice_ibfk_3` FOREIGN KEY (`dist_id`) REFERENCES `distributor` (`dist_id`) ON UPDATE CASCADE;

--
-- Constraints for table `invoice_items`
--
ALTER TABLE `invoice_items`
  ADD CONSTRAINT `invoice_items_ibfk_1` FOREIGN KEY (`invoice_id`) REFERENCES `invoice` (`invoice_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `invoice_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`pro_id`) ON UPDATE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`retailer_id`) REFERENCES `retailer` (`retailer_id`) ON UPDATE CASCADE;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`pro_id`) REFERENCES `products` (`pro_id`) ON UPDATE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`unit`) REFERENCES `unit` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `products_ibfk_2` FOREIGN KEY (`pro_cat`) REFERENCES `categories` (`cat_id`) ON UPDATE CASCADE;

--
-- Constraints for table `retailer`
--
ALTER TABLE `retailer`
  ADD CONSTRAINT `retailer_ibfk_1` FOREIGN KEY (`area_id`) REFERENCES `area` (`area_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
