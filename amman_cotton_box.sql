-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 05, 2026 at 11:11 AM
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
-- Database: `amman_cotton_box`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin_session`
--

CREATE TABLE `admin_session` (
  `token` varchar(64) NOT NULL,
  `user_id` int(11) NOT NULL,
  `expires_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin_session`
--

INSERT INTO `admin_session` (`token`, `user_id`, `expires_at`) VALUES
('3676888135e7af4437770500031be28f449531c87ae4dbbea2e7db1212b45fd0', 1, '2026-04-01 04:08:10'),
('773ec83a85acbbb505e638d0eea9a5f9199afb499f24e5d8f9562b904361d8e6', 1, '2026-04-01 04:11:58'),
('79f5e3170414516e57449f42633d7130ca2d87e078158ccc7e454fbc97ba73e0', 1, '2026-04-01 04:08:42'),
('7b54f74aafaa472f3ca07629774266ab1f175cc0011e5bc2f4fb6bc59edb77f2', 1, '2026-04-01 03:29:38'),
('bbb57813bc55b9ea99f9117d2db83de5ed34ffd926ddc71211ae239d1b21a94f', 1, '2026-04-01 03:29:53'),
('c158b8f842a50ab23257347bcc65b5ea672ff429b36d04288d62d5f4415460f1', 1, '2026-04-01 05:42:11'),
('e9e414d157cdc88b97624c5a2cd045ad0d99417d30945f930c44210b369d13b4', 1, '2026-04-01 04:09:21');

-- --------------------------------------------------------

--
-- Table structure for table `admin_user`
--

CREATE TABLE `admin_user` (
  `id` int(11) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password_hash` varchar(64) NOT NULL,
  `name` varchar(255) NOT NULL,
  `role` varchar(50) DEFAULT 'admin',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin_user`
--

INSERT INTO `admin_user` (`id`, `email`, `password_hash`, `name`, `role`, `created_at`) VALUES
(1, 'sapackers@gmail.com', 'efa3457fc4978cf67295c06472bec04078014b83f4380b9bbf3e502ae3823f3a', 'SA Packers Admin', 'superadmin', '2026-03-31 01:28:01'),
(2, 'check@gmail.com', '12345', 'Check', 'admin', '2026-03-31 01:32:14');

-- --------------------------------------------------------

--
-- Table structure for table `password_reset`
--

CREATE TABLE `password_reset` (
  `token` varchar(20) NOT NULL,
  `email` varchar(255) NOT NULL,
  `expires_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `product`
--

CREATE TABLE `product` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `ply_type` int(11) NOT NULL,
  `color` varchar(100) NOT NULL,
  `length` double NOT NULL,
  `width` double NOT NULL,
  `height` double NOT NULL,
  `price_estimate` double NOT NULL,
  `image_url` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product`
--

INSERT INTO `product` (`id`, `name`, `ply_type`, `color`, `length`, `width`, `height`, `price_estimate`, `image_url`) VALUES
(1, 'Standard Shipping Box - 3 Ply', 3, 'Brown', 12, 10, 8, 15, 'images/machine-main.jpg'),
(2, 'Heavy Duty Box - 5 Ply', 5, 'Brown', 18, 14, 12, 32.5, 'images/machine-2.jpg'),
(3, 'Premium White Box - 3 Ply', 3, 'White', 10, 8, 6, 22, 'images/storage-unit.jpg'),
(4, 'Custom Printed Box - 5 Ply', 5, 'Custom Printed', 16, 12, 10, 45, 'images/jump-machine.jpg'),
(5, 'Industrial Crate Box - 7 Ply', 7, 'Brown', 24, 18, 16, 63.33, 'images/working-employee.jpg'),
(6, 'Compact Mailer Box - 3 Ply', 3, 'Brown', 8, 6, 4, 12, 'images/machine-image.jpg'),
(7, 'Large Storage Box - 5 Ply', 5, 'Brown', 22, 16, 14, 48, 'images/storage-unit.jpg'),
(8, 'Fragile Item Box - 7 Ply', 7, 'White', 14, 14, 14, 58.67, 'images/jump-machine.jpg'),
(9, 'E-Commerce Box - 3 Ply', 3, 'White', 14, 10, 6, 17.33, 'images/machine-2.jpg'),
(10, 'Archive Document Box - 5 Ply', 5, 'Brown', 16, 12, 10, 28, 'images/working-employee.jpg'),
(11, 'Electronics Packaging - 7 Ply', 7, 'Custom Printed', 20, 16, 12, 70, 'images/machine-image.jpg'),
(12, 'Food Grade Box - 3 Ply', 3, 'White', 12, 12, 8, 22.67, 'images/machine-main.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `quote_item`
--

CREATE TABLE `quote_item` (
  `id` int(11) NOT NULL,
  `quote_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `quote_item`
--

INSERT INTO `quote_item` (`id`, `quote_id`, `product_id`, `quantity`) VALUES
(1, 1, 1, 50),
(2, 1, 5, 25),
(3, 1, 12, 25);

-- --------------------------------------------------------

--
-- Table structure for table `quote_request`
--

CREATE TABLE `quote_request` (
  `id` int(11) NOT NULL,
  `customer_name` varchar(255) NOT NULL,
  `customer_email` varchar(255) NOT NULL,
  `customer_phone` varchar(50) NOT NULL,
  `company` varchar(255) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `delivery_timeline` varchar(255) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `status` varchar(50) DEFAULT 'Pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `quote_request`
--

INSERT INTO `quote_request` (`id`, `customer_name`, `customer_email`, `customer_phone`, `company`, `city`, `delivery_timeline`, `notes`, `status`, `created_at`) VALUES
(1, 'Check', 'cheak@gmail.com', '+874515822568', 'heck', 'chennai', '1 month', 'quote', 'Rejected', '2026-03-31 03:44:52');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin_session`
--
ALTER TABLE `admin_session`
  ADD PRIMARY KEY (`token`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `admin_user`
--
ALTER TABLE `admin_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `password_reset`
--
ALTER TABLE `password_reset`
  ADD PRIMARY KEY (`token`);

--
-- Indexes for table `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `quote_item`
--
ALTER TABLE `quote_item`
  ADD PRIMARY KEY (`id`),
  ADD KEY `quote_id` (`quote_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `quote_request`
--
ALTER TABLE `quote_request`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin_user`
--
ALTER TABLE `admin_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `product`
--
ALTER TABLE `product`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `quote_item`
--
ALTER TABLE `quote_item`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `quote_request`
--
ALTER TABLE `quote_request`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `admin_session`
--
ALTER TABLE `admin_session`
  ADD CONSTRAINT `admin_session_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `admin_user` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `quote_item`
--
ALTER TABLE `quote_item`
  ADD CONSTRAINT `quote_item_ibfk_1` FOREIGN KEY (`quote_id`) REFERENCES `quote_request` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `quote_item_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
