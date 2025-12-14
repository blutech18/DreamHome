-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 14, 2025 at 05:40 PM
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
-- Database: `dreamhome_main`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `admin_id` int(11) NOT NULL,
  `first_name` varchar(100) DEFAULT NULL,
  `last_name` varchar(100) DEFAULT NULL,
  `email_address` varchar(255) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` varchar(50) NOT NULL,
  `branch_key` varchar(50) DEFAULT NULL,
  `account_created` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`admin_id`, `first_name`, `last_name`, `email_address`, `password_hash`, `role`, `branch_key`, `account_created`) VALUES
(1, 'Super', 'Admin', 'admin@gmail.com', 'scrypt:32768:8:1$KdtBUGnRosNw06xx$f950b8007189d2019ebdd35c867f853b2cec40098c414a16882c44f64a258cbb26290dc807b2f90e9b617f4b3113c37edc3ffce24c9fb33e032d0e73b88080b8', 'admin', 'main', '2025-12-03 10:17:06');

-- --------------------------------------------------------

--
-- Table structure for table `branch`
--

CREATE TABLE `branch` (
  `branch_id` int(11) NOT NULL,
  `branch_key` varchar(50) NOT NULL,
  `branch_name` varchar(255) NOT NULL,
  `street` varchar(255) DEFAULT NULL,
  `barangay` varchar(100) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `contact_number` varchar(20) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `date_created` datetime DEFAULT current_timestamp(),
  `is_active` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `branch`
--

INSERT INTO `branch` (`branch_id`, `branch_key`, `branch_name`, `street`, `barangay`, `city`, `contact_number`, `email`, `date_created`, `is_active`) VALUES
(1, 'main', 'Main Office', 'Velez Street', 'Downtown', 'Cagayan de Oro', '+63-XXX-XXX-XXXX', NULL, '2025-12-06 13:08:40', 1),
(2, 'pueblo', 'Pueblo Branch', 'Pueblo Drive', 'Pueblo', 'Cagayan de Oro', '+63-XXX-XXX-XXXX', NULL, '2025-12-06 13:08:40', 1),
(3, 'lapasan', 'Lapasan Branch', 'Lapasan Highway', 'Lapasan', 'Cagayan de Oro', '+63-XXX-XXX-XXXX', NULL, '2025-12-06 13:08:40', 1);

-- --------------------------------------------------------

--
-- Table structure for table `employee`
--

CREATE TABLE `employee` (
  `employee_id` int(11) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `middle_name` varchar(100) DEFAULT NULL,
  `email_address` varchar(255) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` varchar(50) NOT NULL COMMENT 'admin, manager, staff',
  `branch_key` varchar(50) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `account_created` datetime DEFAULT current_timestamp(),
  `last_login` datetime DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `employee`
--

INSERT INTO `employee` (`employee_id`, `first_name`, `last_name`, `middle_name`, `email_address`, `password_hash`, `role`, `branch_key`, `phone`, `account_created`, `last_login`, `is_active`) VALUES
(1, 'Super', 'Admin', NULL, 'admin@dreamhomecdo.com', 'scrypt:32768:8:1$6USfqwJ55Q8vv69t$a57b093d5a0a1b72f5e091599eac6ed5478b9b46bb72d840a194ce87300c8ef6c15c2da5edf924aa6473438befab84ce2c6432e443f139cbd379d7769b0beab6', 'admin', 'main', '+63-917-123-4567', '2025-12-14 23:34:02', NULL, 1),
(2, 'Maria', 'Santos', 'Cruz', 'maria.santos@dreamhomecdo.com', 'scrypt:32768:8:1$AzkWW2MPoDA9PajT$1b773e60a37ad95e6c19b0c2ca68b9bae3eaa85965abcd54e08ca1a8d4e71273969d27f014c4109a740f727c705f9721182a484daa4bb9bca7a8e3c7fbcf2df9', 'manager', 'pueblo', '+63-917-234-5678', '2025-12-14 23:34:02', NULL, 1),
(3, 'Juan', 'Dela Cruz', 'Reyes', 'juan.delacruz@dreamhomecdo.com', 'scrypt:32768:8:1$RSyvWeg3t3YSdxEG$f1a5f3d69eacf3c8e8aab8291b2ad0946e461d3e975f8d609b959a80b1968beebf9de3e387b883df38fca76cc6e7b7702e1479874ec755af4a29f08988adfffc', 'staff', 'pueblo', '+63-917-345-6789', '2025-12-14 23:34:02', NULL, 1),
(4, 'Ana', 'Garcia', 'Lopez', 'ana.garcia@dreamhomecdo.com', 'scrypt:32768:8:1$pihm2RGMKInpH1Co$837d28f6e78e30570542e22dc153fb2283fa91d32774c762e58b49e51072e97dc6b25e9207eac3d70f219876df47d0afdf8ff58d383fc06d3b8445e8381b0c63', 'manager', 'lapasan', '+63-917-456-7890', '2025-12-14 23:34:02', NULL, 1),
(5, 'Carlos', 'Rodriguez', 'Martinez', 'carlos.rodriguez@dreamhomecdo.com', 'scrypt:32768:8:1$QmCrIiesxLg7labq$0c52362fa70719b7e616b70dcf0b9de22a29a74cffb1f8310c4159b236c822833f72822e2c7d72d47fd7ee8e88f5ce7dee2caa25dda3cfbce5198c0f975949c3', 'staff', 'lapasan', '+63-917-567-8901', '2025-12-14 23:34:02', NULL, 1);

