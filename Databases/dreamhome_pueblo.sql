-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 14, 2025 at 05:41 PM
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
-- Database: `dreamhome_pueblo`
--

-- --------------------------------------------------------

--
-- Table structure for table `appointment`
--

CREATE TABLE `appointment` (
  `appointment_id` int(11) NOT NULL,
  `property_id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `appointment_datetime` datetime NOT NULL,
  `duration_minutes` int(11) DEFAULT 60,
  `status` varchar(50) DEFAULT 'scheduled' COMMENT 'scheduled, confirmed, completed, cancelled, no_show',
  `notes` text DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL COMMENT 'employee_id or customer_id',
  `date_created` datetime DEFAULT current_timestamp(),
  `date_updated` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `appointment`
--

INSERT INTO `appointment` (`appointment_id`, `property_id`, `customer_id`, `appointment_datetime`, `duration_minutes`, `status`, `notes`, `created_by`, `date_created`, `date_updated`) VALUES
(1, 23, 3, '2025-12-26 23:34:04', 120, 'completed', NULL, 3, '2025-12-14 23:34:04', '2025-12-14 23:34:04'),
(2, 16, 1, '2025-12-08 23:34:04', 120, 'scheduled', NULL, 2, '2025-12-14 23:34:04', '2025-12-14 23:34:04'),
(3, 8, 1, '2025-12-14 23:34:04', 90, 'confirmed', NULL, 2, '2025-12-14 23:34:04', '2025-12-14 23:34:04'),
(4, 16, 4, '2026-01-09 23:34:04', 30, 'confirmed', NULL, 3, '2025-12-14 23:34:04', '2025-12-14 23:34:04'),
(5, 2, 5, '2025-12-24 23:34:04', 60, 'completed', NULL, 2, '2025-12-14 23:34:04', '2025-12-14 23:34:04'),
(6, 12, 1, '2025-12-18 23:34:04', 120, 'completed', NULL, 5, '2025-12-14 23:34:04', '2025-12-14 23:34:04'),
(7, 4, 3, '2025-12-30 23:34:04', 30, 'cancelled', NULL, 4, '2025-12-14 23:34:04', '2025-12-14 23:34:04'),
(8, 3, 5, '2025-12-15 23:34:04', 90, 'scheduled', NULL, 5, '2025-12-14 23:34:04', '2025-12-14 23:34:04'),
(9, 18, 3, '2026-01-10 23:34:04', 90, 'scheduled', NULL, 3, '2025-12-14 23:34:04', '2025-12-14 23:34:04'),
(10, 3, 4, '2025-12-22 23:34:04', 120, 'cancelled', NULL, 4, '2025-12-14 23:34:04', '2025-12-14 23:34:04'),
(11, 14, 3, '2026-01-10 23:34:04', 120, 'cancelled', NULL, 3, '2025-12-14 23:34:04', '2025-12-14 23:34:04'),
(12, 2, 1, '2026-01-10 23:34:04', 90, 'cancelled', NULL, 5, '2025-12-14 23:34:04', '2025-12-14 23:34:04');

-- --------------------------------------------------------

--
-- Table structure for table `customer`
--

CREATE TABLE `customer` (
  `customer_id` int(11) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `middle_name` varchar(100) DEFAULT NULL,
  `last_name` varchar(100) NOT NULL,
  `contact_number` varchar(20) DEFAULT NULL,
  `email_address` varchar(255) DEFAULT NULL,
  `barangay` varchar(100) DEFAULT NULL,
  `full_address` text DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `password_hash` varchar(255) DEFAULT NULL,
  `date_registered` datetime DEFAULT current_timestamp(),
  `last_login` datetime DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customer`
--

INSERT INTO `customer` (`customer_id`, `first_name`, `middle_name`, `last_name`, `contact_number`, `email_address`, `barangay`, `full_address`, `city`, `password_hash`, `date_registered`, `last_login`, `is_active`) VALUES
(1, 'Jennifer', 'Ann', 'Lee', '+63-917-701-1111', 'jennifer.lee@email.com', 'Carmen', '111 Carmen Street', 'Cagayan de Oro', NULL, '2025-12-14 23:34:04', NULL, 1),
(2, 'Mark', 'Anthony', 'Tan', '+63-917-702-2222', 'mark.tan@email.com', 'Macasandig', '222 Macasandig Avenue', 'Cagayan de Oro', NULL, '2025-12-14 23:34:04', NULL, 1),
(3, 'Lisa', 'Marie', 'Chua', '+63-917-703-3333', 'lisa.chua@email.com', 'Lapasan', '333 Lapasan Road', 'Cagayan de Oro', NULL, '2025-12-14 23:34:04', NULL, 1),
(4, 'James', 'Patrick', 'Ong', '+63-917-704-4444', 'james.ong@email.com', 'Pueblo', '444 Pueblo Drive', 'Cagayan de Oro', NULL, '2025-12-14 23:34:04', NULL, 1),
(5, 'Michelle', 'Grace', 'Lim', '+63-917-705-5555', 'michelle.lim@email.com', 'Gusa', '555 Gusa Boulevard', 'Cagayan de Oro', NULL, '2025-12-14 23:34:04', NULL, 1);

-- --------------------------------------------------------

--
-- Table structure for table `message_communication`
--

CREATE TABLE `message_communication` (
  `message_id` int(11) NOT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `owner_id` int(11) DEFAULT NULL,
  `employee_id` int(11) DEFAULT NULL COMMENT 'if message involves staff',
  `property_id` int(11) DEFAULT NULL,
  `message_content` text NOT NULL,
  `sender_type` varchar(50) NOT NULL COMMENT 'customer, owner, employee',
  `receiver_type` varchar(50) NOT NULL COMMENT 'customer, owner, employee',
  `is_read` tinyint(1) DEFAULT 0,
  `timestamp` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `message_communication`
--

INSERT INTO `message_communication` (`message_id`, `customer_id`, `owner_id`, `employee_id`, `property_id`, `message_content`, `sender_type`, `receiver_type`, `is_read`, `timestamp`) VALUES
(1, 0, 0, NULL, 1, 'Hello, I am interested in viewing this property. When is it available?', 'customer', '1', 1, '2025-12-14 23:34:04'),
(2, NULL, NULL, 1, 1, 'The property is available for viewing this weekend. Would Saturday 2PM work for you?', 'employee', '1', 0, '2025-12-14 23:34:04'),
(3, 0, 0, NULL, 1, 'Yes, Saturday 2PM works perfectly. Thank you!', 'customer', '1', 0, '2025-12-14 23:34:04'),
(4, 0, 0, NULL, 2, 'I have a question about the property price. Is it negotiable?', 'customer', '1', 1, '2025-12-14 23:34:04'),
(5, NULL, NULL, NULL, 1, 'Yes, the price is negotiable. We can discuss it during the viewing.', 'owner', '2', 0, '2025-12-14 23:34:04'),
(6, 0, 0, NULL, 3, 'What are the payment terms for this property?', 'customer', '1', 0, '2025-12-14 23:34:04'),
(7, NULL, NULL, 3, 1, 'We offer flexible payment plans. Let me send you the details.', 'employee', '3', 1, '2025-12-14 23:34:04');

-- --------------------------------------------------------

--
-- Table structure for table `property`
--

CREATE TABLE `property` (
  `property_id` int(11) NOT NULL,
  `owner_id` int(11) DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(15,2) NOT NULL,
  `listing_type` varchar(50) NOT NULL COMMENT 'sale, rent, lease',
  `property_type` varchar(50) DEFAULT NULL COMMENT 'house, condo, apartment, lot, commercial',
  `bedrooms` int(11) DEFAULT NULL,
  `bathrooms` int(11) DEFAULT NULL,
  `floor_area` decimal(10,2) DEFAULT NULL COMMENT 'in square meters',
  `lot_area` decimal(10,2) DEFAULT NULL COMMENT 'in square meters',
  `barangay` varchar(100) DEFAULT NULL,
  `full_address` text DEFAULT NULL,
  `city` varchar(100) DEFAULT 'Cagayan de Oro',
  `status` varchar(50) DEFAULT 'available' COMMENT 'available, sold, rented, pending, inactive',
  `featured` tinyint(1) DEFAULT 0,
  `date_posted` datetime DEFAULT current_timestamp(),
  `date_updated` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `property`
--

INSERT INTO `property` (`property_id`, `owner_id`, `title`, `description`, `price`, `listing_type`, `property_type`, `bedrooms`, `bathrooms`, `floor_area`, `lot_area`, `barangay`, `full_address`, `city`, `status`, `featured`, `date_posted`, `date_updated`) VALUES
(1, 1, 'Apartment in Gusa', 'Beautiful apartment located in Gusa. 2 bedroom(s), 3 bathroom(s). Floor area: 62.25 sqm, Lot area: 343.49 sqm.', 3141678.68, 'sale', 'apartment', 2, 3, 62.25, 343.49, 'Gusa', '329 Gusa Street, Gusa, Cagayan de Oro', 'Cagayan de Oro', 'available', 1, '2025-12-14 23:34:04', '2025-12-14 23:34:04'),
(2, 2, 'House in Carmen', 'Beautiful house located in Carmen. 1 bedroom(s), 4 bathroom(s). Floor area: 172.04 sqm, Lot area: 67.45 sqm.', 42339.26, 'lease', 'house', 1, 4, 172.04, 67.45, 'Carmen', '829 Carmen Street, Carmen, Cagayan de Oro', 'Cagayan de Oro', 'pending', 1, '2025-12-14 23:34:04', '2025-12-14 23:34:04'),
(3, 3, 'Condo in Bulua', 'Beautiful condo located in Bulua. 1 bedroom(s), 1 bathroom(s). Floor area: 39.9 sqm, Lot area: 235.43 sqm.', 2083841.98, 'sale', 'condo', 1, 1, 39.90, 235.43, 'Bulua', '150 Bulua Street, Bulua, Cagayan de Oro', 'Cagayan de Oro', 'pending', 0, '2025-12-14 23:34:04', '2025-12-14 23:34:04'),
(4, 4, 'House in Kauswagan', 'Beautiful house located in Kauswagan. 3 bedroom(s), 4 bathroom(s). Floor area: 174.65 sqm, Lot area: 470.88 sqm.', 65544.45, 'lease', 'house', 3, 4, 174.65, 470.88, 'Kauswagan', '191 Kauswagan Street, Kauswagan, Cagayan de Oro', 'Cagayan de Oro', 'available', 1, '2025-12-14 23:34:04', '2025-12-14 23:34:04'),
(5, 5, 'Condo in Kauswagan', 'Beautiful condo located in Kauswagan. 1 bedroom(s), 2 bathroom(s). Floor area: 186.55 sqm, Lot area: 177.29 sqm.', 64593.42, 'lease', 'condo', 1, 2, 186.55, 177.29, 'Kauswagan', '533 Kauswagan Street, Kauswagan, Cagayan de Oro', 'Cagayan de Oro', 'pending', 0, '2025-12-14 23:34:04', '2025-12-14 23:34:04'),
(6, 6, 'Lot in Bulua', 'Beautiful lot located in Bulua. Floor area: None sqm, Lot area: 379.16 sqm.', 96236.07, 'lease', 'lot', NULL, NULL, NULL, 379.16, 'Bulua', '695 Bulua Street, Bulua, Cagayan de Oro', 'Cagayan de Oro', 'available', 1, '2025-12-14 23:34:04', '2025-12-14 23:34:04'),
(7, 7, 'Commercial in Carmen', 'Beautiful commercial located in Carmen. Floor area: 45.56 sqm, Lot area: 431.68 sqm.', 34135.29, 'lease', 'commercial', NULL, NULL, 45.56, 431.68, 'Carmen', '566 Carmen Street, Carmen, Cagayan de Oro', 'Cagayan de Oro', 'available', 0, '2025-12-14 23:34:04', '2025-12-14 23:34:04'),
(8, 8, 'Commercial in Lapasan', 'Beautiful commercial located in Lapasan. Floor area: 250.26 sqm, Lot area: 318.02 sqm.', 19726.90, 'rent', 'commercial', NULL, NULL, 250.26, 318.02, 'Lapasan', '518 Lapasan Street, Lapasan, Cagayan de Oro', 'Cagayan de Oro', 'pending', 0, '2025-12-14 23:34:04', '2025-12-14 23:34:04'),
(9, 3, 'Apartment in Gusa', 'Beautiful apartment located in Gusa. 4 bedroom(s), 2 bathroom(s). Floor area: 194.57 sqm, Lot area: 443.33 sqm.', 40056.83, 'rent', 'apartment', 4, 2, 194.57, 443.33, 'Gusa', '204 Gusa Street, Gusa, Cagayan de Oro', 'Cagayan de Oro', 'pending', 0, '2025-12-14 23:34:04', '2025-12-14 23:34:04'),
(10, 4, 'Condo in Macasandig', 'Beautiful condo located in Macasandig. 3 bedroom(s), 4 bathroom(s). Floor area: 240.91 sqm, Lot area: 167.79 sqm.', 74970.61, 'lease', 'condo', 3, 4, 240.91, 167.79, 'Macasandig', '420 Macasandig Street, Macasandig, Cagayan de Oro', 'Cagayan de Oro', 'pending', 0, '2025-12-14 23:34:04', '2025-12-14 23:34:04'),
(11, 3, 'House in Lapasan', 'Beautiful house located in Lapasan. 2 bedroom(s), 1 bathroom(s). Floor area: 52.91 sqm, Lot area: 464.0 sqm.', 4300565.39, 'sale', 'house', 2, 1, 52.91, 464.00, 'Lapasan', '410 Lapasan Street, Lapasan, Cagayan de Oro', 'Cagayan de Oro', 'pending', 1, '2025-12-14 23:34:04', '2025-12-14 23:34:04'),
(12, 7, 'Lot in Carmen', 'Beautiful lot located in Carmen. Floor area: None sqm, Lot area: 424.05 sqm.', 48816.72, 'lease', 'lot', NULL, NULL, NULL, 424.05, 'Carmen', '657 Carmen Street, Carmen, Cagayan de Oro', 'Cagayan de Oro', 'pending', 1, '2025-12-14 23:34:04', '2025-12-14 23:34:04'),
(13, 2, 'Commercial in Kauswagan', 'Beautiful commercial located in Kauswagan. Floor area: 230.22 sqm, Lot area: 265.42 sqm.', 95826.94, 'lease', 'commercial', NULL, NULL, 230.22, 265.42, 'Kauswagan', '812 Kauswagan Street, Kauswagan, Cagayan de Oro', 'Cagayan de Oro', 'available', 1, '2025-12-14 23:34:04', '2025-12-14 23:34:04'),
(14, 3, 'Apartment in Carmen', 'Beautiful apartment located in Carmen. 4 bedroom(s), 4 bathroom(s). Floor area: 216.63 sqm, Lot area: 391.39 sqm.', 97793.42, 'lease', 'apartment', 4, 4, 216.63, 391.39, 'Carmen', '950 Carmen Street, Carmen, Cagayan de Oro', 'Cagayan de Oro', 'pending', 1, '2025-12-14 23:34:04', '2025-12-14 23:34:04'),
(15, 2, 'Commercial in Pueblo', 'Beautiful commercial located in Pueblo. Floor area: 193.41 sqm, Lot area: 51.87 sqm.', 12496.95, 'rent', 'commercial', NULL, NULL, 193.41, 51.87, 'Pueblo', '409 Pueblo Street, Pueblo, Cagayan de Oro', 'Cagayan de Oro', 'available', 1, '2025-12-14 23:34:04', '2025-12-14 23:34:04'),
(16, 3, 'Commercial in Kauswagan', 'Beautiful commercial located in Kauswagan. Floor area: 157.77 sqm, Lot area: 385.95 sqm.', 15798.36, 'lease', 'commercial', NULL, NULL, 157.77, 385.95, 'Kauswagan', '693 Kauswagan Street, Kauswagan, Cagayan de Oro', 'Cagayan de Oro', 'pending', 1, '2025-12-14 23:34:04', '2025-12-14 23:34:04'),
(17, 7, 'Lot in Gusa', 'Beautiful lot located in Gusa. Floor area: None sqm, Lot area: 316.52 sqm.', 49779.33, 'rent', 'lot', NULL, NULL, NULL, 316.52, 'Gusa', '391 Gusa Street, Gusa, Cagayan de Oro', 'Cagayan de Oro', 'available', 1, '2025-12-14 23:34:04', '2025-12-14 23:34:04'),
(18, 6, 'Commercial in Bulua', 'Beautiful commercial located in Bulua. Floor area: 187.49 sqm, Lot area: 480.93 sqm.', 35851.33, 'rent', 'commercial', NULL, NULL, 187.49, 480.93, 'Bulua', '767 Bulua Street, Bulua, Cagayan de Oro', 'Cagayan de Oro', 'pending', 0, '2025-12-14 23:34:04', '2025-12-14 23:34:04'),
(19, 3, 'Commercial in Kauswagan', 'Beautiful commercial located in Kauswagan. Floor area: 224.56 sqm, Lot area: 353.56 sqm.', 19047.72, 'rent', 'commercial', NULL, NULL, 224.56, 353.56, 'Kauswagan', '156 Kauswagan Street, Kauswagan, Cagayan de Oro', 'Cagayan de Oro', 'inactive', 1, '2025-12-14 23:34:04', '2025-12-14 23:34:04'),
(20, 2, 'Lot in Kauswagan', 'Beautiful lot located in Kauswagan. Floor area: None sqm, Lot area: 315.56 sqm.', 1716061.00, 'sale', 'lot', NULL, NULL, NULL, 315.56, 'Kauswagan', '994 Kauswagan Street, Kauswagan, Cagayan de Oro', 'Cagayan de Oro', 'inactive', 1, '2025-12-14 23:34:04', '2025-12-14 23:34:04'),
(21, 7, 'House in Bulua', 'Beautiful house located in Bulua. 3 bedroom(s), 1 bathroom(s). Floor area: 179.71 sqm, Lot area: 110.55 sqm.', 2909466.39, 'sale', 'house', 3, 1, 179.71, 110.55, 'Bulua', '174 Bulua Street, Bulua, Cagayan de Oro', 'Cagayan de Oro', 'rented', 1, '2025-12-14 23:34:04', '2025-12-14 23:34:04'),
(22, 5, 'House in Bulua', 'Beautiful house located in Bulua. 1 bedroom(s), 3 bathroom(s). Floor area: 189.61 sqm, Lot area: 248.81 sqm.', 27746.81, 'rent', 'house', 1, 3, 189.61, 248.81, 'Bulua', '653 Bulua Street, Bulua, Cagayan de Oro', 'Cagayan de Oro', 'available', 1, '2025-12-14 23:34:04', '2025-12-14 23:34:04'),
(23, 3, 'Condo in Kauswagan', 'Beautiful condo located in Kauswagan. 3 bedroom(s), 3 bathroom(s). Floor area: 287.57 sqm, Lot area: 320.73 sqm.', 36115.12, 'rent', 'condo', 3, 3, 287.57, 320.73, 'Kauswagan', '723 Kauswagan Street, Kauswagan, Cagayan de Oro', 'Cagayan de Oro', 'inactive', 0, '2025-12-14 23:34:04', '2025-12-14 23:34:04');

-- --------------------------------------------------------

--
-- Table structure for table `property_owner`
--

CREATE TABLE `property_owner` (
  `owner_id` int(11) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `middle_name` varchar(100) DEFAULT NULL,
  `last_name` varchar(100) NOT NULL,
  `contact_number` varchar(20) DEFAULT NULL,
  `email_address` varchar(255) DEFAULT NULL,
  `barangay` varchar(100) DEFAULT NULL,
  `full_address` text DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `password_hash` varchar(255) DEFAULT NULL,
  `date_registered` datetime DEFAULT current_timestamp(),
  `last_login` datetime DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `property_owner`
--

INSERT INTO `property_owner` (`owner_id`, `first_name`, `middle_name`, `last_name`, `contact_number`, `email_address`, `barangay`, `full_address`, `city`, `password_hash`, `date_registered`, `last_login`, `is_active`) VALUES
(1, 'Roberto', 'Santos', 'Cruz', '+63-917-601-1111', 'roberto.santos@email.com', 'Carmen', '123 Carmen Street, Carmen', 'Cagayan de Oro', 'scrypt:32768:8:1$QUU9tie0kRDRNu8o$21677c9ac4d21e909e41908fcedec4a182bb768b21fc2592b8973341f75c98e4280f896a169e28389e96c509b478ee9dc292331d47e6cbec99c2d58eb74debf4', '2025-12-14 23:34:03', NULL, 1),
(2, 'Maria', 'Gonzales', 'Reyes', '+63-917-602-2222', 'maria.gonzales@email.com', 'Macasandig', '456 Macasandig Avenue', 'Cagayan de Oro', 'scrypt:32768:8:1$khHP2TtvUuljRc3L$915794a03f810e3e61d455d0131198b2953488804a941f034c090668db509d19adc15a69cd609c58ad842fa336f35e6654774a64c5b8bba2b27cb2178ca7391d', '2025-12-14 23:34:03', NULL, 1),
(3, 'Jose', 'Fernandez', 'Lopez', '+63-917-603-3333', 'jose.fernandez@email.com', 'Lapasan', '789 Lapasan Road', 'Cagayan de Oro', 'scrypt:32768:8:1$CAXM9zj4h5vHypNA$02df5ddf02282111b7a3d295ea5594224fbf2bc1b0fcb7c497306f8ef0c91ae5df6bfe06958e2426a75950d4021ee867382d1ad2931e0321a3e51b217a14cc9f', '2025-12-14 23:34:03', NULL, 1),
(4, 'Carmen', 'Torres', 'Martinez', '+63-917-604-4444', 'carmen.torres@email.com', 'Pueblo', '321 Pueblo Drive', 'Cagayan de Oro', 'scrypt:32768:8:1$FTy6mrmNaQo0aefm$867aa1ba1fd3855d02bd66a53397c25776bf4ba9a94eaf4fedf8da69a243f4643df57f900b497087fc07c65d76c2a411f4b18b8b00ab946327ad18a3b7d253d9', '2025-12-14 23:34:03', NULL, 1),
(5, 'Pedro', 'Ramos', 'Diaz', '+63-917-605-5555', 'pedro.ramos@email.com', 'Gusa', '654 Gusa Boulevard', 'Cagayan de Oro', 'scrypt:32768:8:1$uhJrxYUbCLkNi25J$364b76c7c7ad75f0949c8206593e615375d0ef6b776a52de85b53671e1d94e13d9c0ec934e443bb42f03106bb0a3658b6c621b150f7180885df576cf0b549930', '2025-12-14 23:34:03', NULL, 1),
(6, 'Lourdes', 'Villanueva', 'Alvarez', '+63-917-606-6666', 'lourdes.villanueva@email.com', 'Kauswagan', '789 Kauswagan Boulevard', 'Cagayan de Oro', 'scrypt:32768:8:1$teiZVpC9cAWSX9pD$c16c71f1423a400e7abbc1fa6719ef76651cb91d0626dd557cdc4533f66e3d269639b8c820624f52a67e41da0e88df73991cfb0ef94466f3797f6eb978013065', '2025-12-14 23:34:04', NULL, 1),
(7, 'Ricardo', 'Bautista', 'Castro', '+63-917-607-7777', 'ricardo.bautista@email.com', 'Bulua', '456 Bulua Street', 'Cagayan de Oro', 'scrypt:32768:8:1$VC9OFubQ2a375RnK$a1fb72b0ae4d57b802ccbc69304ebdf883111c668762383c03cd246857656050f45e622603ad162f377bd8d79cb17f394783fc6eb02000f3d00a18fa984bf8f1', '2025-12-14 23:34:04', NULL, 1),
(8, 'Elena', 'Mendoza', 'Ramos', '+63-917-608-8888', 'elena.mendoza@email.com', 'Nazareth', '321 Nazareth Avenue', 'Cagayan de Oro', 'scrypt:32768:8:1$SWtR3HpY2mpMISJD$b791f5db4a5e0aba89cfbde67b53baffe0c44b18aac485e952db3e9704dec8d2f170494da88992bab3576a019c1851840d821d3c2ae1f0cf0db3a4a6f3f35b93', '2025-12-14 23:34:04', NULL, 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `appointment`
--
ALTER TABLE `appointment`
  ADD PRIMARY KEY (`appointment_id`),
  ADD KEY `idx_property_id` (`property_id`),
  ADD KEY `idx_customer_id` (`customer_id`),
  ADD KEY `idx_appointment_datetime` (`appointment_datetime`),
  ADD KEY `idx_status` (`status`);

--
-- Indexes for table `customer`
--
ALTER TABLE `customer`
  ADD PRIMARY KEY (`customer_id`),
  ADD KEY `idx_email_address` (`email_address`),
  ADD KEY `idx_is_active` (`is_active`),
  ADD KEY `idx_date_registered` (`date_registered`);

--
-- Indexes for table `message_communication`
--
ALTER TABLE `message_communication`
  ADD PRIMARY KEY (`message_id`),
  ADD KEY `idx_customer_id` (`customer_id`),
  ADD KEY `idx_owner_id` (`owner_id`),
  ADD KEY `idx_employee_id` (`employee_id`),
  ADD KEY `idx_property_id` (`property_id`),
  ADD KEY `idx_sender_type` (`sender_type`),
  ADD KEY `idx_timestamp` (`timestamp`),
  ADD KEY `idx_is_read` (`is_read`);

--
-- Indexes for table `property`
--
ALTER TABLE `property`
  ADD PRIMARY KEY (`property_id`),
  ADD KEY `idx_owner_id` (`owner_id`),
  ADD KEY `idx_listing_type` (`listing_type`),
  ADD KEY `idx_property_type` (`property_type`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_barangay` (`barangay`),
  ADD KEY `idx_price` (`price`),
  ADD KEY `idx_featured` (`featured`),
  ADD KEY `idx_date_posted` (`date_posted`);

--
-- Indexes for table `property_owner`
--
ALTER TABLE `property_owner`
  ADD PRIMARY KEY (`owner_id`),
  ADD KEY `idx_email_address` (`email_address`),
  ADD KEY `idx_is_active` (`is_active`),
  ADD KEY `idx_date_registered` (`date_registered`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `appointment`
--
ALTER TABLE `appointment`
  MODIFY `appointment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `customer`
--
ALTER TABLE `customer`
  MODIFY `customer_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `message_communication`
--
ALTER TABLE `message_communication`
  MODIFY `message_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `property`
--
ALTER TABLE `property`
  MODIFY `property_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `property_owner`
--
ALTER TABLE `property_owner`
  MODIFY `owner_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
