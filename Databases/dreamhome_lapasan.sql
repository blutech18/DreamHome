-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 14, 2025 at 04:54 PM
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
-- Database: `dreamhome_lapasan`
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
(1, 20, 3, '2025-12-30 23:34:05', 90, 'scheduled', NULL, 2, '2025-12-14 23:34:05', '2025-12-14 23:34:05'),
(2, 13, 5, '2025-12-25 23:34:05', 120, 'no_show', NULL, 5, '2025-12-14 23:34:05', '2025-12-14 23:34:05'),
(3, 10, 3, '2025-12-13 23:34:05', 60, 'no_show', NULL, 2, '2025-12-14 23:34:05', '2025-12-14 23:34:05'),
(4, 6, 1, '2025-12-12 23:34:05', 30, 'scheduled', NULL, 1, '2025-12-14 23:34:05', '2025-12-14 23:34:05'),
(5, 13, 1, '2025-12-08 23:34:05', 90, 'completed', NULL, 3, '2025-12-14 23:34:05', '2025-12-14 23:34:05'),
(6, 14, 3, '2025-12-29 23:34:05', 120, 'completed', NULL, 3, '2025-12-14 23:34:05', '2025-12-14 23:34:05'),
(7, 12, 1, '2026-01-07 23:34:05', 120, 'confirmed', NULL, 4, '2025-12-14 23:34:05', '2025-12-14 23:34:05'),
(8, 15, 3, '2025-12-19 23:34:05', 60, 'confirmed', NULL, 4, '2025-12-14 23:34:05', '2025-12-14 23:34:05'),
(9, 14, 2, '2025-12-17 23:34:05', 30, 'confirmed', NULL, 2, '2025-12-14 23:34:05', '2025-12-14 23:34:05'),
(10, 9, 4, '2025-12-12 23:34:05', 120, 'no_show', NULL, 4, '2025-12-14 23:34:05', '2025-12-14 23:34:05'),
(11, 1, 4, '2025-12-24 23:34:05', 90, 'no_show', NULL, 4, '2025-12-14 23:34:05', '2025-12-14 23:34:05'),
(12, 21, 5, '2025-12-15 23:34:05', 90, 'no_show', NULL, 4, '2025-12-14 23:34:05', '2025-12-14 23:34:05');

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
(1, 'Jennifer', 'Ann', 'Lee', '+63-917-701-1111', 'jennifer.lee@email.com', 'Carmen', '111 Carmen Street', 'Cagayan de Oro', NULL, '2025-12-14 23:34:05', NULL, 1),
(2, 'Mark', 'Anthony', 'Tan', '+63-917-702-2222', 'mark.tan@email.com', 'Macasandig', '222 Macasandig Avenue', 'Cagayan de Oro', NULL, '2025-12-14 23:34:05', NULL, 1),
(3, 'Lisa', 'Marie', 'Chua', '+63-917-703-3333', 'lisa.chua@email.com', 'Lapasan', '333 Lapasan Road', 'Cagayan de Oro', NULL, '2025-12-14 23:34:05', NULL, 1),
(4, 'James', 'Patrick', 'Ong', '+63-917-704-4444', 'james.ong@email.com', 'Pueblo', '444 Pueblo Drive', 'Cagayan de Oro', NULL, '2025-12-14 23:34:05', NULL, 1),
(5, 'Michelle', 'Grace', 'Lim', '+63-917-705-5555', 'michelle.lim@email.com', 'Gusa', '555 Gusa Boulevard', 'Cagayan de Oro', NULL, '2025-12-14 23:34:05', NULL, 1);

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
(1, 0, 0, NULL, 1, 'Hello, I am interested in viewing this property. When is it available?', 'customer', '1', 0, '2025-12-14 23:34:05'),
(2, NULL, NULL, 1, 1, 'The property is available for viewing this weekend. Would Saturday 2PM work for you?', 'employee', '1', 0, '2025-12-14 23:34:05'),
(3, 0, 0, NULL, 1, 'Yes, Saturday 2PM works perfectly. Thank you!', 'customer', '1', 0, '2025-12-14 23:34:05'),
(4, 0, 0, NULL, 2, 'I have a question about the property price. Is it negotiable?', 'customer', '1', 1, '2025-12-14 23:34:05'),
(5, NULL, NULL, NULL, 1, 'Yes, the price is negotiable. We can discuss it during the viewing.', 'owner', '2', 0, '2025-12-14 23:34:05'),
(6, 0, 0, NULL, 3, 'What are the payment terms for this property?', 'customer', '1', 1, '2025-12-14 23:34:05'),
(7, NULL, NULL, 3, 1, 'We offer flexible payment plans. Let me send you the details.', 'employee', '3', 1, '2025-12-14 23:34:05');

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
(1, 1, 'Lot in Lapasan', 'Beautiful lot located in Lapasan. Floor area: None sqm, Lot area: 359.4 sqm.', 76206.13, 'lease', 'lot', NULL, NULL, NULL, 359.40, 'Lapasan', '111 Lapasan Street, Lapasan, Cagayan de Oro', 'Cagayan de Oro', 'pending', 0, '2025-12-14 23:34:05', '2025-12-14 23:34:05'),
(2, 2, 'Condo in Pueblo', 'Beautiful condo located in Pueblo. 1 bedroom(s), 3 bathroom(s). Floor area: 76.56 sqm, Lot area: 174.8 sqm.', 4618225.99, 'sale', 'condo', 1, 3, 76.56, 174.80, 'Pueblo', '809 Pueblo Street, Pueblo, Cagayan de Oro', 'Cagayan de Oro', 'available', 0, '2025-12-14 23:34:05', '2025-12-14 23:34:05'),
(3, 3, 'Lot in Carmen', 'Beautiful lot located in Carmen. Floor area: None sqm, Lot area: 187.66 sqm.', 49445.61, 'rent', 'lot', NULL, NULL, NULL, 187.66, 'Carmen', '416 Carmen Street, Carmen, Cagayan de Oro', 'Cagayan de Oro', 'available', 0, '2025-12-14 23:34:05', '2025-12-14 23:34:05'),
(4, 4, 'Lot in Pueblo', 'Beautiful lot located in Pueblo. Floor area: None sqm, Lot area: 325.79 sqm.', 52007.18, 'lease', 'lot', NULL, NULL, NULL, 325.79, 'Pueblo', '756 Pueblo Street, Pueblo, Cagayan de Oro', 'Cagayan de Oro', 'pending', 1, '2025-12-14 23:34:05', '2025-12-14 23:34:05'),
(5, 5, 'Apartment in Bulua', 'Beautiful apartment located in Bulua. 4 bedroom(s), 2 bathroom(s). Floor area: 208.75 sqm, Lot area: 465.18 sqm.', 46786.70, 'rent', 'apartment', 4, 2, 208.75, 465.18, 'Bulua', '305 Bulua Street, Bulua, Cagayan de Oro', 'Cagayan de Oro', 'available', 1, '2025-12-14 23:34:05', '2025-12-14 23:34:05'),
(6, 6, 'Lot in Bulua', 'Beautiful lot located in Bulua. Floor area: None sqm, Lot area: 451.16 sqm.', 8823.20, 'rent', 'lot', NULL, NULL, NULL, 451.16, 'Bulua', '133 Bulua Street, Bulua, Cagayan de Oro', 'Cagayan de Oro', 'available', 0, '2025-12-14 23:34:05', '2025-12-14 23:34:05'),
(7, 7, 'Condo in Nazareth', 'Beautiful condo located in Nazareth. 2 bedroom(s), 2 bathroom(s). Floor area: 82.8 sqm, Lot area: 329.77 sqm.', 18238.30, 'rent', 'condo', 2, 2, 82.80, 329.77, 'Nazareth', '354 Nazareth Street, Nazareth, Cagayan de Oro', 'Cagayan de Oro', 'pending', 1, '2025-12-14 23:34:05', '2025-12-14 23:34:05'),
(8, 8, 'Condo in Nazareth', 'Beautiful condo located in Nazareth. 2 bedroom(s), 2 bathroom(s). Floor area: 36.82 sqm, Lot area: 337.83 sqm.', 26338.75, 'rent', 'condo', 2, 2, 36.82, 337.83, 'Nazareth', '997 Nazareth Street, Nazareth, Cagayan de Oro', 'Cagayan de Oro', 'pending', 1, '2025-12-14 23:34:05', '2025-12-14 23:34:05'),
(9, 1, 'Commercial in Nazareth', 'Beautiful commercial located in Nazareth. Floor area: 92.03 sqm, Lot area: 52.25 sqm.', 1944438.47, 'sale', 'commercial', NULL, NULL, 92.03, 52.25, 'Nazareth', '134 Nazareth Street, Nazareth, Cagayan de Oro', 'Cagayan de Oro', 'pending', 1, '2025-12-14 23:34:05', '2025-12-14 23:34:05'),
(10, 3, 'House in Lapasan', 'Beautiful house located in Lapasan. 5 bedroom(s), 2 bathroom(s). Floor area: 264.05 sqm, Lot area: 374.69 sqm.', 13415.54, 'rent', 'house', 5, 2, 264.05, 374.69, 'Lapasan', '129 Lapasan Street, Lapasan, Cagayan de Oro', 'Cagayan de Oro', 'available', 1, '2025-12-14 23:34:05', '2025-12-14 23:34:05'),
(11, 5, 'Lot in Bulua', 'Beautiful lot located in Bulua. Floor area: None sqm, Lot area: 155.9 sqm.', 3676599.82, 'sale', 'lot', NULL, NULL, NULL, 155.90, 'Bulua', '977 Bulua Street, Bulua, Cagayan de Oro', 'Cagayan de Oro', 'available', 1, '2025-12-14 23:34:05', '2025-12-14 23:34:05'),
(12, 1, 'Condo in Lapasan', 'Beautiful condo located in Lapasan. 4 bedroom(s), 3 bathroom(s). Floor area: 117.5 sqm, Lot area: 137.19 sqm.', 13935.05, 'rent', 'condo', 4, 3, 117.50, 137.19, 'Lapasan', '101 Lapasan Street, Lapasan, Cagayan de Oro', 'Cagayan de Oro', 'pending', 0, '2025-12-14 23:34:05', '2025-12-14 23:34:05'),
(13, 7, 'Apartment in Lapasan', 'Beautiful apartment located in Lapasan. 2 bedroom(s), 2 bathroom(s). Floor area: 115.65 sqm, Lot area: 403.71 sqm.', 55361.27, 'lease', 'apartment', 2, 2, 115.65, 403.71, 'Lapasan', '734 Lapasan Street, Lapasan, Cagayan de Oro', 'Cagayan de Oro', 'pending', 1, '2025-12-14 23:34:05', '2025-12-14 23:34:05'),
(14, 4, 'Apartment in Bulua', 'Beautiful apartment located in Bulua. 2 bedroom(s), 3 bathroom(s). Floor area: 291.47 sqm, Lot area: 164.71 sqm.', 31522.96, 'rent', 'apartment', 2, 3, 291.47, 164.71, 'Bulua', '815 Bulua Street, Bulua, Cagayan de Oro', 'Cagayan de Oro', 'available', 0, '2025-12-14 23:34:05', '2025-12-14 23:34:05'),
(15, 2, 'Apartment in Lapasan', 'Beautiful apartment located in Lapasan. 5 bedroom(s), 2 bathroom(s). Floor area: 192.61 sqm, Lot area: 64.26 sqm.', 4315218.57, 'sale', 'apartment', 5, 2, 192.61, 64.26, 'Lapasan', '623 Lapasan Street, Lapasan, Cagayan de Oro', 'Cagayan de Oro', 'available', 1, '2025-12-14 23:34:05', '2025-12-14 23:34:05'),
(16, 7, 'Commercial in Pueblo', 'Beautiful commercial located in Pueblo. Floor area: 108.39 sqm, Lot area: 101.18 sqm.', 13699.87, 'lease', 'commercial', NULL, NULL, 108.39, 101.18, 'Pueblo', '934 Pueblo Street, Pueblo, Cagayan de Oro', 'Cagayan de Oro', 'available', 1, '2025-12-14 23:34:05', '2025-12-14 23:34:05'),
(17, 6, 'Condo in Carmen', 'Beautiful condo located in Carmen. 4 bedroom(s), 1 bathroom(s). Floor area: 262.81 sqm, Lot area: 294.62 sqm.', 1140104.80, 'sale', 'condo', 4, 1, 262.81, 294.62, 'Carmen', '334 Carmen Street, Carmen, Cagayan de Oro', 'Cagayan de Oro', 'available', 1, '2025-12-14 23:34:05', '2025-12-14 23:34:05'),
(18, 1, 'Apartment in Pueblo', 'Beautiful apartment located in Pueblo. 3 bedroom(s), 1 bathroom(s). Floor area: 189.47 sqm, Lot area: 406.66 sqm.', 1147508.35, 'sale', 'apartment', 3, 1, 189.47, 406.66, 'Pueblo', '397 Pueblo Street, Pueblo, Cagayan de Oro', 'Cagayan de Oro', 'pending', 0, '2025-12-14 23:34:05', '2025-12-14 23:34:05'),
(19, 4, 'Apartment in Nazareth', 'Beautiful apartment located in Nazareth. 2 bedroom(s), 2 bathroom(s). Floor area: 115.75 sqm, Lot area: 379.2 sqm.', 48532.48, 'rent', 'apartment', 2, 2, 115.75, 379.20, 'Nazareth', '291 Nazareth Street, Nazareth, Cagayan de Oro', 'Cagayan de Oro', 'rented', 0, '2025-12-14 23:34:05', '2025-12-14 23:34:05'),
(20, 5, 'House in Nazareth', 'Beautiful house located in Nazareth. 4 bedroom(s), 2 bathroom(s). Floor area: 264.94 sqm, Lot area: 325.43 sqm.', 4040765.92, 'sale', 'house', 4, 2, 264.94, 325.43, 'Nazareth', '138 Nazareth Street, Nazareth, Cagayan de Oro', 'Cagayan de Oro', 'available', 1, '2025-12-14 23:34:05', '2025-12-14 23:34:05'),
(21, 7, 'Commercial in Carmen', 'Beautiful commercial located in Carmen. Floor area: 216.79 sqm, Lot area: 188.0 sqm.', 3928227.08, 'sale', 'commercial', NULL, NULL, 216.79, 188.00, 'Carmen', '589 Carmen Street, Carmen, Cagayan de Oro', 'Cagayan de Oro', 'available', 1, '2025-12-14 23:34:05', '2025-12-14 23:34:05'),
(22, 5, 'Commercial in Nazareth', 'Beautiful commercial located in Nazareth. Floor area: 85.63 sqm, Lot area: 122.16 sqm.', 60648.81, 'lease', 'commercial', NULL, NULL, 85.63, 122.16, 'Nazareth', '331 Nazareth Street, Nazareth, Cagayan de Oro', 'Cagayan de Oro', 'rented', 1, '2025-12-14 23:34:05', '2025-12-14 23:34:05'),
(23, 7, 'House in Bulua', 'Beautiful house located in Bulua. 5 bedroom(s), 4 bathroom(s). Floor area: 116.36 sqm, Lot area: 377.36 sqm.', 26873.67, 'lease', 'house', 5, 4, 116.36, 377.36, 'Bulua', '512 Bulua Street, Bulua, Cagayan de Oro', 'Cagayan de Oro', 'rented', 1, '2025-12-14 23:34:05', '2025-12-14 23:34:05');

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
(1, 'Roberto', 'Santos', 'Cruz', '+63-917-601-1111', 'roberto.santos@email.com', 'Carmen', '123 Carmen Street, Carmen', 'Cagayan de Oro', 'scrypt:32768:8:1$ztzXlFBBjwmYvlzl$0d5ec73a72ed26aeb25774245c5aac08880b4f52d69c889d30b542b9944166ea843233767555e9ff2f90f8dce7168a6be5146e6ca8c05425c47422596287d7d2', '2025-12-14 23:34:04', NULL, 1),
(2, 'Maria', 'Gonzales', 'Reyes', '+63-917-602-2222', 'maria.gonzales@email.com', 'Macasandig', '456 Macasandig Avenue', 'Cagayan de Oro', 'scrypt:32768:8:1$XCn40PRXNz48T6Bz$834177dde2977153ec960600ce5fefc6eafb96a8370800ec3478a6546a3dd8e27c0f246bdcf518e1f1a0797225d7b175d4337d256606068f75e9b50b0bcf71f5', '2025-12-14 23:34:04', NULL, 1),
(3, 'Jose', 'Fernandez', 'Lopez', '+63-917-603-3333', 'jose.fernandez@email.com', 'Lapasan', '789 Lapasan Road', 'Cagayan de Oro', 'scrypt:32768:8:1$yL5woRqWnRVaeNtc$db275d1c8e34441c2e0b860f5ea1c7dda8989d26eee3bcf1157d16e160b876d31c7e850659af2e41b9473d9fb9133fa8d8d0a6a80679ab29ef634bbf3f237a0e', '2025-12-14 23:34:04', NULL, 1),
(4, 'Carmen', 'Torres', 'Martinez', '+63-917-604-4444', 'carmen.torres@email.com', 'Pueblo', '321 Pueblo Drive', 'Cagayan de Oro', 'scrypt:32768:8:1$PczHxQHxkMTPZs3v$fb37b2c3a9060f49362e4ca82b6385e9bfe06b15c99bb15a79b056d360aa5be08ab0d88816e438ce6298e6f461c6d300b37fd74157312973ace32ce4a301e031', '2025-12-14 23:34:04', NULL, 1),
(5, 'Pedro', 'Ramos', 'Diaz', '+63-917-605-5555', 'pedro.ramos@email.com', 'Gusa', '654 Gusa Boulevard', 'Cagayan de Oro', 'scrypt:32768:8:1$mBdJvRr4QvvKVTd2$f7436afa2eb289e2db616080ed80e5f8295efec94cb73faacb752ffb0091491b7dae866f8c906fde07f3a4c62a86bdab939eba6db5adc949607967b4fdf196c5', '2025-12-14 23:34:04', NULL, 1),
(6, 'Lourdes', 'Villanueva', 'Alvarez', '+63-917-606-6666', 'lourdes.villanueva@email.com', 'Kauswagan', '789 Kauswagan Boulevard', 'Cagayan de Oro', 'scrypt:32768:8:1$DoGUeOgXZtFL09LE$ed6fe28cb17aa68780c818a29cb6eb1cbbc4591856ef5e1a58788c775c763e99d940d574484a8d5fa322c704ed58696f92d9143a07645b2d2dff44124a327cba', '2025-12-14 23:34:05', NULL, 1),
(7, 'Ricardo', 'Bautista', 'Castro', '+63-917-607-7777', 'ricardo.bautista@email.com', 'Bulua', '456 Bulua Street', 'Cagayan de Oro', 'scrypt:32768:8:1$nN9MpgABWYOmBdHk$ebb2d3178a2cfd838c58f07dd6c27cd95141c1d9f4cbd4567197e14b77d561a44c5287a83e5abc91f4f43b45369c337e48ffb322a75ef43e116a85b46a5c657a', '2025-12-14 23:34:05', NULL, 1),
(8, 'Elena', 'Mendoza', 'Ramos', '+63-917-608-8888', 'elena.mendoza@email.com', 'Nazareth', '321 Nazareth Avenue', 'Cagayan de Oro', 'scrypt:32768:8:1$fJHrLnFlmxmfFiVA$cd92ab9436e420f6b4f03489f28444652513866bf867e9a4680a6f51a2a4638fdafbaa16c40635e5172b9644fce7bfde1489fba70bdd05d0195653c691a6c5fe', '2025-12-14 23:34:05', NULL, 1);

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
