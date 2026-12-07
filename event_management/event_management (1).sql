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
-- Database: `event_management`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin_notifications`
--

CREATE TABLE `admin_notifications` (
  `notification_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `related_type` varchar(50) DEFAULT NULL,
  `related_id` int(11) DEFAULT NULL,
  `link` varchar(255) DEFAULT NULL,
  `type` varchar(50) DEFAULT 'booking',
  `is_read` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin_notifications`
--

INSERT INTO `admin_notifications` (`notification_id`, `title`, `message`, `related_type`, `related_id`, `link`, `type`, `is_read`, `created_at`) VALUES
(1, 'New Pending Booking', 'Customer Katelin Ann Lilam Arana has made a new booking (Event ID: 16).', NULL, NULL, 'bookings.php?id=13', 'booking', 1, '2025-11-15 17:22:49'),
(2, 'New Pending Booking', 'Customer Katelin Ann Lilam Arana has made a new booking (Event ID: 17).', NULL, NULL, NULL, 'booking', 1, '2025-11-15 17:58:48'),
(3, 'New Pending Booking', 'Customer Katelin Ann Lilam Arana has made a new booking (Event ID: 18).', NULL, NULL, NULL, 'booking', 1, '2025-11-15 18:01:38'),
(4, 'New Pending Booking', 'Customer Katelin Ann Lilam Arana has made a new booking (Event ID: 19).', NULL, NULL, NULL, 'booking', 1, '2025-11-15 18:09:56'),
(5, 'New Pending Booking', 'Customer Katelin Ann Lilam Arana has made a new booking (Event ID: 20).', NULL, NULL, NULL, 'booking', 1, '2025-11-15 18:12:24'),
(6, 'New Pending Booking', 'Customer Katelin Ann Lilam Arana has made a new booking (Event ID: 21).', NULL, NULL, NULL, 'booking', 1, '2025-11-15 18:31:30'),
(7, 'New Pending Booking', 'Customer Katelin Ann Lilam Arana has made a new booking (Event ID: 22).', NULL, NULL, NULL, 'booking', 1, '2025-11-15 18:36:02'),
(8, 'New Pending Booking', 'Customer Katelin Ann Lilam Arana has made a new booking (Event ID: 23).', NULL, NULL, NULL, 'booking', 1, '2025-11-15 19:53:21'),
(9, 'New Pending Booking', 'Customer Katelin Ann Lilam Arana has made a new booking (Event ID: 24).', NULL, NULL, NULL, 'booking', 1, '2025-11-17 05:06:58'),
(10, 'New Pending Booking', 'Customer Katelin Ann Lilam Arana has made a new booking (Event ID: 25).', NULL, NULL, NULL, 'booking', 1, '2025-11-17 05:07:45');

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

CREATE TABLE `bookings` (
  `booking_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `event_name` varchar(255) NOT NULL,
  `event_date` date NOT NULL,
  `event_time` time NOT NULL,
  `theme_id` int(11) NOT NULL,
  `venue_id` int(11) NOT NULL,
  `total_price` decimal(10,2) NOT NULL,
  `status` enum('Pending','Confirmed','Cancelled') DEFAULT 'Pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bookings`
--

INSERT INTO `bookings` (`booking_id`, `user_id`, `event_name`, `event_date`, `event_time`, `theme_id`, `venue_id`, `total_price`, `status`, `created_at`, `updated_at`) VALUES
(17, 25, 'fleece tama na', '2027-11-12', '04:00:00', 3, 3, 4800.00, 'Pending', '2025-11-22 14:32:06', '2025-11-22 14:32:06'),
(18, 25, 'newyear', '2027-09-01', '07:30:00', 2, 15, 3800.00, 'Pending', '2025-11-22 14:43:16', '2025-11-22 14:43:16'),
(19, 32, 'Debut ng aking junakis', '2025-12-01', '13:00:00', 2, 18, 16600.00, 'Pending', '2025-11-25 03:13:18', '2025-11-25 03:13:18');

-- --------------------------------------------------------

--
-- Table structure for table `booking_catering`
--

