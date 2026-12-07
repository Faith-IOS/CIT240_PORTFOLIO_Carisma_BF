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
-- Database: `furever_pawmily`
--

-- --------------------------------------------------------

--
-- Table structure for table `adoption_requests`
--

CREATE TABLE `adoption_requests` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `pet_id` int(11) NOT NULL,
  `owner_id` int(11) DEFAULT NULL,
  `status` enum('pending','approved','rejected') DEFAULT 'pending',
  `requested_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `read_status` enum('unread','read') DEFAULT 'unread'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `adoption_requests`
--

INSERT INTO `adoption_requests` (`id`, `user_id`, `pet_id`, `owner_id`, `status`, `requested_at`, `created_at`, `read_status`) VALUES
(7, 1, 20, NULL, 'approved', '2025-11-25 06:05:44', '2025-11-25 06:05:44', 'read'),
(8, 1, 21, NULL, 'approved', '2025-11-25 06:09:44', '2025-11-25 06:09:44', 'read'),
(9, 1, 22, NULL, 'approved', '2025-11-25 06:51:30', '2025-11-25 06:51:30', 'read'),
(10, 1, 24, NULL, 'approved', '2025-11-25 06:58:58', '2025-11-25 06:58:58', 'read'),
(11, 1, 25, NULL, 'rejected', '2025-11-25 07:47:23', '2025-11-25 07:47:23', 'read'),
(14, 1, 26, NULL, 'approved', '2025-11-25 08:32:41', '2025-11-25 08:32:41', 'read'),
(15, 1, 27, NULL, 'approved', '2025-11-25 16:30:14', '2025-11-25 16:30:14', 'read'),
(16, 1, 28, NULL, 'rejected', '2025-11-25 16:42:02', '2025-11-25 16:42:02', 'read'),
(23, 1, 32, 5, 'approved', '2025-11-30 09:13:52', '2025-11-30 09:13:52', 'read'),
(25, 6, 28, 5, 'approved', '2025-11-30 09:24:58', '2025-11-30 09:24:58', 'read'),
(26, 1, 5, 3, 'pending', '2025-11-30 13:30:30', '2025-11-30 13:30:30', 'read'),
(27, 1, 36, 5, 'rejected', '2025-11-30 14:06:46', '2025-11-30 14:06:46', 'read'),
(28, 1, 41, 5, 'approved', '2025-12-02 08:24:17', '2025-12-02 08:24:17', 'read'),
(29, 6, 25, 5, 'pending', '2025-12-02 08:26:16', '2025-12-02 08:26:16', 'unread'),
(30, 5, 30, 5, 'pending', '2025-12-02 08:34:58', '2025-12-02 08:34:58', 'unread'),
(31, 5, 37, 5, 'pending', '2025-12-02 08:35:48', '2025-12-02 08:35:48', 'unread'),
(32, 1, 35, 5, 'pending', '2025-12-02 08:47:10', '2025-12-02 08:47:10', 'unread'),
(33, 4, 54, 11, 'pending', '2026-05-02 19:14:28', '2026-05-02 19:14:28', 'unread'),
(34, 11, 42, 5, 'pending', '2026-05-02 20:03:47', '2026-05-02 20:03:47', 'unread'),
(35, 11, 52, 10, 'pending', '2026-05-02 20:04:18', '2026-05-02 20:04:18', 'unread'),
(36, 4, 55, 4, 'pending', '2026-05-02 22:54:51', '2026-05-02 22:54:51', 'unread'),
(37, 4, 56, 4, 'pending', '2026-05-02 23:32:01', '2026-05-02 23:32:01', 'unread');

-- --------------------------------------------------------

--
-- Table structure for table `agreements`
--

CREATE TABLE `agreements` (
  `agreements_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `pet_id` int(11) NOT NULL,
  `agreement_text` text NOT NULL,
  `agreed_at` datetime DEFAULT current_timestamp(),
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `agreements`
--

