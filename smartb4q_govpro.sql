-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Sep 10, 2025 at 10:30 AM
-- Server version: 5.7.23-23
-- PHP Version: 8.1.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `smartb4q_govpro`
--

-- --------------------------------------------------------

--
-- Table structure for table `addresses`
--

CREATE TABLE `addresses` (
  `id` int(10) UNSIGNED NOT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `address` text COLLATE utf8_unicode_ci,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `api_settings`
--

CREATE TABLE `api_settings` (
  `id` int(10) UNSIGNED NOT NULL,
  `key_name` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `key_value` text COLLATE utf8_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `api_settings`
--

INSERT INTO `api_settings` (`id`, `key_name`, `key_value`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'api', '1', '2021-11-20 07:03:58', '2021-11-20 07:03:58', NULL),
(2, 'anyone_register', '0', '2021-11-20 07:03:58', '2021-11-20 07:03:58', NULL),
(3, 'region_availability', 'region one, region two, region three', '2021-11-20 07:03:58', '2021-11-20 07:03:58', NULL),
(4, 'driver_review', '0', '2021-11-20 07:03:58', '2021-11-20 07:03:58', NULL),
(5, 'booking', '3', '2021-11-20 07:03:58', '2021-11-20 07:03:58', NULL),
(6, 'cancel', '2', '2021-11-20 07:03:58', '2021-11-20 07:03:58', NULL),
(7, 'max_trip', '1', '2021-11-20 07:03:58', '2021-11-20 07:03:58', NULL),
(8, 'api_key', '', '2021-11-20 07:03:58', '2021-11-20 07:03:58', NULL),
(9, 'db_url', '', '2021-11-20 07:03:58', '2021-11-20 07:03:58', NULL),
(10, 'db_secret', '', '2021-11-20 07:03:58', '2021-11-20 07:03:58', NULL),
(11, 'server_key', '', '2021-11-20 07:03:58', '2021-11-20 07:03:58', NULL),
(12, 'google_api', '0', '2021-11-20 07:03:58', '2021-11-20 07:03:58', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

CREATE TABLE `bookings` (
  `id` int(10) UNSIGNED NOT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `vehicle_id` int(11) DEFAULT NULL,
  `driver_id` int(11) DEFAULT NULL,
  `pickup` timestamp NULL DEFAULT NULL,
  `dropoff` timestamp NULL DEFAULT NULL,
  `duration` int(11) DEFAULT NULL,
  `pickup_addr` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `dest_addr` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `note` text COLLATE utf8_unicode_ci,
  `travellers` int(11) NOT NULL DEFAULT '1',
  `cancellation` int(11) NOT NULL DEFAULT '0',
  `status` int(11) NOT NULL DEFAULT '0',
  `payment` int(11) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `bookings`
--

INSERT INTO `bookings` (`id`, `customer_id`, `user_id`, `vehicle_id`, `driver_id`, `pickup`, `dropoff`, `duration`, `pickup_addr`, `dest_addr`, `note`, `travellers`, `cancellation`, `status`, `payment`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 4, 1, 1, 6, '2021-11-09 23:29:07', '2021-11-10 10:26:56', 2880, '368 Matilda Landing Apt. 901\nProhaskatown, SD 24803', '887 Sabina Parkway\nNorth Robbie, GA 83557-9858', 'sample note', 2, 0, 1, 1, '2021-11-20 07:03:41', '2021-11-20 07:03:51', NULL),
(2, 5, 1, 1, 7, '2021-10-26 07:53:04', '2021-10-27 10:42:16', 2880, '28114 Bernhard Springs\nMcDermottberg, GA 86108', '66878 Dora Mountains\nKenyastad, NY 63820', 'sample note', 3, 0, 0, 0, '2021-11-20 07:03:41', '2021-11-20 07:03:41', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `bookings_meta`
--

CREATE TABLE `bookings_meta` (
  `id` int(10) UNSIGNED NOT NULL,
  `booking_id` int(10) UNSIGNED NOT NULL,
  `type` varchar(255) COLLATE utf8_unicode_ci NOT NULL DEFAULT 'null',
  `key` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `value` text COLLATE utf8_unicode_ci,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `bookings_meta`
--

INSERT INTO `bookings_meta` (`id`, `booking_id`, `type`, `key`, `value`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'integer', 'tax_total', '500', NULL, '2021-11-20 07:03:51', '2021-11-20 07:03:51'),
(2, 1, 'integer', 'total_tax_percent', '0', NULL, '2021-11-20 07:03:51', '2021-11-20 07:03:51'),
(3, 1, 'integer', 'total_tax_charge_rs', '0', NULL, '2021-11-20 07:03:51', '2021-11-20 07:03:51'),
(4, 1, 'string', 'ride_status', 'Completed', NULL, '2021-11-20 07:03:52', '2021-11-20 07:03:52'),
(5, 1, 'string', 'journey_date', '10-11-2021', NULL, '2021-11-20 07:03:52', '2021-11-20 07:03:52'),
(6, 1, 'string', 'journey_time', '04:59:07', NULL, '2021-11-20 07:03:52', '2021-11-20 07:03:52'),
(7, 1, 'integer', 'customerid', '4', NULL, '2021-11-20 07:03:52', '2021-11-20 07:03:52'),
(8, 1, 'integer', 'vehicleid', '1', NULL, '2021-11-20 07:03:52', '2021-11-20 07:03:52'),
(9, 1, 'integer', 'day', '1', NULL, '2021-11-20 07:03:52', '2021-11-20 07:03:52'),
(10, 1, 'integer', 'mileage', '10', NULL, '2021-11-20 07:03:52', '2021-11-20 07:03:52'),
(11, 1, 'integer', 'waiting_time', '0', NULL, '2021-11-20 07:03:52', '2021-11-20 07:03:52'),
(12, 1, 'string', 'date', '2021-11-20', NULL, '2021-11-20 07:03:52', '2021-11-20 07:03:52'),
(13, 1, 'integer', 'total', '500', NULL, '2021-11-20 07:03:52', '2021-11-20 07:03:52'),
(14, 1, 'integer', 'receipt', '1', NULL, '2021-11-20 07:03:52', '2021-11-20 07:03:52'),
(15, 2, 'string', 'ride_status', 'Upcoming', NULL, '2021-11-20 07:03:52', '2021-11-20 07:03:52'),
(16, 2, 'string', 'journey_date', '26-10-2021', NULL, '2021-11-20 07:03:52', '2021-11-20 07:03:52'),
(17, 2, 'string', 'journey_time', '13:23:04', NULL, '2021-11-20 07:03:52', '2021-11-20 07:03:52');

-- --------------------------------------------------------

--
-- Table structure for table `booking_income`
--

CREATE TABLE `booking_income` (
  `id` int(10) UNSIGNED NOT NULL,
  `booking_id` int(11) DEFAULT NULL,
  `income_id` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `booking_income`
--

INSERT INTO `booking_income` (`id`, `booking_id`, `income_id`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 3, '2021-11-20 07:03:51', '2021-11-20 07:03:51', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `booking_payments`
--

CREATE TABLE `booking_payments` (
  `id` int(10) UNSIGNED NOT NULL,
  `booking_id` int(11) DEFAULT NULL,
  `method` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `transaction_id` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `amount` double NOT NULL,
  `payment_status` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `payment_details` text COLLATE utf8_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `booking_quotation`
--

CREATE TABLE `booking_quotation` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `vehicle_id` int(11) DEFAULT NULL,
  `driver_id` int(11) DEFAULT NULL,
  `pickup` timestamp NULL DEFAULT NULL,
  `dropoff` timestamp NULL DEFAULT NULL,
  `pickup_addr` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `dest_addr` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `note` text COLLATE utf8_unicode_ci,
  `travellers` int(11) NOT NULL DEFAULT '1',
  `status` int(11) NOT NULL DEFAULT '0',
  `payment` int(11) NOT NULL DEFAULT '0',
  `day` int(11) DEFAULT NULL,
  `mileage` double DEFAULT NULL,
  `waiting_time` int(11) DEFAULT NULL,
  `total` double DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `tax_total` double(10,2) DEFAULT NULL,
  `total_tax_percent` double(10,2) DEFAULT NULL,
  `total_tax_charge_rs` double(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `chat_settings`
--

CREATE TABLE `chat_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `value` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `chat_settings`
--

INSERT INTO `chat_settings` (`id`, `name`, `value`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'pusher_app_id', '', '2022-01-23 23:35:30', '2022-01-24 00:02:32', NULL),
(2, 'pusher_app_key', '', '2022-01-23 23:35:30', '2022-01-24 00:02:32', NULL),
(3, 'pusher_app_secret', '', '2022-01-23 23:35:30', '2022-01-24 00:02:32', NULL),
(4, 'pusher_app_cluster', '', '2022-01-23 23:35:30', '2022-01-24 00:02:32', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `company_services`
--

CREATE TABLE `company_services` (
  `id` int(10) UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `image` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8_unicode_ci,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `company_services`
--

INSERT INTO `company_services` (`id`, `title`, `image`, `description`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 'Best price guranteed', 'fleet-bestprice.png', 'Lorem ipsum dolor sit amet, consectetur adipisicing elit.Neque at, nobis repudiandae dolores.', NULL, '2021-11-20 07:03:45', '2021-11-20 07:03:45'),
(2, '24/7 Customer care', 'fleet-care.png', 'Lorem ipsum dolor sit amet, consectetur adipisicing elit.Neque at, nobis repudiandae dolores.', NULL, '2021-11-20 07:03:45', '2021-11-20 07:03:45'),
(3, 'Home pickups', 'fleet-homepickup.png', 'Lorem ipsum dolor sit amet, consectetur adipisicing elit.Neque at, nobis repudiandae dolores.', NULL, '2021-11-20 07:03:45', '2021-11-20 07:03:45'),
(4, 'Easy Bookings', 'fleet-easybooking.png', 'Lorem ipsum dolor sit amet, consectetur adipisicing elit.Neque at, nobis repudiandae dolores.', NULL, '2021-11-20 07:03:45', '2021-11-20 07:03:45');

-- --------------------------------------------------------

--
-- Table structure for table `driver_logs`
--

CREATE TABLE `driver_logs` (
  `id` int(10) UNSIGNED NOT NULL,
  `vehicle_id` int(11) NOT NULL,
  `driver_id` int(11) NOT NULL,
  `date` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `driver_logs`
--

INSERT INTO `driver_logs` (`id`, `vehicle_id`, `driver_id`, `date`, `created_at`, `updated_at`) VALUES
(1, 1, 6, '2021-11-20 07:03:53', '2021-11-20 07:03:53', '2021-11-20 07:03:53'),
(2, 2, 8, '2021-11-22 23:02:01', '2021-11-22 23:02:01', '2021-11-22 23:02:01');

-- --------------------------------------------------------

--
-- Table structure for table `driver_payments`
--

CREATE TABLE `driver_payments` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `driver_id` int(11) NOT NULL,
  `amount` double(10,2) NOT NULL DEFAULT '0.00',
  `notes` text COLLATE utf8_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `driver_vehicle`
--

CREATE TABLE `driver_vehicle` (
  `id` int(10) UNSIGNED NOT NULL,
  `vehicle_id` int(11) DEFAULT NULL,
  `driver_id` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `email_content`
--

CREATE TABLE `email_content` (
  `id` int(10) UNSIGNED NOT NULL,
  `key` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `value` text COLLATE utf8_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `email_content`
--

INSERT INTO `email_content` (`id`, `key`, `value`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'insurance', 'vehicle insurance email content', '2021-11-20 07:04:07', '2021-11-20 07:04:07', NULL),
(2, 'vehicle_licence', 'vehicle licence email content', '2021-11-20 07:04:07', '2021-11-20 07:04:07', NULL),
(3, 'driving_licence', 'driving licence email content', '2021-11-20 07:04:07', '2021-11-20 07:04:07', NULL),
(4, 'registration', 'vehicle registration email content', '2021-11-20 07:04:07', '2021-11-20 07:04:07', NULL),
(5, 'service_reminder', 'service reminder email content', '2021-11-20 07:04:07', '2021-11-20 07:04:07', NULL),
(6, 'users', '', '2021-11-20 07:04:07', '2021-11-20 07:04:07', NULL),
(7, 'options', '', '2021-11-20 07:04:07', '2021-11-20 07:04:07', NULL),
(8, 'email', '0', '2021-11-20 07:04:07', '2021-11-20 07:04:07', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `expense`
--

CREATE TABLE `expense` (
  `id` int(10) UNSIGNED NOT NULL,
  `vehicle_id` int(11) DEFAULT NULL,
  `exp_id` int(11) DEFAULT NULL,
  `type` varchar(10) COLLATE utf8_unicode_ci NOT NULL DEFAULT 'e',
  `amount` double(10,2) NOT NULL DEFAULT '0.00',
  `driver_amount` double(10,2) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `expense_type` int(11) DEFAULT NULL,
  `comment` text COLLATE utf8_unicode_ci,
  `date` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `vendor_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `expense`
--

INSERT INTO `expense` (`id`, `vehicle_id`, `exp_id`, `type`, `amount`, `driver_amount`, `user_id`, `expense_type`, `comment`, `date`, `created_at`, `updated_at`, `deleted_at`, `vendor_id`) VALUES
(1, 1, NULL, 'e', 1763.00, 0.00, 2, 1, 'Sample Comment', '2021-11-19', '2021-11-20 07:03:50', '2025-04-23 04:55:22', '2025-04-23 04:55:22', NULL),
(2, 2, NULL, 'e', 1312.00, 0.00, 3, 4, 'Sample Comment', '2021-11-15', '2021-11-20 07:03:51', '2025-04-23 04:55:17', '2025-04-23 04:55:17', NULL),
(3, 1, 1, 'e', 500.00, 0.00, 2, 8, 'Sample Comment', '2021-11-18', '2021-11-20 07:03:53', '2025-04-23 04:55:22', '2025-04-23 04:55:22', NULL),
(4, 1, 2, 'e', 500.00, 0.00, 2, 8, 'Sample Comment', '2021-11-30', '2021-11-20 07:03:53', '2025-04-23 04:55:22', '2025-04-23 04:55:22', NULL),
(5, 1, 3, 'e', 4.00, NULL, 2, 8, 'Road Construction and Maintenance\r\nProject Name:Pradhan Mantri Gram Sadak Yojana (PMGSY)\r\nDetails:The construction of new rural roads and the repair of existing roads are being carried out to improve connectivity. Gravel roads are being paved, potholes are being filled, and culverts are being built for better transportation.', '2025-04-29', '2025-04-29 02:42:51', '2025-04-30 03:56:20', '2025-04-30 03:56:20', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `expense_cat`
--

CREATE TABLE `expense_cat` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(100) COLLATE utf8_unicode_ci DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `type` varchar(5) COLLATE utf8_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `expense_cat`
--

INSERT INTO `expense_cat` (`id`, `name`, `user_id`, `type`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Insurance', 1, 'd', '2021-11-20 07:03:54', '2021-11-20 07:03:54', NULL),
(2, 'Patente', 1, 'd', '2021-11-20 07:03:54', '2021-11-20 07:03:54', NULL),
(3, 'Mechanics', 1, 'd', '2021-11-20 07:03:55', '2021-11-20 07:03:55', NULL),
(4, 'Car wash', 1, 'd', '2021-11-20 07:03:55', '2021-11-20 07:03:55', NULL),
(5, 'Vignette', 1, 'd', '2021-11-20 07:03:55', '2021-11-20 07:03:55', NULL),
(6, 'Maintenance', 1, 'd', '2021-11-20 07:03:55', '2021-11-20 07:03:55', NULL),
(7, 'Parking', 1, 'd', '2021-11-20 07:03:55', '2021-11-20 07:03:55', NULL),
(8, 'Fuel', 1, 'd', '2021-11-20 07:03:55', '2021-11-20 07:03:55', NULL),
(9, 'Car Services', 1, 'd', '2021-11-20 07:03:55', '2021-11-20 07:03:55', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `fare_settings`
--

CREATE TABLE `fare_settings` (
  `id` int(10) UNSIGNED NOT NULL,
  `key_name` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `key_value` text COLLATE utf8_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `type_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `fare_settings`
--

INSERT INTO `fare_settings` (`id`, `key_name`, `key_value`, `created_at`, `updated_at`, `deleted_at`, `type_id`) VALUES
(1, 'hatchback_base_fare', '500', '2021-11-20 07:03:59', '2021-11-20 07:03:59', NULL, 1),
(2, 'hatchback_base_km', '10', '2021-11-20 07:03:59', '2021-11-20 07:03:59', NULL, 1),
(3, 'hatchback_base_time', '2', '2021-11-20 07:03:59', '2021-11-20 07:03:59', NULL, 1),
(4, 'hatchback_std_fare', '20', '2021-11-20 07:03:59', '2021-11-20 07:03:59', NULL, 1),
(5, 'hatchback_weekend_base_fare', '500', '2021-11-20 07:03:59', '2021-11-20 07:03:59', NULL, 1),
(6, 'hatchback_weekend_base_km', '10', '2021-11-20 07:03:59', '2021-11-20 07:03:59', NULL, 1),
(7, 'hatchback_weekend_wait_time', '2', '2021-11-20 07:03:59', '2021-11-20 07:03:59', NULL, 1),
(8, 'hatchback_weekend_std_fare', '20', '2021-11-20 07:04:00', '2021-11-20 07:04:00', NULL, 1),
(9, 'hatchback_night_base_fare', '500', '2021-11-20 07:04:00', '2021-11-20 07:04:00', NULL, 1),
(10, 'hatchback_night_base_km', '10', '2021-11-20 07:04:00', '2021-11-20 07:04:00', NULL, 1),
(11, 'hatchback_night_wait_time', '2', '2021-11-20 07:04:00', '2021-11-20 07:04:00', NULL, 1),
(12, 'hatchback_night_std_fare', '20', '2021-11-20 07:04:00', '2021-11-20 07:04:00', NULL, 1),
(13, 'sedan_base_fare', '500', '2021-11-20 07:04:00', '2021-11-20 07:04:00', NULL, 2),
(14, 'sedan_base_km', '10', '2021-11-20 07:04:00', '2021-11-20 07:04:00', NULL, 2),
(15, 'sedan_base_time', '2', '2021-11-20 07:04:00', '2021-11-20 07:04:00', NULL, 2),
(16, 'sedan_std_fare', '20', '2021-11-20 07:04:01', '2021-11-20 07:04:01', NULL, 2),
(17, 'sedan_weekend_base_fare', '500', '2021-11-20 07:04:01', '2021-11-20 07:04:01', NULL, 2),
(18, 'sedan_weekend_base_km', '10', '2021-11-20 07:04:01', '2021-11-20 07:04:01', NULL, 2),
(19, 'sedan_weekend_wait_time', '2', '2021-11-20 07:04:01', '2021-11-20 07:04:01', NULL, 2),
(20, 'sedan_weekend_std_fare', '20', '2021-11-20 07:04:01', '2021-11-20 07:04:01', NULL, 2),
(21, 'sedan_night_base_fare', '500', '2021-11-20 07:04:01', '2021-11-20 07:04:01', NULL, 2),
(22, 'sedan_night_base_km', '10', '2021-11-20 07:04:01', '2021-11-20 07:04:01', NULL, 2),
(23, 'sedan_night_wait_time', '2', '2021-11-20 07:04:01', '2021-11-20 07:04:01', NULL, 2),
(24, 'sedan_night_std_fare', '20', '2021-11-20 07:04:02', '2021-11-20 07:04:02', NULL, 2),
(25, 'minivan_base_fare', '500', '2021-11-20 07:04:02', '2021-11-20 07:04:02', NULL, 3),
(26, 'minivan_base_km', '10', '2021-11-20 07:04:02', '2021-11-20 07:04:02', NULL, 3),
(27, 'minivan_base_time', '2', '2021-11-20 07:04:02', '2021-11-20 07:04:02', NULL, 3),
(28, 'minivan_std_fare', '20', '2021-11-20 07:04:02', '2021-11-20 07:04:02', NULL, 3),
(29, 'minivan_weekend_base_fare', '500', '2021-11-20 07:04:03', '2021-11-20 07:04:03', NULL, 3),
(30, 'minivan_weekend_base_km', '10', '2021-11-20 07:04:03', '2021-11-20 07:04:03', NULL, 3),
(31, 'minivan_weekend_wait_time', '2', '2021-11-20 07:04:03', '2021-11-20 07:04:03', NULL, 3),
(32, 'minivan_weekend_std_fare', '20', '2021-11-20 07:04:03', '2021-11-20 07:04:03', NULL, 3),
(33, 'minivan_night_base_fare', '500', '2021-11-20 07:04:03', '2021-11-20 07:04:03', NULL, 3),
(34, 'minivan_night_base_km', '10', '2021-11-20 07:04:03', '2021-11-20 07:04:03', NULL, 3),
(35, 'minivan_night_wait_time', '2', '2021-11-20 07:04:03', '2021-11-20 07:04:03', NULL, 3),
(36, 'minivan_night_std_fare', '20', '2021-11-20 07:04:03', '2021-11-20 07:04:03', NULL, 3),
(37, 'saloon_base_fare', '500', '2021-11-20 07:04:03', '2021-11-20 07:04:03', NULL, 4),
(38, 'saloon_base_km', '10', '2021-11-20 07:04:03', '2021-11-20 07:04:03', NULL, 4),
(39, 'saloon_base_time', '2', '2021-11-20 07:04:04', '2021-11-20 07:04:04', NULL, 4),
(40, 'saloon_std_fare', '20', '2021-11-20 07:04:04', '2021-11-20 07:04:04', NULL, 4),
(41, 'saloon_weekend_base_fare', '500', '2021-11-20 07:04:04', '2021-11-20 07:04:04', NULL, 4),
(42, 'saloon_weekend_base_km', '10', '2021-11-20 07:04:04', '2021-11-20 07:04:04', NULL, 4),
(43, 'saloon_weekend_wait_time', '2', '2021-11-20 07:04:04', '2021-11-20 07:04:04', NULL, 4),
(44, 'saloon_weekend_std_fare', '20', '2021-11-20 07:04:04', '2021-11-20 07:04:04', NULL, 4),
(45, 'saloon_night_base_fare', '500', '2021-11-20 07:04:04', '2021-11-20 07:04:04', NULL, 4),
(46, 'saloon_night_base_km', '10', '2021-11-20 07:04:04', '2021-11-20 07:04:04', NULL, 4),
(47, 'saloon_night_wait_time', '2', '2021-11-20 07:04:04', '2021-11-20 07:04:04', NULL, 4),
(48, 'saloon_night_std_fare', '20', '2021-11-20 07:04:04', '2021-11-20 07:04:04', NULL, 4),
(49, 'suv_base_fare', '500', '2021-11-20 07:04:04', '2021-11-20 07:04:04', NULL, 5),
(50, 'suv_base_km', '10', '2021-11-20 07:04:04', '2021-11-20 07:04:04', NULL, 5),
(51, 'suv_base_time', '2', '2021-11-20 07:04:04', '2021-11-20 07:04:04', NULL, 5),
(52, 'suv_std_fare', '20', '2021-11-20 07:04:04', '2021-11-20 07:04:04', NULL, 5),
(53, 'suv_weekend_base_fare', '500', '2021-11-20 07:04:04', '2021-11-20 07:04:04', NULL, 5),
(54, 'suv_weekend_base_km', '10', '2021-11-20 07:04:05', '2021-11-20 07:04:05', NULL, 5),
(55, 'suv_weekend_wait_time', '2', '2021-11-20 07:04:05', '2021-11-20 07:04:05', NULL, 5),
(56, 'suv_weekend_std_fare', '20', '2021-11-20 07:04:05', '2021-11-20 07:04:05', NULL, 5),
(57, 'suv_night_base_fare', '500', '2021-11-20 07:04:05', '2021-11-20 07:04:05', NULL, 5),
(58, 'suv_night_base_km', '10', '2021-11-20 07:04:05', '2021-11-20 07:04:05', NULL, 5),
(59, 'suv_night_wait_time', '2', '2021-11-20 07:04:05', '2021-11-20 07:04:05', NULL, 5),
(60, 'suv_night_std_fare', '20', '2021-11-20 07:04:05', '2021-11-20 07:04:05', NULL, 5),
(61, 'bus_base_fare', '500', '2021-11-20 07:04:05', '2021-11-20 07:04:05', NULL, 6),
(62, 'bus_base_km', '10', '2021-11-20 07:04:05', '2021-11-20 07:04:05', NULL, 6),
(63, 'bus_base_time', '2', '2021-11-20 07:04:05', '2021-11-20 07:04:05', NULL, 6),
(64, 'bus_std_fare', '20', '2021-11-20 07:04:05', '2021-11-20 07:04:05', NULL, 6),
(65, 'bus_weekend_base_fare', '500', '2021-11-20 07:04:05', '2021-11-20 07:04:05', NULL, 6),
(66, 'bus_weekend_base_km', '10', '2021-11-20 07:04:05', '2021-11-20 07:04:05', NULL, 6),
(67, 'bus_weekend_wait_time', '2', '2021-11-20 07:04:05', '2021-11-20 07:04:05', NULL, 6),
(68, 'bus_weekend_std_fare', '20', '2021-11-20 07:04:05', '2021-11-20 07:04:05', NULL, 6),
(69, 'bus_night_base_fare', '500', '2021-11-20 07:04:05', '2021-11-20 07:04:05', NULL, 6),
(70, 'bus_night_base_km', '10', '2021-11-20 07:04:05', '2021-11-20 07:04:05', NULL, 6),
(71, 'bus_night_wait_time', '2', '2021-11-20 07:04:05', '2021-11-20 07:04:05', NULL, 6),
(72, 'bus_night_std_fare', '20', '2021-11-20 07:04:05', '2021-11-20 07:04:05', NULL, 6),
(73, 'truck_base_fare', '500', '2021-11-20 07:04:06', '2021-11-20 07:04:06', NULL, 7),
(74, 'truck_base_km', '10', '2021-11-20 07:04:06', '2021-11-20 07:04:06', NULL, 7),
(75, 'truck_base_time', '2', '2021-11-20 07:04:06', '2021-11-20 07:04:06', NULL, 7),
(76, 'truck_std_fare', '20', '2021-11-20 07:04:06', '2021-11-20 07:04:06', NULL, 7),
(77, 'truck_weekend_base_fare', '500', '2021-11-20 07:04:06', '2021-11-20 07:04:06', NULL, 7),
(78, 'truck_weekend_base_km', '10', '2021-11-20 07:04:06', '2021-11-20 07:04:06', NULL, 7),
(79, 'truck_weekend_wait_time', '2', '2021-11-20 07:04:06', '2021-11-20 07:04:06', NULL, 7),
(80, 'truck_weekend_std_fare', '20', '2021-11-20 07:04:06', '2021-11-20 07:04:06', NULL, 7),
(81, 'truck_night_base_fare', '500', '2021-11-20 07:04:06', '2021-11-20 07:04:06', NULL, 7),
(82, 'truck_night_base_km', '10', '2021-11-20 07:04:06', '2021-11-20 07:04:06', NULL, 7),
(83, 'truck_night_wait_time', '2', '2021-11-20 07:04:06', '2021-11-20 07:04:06', NULL, 7),
(84, 'truck_night_std_fare', '20', '2021-11-20 07:04:06', '2021-11-20 07:04:06', NULL, 7),
(85, 'ace/dost/pickup(1.5ton)_base_fare', '500', '2025-04-23 04:51:48', '2025-04-23 04:51:48', NULL, 8),
(86, 'ace/dost/pickup(1.5ton)_base_km', '10', '2025-04-23 04:51:48', '2025-04-23 04:51:48', NULL, 8),
(87, 'ace/dost/pickup(1.5ton)_base_time', '2', '2025-04-23 04:51:48', '2025-04-23 04:51:48', NULL, 8),
(88, 'ace/dost/pickup(1.5ton)_std_fare', '20', '2025-04-23 04:51:48', '2025-04-23 04:51:48', NULL, 8),
(89, 'ace/dost/pickup(1.5ton)_weekend_base_fare', '500', '2025-04-23 04:51:48', '2025-04-23 04:51:48', NULL, 8),
(90, 'ace/dost/pickup(1.5ton)_weekend_base_km', '10', '2025-04-23 04:51:48', '2025-04-23 04:51:48', NULL, 8),
(91, 'ace/dost/pickup(1.5ton)_weekend_wait_time', '2', '2025-04-23 04:51:48', '2025-04-23 04:51:48', NULL, 8),
(92, 'ace/dost/pickup(1.5ton)_weekend_std_fare', '20', '2025-04-23 04:51:48', '2025-04-23 04:51:48', NULL, 8),
(93, 'ace/dost/pickup(1.5ton)_night_base_fare', '500', '2025-04-23 04:51:48', '2025-04-23 04:51:48', NULL, 8),
(94, 'ace/dost/pickup(1.5ton)_night_base_km', '10', '2025-04-23 04:51:48', '2025-04-23 04:51:48', NULL, 8),
(95, 'ace/dost/pickup(1.5ton)_night_wait_time', '2', '2025-04-23 04:51:48', '2025-04-23 04:51:48', NULL, 8),
(96, 'ace/dost/pickup(1.5ton)_night_std_fare', '20', '2025-04-23 04:51:48', '2025-04-23 04:51:48', NULL, 8),
(97, 'eicher14ft(3.5ton)_base_fare', '500', '2025-04-23 04:52:34', '2025-04-23 04:52:34', NULL, 9),
(98, 'eicher14ft(3.5ton)_base_km', '10', '2025-04-23 04:52:34', '2025-04-23 04:52:34', NULL, 9),
(99, 'eicher14ft(3.5ton)_base_time', '2', '2025-04-23 04:52:34', '2025-04-23 04:52:34', NULL, 9),
(100, 'eicher14ft(3.5ton)_std_fare', '20', '2025-04-23 04:52:34', '2025-04-23 04:52:34', NULL, 9),
(101, 'eicher14ft(3.5ton)_weekend_base_fare', '500', '2025-04-23 04:52:34', '2025-04-23 04:52:34', NULL, 9),
(102, 'eicher14ft(3.5ton)_weekend_base_km', '10', '2025-04-23 04:52:34', '2025-04-23 04:52:34', NULL, 9),
(103, 'eicher14ft(3.5ton)_weekend_wait_time', '2', '2025-04-23 04:52:34', '2025-04-23 04:52:34', NULL, 9),
(104, 'eicher14ft(3.5ton)_weekend_std_fare', '20', '2025-04-23 04:52:34', '2025-04-23 04:52:34', NULL, 9),
(105, 'eicher14ft(3.5ton)_night_base_fare', '500', '2025-04-23 04:52:34', '2025-04-23 04:52:34', NULL, 9),
(106, 'eicher14ft(3.5ton)_night_base_km', '10', '2025-04-23 04:52:34', '2025-04-23 04:52:34', NULL, 9),
(107, 'eicher14ft(3.5ton)_night_wait_time', '2', '2025-04-23 04:52:34', '2025-04-23 04:52:34', NULL, 9),
(108, 'eicher14ft(3.5ton)_night_std_fare', '20', '2025-04-23 04:52:34', '2025-04-23 04:52:34', NULL, 9),
(109, 'eicher17ft(5ton)_base_fare', '500', '2025-04-23 04:53:20', '2025-04-23 04:53:20', NULL, 10),
(110, 'eicher17ft(5ton)_base_km', '10', '2025-04-23 04:53:20', '2025-04-23 04:53:20', NULL, 10),
(111, 'eicher17ft(5ton)_base_time', '2', '2025-04-23 04:53:20', '2025-04-23 04:53:20', NULL, 10),
(112, 'eicher17ft(5ton)_std_fare', '20', '2025-04-23 04:53:20', '2025-04-23 04:53:20', NULL, 10),
(113, 'eicher17ft(5ton)_weekend_base_fare', '500', '2025-04-23 04:53:20', '2025-04-23 04:53:20', NULL, 10),
(114, 'eicher17ft(5ton)_weekend_base_km', '10', '2025-04-23 04:53:20', '2025-04-23 04:53:20', NULL, 10),
(115, 'eicher17ft(5ton)_weekend_wait_time', '2', '2025-04-23 04:53:20', '2025-04-23 04:53:20', NULL, 10),
(116, 'eicher17ft(5ton)_weekend_std_fare', '20', '2025-04-23 04:53:20', '2025-04-23 04:53:20', NULL, 10),
(117, 'eicher17ft(5ton)_night_base_fare', '500', '2025-04-23 04:53:20', '2025-04-23 04:53:20', NULL, 10),
(118, 'eicher17ft(5ton)_night_base_km', '10', '2025-04-23 04:53:20', '2025-04-23 04:53:20', NULL, 10),
(119, 'eicher17ft(5ton)_night_wait_time', '2', '2025-04-23 04:53:20', '2025-04-23 04:53:20', NULL, 10),
(120, 'eicher17ft(5ton)_night_std_fare', '20', '2025-04-23 04:53:20', '2025-04-23 04:53:20', NULL, 10),
(121, '20ftcontainer(6.5ton)_base_fare', '500', '2025-04-23 04:54:10', '2025-04-23 04:54:10', NULL, 11),
(122, '20ftcontainer(6.5ton)_base_km', '10', '2025-04-23 04:54:10', '2025-04-23 04:54:10', NULL, 11),
(123, '20ftcontainer(6.5ton)_base_time', '2', '2025-04-23 04:54:10', '2025-04-23 04:54:10', NULL, 11),
(124, '20ftcontainer(6.5ton)_std_fare', '20', '2025-04-23 04:54:10', '2025-04-23 04:54:10', NULL, 11),
(125, '20ftcontainer(6.5ton)_weekend_base_fare', '500', '2025-04-23 04:54:10', '2025-04-23 04:54:10', NULL, 11),
(126, '20ftcontainer(6.5ton)_weekend_base_km', '10', '2025-04-23 04:54:10', '2025-04-23 04:54:10', NULL, 11),
(127, '20ftcontainer(6.5ton)_weekend_wait_time', '2', '2025-04-23 04:54:10', '2025-04-23 04:54:10', NULL, 11),
(128, '20ftcontainer(6.5ton)_weekend_std_fare', '20', '2025-04-23 04:54:10', '2025-04-23 04:54:10', NULL, 11),
(129, '20ftcontainer(6.5ton)_night_base_fare', '500', '2025-04-23 04:54:10', '2025-04-23 04:54:10', NULL, 11),
(130, '20ftcontainer(6.5ton)_night_base_km', '10', '2025-04-23 04:54:10', '2025-04-23 04:54:10', NULL, 11),
(131, '20ftcontainer(6.5ton)_night_wait_time', '2', '2025-04-23 04:54:10', '2025-04-23 04:54:10', NULL, 11),
(132, '20ftcontainer(6.5ton)_night_std_fare', '20', '2025-04-23 04:54:10', '2025-04-23 04:54:10', NULL, 11);

-- --------------------------------------------------------

--
-- Table structure for table `frontend`
--

CREATE TABLE `frontend` (
  `id` int(10) UNSIGNED NOT NULL,
  `key_name` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `key_value` text COLLATE utf8_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `frontend`
--

INSERT INTO `frontend` (`id`, `key_name`, `key_value`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'about_us', 'MyVillage is a leading provider of online truck booking in India. We are dedicated to offering top-notch and affordable transport solutions to businesses nationwide. Through our innovative and seamless transportation services, we strive to bridge the gap between customers, transporters, manufacturers/traders, and others.\n\nOur advanced, user-friendly online booking platform has revolutionized the truck hiring process, making it simpler and faster for our customers. With just a few clicks, users can access a wide range of truck options, select their preferred vehicle, and get the instant truck booking price to fulfill their transportation needs.\n\nExperience hassle-free online truck booking without wasting time, money, and effort. Our cutting-edge online truck booking and truck transport solutions empower businesses to offer on-time deliveries and achieve customer satisfaction and financial growth. Choose MyVillage as your best online truck booking platform to simplify your logistics operations. Book trucks with us and avail the flawless transportation solutions that cater to your needs.', '2021-11-20 07:04:08', '2021-11-20 07:04:08', NULL),
(2, 'contact_email', 'cs@MyVillage.co.in', '2021-11-20 07:04:08', '2021-11-20 07:04:08', NULL),
(3, 'contact_phone', '72020 45678', '2021-11-20 07:04:08', '2021-11-20 07:04:08', NULL),
(4, 'customer_support', '72020 45678', '2021-11-20 07:04:08', '2021-11-20 07:04:08', NULL),
(5, 'about_description', 'MyVillage is a leading provider of online truck booking in India. We are dedicated to offering top-notch and affordable transport solutions to businesses nationwide. Through our innovative and seamless transportation services, we strive to bridge the gap between customers, transporters, manufacturers/traders, and others.\n\nOur advanced, user-friendly online booking platform has revolutionized the truck hiring process, making it simpler and faster for our customers. With just a few clicks, users can access a wide range of truck options, select their preferred vehicle, and get the instant truck booking price to fulfill their transportation needs.\n\nExperience hassle-free online truck booking without wasting time, money, and effort. Our cutting-edge online truck booking and truck transport solutions empower businesses to offer on-time deliveries and achieve customer satisfaction and financial growth. Choose MyVillage as your best online truck booking platform to simplify your logistics operations. Book trucks with us and avail the flawless transportation solutions that cater to your needs.', '2021-11-20 07:04:08', '2021-11-20 07:04:08', NULL),
(6, 'about_title', 'Proudly serving you', '2021-11-20 07:04:08', '2021-11-20 07:04:08', NULL),
(7, 'facebook', NULL, '2021-11-20 07:04:08', '2021-11-20 07:04:08', NULL),
(8, 'twitter', NULL, '2021-11-20 07:04:08', '2021-11-20 07:04:08', NULL),
(9, 'instagram', NULL, '2021-11-20 07:04:08', '2021-11-20 07:04:08', NULL),
(10, 'linkedin', NULL, '2021-11-20 07:04:08', '2021-11-20 07:04:08', NULL),
(11, 'faq_link', NULL, '2021-11-20 07:04:08', '2021-11-20 07:04:08', NULL),
(12, 'cities', '5', '2021-11-20 07:04:08', '2021-11-20 07:04:08', NULL),
(13, 'vehicles', '10', '2021-11-20 07:04:08', '2021-11-20 07:04:08', NULL),
(14, 'cancellation', NULL, '2021-11-20 07:04:08', '2021-11-20 07:04:08', NULL),
(15, 'terms', NULL, '2021-11-20 07:04:09', '2021-11-20 07:04:09', NULL),
(16, 'privacy_policy', NULL, '2021-11-20 07:04:09', '2021-11-20 07:04:09', NULL),
(17, 'enable', '1', '2021-11-20 07:04:09', '2021-11-20 07:04:09', NULL),
(18, 'language', 'English-en', '2021-11-20 07:04:09', '2021-11-20 07:04:09', NULL),
(19, 'admin_approval', '1', '2021-11-20 07:04:09', '2021-11-20 07:04:09', NULL),
(20, 'booking_time', '1', '2022-01-05 16:00:09', '2022-01-05 16:00:09', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `fuel`
--

CREATE TABLE `fuel` (
  `id` int(10) UNSIGNED NOT NULL,
  `vehicle_id` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `start_meter` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `end_meter` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `reference` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `province` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `note` text COLLATE utf8_unicode_ci,
  `vendor_name` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `qty` double(10,2) DEFAULT NULL,
  `fuel_from` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `cost_per_unit` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `consumption` int(11) DEFAULT NULL,
  `complete` int(11) DEFAULT '0',
  `date` date DEFAULT NULL,
  `image` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `fuel`
--

INSERT INTO `fuel` (`id`, `vehicle_id`, `user_id`, `start_meter`, `end_meter`, `reference`, `province`, `note`, `vendor_name`, `qty`, `fuel_from`, `cost_per_unit`, `consumption`, `complete`, `date`, `image`, `created_at`, `updated_at`, `deleted_at`) VALUES
(3, 1, 2, 'Pending', 'Pending', NULL, NULL, 'Road Construction and Maintenance\r\nProject Name:Pradhan Mantri Gram Sadak Yojana (PMGSY)\r\nDetails:The construction of new rural roads and the repair of existing roads are being carried out to improve connectivity. Gravel roads are being paved, potholes are being filled, and culverts are being built for better transportation.', NULL, 2.00, '2', '2', 0, NULL, '2025-04-29', 'eb786379-db89-4f12-9b3f-63159582d326.jpg', '2025-04-29 02:42:51', '2025-04-30 03:56:20', '2025-04-30 03:56:20'),
(4, 1, 2, 'Pending', 'Completed', NULL, NULL, 'test', NULL, 2.00, '2', '2', 0, NULL, '2025-04-30', '08c36ed3-8a92-4061-9290-fcffddbf499c.png', '2025-04-30 02:56:21', '2025-04-30 03:56:26', '2025-04-30 03:56:26'),
(5, 1, 2, 'Completed', 'Pending', NULL, NULL, 'dfgfd', NULL, 2.00, '2', '2', 0, NULL, '2025-04-30', '808fba80-3b7b-4d77-ba87-348a1b7c5895.jpeg', '2025-04-30 02:56:52', '2025-04-30 03:57:28', '2025-04-30 03:57:28'),
(6, 1, 2, 'Pending', '0', NULL, NULL, 'This Pending Data', NULL, 2.00, '2', '2', 0, NULL, '2025-04-30', '1abfa9f2-0556-4ab2-9704-673549b426d8.jpeg', '2025-04-30 03:33:28', '2025-04-30 03:57:36', '2025-04-30 03:57:36'),
(7, 1, 15, 'Completed', 'Hold', NULL, NULL, 'Hello Baba Programmer', NULL, 2.00, '2', '2', 0, NULL, '2025-04-30', '8d4ab509-a184-4052-9c21-21038cd6a590.jpeg', '2025-04-30 03:58:36', '2025-04-30 06:42:36', '2025-04-30 06:42:36'),
(8, 1, 2, 'Hold', 'Completed', NULL, NULL, 'Hello', NULL, 2.00, '2', '2', 0, NULL, '2025-04-30', '23abb9c7-2fc4-45b0-84f5-0ffbb2a76e50.jpeg', '2025-04-30 05:05:07', '2025-04-30 06:42:31', '2025-04-30 06:42:31'),
(9, 1, 17, 'Completed', '0', NULL, NULL, 'hello', NULL, 2.00, '2', '2', 0, NULL, '2025-04-30', 'ccec46e4-d991-4b5a-b6c8-bad04cfb88b9.jpeg', '2025-04-30 05:10:40', '2025-04-30 06:42:26', '2025-04-30 06:42:26'),
(10, 1, 23, 'Hold', 'Pending', NULL, NULL, 'Helllldsfds', NULL, 2.00, '2', '2', 0, NULL, '2025-05-01', '4a442f05-9e3b-42d6-b460-7f96d9c48084.jpg', '2025-05-01 00:39:45', '2025-05-01 01:50:17', NULL),
(11, 1, 24, 'Pending', '0', NULL, NULL, 'dsasdfs', NULL, 2.00, '2', '2', 0, NULL, '2025-05-01', '48afcd96-2f23-4bbc-aecf-4bb2b31c7d1d.jpg', '2025-05-01 01:50:17', '2025-05-01 01:50:17', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `income`
--

CREATE TABLE `income` (
  `id` int(10) UNSIGNED NOT NULL,
  `vehicle_id` int(11) DEFAULT NULL,
  `income_id` int(11) DEFAULT NULL,
  `amount` double(10,2) NOT NULL DEFAULT '0.00',
  `driver_amount` double(10,2) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `income_cat` int(11) DEFAULT NULL,
  `mileage` int(11) DEFAULT NULL,
  `date` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `tax_percent` double(10,2) DEFAULT NULL,
  `tax_charge_rs` double(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `income`
--

INSERT INTO `income` (`id`, `vehicle_id`, `income_id`, `amount`, `driver_amount`, `user_id`, `income_cat`, `mileage`, `date`, `created_at`, `updated_at`, `deleted_at`, `tax_percent`, `tax_charge_rs`) VALUES
(1, 1, NULL, 4018.00, 0.00, 2, 1, NULL, '2021-11-15', '2021-11-20 07:03:50', '2025-04-23 04:55:22', '2025-04-23 04:55:22', 0.00, 0.00),
(2, 2, NULL, 3801.00, 0.00, 3, 1, NULL, '2021-11-19', '2021-11-20 07:03:51', '2025-04-23 04:55:17', '2025-04-23 04:55:17', 0.00, 0.00),
(3, 1, 1, 500.00, 0.00, 1, 1, 10, '2021-11-20', '2021-11-20 07:03:51', '2025-04-23 04:55:22', '2025-04-23 04:55:22', 0.00, 0.00);

-- --------------------------------------------------------

--
-- Table structure for table `income_cat`
--

CREATE TABLE `income_cat` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(100) COLLATE utf8_unicode_ci DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `type` varchar(5) COLLATE utf8_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `income_cat`
--

INSERT INTO `income_cat` (`id`, `name`, `user_id`, `type`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Booking', 1, 'd', '2021-11-20 07:03:54', '2021-11-20 07:03:54', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `mechanics`
--

CREATE TABLE `mechanics` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `name` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `contact_number` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `category` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `mechanics`
--

INSERT INTO `mechanics` (`id`, `user_id`, `name`, `email`, `contact_number`, `category`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'Tracy Lakin', 'connelly.mckenna@example.com', '1-350-561-3982 x177', 'Electrical Engineering', NULL, '2021-11-20 07:04:11', '2021-11-20 07:04:11'),
(2, 1, 'Theresa Toy', 'chris.haley@example.net', '734-670-6060', 'Electrical Engineering', NULL, '2021-11-20 07:04:12', '2021-11-20 07:04:12');

-- --------------------------------------------------------

--
-- Table structure for table `message`
--

CREATE TABLE `message` (
  `id` int(10) UNSIGNED NOT NULL,
  `fcm_id` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `message` text COLLATE utf8_unicode_ci,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `name` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `message`
--

INSERT INTO `message` (`id`, `fcm_id`, `user_id`, `message`, `deleted_at`, `created_at`, `updated_at`, `name`, `email`) VALUES
(1, '1', 2, 'My village is very dirty', NULL, '2025-04-23 03:49:11', '2025-04-23 03:49:11', 'Lavlesh', 'lavlesh@yopmail.com'),
(2, '1', 2, 'My village is very dirty and no one taking care of this', NULL, '2025-04-23 03:49:11', '2025-04-23 03:49:11', 'Kamal', 'kamal@yopmail.com');

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `id` int(10) UNSIGNED NOT NULL,
  `from_user` int(10) UNSIGNED DEFAULT NULL,
  `to_user` int(10) UNSIGNED DEFAULT NULL,
  `content` text COLLATE utf8_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2016_06_01_000001_create_oauth_auth_codes_table', 1),
(2, '2016_06_01_000002_create_oauth_access_tokens_table', 1),
(3, '2016_06_01_000003_create_oauth_refresh_tokens_table', 1),
(4, '2016_06_01_000004_create_oauth_clients_table', 1),
(5, '2016_06_01_000005_create_oauth_personal_access_clients_table', 1),
(6, '2017_06_03_134331_create_expense_table', 1),
(7, '2017_06_03_134332_create_expense_cat_table', 1),
(8, '2017_06_03_134332_create_income_table', 1),
(9, '2017_06_03_134333_create_income_cat_table', 1),
(10, '2017_06_03_134336_create_password_resets_table', 1),
(11, '2017_06_03_134337_create_users_table', 1),
(12, '2017_06_03_134338_create_vehicles_table', 1),
(13, '2017_07_24_080537_create_booking_table', 1),
(14, '2017_07_24_080643_create_settings_table', 1),
(15, '2017_08_01_073926_create_booking_income_table', 1),
(16, '2017_10_30_064357_create_notifications_table', 1),
(17, '2017_10_30_094858_create_fuel_table', 1),
(18, '2017_11_09_105729_create_vendors_table', 1),
(19, '2017_11_10_062609_create_work_orders_table', 1),
(20, '2017_11_10_095438_create_notes_table', 1),
(21, '2017_11_22_093559_create_vehicle_group_table', 1),
(22, '2017_12_28_091600_create_service_items_table', 1),
(23, '2017_12_28_122952_create_service_reminder_table', 1),
(24, '2017_12_28_174333_create_api_settings_table', 1),
(25, '2018_01_08_062105_create_driver_vehicle_table', 1),
(26, '2018_01_10_130517_users_meta', 1),
(27, '2018_01_13_050018_bookings_meta', 1),
(28, '2018_01_16_095657_fare_settings', 1),
(29, '2018_01_25_050939_create_vehicles_meta_table', 1),
(30, '2018_02_06_052302_create_message_table', 1),
(31, '2018_02_06_125252_create_reviews_table', 1),
(32, '2018_03_13_124424_create_addresses_table', 1),
(33, '2018_03_28_085735_create_reasons_table', 1),
(34, '2018_04_28_073004_create_email_content_table', 1),
(35, '2018_08_14_061757_create_vehicle_review_table', 1),
(36, '2019_01_18_063916_add_vendor_id_to_expense', 1),
(37, '2019_01_19_080738_add_udf_to_vendors', 1),
(38, '2019_01_19_103826_create_parts_table', 1),
(39, '2019_01_19_110823_create_vehicle_types_table', 1),
(40, '2019_01_22_101948_create_driver_logs_table', 1),
(41, '2019_01_23_113852_add_type_id_to_vehicles_table', 1),
(42, '2019_01_24_095115_add_type_id_to_fare_settings_table', 1),
(43, '2019_04_12_092111_create_parts_category_table', 1),
(44, '2019_04_19_053314_create_work_order_logs_table', 1),
(45, '2019_05_13_062039_create_push_notification_table', 1),
(46, '2019_07_18_110031_add_column_to_vendors', 1),
(47, '2019_07_31_082514_create_testimonials_table', 1),
(48, '2019_07_31_102801_create_frontend_table', 1),
(49, '2019_08_01_045837_add_columns_to_message_table', 1),
(50, '2019_08_19_101509_create_booking_quotation_table', 1),
(51, '2019_08_22_052138_create_parts_used_table', 1),
(52, '2019_08_22_113138_add_parts_price_to_work_order_logs_table', 1),
(53, '2019_08_29_104613_create_company_services_table', 1),
(54, '2019_09_16_085700_create_teams_table', 1),
(55, '2019_12_10_083547_add_columns_to_booking_quotation_table', 1),
(56, '2019_12_16_064152_add_indexes_to_users_table', 1),
(57, '2019_12_16_064951_add_indexes_to_addresses_table', 1),
(58, '2019_12_16_065511_add_indexes_to_bookings_table', 1),
(59, '2019_12_16_083315_add_indexes_to_booking_income_table', 1),
(60, '2019_12_16_084539_add_indexes_to_booking_quotation_table', 1),
(61, '2019_12_16_085312_add_indexes_to_driver_logs_table', 1),
(62, '2019_12_16_085505_add_indexes_to_driver_vehicle_table', 1),
(63, '2019_12_16_091010_add_indexes_to_email_content_table', 1),
(64, '2019_12_16_091713_add_indexes_to_expense_table', 1),
(65, '2019_12_16_094305_add_indexes_to_expense_cat_table', 1),
(66, '2019_12_16_094651_add_indexes_to_fare_settings_table', 1),
(67, '2019_12_16_095024_add_indexes_to_frontend_table', 1),
(68, '2019_12_16_095339_add_indexes_to_fuel_table', 1),
(69, '2019_12_16_095634_add_indexes_to_income_table', 1),
(70, '2019_12_16_095953_add_indexes_to_income_cat_table', 1),
(71, '2019_12_16_100221_add_indexes_to_notes_table', 1),
(72, '2019_12_16_100437_add_indexes_to_notifications_table', 1),
(73, '2019_12_16_100545_add_indexes_to_parts_table', 1),
(74, '2019_12_16_101113_add_indexes_to_parts_used_table', 1),
(75, '2019_12_16_101540_add_indexes_to_push_notification_table', 1),
(76, '2019_12_16_101851_add_indexes_to_reviews_table', 1),
(77, '2019_12_16_102259_add_indexes_to_service_reminder_table', 1),
(78, '2019_12_16_102555_add_indexes_to_vehicles_table', 1),
(79, '2019_12_16_104209_add_indexes_to_vehicle_review_table', 1),
(80, '2019_12_16_104440_add_indexes_to_vendors_table', 1),
(81, '2019_12_16_104704_add_indexes_to_work_orders_table', 1),
(82, '2019_12_16_105013_add_indexes_to_work_order_logs_table', 1),
(83, '2019_12_16_115309_add_indexes_to_api_settings_table', 1),
(84, '2019_12_17_080649_add_taxes_to_income_table', 1),
(85, '2019_12_19_052248_create_payment_settings_table', 1),
(86, '2019_12_19_063520_create_booking_payments_table', 1),
(87, '2021_01_04_113449_create_twilio_settings_table', 1),
(88, '2021_06_29_052236_add_udf_field_to_vehicle_review_table', 1),
(89, '2021_06_29_115538_create_mechanics_table', 1),
(90, '2021_07_02_051340_create_permission_tables', 1),
(91, '2021_07_02_052117_add_mechanic_work_order_table', 1),
(92, '2021_07_02_055514_add_mechanic_work_order_log_table', 1),
(93, '2021_07_22_071412_create_push_subscriptions_table', 1),
(94, '2021_07_22_113433_add_provider_to_oauth_clients_table', 1),
(95, '2021_08_27_121756_add_user_id_to_mechanics_table', 1),
(96, '2021_08_27_121856_add_user_id_to_parts_category_table', 1),
(97, '2021_08_27_121941_add_user_id_to_service_items_table', 1),
(98, '2021_08_27_122008_add_user_id_to_service_reminder_table', 1),
(99, '2021_08_27_122045_add_user_id_to_vehicle_group_table', 1),
(100, '2021_08_27_122127_add_user_id_to_vendors_table', 1),
(101, '2021_08_27_122155_add_user_id_to_work_orders_table', 1),
(102, '2021_08_27_122217_add_user_id_to_work_order_logs_table', 1),
(103, '2021_08_27_122259_add_user_id_to_notes_table', 1),
(104, '2021_09_07_070458_add_user_id_to_users_table', 1),
(105, '2021_08_07_063711_create_messages_table', 1),
(106, '2022_01_17_065748_create_chat_settings_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `model_has_permissions`
--

INSERT INTO `model_has_permissions` (`permission_id`, `model_type`, `model_id`) VALUES
(71, 'App\\Model\\User', 4),
(72, 'App\\Model\\User', 4),
(73, 'App\\Model\\User', 4),
(74, 'App\\Model\\User', 4),
(71, 'App\\Model\\User', 5),
(72, 'App\\Model\\User', 5),
(73, 'App\\Model\\User', 5),
(74, 'App\\Model\\User', 5),
(9, 'App\\Model\\User', 6),
(41, 'App\\Model\\User', 6),
(66, 'App\\Model\\User', 6),
(67, 'App\\Model\\User', 6),
(68, 'App\\Model\\User', 6),
(69, 'App\\Model\\User', 6),
(81, 'App\\Model\\User', 6),
(82, 'App\\Model\\User', 6),
(83, 'App\\Model\\User', 6),
(84, 'App\\Model\\User', 6),
(101, 'App\\Model\\User', 6),
(102, 'App\\Model\\User', 6),
(103, 'App\\Model\\User', 6),
(104, 'App\\Model\\User', 6),
(9, 'App\\Model\\User', 7),
(41, 'App\\Model\\User', 7),
(66, 'App\\Model\\User', 7),
(67, 'App\\Model\\User', 7),
(68, 'App\\Model\\User', 7),
(69, 'App\\Model\\User', 7),
(81, 'App\\Model\\User', 7),
(82, 'App\\Model\\User', 7),
(83, 'App\\Model\\User', 7),
(84, 'App\\Model\\User', 7),
(101, 'App\\Model\\User', 7),
(102, 'App\\Model\\User', 7),
(103, 'App\\Model\\User', 7),
(104, 'App\\Model\\User', 7),
(9, 'App\\Model\\User', 8),
(41, 'App\\Model\\User', 8),
(66, 'App\\Model\\User', 8),
(67, 'App\\Model\\User', 8),
(68, 'App\\Model\\User', 8),
(69, 'App\\Model\\User', 8),
(81, 'App\\Model\\User', 8),
(82, 'App\\Model\\User', 8),
(83, 'App\\Model\\User', 8),
(84, 'App\\Model\\User', 8),
(101, 'App\\Model\\User', 8),
(102, 'App\\Model\\User', 8),
(103, 'App\\Model\\User', 8),
(104, 'App\\Model\\User', 8);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Model\\User', 1),
(2, 'App\\Model\\User', 2),
(2, 'App\\Model\\User', 3),
(6, 'App\\Model\\User', 9),
(15, 'App\\Model\\User', 15),
(16, 'App\\Model\\User', 16),
(15, 'App\\Model\\User', 17),
(15, 'App\\Model\\User', 18),
(6, 'App\\Model\\User', 19),
(16, 'App\\Model\\User', 20),
(16, 'App\\Model\\User', 21),
(16, 'App\\Model\\User', 22),
(15, 'App\\Model\\User', 23),
(15, 'App\\Model\\User', 24),
(16, 'App\\Model\\User', 25),
(15, 'App\\Model\\User', 26);

-- --------------------------------------------------------

--
-- Table structure for table `notes`
--

CREATE TABLE `notes` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `vehicle_id` text COLLATE utf8_unicode_ci,
  `customer_id` text COLLATE utf8_unicode_ci,
  `note` text COLLATE utf8_unicode_ci,
  `submitted_on` text COLLATE utf8_unicode_ci,
  `population` text COLLATE utf8_unicode_ci,
  `status` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `notes`
--

INSERT INTO `notes` (`id`, `user_id`, `vehicle_id`, `customer_id`, `note`, `submitted_on`, `population`, `status`, `deleted_at`, `created_at`, `updated_at`) VALUES
(2, 2, 'Male', 'Amaldiha', '<18', '2025-04-23', '55000', 'Kota', '2025-04-30 06:20:55', '2025-04-28 04:39:53', '2025-04-30 06:20:55'),
(3, 2, 'Male', 'Akaltari', '<18', '2025-04-23', '70000', 'Belha', '2025-04-30 06:21:04', '2025-04-28 04:58:07', '2025-04-30 06:21:04'),
(4, 2, 'Male', 'Dagori', '18-60', NULL, '9000', 'Belha', '2025-04-30 06:21:10', '2025-04-29 05:59:31', '2025-04-30 06:21:10'),
(5, 2, 'Female', 'Baima', '18-60', NULL, '200', 'Belha', '2025-04-30 06:21:18', '2025-04-30 03:32:32', '2025-04-30 06:21:18'),
(6, 2, 'Female', 'Akaltari', '>60', NULL, '200', 'Masturi', '2025-04-30 06:21:25', '2025-04-30 05:01:40', '2025-04-30 06:21:25'),
(7, 19, 'Male', 'Bhojpuri', '>60', NULL, '8900', 'Masturi', '2025-04-30 06:21:31', '2025-04-30 06:13:11', '2025-04-30 06:21:31'),
(8, 19, 'Female', 'Akaltari', '<18', NULL, '200', 'Takhatpur', NULL, '2025-04-30 06:22:09', '2025-04-30 06:22:09'),
(9, 2, 'Female', 'Baima', '>60', NULL, '3000', 'Kota', NULL, '2025-05-01 02:00:00', '2025-05-01 02:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` char(36) COLLATE utf8_unicode_ci NOT NULL,
  `type` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `notifiable_type` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `notifiable_id` bigint(20) UNSIGNED NOT NULL,
  `data` text COLLATE utf8_unicode_ci NOT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `oauth_access_tokens`
--

CREATE TABLE `oauth_access_tokens` (
  `id` varchar(100) COLLATE utf8_unicode_ci NOT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  `client_id` int(10) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `scopes` text COLLATE utf8_unicode_ci,
  `revoked` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `expires_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `oauth_auth_codes`
--

CREATE TABLE `oauth_auth_codes` (
  `id` varchar(100) COLLATE utf8_unicode_ci NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `client_id` int(10) UNSIGNED NOT NULL,
  `scopes` text COLLATE utf8_unicode_ci,
  `revoked` tinyint(1) NOT NULL,
  `expires_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `oauth_clients`
--

CREATE TABLE `oauth_clients` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  `name` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `secret` varchar(100) COLLATE utf8_unicode_ci NOT NULL,
  `provider` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `redirect` text COLLATE utf8_unicode_ci NOT NULL,
  `personal_access_client` tinyint(1) NOT NULL,
  `password_client` tinyint(1) NOT NULL,
  `revoked` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `oauth_clients`
--

INSERT INTO `oauth_clients` (`id`, `user_id`, `name`, `secret`, `provider`, `redirect`, `personal_access_client`, `password_client`, `revoked`, `created_at`, `updated_at`) VALUES
(1, NULL, 'Fleet Manager Personal Access Client', 'RSgOa49VlbquB3GxT1WAO2jReLCnHoWndPfyrJ4p', NULL, 'http://localhost', 1, 0, 0, '2021-11-20 07:03:53', '2021-11-20 07:03:53'),
(2, NULL, 'Fleet Manager Password Grant Client', 'sX7qzt55VQ5pGjl4gkxyycwKz9yE6ngT4EoPEtRH', 'users', 'http://localhost', 0, 1, 0, '2021-11-20 07:03:53', '2021-11-20 07:03:53');

-- --------------------------------------------------------

--
-- Table structure for table `oauth_personal_access_clients`
--

CREATE TABLE `oauth_personal_access_clients` (
  `id` int(10) UNSIGNED NOT NULL,
  `client_id` int(10) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `oauth_personal_access_clients`
--

INSERT INTO `oauth_personal_access_clients` (`id`, `client_id`, `created_at`, `updated_at`) VALUES
(1, 1, '2021-11-20 07:03:53', '2021-11-20 07:03:53');

-- --------------------------------------------------------

--
-- Table structure for table `oauth_refresh_tokens`
--

CREATE TABLE `oauth_refresh_tokens` (
  `id` varchar(100) COLLATE utf8_unicode_ci NOT NULL,
  `access_token_id` varchar(100) COLLATE utf8_unicode_ci NOT NULL,
  `revoked` tinyint(1) NOT NULL,
  `expires_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `parts`
--

CREATE TABLE `parts` (
  `id` int(10) UNSIGNED NOT NULL,
  `category_id` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `status` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `availability` int(11) DEFAULT NULL,
  `title` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `year` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `model` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `image` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `barcode` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `number` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `description` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `unit_cost` int(11) DEFAULT NULL,
  `vendor_id` int(11) DEFAULT NULL,
  `manufacturer` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `note` text COLLATE utf8_unicode_ci,
  `stock` int(11) DEFAULT NULL,
  `udf` text COLLATE utf8_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `parts_category`
--

CREATE TABLE `parts_category` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `name` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `parts_category`
--

INSERT INTO `parts_category` (`id`, `user_id`, `name`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 'Engine Parts', '2021-11-20 07:03:50', '2021-11-20 07:03:50', NULL),
(2, 1, 'Electricals', '2021-11-20 07:03:50', '2021-11-20 07:03:50', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `parts_used`
--

CREATE TABLE `parts_used` (
  `id` int(10) UNSIGNED NOT NULL,
  `part_id` int(11) DEFAULT NULL,
  `work_id` int(11) DEFAULT NULL,
  `qty` int(11) DEFAULT NULL,
  `price` double DEFAULT NULL,
  `total` double DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payment_settings`
--

CREATE TABLE `payment_settings` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `value` longtext COLLATE utf8_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `payment_settings`
--

INSERT INTO `payment_settings` (`id`, `name`, `value`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'method', '[\"cash\"]', '2021-11-20 07:04:09', '2021-11-20 07:04:09', NULL),
(2, 'currency_code', 'INR', '2021-11-20 07:04:10', '2021-11-20 07:04:10', NULL),
(3, 'stripe_publishable_key', '', '2021-11-20 07:04:10', '2021-11-20 07:04:10', NULL),
(4, 'stripe_secret_key', '', '2021-11-20 07:04:10', '2021-11-20 07:04:10', NULL),
(5, 'razorpay_key', '', '2021-11-20 07:04:10', '2021-11-20 07:04:10', NULL),
(6, 'razorpay_secret', '', '2021-11-20 07:04:10', '2021-11-20 07:04:10', NULL),
(7, 'paystack_secret', '', '2021-11-20 07:04:10', '2021-11-20 07:04:10', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'Users add', 'web', '2021-11-20 07:04:15', '2021-11-20 07:04:15'),
(2, 'Users edit', 'web', '2021-11-20 07:04:15', '2021-11-20 07:04:15'),
(3, 'Users delete', 'web', '2021-11-20 07:04:15', '2021-11-20 07:04:15'),
(4, 'Users list', 'web', '2021-11-20 07:04:15', '2021-11-20 07:04:15'),
(5, 'Users import', 'web', '2021-11-20 07:04:15', '2021-11-20 07:04:15'),
(6, 'Drivers add', 'web', '2021-11-20 07:04:15', '2021-11-20 07:04:15'),
(7, 'Drivers edit', 'web', '2021-11-20 07:04:15', '2021-11-20 07:04:15'),
(8, 'Drivers delete', 'web', '2021-11-20 07:04:15', '2021-11-20 07:04:15'),
(9, 'Drivers list', 'web', '2021-11-20 07:04:15', '2021-11-20 07:04:15'),
(10, 'Drivers import', 'web', '2021-11-20 07:04:15', '2021-11-20 07:04:15'),
(11, 'Customer add', 'web', '2021-11-20 07:04:15', '2021-11-20 07:04:15'),
(12, 'Customer edit', 'web', '2021-11-20 07:04:16', '2021-11-20 07:04:16'),
(13, 'Customer delete', 'web', '2021-11-20 07:04:16', '2021-11-20 07:04:16'),
(14, 'Customer list', 'web', '2021-11-20 07:04:16', '2021-11-20 07:04:16'),
(15, 'Customer import', 'web', '2021-11-20 07:04:16', '2021-11-20 07:04:16'),
(16, 'VehicleType add', 'web', '2021-11-20 07:04:16', '2021-11-20 07:04:16'),
(17, 'VehicleType edit', 'web', '2021-11-20 07:04:16', '2021-11-20 07:04:16'),
(18, 'VehicleType delete', 'web', '2021-11-20 07:04:16', '2021-11-20 07:04:16'),
(19, 'VehicleType list', 'web', '2021-11-20 07:04:16', '2021-11-20 07:04:16'),
(20, 'VehicleType import', 'web', '2021-11-20 07:04:16', '2021-11-20 07:04:16'),
(21, 'VehicleMaker add', 'web', '2021-11-20 07:04:16', '2021-11-20 07:04:16'),
(22, 'VehicleMaker edit', 'web', '2021-11-20 07:04:16', '2021-11-20 07:04:16'),
(23, 'VehicleMaker delete', 'web', '2021-11-20 07:04:16', '2021-11-20 07:04:16'),
(24, 'VehicleMaker list', 'web', '2021-11-20 07:04:17', '2021-11-20 07:04:17'),
(25, 'VehicleMaker import', 'web', '2021-11-20 07:04:17', '2021-11-20 07:04:17'),
(26, 'VehicleModels add', 'web', '2021-11-20 07:04:17', '2021-11-20 07:04:17'),
(27, 'VehicleModels edit', 'web', '2021-11-20 07:04:17', '2021-11-20 07:04:17'),
(28, 'VehicleModels delete', 'web', '2021-11-20 07:04:17', '2021-11-20 07:04:17'),
(29, 'VehicleModels list', 'web', '2021-11-20 07:04:17', '2021-11-20 07:04:17'),
(30, 'VehicleModels import', 'web', '2021-11-20 07:04:17', '2021-11-20 07:04:17'),
(31, 'VehicleColors add', 'web', '2021-11-20 07:04:17', '2021-11-20 07:04:17'),
(32, 'VehicleColors edit', 'web', '2021-11-20 07:04:17', '2021-11-20 07:04:17'),
(33, 'VehicleColors delete', 'web', '2021-11-20 07:04:17', '2021-11-20 07:04:17'),
(34, 'VehicleColors list', 'web', '2021-11-20 07:04:17', '2021-11-20 07:04:17'),
(35, 'VehicleColors import', 'web', '2021-11-20 07:04:17', '2021-11-20 07:04:17'),
(36, 'VehicleGroup add', 'web', '2021-11-20 07:04:18', '2021-11-20 07:04:18'),
(37, 'VehicleGroup edit', 'web', '2021-11-20 07:04:18', '2021-11-20 07:04:18'),
(38, 'VehicleGroup delete', 'web', '2021-11-20 07:04:18', '2021-11-20 07:04:18'),
(39, 'VehicleGroup list', 'web', '2021-11-20 07:04:18', '2021-11-20 07:04:18'),
(40, 'VehicleGroup import', 'web', '2021-11-20 07:04:18', '2021-11-20 07:04:18'),
(41, 'VehicleInspection add', 'web', '2021-11-20 07:04:18', '2021-11-20 07:04:18'),
(42, 'VehicleInspection edit', 'web', '2021-11-20 07:04:18', '2021-11-20 07:04:18'),
(43, 'VehicleInspection delete', 'web', '2021-11-20 07:04:18', '2021-11-20 07:04:18'),
(44, 'VehicleInspection list', 'web', '2021-11-20 07:04:18', '2021-11-20 07:04:18'),
(45, 'VehicleInspection import', 'web', '2021-11-20 07:04:18', '2021-11-20 07:04:18'),
(46, 'BookingQuotations add', 'web', '2021-11-20 07:04:18', '2021-11-20 07:04:18'),
(47, 'BookingQuotations edit', 'web', '2021-11-20 07:04:18', '2021-11-20 07:04:18'),
(48, 'BookingQuotations delete', 'web', '2021-11-20 07:04:19', '2021-11-20 07:04:19'),
(49, 'BookingQuotations list', 'web', '2021-11-20 07:04:19', '2021-11-20 07:04:19'),
(50, 'BookingQuotations import', 'web', '2021-11-20 07:04:19', '2021-11-20 07:04:19'),
(51, 'PartsCategory add', 'web', '2021-11-20 07:04:19', '2021-11-20 07:04:19'),
(52, 'PartsCategory edit', 'web', '2021-11-20 07:04:19', '2021-11-20 07:04:19'),
(53, 'PartsCategory delete', 'web', '2021-11-20 07:04:19', '2021-11-20 07:04:19'),
(54, 'PartsCategory list', 'web', '2021-11-20 07:04:19', '2021-11-20 07:04:19'),
(55, 'PartsCategory import', 'web', '2021-11-20 07:04:19', '2021-11-20 07:04:19'),
(56, 'Mechanics add', 'web', '2021-11-20 07:04:19', '2021-11-20 07:04:19'),
(57, 'Mechanics edit', 'web', '2021-11-20 07:04:20', '2021-11-20 07:04:20'),
(58, 'Mechanics delete', 'web', '2021-11-20 07:04:20', '2021-11-20 07:04:20'),
(59, 'Mechanics list', 'web', '2021-11-20 07:04:20', '2021-11-20 07:04:20'),
(60, 'Mechanics import', 'web', '2021-11-20 07:04:20', '2021-11-20 07:04:20'),
(61, 'Vehicles add', 'web', '2021-11-20 07:04:20', '2021-11-20 07:04:20'),
(62, 'Vehicles edit', 'web', '2021-11-20 07:04:20', '2021-11-20 07:04:20'),
(63, 'Vehicles delete', 'web', '2021-11-20 07:04:20', '2021-11-20 07:04:20'),
(64, 'Vehicles list', 'web', '2021-11-20 07:04:20', '2021-11-20 07:04:20'),
(65, 'Vehicles import', 'web', '2021-11-20 07:04:20', '2021-11-20 07:04:20'),
(66, 'Transactions add', 'web', '2021-11-20 07:04:20', '2021-11-20 07:04:20'),
(67, 'Transactions edit', 'web', '2021-11-20 07:04:21', '2021-11-20 07:04:21'),
(68, 'Transactions delete', 'web', '2021-11-20 07:04:21', '2021-11-20 07:04:21'),
(69, 'Transactions list', 'web', '2021-11-20 07:04:21', '2021-11-20 07:04:21'),
(70, 'Transactions import', 'web', '2021-11-20 07:04:21', '2021-11-20 07:04:21'),
(71, 'Bookings add', 'web', '2021-11-20 07:04:21', '2021-11-20 07:04:21'),
(72, 'Bookings edit', 'web', '2021-11-20 07:04:21', '2021-11-20 07:04:21'),
(73, 'Bookings delete', 'web', '2021-11-20 07:04:21', '2021-11-20 07:04:21'),
(74, 'Bookings list', 'web', '2021-11-20 07:04:21', '2021-11-20 07:04:21'),
(75, 'Bookings import', 'web', '2021-11-20 07:04:21', '2021-11-20 07:04:21'),
(76, 'Reports add', 'web', '2021-11-20 07:04:21', '2021-11-20 07:04:21'),
(77, 'Reports edit', 'web', '2021-11-20 07:04:22', '2021-11-20 07:04:22'),
(78, 'Reports delete', 'web', '2021-11-20 07:04:22', '2021-11-20 07:04:22'),
(79, 'Reports list', 'web', '2021-11-20 07:04:22', '2021-11-20 07:04:22'),
(80, 'Reports import', 'web', '2021-11-20 07:04:22', '2021-11-20 07:04:22'),
(81, 'Fuel add', 'web', '2021-11-20 07:04:22', '2021-11-20 07:04:22'),
(82, 'Fuel edit', 'web', '2021-11-20 07:04:22', '2021-11-20 07:04:22'),
(83, 'Fuel delete', 'web', '2021-11-20 07:04:22', '2021-11-20 07:04:22'),
(84, 'Fuel list', 'web', '2021-11-20 07:04:22', '2021-11-20 07:04:22'),
(85, 'Fuel import', 'web', '2021-11-20 07:04:22', '2021-11-20 07:04:22'),
(86, 'Vendors add', 'web', '2021-11-20 07:04:22', '2021-11-20 07:04:22'),
(87, 'Vendors edit', 'web', '2021-11-20 07:04:23', '2021-11-20 07:04:23'),
(88, 'Vendors delete', 'web', '2021-11-20 07:04:23', '2021-11-20 07:04:23'),
(89, 'Vendors list', 'web', '2021-11-20 07:04:23', '2021-11-20 07:04:23'),
(90, 'Vendors import', 'web', '2021-11-20 07:04:23', '2021-11-20 07:04:23'),
(91, 'Parts add', 'web', '2021-11-20 07:04:23', '2021-11-20 07:04:23'),
(92, 'Parts edit', 'web', '2021-11-20 07:04:23', '2021-11-20 07:04:23'),
(93, 'Parts delete', 'web', '2021-11-20 07:04:23', '2021-11-20 07:04:23'),
(94, 'Parts list', 'web', '2021-11-20 07:04:23', '2021-11-20 07:04:23'),
(95, 'Parts import', 'web', '2021-11-20 07:04:23', '2021-11-20 07:04:23'),
(96, 'WorkOrders add', 'web', '2021-11-20 07:04:23', '2021-11-20 07:04:23'),
(97, 'WorkOrders edit', 'web', '2021-11-20 07:04:23', '2021-11-20 07:04:23'),
(98, 'WorkOrders delete', 'web', '2021-11-20 07:04:24', '2021-11-20 07:04:24'),
(99, 'WorkOrders list', 'web', '2021-11-20 07:04:24', '2021-11-20 07:04:24'),
(100, 'WorkOrders import', 'web', '2021-11-20 07:04:24', '2021-11-20 07:04:24'),
(101, 'Notes add', 'web', '2021-11-20 07:04:24', '2021-11-20 07:04:24'),
(102, 'Notes edit', 'web', '2021-11-20 07:04:24', '2021-11-20 07:04:24'),
(103, 'Notes delete', 'web', '2021-11-20 07:04:24', '2021-11-20 07:04:24'),
(104, 'Notes list', 'web', '2021-11-20 07:04:25', '2021-11-20 07:04:25'),
(105, 'Notes import', 'web', '2021-11-20 07:04:25', '2021-11-20 07:04:25'),
(106, 'ServiceReminders add', 'web', '2021-11-20 07:04:25', '2021-11-20 07:04:25'),
(107, 'ServiceReminders edit', 'web', '2021-11-20 07:04:25', '2021-11-20 07:04:25'),
(108, 'ServiceReminders delete', 'web', '2021-11-20 07:04:25', '2021-11-20 07:04:25'),
(109, 'ServiceReminders list', 'web', '2021-11-20 07:04:25', '2021-11-20 07:04:25'),
(110, 'ServiceReminders import', 'web', '2021-11-20 07:04:25', '2021-11-20 07:04:25'),
(111, 'ServiceItems add', 'web', '2021-11-20 07:04:25', '2021-11-20 07:04:25'),
(112, 'ServiceItems edit', 'web', '2021-11-20 07:04:25', '2021-11-20 07:04:25'),
(113, 'ServiceItems delete', 'web', '2021-11-20 07:04:25', '2021-11-20 07:04:25'),
(114, 'ServiceItems list', 'web', '2021-11-20 07:04:25', '2021-11-20 07:04:25'),
(115, 'ServiceItems import', 'web', '2021-11-20 07:04:25', '2021-11-20 07:04:25'),
(116, 'Testimonials add', 'web', '2021-11-20 07:04:26', '2021-11-20 07:04:26'),
(117, 'Testimonials edit', 'web', '2021-11-20 07:04:26', '2021-11-20 07:04:26'),
(118, 'Testimonials delete', 'web', '2021-11-20 07:04:26', '2021-11-20 07:04:26'),
(119, 'Testimonials list', 'web', '2021-11-20 07:04:26', '2021-11-20 07:04:26'),
(120, 'Testimonials import', 'web', '2021-11-20 07:04:26', '2021-11-20 07:04:26'),
(121, 'Team add', 'web', '2021-11-20 07:04:26', '2021-11-20 07:04:26'),
(122, 'Team edit', 'web', '2021-11-20 07:04:26', '2021-11-20 07:04:26'),
(123, 'Team delete', 'web', '2021-11-20 07:04:27', '2021-11-20 07:04:27'),
(124, 'Team list', 'web', '2021-11-20 07:04:27', '2021-11-20 07:04:27'),
(125, 'Team import', 'web', '2021-11-20 07:04:27', '2021-11-20 07:04:27'),
(126, 'Settings add', 'web', '2021-11-20 07:04:27', '2021-11-20 07:04:27'),
(127, 'Settings edit', 'web', '2021-11-20 07:04:27', '2021-11-20 07:04:27'),
(128, 'Settings delete', 'web', '2021-11-20 07:04:27', '2021-11-20 07:04:27'),
(129, 'Settings list', 'web', '2021-11-20 07:04:27', '2021-11-20 07:04:27'),
(130, 'Settings import', 'web', '2021-11-20 07:04:27', '2021-11-20 07:04:27'),
(131, 'Inquiries add', 'web', '2021-11-20 07:04:27', '2021-11-20 07:04:27'),
(132, 'Inquiries edit', 'web', '2021-11-20 07:04:27', '2021-11-20 07:04:27'),
(133, 'Inquiries delete', 'web', '2021-11-20 07:04:27', '2021-11-20 07:04:27'),
(134, 'Inquiries list', 'web', '2021-11-20 07:04:27', '2021-11-20 07:04:27'),
(135, 'Inquiries import', 'web', '2021-11-20 07:04:28', '2021-11-20 07:04:28');

-- --------------------------------------------------------

--
-- Table structure for table `push_notification`
--

CREATE TABLE `push_notification` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `user_type` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `authtoken` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `contentencoding` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `endpoint` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `publickey` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `push_notification`
--

INSERT INTO `push_notification` (`id`, `user_id`, `user_type`, `authtoken`, `contentencoding`, `endpoint`, `publickey`) VALUES
(1, 2, 'O', 'bTKjV/Jm0L7mCoOB8zKTow==', 'aes128gcm', 'https://fcm.googleapis.com/fcm/send/c2igPmOdgzY:APA91bGaX3WVD0nC7IE-g4yauCNE4eIkmHuAjrH8L9egTrmgzogdgu3VTUu5-jHQaFSZelTinnwxHFzBr_3CaXWJat5n4Lt6cc2H3-NIgYg96gcweuNqPjIzUSEfC1u3yU00lYhrtjeG', 'BBPwkaUbYEBhAjSokJJiRaNe2OypPtIV4xv3p7Q4Y6UfHQFHPeUeddSMtfPGg8dAKEIVo8EHTrmuZfs9Pb93Ruc='),
(2, 2, 'O', 'IVcpCqXoJwQNAbvdGIKviQ==', 'aes128gcm', 'https://fcm.googleapis.com/fcm/send/df_Y8bzkuJg:APA91bFTuOtcYXIn1JUpdm97xO1NsoCoqu_Gyp_quHinYWbCCCvcNg1htSy1wHGb7qQuuXnS9RbuRYdgEEnUHTsngOsCWE9Xa5eqW5Xz4LxhHirwBmkt2IjdGxFJroPp6137vxO1xiGK', 'BLqKzVZlcwZDxHQDxHblp1qIS/RPpHKBYfZ4VDxnkqGF+Q7HYAOwCOKtgzrZ5DJ2MLyrg6qzuKVjOQDuhbF7wCc=');

-- --------------------------------------------------------

--
-- Table structure for table `push_subscriptions`
--

CREATE TABLE `push_subscriptions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `subscribable_type` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `subscribable_id` bigint(20) UNSIGNED NOT NULL,
  `endpoint` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `public_key` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `auth_token` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `content_encoding` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `reasons`
--

CREATE TABLE `reasons` (
  `id` int(10) UNSIGNED NOT NULL,
  `reason` text COLLATE utf8_unicode_ci,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `reasons`
--

INSERT INTO `reasons` (`id`, `reason`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 'No fuel', NULL, '2021-11-20 07:03:46', '2021-11-20 07:03:46'),
(2, 'Tire punctured', NULL, '2021-11-20 07:03:46', '2021-11-20 07:03:46');

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `booking_id` int(11) DEFAULT NULL,
  `driver_id` int(11) DEFAULT NULL,
  `ratings` double(8,2) DEFAULT NULL,
  `review_text` text COLLATE utf8_unicode_ci,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'Super Admin', 'web', '2021-11-20 07:04:28', '2021-11-20 07:04:28'),
(2, 'Admin', 'web', '2021-11-20 07:04:36', '2021-11-20 07:04:36'),
(5, 'Office Staff', 'web', '2025-04-27 19:30:27', '2025-04-27 19:30:27'),
(6, 'Population Control', 'web', '2025-04-28 23:31:46', '2025-04-28 23:31:46'),
(15, 'Sarpanch', 'web', '2025-04-30 03:54:05', '2025-04-30 03:54:05'),
(16, 'RTO', 'web', '2025-04-30 04:01:06', '2025-04-30 04:01:06');

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `role_has_permissions`
--

INSERT INTO `role_has_permissions` (`permission_id`, `role_id`) VALUES
(1, 1),
(2, 1),
(3, 1),
(4, 1),
(5, 1),
(6, 1),
(7, 1),
(8, 1),
(9, 1),
(10, 1),
(11, 1),
(12, 1),
(13, 1),
(14, 1),
(15, 1),
(16, 1),
(17, 1),
(18, 1),
(19, 1),
(20, 1),
(21, 1),
(22, 1),
(23, 1),
(24, 1),
(25, 1),
(26, 1),
(27, 1),
(28, 1),
(29, 1),
(30, 1),
(31, 1),
(32, 1),
(33, 1),
(34, 1),
(35, 1),
(36, 1),
(37, 1),
(38, 1),
(39, 1),
(40, 1),
(41, 1),
(42, 1),
(43, 1),
(44, 1),
(45, 1),
(46, 1),
(47, 1),
(48, 1),
(49, 1),
(50, 1),
(51, 1),
(52, 1),
(53, 1),
(54, 1),
(55, 1),
(56, 1),
(57, 1),
(58, 1),
(59, 1),
(60, 1),
(61, 1),
(62, 1),
(63, 1),
(64, 1),
(65, 1),
(66, 1),
(67, 1),
(68, 1),
(69, 1),
(70, 1),
(71, 1),
(72, 1),
(73, 1),
(74, 1),
(75, 1),
(76, 1),
(77, 1),
(78, 1),
(79, 1),
(80, 1),
(81, 1),
(82, 1),
(83, 1),
(84, 1),
(85, 1),
(86, 1),
(87, 1),
(88, 1),
(89, 1),
(90, 1),
(91, 1),
(92, 1),
(93, 1),
(94, 1),
(95, 1),
(96, 1),
(97, 1),
(98, 1),
(99, 1),
(100, 1),
(101, 1),
(102, 1),
(103, 1),
(104, 1),
(105, 1),
(106, 1),
(107, 1),
(108, 1),
(109, 1),
(110, 1),
(111, 1),
(112, 1),
(113, 1),
(114, 1),
(115, 1),
(116, 1),
(117, 1),
(118, 1),
(119, 1),
(120, 1),
(121, 1),
(122, 1),
(123, 1),
(124, 1),
(125, 1),
(126, 1),
(127, 1),
(128, 1),
(129, 1),
(130, 1),
(131, 1),
(132, 1),
(133, 1),
(134, 1),
(135, 1),
(1, 2),
(2, 2),
(3, 2),
(4, 2),
(41, 2),
(42, 2),
(43, 2),
(44, 2),
(61, 2),
(62, 2),
(63, 2),
(64, 2),
(81, 2),
(82, 2),
(83, 2),
(84, 2),
(101, 2),
(102, 2),
(103, 2),
(104, 2),
(111, 2),
(112, 2),
(113, 2),
(114, 2),
(129, 2),
(134, 2),
(96, 5),
(97, 5),
(98, 5),
(99, 5),
(101, 6),
(102, 6),
(103, 6),
(104, 6),
(81, 15),
(82, 15),
(83, 15),
(84, 15),
(41, 16),
(42, 16),
(43, 16),
(44, 16);

-- --------------------------------------------------------

--
-- Table structure for table `service_items`
--

CREATE TABLE `service_items` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `description` text COLLATE utf8_unicode_ci,
  `time_interval` varchar(255) COLLATE utf8_unicode_ci DEFAULT 'off',
  `overdue_time` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `overdue_unit` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `meter_interval` varchar(255) COLLATE utf8_unicode_ci DEFAULT 'off',
  `overdue_meter` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `show_time` varchar(255) COLLATE utf8_unicode_ci DEFAULT 'off',
  `duesoon_time` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `duesoon_unit` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `show_meter` varchar(255) COLLATE utf8_unicode_ci DEFAULT 'off',
  `duesoon_meter` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `service_items`
--

INSERT INTO `service_items` (`id`, `user_id`, `description`, `time_interval`, `overdue_time`, `overdue_unit`, `meter_interval`, `overdue_meter`, `show_time`, `duesoon_time`, `duesoon_unit`, `show_meter`, `duesoon_meter`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'Change oil', 'on', '60', 'day(s)', 'off', NULL, 'on', '2', 'day(s)', 'off', NULL, '2025-04-29 01:15:28', '2021-11-20 07:03:53', '2025-04-29 01:15:28'),
(2, 2, 'Sunita Devi', NULL, 'Village Chief', NULL, NULL, '+91 91234 56789', NULL, NULL, NULL, NULL, NULL, NULL, '2025-04-29 01:15:13', '2025-04-29 01:15:13'),
(3, 2, 'Ramesh Yadav', NULL, 'Deputy Village Chief', NULL, NULL, '9876543210', NULL, NULL, NULL, NULL, NULL, NULL, '2025-04-29 01:17:24', '2025-04-29 01:17:24'),
(4, 2, 'Sunita Devi', NULL, 'Panchayat Secretary', NULL, NULL, '+91 91234 56789', NULL, NULL, NULL, NULL, NULL, NULL, '2025-04-29 01:17:48', '2025-04-29 01:17:48'),
(5, 2, 'Ramesh Yadav', NULL, 'Accountant', NULL, NULL, '9876543210', NULL, NULL, NULL, NULL, NULL, NULL, '2025-04-29 01:18:09', '2025-04-29 01:18:09'),
(6, 2, 'Laxmi Kumari', NULL, 'ASHA Worker', NULL, NULL, '9123456789', NULL, NULL, NULL, NULL, NULL, NULL, '2025-04-29 01:18:28', '2025-04-29 01:18:28'),
(7, 2, 'Sunita Sharma', NULL, 'Chief Medical Officer (CMO)', NULL, NULL, '9871234567', NULL, NULL, NULL, NULL, NULL, NULL, '2025-04-29 01:18:56', '2025-04-29 01:18:56'),
(8, 2, 'Mohan Das', NULL, 'Power Office (Electricity Office)', NULL, NULL, '9871234567', NULL, NULL, NULL, NULL, NULL, NULL, '2025-04-29 01:30:35', '2025-04-29 01:30:35'),
(9, 2, 'Amit Kumar', NULL, 'District Magistrate (DM)', NULL, NULL, '9876543210', NULL, NULL, NULL, NULL, NULL, NULL, '2025-04-29 01:31:09', '2025-04-29 01:31:09'),
(10, 2, 'Rajesh Singh', NULL, 'Superintendent of Police (SP)', NULL, NULL, '9876543210', NULL, NULL, NULL, NULL, NULL, NULL, '2025-04-29 01:31:26', '2025-04-29 01:31:26'),
(11, 2, 'Sunita Sharma', NULL, 'Chief Medical Officer (CMO)', NULL, NULL, '9876543210', NULL, NULL, NULL, NULL, NULL, NULL, '2025-04-29 01:31:41', '2025-04-29 01:31:41'),
(12, 2, 'Manoj Verma', NULL, 'District Education Officer (DEO)', NULL, NULL, '9988776655', NULL, NULL, NULL, NULL, NULL, NULL, '2025-04-29 01:32:01', '2025-04-29 01:32:01'),
(13, 2, 'Priya Desai', NULL, 'Block Development Officer (BDO)', NULL, NULL, '9090909090', NULL, NULL, NULL, NULL, NULL, NULL, '2025-04-29 01:32:20', '2025-04-29 01:32:20'),
(14, 2, 'Srijan', NULL, 'Primary School Teacher', NULL, NULL, '9999999999', NULL, NULL, NULL, NULL, NULL, NULL, '2025-04-30 05:00:46', '2025-04-30 05:00:46');

-- --------------------------------------------------------

--
-- Table structure for table `service_reminder`
--

CREATE TABLE `service_reminder` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `vehicle_id` int(11) DEFAULT NULL,
  `service_id` int(11) DEFAULT NULL,
  `last_date` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `last_meter` int(11) DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` int(10) UNSIGNED NOT NULL,
  `label` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `value` longtext COLLATE utf8_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `label`, `name`, `value`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Website Name', 'app_name', 'My Village', '2021-11-20 07:03:56', '2021-11-22 23:03:02', NULL),
(2, 'Business Address 1', 'badd1', 'Online Truck Booking', '2021-11-20 07:03:56', '2021-11-22 23:03:03', NULL),
(3, 'Business Address 2', 'badd2', 'Transportation Services', '2021-11-20 07:03:56', '2021-11-22 23:03:03', NULL),
(4, 'Email Address', 'email', 'cs@MyVillage.co.in', '2021-11-20 07:03:56', '2021-11-22 23:03:03', NULL),
(5, 'City', 'city', 'Vilaspur', '2021-11-20 07:03:56', '2021-11-22 23:03:03', NULL),
(6, 'State', 'state', 'Chattisgarh', '2021-11-20 07:03:56', '2021-11-22 23:03:03', NULL),
(7, 'Country', 'country', 'India', '2021-11-20 07:03:56', '2021-11-22 23:03:03', NULL),
(8, 'Distence Format', 'dis_format', 'km', '2021-11-20 07:03:56', '2021-11-22 23:03:03', NULL),
(9, 'Language', 'language', 'English-en', '2021-11-20 07:03:57', '2021-11-22 23:03:04', NULL),
(10, 'Currency', 'currency', '₹', '2021-11-20 07:03:57', '2021-11-22 23:03:04', NULL),
(11, 'Tax No', 'tax_no', 'ABCD8735XXX', '2021-11-20 07:03:57', '2021-11-22 23:03:04', NULL),
(12, 'Invoice Text', 'invoice_text', 'Etsy doostang zoodles disqus groupon greplin oooj voxy zoodles, weebly ning heekya handango imeem plugg dopplr jibjab, movity jajah plickers sifteo edmodo ifttt zimbra.', '2021-11-20 07:03:57', '2021-11-22 23:03:04', NULL),
(13, 'Small Logo', 'icon_img', 'logo-40.png', '2021-11-20 07:03:57', '2021-11-20 07:03:57', NULL),
(14, 'Main Logo', 'logo_img', 'logo.png', '2021-11-20 07:03:57', '2021-11-20 07:03:57', NULL),
(15, 'Time Interval', 'time_interval', '30', '2021-11-20 07:03:57', '2021-11-22 23:03:04', NULL),
(16, 'Tax Charge', 'tax_charge', 'null', '2021-11-20 07:03:57', '2021-11-22 23:03:05', NULL),
(17, 'Fuel Unit', 'fuel_unit', 'gallon', '2021-11-20 07:03:57', '2021-11-22 23:03:04', NULL),
(18, 'Date Format', 'date_format', 'd-m-Y', '2021-11-20 07:03:57', '2021-11-22 23:03:04', NULL),
(19, 'Website Footer', 'web_footer', '<p><span style=\"font-size: 16px;\">© MyVillage LLP 2025. All Rights Reserved.&nbsp;<span class=\"vertical-spacer d-none d-lg-inline\">|</span>&nbsp;Powered By&nbsp;</span><a href=\"#\" target=\"_blank\" class=\"link\"><span style=\"font-size: 16px;\">MyVillage</span></a></p>', '2021-11-20 07:03:57', '2021-11-22 23:03:04', NULL),
(20, 'Fuel enable for Driver', 'fuel_enable_driver', '1', '2021-11-20 07:03:57', '2021-11-22 23:03:05', NULL),
(21, 'Income enable for Driver', 'income_enable_driver', '1', '2021-11-20 07:03:57', '2021-11-22 23:03:05', NULL),
(22, 'Expense enable for Driver', 'expense_enable_driver', '1', '2021-11-20 07:03:57', '2021-11-22 23:03:05', NULL),
(23, 'traccar_enable', 'traccar_enable', '1', '2021-11-20 07:03:57', '2021-11-22 23:03:05', NULL),
(24, 'traccar_username', 'traccar_username', '', '2021-11-20 07:03:57', '2021-11-22 23:03:05', NULL),
(25, 'traccar_password', 'traccar_password', '', '2021-11-20 07:03:57', '2021-11-22 23:03:05', NULL),
(26, 'traccar_server_link', 'traccar_server_link', '', '2021-11-20 07:03:57', '2021-11-22 23:03:05', NULL),
(27, 'traccar_map_key', 'traccar_map_key', '', '2021-11-20 07:03:57', '2021-11-22 23:03:05', NULL),
(28, 'vehicle_interval', 'vehicle_interval', '45', '2021-11-20 07:03:57', '2021-11-22 23:03:05', NULL),
(29, 'driver_interval', 'driver_interval', '60', '2021-11-20 07:03:57', '2021-11-22 23:03:05', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `team`
--

CREATE TABLE `team` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `details` text COLLATE utf8_unicode_ci,
  `designation` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `image` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `team`
--

INSERT INTO `team` (`id`, `name`, `details`, `designation`, `image`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Elliot Hirthe', 'Lorem ipsum dolor, sit amet consectetur adipisicing elit. Temporibus neque est nemo et ipsum fugiat, ab facere adipisci. Aliquam quibusdam molestias quisquam distinctio? Culpa, voluptatem voluptates exercitationem sequi velit quaerat.', 'Owner', NULL, '2021-11-20 07:03:45', '2021-11-20 07:03:45', NULL),
(2, 'Kathlyn Wisoky IV', 'Lorem ipsum dolor, sit amet consectetur adipisicing elit. Temporibus neque est nemo et ipsum fugiat, ab facere adipisci. Aliquam quibusdam molestias quisquam distinctio? Culpa, voluptatem voluptates exercitationem sequi velit quaerat.', 'Owner', NULL, '2021-11-20 07:03:45', '2021-11-20 07:03:45', NULL),
(3, 'Prof. Juliana Mante', 'Lorem ipsum dolor, sit amet consectetur adipisicing elit. Temporibus neque est nemo et ipsum fugiat, ab facere adipisci. Aliquam quibusdam molestias quisquam distinctio? Culpa, voluptatem voluptates exercitationem sequi velit quaerat.', 'Owner', NULL, '2021-11-20 07:03:45', '2021-11-20 07:03:45', NULL),
(4, 'Deron Ortiz', 'Lorem ipsum dolor, sit amet consectetur adipisicing elit. Temporibus neque est nemo et ipsum fugiat, ab facere adipisci. Aliquam quibusdam molestias quisquam distinctio? Culpa, voluptatem voluptates exercitationem sequi velit quaerat.', 'Owner', NULL, '2021-11-20 07:03:45', '2021-11-20 07:03:45', NULL),
(5, 'Dr. Jailyn Feil', 'Lorem ipsum dolor, sit amet consectetur adipisicing elit. Temporibus neque est nemo et ipsum fugiat, ab facere adipisci. Aliquam quibusdam molestias quisquam distinctio? Culpa, voluptatem voluptates exercitationem sequi velit quaerat.', 'Owner', NULL, '2021-11-20 07:03:45', '2021-11-20 07:03:45', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `testimonials`
--

CREATE TABLE `testimonials` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `details` text COLLATE utf8_unicode_ci,
  `image` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `testimonials`
--

INSERT INTO `testimonials` (`id`, `name`, `details`, `image`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Dahlia Goldner', 'Lorem ipsum dolor sit amet, consectetur adipisicing elit. Amet animi doloribus, repudiandae iusto magnam soluta voluptates, expedita aspernatur consectetur! Ex fugit ducimus itaque, quibusdam nemo in animi quae libero repellendus!', NULL, '2021-11-20 07:03:45', '2021-11-20 07:03:45', NULL),
(2, 'Franz Stokes', 'Lorem ipsum dolor sit amet, consectetur adipisicing elit. Amet animi doloribus, repudiandae iusto magnam soluta voluptates, expedita aspernatur consectetur! Ex fugit ducimus itaque, quibusdam nemo in animi quae libero repellendus!', NULL, '2021-11-20 07:03:45', '2021-11-20 07:03:45', NULL),
(3, 'Albert Gleason', 'Lorem ipsum dolor sit amet, consectetur adipisicing elit. Amet animi doloribus, repudiandae iusto magnam soluta voluptates, expedita aspernatur consectetur! Ex fugit ducimus itaque, quibusdam nemo in animi quae libero repellendus!', NULL, '2021-11-20 07:03:45', '2021-11-20 07:03:45', NULL),
(4, 'Vanessa Bechtelar PhD', 'Lorem ipsum dolor sit amet, consectetur adipisicing elit. Amet animi doloribus, repudiandae iusto magnam soluta voluptates, expedita aspernatur consectetur! Ex fugit ducimus itaque, quibusdam nemo in animi quae libero repellendus!', NULL, '2021-11-20 07:03:45', '2021-11-20 07:03:45', NULL),
(5, 'Adah Rau', 'Lorem ipsum dolor sit amet, consectetur adipisicing elit. Amet animi doloribus, repudiandae iusto magnam soluta voluptates, expedita aspernatur consectetur! Ex fugit ducimus itaque, quibusdam nemo in animi quae libero repellendus!', NULL, '2021-11-20 07:03:45', '2021-11-20 07:03:45', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `twilio_settings`
--

CREATE TABLE `twilio_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `value` longtext COLLATE utf8_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `twilio_settings`
--

INSERT INTO `twilio_settings` (`id`, `name`, `value`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'sid', '', '2021-11-20 07:04:11', '2021-11-20 07:04:11', NULL),
(2, 'token', '', '2021-11-20 07:04:11', '2021-11-20 07:04:11', NULL),
(3, 'from', '', '2021-11-20 07:04:11', '2021-11-20 07:04:11', NULL),
(4, 'customer_message', '', '2021-11-20 07:04:11', '2021-11-20 07:04:11', NULL),
(5, 'driver_message', '', '2021-11-20 07:04:11', '2021-11-20 07:04:11', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `name` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `email` varchar(95) COLLATE utf8_unicode_ci DEFAULT NULL,
  `password` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `user_type` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `group_id` int(11) DEFAULT NULL,
  `api_token` varchar(60) COLLATE utf8_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `user_id`, `name`, `email`, `password`, `user_type`, `group_id`, `api_token`, `remember_token`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 'Super Administrator', 'master@admin.com', '$2y$10$oRVwGqjS7RT.ae9rLPlbwevOJz88d7mUuDE1vPtWEsHBevanPCq6q', 'S', NULL, 'vNjY40dy2vWTYJqPfsOGRW331lIU8OY2qfUrqL5Oo4RTxnIvsxT9ZVIHlXFv', NULL, '2021-11-20 07:03:48', '2021-11-20 07:03:48', NULL),
(2, 1, 'User One', 'user1@admin.com', '$2y$10$0yL5QM7IVdb3B6FUi3m2HugbnC5VK2HncZR0VGr1cvsSEV/Nc/pc.', 'O', 1, '1TxP6fg9WPYmPse2PaRggJUAyt0De9xOYUivQeiSC0N92GYEFVOviNfQq6Qk', NULL, '2021-11-20 07:03:48', '2021-11-20 07:03:48', NULL),
(3, 1, 'User Two', 'user2@admin.com', '$2y$10$JPAnaeoH1aw5NIoomGPHyOi03VVOl0y6/iU4Po0Q/d8HaKsOpoPK.', 'O', 1, 'dLlOOjzxTrYzA2N9IEJeduRXnpLwrARmnaXvwbtLtPCFgpcZgeYIfErCQ6ja', NULL, '2021-11-20 07:03:48', '2021-11-20 07:03:48', NULL),
(4, 1, 'Customer One', 'customer1@gmail.com', '$2y$10$bt3dPDa3tHjUkB.IDINUM.1lqfLy.3M.TTd2qVWDqF5P3wCrVlpLq', 'C', NULL, 'TuaPjW443femKIauadpE0VskcpvSwBke0dsS39YeOaiAAkS8rsek1vuXx9F3', NULL, '2021-11-20 07:03:49', '2021-11-20 07:03:49', NULL),
(5, 1, 'Customer Two', 'customer2@gmail.com', '$2y$10$tMH0pfSWraNZLp1.nGhhDOMPhyxjC.tNykK6eXxg88CEZF0Zm.mdW', 'C', NULL, '0G1fjlmammOVOA7hxpsXAtw0Wp1oWLPC2xCxrCQoqS14m0U2d26sGHw15LuX', NULL, '2021-11-20 07:03:49', '2021-11-20 07:03:49', NULL),
(6, 1, 'Mariah Bahringer', '1745403329_deletednbode@example.net', '$2y$10$mRsCYSZSMw0lAle/kxMjGODZ6nt/G3FzB75AUWsTKb7jdq9KXL9ny', 'D', NULL, '4vyb77kPNaiMyuPG63WUFctB2G3NPjPx1kgafzjBOWWnhEsVS8rScIg7s98O', '5aN4c0pRUd', '2021-11-20 07:04:12', '2025-04-23 04:45:29', '2025-04-23 04:45:29'),
(7, 1, 'Leland Schuppe', '1745403324_deletedoabshire@example.org', '$2y$10$8xlqNIYjbsuuTrMho/4AieRd4AO8XFKL0UpO9L1c/4REs40OlSCXS', 'D', NULL, 'rDQOs9u7J4HX9gRG9ba6SHpDfpcpNqxmKVuZmhgGAc9EK1Zbfs60cBepetsr', 'yX9YRQfvBJ', '2021-11-20 07:04:13', '2025-04-23 04:45:24', '2025-04-23 04:45:24'),
(8, 1, 'Noelle Stafford', '1745403319_deletedkedim@mailinator.com', '$2y$10$3x2u23rUc0eqJNqqPO7yNutR/wUZb9CAk97oI2OWVTrlDWexPfyfm', 'D', NULL, 'pN1iP2z5R3KnjTtk2QiJHES7saG5MvxswgHjCaCu9Ob2CR32is6dD98c0txL', NULL, '2021-11-22 23:01:58', '2025-04-23 04:45:19', '2025-04-23 04:45:19'),
(9, 2, 'kamal pandey', 'kamal@yopmail.com', '$2y$10$Dl9lR/b.BVK40WFgPrEXqu7bQfD7UfglDyq.vunM6msgrEmNesykm', 'O', 1, 'XP7HxNcMBuQDPOV7b9DBiNUhivoJkK3QGHvDiNr6rdmhn4R6sjuaRbHPlOZz', NULL, '2025-04-28 23:32:17', '2025-04-28 23:32:17', NULL),
(10, 2, 'New Kamal Test', '1745915593_deletedkamal1@yopmail.com', '$2y$10$nSPamYE9U9ikrUwZ0KdEse.Kz8QXI6wgFb.FXUhNRpx7LaeNT0.Au', 'O', 1, 'hSj31JVS4mXuIAiKiVJe1UDwoG54zx5E9CFHcA3iVEYmpX8P9U8kscP1kmuI', NULL, '2025-04-28 23:35:03', '2025-04-29 03:03:13', '2025-04-29 03:03:13'),
(11, 2, 'Baba Programmer', 'bp@gmail.com', '$2y$10$fbSTqJFi.SaObWSpt2jsJuKxRpcJH1e6q9HV0lI9uwnO4cSHZiNGu', 'O', 1, 'zYpXBWS3XXNn4F0gVjX22NCki3MXXEt0WXETduvv1q1YlM9oFC6UStbsxCQc', NULL, '2025-04-29 05:56:23', '2025-04-29 05:56:23', NULL),
(12, 2, 'Kamal PAndey', '1746004669_deletedkp@gmail.com', '$2y$10$dng2CPLXhtfkJcF.Nm2vU.MUIdwj3iDsf2lyG5xI2ATf7JwlucP2S', 'O', 1, '2778hzs9tSI8O6B7JeLYpmJC4mmnJrPDjTbXOW7oFkWjtILOkOIdh9jKxGo3', NULL, '2025-04-30 03:16:03', '2025-04-30 03:47:49', '2025-04-30 03:47:49'),
(13, 2, 'Sonti Tripathi', 'sonti@gmail.com', '$2y$10$6vj7I8T6x65jIX4he8nbYuWBfhQ1DEyrE53be6mHdN9knOZMrpIQO', 'O', 1, 'DL4IgblquiIJhYuovvXweMghz7Ae7MuTdgDutgMShcJ0Y8Kds0jGH9M0LejS', NULL, '2025-04-30 03:41:22', '2025-04-30 03:41:22', NULL),
(14, 2, 'Kamal pandey', '1746004949_deletedkp@gmail.com', '$2y$10$0spyg/j4nC4Vfz6Q2eLZ9OcrPAKokDvRRZO6iE22R9XgbWvflEZtK', 'O', 1, 'uZARSMnShnyeg76IDlLjJSDY9vCRZLJ9Wv0WHYvbzwAebcJTqsMI7DOEKR2e', NULL, '2025-04-30 03:48:13', '2025-04-30 03:52:29', '2025-04-30 03:52:29'),
(15, 2, 'Suresh pandey', 'sp@gmail.com', '$2y$10$J4nX5NK4r/8hX7LNKkOVlOl2jLEYsvW8fqWH5BE5rGzAqqParSmsa', 'O', 1, 'zaz2GYypNtMOgLG3uhexVkwks29z2L4U007EVbaGZTYr00paP1WyqJ2jSQRW', NULL, '2025-04-30 03:55:11', '2025-04-30 03:55:11', NULL),
(16, 2, 'Munesh Shukla', 'mn@gmail.com', '$2y$10$H8GmNgN3.HvIqmqtK5P99eSPNfQe3J2780LDsBJLpGsJkEnwbGSUe', 'O', 1, 'q3mkG0KEwOzUJyEVtECVzOB5cg4QV0H2JSWBcysPhBPJkk0G7Qc1IgAn0vM3', NULL, '2025-04-30 04:02:07', '2025-04-30 04:02:07', NULL),
(17, 2, 'Surendra Singh', 'sp2@gmail.com', '$2y$10$GfBHr4iiV/k8dRrnWUUq0OMZtwDF4WKJ/0Vgub0ehq495U2Mdd1Fy', 'O', 1, '0nPhHeM0SAKFwg1rQfiyTQZ6ftY30htt7FR88xfby8wcCR6ALAdQCg5Vbf3s', NULL, '2025-04-30 05:07:15', '2025-04-30 05:09:46', NULL),
(18, 2, 'Kuntu Singh', 'kuntu@gmail.com', '$2y$10$hBnWi5XiEiAtU7gQ2Hlnh.nK6msbcoiSjZVxJuxeGQIZp/i8KY0be', 'O', 1, 'kML7ZiojYmhzmjDmXnW0ITfZwZcC7Q9byiqMAAyNQUBvWmVgXTa8M3grHgWs', NULL, '2025-04-30 05:24:26', '2025-04-30 06:38:31', NULL),
(19, 2, 'Arpit Singh', 'arpit@gmail.com', '$2y$10$G5aW57pR1QJwy3cvcLABJOLrsF6xh/XEirJdCStm6roXq2o.Nl5pm', 'O', 1, 'IXZZAJFnN5mipMEDtSP0kYUKgOXxbu6lwl8Jl8AxMfHLbKLhtjkcArQiyWfc', NULL, '2025-04-30 06:12:01', '2025-04-30 06:12:01', NULL),
(20, 2, 'Kripa Singh', 'krip@gmail.com', '$2y$10$8BjltSghCRq5QickHfwQfe7q5lBRFky8viyaAEGJkDI7QRmKPSjgu', 'O', 1, 'x38kaP2Jys4puw9ZOqnSNbijdDFiQkRbdTM0r3u6NYpHnjzPct3Ds8ZlV0UL', NULL, '2025-04-30 06:44:20', '2025-04-30 06:44:20', NULL),
(21, 2, 'Ghanshyam Sharma', 'ghan@gmail.com', '$2y$10$YNJmvffMoqK8Ls.jwC5x7.qgn7z/fbpmAbs8c522u16ZZE.SCJXfi', 'O', 1, 'oc0fmL2TM3u3AU6JmsXn8juyJcccYik6Rkp3P6Q4MG7Hg8IPKxBFOmT3hPZQ', NULL, '2025-04-30 23:28:23', '2025-04-30 23:28:23', NULL),
(22, 2, 'alias ansari', 'alias@gmail.com', '$2y$10$BTcKTcq6l92e1ZRC0qBt7OY7.JWmeq9yGhNfZdIleLFr7vWX2Ncw2', 'O', 1, 'Y8wix0mCxhIrxzyHssc2HbfZO138atq01zaYFCbbn0y9iqaMvelD8ypYzdl6', NULL, '2025-05-01 00:34:15', '2025-05-01 00:34:15', NULL),
(23, 2, 'Surat Singh', 'surat@gmail.com', '$2y$10$fUbLum2f2zYuOQjFPwKYvexByXW5vLUtq0B0xH1B.OD8grybxO.8a', 'O', 1, 'RZj5jeYp1VZrDVNIpjGkIZhXh8Q1ZqW75AKsybZf6EiN5EseOamuZ6kjSbSL', NULL, '2025-05-01 00:38:49', '2025-05-01 00:38:49', NULL),
(24, 2, 'sujit sinngh', 'sujit@gmail.com', '$2y$10$EcCymmnGajMLZSihZe6ag.w9afDAJD10QOEKqAJhtqd8Ng/yY/zK.', 'O', 1, 'Q8LP2cOntrRVM9SOE1dql3lQYbwVLqWluWEyO537lUC6nydCJ6TvWSNmVzCw', NULL, '2025-05-01 01:49:12', '2025-05-01 01:49:12', NULL),
(25, 2, 'anil singh', 'anil@gmail.com', '$2y$10$Jh7P3tGfqk87R4Vu3kzsGu203oxESLJWkh9QlpNP5R3VMYqYJx/8u', 'O', 1, 'v790cHHE3ucSQzHqh2dwhbxkhxBdC6am2VHZYRm5YPgJB5CBLD5MTITlpqRr', NULL, '2025-05-01 01:53:32', '2025-05-01 01:53:32', NULL),
(26, 2, 'Rajeshwar Parihar', 'raj@gmail.com', '$2y$10$eBvpLpVjLdlUmNKXvujcJeDwh.Qw6fZyVIhJR4aI2o.bZrIDdtkZi', 'O', 1, 'bIOD8E7tQijIG9tuJG7w7DWmMbqizfBQP6yJn4kulnFDYTYUwitIiA6oVn7F', NULL, '2025-06-07 04:18:10', '2025-06-07 04:18:10', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users_meta`
--

CREATE TABLE `users_meta` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `type` varchar(255) COLLATE utf8_unicode_ci NOT NULL DEFAULT 'null',
  `key` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `value` text COLLATE utf8_unicode_ci,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `users_meta`
--

INSERT INTO `users_meta` (`id`, `user_id`, `type`, `key`, `value`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'string', 'profile_image', 'no-user.jpg', NULL, '2021-11-20 07:03:48', '2021-11-20 07:03:48'),
(2, 1, 'string', 'module', 'a:15:{i:0;i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:5;i:5;i:6;i:6;i:7;i:7;i:8;i:8;i:9;i:9;i:10;i:10;i:11;i:12;i:12;i:13;i:13;i:14;i:14;i:15;}', NULL, '2021-11-20 07:03:48', '2021-11-20 07:03:48'),
(3, 2, 'string', 'module', 'a:15:{i:0;i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:5;i:5;i:6;i:6;i:7;i:7;i:8;i:8;i:9;i:9;i:10;i:10;i:11;i:12;i:12;i:13;i:13;i:14;i:14;i:15;}', NULL, '2021-11-20 07:03:48', '2021-11-20 07:03:48'),
(4, 3, 'string', 'module', 'a:15:{i:0;i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:5;i:5;i:6;i:6;i:7;i:7;i:8;i:8;i:9;i:9;i:10;i:10;i:11;i:12;i:12;i:13;i:13;i:14;i:14;i:15;}', NULL, '2021-11-20 07:03:48', '2021-11-20 07:03:48'),
(5, 4, 'string', 'first_name', 'Customer', NULL, '2021-11-20 07:03:49', '2021-11-20 07:03:49'),
(6, 4, 'string', 'last_name', 'One', NULL, '2021-11-20 07:03:49', '2021-11-20 07:03:49'),
(7, 4, 'string', 'address', 'chandigarh', NULL, '2021-11-20 07:03:49', '2025-04-23 04:48:10'),
(8, 4, 'string', 'mobno', '99876543210', NULL, '2021-11-20 07:03:49', '2025-04-23 04:48:10'),
(9, 4, 'string', 'gender', '0', NULL, '2021-11-20 07:03:49', '2025-04-23 04:48:10'),
(10, 5, 'string', 'first_name', 'Customer', NULL, '2021-11-20 07:03:49', '2021-11-20 07:03:49'),
(11, 5, 'string', 'last_name', 'Two', NULL, '2021-11-20 07:03:49', '2021-11-20 07:03:49'),
(12, 5, 'string', 'address', 'Mohali, India', NULL, '2021-11-20 07:03:49', '2025-04-23 04:48:29'),
(13, 5, 'string', 'mobno', '987654123', NULL, '2021-11-20 07:03:49', '2025-04-23 04:48:29'),
(14, 5, 'string', 'gender', '1', NULL, '2021-11-20 07:03:49', '2025-04-23 04:48:29'),
(15, 6, 'string', 'first_name', 'Mariah', '2025-04-23 04:45:29', '2021-11-20 07:04:13', '2025-04-23 04:45:29'),
(16, 6, 'string', 'last_name', 'Bahringer', '2025-04-23 04:45:29', '2021-11-20 07:04:13', '2025-04-23 04:45:29'),
(17, 6, 'string', 'address', '842 Dicki Run\nPort Lewis, DC 61595-0469', '2025-04-23 04:45:29', '2021-11-20 07:04:13', '2025-04-23 04:45:29'),
(18, 6, 'string', 'phone', '03057119344690', '2025-04-23 04:45:29', '2021-11-20 07:04:13', '2025-04-23 04:45:29'),
(19, 6, 'string', 'issue_date', '2021-11-20', '2025-04-23 04:45:29', '2021-11-20 07:04:14', '2025-04-23 04:45:29'),
(20, 6, 'string', 'exp_date', '2022-01-20', '2025-04-23 04:45:29', '2021-11-20 07:04:14', '2025-04-23 04:45:29'),
(21, 6, 'string', 'start_date', '2021-11-20', '2025-04-23 04:45:29', '2021-11-20 07:04:14', '2025-04-23 04:45:29'),
(22, 6, 'string', 'end_date', '2021-12-20', '2025-04-23 04:45:29', '2021-11-20 07:04:14', '2025-04-23 04:45:29'),
(23, 6, 'integer', 'license_number', '256612', '2025-04-23 04:45:29', '2021-11-20 07:04:14', '2025-04-23 04:45:29'),
(24, 6, 'integer', 'contract_number', '5296', '2025-04-23 04:45:29', '2021-11-20 07:04:14', '2025-04-23 04:45:29'),
(25, 6, 'integer', 'emp_id', '5732787', '2025-04-23 04:45:29', '2021-11-20 07:04:14', '2025-04-23 04:45:29'),
(26, 7, 'string', 'first_name', 'Leland', '2025-04-23 04:45:24', '2021-11-20 07:04:14', '2025-04-23 04:45:24'),
(27, 7, 'string', 'last_name', 'Schuppe', '2025-04-23 04:45:24', '2021-11-20 07:04:14', '2025-04-23 04:45:24'),
(28, 7, 'string', 'address', '798 Ariel Causeway\nSouth Amirbury, GA 81164', '2025-04-23 04:45:24', '2021-11-20 07:04:14', '2025-04-23 04:45:24'),
(29, 7, 'string', 'phone', '04450210557668', '2025-04-23 04:45:24', '2021-11-20 07:04:14', '2025-04-23 04:45:24'),
(30, 7, 'string', 'issue_date', '2021-11-20', '2025-04-23 04:45:24', '2021-11-20 07:04:14', '2025-04-23 04:45:24'),
(31, 7, 'string', 'exp_date', '2022-01-20', '2025-04-23 04:45:24', '2021-11-20 07:04:14', '2025-04-23 04:45:24'),
(32, 7, 'string', 'start_date', '2021-11-20', '2025-04-23 04:45:24', '2021-11-20 07:04:14', '2025-04-23 04:45:24'),
(33, 7, 'string', 'end_date', '2021-12-20', '2025-04-23 04:45:24', '2021-11-20 07:04:14', '2025-04-23 04:45:24'),
(34, 7, 'integer', 'license_number', '812157', '2025-04-23 04:45:24', '2021-11-20 07:04:14', '2025-04-23 04:45:24'),
(35, 7, 'integer', 'contract_number', '7824', '2025-04-23 04:45:24', '2021-11-20 07:04:14', '2025-04-23 04:45:24'),
(36, 7, 'integer', 'emp_id', '4157602', '2025-04-23 04:45:24', '2021-11-20 07:04:15', '2025-04-23 04:45:24'),
(37, 6, 'integer', 'vehicle_id', '1', '2025-04-23 04:45:29', '2021-11-20 07:04:15', '2025-04-23 04:45:29'),
(38, 8, 'string', '_token', 'WmxrHtHiGbjZKGrmU10ipMeLfMppXKbHXTPrJMJl', '2025-04-23 04:45:19', '2021-11-22 23:01:58', '2025-04-23 04:45:19'),
(39, 8, 'string', 'is_active', '1', '2025-04-23 04:45:19', '2021-11-22 23:01:58', '2025-04-23 04:45:19'),
(40, 8, 'string', 'is_available', '0', '2025-04-23 04:45:19', '2021-11-22 23:01:58', '2025-04-23 04:45:19'),
(41, 8, 'string', 'first_name', 'Noelle', '2025-04-23 04:45:19', '2021-11-22 23:01:58', '2025-04-23 04:45:19'),
(42, 8, 'string', 'middle_name', 'Mona Rutledge', '2025-04-23 04:45:19', '2021-11-22 23:01:59', '2025-04-23 04:45:19'),
(43, 8, 'string', 'last_name', 'Stafford', '2025-04-23 04:45:19', '2021-11-22 23:01:59', '2025-04-23 04:45:19'),
(44, 8, 'string', 'vehicle_id', '2', '2025-04-23 04:45:19', '2021-11-22 23:01:59', '2025-04-23 04:45:19'),
(45, 8, 'string', 'address', 'Esse neque quos qui', '2025-04-23 04:45:19', '2021-11-22 23:01:59', '2025-04-23 04:45:19'),
(46, 8, 'string', 'email', 'kedim@mailinator.com', '2025-04-23 04:45:19', '2021-11-22 23:01:59', '2025-04-23 04:45:19'),
(47, 8, 'string', 'phone_code', '+49', '2025-04-23 04:45:19', '2021-11-22 23:01:59', '2025-04-23 04:45:19'),
(48, 8, 'string', 'phone', '869', '2025-04-23 04:45:19', '2021-11-22 23:01:59', '2025-04-23 04:45:19'),
(49, 8, 'string', 'emp_id', 'Nisi sit ab ea plac', '2025-04-23 04:45:19', '2021-11-22 23:01:59', '2025-04-23 04:45:19'),
(50, 8, 'string', 'contract_number', '533', '2025-04-23 04:45:19', '2021-11-22 23:02:00', '2025-04-23 04:45:19'),
(51, 8, 'string', 'license_number', '417', '2025-04-23 04:45:19', '2021-11-22 23:02:00', '2025-04-23 04:45:19'),
(52, 8, 'string', 'issue_date', '2020-02-19', '2025-04-23 04:45:19', '2021-11-22 23:02:00', '2025-04-23 04:45:19'),
(53, 8, 'string', 'exp_date', '2022-05-15', '2025-04-23 04:45:19', '2021-11-22 23:02:00', '2025-04-23 04:45:19'),
(54, 8, 'string', 'start_date', '2006-07-24', '2025-04-23 04:45:19', '2021-11-22 23:02:00', '2025-04-23 04:45:19'),
(55, 8, 'string', 'end_date', '2022-02-11', '2025-04-23 04:45:19', '2021-11-22 23:02:00', '2025-04-23 04:45:19'),
(56, 8, 'string', 'password', 'password', '2025-04-23 04:45:19', '2021-11-22 23:02:00', '2025-04-23 04:45:19'),
(57, 8, 'string', 'gender', '1', '2025-04-23 04:45:19', '2021-11-22 23:02:00', '2025-04-23 04:45:19'),
(58, 8, 'string', 'econtact', 'Et placeat excepteu', '2025-04-23 04:45:19', '2021-11-22 23:02:00', '2025-04-23 04:45:19'),
(59, 1, 'string', 'language', 'English-en', NULL, '2021-11-22 23:03:04', '2021-11-22 23:03:04'),
(60, 4, 'integer', 'login_status', '0', NULL, '2025-04-23 04:17:29', '2025-04-23 04:29:46'),
(61, 9, 'string', 'module', 'N;', NULL, '2025-04-28 23:32:17', '2025-04-28 23:32:17'),
(62, 9, 'NULL', 'language', NULL, NULL, '2025-04-28 23:32:17', '2025-04-28 23:32:17'),
(63, 9, 'string', 'first_name', 'kamal', NULL, '2025-04-28 23:32:17', '2025-04-28 23:32:17'),
(64, 9, 'string', 'last_name', 'pandey', NULL, '2025-04-28 23:32:17', '2025-04-28 23:32:17'),
(65, 10, 'string', 'module', 'N;', NULL, '2025-04-28 23:35:03', '2025-04-28 23:35:03'),
(66, 10, 'NULL', 'language', NULL, NULL, '2025-04-28 23:35:03', '2025-04-28 23:35:03'),
(67, 10, 'string', 'first_name', 'New Kamal', NULL, '2025-04-28 23:35:03', '2025-04-28 23:35:03'),
(68, 10, 'string', 'last_name', 'Test', NULL, '2025-04-28 23:35:03', '2025-04-28 23:35:03'),
(69, 11, 'string', 'module', 'N;', NULL, '2025-04-29 05:56:23', '2025-04-29 05:56:23'),
(70, 11, 'NULL', 'language', NULL, NULL, '2025-04-29 05:56:23', '2025-04-29 05:56:23'),
(71, 11, 'string', 'first_name', 'Baba', NULL, '2025-04-29 05:56:23', '2025-04-29 05:56:23'),
(72, 11, 'string', 'last_name', 'Programmer', NULL, '2025-04-29 05:56:23', '2025-04-29 05:56:23'),
(73, 11, 'string', 'profile_image', '3bf96b68-7a13-40ba-a19c-24f0819f7871.jpeg', NULL, '2025-04-29 05:56:24', '2025-04-29 05:56:24'),
(74, 12, 'string', 'module', 'N;', NULL, '2025-04-30 03:16:03', '2025-04-30 03:16:03'),
(75, 12, 'NULL', 'language', NULL, NULL, '2025-04-30 03:16:03', '2025-04-30 03:16:03'),
(76, 12, 'string', 'first_name', 'Kamal', NULL, '2025-04-30 03:16:03', '2025-04-30 03:16:03'),
(77, 12, 'string', 'last_name', 'PAndey', NULL, '2025-04-30 03:16:03', '2025-04-30 03:16:03'),
(78, 12, 'string', 'profile_image', '5e112662-d49b-4364-9d11-89b9b6b86097.jpeg', NULL, '2025-04-30 03:16:03', '2025-04-30 03:16:03'),
(79, 13, 'string', 'module', 'N;', NULL, '2025-04-30 03:41:22', '2025-04-30 03:41:22'),
(80, 13, 'NULL', 'language', NULL, NULL, '2025-04-30 03:41:22', '2025-04-30 03:41:22'),
(81, 13, 'string', 'first_name', 'Sonti', NULL, '2025-04-30 03:41:22', '2025-04-30 03:41:22'),
(82, 13, 'string', 'last_name', 'Tripathi', NULL, '2025-04-30 03:41:22', '2025-04-30 03:41:22'),
(83, 14, 'string', 'module', 'N;', NULL, '2025-04-30 03:48:13', '2025-04-30 03:48:13'),
(84, 14, 'NULL', 'language', NULL, NULL, '2025-04-30 03:48:13', '2025-04-30 03:48:13'),
(85, 14, 'string', 'first_name', 'Kamal', NULL, '2025-04-30 03:48:13', '2025-04-30 03:48:13'),
(86, 14, 'string', 'last_name', 'pandey', NULL, '2025-04-30 03:48:13', '2025-04-30 03:48:13'),
(87, 15, 'string', 'module', 'N;', NULL, '2025-04-30 03:55:11', '2025-04-30 03:55:11'),
(88, 15, 'NULL', 'language', NULL, NULL, '2025-04-30 03:55:11', '2025-04-30 03:55:11'),
(89, 15, 'string', 'first_name', 'Suresh', NULL, '2025-04-30 03:55:11', '2025-04-30 03:55:11'),
(90, 15, 'string', 'last_name', 'pandey', NULL, '2025-04-30 03:55:11', '2025-04-30 03:55:11'),
(91, 16, 'string', 'module', 'N;', NULL, '2025-04-30 04:02:07', '2025-04-30 04:02:07'),
(92, 16, 'NULL', 'language', NULL, NULL, '2025-04-30 04:02:07', '2025-04-30 04:02:07'),
(93, 16, 'string', 'first_name', 'Munesh', NULL, '2025-04-30 04:02:07', '2025-04-30 04:02:07'),
(94, 16, 'string', 'last_name', 'Shukla', NULL, '2025-04-30 04:02:07', '2025-04-30 04:02:07'),
(95, 17, 'string', 'module', 'N;', NULL, '2025-04-30 05:07:15', '2025-04-30 05:07:15'),
(96, 17, 'NULL', 'language', NULL, NULL, '2025-04-30 05:07:15', '2025-04-30 05:07:15'),
(97, 17, 'string', 'first_name', 'Surendra', NULL, '2025-04-30 05:07:15', '2025-04-30 05:07:15'),
(98, 17, 'string', 'last_name', 'Singh', NULL, '2025-04-30 05:07:15', '2025-04-30 05:07:15'),
(99, 18, 'string', 'module', 'N;', NULL, '2025-04-30 05:24:26', '2025-04-30 05:24:26'),
(100, 18, 'NULL', 'language', NULL, NULL, '2025-04-30 05:24:26', '2025-04-30 05:24:26'),
(101, 18, 'string', 'first_name', 'Kuntu', NULL, '2025-04-30 05:24:26', '2025-04-30 05:24:26'),
(102, 18, 'string', 'last_name', 'Singh', NULL, '2025-04-30 05:24:26', '2025-04-30 05:24:26'),
(103, 19, 'string', 'module', 'N;', NULL, '2025-04-30 06:12:01', '2025-04-30 06:12:01'),
(104, 19, 'NULL', 'language', NULL, NULL, '2025-04-30 06:12:01', '2025-04-30 06:12:01'),
(105, 19, 'string', 'first_name', 'Arpit', NULL, '2025-04-30 06:12:01', '2025-04-30 06:12:01'),
(106, 19, 'string', 'last_name', 'Singh', NULL, '2025-04-30 06:12:01', '2025-04-30 06:12:01'),
(107, 20, 'string', 'module', 'N;', NULL, '2025-04-30 06:44:20', '2025-04-30 06:44:20'),
(108, 20, 'NULL', 'language', NULL, NULL, '2025-04-30 06:44:20', '2025-04-30 06:44:20'),
(109, 20, 'string', 'first_name', 'Kripa', NULL, '2025-04-30 06:44:20', '2025-04-30 06:44:20'),
(110, 20, 'string', 'last_name', 'Singh', NULL, '2025-04-30 06:44:20', '2025-04-30 06:44:20'),
(111, 21, 'string', 'module', 'N;', NULL, '2025-04-30 23:28:23', '2025-04-30 23:28:23'),
(112, 21, 'NULL', 'language', NULL, NULL, '2025-04-30 23:28:23', '2025-04-30 23:28:23'),
(113, 21, 'string', 'first_name', 'Ghanshyam', NULL, '2025-04-30 23:28:23', '2025-04-30 23:28:23'),
(114, 21, 'string', 'last_name', 'Sharma', NULL, '2025-04-30 23:28:23', '2025-04-30 23:28:23'),
(115, 21, 'string', 'profile_image', '0ae834cb-4c08-47d4-9203-2b60cf1acfd1.jpeg', NULL, '2025-04-30 23:28:23', '2025-04-30 23:28:23'),
(116, 22, 'string', 'module', 'N;', NULL, '2025-05-01 00:34:15', '2025-05-01 00:34:15'),
(117, 22, 'NULL', 'language', NULL, NULL, '2025-05-01 00:34:15', '2025-05-01 00:34:15'),
(118, 22, 'string', 'first_name', 'alias', NULL, '2025-05-01 00:34:15', '2025-05-01 00:34:15'),
(119, 22, 'string', 'last_name', 'ansari', NULL, '2025-05-01 00:34:15', '2025-05-01 00:34:15'),
(120, 22, 'string', 'profile_image', '073f3123-38c1-4f6f-a172-2dcb93ba965d.jpg', NULL, '2025-05-01 00:34:16', '2025-05-01 00:34:16'),
(121, 23, 'string', 'module', 'N;', NULL, '2025-05-01 00:38:49', '2025-05-01 00:38:49'),
(122, 23, 'NULL', 'language', NULL, NULL, '2025-05-01 00:38:49', '2025-05-01 00:38:49'),
(123, 23, 'string', 'first_name', 'Surat', NULL, '2025-05-01 00:38:49', '2025-05-01 00:38:49'),
(124, 23, 'string', 'last_name', 'Singh', NULL, '2025-05-01 00:38:49', '2025-05-01 00:38:49'),
(125, 23, 'string', 'profile_image', 'abdebd7a-d219-4ad2-9320-a4d01507120d.jpg', NULL, '2025-05-01 00:38:49', '2025-05-01 00:38:49'),
(126, 24, 'string', 'module', 'N;', NULL, '2025-05-01 01:49:12', '2025-05-01 01:49:12'),
(127, 24, 'NULL', 'language', NULL, NULL, '2025-05-01 01:49:12', '2025-05-01 01:49:12'),
(128, 24, 'string', 'first_name', 'sujit', NULL, '2025-05-01 01:49:12', '2025-05-01 01:49:12'),
(129, 24, 'string', 'last_name', 'sinngh', NULL, '2025-05-01 01:49:12', '2025-05-01 01:49:12'),
(130, 24, 'string', 'profile_image', '51edeb96-5a21-489f-9cbb-478e9b283c01.jpg', NULL, '2025-05-01 01:49:12', '2025-05-01 01:49:12'),
(131, 25, 'string', 'module', 'N;', NULL, '2025-05-01 01:53:32', '2025-05-01 01:53:32'),
(132, 25, 'NULL', 'language', NULL, NULL, '2025-05-01 01:53:32', '2025-05-01 01:53:32'),
(133, 25, 'string', 'first_name', 'anil', NULL, '2025-05-01 01:53:32', '2025-05-01 01:53:32'),
(134, 25, 'string', 'last_name', 'singh', NULL, '2025-05-01 01:53:32', '2025-05-01 01:53:32'),
(135, 25, 'string', 'profile_image', '1fc1b797-eb29-418c-85e1-a65cfd34d472.jpg', NULL, '2025-05-01 01:53:32', '2025-05-01 01:53:32'),
(136, 26, 'string', 'module', 'N;', NULL, '2025-06-07 04:18:10', '2025-06-07 04:18:10'),
(137, 26, 'NULL', 'language', NULL, NULL, '2025-06-07 04:18:10', '2025-06-07 04:18:10'),
(138, 26, 'string', 'first_name', 'Rajeshwar', NULL, '2025-06-07 04:18:11', '2025-06-07 04:18:11'),
(139, 26, 'string', 'last_name', 'Parihar', NULL, '2025-06-07 04:18:11', '2025-06-07 04:18:11');

-- --------------------------------------------------------

--
-- Table structure for table `vehicles`
--

CREATE TABLE `vehicles` (
  `id` int(10) UNSIGNED NOT NULL,
  `make_name` varchar(100) COLLATE utf8_unicode_ci DEFAULT NULL,
  `model_name` varchar(100) COLLATE utf8_unicode_ci DEFAULT NULL,
  `color_name` varchar(100) COLLATE utf8_unicode_ci DEFAULT NULL,
  `year` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `group_id` int(11) DEFAULT NULL,
  `lic_exp_date` date DEFAULT NULL,
  `reg_exp_date` date DEFAULT NULL,
  `vehicle_image` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `engine_type` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `horse_power` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `vin` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `license_plate` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `mileage` int(11) DEFAULT NULL,
  `in_service` tinyint(4) DEFAULT '0',
  `user_id` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `int_mileage` int(11) DEFAULT NULL,
  `type_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `vehicles`
--

INSERT INTO `vehicles` (`id`, `make_name`, `model_name`, `color_name`, `year`, `group_id`, `lic_exp_date`, `reg_exp_date`, `vehicle_image`, `engine_type`, `horse_power`, `vin`, `license_plate`, `mileage`, `in_service`, `user_id`, `created_at`, `updated_at`, `deleted_at`, `int_mileage`, `type_id`) VALUES
(1, 'Tata', 'Punch', 'Red', '2015', 1, '2022-07-28', '2022-04-19', 'car1.png', 'Petrol', '190', '2342342', '9191bh', 45464, 1, 1, '2021-11-20 07:03:50', '2025-04-23 04:55:22', '2025-04-23 04:55:22', 50, 3),
(2, 'Maruti', 'Suzuki', 'Blue', '2012', 1, '2022-11-20', '2022-02-18', 'car1.png', 'Petrol', '150', '124578', '1245ab', 45464, 1, 1, '2021-11-20 07:03:50', '2025-04-23 04:55:17', '2025-04-23 04:55:17', 40, 3),
(3, '2025', '2024', 'Black', '2024', 1, '2027-12-30', '2027-12-30', '66cc33e6-2767-4ea2-a9e2-364846f4e3fb.png', 'Petrol', '10', '10', '11', NULL, 1, 1, '2025-04-23 05:00:51', '2025-04-23 05:00:51', NULL, 8, 8),
(4, '2025', '2024', 'Black', '1990', 1, '2027-12-30', '2027-12-30', '57cd5757-85c6-40e3-b1d2-c00503d4f728.png', 'Petrol', '10', '100', '12', NULL, 1, 1, '2025-04-23 05:03:27', '2025-04-23 05:03:27', NULL, 20, 9);

-- --------------------------------------------------------

--
-- Table structure for table `vehicles_meta`
--

CREATE TABLE `vehicles_meta` (
  `id` int(10) UNSIGNED NOT NULL,
  `vehicle_id` int(10) UNSIGNED NOT NULL,
  `type` varchar(255) COLLATE utf8_unicode_ci NOT NULL DEFAULT 'null',
  `key` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `value` longtext COLLATE utf8_unicode_ci,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `vehicles_meta`
--

INSERT INTO `vehicles_meta` (`id`, `vehicle_id`, `type`, `key`, `value`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'integer', 'driver_id', '6', NULL, '2021-11-20 07:03:50', '2021-11-20 07:03:50'),
(2, 1, 'double', 'average', '35.45', NULL, '2021-11-20 07:03:50', '2021-11-20 07:03:50'),
(3, 1, 'string', 'ins_number', '70651', NULL, '2021-11-20 07:03:50', '2021-11-20 07:03:50'),
(4, 1, 'string', 'ins_exp_date', '2022-05-29', NULL, '2021-11-20 07:03:50', '2021-11-20 07:03:50'),
(5, 2, 'double', 'average', '42.5', NULL, '2021-11-20 07:03:50', '2021-11-20 07:03:50'),
(6, 2, 'string', 'ins_number', '36945', NULL, '2021-11-20 07:03:50', '2021-11-20 07:03:50'),
(7, 2, 'string', 'ins_exp_date', '2022-05-29', NULL, '2021-11-20 07:03:50', '2021-11-20 07:03:50'),
(8, 2, 'integer', 'driver_id', '8', NULL, '2021-11-22 23:02:01', '2021-11-22 23:02:01'),
(9, 3, 'string', 'ins_number', '', NULL, '2025-04-23 05:00:51', '2025-04-23 05:00:51'),
(10, 3, 'string', 'ins_exp_date', '', NULL, '2025-04-23 05:00:51', '2025-04-23 05:00:51'),
(11, 3, 'string', 'documents', '', NULL, '2025-04-23 05:00:51', '2025-04-23 05:00:51'),
(12, 3, 'string', 'traccar_device_id', '10', NULL, '2025-04-23 05:00:51', '2025-04-23 05:00:51'),
(13, 3, 'NULL', 'traccar_vehicle_id', NULL, NULL, '2025-04-23 05:00:51', '2025-04-23 05:00:51'),
(14, 3, 'string', 'udf', 'N;', NULL, '2025-04-23 05:00:51', '2025-04-23 05:00:51'),
(15, 3, 'string', 'average', '19', NULL, '2025-04-23 05:00:51', '2025-04-23 05:00:51'),
(16, 4, 'string', 'ins_number', '', NULL, '2025-04-23 05:03:27', '2025-04-23 05:03:27'),
(17, 4, 'string', 'ins_exp_date', '', NULL, '2025-04-23 05:03:27', '2025-04-23 05:03:27'),
(18, 4, 'string', 'documents', '', NULL, '2025-04-23 05:03:27', '2025-04-23 05:03:27'),
(19, 4, 'string', 'traccar_device_id', '11', NULL, '2025-04-23 05:03:27', '2025-04-23 05:03:27'),
(20, 4, 'NULL', 'traccar_vehicle_id', NULL, NULL, '2025-04-23 05:03:27', '2025-04-23 05:03:27'),
(21, 4, 'string', 'udf', 'N;', NULL, '2025-04-23 05:03:27', '2025-04-23 05:03:27'),
(22, 4, 'string', 'average', '20', NULL, '2025-04-23 05:03:27', '2025-04-23 05:03:27');

-- --------------------------------------------------------

--
-- Table structure for table `vehicle_group`
--

CREATE TABLE `vehicle_group` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `name` varchar(50) COLLATE utf8_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8_unicode_ci,
  `note` text COLLATE utf8_unicode_ci,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `vehicle_group`
--

INSERT INTO `vehicle_group` (`id`, `user_id`, `name`, `description`, `note`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'Default', 'Default vehicle group', 'Default vehicle group', NULL, '2021-11-20 07:03:49', '2021-11-20 07:03:49');

-- --------------------------------------------------------

--
-- Table structure for table `vehicle_review`
--

CREATE TABLE `vehicle_review` (
  `id` int(10) UNSIGNED NOT NULL,
  `vehicle_id` text COLLATE utf8_unicode_ci NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `reg_no` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `kms_outgoing` text COLLATE utf8_unicode_ci,
  `kms_incoming` text COLLATE utf8_unicode_ci,
  `fuel_level_out` text COLLATE utf8_unicode_ci,
  `fuel_level_in` text COLLATE utf8_unicode_ci,
  `datetime_outgoing` datetime DEFAULT NULL,
  `datetime_incoming` datetime DEFAULT NULL,
  `petrol_card` text COLLATE utf8_unicode_ci,
  `lights` text COLLATE utf8_unicode_ci,
  `invertor` text COLLATE utf8_unicode_ci,
  `car_mats` text COLLATE utf8_unicode_ci,
  `int_damage` text COLLATE utf8_unicode_ci,
  `int_lights` text COLLATE utf8_unicode_ci,
  `ext_car` text COLLATE utf8_unicode_ci,
  `tyre` text COLLATE utf8_unicode_ci,
  `ladder` text COLLATE utf8_unicode_ci,
  `leed` text COLLATE utf8_unicode_ci,
  `power_tool` text COLLATE utf8_unicode_ci,
  `ac` text COLLATE utf8_unicode_ci,
  `head_light` text COLLATE utf8_unicode_ci,
  `lock` text COLLATE utf8_unicode_ci,
  `windows` text COLLATE utf8_unicode_ci,
  `condition` text COLLATE utf8_unicode_ci,
  `oil_chk` text COLLATE utf8_unicode_ci,
  `suspension` text COLLATE utf8_unicode_ci,
  `tool_box` text COLLATE utf8_unicode_ci,
  `image` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `udf` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `vehicle_review`
--

INSERT INTO `vehicle_review` (`id`, `vehicle_id`, `user_id`, `reg_no`, `kms_outgoing`, `kms_incoming`, `fuel_level_out`, `fuel_level_in`, `datetime_outgoing`, `datetime_incoming`, `petrol_card`, `lights`, `invertor`, `car_mats`, `int_damage`, `int_lights`, `ext_car`, `tyre`, `ladder`, `leed`, `power_tool`, `ac`, `head_light`, `lock`, `windows`, `condition`, `oil_chk`, `suspension`, `tool_box`, `image`, `deleted_at`, `created_at`, `updated_at`, `udf`) VALUES
(3, 'Completed', 16, 'CH01CJ8034', '400', 'TEST DESCTIN', '0', '0', '2025-04-29 00:00:00', '2026-04-29 00:00:00', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', '61c7f85f-dcb6-41f5-bf9f-0253037dd639.jpeg', NULL, '2025-04-28 05:35:02', '2025-04-30 04:03:46', 'N;'),
(4, 'Completed', 2, 'CH01CJ8095', '700', 'New add description values', '0', '0', '2025-04-29 00:00:00', '2026-04-29 00:00:00', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', '8c14de59-8a09-4722-b095-5c36ae2a20af.png', NULL, '2025-04-28 05:39:56', '2025-04-28 05:48:25', 'N;'),
(5, 'Completed', 2, '798797997', '9000', 'task Completed', '0', '0', '2025-04-29 00:00:00', '2026-04-29 00:00:00', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'ad82013c-8841-4fba-afc3-ab26f08e6954.jpeg', NULL, '2025-04-29 06:02:22', '2025-04-29 06:02:22', 'N;'),
(6, 'Closed', 2, 'CG10 BJ 9982', '8000', 'Hello', '0', '0', '2025-04-29 00:00:00', '2026-04-29 00:00:00', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', NULL, NULL, '2025-04-30 03:12:25', '2025-04-30 03:35:01', 'N;'),
(7, 'Completed', 16, 'CG10 6573', '2000', 'Theses are Complteted Data', '0', '0', '2025-04-29 00:00:00', '2026-04-29 00:00:00', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', NULL, NULL, '2025-04-30 04:03:23', '2025-04-30 04:03:23', 'N;'),
(8, 'Completed', 20, 'CG11BP9382', '90', 'This First Heading', '0', '0', '2025-04-29 00:00:00', '2026-04-29 00:00:00', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'bc93f574-ba3f-4e46-82dd-d631d984b81b.jpeg', NULL, '2025-04-30 06:46:42', '2025-04-30 06:46:42', 'N;'),
(9, 'Completed', 21, 'xyz0000', '4000', 'Hello', '0', '0', '2025-04-29 00:00:00', '2026-04-29 00:00:00', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', NULL, NULL, '2025-04-30 23:29:26', '2025-04-30 23:29:26', 'N;'),
(10, 'Completed', 22, 'BNM8888', '200', 'Hello', '0', '0', '2025-04-29 00:00:00', '2026-04-29 00:00:00', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', '950c0011-b588-4436-9fb7-10222f859838.jpg', NULL, '2025-05-01 00:35:13', '2025-05-01 00:35:13', 'N;'),
(11, 'Closed', 25, 'cg10866676', '3', 'sdsad', '0', '0', '2025-04-29 00:00:00', '2026-04-29 00:00:00', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', 'a:2:{s:4:\"flag\";N;s:4:\"text\";N;}', '21cf58f3-abde-4c43-bb19-cffcc288626b.jpg', NULL, '2025-05-01 01:54:12', '2025-05-01 01:54:12', 'N;');

-- --------------------------------------------------------

--
-- Table structure for table `vehicle_types`
--

CREATE TABLE `vehicle_types` (
  `id` int(10) UNSIGNED NOT NULL,
  `vehicletype` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `displayname` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `icon` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `isenable` int(11) DEFAULT NULL,
  `seats` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `vehicle_types`
--

INSERT INTO `vehicle_types` (`id`, `vehicletype`, `displayname`, `icon`, `isenable`, `seats`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Hatchback', 'Hatchback', NULL, 1, 4, '2021-11-20 07:03:46', '2025-04-23 04:50:14', '2025-04-23 04:50:14'),
(2, 'Sedan', 'Sedan', NULL, 1, 4, '2021-11-20 07:03:47', '2025-04-23 04:50:14', '2025-04-23 04:50:14'),
(3, 'Mini van', 'Mini van', NULL, 1, 7, '2021-11-20 07:03:47', '2025-04-23 04:50:14', '2025-04-23 04:50:14'),
(4, 'Saloon', 'Saloon', NULL, 1, 4, '2021-11-20 07:03:47', '2025-04-23 04:50:14', '2025-04-23 04:50:14'),
(5, 'SUV', 'SUV', NULL, 1, 4, '2021-11-20 07:03:48', '2025-04-23 04:50:14', '2025-04-23 04:50:14'),
(6, 'Bus', 'Bus', NULL, 1, 40, '2021-11-20 07:03:48', '2025-04-23 04:50:14', '2025-04-23 04:50:14'),
(7, 'Truck', 'Truck', NULL, 1, 3, '2021-11-20 07:03:48', '2025-04-23 04:50:05', '2025-04-23 04:50:05'),
(8, 'ACE / DOST / PICKUP (1.5 TON)', 'ACE / DOST / PICKUP (1.5 TON)', 'vehicle_type_1745403708.png', 1, 100, '2025-04-23 04:51:48', '2025-04-23 04:58:44', NULL),
(9, 'EICHER 14FT (3.5 TON)', 'EICHER 14FT (3.5 TON)', 'vehicle_type_1745403754.png', 1, 50, '2025-04-23 04:52:34', '2025-04-23 04:58:37', NULL),
(10, 'EICHER 17FT (5 TON)', 'EICHER 17FT (5 TON)', 'vehicle_type_1745403800.png', 1, 100, '2025-04-23 04:53:20', '2025-04-23 04:58:29', NULL),
(11, '20FT CONTAINER (6.5 TON)', '20FT CONTAINER (6.5 TON)', 'vehicle_type_1745403850.png', 1, 100, '2025-04-23 04:54:10', '2025-04-23 04:58:22', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `vendors`
--

CREATE TABLE `vendors` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `name` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `photo` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `type` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `website` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `custom_type` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `note` text COLLATE utf8_unicode_ci,
  `phone` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `address1` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `address2` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `city` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `province` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `udf` text COLLATE utf8_unicode_ci,
  `country` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `postal_code` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `vendors`
--

INSERT INTO `vendors` (`id`, `user_id`, `name`, `photo`, `type`, `website`, `custom_type`, `note`, `phone`, `address1`, `address2`, `city`, `province`, `email`, `deleted_at`, `created_at`, `updated_at`, `udf`, `country`, `postal_code`) VALUES
(1, 1, 'Prof. Hiram Kovacek', NULL, 'Fuel', 'http://www.example.com', NULL, 'default vendor', '04401670207973', '64150 Bonnie Way\nWest Nolan, MA 17783-5065', NULL, 'Satterfieldland', NULL, 'eladio99@example.org', NULL, '2021-11-20 07:04:11', '2021-11-20 07:04:11', NULL, NULL, NULL),
(2, 1, 'Melyssa Yost DDS', NULL, 'Parts', 'http://www.example.com', NULL, 'default vendor', '09923748210738', '3016 Newell Manors Suite 126\nWest Jackelineland, CO 52293-3742', NULL, 'West Raoul', NULL, 'williamson.melany@example.org', NULL, '2021-11-20 07:04:12', '2021-11-20 07:04:12', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `work_orders`
--

CREATE TABLE `work_orders` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `created_on` date DEFAULT NULL,
  `required_by` date DEFAULT NULL,
  `vehicle_id` int(11) DEFAULT NULL,
  `vendor_id` int(11) DEFAULT NULL,
  `price` double(8,2) DEFAULT NULL,
  `status` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8_unicode_ci,
  `meter` int(11) DEFAULT NULL,
  `note` text COLLATE utf8_unicode_ci,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `mechanic_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `work_orders`
--

INSERT INTO `work_orders` (`id`, `user_id`, `created_on`, `required_by`, `vehicle_id`, `vendor_id`, `price`, `status`, `description`, `meter`, `note`, `deleted_at`, `created_at`, `updated_at`, `mechanic_id`) VALUES
(1, 1, '2021-11-20', '2021-11-25', 2, 1, 2000.00, 'Pending', 'Sample work order', 1398, 'sample work order', NULL, '2021-11-20 07:04:12', '2021-11-20 07:04:12', 1),
(2, 1, '2021-11-20', '2021-11-25', 1, 2, 3000.00, 'Pending', 'Sample work order', 2389, 'sample work order', NULL, '2021-11-20 07:04:12', '2021-11-20 07:04:12', 2);

-- --------------------------------------------------------

--
-- Table structure for table `work_order_logs`
--

CREATE TABLE `work_order_logs` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `created_on` date DEFAULT NULL,
  `required_by` date DEFAULT NULL,
  `vehicle_id` int(11) DEFAULT NULL,
  `vendor_id` int(11) DEFAULT NULL,
  `price` double(8,2) DEFAULT NULL,
  `status` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `type` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8_unicode_ci,
  `meter` int(11) DEFAULT NULL,
  `note` text COLLATE utf8_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `parts_price` double DEFAULT '0',
  `mechanic_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `addresses`
--
ALTER TABLE `addresses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `addresses_customer_id_index` (`customer_id`);

--
-- Indexes for table `api_settings`
--
ALTER TABLE `api_settings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `api_settings_key_name_index` (`key_name`);

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `bookings_customer_id_driver_id_vehicle_id_user_id_index` (`customer_id`,`driver_id`,`vehicle_id`,`user_id`),
  ADD KEY `bookings_payment_status_index` (`payment`,`status`);

--
-- Indexes for table `bookings_meta`
--
ALTER TABLE `bookings_meta`
  ADD PRIMARY KEY (`id`),
  ADD KEY `bookings_meta_booking_id_index` (`booking_id`),
  ADD KEY `bookings_meta_key_index` (`key`);

--
-- Indexes for table `booking_income`
--
ALTER TABLE `booking_income`
  ADD PRIMARY KEY (`id`),
  ADD KEY `booking_income_booking_id_income_id_index` (`booking_id`,`income_id`);

--
-- Indexes for table `booking_payments`
--
ALTER TABLE `booking_payments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `booking_quotation`
--
ALTER TABLE `booking_quotation`
  ADD PRIMARY KEY (`id`),
  ADD KEY `booking_quotation_customer_id_user_id_vehicle_id_driver_id_index` (`customer_id`,`user_id`,`vehicle_id`,`driver_id`),
  ADD KEY `booking_quotation_status_payment_index` (`status`,`payment`);

--
-- Indexes for table `chat_settings`
--
ALTER TABLE `chat_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `company_services`
--
ALTER TABLE `company_services`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `driver_logs`
--
ALTER TABLE `driver_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `driver_logs_driver_id_vehicle_id_index` (`driver_id`,`vehicle_id`);

--
-- Indexes for table `driver_payments`
--
ALTER TABLE `driver_payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `driver_payments_driver_id_user_id_index` (`driver_id`,`user_id`);

--
-- Indexes for table `driver_vehicle`
--
ALTER TABLE `driver_vehicle`
  ADD PRIMARY KEY (`id`),
  ADD KEY `driver_vehicle_driver_id_vehicle_id_index` (`driver_id`,`vehicle_id`);

--
-- Indexes for table `email_content`
--
ALTER TABLE `email_content`
  ADD PRIMARY KEY (`id`),
  ADD KEY `email_content_key_index` (`key`);

--
-- Indexes for table `expense`
--
ALTER TABLE `expense`
  ADD PRIMARY KEY (`id`),
  ADD KEY `expense_vehicle_id_exp_id_user_id_expense_type_index` (`vehicle_id`,`exp_id`,`user_id`,`expense_type`),
  ADD KEY `expense_type_index` (`type`),
  ADD KEY `expense_date_index` (`date`);

--
-- Indexes for table `expense_cat`
--
ALTER TABLE `expense_cat`
  ADD PRIMARY KEY (`id`),
  ADD KEY `expense_cat_name_type_index` (`name`,`type`);

--
-- Indexes for table `fare_settings`
--
ALTER TABLE `fare_settings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fare_settings_key_name_index` (`key_name`),
  ADD KEY `fare_settings_type_id_index` (`type_id`);

--
-- Indexes for table `frontend`
--
ALTER TABLE `frontend`
  ADD PRIMARY KEY (`id`),
  ADD KEY `frontend_key_name_index` (`key_name`);

--
-- Indexes for table `fuel`
--
ALTER TABLE `fuel`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fuel_vehicle_id_user_id_index` (`vehicle_id`,`user_id`),
  ADD KEY `fuel_date_index` (`date`);

--
-- Indexes for table `income`
--
ALTER TABLE `income`
  ADD PRIMARY KEY (`id`),
  ADD KEY `income_vehicle_id_income_id_user_id_income_cat_index` (`vehicle_id`,`income_id`,`user_id`,`income_cat`),
  ADD KEY `income_date_index` (`date`);

--
-- Indexes for table `income_cat`
--
ALTER TABLE `income_cat`
  ADD PRIMARY KEY (`id`),
  ADD KEY `income_cat_name_type_index` (`name`,`type`);

--
-- Indexes for table `mechanics`
--
ALTER TABLE `mechanics`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `message`
--
ALTER TABLE `message`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `from_user` (`from_user`),
  ADD KEY `to_user` (`to_user`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `notes`
--
ALTER TABLE `notes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_notifiable_type_notifiable_id_index` (`notifiable_type`,`notifiable_id`),
  ADD KEY `notifications_type_index` (`type`);

--
-- Indexes for table `oauth_access_tokens`
--
ALTER TABLE `oauth_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `oauth_access_tokens_user_id_index` (`user_id`);

--
-- Indexes for table `oauth_auth_codes`
--
ALTER TABLE `oauth_auth_codes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `oauth_clients`
--
ALTER TABLE `oauth_clients`
  ADD PRIMARY KEY (`id`),
  ADD KEY `oauth_clients_user_id_index` (`user_id`);

--
-- Indexes for table `oauth_personal_access_clients`
--
ALTER TABLE `oauth_personal_access_clients`
  ADD PRIMARY KEY (`id`),
  ADD KEY `oauth_personal_access_clients_client_id_index` (`client_id`);

--
-- Indexes for table `oauth_refresh_tokens`
--
ALTER TABLE `oauth_refresh_tokens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `oauth_refresh_tokens_access_token_id_index` (`access_token_id`);

--
-- Indexes for table `parts`
--
ALTER TABLE `parts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `parts_category_id_user_id_availability_index` (`category_id`,`user_id`,`availability`);

--
-- Indexes for table `parts_category`
--
ALTER TABLE `parts_category`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `parts_used`
--
ALTER TABLE `parts_used`
  ADD PRIMARY KEY (`id`),
  ADD KEY `parts_used_part_id_work_id_index` (`part_id`,`work_id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Indexes for table `payment_settings`
--
ALTER TABLE `payment_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `payment_settings_name_unique` (`name`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `push_notification`
--
ALTER TABLE `push_notification`
  ADD PRIMARY KEY (`id`),
  ADD KEY `push_notification_user_id_index` (`user_id`),
  ADD KEY `push_notification_user_type_index` (`user_type`);

--
-- Indexes for table `push_subscriptions`
--
ALTER TABLE `push_subscriptions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `push_subscriptions_endpoint_unique` (`endpoint`),
  ADD KEY `push_subscriptions_subscribable_type_subscribable_id_index` (`subscribable_type`,`subscribable_id`);

--
-- Indexes for table `reasons`
--
ALTER TABLE `reasons`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `reviews_user_id_booking_id_driver_id_index` (`user_id`,`booking_id`,`driver_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Indexes for table `service_items`
--
ALTER TABLE `service_items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `service_reminder`
--
ALTER TABLE `service_reminder`
  ADD PRIMARY KEY (`id`),
  ADD KEY `service_reminder_vehicle_id_service_id_index` (`vehicle_id`,`service_id`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `settings_name_unique` (`name`);

--
-- Indexes for table `team`
--
ALTER TABLE `team`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `testimonials`
--
ALTER TABLE `testimonials`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `twilio_settings`
--
ALTER TABLE `twilio_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `twilio_settings_name_unique` (`name`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_api_token_unique` (`api_token`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD KEY `users_user_type_index` (`user_type`);

--
-- Indexes for table `users_meta`
--
ALTER TABLE `users_meta`
  ADD PRIMARY KEY (`id`),
  ADD KEY `users_meta_user_id_index` (`user_id`),
  ADD KEY `users_meta_key_index` (`key`);

--
-- Indexes for table `vehicles`
--
ALTER TABLE `vehicles`
  ADD PRIMARY KEY (`id`),
  ADD KEY `vehicles_group_id_type_id_user_id_in_service_index` (`group_id`,`type_id`,`user_id`,`in_service`),
  ADD KEY `vehicles_lic_exp_date_reg_exp_date_index` (`lic_exp_date`,`reg_exp_date`),
  ADD KEY `vehicles_license_plate_index` (`license_plate`);

--
-- Indexes for table `vehicles_meta`
--
ALTER TABLE `vehicles_meta`
  ADD PRIMARY KEY (`id`),
  ADD KEY `vehicles_meta_vehicle_id_index` (`vehicle_id`),
  ADD KEY `vehicles_meta_key_index` (`key`);

--
-- Indexes for table `vehicle_group`
--
ALTER TABLE `vehicle_group`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `vehicle_review`
--
ALTER TABLE `vehicle_review`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `vehicle_types`
--
ALTER TABLE `vehicle_types`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `vendors`
--
ALTER TABLE `vendors`
  ADD PRIMARY KEY (`id`),
  ADD KEY `vendors_type_index` (`type`);

--
-- Indexes for table `work_orders`
--
ALTER TABLE `work_orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `work_orders_vehicle_id_vendor_id_index` (`vehicle_id`,`vendor_id`),
  ADD KEY `work_orders_status_index` (`status`);

--
-- Indexes for table `work_order_logs`
--
ALTER TABLE `work_order_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `work_order_logs_vehicle_id_vendor_id_index` (`vehicle_id`,`vendor_id`),
  ADD KEY `work_order_logs_status_index` (`status`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `addresses`
--
ALTER TABLE `addresses`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `api_settings`
--
ALTER TABLE `api_settings`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `bookings_meta`
--
ALTER TABLE `bookings_meta`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `booking_income`
--
ALTER TABLE `booking_income`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `booking_payments`
--
ALTER TABLE `booking_payments`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `booking_quotation`
--
ALTER TABLE `booking_quotation`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `chat_settings`
--
ALTER TABLE `chat_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `company_services`
--
ALTER TABLE `company_services`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `driver_logs`
--
ALTER TABLE `driver_logs`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `driver_payments`
--
ALTER TABLE `driver_payments`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `driver_vehicle`
--
ALTER TABLE `driver_vehicle`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `email_content`
--
ALTER TABLE `email_content`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `expense`
--
ALTER TABLE `expense`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `expense_cat`
--
ALTER TABLE `expense_cat`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `fare_settings`
--
ALTER TABLE `fare_settings`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=133;

--
-- AUTO_INCREMENT for table `frontend`
--
ALTER TABLE `frontend`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `fuel`
--
ALTER TABLE `fuel`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `income`
--
ALTER TABLE `income`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `income_cat`
--
ALTER TABLE `income_cat`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `mechanics`
--
ALTER TABLE `mechanics`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `message`
--
ALTER TABLE `message`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=107;

--
-- AUTO_INCREMENT for table `notes`
--
ALTER TABLE `notes`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `oauth_clients`
--
ALTER TABLE `oauth_clients`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `oauth_personal_access_clients`
--
ALTER TABLE `oauth_personal_access_clients`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `parts`
--
ALTER TABLE `parts`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `parts_category`
--
ALTER TABLE `parts_category`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `parts_used`
--
ALTER TABLE `parts_used`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `payment_settings`
--
ALTER TABLE `payment_settings`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=136;

--
-- AUTO_INCREMENT for table `push_notification`
--
ALTER TABLE `push_notification`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `push_subscriptions`
--
ALTER TABLE `push_subscriptions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `reasons`
--
ALTER TABLE `reasons`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `service_items`
--
ALTER TABLE `service_items`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `service_reminder`
--
ALTER TABLE `service_reminder`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `team`
--
ALTER TABLE `team`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `testimonials`
--
ALTER TABLE `testimonials`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `twilio_settings`
--
ALTER TABLE `twilio_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `users_meta`
--
ALTER TABLE `users_meta`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=140;

--
-- AUTO_INCREMENT for table `vehicles`
--
ALTER TABLE `vehicles`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `vehicles_meta`
--
ALTER TABLE `vehicles_meta`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `vehicle_group`
--
ALTER TABLE `vehicle_group`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `vehicle_review`
--
ALTER TABLE `vehicle_review`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `vehicle_types`
--
ALTER TABLE `vehicle_types`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `vendors`
--
ALTER TABLE `vendors`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `work_orders`
--
ALTER TABLE `work_orders`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `work_order_logs`
--
ALTER TABLE `work_order_logs`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