CREATE TABLE `booking_catering` (
  `booking_catering_id` int(11) NOT NULL,
  `booking_id` int(11) NOT NULL,
  `menu_id` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `booking_catering`
--

INSERT INTO `booking_catering` (`booking_catering_id`, `booking_id`, `menu_id`, `price`) VALUES
(2, 17, 10, 0.00),
(3, 18, 10, 0.00),
(4, 19, 10, 0.00);

-- --------------------------------------------------------

--
-- Stand-in structure for view `booking_details`
-- (See below for the actual view)
--
CREATE TABLE `booking_details` (
`event_id` int(11)
,`user_id` int(11)
,`event_name` varchar(100)
,`event_date` date
,`event_time` time
,`venue_name` varchar(100)
,`theme_name` varchar(100)
,`status` enum('pending','confirmed','completed','cancelled')
,`service_name` varchar(100)
,`rate` decimal(10,2)
);

-- --------------------------------------------------------

--
-- Table structure for table `booking_orders`
--

CREATE TABLE `booking_orders` (
  `id` int(11) NOT NULL,
  `booking_id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `booking_services`
--

CREATE TABLE `booking_services` (
  `booking_service_id` int(11) NOT NULL,
  `booking_id` int(11) NOT NULL,
  `service_id` int(11) NOT NULL,
  `rate` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `booking_services`
--

INSERT INTO `booking_services` (`booking_service_id`, `booking_id`, `service_id`, `rate`) VALUES
(16, 17, 6, 0.00),
(17, 18, 4, 0.00),
(18, 19, 12, 0.00),
(19, 19, 7, 0.00),
(20, 19, 9, 0.00),
(21, 19, 6, 0.00),
(22, 19, 4, 0.00),
(23, 19, 5, 0.00);

-- --------------------------------------------------------

--
-- Table structure for table `catering`
--

CREATE TABLE `catering` (
  `catering_id` int(11) NOT NULL,
  `catering_name` varchar(100) NOT NULL,
  `menu_details` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `catering_applications`
--

CREATE TABLE `catering_applications` (
  `id` int(11) NOT NULL,
  `catering_name` varchar(255) NOT NULL,
  `owner_name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(50) NOT NULL,
  `description` text DEFAULT NULL,
  `address` text NOT NULL,
  `cuisine_type` varchar(255) NOT NULL,
  `capacity` int(11) NOT NULL,
  `bir_proof` varchar(255) NOT NULL,
  `logo` varchar(255) DEFAULT NULL,
  `status` enum('Pending','Approved','Rejected') DEFAULT 'Pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `catering_applications`
--

INSERT INTO `catering_applications` (`id`, `catering_name`, `owner_name`, `email`, `phone`, `description`, `address`, `cuisine_type`, `capacity`, `bir_proof`, `logo`, `status`, `created_at`) VALUES
(3, 'ced catering', 'Ocede kuno', 'abelardeocedemarl07@gmail.com', '09850243362', '', 'lambunao,iloilo', 'Italian', 200, 'uploads/1763448272_Picture2.png', 'uploads/logos/1763468853_Unique Logo Templates_ Restaurant Logo Design.jpeg', 'Approved', '2025-11-18 06:44:32');

-- --------------------------------------------------------

--
-- Stand-in structure for view `catering_booking_details`
-- (See below for the actual view)
--
CREATE TABLE `catering_booking_details` (
`event_id` int(11)
,`user_id` int(11)
,`event_name` varchar(100)
,`event_date` date
,`event_time` time
,`venue_name` varchar(100)
,`theme_name` varchar(100)
,`status` enum('pending','confirmed','completed','cancelled')
,`service_name` varchar(100)
,`rate` decimal(10,2)
,`catering_id` int(11)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `catering_customer_menus`
-- (See below for the actual view)
--
CREATE TABLE `catering_customer_menus` (
`event_id` int(11)
,`user_id` int(11)
,`event_name` varchar(100)
,`event_date` date
,`venue_name` varchar(100)
,`customer_name` varchar(100)
,`menu_id` int(11)
,`menu_name` varchar(255)
,`price` decimal(10,2)
);

-- --------------------------------------------------------

--
-- Table structure for table `catering_menus`
--

CREATE TABLE `catering_menus` (
  `id` int(11) NOT NULL,
  `catering_id` int(11) NOT NULL,
  `menu_name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `meal_type` enum('Appetizer','Main Course','Side Dish','Dessert','Beverages','Salad') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `catering_menus`
--

INSERT INTO `catering_menus` (`id`, `catering_id`, `menu_name`, `description`, `price`, `image`, `meal_type`) VALUES
(3, 0, ' cv ', 'cd', 4.00, 'asskaybilly.jpg', 'Appetizer'),
(4, 0, 'n znxb', '3ef', 45.00, 'AGATGACHRIST.jpg', 'Main Course'),
(5, 0, 'Chocolate cake', 'basta', 300.00, 'IMG_20241021_122219.jpg', 'Dessert'),
(6, 0, 'hotdog', 'mapino humk-humok kag namit namit gid yah', 15.00, 'Messenger_creation_76E1593A-609B-4A4F-9B30-993CCABE58FE.jpeg', 'Side Dish'),
(7, 0, 'DRINKS', 'colacola', 25.00, 'Messenger_creation_FD3B1A21-5EFE-42C2-AC3C-6F0DA18C9BA7.jpeg', 'Beverages');

-- --------------------------------------------------------

--
-- Table structure for table `catering_users`
--

CREATE TABLE `catering_users` (
  `id` int(11) NOT NULL,
  `catering_id` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `catering_users`
--

INSERT INTO `catering_users` (`id`, `catering_id`, `username`, `password`, `email`, `created_at`) VALUES
(6, 3, 'cedcatering', '$2y$10$lJOHz16cpoQA4.fngzSMve9EzOF5W5EgAyizFcS2cXm2JftVy20T6', 'abelardeocedemarl07@gmail.com', '2025-11-18 07:44:29');

-- --------------------------------------------------------

--
-- Table structure for table `customer_inclusion_schedule`
--

CREATE TABLE `customer_inclusion_schedule` (
  `schedule_id` int(11) NOT NULL,
  `booking_id` int(11) NOT NULL,
  `inclusion_id` int(11) NOT NULL,
  `scheduled_date` date NOT NULL,
  `scheduled_time` time NOT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customer_inclusion_schedule`
--

INSERT INTO `customer_inclusion_schedule` (`schedule_id`, `booking_id`, `inclusion_id`, `scheduled_date`, `scheduled_time`, `notes`, `created_at`) VALUES
(13, 18, 2, '2027-02-01', '16:00:00', '', '2025-11-22 14:43:16');

-- --------------------------------------------------------

--
-- Table structure for table `events`
--

CREATE TABLE `events` (
  `event_id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `event_name` varchar(100) NOT NULL,
  `event_date` date NOT NULL,
  `event_time` time NOT NULL,
  `venue_id` int(11) DEFAULT NULL,
  `theme_id` int(11) DEFAULT NULL,
  `status` enum('pending','confirmed','completed','cancelled') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `guest_count` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `events`
--

INSERT INTO `events` (`event_id`, `customer_id`, `event_name`, `event_date`, `event_time`, `venue_id`, `theme_id`, `status`, `created_at`, `guest_count`) VALUES
(7, 25, 'birthday', '2025-11-13', '15:00:00', 3, 2, 'confirmed', '2025-11-13 01:12:26', 0),
(8, 25, 'hhvcj', '2025-11-13', '21:49:00', 4, 2, 'confirmed', '2025-11-13 01:49:43', 100),
(13, 25, 'HCHB H', '2025-11-15', '13:53:00', 9, 2, 'confirmed', '2025-11-14 17:51:37', 178),
(14, 25, 'BIrtday ng aking anak', '2025-11-26', '03:03:00', 10, 3, 'cancelled', '2025-11-14 18:04:14', 100),
(15, 25, 'meryl', '2025-12-04', '09:03:00', 11, 3, 'confirmed', '2025-11-15 13:03:51', 100),
(16, 25, 'KORUKOKOK', '2025-11-22', '13:22:00', 12, 2, 'confirmed', '2025-11-15 17:22:49', 20),
(18, 25, 'basta', '2025-11-13', '23:49:00', 11, 2, 'confirmed', '2025-11-15 18:01:38', 12),
(21, 25, 'BWESIT', '2025-11-13', '23:49:00', 14, 2, 'cancelled', '2025-11-15 18:31:30', 123),
(23, 25, 'NJB', '2025-11-28', '15:53:00', 17, 2, 'confirmed', '2025-11-15 19:53:21', 56),
(24, 25, 'basta', '2025-11-13', '23:03:00', 1, 2, 'confirmed', '2025-11-17 05:06:58', 67),
(25, 25, 'wedding ni jerccel', '2025-11-13', '11:49:00', 1, 2, 'cancelled', '2025-11-17 05:07:45', 12),
(26, 25, 'dwwwdd', '2027-11-12', '00:32:00', 19, 2, 'pending', '2025-11-22 11:46:34', 200),
(27, 25, 'dwwwdd', '2027-11-12', '00:32:00', 20, 2, 'pending', '2025-11-22 11:48:40', 200),
(28, 25, 'dwwwdd', '2027-11-12', '00:32:00', 21, 2, 'pending', '2025-11-22 12:02:51', 200),
(29, 25, 'burthdayyyyyyy', '2027-03-12', '00:31:00', 18, 2, 'pending', '2025-11-22 12:29:54', 100),
(30, 25, 'dwwwdd', '2027-11-12', '00:31:00', 22, 2, 'pending', '2025-11-22 12:31:19', 200),
(31, 25, 'burthdayyyyyyy', '2027-03-12', '00:31:00', 9, 2, 'pending', '2025-11-22 12:38:08', 100),
(32, 25, 'dwwwdd', '2027-11-12', '00:31:00', 23, 2, 'pending', '2025-11-22 12:40:38', 200),
(33, 25, 'dwwwdd', '2027-11-12', '00:31:00', 24, 2, 'pending', '2025-11-22 12:44:10', 200),
(34, 25, 'burthdayyyyyyy', '2027-03-09', '10:21:00', 15, 2, 'pending', '2025-11-22 12:51:36', 100);

-- --------------------------------------------------------

--
-- Table structure for table `event_catering`
--

CREATE TABLE `event_catering` (
  `id` int(11) NOT NULL,
  `event_id` int(11) NOT NULL,
  `catering_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `event_catering`
--

INSERT INTO `event_catering` (`id`, `event_id`, `catering_id`) VALUES
(14, 28, 10),
(15, 29, 10),
(16, 30, 10),
(17, 31, 10),
(18, 32, 10),
(19, 33, 10),
(20, 34, 10);

-- --------------------------------------------------------

--
-- Table structure for table `event_schedule`
--

CREATE TABLE `event_schedule` (
  `schedule_id` int(11) NOT NULL,
  `event_id` int(11) NOT NULL,
  `activity_name` varchar(150) NOT NULL,
  `start_time` datetime NOT NULL,
  `end_time` datetime NOT NULL,
  `assigned_staff` int(11) DEFAULT NULL,
  `notes` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `event_services`
--

CREATE TABLE `event_services` (
  `event_id` int(11) NOT NULL,
  `service_id` int(11) NOT NULL,
  `inclusion_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `event_services`
--

INSERT INTO `event_services` (`event_id`, `service_id`, `inclusion_id`) VALUES
(7, 4, NULL),
(7, 5, NULL),
(7, 6, NULL),
(7, 7, NULL),
(7, 9, NULL),
(8, 6, NULL),
(13, 5, NULL),
(13, 6, NULL),
(13, 9, NULL),
(14, 4, NULL),
(14, 7, NULL),
(15, 4, NULL),
(15, 5, NULL),
(16, 7, NULL),
(16, 9, NULL),
(18, 6, NULL),
(21, 6, NULL),
(23, 7, NULL),
(24, 6, NULL),
(25, 6, NULL),
(27, 12, 0),
(28, 12, 0),
(29, 12, 0),
(30, 5, 0),
(31, 12, 0),
(32, 12, 0),
(33, 4, 2),
(34, 4, 0),
(34, 5, 0),
(34, 6, 0),
(34, 7, 0),
(34, 9, 0),
(34, 12, 0);

-- --------------------------------------------------------

--
-- Table structure for table `menu_items`
--

CREATE TABLE `menu_items` (
  `item_id` int(11) NOT NULL,
  `catering_user_id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `category` varchar(100) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` enum('Available','Unavailable') NOT NULL DEFAULT 'Available'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `menu_items`
--

INSERT INTO `menu_items` (`item_id`, `catering_user_id`, `name`, `category`, `description`, `price`, `image`, `created_at`, `status`) VALUES
(10, 3, 'frape', 'Beverage', 'sdhsahdh', 200.00, '1763430882_Strawberries & Cream Frappuccino.jpeg,1763430882_Refreshing Strawberry Bliss Frappuccino Recipe - Hibord.jpeg,1763430882_Batidos de frutas frescas sobre un fondo oscuroBebidas no alcohólicas _ Foto Premium.jpeg', '2025-11-18 01:54:42', 'Available');

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `notification_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `related_type` varchar(50) DEFAULT NULL,
  `related_id` int(11) DEFAULT NULL,
  `link` varchar(255) DEFAULT NULL,
  `type` enum('booking','staff','payment','general') DEFAULT 'general',
  `is_read` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `catering_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL,
  `customer_name` varchar(255) DEFAULT NULL,
  `order_type` enum('Dine-in','Take-out','Delivery') DEFAULT 'Dine-in',
  `status` enum('Pending','Preparing','Ready','Completed','Cancelled') DEFAULT 'Pending',
  `total_amount` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `order_item_id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `item_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `payment_id` int(11) NOT NULL,
  `event_id` int(11) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` enum('pending','paid','refunded') DEFAULT 'pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `services`
--

CREATE TABLE `services` (
  `service_id` int(11) NOT NULL,
  `service_name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `rate` decimal(10,2) NOT NULL DEFAULT 0.00,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `assigned_staff_count` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `services`
--

INSERT INTO `services` (`service_id`, `service_name`, `description`, `rate`, `status`, `assigned_staff_count`) VALUES
(4, 'Photographer', 'Professional photography services', 2500.00, 'active', 3),
(5, 'Videographer', 'Event videography services', 3000.00, 'active', 5),
(6, 'Host', 'Event hosting and emceeing services', 4000.00, 'active', 5),
(7, 'DJ', 'DJ and music services for events. \r\n\r\n\r\nService rates are subject to change depending on the hours requested.', 1800.00, 'active', 5),
(9, 'Event Designer', 'Plans and executes the visual aspects of an event', 3500.00, 'active', 5),
(12, 'Clowns', 'I\'ll make you laugh, baby!', 1000.00, 'active', 3);

-- --------------------------------------------------------

--
-- Table structure for table `service_inclusions`
--

CREATE TABLE `service_inclusions` (
  `inclusion_id` int(11) NOT NULL,
  `service_id` int(11) NOT NULL,
  `inclusion_name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `service_inclusions`
--

INSERT INTO `service_inclusions` (`inclusion_id`, `service_id`, `inclusion_name`, `description`, `price`) VALUES
(2, 4, 'pictorial', 'hehehhe', 500.00);

-- --------------------------------------------------------

--
-- Table structure for table `staff`
--

CREATE TABLE `staff` (
  `staff_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `full_name` varchar(100) DEFAULT NULL,
  `specialization` varchar(100) DEFAULT NULL,
  `rate` decimal(10,2) DEFAULT NULL,
  `availability` enum('available','unavailable') DEFAULT 'available'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `staff_services`
--

CREATE TABLE `staff_services` (
  `staff_id` int(11) NOT NULL,
  `service_id` int(11) NOT NULL,
  `assigned_count` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `themes`
--

CREATE TABLE `themes` (
  `theme_id` int(11) NOT NULL,
  `theme_name` varchar(100) NOT NULL,
  `category` varchar(100) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `themes`
--

INSERT INTO `themes` (`theme_id`, `theme_name`, `category`, `description`, `price`) VALUES
(2, 'dasfdfgg', 'Wedding', 'asfghf', 600.00),
(3, 'hehe', 'Birthday', 'wlaa charchar', 600.00);

-- --------------------------------------------------------

--
-- Table structure for table `theme_images`
--

CREATE TABLE `theme_images` (
  `image_id` int(11) NOT NULL,
  `theme_id` int(11) NOT NULL,
  `image_path` varchar(255) NOT NULL,
  `uploaded_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `theme_images`
--

INSERT INTO `theme_images` (`image_id`, `theme_id`, `image_path`, `uploaded_at`) VALUES
(2, 2, '68d56e234f581_White Cream Wedding And Event Logo.png', '2025-09-25 16:30:27'),
(3, 2, '68d56e2383451_Eventlink Logo Design.png', '2025-09-25 16:30:27'),
(4, 2, '68d56e238cbec_Copy of thumbnails (3).png', '2025-09-25 16:30:27'),
(5, 2, '68d56e239e918_Copy of thumbnails (2).png', '2025-09-25 16:30:27'),
(6, 3, '68d68717de058_hd_68c1a9bc08047.png', '2025-09-26 12:29:11'),
(7, 3, '68d68717ec0f3_Copy of thumbnails (1).png', '2025-09-26 12:29:11'),
(8, 3, '68d68718045c9_7d487531a7888558cd40a9c5ac2fa593-removebg-preview.png', '2025-09-26 12:29:12'),
(9, 3, '68d687182bf52_d58901f98ccb274a6b4a2e3cb9681e6e-removebg-preview.png', '2025-09-26 12:29:12'),
(10, 3, '68d6871838611_f04057952497fac2d850b6579b010bdd-removebg-preview.png', '2025-09-26 12:29:12');

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `transaction_id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_method` varchar(50) DEFAULT NULL,
  `status` enum('Paid','Unpaid') DEFAULT 'Paid',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `middle_name` varchar(50) DEFAULT NULL,
  `last_name` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('customer','admin','staff') NOT NULL,
  `contact_number` varchar(20) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` enum('active','inactive') DEFAULT 'active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `first_name`, `middle_name`, `last_name`, `email`, `password`, `role`, `contact_number`, `created_at`, `status`) VALUES
(18, '', NULL, '', 'admin@gmail.com', '$2y$10$ju7hSFpSBhfj/mHb8a48Z.gC1QYIGvAzeoZyLXsx3YNkd7CJtdKxS', 'admin', '', '2025-10-05 02:21:43', 'active'),
(25, 'Katelin Ann', 'Lilam', 'Arana', 'cathlene@gmail.com', '$2y$10$OZ5GwyoTSn5GS7A7uekoy.FxbyX6W.TyyUuKIfqKzvF7TWsCfBWwu', 'customer', '09876543212', '2025-10-22 18:54:09', 'active'),
(26, 'Cathlene Ann', 'lilam', 'Arana', 'lilamcathlene@gmail.com', '$2y$10$HqQHgtX/pIbj544BZpXFz.W24FVzIdi1WLPYkSavJKoJYsxZ9Q78G', 'customer', '', '2025-10-22 19:06:42', 'active'),
(32, 'BEVERLY FAITH', 'PALENCIA', 'CARISMA', 'moonfaithv@gmail.com', '$2y$10$eXkA3AL9MpOmmUzvsxNaZOHAu.BimXw2.asD7NyzBr3uMjpIHgMSC', 'customer', '09565168089', '2025-11-25 03:05:27', 'active');

--
-- Triggers `users`
--
DELIMITER $$
CREATE TRIGGER `prevent_admin_delete` BEFORE DELETE ON `users` FOR EACH ROW BEGIN
  IF OLD.role = 'admin' THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Deletion blocked: admin accounts cannot be deleted.';
  END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `venues`
--

CREATE TABLE `venues` (
  `venue_id` int(11) NOT NULL,
  `venue_name` varchar(100) NOT NULL,
  `location` varchar(255) DEFAULT NULL,
  `capacity` int(11) DEFAULT NULL,
  `tables` int(11) DEFAULT 0,
  `chairs` int(11) DEFAULT 0,
  `others` varchar(255) DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `venues`
--

INSERT INTO `venues` (`venue_id`, `venue_name`, `location`, `capacity`, `tables`, `chairs`, `others`, `price`, `created_at`) VALUES
(1, 'kilid lang', NULL, NULL, 0, 0, NULL, 0.00, '2025-11-16 13:30:04'),
(2, 'sdsadsa', NULL, NULL, 0, 0, NULL, 0.00, '2025-11-16 13:30:04'),
(3, 'bisan diin', NULL, NULL, 0, 0, NULL, 0.00, '2025-11-16 13:30:04'),
(4, 'n hvv', NULL, NULL, 0, 0, NULL, 0.00, '2025-11-16 13:30:04'),
(5, 'lkcspih', NULL, NULL, 0, 0, NULL, 0.00, '2025-11-16 13:30:04'),
(6, 'nhb', NULL, NULL, 0, 0, NULL, 0.00, '2025-11-16 13:30:04'),
(7, 'CBCJ', NULL, NULL, 0, 0, NULL, 0.00, '2025-11-16 13:30:04'),
(8, 'X BJC', NULL, NULL, 0, 0, NULL, 0.00, '2025-11-16 13:30:04'),
(9, 'CSDC', NULL, NULL, 0, 0, NULL, 0.00, '2025-11-16 13:30:04'),
(10, 'Sa aking bahay.', NULL, NULL, 0, 0, NULL, 0.00, '2025-11-16 13:30:04'),
(11, 'gym', NULL, NULL, 0, 0, NULL, 0.00, '2025-11-16 13:30:04'),
(12, 'KURIMI', NULL, NULL, 0, 0, NULL, 0.00, '2025-11-16 13:30:04'),
(13, 'basta', NULL, NULL, 0, 0, NULL, 0.00, '2025-11-16 13:30:04'),
(14, 'DEPUTA', NULL, NULL, 0, 0, NULL, 0.00, '2025-11-16 13:30:04'),
(15, 'BWESIT', NULL, NULL, 0, 0, NULL, 0.00, '2025-11-16 13:30:04'),
(16, 'HANGAG', NULL, NULL, 0, 0, NULL, 0.00, '2025-11-16 13:30:04'),
(17, 'NJUB', NULL, NULL, 0, 0, NULL, 0.00, '2025-11-16 13:30:04'),
(18, 'lambunao public market', 'lambuao, iloilo city', 100, 50, 120, '', 5000.00, '2025-11-16 13:30:34'),
(19, 'lambunao, iloilo', 'corot-on lambunao', NULL, 0, 0, NULL, 0.00, '2025-11-22 19:46:34'),
(20, 'lambunao, iloilo', 'corot-on lambunao', NULL, 0, 0, NULL, 0.00, '2025-11-22 19:48:40'),
(21, 'lambunao, iloilo', 'corot-on lambunao', NULL, 0, 0, NULL, 0.00, '2025-11-22 20:02:51'),
(22, 'lambunao, iloilo', 'corot-on lambunao', NULL, 0, 0, NULL, 0.00, '2025-11-22 20:31:19'),
(23, 'lambunao, iloilo', 'corot-on lambunao', NULL, 0, 0, NULL, 0.00, '2025-11-22 20:40:38'),
(24, 'lambunao, iloilo', 'corot-on lambunao', NULL, 0, 0, NULL, 0.00, '2025-11-22 20:44:10'),
(25, 'lambunao, iloilo', 'corot-on lambunao', NULL, 0, 0, NULL, 0.00, '2025-11-22 20:50:07'),
(26, 'lambunao, iloilo', 'corot-on lambunao', NULL, 0, 0, NULL, 0.00, '2025-11-22 20:50:27');

-- --------------------------------------------------------

--
-- Table structure for table `venue_images`
--

CREATE TABLE `venue_images` (
  `id` int(11) NOT NULL,
  `venue_id` int(11) NOT NULL,
  `image_path` varchar(255) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `venue_images`
--

INSERT INTO `venue_images` (`id`, `venue_id`, `image_path`, `created_at`) VALUES
(1, 18, 'uploads/venues/1763271034_Lambunao-market-gym-to-get-upgrades2.jpg', '2025-11-16 14:43:54'),
(2, 20, 'uploads/venues/1764289401_IMG_20230223_121239_373.jpg', '2025-11-28 10:23:21'),
(3, 26, 'uploads/venues/1764289446_IMG_20230223_115204_294.jpg', '2025-11-28 10:24:06');

-- --------------------------------------------------------

--
-- Structure for view `booking_details`
--
DROP TABLE IF EXISTS `booking_details`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `booking_details`  AS SELECT `e`.`event_id` AS `event_id`, `e`.`customer_id` AS `user_id`, `e`.`event_name` AS `event_name`, `e`.`event_date` AS `event_date`, `e`.`event_time` AS `event_time`, `v`.`venue_name` AS `venue_name`, `t`.`theme_name` AS `theme_name`, `e`.`status` AS `status`, `s`.`service_name` AS `service_name`, `s`.`rate` AS `rate` FROM ((((`events` `e` left join `venues` `v` on(`e`.`venue_id` = `v`.`venue_id`)) left join `themes` `t` on(`e`.`theme_id` = `t`.`theme_id`)) left join `event_services` `es` on(`e`.`event_id` = `es`.`event_id`)) left join `services` `s` on(`es`.`service_id` = `s`.`service_id`)) ;

-- --------------------------------------------------------

--
-- Structure for view `catering_booking_details`
--
DROP TABLE IF EXISTS `catering_booking_details`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `catering_booking_details`  AS SELECT `bd`.`event_id` AS `event_id`, `bd`.`user_id` AS `user_id`, `bd`.`event_name` AS `event_name`, `bd`.`event_date` AS `event_date`, `bd`.`event_time` AS `event_time`, `bd`.`venue_name` AS `venue_name`, `bd`.`theme_name` AS `theme_name`, `bd`.`status` AS `status`, `bd`.`service_name` AS `service_name`, `bd`.`rate` AS `rate`, `ec`.`catering_id` AS `catering_id` FROM (`booking_details` `bd` join `event_catering` `ec` on(`bd`.`event_id` = `ec`.`event_id`)) ;

-- --------------------------------------------------------

--
-- Structure for view `catering_customer_menus`
--
DROP TABLE IF EXISTS `catering_customer_menus`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `catering_customer_menus`  AS SELECT `cbd`.`event_id` AS `event_id`, `cbd`.`user_id` AS `user_id`, `cbd`.`event_name` AS `event_name`, `cbd`.`event_date` AS `event_date`, `cbd`.`venue_name` AS `venue_name`, `u`.`email` AS `customer_name`, `cm`.`id` AS `menu_id`, `cm`.`menu_name` AS `menu_name`, `cm`.`price` AS `price` FROM ((`catering_booking_details` `cbd` join `users` `u` on(`cbd`.`user_id` = `u`.`user_id`)) join `catering_menus` `cm` on(`cm`.`catering_id` = `cbd`.`catering_id`)) WHERE `cm`.`catering_id` = `cbd`.`catering_id` ORDER BY `cbd`.`event_date` DESC ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin_notifications`
--
ALTER TABLE `admin_notifications`
  ADD PRIMARY KEY (`notification_id`);

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`booking_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `theme_id` (`theme_id`),
  ADD KEY `venue_id` (`venue_id`);

--
-- Indexes for table `booking_catering`
--
ALTER TABLE `booking_catering`
  ADD PRIMARY KEY (`booking_catering_id`),
  ADD KEY `booking_id` (`booking_id`),
  ADD KEY `menu_id` (`menu_id`);

--
-- Indexes for table `booking_orders`
--
ALTER TABLE `booking_orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `booking_id` (`booking_id`),
  ADD KEY `order_id` (`order_id`);

--
-- Indexes for table `booking_services`
--
ALTER TABLE `booking_services`
  ADD PRIMARY KEY (`booking_service_id`),
  ADD KEY `booking_id` (`booking_id`),
  ADD KEY `service_id` (`service_id`);

--
-- Indexes for table `catering`
--
ALTER TABLE `catering`
  ADD PRIMARY KEY (`catering_id`);

--
-- Indexes for table `catering_applications`
--
ALTER TABLE `catering_applications`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `catering_menus`
--
ALTER TABLE `catering_menus`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `catering_users`
--
ALTER TABLE `catering_users`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `customer_inclusion_schedule`
--
ALTER TABLE `customer_inclusion_schedule`
  ADD PRIMARY KEY (`schedule_id`),
  ADD KEY `booking_id` (`booking_id`),
  ADD KEY `inclusion_id` (`inclusion_id`);

--
-- Indexes for table `events`
--
ALTER TABLE `events`
  ADD PRIMARY KEY (`event_id`),
  ADD KEY `events_ibfk_1` (`customer_id`),
  ADD KEY `events_ibfk_2` (`venue_id`),
  ADD KEY `events_ibfk_3` (`theme_id`);

--
-- Indexes for table `event_catering`
--
ALTER TABLE `event_catering`
  ADD PRIMARY KEY (`id`),
  ADD KEY `event_id` (`event_id`),
  ADD KEY `catering_id` (`catering_id`);

--
-- Indexes for table `event_schedule`
--
ALTER TABLE `event_schedule`
  ADD PRIMARY KEY (`schedule_id`),
  ADD KEY `assigned_staff` (`assigned_staff`),
  ADD KEY `event_schedule_ibfk_1` (`event_id`);

--
-- Indexes for table `event_services`
--
ALTER TABLE `event_services`
  ADD PRIMARY KEY (`event_id`,`service_id`),
  ADD KEY `event_services_ibfk_2` (`service_id`);

--
-- Indexes for table `menu_items`
--
ALTER TABLE `menu_items`
  ADD PRIMARY KEY (`item_id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`notification_id`),
  ADD KEY `fk_notifications_user` (`user_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`order_item_id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `item_id` (`item_id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`payment_id`),
  ADD KEY `payments_ibfk_1` (`event_id`);

--
-- Indexes for table `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`service_id`);

--
-- Indexes for table `service_inclusions`
--
ALTER TABLE `service_inclusions`
  ADD PRIMARY KEY (`inclusion_id`),
  ADD KEY `service_id` (`service_id`);

--
-- Indexes for table `staff`
--
ALTER TABLE `staff`
  ADD PRIMARY KEY (`staff_id`);

--
-- Indexes for table `staff_services`
--
ALTER TABLE `staff_services`
  ADD PRIMARY KEY (`staff_id`,`service_id`),
  ADD KEY `fk_ss_service` (`service_id`);

--
-- Indexes for table `themes`
--
ALTER TABLE `themes`
  ADD PRIMARY KEY (`theme_id`);

--
-- Indexes for table `theme_images`
--
ALTER TABLE `theme_images`
  ADD PRIMARY KEY (`image_id`),
  ADD KEY `theme_images_ibfk_1` (`theme_id`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`transaction_id`),
  ADD KEY `order_id` (`order_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `unique_email` (`email`);

--
-- Indexes for table `venues`
--
ALTER TABLE `venues`
  ADD PRIMARY KEY (`venue_id`);

--
-- Indexes for table `venue_images`
--
ALTER TABLE `venue_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `venue_id` (`venue_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin_notifications`
--
ALTER TABLE `admin_notifications`
  MODIFY `notification_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `booking_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `booking_catering`
--
ALTER TABLE `booking_catering`
  MODIFY `booking_catering_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `booking_orders`
--
ALTER TABLE `booking_orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `booking_services`
--
ALTER TABLE `booking_services`
  MODIFY `booking_service_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `catering`
--
ALTER TABLE `catering`
  MODIFY `catering_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `catering_applications`
--
ALTER TABLE `catering_applications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `catering_menus`
--
ALTER TABLE `catering_menus`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `catering_users`
--
ALTER TABLE `catering_users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `customer_inclusion_schedule`
--
ALTER TABLE `customer_inclusion_schedule`
  MODIFY `schedule_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `events`
--
ALTER TABLE `events`
  MODIFY `event_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `event_catering`
--
ALTER TABLE `event_catering`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `event_schedule`
--
ALTER TABLE `event_schedule`
  MODIFY `schedule_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `menu_items`
--
ALTER TABLE `menu_items`
  MODIFY `item_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `notification_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `order_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `order_item_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `payment_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `services`
--
ALTER TABLE `services`
  MODIFY `service_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `service_inclusions`
--
ALTER TABLE `service_inclusions`
  MODIFY `inclusion_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `staff`
--
ALTER TABLE `staff`
  MODIFY `staff_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `themes`
--
ALTER TABLE `themes`
  MODIFY `theme_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `theme_images`
--
ALTER TABLE `theme_images`
  MODIFY `image_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `transaction_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `venues`
--
ALTER TABLE `venues`
  MODIFY `venue_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `venue_images`
--
ALTER TABLE `venue_images`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `bookings`
--
ALTER TABLE `bookings`
  ADD CONSTRAINT `bookings_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `bookings_ibfk_2` FOREIGN KEY (`theme_id`) REFERENCES `themes` (`theme_id`),
  ADD CONSTRAINT `bookings_ibfk_3` FOREIGN KEY (`venue_id`) REFERENCES `venues` (`venue_id`);

--
-- Constraints for table `booking_catering`
--
ALTER TABLE `booking_catering`
  ADD CONSTRAINT `booking_catering_ibfk_1` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`booking_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `booking_catering_ibfk_2` FOREIGN KEY (`menu_id`) REFERENCES `menu_items` (`item_id`);

--
-- Constraints for table `booking_orders`
--
ALTER TABLE `booking_orders`
  ADD CONSTRAINT `booking_orders_ibfk_1` FOREIGN KEY (`booking_id`) REFERENCES `events` (`event_id`),
  ADD CONSTRAINT `booking_orders_ibfk_2` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`);

--
-- Constraints for table `booking_services`
--
ALTER TABLE `booking_services`
  ADD CONSTRAINT `booking_services_ibfk_1` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`booking_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `booking_services_ibfk_2` FOREIGN KEY (`service_id`) REFERENCES `services` (`service_id`);

--
-- Constraints for table `customer_inclusion_schedule`
--
ALTER TABLE `customer_inclusion_schedule`
  ADD CONSTRAINT `customer_inclusion_schedule_ibfk_1` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`booking_id`),
  ADD CONSTRAINT `customer_inclusion_schedule_ibfk_2` FOREIGN KEY (`inclusion_id`) REFERENCES `service_inclusions` (`inclusion_id`);

--
-- Constraints for table `events`
--
ALTER TABLE `events`
  ADD CONSTRAINT `events_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `events_ibfk_2` FOREIGN KEY (`venue_id`) REFERENCES `venues` (`venue_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `events_ibfk_3` FOREIGN KEY (`theme_id`) REFERENCES `themes` (`theme_id`) ON UPDATE CASCADE;

--
-- Constraints for table `event_catering`
--
ALTER TABLE `event_catering`
  ADD CONSTRAINT `event_catering_ibfk_1` FOREIGN KEY (`event_id`) REFERENCES `events` (`event_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `event_catering_ibfk_2` FOREIGN KEY (`catering_id`) REFERENCES `menu_items` (`item_id`) ON DELETE CASCADE;

--
-- Constraints for table `event_schedule`
--
ALTER TABLE `event_schedule`
  ADD CONSTRAINT `event_schedule_ibfk_1` FOREIGN KEY (`event_id`) REFERENCES `events` (`event_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `event_services`
--
ALTER TABLE `event_services`
  ADD CONSTRAINT `event_services_ibfk_1` FOREIGN KEY (`event_id`) REFERENCES `events` (`event_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `event_services_ibfk_2` FOREIGN KEY (`service_id`) REFERENCES `services` (`service_id`) ON UPDATE CASCADE;

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `fk_notifications_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`item_id`) REFERENCES `menu_items` (`item_id`) ON DELETE CASCADE;

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`event_id`) REFERENCES `events` (`event_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `service_inclusions`
--
ALTER TABLE `service_inclusions`
  ADD CONSTRAINT `service_inclusions_ibfk_1` FOREIGN KEY (`service_id`) REFERENCES `services` (`service_id`);

--
-- Constraints for table `staff_services`
--
ALTER TABLE `staff_services`
  ADD CONSTRAINT `fk_ss_service` FOREIGN KEY (`service_id`) REFERENCES `services` (`service_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_ss_staff` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`staff_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `staff_services_ibfk_1` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`staff_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `staff_services_ibfk_2` FOREIGN KEY (`service_id`) REFERENCES `services` (`service_id`) ON DELETE CASCADE;

--
-- Constraints for table `theme_images`
--
ALTER TABLE `theme_images`
  ADD CONSTRAINT `theme_images_ibfk_1` FOREIGN KEY (`theme_id`) REFERENCES `themes` (`theme_id`) ON UPDATE CASCADE;

--
-- Constraints for table `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `transactions_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`) ON DELETE CASCADE;

--
-- Constraints for table `venue_images`
--
ALTER TABLE `venue_images`
  ADD CONSTRAINT `venue_images_ibfk_1` FOREIGN KEY (`venue_id`) REFERENCES `venues` (`venue_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