-- --------------------------------------------------------

--
-- Table structure for table `events`
--

CREATE TABLE `events` (
  `event_id` int(11) NOT NULL,
  `branch_key` varchar(50) NOT NULL,
  `event_name` varchar(255) NOT NULL,
  `event_type` varchar(50) DEFAULT NULL COMMENT 'property_viewing, open_house, meeting, training',
  `description` text DEFAULT NULL,
  `event_date` datetime NOT NULL,
  `end_date` datetime DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `organizer_id` int(11) DEFAULT NULL COMMENT 'employee_id',
  `property_id` int(11) DEFAULT NULL,
  `max_attendees` int(11) DEFAULT NULL,
  `status` varchar(50) DEFAULT 'scheduled' COMMENT 'scheduled, ongoing, completed, cancelled',
  `date_created` datetime DEFAULT current_timestamp(),
  `date_updated` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `events`
--

INSERT INTO `events` (`event_id`, `branch_key`, `event_name`, `event_type`, `description`, `event_date`, `end_date`, `location`, `organizer_id`, `property_id`, `max_attendees`, `status`, `date_created`, `date_updated`) VALUES
(1, 'lapasan', 'Meeting Event', 'meeting', 'Sample meeting event description', '2025-12-21 23:34:03', '2025-12-22 01:34:03', 'Lapasan Branch Office', 3, NULL, 42, 'ongoing', '2025-12-14 23:34:03', '2025-12-14 23:34:03'),
(2, 'lapasan', 'Training Event', 'training', 'Sample training event description', '2026-01-06 23:34:03', '2026-01-07 00:34:03', 'Lapasan Branch Office', 5, NULL, 31, 'cancelled', '2025-12-14 23:34:03', '2025-12-14 23:34:03'),
(3, 'lapasan', 'Property Viewing Event', 'property_viewing', 'Sample property_viewing event description', '2025-12-23 23:34:03', '2025-12-24 01:34:03', 'Lapasan Branch Office', 4, 1, 28, 'completed', '2025-12-14 23:34:03', '2025-12-14 23:34:03'),
(4, 'lapasan', 'Open House Event', 'open_house', 'Sample open_house event description', '2026-01-06 23:34:03', '2026-01-07 02:34:03', 'Lapasan Branch Office', 5, NULL, 20, 'ongoing', '2025-12-14 23:34:03', '2025-12-14 23:34:03'),
(5, 'lapasan', 'Meeting Event', 'meeting', 'Sample meeting event description', '2026-01-04 23:34:03', '2026-01-05 00:34:03', 'Lapasan Branch Office', 4, NULL, 32, 'scheduled', '2025-12-14 23:34:03', '2025-12-14 23:34:03'),
(6, 'lapasan', 'Property Viewing Event', 'property_viewing', 'Sample property_viewing event description', '2025-12-21 23:34:03', '2025-12-22 01:34:03', 'Lapasan Branch Office', 5, 7, 45, 'ongoing', '2025-12-14 23:34:03', '2025-12-14 23:34:03'),
(7, 'pueblo', 'Open House Event', 'open_house', 'Sample open_house event description', '2025-12-21 23:34:03', '2025-12-22 01:34:03', 'Pueblo Branch Office', 2, NULL, 26, 'completed', '2025-12-14 23:34:03', '2025-12-14 23:34:03'),
(8, 'pueblo', 'Property Viewing Event', 'property_viewing', 'Sample property_viewing event description', '2026-01-08 23:34:03', '2026-01-09 00:34:03', 'Pueblo Branch Office', 2, 3, 36, 'ongoing', '2025-12-14 23:34:03', '2025-12-14 23:34:03'),
(9, 'pueblo', 'Training Event', 'training', 'Sample training event description', '2025-12-15 23:34:03', '2025-12-16 03:34:03', 'Pueblo Branch Office', 5, NULL, 10, 'completed', '2025-12-14 23:34:03', '2025-12-14 23:34:03'),
(10, 'pueblo', 'Property Viewing Event', 'property_viewing', 'Sample property_viewing event description', '2026-01-02 23:34:03', '2026-01-03 00:34:03', 'Pueblo Branch Office', 2, 3, 44, 'ongoing', '2025-12-14 23:34:03', '2025-12-14 23:34:03');

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `transaction_id` int(11) NOT NULL,
  `branch_key` varchar(50) NOT NULL,
  `transaction_type` varchar(50) NOT NULL COMMENT 'rental, sale, deposit, payment',
  `property_id` int(11) DEFAULT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `owner_id` int(11) DEFAULT NULL,
  `amount` decimal(15,2) NOT NULL,
  `currency` varchar(3) DEFAULT 'PHP',
  `transaction_date` datetime NOT NULL,
  `status` varchar(50) DEFAULT 'pending' COMMENT 'pending, completed, cancelled, refunded',
  `payment_method` varchar(50) DEFAULT NULL,
  `reference_number` varchar(100) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL COMMENT 'employee_id',
  `date_created` datetime DEFAULT current_timestamp(),
  `date_updated` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `transactions`
--

INSERT INTO `transactions` (`transaction_id`, `branch_key`, `transaction_type`, `property_id`, `customer_id`, `owner_id`, `amount`, `currency`, `transaction_date`, `status`, `payment_method`, `reference_number`, `notes`, `created_by`, `date_created`, `date_updated`) VALUES
(1, 'lapasan', 'payment', NULL, NULL, 2, 47569.06, 'PHP', '2025-12-02 23:34:03', 'completed', 'bank_transfer', 'REF-72197', NULL, 4, '2025-12-14 23:34:03', '2025-12-14 23:34:03'),
(2, 'lapasan', 'deposit', 9, 4, NULL, 467490.86, 'PHP', '2025-10-01 23:34:03', 'pending', NULL, NULL, NULL, 2, '2025-12-14 23:34:03', '2025-12-14 23:34:03'),
(3, 'pueblo', 'deposit', NULL, NULL, NULL, 305632.25, 'PHP', '2025-11-20 23:34:03', 'cancelled', NULL, NULL, NULL, 3, '2025-12-14 23:34:03', '2025-12-14 23:34:03'),
(4, 'lapasan', 'payment', 7, NULL, NULL, 95320.98, 'PHP', '2025-11-23 23:34:03', 'completed', 'cash', 'REF-12394', NULL, 2, '2025-12-14 23:34:03', '2025-12-14 23:34:03'),
(5, 'lapasan', 'rental', NULL, 5, NULL, 322881.25, 'PHP', '2025-11-03 23:34:03', 'completed', 'cash', 'REF-64188', NULL, 2, '2025-12-14 23:34:03', '2025-12-14 23:34:03'),
(6, 'pueblo', 'deposit', 6, 3, NULL, 18115.46, 'PHP', '2025-12-01 23:34:03', 'completed', 'check', 'REF-46421', NULL, 4, '2025-12-14 23:34:03', '2025-12-14 23:34:03'),
(7, 'pueblo', 'payment', NULL, NULL, NULL, 13174.64, 'PHP', '2025-10-22 23:34:03', 'completed', 'credit_card', 'REF-60325', NULL, 4, '2025-12-14 23:34:03', '2025-12-14 23:34:03'),
(8, 'lapasan', 'payment', 5, 3, NULL, 354319.85, 'PHP', '2025-12-12 23:34:03', 'completed', 'check', 'REF-73952', NULL, 3, '2025-12-14 23:34:03', '2025-12-14 23:34:03'),
(9, 'pueblo', 'payment', 6, NULL, NULL, 360938.46, 'PHP', '2025-11-07 23:34:03', 'pending', NULL, NULL, NULL, 2, '2025-12-14 23:34:03', '2025-12-14 23:34:03'),
(10, 'pueblo', 'deposit', 4, NULL, NULL, 371487.46, 'PHP', '2025-11-12 23:34:03', 'cancelled', NULL, NULL, NULL, 4, '2025-12-14 23:34:03', '2025-12-14 23:34:03'),
(11, 'pueblo', 'deposit', NULL, 4, 2, 358909.08, 'PHP', '2025-10-16 23:34:03', 'cancelled', NULL, NULL, NULL, 5, '2025-12-14 23:34:03', '2025-12-14 23:34:03'),
(12, 'lapasan', 'deposit', NULL, 3, 3, 329639.74, 'PHP', '2025-10-30 23:34:03', 'completed', 'credit_card', 'REF-33523', NULL, 2, '2025-12-14 23:34:03', '2025-12-14 23:34:03'),
(13, 'lapasan', 'sale', 9, NULL, 3, 459530.39, 'PHP', '2025-12-03 23:34:03', 'pending', NULL, NULL, NULL, 4, '2025-12-14 23:34:03', '2025-12-14 23:34:03'),
(14, 'pueblo', 'payment', 4, 1, NULL, 86158.13, 'PHP', '2025-11-10 23:34:03', 'pending', NULL, NULL, NULL, 3, '2025-12-14 23:34:03', '2025-12-14 23:34:03'),
(15, 'pueblo', 'deposit', 3, NULL, 4, 12056.67, 'PHP', '2025-09-20 23:34:03', 'completed', 'bank_transfer', 'REF-47052', NULL, 4, '2025-12-14 23:34:03', '2025-12-14 23:34:03');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `fullname` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `is_active` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `fullname`, `email`, `password`, `phone`, `created_at`, `is_active`) VALUES
(1, 'John Michael Smith', 'john.smith@email.com', 'scrypt:32768:8:1$GyN9OHcCs5MWeEv8$af08dcabf62b903553c7f6815f9642f6324342e945ced656cca58d5d00d4cfb827b71f158f388ee984f5003d8cacc4fd13e99b4d05e59b1613541c57e8110bad', '+63-917-111-1111', '2025-12-14 15:34:02', 1),
(2, 'Sarah Jane Johnson', 'sarah.johnson@email.com', 'scrypt:32768:8:1$KGc1F7OgbT9eYRwn$633ab044bc04be98ccb387c08989d6498c3f854d542ad6c6fadf6fc801dcf4db04d3b9daafb5b1739320aacd1e7269a1c96ba7dda9d118ac3d25fe25fc4f7aaa', '+63-917-222-2222', '2025-12-14 15:34:03', 1),
(3, 'Robert James Williams', 'robert.williams@email.com', 'scrypt:32768:8:1$P2R4naO3js9AbliS$ad036a4d8020eb4b46b99b61994e457974e06d0e3f4efc088c18ef303e60828b6d0f5aa534f84564f8094e4437741bf06237f5fb4fbd5a56a820c1579fe221cb', '+63-917-333-3333', '2025-12-14 15:34:03', 1),
(4, 'Emily Rose Brown', 'emily.brown@email.com', 'scrypt:32768:8:1$kyFqQ7zTJbw5Esb2$5d338e82bc81bfe312da456110f950f4deb5628c1545b4999a6e2cbcaeba9d740fba371560d1ca171fee2865dc94cd16fd710f9ea4c4e7786db0e306c148dd29', '+63-917-444-4444', '2025-12-14 15:34:03', 1),
(5, 'Michael David Jones', 'michael.jones@email.com', 'scrypt:32768:8:1$1iL6Y9CA5uLOIbRl$954872a3679866ac2e68421f0d5440b9df31b8c0199615e6f806cce35b3cde89256be6f2705898a3ad83a8ba580751dd336f34c49ef012d992445db7cdf23a6b', '+63-917-555-5555', '2025-12-14 15:34:03', 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`admin_id`),
  ADD UNIQUE KEY `email_address` (`email_address`);