INSERT INTO `agreements` (`agreements_id`, `user_id`, `pet_id`, `agreement_text`, `agreed_at`, `created_at`) VALUES
(1, 1, 6, 'I agree to adopt this pet and provide proper food, shelter, medical care, and a safe environment. I will not abandon, sell, or harm this animal in any way. I understand that failure to comply may result in legal action.\r\n        ', '2025-11-30 16:23:55', '2025-11-30 17:13:24'),
(2, 1, 6, 'I agree to adopt this pet and provide proper food, shelter, medical care, and a safe environment. I will not abandon, sell, or harm this animal in any way. I understand that failure to comply may result in legal action.\r\n        ', '2025-11-30 16:27:00', '2025-11-30 17:13:24'),
(3, 1, 6, 'I agree to adopt this pet and provide proper food, shelter, medical care, and a safe environment. I will not abandon, sell, or harm this animal in any way. I understand that failure to comply may result in legal action.\r\n        ', '2025-11-30 16:35:20', '2025-11-30 17:13:24'),
(4, 1, 11, 'I agree to adopt this pet and provide proper food, shelter, medical care, and a safe environment. I will not abandon, sell, or harm this animal in any way. I understand that failure to comply may result in legal action.\r\n        ', '2025-11-30 16:45:16', '2025-11-30 17:13:24'),
(5, 1, 29, 'I agree to adopt this pet and provide proper food, shelter, medical care, and a safe environment. I will not abandon, sell, or harm this animal in any way. I understand that failure to comply may result in legal action.\r\n        ', '2025-11-30 16:45:57', '2025-11-30 17:13:24'),
(6, 1, 32, 'I agree to adopt this pet and provide proper food, shelter, medical care, and a safe environment. I will not abandon, sell, or harm this animal in any way. I understand that failure to comply may result in legal action.\r\n        ', '2025-11-30 17:13:52', '2025-11-30 17:13:52'),
(7, 1, 33, 'I agree to adopt this pet and provide proper food, shelter, medical care, and a safe environment. I will not abandon, sell, or harm this animal in any way. I understand that failure to comply may result in legal action.\r\n        ', '2025-11-30 17:19:02', '2025-11-30 17:19:02'),
(8, 6, 28, 'I agree to adopt this pet and provide proper food, shelter, medical care, and a safe environment. I will not abandon, sell, or harm this animal in any way. I understand that failure to comply may result in legal action.\r\n        ', '2025-11-30 17:24:58', '2025-11-30 17:24:58'),
(9, 1, 5, 'I agree to adopt this pet and provide proper food, shelter, medical care, and a safe environment. I will not abandon, sell, or harm this animal in any way. I understand that failure to comply may result in legal action.\r\n        ', '2025-11-30 21:30:30', '2025-11-30 21:30:30'),
(10, 1, 36, 'I agree to adopt this pet and provide proper food, shelter, medical care, and a safe environment. I will not abandon, sell, or harm this animal in any way. I understand that failure to comply may result in legal action.\r\n        ', '2025-11-30 22:06:46', '2025-11-30 22:06:46'),
(11, 1, 41, 'I agree to adopt this pet and provide proper food, shelter, medical care, and a safe environment. I will not abandon, sell, or harm this animal in any way. I understand that failure to comply may result in legal action.\r\n        ', '2025-12-02 16:24:17', '2025-12-02 16:24:17'),
(12, 6, 25, 'I agree to adopt this pet and provide proper food, shelter, medical care, and a safe environment. I will not abandon, sell, or harm this animal in any way. I understand that failure to comply may result in legal action.\r\n        ', '2025-12-02 16:26:16', '2025-12-02 16:26:16'),
(13, 5, 30, 'I agree to adopt this pet and provide proper food, shelter, medical care, and a safe environment. I will not abandon, sell, or harm this animal in any way. I understand that failure to comply may result in legal action.\r\n        ', '2025-12-02 16:34:58', '2025-12-02 16:34:58'),
(14, 5, 37, 'I agree to adopt this pet and provide proper food, shelter, medical care, and a safe environment. I will not abandon, sell, or harm this animal in any way. I understand that failure to comply may result in legal action.\r\n        ', '2025-12-02 16:35:48', '2025-12-02 16:35:48'),
(15, 1, 35, 'I agree to adopt this pet and provide proper food, shelter, medical care, and a safe environment. I will not abandon, sell, or harm this animal in any way. I understand that failure to comply may result in legal action.\r\n        ', '2025-12-02 16:47:10', '2025-12-02 16:47:10'),
(16, 4, 54, 'I agree to adopt this pet and provide proper food, shelter, medical care, and a safe environment. I will not abandon, sell, or harm this animal in any way. I understand that failure to comply may result in legal action.\r\n        ', '2026-05-03 05:14:28', '2026-05-03 05:14:28'),
(17, 11, 42, 'PET ADOPTION AGREEMENT\r\n\r\n1. Care Responsibilities\r\nI will provide adequate food, clean water, and proper shelter for the pet.\r\n\r\n2. Legal Compliance\r\nI will follow all animal welfare laws and regulations.\r\n\r\n3. Adoption & Ownership Policies\r\nI understand ownership is transferred after approval.\r\n\r\n4. Responsibility for Pet Behavior\r\nI accept full responsibility for the pet’s behavior.\r\n\r\n5. Limitation of Liability\r\nFurEver Pawmily is not liable for post-adoption issues.\r\n\r\n6. Ethical Treatment\r\nI will treat the pet humanely at all times.\r\n\r\n7. Fees and Expenses\r\nI will cover all costs related to pet care.\r\n\r\n8. Return or Repossession\r\nI understand the return policy of the platform.\r\n\r\n9. Data and Privacy\r\nI consent to data collection and processing.\r\n\r\n10. Acknowledgment\r\nI confirm I have read and agree to all terms.\r\n        ', '2026-05-03 06:03:47', '2026-05-03 06:03:47'),
(18, 11, 52, 'PET ADOPTION AGREEMENT\r\n\r\n1. Care Responsibilities\r\nI will provide adequate food, clean water, and proper shelter for the pet.\r\n\r\n2. Legal Compliance\r\nI will follow all animal welfare laws and regulations.\r\n\r\n3. Adoption & Ownership Policies\r\nI understand ownership is transferred after approval.\r\n\r\n4. Responsibility for Pet Behavior\r\nI accept full responsibility for the pet’s behavior.\r\n\r\n5. Limitation of Liability\r\nFurEver Pawmily is not liable for post-adoption issues.\r\n\r\n6. Ethical Treatment\r\nI will treat the pet humanely at all times.\r\n\r\n7. Fees and Expenses\r\nI will cover all costs related to pet care.\r\n\r\n8. Return or Repossession\r\nI understand the return policy of the platform.\r\n\r\n9. Data and Privacy\r\nI consent to data collection and processing.\r\n\r\n10. Acknowledgment\r\nI confirm I have read and agree to all terms.\r\n        ', '2026-05-03 06:04:18', '2026-05-03 06:04:18'),
(19, 4, 55, 'PET ADOPTION AGREEMENT\r\n\r\n1. Care Responsibilities\r\nI will provide adequate food, clean water, and proper shelter for the pet.\r\n\r\n2. Legal Compliance\r\nI will follow all animal welfare laws and regulations.\r\n\r\n3. Adoption & Ownership Policies\r\nI understand ownership is transferred after approval.\r\n\r\n4. Responsibility for Pet Behavior\r\nI accept full responsibility for the pet’s behavior.\r\n\r\n5. Limitation of Liability\r\nFurEver Pawmily is not liable for post-adoption issues.\r\n\r\n6. Ethical Treatment\r\nI will treat the pet humanely at all times.\r\n\r\n7. Fees and Expenses\r\nI will cover all costs related to pet care.\r\n\r\n8. Return or Repossession\r\nI understand the return policy of the platform.\r\n\r\n9. Data and Privacy\r\nI consent to data collection and processing.\r\n\r\n10. Acknowledgment\r\nI confirm I have read and agree to all terms.\r\n        ', '2026-05-03 08:54:51', '2026-05-03 08:54:51'),
(20, 4, 56, 'PET ADOPTION AGREEMENT\r\n\r\n1. Care Responsibilities\r\nI will provide adequate food, clean water, and proper shelter for the pet.\r\n\r\n2. Legal Compliance\r\nI will follow all animal welfare laws and regulations.\r\n\r\n3. Adoption & Ownership Policies\r\nI understand ownership is transferred after approval.\r\n\r\n4. Responsibility for Pet Behavior\r\nI accept full responsibility for the pet’s behavior.\r\n\r\n5. Limitation of Liability\r\nFurEver Pawmily is not liable for post-adoption issues.\r\n\r\n6. Ethical Treatment\r\nI will treat the pet humanely at all times.\r\n\r\n7. Fees and Expenses\r\nI will cover all costs related to pet care.\r\n\r\n8. Return or Repossession\r\nI understand the return policy of the platform.\r\n\r\n9. Data and Privacy\r\nI consent to data collection and processing.\r\n\r\n10. Acknowledgment\r\nI confirm I have read and agree to all terms.\r\n        ', '2026-05-03 09:32:01', '2026-05-03 09:32:01');

