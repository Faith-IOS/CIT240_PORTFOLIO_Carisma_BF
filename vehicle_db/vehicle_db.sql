-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 25, 2026 at 08:17 PM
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
-- Database: `vehicle_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin_tb`
--

CREATE TABLE `admin_tb` (
  `admin_id` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin_tb`
--

INSERT INTO `admin_tb` (`admin_id`, `username`, `email`, `password`) VALUES
(5, 'Admin2', 'admin2@gmail.com', 'admin123');

-- --------------------------------------------------------

--
-- Table structure for table `parking_slots`
--

CREATE TABLE `parking_slots` (
  `id` int(10) UNSIGNED NOT NULL,
  `slot_name` varchar(100) NOT NULL,
  `reserved_by` int(11) DEFAULT NULL,
  `reserved_at` datetime DEFAULT NULL,
  `active_from` datetime DEFAULT NULL,
  `expires_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `parking_slots`
--

INSERT INTO `parking_slots` (`id`, `slot_name`, `reserved_by`, `reserved_at`, `active_from`, `expires_at`, `created_at`) VALUES
(1, 'soict-slots-1', NULL, NULL, NULL, NULL, '2025-11-15 00:02:29'),
(2, 'soict-slots-2', NULL, NULL, NULL, NULL, '2025-11-15 00:02:29'),
(3, 'soict-slots-3', NULL, NULL, NULL, NULL, '2025-11-15 00:02:29'),
(4, 'soit-slots-1', NULL, NULL, NULL, NULL, '2025-11-15 00:02:29'),
(5, 'soit-slots-2', NULL, NULL, NULL, NULL, '2025-11-15 00:02:29'),
(6, 'soit-slots-3', NULL, NULL, NULL, NULL, '2025-11-15 00:02:29'),
(7, 'soit-slots2-1', NULL, NULL, NULL, NULL, '2025-11-15 00:02:29'),
(8, 'soit-slots2-2', NULL, NULL, NULL, NULL, '2025-11-15 00:02:29'),
(9, 'soit-slots2-3', NULL, NULL, NULL, NULL, '2025-11-15 00:02:29'),
(10, 'ccje-slots-1', NULL, NULL, NULL, NULL, '2025-11-15 00:02:29'),
(11, 'ccje-slots-2', NULL, NULL, NULL, NULL, '2025-11-15 00:02:29'),
(12, 'ccje-slots-3', NULL, NULL, NULL, NULL, '2025-11-15 00:02:29'),
(13, 'ccje-slots-4', NULL, NULL, NULL, NULL, '2025-11-15 00:02:29'),
(14, 'ccje-slots2-1', NULL, NULL, NULL, NULL, '2025-11-15 00:02:29'),
(15, 'ccje-slots2-2', NULL, NULL, NULL, NULL, '2025-11-15 00:02:29'),
(16, 'ccje-slots2-3', NULL, NULL, NULL, NULL, '2025-11-15 00:02:29'),
(17, 'osa-slots-1', NULL, NULL, NULL, NULL, '2025-11-15 00:02:29'),
(18, 'osa-slots-2', NULL, NULL, NULL, NULL, '2025-11-15 00:02:29'),
(19, 'osa-slots-3', NULL, NULL, NULL, NULL, '2025-11-15 00:02:29'),
(20, 'coe-slots-1', NULL, NULL, NULL, NULL, '2025-11-15 00:02:29'),
(21, 'coe-slots-2', NULL, NULL, NULL, NULL, '2025-11-15 00:02:29'),
(22, 'coe-slots-3', NULL, NULL, NULL, NULL, '2025-11-15 00:02:29'),
(23, 'coe-slots-4', NULL, NULL, NULL, NULL, '2025-11-15 00:02:29'),
(24, 'coe-slots2-1', NULL, NULL, NULL, NULL, '2025-11-15 00:02:29'),
(25, 'coe-slots2-2', NULL, NULL, NULL, NULL, '2025-11-15 00:02:29'),
(26, 'coe-slots3-1', NULL, NULL, NULL, NULL, '2025-11-15 00:02:29'),
(27, 'coe-slots3-2', NULL, NULL, NULL, NULL, '2025-11-15 00:02:29');

-- --------------------------------------------------------

--
-- Table structure for table `registration_tb`
--

CREATE TABLE `registration_tb` (
  `id` int(11) NOT NULL,
  `signup_id` int(11) NOT NULL,
  `id_number` varchar(10) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `middle_name` varchar(100) DEFAULT NULL,
  `extension_name` varchar(50) DEFAULT NULL,
  `gender` enum('Male','Female','Other') NOT NULL,
  `address` text NOT NULL,
  `contact_number` varchar(20) NOT NULL,
  `vehicle_model` varchar(100) NOT NULL,
  `drivers_license_no` varchar(50) NOT NULL,
  `plate_no` varchar(20) NOT NULL,
  `registration_date` date NOT NULL,
  `purpose` text DEFAULT NULL,
  `course` varchar(100) NOT NULL,
  `year_level` varchar(50) NOT NULL,
  `image` varchar(255) DEFAULT 'default_image.png',
  `or_cr_image` varchar(255) DEFAULT 'default_orcr.png',
  `license_image` varchar(255) DEFAULT 'default_license.png',
  `status` enum('Pending','Approved','Rejected') DEFAULT 'Pending',
  `submission_timestamp` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `registration_tb`
--

INSERT INTO `registration_tb` (`id`, `signup_id`, `id_number`, `last_name`, `first_name`, `middle_name`, `extension_name`, `gender`, `address`, `contact_number`, `vehicle_model`, `drivers_license_no`, `plate_no`, `registration_date`, `purpose`, `course`, `year_level`, `image`, `or_cr_image`, `license_image`, `status`, `submission_timestamp`) VALUES
(30, 21, '24-2222', 'arana', 'cath', 'lilam', NULL, 'Female', 'brgy. maribong lambunao iloilo', '09864655463', 'honda', '324324', '7544-8536', '2025-10-19', 'school', 'bs idustrial tech', '3rd Year', 'uploads/1762599484_0cc6cb4e-372b-42d1-a65c-45c4f7e7784c.jpg', 'default_orcr.png', 'default_license.png', 'Approved', '2025-11-08 10:58:04'),
(31, 22, '24-4533', 'abelarde', 'ocede', 'cabanero', NULL, 'Male', 'brgy. maribong lambunao iloilo', '09864655463', 'honda', '545342', '7544-8536', '2025-10-19', 'school', 'bs idustrial tech', '3rd Year', 'uploads/1762957002_566571412_1944607412777061_7710446495141449751_n.png', 'default_orcr.png', 'default_license.png', 'Approved', '2025-11-12 14:16:42'),
(32, 23, '24-4364', 'abelarde', 'john rain', 'cabanero', NULL, 'Male', 'brgy. maribong lambunao iloilo', '09864655463', 'honda', 'Afg-2323', '7544-8536', '2025-10-19', 'school', 'bs idustrial tech', '1st Year', 'uploads/1763041245_566515254_847204071591338_4176247508215243392_n.png', 'default_orcr.png', 'default_license.png', 'Approved', '2025-11-13 13:40:45'),
(33, 24, '24-7564', 'abelarde', 'john rain', 'cabanero', NULL, 'Male', 'brgy. maribong lambunao iloilo', '09864655463', 'honda', 'dfs-098', '7544-8536', '2025-10-19', 'school', 'bs idustrial tech', '3rd Year', 'uploads/1763130387_Screenshot2.png', NULL, 'uploads/1763130387_Screenshot1.png', 'Approved', '2025-11-14 14:26:27'),
(34, 28, '24-1030', 'Carisma', 'Beverly', 'Palencia', NULL, 'Female', 'Brgy.  Tuyongan, Calinog, Iloilo', '09864655463', 'mio', '263528', '2638-9398', '2025-11-28', 'school', 'bs infotech', '3rd Year', 'uploads/1764285357_f213f3a0-c030-412f-a60b-f89a4475e1c6.jpg', 'uploads/1764285357_567064085_792547930364812_2195325489215190257_n.png', 'uploads/1764285357_Picture1.png', 'Approved', '2025-11-27 23:15:57'),
(35, 27, '24-0855', 'Montano', 'Juls', 'Solilapse', NULL, 'Male', 'Brgy. Tubungan, Lambunao, Iloilo', '09074589126', 'Rusi', 'F09-25-SO1572', '060201', '2025-11-29', 'Vehicle Pass', 'IT', '3rd Year', 'uploads/1764312453_f213f3a0-c030-412f-a60b-f89a4475e1c6.jpg', 'uploads/1764312453_588602991_865097016042546_6350467740628293322_n.jpg', 'uploads/1764312453_Picture1.png', 'Approved', '2025-11-28 06:47:33'),
(36, 29, '24-08453', 'mallo', 'jeno', 'agurrada', NULL, 'Male', 'Brgy.Carigangan Janiuay,Iloilo', '09129772170', 'bajaj 125', 'F03-25-005865', '010106', '2025-11-28', 'Vehicle Pass', 'IT', '3rd Year', 'uploads/1764313251_585235800_780734711640218_3281462318221339482_n.jpg', 'uploads/1764313252_Picture1.png', 'uploads/1764313252_588602991_865097016042546_6350467740628293322_n.jpg', 'Approved', '2025-11-28 07:00:52');

-- --------------------------------------------------------

--
-- Table structure for table `renewal_tb`
--

CREATE TABLE `renewal_tb` (
  `renewal_id` int(11) NOT NULL,
  `registration_id` int(11) NOT NULL,
  `renewal_date` date NOT NULL,
  `expiry_date` date NOT NULL,
  `status` enum('Pending','Approved','Rejected') DEFAULT 'Pending',
  `remarks` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `renewal_tb`
--

INSERT INTO `renewal_tb` (`renewal_id`, `registration_id`, `renewal_date`, `expiry_date`, `status`, `remarks`) VALUES
(12, 30, '2025-11-08', '2026-11-08', 'Approved', 'you have a wrong plate number'),
(13, 31, '2025-11-12', '2026-11-12', 'Approved', ''),
(14, 33, '2025-11-14', '2026-11-14', 'Approved', ''),
(15, 34, '2026-11-28', '2027-11-28', 'Rejected', ''),
(16, 36, '2025-11-28', '2026-11-28', 'Pending', '');

-- --------------------------------------------------------

--
-- Table structure for table `signup_tb`
--

CREATE TABLE `signup_tb` (
  `signup_id` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `password` varchar(255) NOT NULL,
  `image` varchar(255) DEFAULT 'default_profile.png'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `signup_tb`
--

INSERT INTO `signup_tb` (`signup_id`, `username`, `email`, `phone`, `password`, `image`) VALUES
(21, 'Cathlene', 'Cathlene@gmail.com', '09876543245', '$2y$10$GT.kPHpZrq4H2B74FTd/0O6tlkq/qOBwqBn6wDEnk/p/kq7ASI5JG', NULL),
(22, 'Ocede', 'Abelarde@gmail.com', '09765675542', '$2y$10$h0k8Xnccd4O6Q.tnD1cU3ufMl1yG87JggsfGplvb11NMYyI7xYhZe', NULL),
(23, 'John', 'john@gmail.com', '09763456433', '$2y$10$mqPbI6G0H4BFRI3kgMkxfu4IZ1BCZ8xRwBJHSSboP3mWGhZ727d9O', NULL),
(24, 'Lance', 'Lance@gmail.com', '09836534342', '$2y$10$bArVr32amempCxBZk4CBA.e6RnxIjfBdY96110uXQzrW9N3h9QhQ.', NULL),
(25, 'Meryl', 'meryl@gmail.com', '09786756549', '$2y$10$sjXF/130tXnEHtzkPRKLjOo1qzxXAUK2gGPcUZklRQUyrPDVJN9Te', NULL),
(27, 'anjo', 'eleurerio@wvsu.edu.ph', '09074589126', '$2y$10$XlUUK8BRJzqaiZjC5FzfbugR3JQu.XNifUAJQr9mJvJvYv6eNi8Ly', NULL),
(28, 'beb', 'beverly@gmail.com', '09836439462', '$2y$10$pySCJ6q/aam7TYvlPTUHqek0yr./Jvy2fo69DuL2MLdxufuS1yc/m', NULL),
(29, 'jeno', 'jeno@gmail.com', '09129772170', '$2y$10$AxoeMzdRLx9C4apIc6MxBeF0w1ZuYezwYFxgErLzaDqGu2TlLzC0G', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin_tb`
--
ALTER TABLE `admin_tb`
  ADD PRIMARY KEY (`admin_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `parking_slots`
--
ALTER TABLE `parking_slots`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slot_name` (`slot_name`),
  ADD KEY `idx_reserved_by` (`reserved_by`),
  ADD KEY `idx_expires_at` (`expires_at`);

--
-- Indexes for table `registration_tb`
--
ALTER TABLE `registration_tb`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `id_number` (`id_number`),
  ADD KEY `fk_registration_signup` (`signup_id`);

--
-- Indexes for table `renewal_tb`
--
ALTER TABLE `renewal_tb`
  ADD PRIMARY KEY (`renewal_id`),
  ADD KEY `fk_renewal_registration` (`registration_id`);

--
-- Indexes for table `signup_tb`
--
ALTER TABLE `signup_tb`
  ADD PRIMARY KEY (`signup_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin_tb`
--
ALTER TABLE `admin_tb`
  MODIFY `admin_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `parking_slots`
--
ALTER TABLE `parking_slots`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `registration_tb`
--
ALTER TABLE `registration_tb`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `renewal_tb`
--
ALTER TABLE `renewal_tb`
  MODIFY `renewal_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `signup_tb`
--
ALTER TABLE `signup_tb`
  MODIFY `signup_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `parking_slots`
--
ALTER TABLE `parking_slots`
  ADD CONSTRAINT `fk_parking_signup` FOREIGN KEY (`reserved_by`) REFERENCES `signup_tb` (`signup_id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `registration_tb`
--
ALTER TABLE `registration_tb`
  ADD CONSTRAINT `fk_registration_signup` FOREIGN KEY (`signup_id`) REFERENCES `signup_tb` (`signup_id`) ON DELETE CASCADE;

--
-- Constraints for table `renewal_tb`
--
ALTER TABLE `renewal_tb`
  ADD CONSTRAINT `fk_renewal_registration` FOREIGN KEY (`registration_id`) REFERENCES `registration_tb` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