--
-- Indexes for table `branch`
--
ALTER TABLE `branch`
  ADD PRIMARY KEY (`branch_id`),
  ADD UNIQUE KEY `branch_key` (`branch_key`),
  ADD KEY `idx_is_active` (`is_active`);

--
-- Indexes for table `employee`
--
ALTER TABLE `employee`
  ADD PRIMARY KEY (`employee_id`),
  ADD UNIQUE KEY `email_address` (`email_address`),
  ADD KEY `idx_role` (`role`),
  ADD KEY `idx_branch_key` (`branch_key`),
  ADD KEY `idx_is_active` (`is_active`);

--
-- Indexes for table `events`
--
ALTER TABLE `events`
  ADD PRIMARY KEY (`event_id`),
  ADD KEY `idx_branch_key` (`branch_key`),
  ADD KEY `idx_event_type` (`event_type`),
  ADD KEY `idx_event_date` (`event_date`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_property_id` (`property_id`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`transaction_id`),
  ADD KEY `idx_branch_key` (`branch_key`),
  ADD KEY `idx_transaction_type` (`transaction_type`),
  ADD KEY `idx_property_id` (`property_id`),
  ADD KEY `idx_customer_id` (`customer_id`),
  ADD KEY `idx_owner_id` (`owner_id`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_transaction_date` (`transaction_date`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `admin_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `branch`
--
ALTER TABLE `branch`
  MODIFY `branch_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `employee`
--
ALTER TABLE `employee`
  MODIFY `employee_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `events`
--
ALTER TABLE `events`
  MODIFY `event_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `transaction_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