-- --------------------------------------------------------

--
-- Table structure for table `chats`
--

CREATE TABLE `chats` (
  `id` int(11) NOT NULL,
  `adopter_id` int(11) NOT NULL,
  `owner_id` int(11) NOT NULL,
  `pet_id` int(11) NOT NULL,
  `is_active` tinyint(4) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `id` int(11) NOT NULL,
  `sender_id` int(11) NOT NULL,
  `receiver_id` int(11) NOT NULL,
  `message` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `message` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `read_status` enum('unread','read') NOT NULL DEFAULT 'unread'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `user_id`, `message`, `created_at`, `read_status`) VALUES
(1, 5, 'Meryl Prias Rapista\'s request to adopt b has been approved!', '2025-11-25 07:18:46', 'read'),
(2, 5, 'Meryl Prias Rapista has requested to adopt u.', '2025-11-25 07:47:23', 'read'),
(3, 3, 'Meryl Prias Rapista has requested to adopt Kenneth.', '2025-11-25 08:22:59', 'unread'),
(4, 5, 'Meryl Prias Rapista\'s request to adopt u has been rejected.', '2025-11-25 08:24:49', 'read'),
(5, 3, 'Meryl Prias Rapista has requested to adopt Kenneth.', '2025-11-25 08:25:34', 'unread'),
(6, 5, 'Meryl Prias Rapista has requested to adopt bruno.', '2025-11-25 08:32:41', 'unread'),
(7, 5, 'Meryl Prias Rapista\'s request to adopt bruno has been approved!', '2025-11-25 08:33:02', 'unread'),
(8, 5, 'Meryl Prias Rapista has requested to adopt tanggol.', '2025-11-25 16:30:14', 'unread'),
(9, 5, 'Meryl Prias Rapista\'s request to adopt tanggol has been approved!', '2025-11-25 16:34:33', 'unread'),
(10, 5, 'Meryl Prias Rapista has requested to adopt Mewoooo.', '2025-11-25 16:42:02', 'unread'),
(11, 5, 'Meryl Prias Rapista\'s request to adopt Mewoooo has been rejected.', '2025-11-25 16:42:17', 'unread'),
(12, 3, 'Meryl Prias Rapista has requested to adopt Jel Richard Adoracion.', '2025-11-25 16:43:25', 'unread'),
(13, 3, 'Meryl Prias Rapista has requested to adopt Kenneth.', '2025-11-26 02:48:18', 'unread'),
(14, 3, 'Meryl Prias Rapista has requested to adopt Emem.', '2025-11-26 02:48:24', 'unread'),
(15, 3, 'Meryl Prias Rapista has requested to adopt Jel Richard Adoracion.', '2025-11-26 03:59:02', 'unread'),
(16, 3, 'Meryl Prias Rapista has requested to adopt Kenneth.', '2025-11-26 05:09:06', 'unread'),
(17, 5, 'Meryl Prias Rapista has requested to adopt Ursa.', '2025-11-26 07:01:33', 'unread'),
(18, 5, 'Meryl Prias Rapista\'s request to adopt Ursa has been approved!', '2025-11-30 09:15:37', 'unread'),
(19, 5, 'Meryl Prias Rapista\'s request to adopt Bev has been approved!', '2025-12-02 08:27:36', 'unread'),
(20, 5, 'Dharyl Rapista\'s request to adopt Mewoooo has been approved!', '2025-12-02 08:35:21', 'unread'),
(21, 5, 'Meryl Prias Rapista\'s request to adopt Emem has been rejected.', '2025-12-02 08:35:26', 'unread');

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `payment_id` int(11) NOT NULL,
  `pet_id` int(11) DEFAULT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_method` varchar(20) NOT NULL,
  `paymongo_id` varchar(100) NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'pending',
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`payment_id`, `pet_id`, `amount`, `payment_method`, `paymongo_id`, `status`, `created_at`, `updated_at`) VALUES
(1, NULL, 200.00, 'gcash', 'cs_dab002cacaae85f8574e7c8c', 'pending', '2026-02-17 16:38:36', '2026-02-17 16:38:36'),
(2, NULL, 200.00, 'gcash', 'cs_74ca684d2ada9dbae047fa2b', 'pending', '2026-02-17 17:04:00', '2026-02-17 17:04:00'),
(3, NULL, 200.00, 'gcash', 'cs_5722b8b6c6a6d1b96feaa60c', 'pending', '2026-02-17 17:12:07', '2026-02-17 17:12:07'),
(4, NULL, 200.00, 'gcash', 'cs_bd487ef81c69a2d4cb10ed50', 'pending', '2026-02-17 17:20:07', '2026-02-17 17:20:07'),
(5, NULL, 200.00, 'gcash', 'cs_fcc5dddff86b1ebfeddab33a', 'pending', '2026-02-17 17:34:47', '2026-02-17 17:34:47'),
(6, NULL, 200.00, 'gcash', 'cs_953a8fb68f44156f8798a297', 'pending', '2026-02-17 17:50:49', '2026-02-17 17:50:49');

-- --------------------------------------------------------

--
-- Table structure for table `pending_pets`
--

CREATE TABLE `pending_pets` (
  `id` int(11) NOT NULL,
  `owner_id` int(11) NOT NULL,
  `pet_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`pet_data`)),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pending_pets`
--

INSERT INTO `pending_pets` (`id`, `owner_id`, `pet_data`, `created_at`) VALUES
(1, 9, '{\"name\":\"Cath\\u00b2\",\"species\":\"Dog\",\"breed\":\"Aspin\",\"sex\":\"Male\",\"age\":1,\"age_unit\":\"years\",\"description\":\"cad\",\"image\":\"1771330156_Blue and Orange Illustrative Birthday Party Invitation.jpg\",\"vaccinated\":\"Yes\",\"dewormed\":\"Yes\",\"neutered\":\"Yes\",\"medical_notes\":\"da\",\"medical_file\":\"1771330156_formative-2025-1-e71923_033314.pdf\",\"price\":12,\"listing_fee\":100,\"payment_method\":\"gcash\",\"owner_id\":9}', '2026-02-17 12:09:16');

-- --------------------------------------------------------

--
-- Table structure for table `pets`
--

CREATE TABLE `pets` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `species` varchar(50) NOT NULL,
  `breed` varchar(100) DEFAULT NULL,
  `sex` enum('Male','Female') NOT NULL,
  `age` int(11) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `status` enum('pending','available','rejected','adopted') DEFAULT 'pending',
  `posted_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `owner_id` int(11) DEFAULT NULL,
  `age_unit` varchar(10) NOT NULL DEFAULT 'years',
  `price` decimal(10,2) DEFAULT 0.00,
  `payment_method` varchar(50) DEFAULT NULL,
  `is_for_sale` tinyint(1) DEFAULT 0,
  `paymongo_id` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pets`
--

INSERT INTO `pets` (`id`, `name`, `species`, `breed`, `sex`, `age`, `description`, `image`, `status`, `posted_by`, `created_at`, `owner_id`, `age_unit`, `price`, `payment_method`, `is_for_sale`, `paymongo_id`) VALUES
(5, 'Kenneth', 'Dog', 'Aspin', 'Male', 3, 'Nilulutong pogi na aso.', '1760453736_Messenger_creation_FD3B1A21-5EFE-42C2-AC3C-6F0DA18C9BA7.jpeg', 'available', NULL, '2025-10-14 14:55:36', 3, 'years', 0.00, NULL, 0, NULL),
(6, 'Emem', 'Cat', 'Puspin', 'Male', 2, 'Medyo bulag sa katotohanan.', 'ca4dd035-21e8-4a4a-bb9e-e0bcd04aad39.jfif', 'available', NULL, '2025-10-14 16:00:02', 3, 'years', 0.00, NULL, 0, NULL),
(11, 'Jel Richard Adoracion', 'Dog', 'Aspin', 'Male', 1, ',mcksdcjojd', '1761581019_IMG_20250828_123756.jpg', 'available', NULL, '2025-10-27 16:03:39', 3, 'years', 0.00, NULL, 0, NULL),
(20, 'v', 'Dog', 'g', 'Male', 5, 'h', '1764050631_AGATGACHRIST.jpg', 'adopted', NULL, '2025-11-25 06:03:51', 5, 'years', 0.00, NULL, 0, NULL),
(21, 'bruno', 'Rabbit', 'basta', 'Male', 6, 'haha', '1764050940_Messenger_creation_76E1593A-609B-4A4F-9B30-993CCABE58FE.jpeg', 'adopted', NULL, '2025-11-25 06:09:00', 5, 'months', 0.00, NULL, 0, NULL),
(22, 'b', 'Dog', 't', 'Male', 3, 'h', '1764051795_Messenger_creation_FD3B1A21-5EFE-42C2-AC3C-6F0DA18C9BA7.jpeg', 'adopted', NULL, '2025-11-25 06:23:15', 5, 'years', 0.00, NULL, 0, NULL),
(24, 'b', 'Dog', 'h', 'Male', 5, 'h', '1764053565_AGATGACHRIST.jpg', 'adopted', NULL, '2025-11-25 06:52:45', 5, 'years', 0.00, NULL, 0, NULL),
(25, 'Jammin', 'Cat', 'Calico', 'Female', 7, 'A playful cat with a big tummy.', 'shaka.jpg', 'available', NULL, '2025-11-25 07:46:24', 5, 'Months', 0.00, NULL, 0, NULL),
(26, 'bruno', 'Rabbit', 'f', 'Male', 7, 'n', '1764059529_AGATGACHRIST.jpg', 'adopted', NULL, '2025-11-25 08:32:09', 5, 'years', 0.00, NULL, 0, NULL),
(27, 'tanggol', 'Dog', 'aspin', 'Male', 6, 'Gapangagat mango!', '1764087009_mewo.jpg', 'adopted', NULL, '2025-11-25 16:10:09', 5, 'months', 0.00, NULL, 0, NULL),
(28, 'Mewoooo', 'Cat', 'Pusin', 'Male', 5, 'ewrgfdgd', '1764088857_calli1.jpg', 'adopted', NULL, '2025-11-25 16:40:57', 5, 'Months', 0.00, NULL, 0, NULL),
(29, 'Jel Richard Adoracion', 'Cat', 'Maine Coon', 'Male', 6, 'jjsc', '1764128051_calli.jpg', 'available', NULL, '2025-11-26 03:34:11', 5, 'years', 0.00, NULL, 0, NULL),
(30, 'Emem', 'Cat', 'Persian', 'Male', 6, 'jbbj', 'hakdog.jpg', 'available', NULL, '2025-11-26 03:35:57', 5, 'Months', 0.00, NULL, 0, NULL),
(31, 'Orion', 'Cat', 'Persian', 'Male', 6, 'jbbj', '1764128243_background of the study 2.0.jpg', 'available', NULL, '2025-11-26 03:37:23', 5, 'Months', 0.00, NULL, 0, NULL),
(32, 'Ursa', 'Dog', 'Shih Tzu', 'Male', 4, 'nbcsjdiugd', '1764129985_IMG_20241021_122219.jpg', 'adopted', NULL, '2025-11-26 04:06:25', 5, 'months', 0.00, NULL, 0, NULL),
(33, 'meinejfjesh', 'Dog', 'Labrador', 'Female', 6, 'bcsdfsudfg', '1764131161_AGATGACHRIST.jpg', 'available', NULL, '2025-11-26 04:26:01', 5, 'Months', 0.00, NULL, 0, NULL),
(35, 'Emem', 'Dog', 'Aspin', 'Female', 5, 'DVFBD', '1764501116_bev_apologies.jpg', 'available', NULL, '2025-11-30 11:11:56', 5, 'months', 0.00, NULL, 0, NULL),
(36, 'Emem', 'Rabbit', 'Netherland Dwarf', 'Female', 5, 'TRDFD', '1764502862_IMG_20250828_123756.jpg', 'available', NULL, '2025-11-30 11:41:02', 5, 'years', 0.00, NULL, 0, NULL),
(37, 'Haloooooooo!', 'Cat', 'Persian', 'Male', 4, 'LOVELY FRIENDLY BULLSHIT!', '1764510583_shaka.jpg', 'available', NULL, '2025-11-30 13:49:43', 5, 'Months', 0.00, NULL, 0, NULL),
(39, 'Mariel Rapista', 'Cat', 'Persian', 'Female', 5, 'hytjthm', '1764571494_bakground of the study.jpg', 'rejected', NULL, '2025-12-01 06:44:54', 5, 'years', 0.00, NULL, 0, NULL),
(40, 'Joefer', 'Dog', 'Labrador', 'Male', 4, 'Gapangagat mango.', '1764659815_Screenshot 2025-11-26 135019.jpg', 'available', NULL, '2025-12-02 07:16:55', 5, 'Months', 0.00, NULL, 0, NULL),
(41, 'Bev', 'Dog', 'Bulldog', 'Female', 5, 'basta', '1764663693_IMG_20241021_122219.jpg', 'adopted', NULL, '2025-12-02 08:21:33', 5, 'months', 0.00, NULL, 0, NULL),
(42, 'Emem', 'Dog', 'Aspin', 'Female', 4, 'basta', '1764665159_bakground of the study.jpg', 'available', NULL, '2025-12-02 08:45:59', 5, 'months', 0.00, NULL, 0, NULL),
(52, 'beverly', 'Dog', 'Bulldog', 'Male', 1, 'Minsan cute, minsan parang high', '1777606415_dog2.jpg', 'available', NULL, '2026-05-01 03:33:35', 10, 'years', 0.00, NULL, 0, NULL),
(54, 'kenneth', 'Dog', 'Aspin', 'Male', 67, 'may sapak sa utak, hyper, asong ulol', '1777747348_dog2.jpg', 'available', NULL, '2026-05-02 18:42:28', 11, 'months', 0.00, NULL, 0, NULL),
(55, 'ken', 'Dog', 'Bulldog', 'Male', 12, 'siraulo', '1777762450_dog2.jpg', 'available', NULL, '2026-05-02 22:54:10', 4, 'years', 0.00, NULL, 0, NULL),
(56, 'beb', 'Cat', 'Persian', 'Female', 21, 'basta', '1777764563_cat3.jpg', 'available', NULL, '2026-05-02 23:29:23', 4, 'months', 0.00, NULL, 0, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `pet_health_records`
--

CREATE TABLE `pet_health_records` (
  `health_id` int(11) NOT NULL,
  `pet_id` int(11) NOT NULL,
  `vaccinated` enum('Yes','No') DEFAULT 'No',
  `dewormed` enum('Yes','No') DEFAULT 'No',
  `neutered` enum('Yes','No') DEFAULT 'No',
  `medical_notes` text DEFAULT NULL,
  `updated_at` datetime DEFAULT current_timestamp(),
  `medical_file` varchar(255) DEFAULT NULL COMMENT 'Path to uploaded medical document'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pet_health_records`
