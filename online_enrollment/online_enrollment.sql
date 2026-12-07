-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 25, 2026 at 08:16 PM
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
-- Database: `online_enrollment`
--

-- --------------------------------------------------------

--
-- Table structure for table `enrollments`
--

CREATE TABLE `enrollments` (
  `id` int(11) NOT NULL,
  `student_id` int(11) DEFAULT NULL,
  `subject` varchar(100) DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `enrollments`
--

INSERT INTO `enrollments` (`id`, `student_id`, `subject`, `status`) VALUES
(1, 1, 'CIT 214', 'paid'),
(2, 2, 'Math', 'paid'),
(4, 5, 'CIT 214', 'paid'),
(5, 6, 'CIT 214', 'paid'),
(6, 7, 'CIT 214', 'paid'),
(7, 9, 'CIT 237', 'pending'),
(8, 10, 'CIT 237', 'pending'),
(9, 10, 'CIT 236', 'pending'),
(10, 11, 'CIT 236', 'pending'),
(11, 13, 'CIT 236', 'pending'),
(12, 9, 'CIT 237', 'pending'),
(13, 14, 'CIT 215', 'paid'),
(14, 14, 'CIT 215', 'paid'),
(15, 1, 'CIT 236', 'paid'),
(16, 15, 'CIT 236', 'paid'),
(23, 21, 'CIT 236', 'paid'),
(24, 22, 'CIT 236', 'paid'),
(25, 23, 'CIT 214', 'paid');

-- --------------------------------------------------------

--
-- Table structure for table `events`
--

CREATE TABLE `events` (
  `id` int(11) NOT NULL,
  `event_type` varchar(100) DEFAULT NULL,
  `reference_id` int(11) DEFAULT NULL,
  `status` varchar(50) DEFAULT 'pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `events`
--

INSERT INTO `events` (`id`, `event_type`, `reference_id`, `status`) VALUES
(1, 'EnrollmentCreated', 1, 'processed'),
(2, 'PaymentConfirmed', 1, 'processed'),
(3, 'EnrollmentCreated', 2, 'processed'),
(4, 'PaymentConfirmed', 2, 'processed'),
(5, 'EnrollmentCreated', 4, 'processed'),
(6, 'PaymentConfirmed', 4, 'processed'),
(7, 'EnrollmentCreated', 5, 'processed'),
(8, 'PaymentConfirmed', 5, 'processed'),
(9, 'EnrollmentCreated', 6, 'processed'),
(10, 'PaymentConfirmed', 5, 'processed'),
(11, 'PaymentConfirmed', 6, 'processed'),
(12, 'EnrollmentCreated', 7, 'processed'),
(13, 'PaymentConfirmed', 5, 'processed'),
(14, 'PaymentConfirmed', 6, 'processed'),
(15, 'PaymentConfirmed', 7, 'processed'),
(16, 'EnrollmentCreated', 8, 'processed'),
(17, 'PaymentConfirmed', 8, 'processed'),
(18, 'EnrollmentCreated', 9, 'processed'),
(19, 'PaymentConfirmed', 9, 'processed'),
(20, 'EnrollmentCreated', 10, 'processed'),
(21, 'PaymentConfirmed', 10, 'processed'),
(22, 'EnrollmentCreated', 11, 'processed'),
(23, 'PaymentConfirmed', 11, 'processed'),
(24, 'EnrollmentCreated', 12, 'processed'),
(25, 'PaymentConfirmed', 12, 'processed'),
(26, 'EnrollmentCreated', 13, 'processed'),
(27, 'PaymentConfirmed', 13, 'processed'),
(28, 'EnrollmentCreated', 14, 'processed'),
(29, 'PaymentConfirmed', 14, 'processed'),
(30, 'EnrollmentCreated', 15, 'processed'),
(31, 'PaymentConfirmed', 15, 'processed'),
(32, 'EnrollmentCreated', 16, 'processed'),
(33, 'EnrollmentCreated', 17, 'pending'),
(34, 'EnrollmentCreated', 18, 'pending'),
(35, 'EnrollmentCreated', 19, 'pending'),
(36, 'PaymentConfirmed', 16, 'processed'),
(37, 'EnrollmentCreated', 20, 'pending'),
(38, 'EnrollmentCreated', 21, 'pending'),
(39, 'EnrollmentCreated', 22, 'pending'),
(40, 'EnrollmentCreated', 23, 'processed'),
(41, 'PaymentConfirmed', 23, 'processed'),
(42, 'EnrollmentCreated', 24, 'processed'),
(43, 'PaymentConfirmed', 24, 'processed'),
(44, 'EnrollmentCreated', 25, 'processed'),
(45, 'PaymentConfirmed', 25, 'processed');

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` int(11) NOT NULL,
  `enrollment_id` int(11) DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`id`, `enrollment_id`, `amount`, `status`) VALUES
(1, 1, 1000.00, 'paid'),
(2, 2, 1000.00, 'paid'),
(3, 4, 1000.00, 'paid'),
(4, 5, 1000.00, 'paid'),
(5, 5, 1000.00, 'paid'),
(6, 6, 1000.00, 'paid'),
(7, 5, 1000.00, 'paid'),
(8, 6, 1000.00, 'paid'),
(9, 7, 1000.00, 'paid'),
(10, 8, 5000.00, 'paid'),
(11, 9, 5000.00, 'paid'),
(12, 10, 5000.00, 'paid'),
(13, 11, 5000.00, 'paid'),
(14, 12, 5000.00, 'paid'),
(15, 13, 5000.00, 'paid'),
(16, 14, 5000.00, 'paid'),
(17, 15, 5000.00, 'paid'),
(18, 16, 5000.00, 'paid'),
(19, 23, 5000.00, 'paid'),
(20, 24, 5000.00, 'paid'),
(21, 25, 5000.00, 'paid');

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `id` int(11) NOT NULL,
  `student_number` varchar(50) DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `course` varchar(100) DEFAULT NULL,
  `year_level` int(11) DEFAULT NULL,
  `section` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`id`, `student_number`, `name`, `email`, `course`, `year_level`, `section`) VALUES
(1, '24-1117', 'Meryl Rapista', 'meryl.rapista@wvsu.edu.ph', 'Bachelor of Science in Information Technology', 3, 'A'),
(2, '24-1118', 'Mariel Rapista', 'mariel.rapista@wvsu.edu.ph', 'Bachelor of Science in Information Technology', 2, 'C'),
(5, '24-1111', 'Mariel Rapista', 'merylrapista9@gmail.com', NULL, NULL, NULL),
(6, '24-1112', 'Arana, Cathlene Ann', 'lilamcathlene@gmail.com', NULL, NULL, NULL),
(7, '24-1113', 'Arana, Beverly Ann', 'merylrapista9@gmail.com', NULL, NULL, NULL),
(8, '24-1114', 'Brana, Beverly Ann', 'merylrapista9@gmail.com', NULL, NULL, NULL),
(9, '24-1110', 'Mariel Rapista', 'merylrapista9@gmail.com', NULL, NULL, NULL),
(10, '24-1119', 'Jercel Latoza', 'merylrapista9@gmail.com', NULL, NULL, NULL),
(11, '24-0000', 'Beverly Faith Carisma', 'merylrapista9@gmail.com', NULL, NULL, NULL),
(12, '24-0001', 'Beverly Faith Carisma', 'merylrapista9@gmail.com', NULL, NULL, NULL),
(13, '24-1100', 'Jel Richard Adoracion', 'merylrapista9@gmail.com', 'Bachelor of Science in Information Technology', 3, 'A'),
(14, '24-1101', 'Laila Mariel Enarne', 'merylrapista9@gmail.com', 'Bachelor of Science in Information Technology', 3, 'C'),
(15, '24-1030', 'Beverly Faith Carisma', 'moonfaithv@gmail.com', 'Bachelor of Science in Information Technology', 3, 'A'),
(21, '24-2222', 'Jercel Latoza', 'moonfaithv@gmail.com', 'Bachelor of Science in Information Technology', 3, 'A'),
(22, '24-1031', 'Cathlene Ann Arana', 'moonfaithv@gmail.com', 'Bachelor of Science in Information Technology', 3, 'A'),
(23, '24-1032', 'Meryl Rapista', 'moonfaithv@gmail.com', 'Bachelor of Science in Information Technology', 3, 'A');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `enrollments`
--
ALTER TABLE `enrollments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `student_id` (`student_id`);

--
-- Indexes for table `events`
--
ALTER TABLE `events`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `enrollment_id` (`enrollment_id`);

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `student_number` (`student_number`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `enrollments`
--
ALTER TABLE `enrollments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `events`
--
ALTER TABLE `events`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=46;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `students`
--
ALTER TABLE `students`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `enrollments`
--
ALTER TABLE `enrollments`
  ADD CONSTRAINT `enrollments_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`);

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`enrollment_id`) REFERENCES `enrollments` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