--

INSERT INTO `pet_health_records` (`health_id`, `pet_id`, `vaccinated`, `dewormed`, `neutered`, `medical_notes`, `updated_at`, `medical_file`) VALUES
(1, 33, 'Yes', 'No', 'Yes', 'cbdjhusd', '2025-11-30 18:10:03', '1764497768_bakground of the study.jpg'),
(2, 36, 'Yes', 'No', 'Yes', 'VDFGH', '2025-11-30 19:41:02', '1764502862_bev_apologies.jpg'),
(3, 37, 'Yes', 'Yes', 'Yes', 'Medyo disabled.', '2025-11-30 21:49:43', '1764510583_asskaybilly.jpg'),
(4, 30, 'Yes', 'Yes', 'Yes', 'bast a', '2025-11-30 22:27:59', '1764512879_black2.jpg'),
(6, 39, 'Yes', 'No', 'Yes', 'fvsgwge', '2025-12-01 14:44:54', '1764571494_ahh.jpg'),
(7, 40, 'Yes', 'No', 'Yes', 'bsdja', '2025-12-02 15:16:55', '1764659815_bwesit ng aproject.docx'),
(8, 41, 'Yes', 'Yes', 'Yes', 'basta', '2025-12-02 16:21:33', '1764663693_asskaybilly.jpg'),
(9, 42, 'Yes', 'Yes', 'Yes', 'blada', '2025-12-02 16:45:59', '1764665159_asskaybilly.jpg'),
(20, 54, 'No', 'No', 'No', 'he twitches every 5 minutes', '2026-05-03 04:42:28', '1777747348_New-PDS_CS_Form_No_212_Revised2017.docx'),
(21, 55, 'No', 'No', 'No', 'ilang beses na nabagok yung ulo', '2026-05-03 08:54:11', '1777762450_New-PDS_CS_Form_No_212_Revised2017.docx'),
(22, 56, 'No', 'No', 'No', 'basta', '2026-05-03 09:29:23', '1777764563_New-PDS_CS_Form_No_212_Revised2017.docx');

-- --------------------------------------------------------

--
-- Table structure for table `pet_owners`
--

CREATE TABLE `pet_owners` (
  `id` int(11) NOT NULL,
  `fullname` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `fullname` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `user_type` varchar(255) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `fullname`, `email`, `password`, `user_type`, `is_active`) VALUES
(1, 'Meryl Prias Rapista', 'merylrapista9@gmail.com', '$2y$10$CCnpRpl3nBHXeSibD8hVMu0.3GVuTcG1GmrOLs1qBm8BoL4SsLfai', 'adopter', 1),
(3, 'Cathlene Ann Arana', 'cathlene@gmail.com', '$2y$10$hwInpyAP4yJQ581Il6ut4eYwDzAuB4iJG1I./DF/HQlFUXQfF6zlq', 'owner', 0),
(4, 'System Admin', 'admin@furever.com', 'admin123', 'admin', 1),
(5, 'Beverly Faith Carisma', 'carisma@gmail.com', '$2y$10$.I6.9Wm0ZaLv/9l2EdCX4.lgqCGqTrNoxofK8BfLzSu/XHPBkj15e', 'owner', 1),
(6, 'Dharyl Rapista', 'dharyl@gmail.com', '$2y$10$ZYKXyYusIZKDDTlWSE.GcORg7IsrIV8NQ/Des2EtJ3s0HkucyGSlq', 'adopter', 1),
(7, 'Joefer Glory', 'lomojoefer@3gmail.com', '$2y$10$GTPAJp4YcwdjseHJBDUl/ORFbFXkGJ8/8PkmEOmiA98pqPABqRUNu', 'adopter', 1),
(8, 'Joefer Glory', 'joeferglory@gmail.com', '$2y$10$gpC.68u7PaIZO2jYN1Rtv.CcVBo20tYO0SSM4fnXlwF87PHK9vtBq', 'owner', 1),
(9, 'cathlene', 'lilamcathlene@gmail.com', '$2y$10$1PNFzOfnVBShxuXUwVJKjunUYbnjEAxaC7malNyai2rcI4wEvTm0K', 'owner', 1),
(10, 'BEVERLY FAITH PALENCIA CARISMA', 'moonfaithv@gmail.com', '$2y$10$tim.7AfguwFjebgOxIROZe7fzbmZRX3qUuu6JlCJ8JUPKvfWFPboK', 'owner,adopter', 1),
(11, 'Faith Carisma', 'beverlyfaith.carisma@wvsu.edu.ph', '$2y$10$bqy6elcQ6OVZvr4hiVAmoO4RWJNtQp6LXcl6s2arKPR0xcGC0aCg2', 'owner', 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `adoption_requests`
--
ALTER TABLE `adoption_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `pet_id` (`pet_id`);

--
-- Indexes for table `agreements`
--
ALTER TABLE `agreements`
  ADD PRIMARY KEY (`agreements_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `pet_id` (`pet_id`);

--
-- Indexes for table `chats`
--
ALTER TABLE `chats`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_chat` (`adopter_id`,`owner_id`,`pet_id`);

--
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`payment_id`);

--
-- Indexes for table `pending_pets`
--
ALTER TABLE `pending_pets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `owner_id` (`owner_id`);

--
-- Indexes for table `pets`
--
ALTER TABLE `pets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `owner_id` (`owner_id`);

--
-- Indexes for table `pet_health_records`
--
ALTER TABLE `pet_health_records`
  ADD PRIMARY KEY (`health_id`),
  ADD KEY `pet_id` (`pet_id`);

--
-- Indexes for table `pet_owners`
--
ALTER TABLE `pet_owners`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `adoption_requests`
--
ALTER TABLE `adoption_requests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT for table `agreements`
--
ALTER TABLE `agreements`
  MODIFY `agreements_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `chats`
--
ALTER TABLE `chats`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `payment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `pending_pets`
--
ALTER TABLE `pending_pets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `pets`
--
ALTER TABLE `pets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=57;

--
-- AUTO_INCREMENT for table `pet_health_records`
--
ALTER TABLE `pet_health_records`
  MODIFY `health_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `pet_owners`
--
ALTER TABLE `pet_owners`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `adoption_requests`
--
ALTER TABLE `adoption_requests`
  ADD CONSTRAINT `adoption_requests_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `adoption_requests_ibfk_2` FOREIGN KEY (`pet_id`) REFERENCES `pets` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `agreements`
--
ALTER TABLE `agreements`
  ADD CONSTRAINT `agreements_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `agreements_ibfk_2` FOREIGN KEY (`pet_id`) REFERENCES `pets` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `pet_health_records`
--
ALTER TABLE `pet_health_records`
  ADD CONSTRAINT `pet_health_records_ibfk_1` FOREIGN KEY (`pet_id`) REFERENCES `pets` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
