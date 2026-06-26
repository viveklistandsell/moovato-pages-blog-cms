-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 26, 2026 at 09:32 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.4.20

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `moovatocms`
--

-- --------------------------------------------------------

--
-- Table structure for table `activity_logs`
--

CREATE TABLE `activity_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` varchar(1000) DEFAULT NULL,
  `action` varchar(100) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `subject_type` varchar(100) DEFAULT NULL,
  `subject_id` bigint(20) UNSIGNED DEFAULT NULL,
  `properties` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`properties`)),
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `activity_logs`
--

INSERT INTO `activity_logs` (`id`, `user_id`, `ip_address`, `user_agent`, `action`, `description`, `subject_type`, `subject_id`, `properties`, `created_at`) VALUES
(1, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.logged-in', 'admin logged in', 'App\\Models\\User', 1, NULL, '2026-05-25 23:32:09'),
(3, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.logged-in', 'admin logged in', 'App\\Models\\User', 1, NULL, '2026-05-25 23:32:37'),
(5, 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.logged-in', 'Vivek logged in', 'App\\Models\\User', 2, NULL, '2026-05-26 00:42:13'),
(7, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.logged-in', 'admin logged in', 'App\\Models\\User', 1, NULL, '2026-05-26 00:43:19'),
(9, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.updated', 'Updated user admin@gmail.com', 'App\\Models\\User', 1, '{\"before\":{\"email\":\"admin@gmail.com\",\"status\":\"active\",\"role\":\"Super Admin\"},\"after\":{\"email\":\"admin@gmail.com\",\"status\":\"active\",\"role\":\"Super Admin\"}}', '2026-05-26 00:43:50'),
(10, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.updated', 'Updated user viveklistandsell@gmail.com', 'App\\Models\\User', 2, '{\"before\":{\"email\":\"viveklistandsell@gmail.com\",\"status\":\"active\",\"role\":null},\"after\":{\"email\":\"viveklistandsell@gmail.com\",\"status\":\"active\",\"role\":\"Admin\"}}', '2026-05-26 00:44:03'),
(11, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.updated', 'Updated user admin@gmail.com', 'App\\Models\\User', 1, '{\"before\":{\"email\":\"admin@gmail.com\",\"status\":\"active\",\"role\":\"Super Admin\"},\"after\":{\"email\":\"admin@gmail.com\",\"status\":\"active\",\"role\":\"Super Admin\"}}', '2026-05-26 00:45:55'),
(12, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.updated', 'Updated user viveklistandsell@gmail.com', 'App\\Models\\User', 2, '{\"before\":{\"email\":\"viveklistandsell@gmail.com\",\"status\":\"active\",\"role\":\"Admin\"},\"after\":{\"email\":\"viveklistandsell@gmail.com\",\"status\":\"inactive\",\"role\":\"Admin\"}}', '2026-05-26 00:47:01'),
(13, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.updated', 'Updated user viveklistandsell@gmail.com', 'App\\Models\\User', 2, '{\"before\":{\"email\":\"viveklistandsell@gmail.com\",\"status\":\"inactive\",\"role\":\"Admin\"},\"after\":{\"email\":\"viveklistandsell@gmail.com\",\"status\":\"inactive\",\"role\":\"Author\"}}', '2026-05-26 00:47:17'),
(14, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.updated', 'Updated user admin@gmail.com', 'App\\Models\\User', 1, '{\"before\":{\"email\":\"admin@gmail.com\",\"status\":\"active\",\"role\":\"Super Admin\"},\"after\":{\"email\":\"admin@gmail.com\",\"status\":\"active\",\"role\":\"Super Admin\"}}', '2026-05-26 00:48:00'),
(15, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.bulk-status', 'Set status=active for 1 user(s)', NULL, NULL, '{\"ids\":[2],\"status\":\"active\"}', '2026-05-26 00:48:24'),
(16, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.bulk-status', 'Set status=inactive for 1 user(s)', NULL, NULL, '{\"ids\":[2],\"status\":\"inactive\"}', '2026-05-26 00:48:32'),
(17, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'role.created', 'Created role Developer', 'App\\Models\\Role', 5, '{\"permissions\":2}', '2026-05-26 00:51:23'),
(18, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'role.updated', 'Updated role Developer', 'App\\Models\\Role', 5, '{\"before\":{\"display_name\":\"Developer  Mode\",\"color\":\"sky\",\"permission_count\":2},\"after\":{\"display_name\":\"Developer  Mode\",\"color\":\"neutral\",\"permission_count\":2}}', '2026-05-26 00:51:44'),
(19, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-05-26 05:04:46'),
(21, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.deleted', 'Deleted user viveklistandsell@gmail.com', 'App\\Models\\User', 2, NULL, '2026-05-26 05:51:10'),
(22, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-05-26 23:06:11'),
(24, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-05-27 01:48:13'),
(26, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.updated', 'Updated user admin@gmail.com', 'App\\Models\\User', 1, '{\"before\":{\"email\":\"admin@gmail.com\",\"status\":\"active\",\"role\":\"Super Admin\"},\"after\":{\"email\":\"admin@gmail.com\",\"status\":\"active\",\"role\":\"Super Admin\"}}', '2026-05-27 05:02:39'),
(27, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.updated', 'Updated user admin@gmail.com', 'App\\Models\\User', 1, '{\"before\":{\"email\":\"admin@gmail.com\",\"status\":\"active\",\"role\":\"Super Admin\"},\"after\":{\"email\":\"admin@gmail.com\",\"status\":\"active\",\"role\":\"Super Admin\"}}', '2026-05-27 05:03:16'),
(28, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.updated', 'Updated user admin@gmail.com', 'App\\Models\\User', 1, '{\"before\":{\"email\":\"admin@gmail.com\",\"status\":\"active\",\"role\":\"Super Admin\"},\"after\":{\"email\":\"admin@gmail.com\",\"status\":\"active\",\"role\":\"Super Admin\"}}', '2026-05-27 05:03:23'),
(29, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.updated', 'Updated user admin@gmail.com', 'App\\Models\\User', 1, '{\"before\":{\"email\":\"admin@gmail.com\",\"status\":\"active\",\"role\":\"Super Admin\"},\"after\":{\"email\":\"admin@gmail.com\",\"status\":\"active\",\"role\":\"Super Admin\"}}', '2026-05-27 05:11:43'),
(30, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-05-27 05:48:08'),
(32, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.updated', 'Updated user admin@gmail.com', 'App\\Models\\User', 1, '{\"before\":{\"email\":\"admin@gmail.com\",\"status\":\"active\",\"role\":\"Super Admin\"},\"after\":{\"email\":\"admin@gmail.com\",\"status\":\"active\",\"role\":\"Super Admin\"}}', '2026-05-27 05:55:38'),
(33, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.updated', 'Updated user admin@gmail.com', 'App\\Models\\User', 1, '{\"before\":{\"email\":\"admin@gmail.com\",\"status\":\"active\",\"role\":\"Super Admin\"},\"after\":{\"email\":\"admin@gmail.com\",\"status\":\"active\",\"role\":\"Super Admin\"}}', '2026-05-27 05:55:54'),
(34, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.updated', 'Updated user admin@gmail.com', 'App\\Models\\User', 1, '{\"before\":{\"email\":\"admin@gmail.com\",\"status\":\"active\",\"role\":\"Super Admin\"},\"after\":{\"email\":\"admin@gmail.com\",\"status\":\"active\",\"role\":\"Super Admin\"}}', '2026-05-27 05:56:05'),
(35, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.updated', 'Updated user admin@gmail.com', 'App\\Models\\User', 1, '{\"before\":{\"email\":\"admin@gmail.com\",\"status\":\"active\",\"role\":\"Super Admin\"},\"after\":{\"email\":\"admin@gmail.com\",\"status\":\"active\",\"role\":\"Super Admin\"}}', '2026-05-27 06:03:27'),
(36, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.updated', 'Updated user admin@gmail.com', 'App\\Models\\User', 1, '{\"before\":{\"email\":\"admin@gmail.com\",\"status\":\"active\",\"role\":\"Super Admin\"},\"after\":{\"email\":\"admin@gmail.com\",\"status\":\"active\",\"role\":\"Super Admin\"}}', '2026-05-27 06:03:52'),
(37, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.updated', 'Updated user admin@gmail.com', 'App\\Models\\User', 1, '{\"before\":{\"email\":\"admin@gmail.com\",\"status\":\"active\",\"role\":\"Super Admin\"},\"after\":{\"email\":\"admin@gmail.com\",\"status\":\"active\",\"role\":\"Super Admin\"}}', '2026-05-27 06:05:02'),
(38, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.updated', 'Updated user admin@gmail.com', 'App\\Models\\User', 1, '{\"before\":{\"email\":\"admin@gmail.com\",\"status\":\"active\",\"role\":\"Super Admin\"},\"after\":{\"email\":\"admin@gmail.com\",\"status\":\"active\",\"role\":\"Super Admin\"}}', '2026-05-27 06:05:25'),
(39, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.updated', 'Updated user admin@gmail.com', 'App\\Models\\User', 1, '{\"before\":{\"email\":\"admin@gmail.com\",\"status\":\"active\",\"role\":\"Super Admin\"},\"after\":{\"email\":\"admin@gmail.com\",\"status\":\"active\",\"role\":\"Super Admin\"}}', '2026-05-27 06:10:09'),
(40, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.updated', 'Updated user admin@gmail.com', 'App\\Models\\User', 1, '{\"before\":{\"email\":\"admin@gmail.com\",\"status\":\"active\",\"role\":\"Super Admin\"},\"after\":{\"email\":\"admin@gmail.com\",\"status\":\"active\",\"role\":\"Super Admin\"}}', '2026-05-27 06:10:20'),
(41, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.created', 'Created user testlist@gmail.com', 'App\\Models\\User', 3, '{\"role\":\"Admin\"}', '2026-05-27 06:11:14'),
(42, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.updated', 'Updated user testlist@gmail.com', 'App\\Models\\User', 3, '{\"before\":{\"email\":\"testlist@gmail.com\",\"status\":\"active\",\"role\":\"Admin\"},\"after\":{\"email\":\"testlist@gmail.com\",\"status\":\"active\",\"role\":\"Admin\"}}', '2026-05-27 06:27:37'),
(43, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.updated', 'Updated user testlist@gmail.com', 'App\\Models\\User', 3, '{\"before\":{\"email\":\"testlist@gmail.com\",\"status\":\"active\",\"role\":\"Admin\"},\"after\":{\"email\":\"testlist@gmail.com\",\"status\":\"inactive\",\"role\":\"Admin\"}}', '2026-05-27 06:38:10'),
(44, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-05-29 00:01:25'),
(46, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-05-30 00:46:56'),
(48, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-05-30 00:48:17'),
(50, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-05-31 23:15:35'),
(52, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-02 00:06:45'),
(54, 1, '127.0.0.1', 'Symfony', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-02 02:01:40'),
(56, 1, '127.0.0.1', 'Symfony', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-02 02:09:47'),
(58, 1, '127.0.0.1', 'Symfony', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-02 05:36:19'),
(60, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-02 23:47:05'),
(62, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-03 05:01:13'),
(64, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-03 23:18:51'),
(66, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-04 04:47:34'),
(67, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-04 04:47:35'),
(68, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-05 00:22:20'),
(70, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-05 02:34:41'),
(72, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-05 02:36:14'),
(74, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-05 04:56:33'),
(76, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-06 00:48:53'),
(77, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-06 00:48:54'),
(78, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-07 23:25:30'),
(80, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-08 00:59:02'),
(82, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-09 04:45:39'),
(84, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-10 01:06:20'),
(86, 1, '127.0.0.1', 'Symfony', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-10 07:35:54'),
(88, 1, '127.0.0.1', 'Symfony', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-10 07:36:11'),
(90, 1, '127.0.0.1', 'Symfony', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-10 07:52:34'),
(92, 1, '127.0.0.1', 'Symfony', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-10 07:56:51'),
(94, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-11 01:15:05'),
(96, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-11 23:51:59'),
(98, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-11 23:53:55'),
(100, 1, '127.0.0.1', 'Symfony', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-12 01:28:02'),
(102, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-12 01:33:31'),
(104, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-12 02:11:13'),
(106, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-12 02:11:35'),
(108, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-12 04:33:34'),
(110, 1, '127.0.0.1', 'Symfony', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-12 04:37:48'),
(112, 1, '127.0.0.1', 'Symfony', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-12 04:38:08'),
(114, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-12 04:55:58'),
(116, 1, '127.0.0.1', 'Symfony', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-12 05:04:29'),
(118, 1, '127.0.0.1', 'Symfony', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-12 05:29:12'),
(120, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-13 01:32:36'),
(122, 1, '127.0.0.1', 'Symfony', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-13 01:41:52'),
(124, 1, '127.0.0.1', 'Symfony', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-13 01:43:27'),
(126, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-14 23:54:16'),
(128, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'user.updated', 'Updated user testlist@gmail.com', 'App\\Models\\User', 3, '{\"before\":{\"email\":\"testlist@gmail.com\",\"status\":\"inactive\",\"role\":\"Admin\"},\"after\":{\"email\":\"testlist@gmail.com\",\"status\":\"active\",\"role\":\"Admin\"}}', '2026-06-14 23:54:33'),
(129, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-15 03:46:54'),
(131, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-15 03:48:16'),
(133, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-15 03:50:02'),
(135, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-15 04:47:48'),
(136, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-15 05:13:23'),
(137, 1, '127.0.0.1', 'Symfony', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-15 06:08:57'),
(138, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-15 23:50:12'),
(139, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-17 00:28:50'),
(140, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-17 00:28:50'),
(141, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'role.updated', 'Updated role Super Admin', 'App\\Models\\Role', 1, '{\"before\":{\"display_name\":\"Super Admin\",\"color\":\"rose\",\"permission_count\":32},\"after\":{\"display_name\":\"Super Admin\",\"color\":\"rose\",\"permission_count\":33}}', '2026-06-17 07:57:19'),
(142, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-18 00:01:19'),
(143, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-18 00:01:19'),
(144, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-18 00:13:43'),
(145, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-18 00:13:43'),
(146, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-19 00:01:01'),
(147, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-19 00:01:01'),
(148, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-19 03:59:03'),
(149, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-19 03:59:03'),
(150, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-21 23:48:24'),
(151, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-21 23:48:24'),
(152, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'user.updated', 'Updated user admin@gmail.com', 'App\\Models\\User', 1, '{\"before\":{\"email\":\"admin@gmail.com\",\"status\":\"active\",\"role\":\"Super Admin\"},\"after\":{\"email\":\"admin@gmail.com\",\"status\":\"active\",\"role\":\"Super Admin\"}}', '2026-06-22 01:29:13'),
(153, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-23 00:06:03'),
(154, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-23 00:06:03'),
(155, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-23 23:23:11'),
(156, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-23 23:23:11'),
(157, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'user.created', 'Created user testlocal@gmail.com', 'App\\Models\\User', 4, '{\"role\":\"Super Admin\"}', '2026-06-24 04:57:27'),
(158, 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'user.logged-in', 'testlocal logged in', 'App\\Models\\User', 4, NULL, '2026-06-24 04:58:11'),
(159, 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'user.logged-in', 'testlocal logged in', 'App\\Models\\User', 4, NULL, '2026-06-24 04:58:11'),
(160, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'user.updated', 'Updated user admin@gmail.com', 'App\\Models\\User', 1, '{\"before\":{\"email\":\"admin@gmail.com\",\"status\":\"active\",\"role\":\"Super Admin\"},\"after\":{\"email\":\"admin@gmail.com\",\"status\":\"active\",\"role\":\"Super Admin\"}}', '2026-06-24 05:34:48'),
(161, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-24 05:35:09'),
(162, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-24 05:35:09'),
(163, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-24 05:35:52'),
(164, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-24 05:35:52'),
(165, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-24 06:00:54'),
(166, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-24 06:00:54'),
(167, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-24 06:05:42'),
(168, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-24 07:23:28'),
(169, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-25 00:28:48'),
(170, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'user.logged-in', 'List&Sell logged in', 'App\\Models\\User', 1, NULL, '2026-06-25 23:11:44');

-- --------------------------------------------------------

--
-- Table structure for table `blogs`
--

CREATE TABLE `blogs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `permalink` varchar(255) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `short_description` text DEFAULT NULL,
  `content` longtext DEFAULT NULL,
  `is_sticky` tinyint(1) NOT NULL DEFAULT 0,
  `is_featured` tinyint(1) NOT NULL DEFAULT 0,
  `sort_order` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'draft',
  `view_count` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `reading_time` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `blogs`
--

INSERT INTO `blogs` (`id`, `name`, `permalink`, `image`, `short_description`, `content`, `is_sticky`, `is_featured`, `sort_order`, `user_id`, `status`, `view_count`, `reading_time`, `created_at`, `updated_at`) VALUES
(2, '10 Tipps für besseren Schlaf', '10-tipps-fur-besseren-schlaf', 'blog/posts/LVjASzLu7cA294290syETrbfKhp1HwWPUiDEEWIZ.webp', 'Praktische Strategien, die Ihre Schlafqualität ab heute Nacht verbessern.', '<img src=\"/public/uploaded/2026/Apr/woman-is-typing-google-search-engine-from-laptop-cell-phone-google-is-biggest-internet-search-engine-world.webp\" alt=\"GOOGLE – GESCHICHTE, GEGENWART UND ZUKUNFT\"><h2>1. ERINNERN SIE SICH NOCH?</h2><p>Vielleicht erinnern Sie sich auch noch an die <strong>graue Internet-Vorzeit</strong> Mitte und Ende der 1990er Jahre?</p><p>Genau, damals, als die Modems noch so<a target=\"_blank\" rel=\"noopener\" class=\"text-primary underline\" href=\"https://www.youtube.com/watch?v=aV8DEJ8ydJQ\"> schöne Geräusche</a> von sich gaben und man sich beim Download eines 50kb Bildes doch lieber noch kurz einen Kaffee machen ging, um die Wartezeit zu überbrücken</p><p>Damals, als Mann oder Frau sich noch die Frage stellte, <strong>welche Suchmaschine</strong> denn jetzt benutzt werden sollte.</p><p><em>Altavista, Yahoo oder Fireball?</em></p><p>Die Resultate ließen jedoch zu wünschen übrig.&nbsp;</p><p>Oftmals verbargen sich die<strong> passenden gesuchten Seiten</strong> weit unten in den angezeigten Suchmaschinen-Ergebnissen und waren nur mühselig zu erreichen und aufzurufen.</p><img src=\"https://dv3-listandsell.shop-template.de/public/uploaded/2026/Apr/3982.webp\" alt=\"Google Blog\" width=\"2560\" height=\"1280\"><p>Dann kam Google auf den Markt und <strong>plötzlich war alles anders.</strong></p><h2><strong><em>Ja, es gab eine Zeit vor Google…</em></strong></h2><p>Aus einem unbekannten Grund waren die Suchergebnisse bei Google besser, einfach passender, immer mehr Menschen fingen an, <strong>ausschließlich Google als Suchmaschine zu nutzen.</strong></p><p><em>Doch: Was machte Google anders als die Anderen? Wie wichtig ist Google heute wirklich? Und wie sieht die Zukunft des US-amerikanischen Vorzeigeunternehmens aus, das wie kaum ein anderes unser aller Leben maßgeblich verändert hat?</em></p><p>Diesen Fragen möchte ich in diesem neuen Artikel für das List&amp;Sell-Blog auf den Grund gehen und lade Sie herzlich ein auf eine spannende<strong> Reise in die Welt von Google!</strong></p><p><em>So sah das Interface in den Anfangstagen von Google aus – gar nicht so viel anders als heute, oder?</em></p><img src=\"https://dv3-listandsell.shop-template.de/public/uploaded/2026/Apr/google2.webp\" alt=\"Google Blog\" width=\"553\" height=\"331\"><hr><h2>2. WER HAT\'S ERFUNDEN?</h2><p>Die Stanford University in der Nähe von San Francisco, eine der renommiertesten und forschungsstärksten Universitäten der USA im Jahr 1998.</p><p>Hier wird am<strong> 7. September </strong>der Prototyp von Google gelaunched.</p><p>Zuvor hatte das Projekt noch den Namen <strong>BackRub.</strong></p><p>Als Erfinder von Google gelten <strong>Lawrence „Larry\" Edward Page</strong>, geboren in Michigan und der aus Moskau stammende <strong>Sergey Brin</strong> – damals beide Mitte 20 Jahre alt.</p><p>Sie sind Informatik-Studierende in Stanford und das \"Projekt Suchmaschine\" ist Teil einer akademischen Forschungsarbeit.</p><h2><strong><em>Das Universum der Informationen im Internet einfach zugänglich machen</em></strong></h2><p>Ihre Erfindung sollte sie zu den<strong> reichsten Menschen auf dem Planeten</strong> machen.</p><p>Das Vermögen von Page wird heute auf 116 Milliarden US-Dollar geschätzt, das von Brin auf 112 Milliarden US-Dollar.</p><p>Um das Unternehmen von Anfang an <strong>unter ihrer eigenen Kontrolle </strong>zu behalten, liehen sie sich das Geld nicht von großen Risikokapital-Gebern, sondern in kleinen Mengen von Freunden und Bekannten.</p><img src=\"https://dv3-listandsell.shop-template.de/public/uploaded/2026/Apr/google-mobile-application-smart-phone-screen.webp\" alt=\"Google Blog\" width=\"2560\" height=\"1707\"><p>Ein Konzept, das sich auszahlte: Mittlerweile gilt Google als die <strong>meistbesuchte Webseite der Welt.</strong></p><p>Auch in Deutschland liegt Google mit <strong>über 2 Milliarden Besuchen</strong> im Juli 2021 klar vorne, weit abgeschlagen folgen Wikipedia und Amazon.</p><table style=\"min-width: 25px;\"><colgroup><col style=\"min-width: 25px;\"></colgroup><tbody><tr><td colspan=\"1\" rowspan=\"1\"><h3><strong><em>Top 10 der meistbesuchten Websites in Deutschland:</em></strong></h3><ol><li><p>google.com – 2,2 Mrd</p></li><li><p>wikipedia.org – 833,12 Mio</p></li><li><p>amazon.de – 692,01 Mio</p></li><li><p>youtube.com – 647,39 Mio</p></li><li><p>facebook.com – 562,08 Mio</p></li><li><p>google.de – 504,04 Mio</p></li><li><p>bild.de – 281,43 Mio</p></li><li><p>ebay.de – 241,10 Mio</p></li><li><p>ebay-kleinanzeigen.de – 187,56 Mio</p></li><li><p>instagram.com – 162,62 Mio</p></li></ol><p><em>(Quelle: https://de.semrush.com/blog/top-der-meistbesuchten-webseiten/)</em></p></td></tr></tbody></table><p>Doch was steckt hinter dem Erfolg der Suchmaschine, die das Internet so <strong>nachhaltig verändert</strong> hat? Wie funktioniert Google eigentlich? Was ist das Patentrezept und die Technologie, die hinter Google steckt?</p><hr><h2>3. VON PAGE RANK ZU HUMMINGBIRD</h2><p>Anfangs war es maßgeblich der von Page und Brin entwickelte <strong>PageRank-Algorithmus</strong>, der von der Stanford University zum Patent angemeldet wurde.</p><p>Die beiden Studenten erkannten schnell das <strong>enorme Potenzial</strong> und ließen ihre Doktorarbeiten und Abschlüsse links liegen – und das bis heute.</p><blockquote><h3><strong><em>Die Popularität von Webseiten als ausschlaggebender Faktor</em></strong></h3></blockquote><p>Das <strong>Konzept von PageRank:</strong></p><p>Dank automatisierter Prozesse die Popularität von Webseiten zu analysieren und dann die <strong>populärsten Webseiten für ein bestimmtes Themengebiet</strong> möglichst weit oben in den Suchergebnissen anzuzeigen.</p><p>Das Prinzip ähnelt dem<strong> Zitieren bestimmter Quellen</strong> beim Verfassen akademischer Arbeiten. Je öfter bestimmte Werke dort zitiert werden, desto<strong> populärer und relevanter </strong>sind diese in der Regel.</p><p>Also je <strong>mehr Links auf eine Webseite verweisen</strong>, desto besser wird diese vom PageRank bewertet und priorisiert in den Suchmaschinen-Ergebnissen ausgespielt.</p><p>Auch heute noch spielt PageRank eine Rolle, der heutige Algorithmus wurde jedoch 2013 eingeführt und hört auf den Namen <strong>\"Hummingbird\".</strong></p><img src=\"https://dv3-listandsell.shop-template.de/public/uploaded/2026/Apr/20945347.webp\" alt=\"Google Blog\" width=\"2560\" height=\"1707\"><p>Das Zauberwort bei \"Hummingbird\" ist die <strong>Suchintention.&nbsp;</strong></p><p>Es werden also nicht nur einzelne Wörter einer Suchanfrage berücksichtigt, sondern die Verbindung mehrerer Wörter, um den eigentlichen <strong>Sinn des eingetippten Satzes </strong>zu verstehen.</p><p>Es spielen jedoch auch nach wie vor eine Vielzahl weiterer Faktoren eine Rolle bei der <strong>Zusammenstellung der Suchergebnisse.</strong></p><blockquote><h3><strong><em>Wer googelt, der findet – und das seit 23 Jahren</em></strong></h3></blockquote><p>Damit Google die für die jeweilige Suchanfrage<strong> relevantesten Suchergebnisse</strong> aus den Milliarden von im Index der Suchmaschine gelisteten Webseiten auswählen kann, spielen verschiedene Faktoren eine Rolle, zum Beispiel:</p><table style=\"min-width: 25px;\"><colgroup><col style=\"min-width: 25px;\"></colgroup><tbody><tr><td colspan=\"1\" rowspan=\"1\"><p><strong><em>Wortanalyse</em></strong></p><p>Analyse der Bedeutung der Wörter einer Suchanfrage</p></td></tr><tr><td colspan=\"1\" rowspan=\"1\"><p><strong><em>Abgleich des Suchbegriffs</em></strong></p><p>Passende Seiten aus dem Index werden ermittelt</p></td></tr><tr><td colspan=\"1\" rowspan=\"1\"><p><strong><em>Ranking nützlicher Seiten</em></strong></p><p>Relevante Seiten werden anhand unterschiedlicher Faktoren analysiert und priorisiert angezeigt&nbsp;</p></td></tr><tr><td colspan=\"1\" rowspan=\"1\"><p><strong><em>Die besten Ergebnisse</em></strong></p><p>Mit der schnellsten Ladezeit für das jeweilige Endgerät</p></td></tr><tr><td colspan=\"1\" rowspan=\"1\"><p><strong><em>Kontextbezug</em></strong></p><p>Basierend auf Standort, Suchverlauf und Sucheinstellungen</p></td></tr></tbody></table><p>Auch die<strong> Qualität der Inhalte</strong>, <strong>Geschwindigkeit</strong> des Servers der Seite, der<strong> aktuelle Standort der User:innen,</strong> die Art und <strong>Intention der Suchanfrage</strong> (Beantwortung von Fragen oder Wörterbuchdefinitionen) spielen eine wichtige Rolle.&nbsp;</p><p>Eine wichtige Rolle spielen auch der<strong> Qualitätsfaktor E-A-T</strong>, der Expertise, Autorität und Vertrauenswürdigkeit von Webseiten ermittelt und berücksichtigt und <strong>YMYL (Your money or your life)</strong>.</p><p>YMYL schenkt Webseiten, die eine potenzielle Gefahr für die <strong>Gesundheit oder Finanzen</strong> von Usern darstellen, besondere Aufmerksamkeit.</p><hr><h2>4. INNERHALB VON 20 JAHREN ZUM WELTWEITEN MARKTFÜHRER</h2><p>Google ist auch die weltweit am meisten genutzte Suchmaschine – mit einem beeindruckenden <strong>globalen Marktanteil von über 93%.</strong></p><p>Weit abgeschlagen folgen <strong>Bing und Yahoo.</strong></p><img src=\"https://dv3-listandsell.shop-template.de/public/uploaded/2026/Apr/businessman-suit-stands-red-growth-arrow-up-blue-background-copy-space-text.webp\" alt=\"Blog Google\" width=\"2560\" height=\"1707\"><p>Dabei ermöglichte auch eine geniale <strong>Monetarisierungs-Idee </strong>den überragenden und anhaltenden Erfolg von Google.</p><p>Denn bereits von Anfang an war klar, dass Google sich zu einer<strong> echten Goldgrube</strong> entwickeln würde.</p><p>Der Clou: Den User:innen werden Werbeanzeigen bzw. Produkte angezeigt, die genau zur jeweiligen Suchanfrage passen – bis heute ist dieses Prinzip die <strong>Grundlage der Monetarisierung von Google.</strong></p><blockquote><h3><strong><em>Eine Welt ohne Google. Heute unvorstellbar…</em></strong></h3></blockquote><p>Mittlerweile bietet Google jedoch viel mehr als nur hochqualitative Suchergebnisse, sondern beeinflusst unser Leben jeden Tag aufs Neue mit einer Vielzahl <strong>unterschiedlicher digitaler Services.</strong></p><p>Dazu gehören zum Beispiel das Smartphone-Betriebssystem <em>Android</em>, die Video-Plattform <em>YouTube </em>oder der Karten- und Navigationsdienst <em>Google Maps</em>.</p><img src=\"https://dv3-listandsell.shop-template.de/public/uploaded/2026/Apr/navigate-android-touch-wooden-social-illustrative.webp\" alt=\"Google Smartphone\" width=\"2560\" height=\"1707\"><p>Gebündelt werden alle früheren Google-Unternehmen heute unter der Holding-Dachgesellschaft<strong> Alphabet Inc.</strong></p><p>Insgesamt arbeiten für Google weltweit fast <strong>eine Viertelmillion Menschen.</strong></p><blockquote><h3><strong><em>Nicht alles lief immer glatt – auch bei Google gab es Flops</em></strong></h3></blockquote><p>Dabei gab es jedoch auch einige<strong> Rückschläge und Flops:</strong></p><p>Google scheiterte zum Beispiel mit der Social-Media-Plattform<strong> Google +</strong>, mit der Smartphone-Produktion durch die Übernahme von Motorola, dem Instant-Messaging Dienst <strong>Google Talk</strong> oder mit <strong>Google Compare</strong>, einem Vergleichsportal für die Versicherungs- und Finanzbranche.</p><p>Immer wieder gibt Google die Weiterentwicklung bestimmter Produkte oder Services auf, um Kapazitäten für andere Projekte zu schaffen.</p><p>Der<strong> Erfolg der Google-Suchmaschine</strong>, nach wie vor<strong> bedeutendster Service des Unternehmens</strong>, ist jedoch nicht zu bremsen.</p><hr><h2>5. BELIEBTESTE SUCHANFRAGEN</h2><p>Dabei liefert Google <strong>Antworten auf so ziemlich alle Fragen</strong>, die die Menschheit bewegt.</p><p>Im Jahr 2020 waren natürlich auch die Suchanfragen vom <strong>Coronavirus </strong>beeinflusst.</p><p>Zu den häufigsten Fragen gehörten demnach:</p><p><strong><em>Warum wurden Kelloggs Cornflakes erfunden?</em></strong></p><p><strong><em>Wo ist der Orkan jetzt?</em></strong></p><p>oder:<br></p><p><strong><em>Wann öffnen die Schulen wieder?</em></strong></p><p><strong><em>Die meistgesuchte Person im Jahr 2020:</em></strong></p><h2><strong><em>Joe Biden</em></strong></h2><img src=\"https://dv3-listandsell.shop-template.de/public/uploaded/2026/Apr/vote-button-badges-biden.webp\" alt=\"Blog Inovation\" width=\"2560\" height=\"1396\"><p>Der Dienst ist weltweit mittlerweile <strong>in 173 verschiedenen Sprachen</strong> aktiv.</p><p><em>Der Großteil der heutigen Suchanfragen</em> erfolgt dabei über<strong> mobile Endgeräte.</strong></p><p>Google setzt schon lange auf<strong> \"Mobile First\" – über drei Viertel </strong>aller Suchanfragen erfolgt mittlerweile über mobile Endgeräte.</p><table style=\"min-width: 25px;\"><colgroup><col style=\"min-width: 25px;\"></colgroup><tbody><tr><td colspan=\"1\" rowspan=\"1\"><h3><strong>Die häufigsten Google-Suchbegriffe in Deutschland 2020:</strong></h3><ul><li><p>Coronavirus</p></li><li><p>US Wahl</p></li><li><p>Wetter morgen</p></li><li><p>Wirecard</p></li><li><p>Biontech Aktie</p></li><li><p>Kobe Bryant</p></li><li><p>iPhone 12</p></li><li><p>Disney plus</p></li></ul></td></tr></tbody></table><hr><h2>6. DIE ZUKUNFT: VOICE SEARCH UND MEHR</h2><p>Ein <em>globales Unternehmen wie Google </em>muss sich ständig weiter entwickeln, um jederzeit am <strong>Puls der Zeit </strong>zu sein.</p><p>Ein heißer Trend zurzeit ist <strong>Voice Search</strong>, also die stimmbasierte Suche über Smart Home Devices wie Amazon Alexa, Google Home oder Siri von Apple.</p><img src=\"https://dv3-listandsell.shop-template.de/public/uploaded/2026/Apr/handsome-business-man-using-voice-recognition-app-office.webp\" alt=\"Google Geschichte\" width=\"2560\" height=\"1707\"><p>Daneben gibt es jedoch eine Vielzahl weiterer Zukunftsprojekte, an denen Google an <strong>mehr als 70 Standorten in über 50 Ländern </strong>arbeitet:</p><table style=\"min-width: 25px;\"><colgroup><col style=\"min-width: 25px;\"></colgroup><tbody><tr><td colspan=\"1\" rowspan=\"1\"><p><strong>Wolverine</strong></p><p>Streng geheimes Projekt zur Entwicklung von Hörgeräten für quasi <em>übermenschliche Fähigkeiten </em>über Augmented Reality</p></td></tr><tr><td colspan=\"1\" rowspan=\"1\"><p><a target=\"_blank\" rel=\"noopener\" class=\"text-primary underline\" href=\"https://www.google.com/glass/start/\"><strong>Google Glass</strong></a></p><p>Die Google Glass ist nach einer Unterbrechung zurück – und bietet <em>Daten über einen kleinen Bildschirm nahe dem Auge</em></p></td></tr><tr><td colspan=\"1\" rowspan=\"1\"><p><strong>Autonomes Fahren mit </strong><a target=\"_blank\" rel=\"noopener\" class=\"text-primary underline\" href=\"https://waymo.com/\"><strong>Waymo</strong></a></p><p>Entwicklung von automatisierten Fahrzeugen, insbesondere von <em>führerlosen Taxis</em></p></td></tr><tr><td colspan=\"1\" rowspan=\"1\"><p><a target=\"_blank\" rel=\"noopener\" class=\"text-primary underline\" href=\"https://ai.google/\"><strong>Google Brain</strong></a><strong> und </strong><a target=\"_blank\" rel=\"noopener\" class=\"text-primary underline\" href=\"https://deepmind.com/\"><strong>DeepMind</strong></a></p><p>Forschung im Bereich der <em>künstlichen Intelligenz</em> (AI) zur Verbesserung des menschlichen Lebens und Entwicklung von Smart Home-Technologien</p></td></tr><tr><td colspan=\"1\" rowspan=\"1\"><p><a target=\"_blank\" rel=\"noopener\" class=\"text-primary underline\" href=\"https://x.company/projects/wing/\"><strong>Wing – X</strong></a></p><p>Autonomer Drohnen-Lieferdienst zum Transport von Gütern und zur Reduktion von CO2-Emissionen</p></td></tr></tbody></table><img src=\"https://dv3-listandsell.shop-template.de/public/uploaded/2026/Apr/european-headquarters-google-barrow-street-historic-docklands-dublin.webp\" alt=\"Blog Geschichte\" width=\"2560\" height=\"1385\"><p>Eines ist auf jeden Fall sicher:</p><blockquote><h3>Schon heute gilt Google als<strong> eines der erfolgreichsten Unternehmen der Weltgeschichte</strong>.</h3></blockquote><p>Und das wird mit großer Wahrscheinlichkeit auch in Zukunft so bleiben.</p><hr><h2>7. ERFOLG DANK ORGANISCHEM GOOGLE-TRAFFIC</h2><p>Wohl kein anderes Unternehmen hat das Internet so <strong>nachhaltig verändert wie Google.</strong></p><p>Und die Suchmaschinen-Ergebnisse von Google sind zunehmend ein <strong>Erfolgsfaktor</strong> für kleine- und mittelständische Unternehmen, aber auch für große Konzerne.</p><blockquote><h3><strong><em>Mehr als 2.000.000.000 Suchanfragen pro Jahr</em></strong></h3></blockquote><p>Traffic, der über die Top-Suchergebnisse bei Google erzielt wird, ist organisch und leitet nur solche User auf die Webseite oder den Webshop des Unternehmens, die zuvor <strong>wirklich Interesse an den jeweiligen Dienstleistungen</strong> <strong>oder Produkten bekundet</strong> hatten.</p><img src=\"https://dv3-listandsell.shop-template.de/public/uploaded/2026/Apr/magnifying-glass-with-seo-concepts.webp\" alt=\"Google Blog\" width=\"2560\" height=\"1707\"><p>Ein<strong> großer Vorteil,</strong> insbesondere im Vergleich mit anderen Werbeformen, der<strong> Gold wert </strong>sein und für <strong>steigende Umsätze</strong> sorgen kann.</p><p>Unsere<a target=\"_blank\" rel=\"noopener noreferrer nofollow\" class=\"text-primary underline\" href=\"https://listandsell.de/online-marketing-agentur/suchmaschinenoptimierung-seo-agentur/\"> SEO-(Suchmaschinenoptimierung-)Agentur </a>beschäftigt sich bereits seit vielen Jahren mit der Optimierung der Inhalte von Webseiten und Webshops, um diese möglichst weit oben in den Suchmaschinen-Ergebnissen zu platzieren.</p><p>Dafür nutzen <a target=\"_blank\" rel=\"noopener noreferrer nofollow\" class=\"text-primary underline\" href=\"https://listandsell.de/\">wir</a> professionelle SEO-Tools und unser Wissen rund um die Themen Hummingbird, E-A-T (Expertise, Authoritativeness, und Trustworthiness) sowie die <strong>kontinuierliche Off- und On-Page-SEO-Optimierung</strong> durch den Aufbau von Backlinks und die Erstellung hochwertigen Contents.</p><blockquote><h3><strong><em>Nutzen Sie die Power von Google auch für Ihr Business</em></strong></h3></blockquote><p>Bei einer Suchmaschinen-Optimierung mit List&amp;Sell erhalten Sie<strong> regelmäßige monatliche Reportings</strong> und eine <strong>langfristige Begleitung</strong> und Optimierung Ihrer Webprojekte.</p><p>Bei uns sind Sie genau richtig, wenn Sie die Resultate Ihres Investments sehen möchten.</p><p><a target=\"_blank\" rel=\"noopener noreferrer nofollow\" class=\"text-primary underline\" href=\"https://listandsell.de/kontakt/\">Kontaktieren Sie uns </a>am besten noch heute, damit wir auch Ihre Webseite oder Ihren Webshop auf die <strong>vorderen Ränge bei Google </strong>pushen können.</p><p>Und noch ein Tipp zum Abschluss: Lesen Sie auch unseren Blog-Artikel <a target=\"_blank\" rel=\"noopener noreferrer nofollow\" class=\"text-primary underline\" href=\"https://listandsell.de/den-sommer-sinnvoll-nutzen-7-tipps/\">\"Den Sommer sinnvoll nutzen – 7 Tipps\"</a> und erfahren Sie, wie Sie die Sommermonate nutzen können, um Ihr Leben neu zu justieren und auszurichten.</p><p>Vielen Dank für Ihr Interesse an diesem Blog-Artikel zur Geschichte, Gegenwart und Zukunft von Google – einem der <strong>mächtigsten Unternehmen unserer Zeit.</strong></p><hr><h2>8. QUELLENNACHWEISE</h2><ol><li><p><a target=\"_blank\" rel=\"noopener noreferrer nofollow\" class=\"text-primary underline\" href=\"https://www.google.com/\">https://www.google.com/</a></p></li><li><p><a target=\"_blank\" rel=\"noopener noreferrer nofollow\" class=\"text-primary underline\" href=\"https://gs.statcounter.com/search-engine-market-share/all/worldwide/2019\">https://gs.statcounter.com/search-engine-market-share/all/worldwide/2019</a></p></li><li><p><a target=\"_blank\" rel=\"noopener noreferrer nofollow\" class=\"text-primary underline\" href=\"https://www.sistrix.de/news/der-anteil-mobiler-suchen-ist-hoeher-als-du-denkst-was-du-jetzt-wissen-musst/\">https://www.sistrix.de/news/der-anteil-mobiler-suchen-ist-hoeher-als-du-denkst-was-du-jetzt-wissen-musst/</a></p></li><li><p><a target=\"_blank\" rel=\"noopener noreferrer nofollow\" class=\"text-primary underline\" href=\"https://www.bluemind.tv/technik/technologie/9-projekte-mit-denen-google-die-welt-veraendern-will-371526/\">https://www.bluemind.tv/technik/technologie/9-projekte-mit-denen-google-die-welt-veraendern-will-371526/</a></p></li><li><p><a target=\"_blank\" rel=\"noopener noreferrer nofollow\" class=\"text-primary underline\" href=\"https://www.antenne.de/experten-tipps/technik/google-trends-2020-das-waren-die-haeufigsten-suchanfragen-in-diesem-jahr\">https://www.antenne.de/experten-tipps/technik/google-trends-2020-das-waren-die-haeufigsten-suchanfragen-in-diesem-jahr</a></p></li><li><p><a target=\"_blank\" rel=\"noopener noreferrer nofollow\" class=\"text-primary underline\" href=\"https://about.google/intl/de/products/\">https://about.google/intl/de/products/</a></p></li><li><p><a target=\"_blank\" rel=\"noopener noreferrer nofollow\" class=\"text-primary underline\" href=\"https://www.wired.com/story/larry-page-sergey-brin-step-down/\">https://www.wired.com/story/larry-page-sergey-brin-step-down/</a></p></li><li><p><a target=\"_blank\" rel=\"noopener noreferrer nofollow\" class=\"text-primary underline\" href=\"https://www.google.com/intl/de/search/howsearchworks/algorithms/\">https://www.google.com/intl/de/search/howsearchworks/algorithms/</a></p></li><li><p><a target=\"_blank\" rel=\"noopener noreferrer nofollow\" class=\"text-primary underline\" href=\"https://youtu.be/85Nyi4Xb9PY\">https://youtu.be/85Nyi4Xb9PY</a> (The Invention And History Of Google | Silicon Valley: The Untold Story)</p></li><li><p><a target=\"_blank\" rel=\"noopener noreferrer nofollow\" class=\"text-primary underline\" href=\"https://www.youtube.com/watch?v=x2WDVG0dvnE\">https://www.youtube.com/watch?v=x2WDVG0dvnE</a> (Tradition of Innovation: Larry Page and Sergey Brin, Co-founders)</p></li><li><p><a target=\"_blank\" rel=\"noopener noreferrer nofollow\" class=\"text-primary underline\" href=\"https://www.golem.de/news/hummingbird-neuer-suchalgorithmus-bei-google-1309-101828.html\">https://www.golem.de/news/hummingbird-neuer-suchalgorithmus-bei-google-1309-101828.html</a></p></li><li><p><a target=\"_blank\" rel=\"noopener noreferrer nofollow\" class=\"text-primary underline\" href=\"https://www.trafficdesign.de/knowhow/seo/e-a-t\">https://www.trafficdesign.de/knowhow/seo/e-a-t</a></p></li><li><p><a target=\"_blank\" rel=\"noopener noreferrer nofollow\" class=\"text-primary underline\" href=\"https://de.semrush.com/blog/top-der-meistbesuchten-webseiten/\">https://de.semrush.com/blog/top-der-meistbesuchten-webseiten/</a></p></li><li><p><a target=\"_blank\" rel=\"noopener noreferrer nofollow\" class=\"text-primary underline\" href=\"https://about.google/intl/ALL_de/locations/?region=europe&amp;office=hamburg\">https://about.google/intl/ALL_de/locations/?region=europe&amp;office=hamburg</a></p></li><li><p><a target=\"_blank\" rel=\"noopener noreferrer nofollow\" class=\"text-primary underline\" href=\"https://newmediapassion.com/suchmaschinenoptimierte-websites-weniger-ist-mehr-zumindest-bei-der-anzahl-der-seite/\">https://newmediapassion.com/suchmaschinenoptimierte-websites-weniger-ist-mehr-zumindest-bei-der-anzahl-der-seite/</a></p></li><li><p><a target=\"_blank\" rel=\"noopener noreferrer nofollow\" class=\"text-primary underline\" href=\"https://www.businessinsider.com/google-biggest-product-flops-2018-11\">https://www.businessinsider.com/google-biggest-product-flops-2018-11</a></p></li><li><p><a target=\"_blank\" rel=\"noopener noreferrer nofollow\" class=\"text-primary underline\" href=\"https://www.ingenieur.de/technik/fachbereiche/rekorde/diese-google-projekte-gigantische-flops/\">https://www.ingenieur.de/technik/fachbereiche/rekorde/diese-google-projekte-gigantische-flops/</a></p></li><li><p><a target=\"_blank\" rel=\"noopener noreferrer nofollow\" class=\"text-primary underline\" href=\"https://trends.google.de/trends/yis/2020/DE/\">https://trends.google.de/trends/yis/2020/DE/</a></p></li><li><p><a target=\"_blank\" rel=\"noopener noreferrer nofollow\" class=\"text-primary underline\" href=\"https://business.trustedshops.de/blog/voice-search/\">https://business.trustedshops.de/blog/voice-search/</a></p></li><li><p><a target=\"_blank\" rel=\"noopener noreferrer nofollow\" class=\"text-primary underline\" href=\"https://www.zeit.de/digital/internet/2015-07/neuronale-netzwerke-google-inception?utm_referrer=https%3A%2F%2Fwww.google.com%2F\">https://www.zeit.de/digital/internet/2015-07/neuronale-netzwerke-google-inception?utm_referrer=https%3A%2F%2Fwww.google.com%2F</a></p></li><li><p><a target=\"_blank\" rel=\"noopener noreferrer nofollow\" class=\"text-primary underline\" href=\"https://www.seo-kueche.de/blog/mobile-webseiten-einfluss-auf-ranking/\">https://www.seo-kueche.de/blog/mobile-webseiten-einfluss-auf-ranking/</a></p></li><li><p>Bildquelle: <a target=\"_blank\" rel=\"noopener noreferrer nofollow\" class=\"text-primary underline\" href=\"https://www.freepik.com/\">https://www.freepik.com/</a></p></li></ol><p></p>', 1, 1, 1, 1, 'published', 3626, 6, '2026-05-11 04:01:26', '2026-06-24 07:48:03'),
(3, 'Wie man 2026 einen Blog startet', 'wie-man-2026-einen-blog-startet-1', 'blog/posts/iDBQhpiLWk3ggDwGyrcVhHXRxH88dZx2qjapZ4dv.webp', 'Vom Domain-Kauf bis zum ersten Beitrag — Ihr kompletter Leitfaden.', '<p>Einen Blog zu starten ist 2026 einfacher denn je — und gleichzeitig wettbewerbsintensiver.</p><h2>Wählen Sie Ihre Nische</h2><p>Schmal anfangen, breit wachsen.</p><h2>Plattform auswählen</h2><p>Statische Seiten, Headless CMS oder klassisches WordPress?</p>', 1, 0, 2, 1, 'published', 2910, 9, '2026-05-11 04:01:26', '2026-06-10 01:12:44'),
(12, 'Web Performance optimieren', 'web-performance-optimieren-1', 'blog/posts/co3vQuoqwyGI5Ld9BJ0ABZPgSwQEPaxp9KAhnpHg.webp', 'Konkrete Techniken, die Ihre Seite messbar schneller machen.', '<p>Schnelle Seiten ranken besser und konvertieren besser.</p><h2>Bilder</h2><p>Modernes Format (WebP/AVIF), passende Größe, Lazy Loading.</p><h2>JavaScript</h2><p>Code-Splitting und Dead-Code Elimination.</p>', 0, 0, 3, 1, 'published', 6160, 9, '2026-05-11 04:01:26', '2026-06-10 01:12:44');

-- --------------------------------------------------------

--
-- Table structure for table `blog_categories`
--

CREATE TABLE `blog_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `permalink` varchar(255) NOT NULL,
  `parent_id` bigint(20) UNSIGNED DEFAULT NULL,
  `icon` varchar(255) DEFAULT NULL,
  `short_description` text DEFAULT NULL,
  `is_featured` tinyint(1) NOT NULL DEFAULT 0,
  `is_default` tinyint(1) NOT NULL DEFAULT 0,
  `status` varchar(20) NOT NULL DEFAULT 'active',
  `sort_order` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `blog_categories`
--

INSERT INTO `blog_categories` (`id`, `name`, `permalink`, `parent_id`, `icon`, `short_description`, `is_featured`, `is_default`, `status`, `sort_order`, `created_at`, `updated_at`) VALUES
(1, 'test', 'test', NULL, NULL, NULL, 1, 0, 'published', 2, '2026-05-07 01:04:09', '2026-05-08 02:18:52'),
(2, 'test1', 'test1', NULL, NULL, NULL, 1, 0, 'published', 1, '2026-05-07 01:34:56', '2026-05-08 02:23:12'),
(3, 'test2', 'test2', NULL, NULL, NULL, 0, 0, 'published', 3, '2026-05-07 01:35:28', '2026-05-08 02:18:52'),
(5, 'test4', 'test4', NULL, 'ti ti-book', NULL, 0, 0, 'published', 5, '2026-05-07 01:54:46', '2026-05-08 02:18:52');

-- --------------------------------------------------------

--
-- Table structure for table `blog_category`
--

CREATE TABLE `blog_category` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `blog_id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `is_primary` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `blog_category`
--

INSERT INTO `blog_category` (`id`, `blog_id`, `category_id`, `is_primary`, `created_at`, `updated_at`) VALUES
(3, 2, 2, 1, '2026-05-11 04:01:26', '2026-06-24 02:16:41'),
(20, 12, 5, 1, '2026-05-11 04:01:26', '2026-05-11 04:02:58'),
(43, 3, 1, 0, '2026-05-11 23:52:32', '2026-05-11 23:52:32'),
(51, 2, 1, 0, '2026-06-24 02:16:41', '2026-06-24 02:16:41');

-- --------------------------------------------------------

--
-- Table structure for table `blog_category_translation`
--

CREATE TABLE `blog_category_translation` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `lang` varchar(10) NOT NULL,
  `name` varchar(255) NOT NULL,
  `permalink` varchar(255) NOT NULL,
  `short_description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `blog_category_translation`
--

INSERT INTO `blog_category_translation` (`id`, `category_id`, `lang`, `name`, `permalink`, `short_description`, `created_at`, `updated_at`) VALUES
(1, 1, 'de', 'test', 'test', NULL, '2026-05-07 01:04:09', '2026-05-07 01:04:09'),
(2, 1, 'en', 'test', 'test', NULL, '2026-05-07 01:04:09', '2026-05-07 01:04:09'),
(3, 2, 'de', 'test1', 'test1', NULL, '2026-05-07 01:34:56', '2026-05-08 02:23:12'),
(4, 3, 'de', 'test2', 'test2', NULL, '2026-05-07 01:35:28', '2026-05-07 01:35:28'),
(6, 5, 'de', 'test4', 'test4', NULL, '2026-05-07 01:54:46', '2026-05-07 01:54:46'),
(9, 2, 'en', 'test1', 'test1', NULL, '2026-05-07 02:11:02', '2026-05-07 02:11:02');

-- --------------------------------------------------------

--
-- Table structure for table `blog_tag`
--

CREATE TABLE `blog_tag` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `blog_id` bigint(20) UNSIGNED NOT NULL,
  `tag_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `blog_tags`
--

CREATE TABLE `blog_tags` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `permalink` varchar(255) NOT NULL,
  `short_description` text DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'active',
  `sort_order` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `blog_tags`
--

INSERT INTO `blog_tags` (`id`, `name`, `permalink`, `short_description`, `status`, `sort_order`, `created_at`, `updated_at`) VALUES
(1, 'testtag3', 'testtag3', NULL, 'published', 2, '2026-05-08 04:49:23', '2026-05-11 05:07:22'),
(2, 'testtag2', 'testtag2', NULL, 'published', 1, '2026-05-08 04:53:58', '2026-05-11 05:07:22'),
(3, 'Newtag', 'newtag', 'newtagsat', 'published', 3, '2026-05-09 00:54:23', '2026-05-11 05:07:22'),
(5, 'Tipps', 'tipps', NULL, 'published', 4, '2026-05-11 04:01:25', '2026-06-10 01:13:38');

-- --------------------------------------------------------

--
-- Table structure for table `blog_tag_translation`
--

CREATE TABLE `blog_tag_translation` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tag_id` bigint(20) UNSIGNED NOT NULL,
  `lang` varchar(10) NOT NULL,
  `name` varchar(255) NOT NULL,
  `permalink` varchar(255) NOT NULL,
  `short_description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `blog_tag_translation`
--

INSERT INTO `blog_tag_translation` (`id`, `tag_id`, `lang`, `name`, `permalink`, `short_description`, `created_at`, `updated_at`) VALUES
(1, 1, 'de', 'testtag3', 'testtag3', NULL, '2026-05-08 04:49:23', '2026-05-09 00:54:35'),
(2, 2, 'de', 'testtag2', 'testtag2', NULL, '2026-05-08 04:53:58', '2026-05-08 04:53:58'),
(3, 2, 'en', 'testtag2', 'testtag2', NULL, '2026-05-08 04:53:58', '2026-05-08 04:53:58'),
(4, 3, 'de', 'Newtag', 'newtag', 'newtagsat', '2026-05-09 00:54:23', '2026-05-09 00:54:23'),
(7, 5, 'de', 'Tipps', 'tipps', NULL, '2026-05-11 04:01:25', '2026-05-11 04:01:25'),
(8, 5, 'en', 'Tips', 'tips', NULL, '2026-05-11 04:01:25', '2026-05-11 04:01:25');

-- --------------------------------------------------------

--
-- Table structure for table `blog_translation`
--

CREATE TABLE `blog_translation` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `blog_id` bigint(20) UNSIGNED NOT NULL,
  `lang` varchar(10) NOT NULL,
  `name` varchar(255) NOT NULL,
  `permalink` varchar(255) NOT NULL,
  `short_description` text DEFAULT NULL,
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`content`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `blog_translation`
--

INSERT INTO `blog_translation` (`id`, `blog_id`, `lang`, `name`, `permalink`, `short_description`, `content`, `created_at`, `updated_at`) VALUES
(3, 2, 'de', '10 Tipps für besseren Schlaf', '10-tipps-fur-besseren-schlaf', 'Praktische Strategien, die Ihre Schlafqualität ab heute Nacht verbessern.', '\"<img src=\\\"\\/public\\/uploaded\\/2026\\/Apr\\/woman-is-typing-google-search-engine-from-laptop-cell-phone-google-is-biggest-internet-search-engine-world.webp\\\" alt=\\\"GOOGLE \\u2013 GESCHICHTE, GEGENWART UND ZUKUNFT\\\"><h2>1. ERINNERN SIE SICH NOCH?<\\/h2><p>Vielleicht erinnern Sie sich auch noch an die <strong>graue Internet-Vorzeit<\\/strong> Mitte und Ende der 1990er Jahre?<\\/p><p>Genau, damals, als die Modems noch so<a target=\\\"_blank\\\" rel=\\\"noopener\\\" class=\\\"text-primary underline\\\" href=\\\"https:\\/\\/www.youtube.com\\/watch?v=aV8DEJ8ydJQ\\\"> sch\\u00f6ne Ger\\u00e4usche<\\/a> von sich gaben und man sich beim Download eines 50kb Bildes doch lieber noch kurz einen Kaffee machen ging, um die Wartezeit zu \\u00fcberbr\\u00fccken<\\/p><p>Damals, als Mann oder Frau sich noch die Frage stellte, <strong>welche Suchmaschine<\\/strong> denn jetzt benutzt werden sollte.<\\/p><p><em>Altavista, Yahoo oder Fireball?<\\/em><\\/p><p>Die Resultate lie\\u00dfen jedoch zu w\\u00fcnschen \\u00fcbrig.&nbsp;<\\/p><p>Oftmals verbargen sich die<strong> passenden gesuchten Seiten<\\/strong> weit unten in den angezeigten Suchmaschinen-Ergebnissen und waren nur m\\u00fchselig zu erreichen und aufzurufen.<\\/p><img src=\\\"https:\\/\\/dv3-listandsell.shop-template.de\\/public\\/uploaded\\/2026\\/Apr\\/3982.webp\\\" alt=\\\"Google Blog\\\" width=\\\"2560\\\" height=\\\"1280\\\"><p>Dann kam Google auf den Markt und <strong>pl\\u00f6tzlich war alles anders.<\\/strong><\\/p><h2><strong><em>Ja, es gab eine Zeit vor Google\\u2026<\\/em><\\/strong><\\/h2><p>Aus einem unbekannten Grund waren die Suchergebnisse bei Google besser, einfach passender, immer mehr Menschen fingen an, <strong>ausschlie\\u00dflich Google als Suchmaschine zu nutzen.<\\/strong><\\/p><p><em>Doch: Was machte Google anders als die Anderen? Wie wichtig ist Google heute wirklich? Und wie sieht die Zukunft des US-amerikanischen Vorzeigeunternehmens aus, das wie kaum ein anderes unser aller Leben ma\\u00dfgeblich ver\\u00e4ndert hat?<\\/em><\\/p><p>Diesen Fragen m\\u00f6chte ich in diesem neuen Artikel f\\u00fcr das List&amp;Sell-Blog auf den Grund gehen und lade Sie herzlich ein auf eine spannende<strong> Reise in die Welt von Google!<\\/strong><\\/p><p><em>So sah das Interface in den Anfangstagen von Google aus \\u2013 gar nicht so viel anders als heute, oder?<\\/em><\\/p><img src=\\\"https:\\/\\/dv3-listandsell.shop-template.de\\/public\\/uploaded\\/2026\\/Apr\\/google2.webp\\\" alt=\\\"Google Blog\\\" width=\\\"553\\\" height=\\\"331\\\"><hr><h2>2. WER HAT\'S ERFUNDEN?<\\/h2><p>Die Stanford University in der N\\u00e4he von San Francisco, eine der renommiertesten und forschungsst\\u00e4rksten Universit\\u00e4ten der USA im Jahr 1998.<\\/p><p>Hier wird am<strong> 7. September <\\/strong>der Prototyp von Google gelaunched.<\\/p><p>Zuvor hatte das Projekt noch den Namen <strong>BackRub.<\\/strong><\\/p><p>Als Erfinder von Google gelten <strong>Lawrence \\u201eLarry\\\" Edward Page<\\/strong>, geboren in Michigan und der aus Moskau stammende <strong>Sergey Brin<\\/strong> \\u2013 damals beide Mitte 20 Jahre alt.<\\/p><p>Sie sind Informatik-Studierende in Stanford und das \\\"Projekt Suchmaschine\\\" ist Teil einer akademischen Forschungsarbeit.<\\/p><h2><strong><em>Das Universum der Informationen im Internet einfach zug\\u00e4nglich machen<\\/em><\\/strong><\\/h2><p>Ihre Erfindung sollte sie zu den<strong> reichsten Menschen auf dem Planeten<\\/strong> machen.<\\/p><p>Das Verm\\u00f6gen von Page wird heute auf 116 Milliarden US-Dollar gesch\\u00e4tzt, das von Brin auf 112 Milliarden US-Dollar.<\\/p><p>Um das Unternehmen von Anfang an <strong>unter ihrer eigenen Kontrolle <\\/strong>zu behalten, liehen sie sich das Geld nicht von gro\\u00dfen Risikokapital-Gebern, sondern in kleinen Mengen von Freunden und Bekannten.<\\/p><img src=\\\"https:\\/\\/dv3-listandsell.shop-template.de\\/public\\/uploaded\\/2026\\/Apr\\/google-mobile-application-smart-phone-screen.webp\\\" alt=\\\"Google Blog\\\" width=\\\"2560\\\" height=\\\"1707\\\"><p>Ein Konzept, das sich auszahlte: Mittlerweile gilt Google als die <strong>meistbesuchte Webseite der Welt.<\\/strong><\\/p><p>Auch in Deutschland liegt Google mit <strong>\\u00fcber 2 Milliarden Besuchen<\\/strong> im Juli 2021 klar vorne, weit abgeschlagen folgen Wikipedia und Amazon.<\\/p><table style=\\\"min-width: 25px;\\\"><colgroup><col style=\\\"min-width: 25px;\\\"><\\/colgroup><tbody><tr><td colspan=\\\"1\\\" rowspan=\\\"1\\\"><h3><strong><em>Top 10 der meistbesuchten Websites in Deutschland:<\\/em><\\/strong><\\/h3><ol><li><p>google.com \\u2013 2,2 Mrd<\\/p><\\/li><li><p>wikipedia.org \\u2013 833,12 Mio<\\/p><\\/li><li><p>amazon.de \\u2013 692,01 Mio<\\/p><\\/li><li><p>youtube.com \\u2013 647,39 Mio<\\/p><\\/li><li><p>facebook.com \\u2013 562,08 Mio<\\/p><\\/li><li><p>google.de \\u2013 504,04 Mio<\\/p><\\/li><li><p>bild.de \\u2013 281,43 Mio<\\/p><\\/li><li><p>ebay.de \\u2013 241,10 Mio<\\/p><\\/li><li><p>ebay-kleinanzeigen.de \\u2013 187,56 Mio<\\/p><\\/li><li><p>instagram.com \\u2013 162,62 Mio<\\/p><\\/li><\\/ol><p><em>(Quelle: https:\\/\\/de.semrush.com\\/blog\\/top-der-meistbesuchten-webseiten\\/)<\\/em><\\/p><\\/td><\\/tr><\\/tbody><\\/table><p>Doch was steckt hinter dem Erfolg der Suchmaschine, die das Internet so <strong>nachhaltig ver\\u00e4ndert<\\/strong> hat? Wie funktioniert Google eigentlich? Was ist das Patentrezept und die Technologie, die hinter Google steckt?<\\/p><hr><h2>3. VON PAGE RANK ZU HUMMINGBIRD<\\/h2><p>Anfangs war es ma\\u00dfgeblich der von Page und Brin entwickelte <strong>PageRank-Algorithmus<\\/strong>, der von der Stanford University zum Patent angemeldet wurde.<\\/p><p>Die beiden Studenten erkannten schnell das <strong>enorme Potenzial<\\/strong> und lie\\u00dfen ihre Doktorarbeiten und Abschl\\u00fcsse links liegen \\u2013 und das bis heute.<\\/p><blockquote><h3><strong><em>Die Popularit\\u00e4t von Webseiten als ausschlaggebender Faktor<\\/em><\\/strong><\\/h3><\\/blockquote><p>Das <strong>Konzept von PageRank:<\\/strong><\\/p><p>Dank automatisierter Prozesse die Popularit\\u00e4t von Webseiten zu analysieren und dann die <strong>popul\\u00e4rsten Webseiten f\\u00fcr ein bestimmtes Themengebiet<\\/strong> m\\u00f6glichst weit oben in den Suchergebnissen anzuzeigen.<\\/p><p>Das Prinzip \\u00e4hnelt dem<strong> Zitieren bestimmter Quellen<\\/strong> beim Verfassen akademischer Arbeiten. Je \\u00f6fter bestimmte Werke dort zitiert werden, desto<strong> popul\\u00e4rer und relevanter <\\/strong>sind diese in der Regel.<\\/p><p>Also je <strong>mehr Links auf eine Webseite verweisen<\\/strong>, desto besser wird diese vom PageRank bewertet und priorisiert in den Suchmaschinen-Ergebnissen ausgespielt.<\\/p><p>Auch heute noch spielt PageRank eine Rolle, der heutige Algorithmus wurde jedoch 2013 eingef\\u00fchrt und h\\u00f6rt auf den Namen <strong>\\\"Hummingbird\\\".<\\/strong><\\/p><img src=\\\"https:\\/\\/dv3-listandsell.shop-template.de\\/public\\/uploaded\\/2026\\/Apr\\/20945347.webp\\\" alt=\\\"Google Blog\\\" width=\\\"2560\\\" height=\\\"1707\\\"><p>Das Zauberwort bei \\\"Hummingbird\\\" ist die <strong>Suchintention.&nbsp;<\\/strong><\\/p><p>Es werden also nicht nur einzelne W\\u00f6rter einer Suchanfrage ber\\u00fccksichtigt, sondern die Verbindung mehrerer W\\u00f6rter, um den eigentlichen <strong>Sinn des eingetippten Satzes <\\/strong>zu verstehen.<\\/p><p>Es spielen jedoch auch nach wie vor eine Vielzahl weiterer Faktoren eine Rolle bei der <strong>Zusammenstellung der Suchergebnisse.<\\/strong><\\/p><blockquote><h3><strong><em>Wer googelt, der findet \\u2013 und das seit 23 Jahren<\\/em><\\/strong><\\/h3><\\/blockquote><p>Damit Google die f\\u00fcr die jeweilige Suchanfrage<strong> relevantesten Suchergebnisse<\\/strong> aus den Milliarden von im Index der Suchmaschine gelisteten Webseiten ausw\\u00e4hlen kann, spielen verschiedene Faktoren eine Rolle, zum Beispiel:<\\/p><table style=\\\"min-width: 25px;\\\"><colgroup><col style=\\\"min-width: 25px;\\\"><\\/colgroup><tbody><tr><td colspan=\\\"1\\\" rowspan=\\\"1\\\"><p><strong><em>Wortanalyse<\\/em><\\/strong><\\/p><p>Analyse der Bedeutung der W\\u00f6rter einer Suchanfrage<\\/p><\\/td><\\/tr><tr><td colspan=\\\"1\\\" rowspan=\\\"1\\\"><p><strong><em>Abgleich des Suchbegriffs<\\/em><\\/strong><\\/p><p>Passende Seiten aus dem Index werden ermittelt<\\/p><\\/td><\\/tr><tr><td colspan=\\\"1\\\" rowspan=\\\"1\\\"><p><strong><em>Ranking n\\u00fctzlicher Seiten<\\/em><\\/strong><\\/p><p>Relevante Seiten werden anhand unterschiedlicher Faktoren analysiert und priorisiert angezeigt&nbsp;<\\/p><\\/td><\\/tr><tr><td colspan=\\\"1\\\" rowspan=\\\"1\\\"><p><strong><em>Die besten Ergebnisse<\\/em><\\/strong><\\/p><p>Mit der schnellsten Ladezeit f\\u00fcr das jeweilige Endger\\u00e4t<\\/p><\\/td><\\/tr><tr><td colspan=\\\"1\\\" rowspan=\\\"1\\\"><p><strong><em>Kontextbezug<\\/em><\\/strong><\\/p><p>Basierend auf Standort, Suchverlauf und Sucheinstellungen<\\/p><\\/td><\\/tr><\\/tbody><\\/table><p>Auch die<strong> Qualit\\u00e4t der Inhalte<\\/strong>, <strong>Geschwindigkeit<\\/strong> des Servers der Seite, der<strong> aktuelle Standort der User:innen,<\\/strong> die Art und <strong>Intention der Suchanfrage<\\/strong> (Beantwortung von Fragen oder W\\u00f6rterbuchdefinitionen) spielen eine wichtige Rolle.&nbsp;<\\/p><p>Eine wichtige Rolle spielen auch der<strong> Qualit\\u00e4tsfaktor E-A-T<\\/strong>, der Expertise, Autorit\\u00e4t und Vertrauensw\\u00fcrdigkeit von Webseiten ermittelt und ber\\u00fccksichtigt und <strong>YMYL (Your money or your life)<\\/strong>.<\\/p><p>YMYL schenkt Webseiten, die eine potenzielle Gefahr f\\u00fcr die <strong>Gesundheit oder Finanzen<\\/strong> von Usern darstellen, besondere Aufmerksamkeit.<\\/p><hr><h2>4. INNERHALB VON 20 JAHREN ZUM WELTWEITEN MARKTF\\u00dcHRER<\\/h2><p>Google ist auch die weltweit am meisten genutzte Suchmaschine \\u2013 mit einem beeindruckenden <strong>globalen Marktanteil von \\u00fcber 93%.<\\/strong><\\/p><p>Weit abgeschlagen folgen <strong>Bing und Yahoo.<\\/strong><\\/p><img src=\\\"https:\\/\\/dv3-listandsell.shop-template.de\\/public\\/uploaded\\/2026\\/Apr\\/businessman-suit-stands-red-growth-arrow-up-blue-background-copy-space-text.webp\\\" alt=\\\"Blog Google\\\" width=\\\"2560\\\" height=\\\"1707\\\"><p>Dabei erm\\u00f6glichte auch eine geniale <strong>Monetarisierungs-Idee <\\/strong>den \\u00fcberragenden und anhaltenden Erfolg von Google.<\\/p><p>Denn bereits von Anfang an war klar, dass Google sich zu einer<strong> echten Goldgrube<\\/strong> entwickeln w\\u00fcrde.<\\/p><p>Der Clou: Den User:innen werden Werbeanzeigen bzw. Produkte angezeigt, die genau zur jeweiligen Suchanfrage passen \\u2013 bis heute ist dieses Prinzip die <strong>Grundlage der Monetarisierung von Google.<\\/strong><\\/p><blockquote><h3><strong><em>Eine Welt ohne Google. Heute unvorstellbar\\u2026<\\/em><\\/strong><\\/h3><\\/blockquote><p>Mittlerweile bietet Google jedoch viel mehr als nur hochqualitative Suchergebnisse, sondern beeinflusst unser Leben jeden Tag aufs Neue mit einer Vielzahl <strong>unterschiedlicher digitaler Services.<\\/strong><\\/p><p>Dazu geh\\u00f6ren zum Beispiel das Smartphone-Betriebssystem <em>Android<\\/em>, die Video-Plattform <em>YouTube <\\/em>oder der Karten- und Navigationsdienst <em>Google Maps<\\/em>.<\\/p><img src=\\\"https:\\/\\/dv3-listandsell.shop-template.de\\/public\\/uploaded\\/2026\\/Apr\\/navigate-android-touch-wooden-social-illustrative.webp\\\" alt=\\\"Google Smartphone\\\" width=\\\"2560\\\" height=\\\"1707\\\"><p>Geb\\u00fcndelt werden alle fr\\u00fcheren Google-Unternehmen heute unter der Holding-Dachgesellschaft<strong> Alphabet Inc.<\\/strong><\\/p><p>Insgesamt arbeiten f\\u00fcr Google weltweit fast <strong>eine Viertelmillion Menschen.<\\/strong><\\/p><blockquote><h3><strong><em>Nicht alles lief immer glatt \\u2013 auch bei Google gab es Flops<\\/em><\\/strong><\\/h3><\\/blockquote><p>Dabei gab es jedoch auch einige<strong> R\\u00fcckschl\\u00e4ge und Flops:<\\/strong><\\/p><p>Google scheiterte zum Beispiel mit der Social-Media-Plattform<strong> Google +<\\/strong>, mit der Smartphone-Produktion durch die \\u00dcbernahme von Motorola, dem Instant-Messaging Dienst <strong>Google Talk<\\/strong> oder mit <strong>Google Compare<\\/strong>, einem Vergleichsportal f\\u00fcr die Versicherungs- und Finanzbranche.<\\/p><p>Immer wieder gibt Google die Weiterentwicklung bestimmter Produkte oder Services auf, um Kapazit\\u00e4ten f\\u00fcr andere Projekte zu schaffen.<\\/p><p>Der<strong> Erfolg der Google-Suchmaschine<\\/strong>, nach wie vor<strong> bedeutendster Service des Unternehmens<\\/strong>, ist jedoch nicht zu bremsen.<\\/p><hr><h2>5. BELIEBTESTE SUCHANFRAGEN<\\/h2><p>Dabei liefert Google <strong>Antworten auf so ziemlich alle Fragen<\\/strong>, die die Menschheit bewegt.<\\/p><p>Im Jahr 2020 waren nat\\u00fcrlich auch die Suchanfragen vom <strong>Coronavirus <\\/strong>beeinflusst.<\\/p><p>Zu den h\\u00e4ufigsten Fragen geh\\u00f6rten demnach:<\\/p><p><strong><em>Warum wurden Kelloggs Cornflakes erfunden?<\\/em><\\/strong><\\/p><p><strong><em>Wo ist der Orkan jetzt?<\\/em><\\/strong><\\/p><p>oder:<br><\\/p><p><strong><em>Wann \\u00f6ffnen die Schulen wieder?<\\/em><\\/strong><\\/p><p><strong><em>Die meistgesuchte Person im Jahr 2020:<\\/em><\\/strong><\\/p><h2><strong><em>Joe Biden<\\/em><\\/strong><\\/h2><img src=\\\"https:\\/\\/dv3-listandsell.shop-template.de\\/public\\/uploaded\\/2026\\/Apr\\/vote-button-badges-biden.webp\\\" alt=\\\"Blog Inovation\\\" width=\\\"2560\\\" height=\\\"1396\\\"><p>Der Dienst ist weltweit mittlerweile <strong>in 173 verschiedenen Sprachen<\\/strong> aktiv.<\\/p><p><em>Der Gro\\u00dfteil der heutigen Suchanfragen<\\/em> erfolgt dabei \\u00fcber<strong> mobile Endger\\u00e4te.<\\/strong><\\/p><p>Google setzt schon lange auf<strong> \\\"Mobile First\\\" \\u2013 \\u00fcber drei Viertel <\\/strong>aller Suchanfragen erfolgt mittlerweile \\u00fcber mobile Endger\\u00e4te.<\\/p><table style=\\\"min-width: 25px;\\\"><colgroup><col style=\\\"min-width: 25px;\\\"><\\/colgroup><tbody><tr><td colspan=\\\"1\\\" rowspan=\\\"1\\\"><h3><strong>Die h\\u00e4ufigsten Google-Suchbegriffe in Deutschland 2020:<\\/strong><\\/h3><ul><li><p>Coronavirus<\\/p><\\/li><li><p>US Wahl<\\/p><\\/li><li><p>Wetter morgen<\\/p><\\/li><li><p>Wirecard<\\/p><\\/li><li><p>Biontech Aktie<\\/p><\\/li><li><p>Kobe Bryant<\\/p><\\/li><li><p>iPhone 12<\\/p><\\/li><li><p>Disney plus<\\/p><\\/li><\\/ul><\\/td><\\/tr><\\/tbody><\\/table><hr><h2>6. DIE ZUKUNFT: VOICE SEARCH UND MEHR<\\/h2><p>Ein <em>globales Unternehmen wie Google <\\/em>muss sich st\\u00e4ndig weiter entwickeln, um jederzeit am <strong>Puls der Zeit <\\/strong>zu sein.<\\/p><p>Ein hei\\u00dfer Trend zurzeit ist <strong>Voice Search<\\/strong>, also die stimmbasierte Suche \\u00fcber Smart Home Devices wie Amazon Alexa, Google Home oder Siri von Apple.<\\/p><img src=\\\"https:\\/\\/dv3-listandsell.shop-template.de\\/public\\/uploaded\\/2026\\/Apr\\/handsome-business-man-using-voice-recognition-app-office.webp\\\" alt=\\\"Google Geschichte\\\" width=\\\"2560\\\" height=\\\"1707\\\"><p>Daneben gibt es jedoch eine Vielzahl weiterer Zukunftsprojekte, an denen Google an <strong>mehr als 70 Standorten in \\u00fcber 50 L\\u00e4ndern <\\/strong>arbeitet:<\\/p><table style=\\\"min-width: 25px;\\\"><colgroup><col style=\\\"min-width: 25px;\\\"><\\/colgroup><tbody><tr><td colspan=\\\"1\\\" rowspan=\\\"1\\\"><p><strong>Wolverine<\\/strong><\\/p><p>Streng geheimes Projekt zur Entwicklung von H\\u00f6rger\\u00e4ten f\\u00fcr quasi <em>\\u00fcbermenschliche F\\u00e4higkeiten <\\/em>\\u00fcber Augmented Reality<\\/p><\\/td><\\/tr><tr><td colspan=\\\"1\\\" rowspan=\\\"1\\\"><p><a target=\\\"_blank\\\" rel=\\\"noopener\\\" class=\\\"text-primary underline\\\" href=\\\"https:\\/\\/www.google.com\\/glass\\/start\\/\\\"><strong>Google Glass<\\/strong><\\/a><\\/p><p>Die Google Glass ist nach einer Unterbrechung zur\\u00fcck \\u2013 und bietet <em>Daten \\u00fcber einen kleinen Bildschirm nahe dem Auge<\\/em><\\/p><\\/td><\\/tr><tr><td colspan=\\\"1\\\" rowspan=\\\"1\\\"><p><strong>Autonomes Fahren mit <\\/strong><a target=\\\"_blank\\\" rel=\\\"noopener\\\" class=\\\"text-primary underline\\\" href=\\\"https:\\/\\/waymo.com\\/\\\"><strong>Waymo<\\/strong><\\/a><\\/p><p>Entwicklung von automatisierten Fahrzeugen, insbesondere von <em>f\\u00fchrerlosen Taxis<\\/em><\\/p><\\/td><\\/tr><tr><td colspan=\\\"1\\\" rowspan=\\\"1\\\"><p><a target=\\\"_blank\\\" rel=\\\"noopener\\\" class=\\\"text-primary underline\\\" href=\\\"https:\\/\\/ai.google\\/\\\"><strong>Google Brain<\\/strong><\\/a><strong> und <\\/strong><a target=\\\"_blank\\\" rel=\\\"noopener\\\" class=\\\"text-primary underline\\\" href=\\\"https:\\/\\/deepmind.com\\/\\\"><strong>DeepMind<\\/strong><\\/a><\\/p><p>Forschung im Bereich der <em>k\\u00fcnstlichen Intelligenz<\\/em> (AI) zur Verbesserung des menschlichen Lebens und Entwicklung von Smart Home-Technologien<\\/p><\\/td><\\/tr><tr><td colspan=\\\"1\\\" rowspan=\\\"1\\\"><p><a target=\\\"_blank\\\" rel=\\\"noopener\\\" class=\\\"text-primary underline\\\" href=\\\"https:\\/\\/x.company\\/projects\\/wing\\/\\\"><strong>Wing \\u2013 X<\\/strong><\\/a><\\/p><p>Autonomer Drohnen-Lieferdienst zum Transport von G\\u00fctern und zur Reduktion von CO2-Emissionen<\\/p><\\/td><\\/tr><\\/tbody><\\/table><img src=\\\"https:\\/\\/dv3-listandsell.shop-template.de\\/public\\/uploaded\\/2026\\/Apr\\/european-headquarters-google-barrow-street-historic-docklands-dublin.webp\\\" alt=\\\"Blog Geschichte\\\" width=\\\"2560\\\" height=\\\"1385\\\"><p>Eines ist auf jeden Fall sicher:<\\/p><blockquote><h3>Schon heute gilt Google als<strong> eines der erfolgreichsten Unternehmen der Weltgeschichte<\\/strong>.<\\/h3><\\/blockquote><p>Und das wird mit gro\\u00dfer Wahrscheinlichkeit auch in Zukunft so bleiben.<\\/p><hr><h2>7. ERFOLG DANK ORGANISCHEM GOOGLE-TRAFFIC<\\/h2><p>Wohl kein anderes Unternehmen hat das Internet so <strong>nachhaltig ver\\u00e4ndert wie Google.<\\/strong><\\/p><p>Und die Suchmaschinen-Ergebnisse von Google sind zunehmend ein <strong>Erfolgsfaktor<\\/strong> f\\u00fcr kleine- und mittelst\\u00e4ndische Unternehmen, aber auch f\\u00fcr gro\\u00dfe Konzerne.<\\/p><blockquote><h3><strong><em>Mehr als 2.000.000.000 Suchanfragen pro Jahr<\\/em><\\/strong><\\/h3><\\/blockquote><p>Traffic, der \\u00fcber die Top-Suchergebnisse bei Google erzielt wird, ist organisch und leitet nur solche User auf die Webseite oder den Webshop des Unternehmens, die zuvor <strong>wirklich Interesse an den jeweiligen Dienstleistungen<\\/strong> <strong>oder Produkten bekundet<\\/strong> hatten.<\\/p><img src=\\\"https:\\/\\/dv3-listandsell.shop-template.de\\/public\\/uploaded\\/2026\\/Apr\\/magnifying-glass-with-seo-concepts.webp\\\" alt=\\\"Google Blog\\\" width=\\\"2560\\\" height=\\\"1707\\\"><p>Ein<strong> gro\\u00dfer Vorteil,<\\/strong> insbesondere im Vergleich mit anderen Werbeformen, der<strong> Gold wert <\\/strong>sein und f\\u00fcr <strong>steigende Ums\\u00e4tze<\\/strong> sorgen kann.<\\/p><p>Unsere<a target=\\\"_blank\\\" rel=\\\"noopener noreferrer nofollow\\\" class=\\\"text-primary underline\\\" href=\\\"https:\\/\\/listandsell.de\\/online-marketing-agentur\\/suchmaschinenoptimierung-seo-agentur\\/\\\"> SEO-(Suchmaschinenoptimierung-)Agentur <\\/a>besch\\u00e4ftigt sich bereits seit vielen Jahren mit der Optimierung der Inhalte von Webseiten und Webshops, um diese m\\u00f6glichst weit oben in den Suchmaschinen-Ergebnissen zu platzieren.<\\/p><p>Daf\\u00fcr nutzen <a target=\\\"_blank\\\" rel=\\\"noopener noreferrer nofollow\\\" class=\\\"text-primary underline\\\" href=\\\"https:\\/\\/listandsell.de\\/\\\">wir<\\/a> professionelle SEO-Tools und unser Wissen rund um die Themen Hummingbird, E-A-T (Expertise, Authoritativeness, und Trustworthiness) sowie die <strong>kontinuierliche Off- und On-Page-SEO-Optimierung<\\/strong> durch den Aufbau von Backlinks und die Erstellung hochwertigen Contents.<\\/p><blockquote><h3><strong><em>Nutzen Sie die Power von Google auch f\\u00fcr Ihr Business<\\/em><\\/strong><\\/h3><\\/blockquote><p>Bei einer Suchmaschinen-Optimierung mit List&amp;Sell erhalten Sie<strong> regelm\\u00e4\\u00dfige monatliche Reportings<\\/strong> und eine <strong>langfristige Begleitung<\\/strong> und Optimierung Ihrer Webprojekte.<\\/p><p>Bei uns sind Sie genau richtig, wenn Sie die Resultate Ihres Investments sehen m\\u00f6chten.<\\/p><p><a target=\\\"_blank\\\" rel=\\\"noopener noreferrer nofollow\\\" class=\\\"text-primary underline\\\" href=\\\"https:\\/\\/listandsell.de\\/kontakt\\/\\\">Kontaktieren Sie uns <\\/a>am besten noch heute, damit wir auch Ihre Webseite oder Ihren Webshop auf die <strong>vorderen R\\u00e4nge bei Google <\\/strong>pushen k\\u00f6nnen.<\\/p><p>Und noch ein Tipp zum Abschluss: Lesen Sie auch unseren Blog-Artikel <a target=\\\"_blank\\\" rel=\\\"noopener noreferrer nofollow\\\" class=\\\"text-primary underline\\\" href=\\\"https:\\/\\/listandsell.de\\/den-sommer-sinnvoll-nutzen-7-tipps\\/\\\">\\\"Den Sommer sinnvoll nutzen \\u2013 7 Tipps\\\"<\\/a> und erfahren Sie, wie Sie die Sommermonate nutzen k\\u00f6nnen, um Ihr Leben neu zu justieren und auszurichten.<\\/p><p>Vielen Dank f\\u00fcr Ihr Interesse an diesem Blog-Artikel zur Geschichte, Gegenwart und Zukunft von Google \\u2013 einem der <strong>m\\u00e4chtigsten Unternehmen unserer Zeit.<\\/strong><\\/p><hr><h2>8. QUELLENNACHWEISE<\\/h2><ol><li><p><a target=\\\"_blank\\\" rel=\\\"noopener noreferrer nofollow\\\" class=\\\"text-primary underline\\\" href=\\\"https:\\/\\/www.google.com\\/\\\">https:\\/\\/www.google.com\\/<\\/a><\\/p><\\/li><li><p><a target=\\\"_blank\\\" rel=\\\"noopener noreferrer nofollow\\\" class=\\\"text-primary underline\\\" href=\\\"https:\\/\\/gs.statcounter.com\\/search-engine-market-share\\/all\\/worldwide\\/2019\\\">https:\\/\\/gs.statcounter.com\\/search-engine-market-share\\/all\\/worldwide\\/2019<\\/a><\\/p><\\/li><li><p><a target=\\\"_blank\\\" rel=\\\"noopener noreferrer nofollow\\\" class=\\\"text-primary underline\\\" href=\\\"https:\\/\\/www.sistrix.de\\/news\\/der-anteil-mobiler-suchen-ist-hoeher-als-du-denkst-was-du-jetzt-wissen-musst\\/\\\">https:\\/\\/www.sistrix.de\\/news\\/der-anteil-mobiler-suchen-ist-hoeher-als-du-denkst-was-du-jetzt-wissen-musst\\/<\\/a><\\/p><\\/li><li><p><a target=\\\"_blank\\\" rel=\\\"noopener noreferrer nofollow\\\" class=\\\"text-primary underline\\\" href=\\\"https:\\/\\/www.bluemind.tv\\/technik\\/technologie\\/9-projekte-mit-denen-google-die-welt-veraendern-will-371526\\/\\\">https:\\/\\/www.bluemind.tv\\/technik\\/technologie\\/9-projekte-mit-denen-google-die-welt-veraendern-will-371526\\/<\\/a><\\/p><\\/li><li><p><a target=\\\"_blank\\\" rel=\\\"noopener noreferrer nofollow\\\" class=\\\"text-primary underline\\\" href=\\\"https:\\/\\/www.antenne.de\\/experten-tipps\\/technik\\/google-trends-2020-das-waren-die-haeufigsten-suchanfragen-in-diesem-jahr\\\">https:\\/\\/www.antenne.de\\/experten-tipps\\/technik\\/google-trends-2020-das-waren-die-haeufigsten-suchanfragen-in-diesem-jahr<\\/a><\\/p><\\/li><li><p><a target=\\\"_blank\\\" rel=\\\"noopener noreferrer nofollow\\\" class=\\\"text-primary underline\\\" href=\\\"https:\\/\\/about.google\\/intl\\/de\\/products\\/\\\">https:\\/\\/about.google\\/intl\\/de\\/products\\/<\\/a><\\/p><\\/li><li><p><a target=\\\"_blank\\\" rel=\\\"noopener noreferrer nofollow\\\" class=\\\"text-primary underline\\\" href=\\\"https:\\/\\/www.wired.com\\/story\\/larry-page-sergey-brin-step-down\\/\\\">https:\\/\\/www.wired.com\\/story\\/larry-page-sergey-brin-step-down\\/<\\/a><\\/p><\\/li><li><p><a target=\\\"_blank\\\" rel=\\\"noopener noreferrer nofollow\\\" class=\\\"text-primary underline\\\" href=\\\"https:\\/\\/www.google.com\\/intl\\/de\\/search\\/howsearchworks\\/algorithms\\/\\\">https:\\/\\/www.google.com\\/intl\\/de\\/search\\/howsearchworks\\/algorithms\\/<\\/a><\\/p><\\/li><li><p><a target=\\\"_blank\\\" rel=\\\"noopener noreferrer nofollow\\\" class=\\\"text-primary underline\\\" href=\\\"https:\\/\\/youtu.be\\/85Nyi4Xb9PY\\\">https:\\/\\/youtu.be\\/85Nyi4Xb9PY<\\/a> (The Invention And History Of Google | Silicon Valley: The Untold Story)<\\/p><\\/li><li><p><a target=\\\"_blank\\\" rel=\\\"noopener noreferrer nofollow\\\" class=\\\"text-primary underline\\\" href=\\\"https:\\/\\/www.youtube.com\\/watch?v=x2WDVG0dvnE\\\">https:\\/\\/www.youtube.com\\/watch?v=x2WDVG0dvnE<\\/a> (Tradition of Innovation: Larry Page and Sergey Brin, Co-founders)<\\/p><\\/li><li><p><a target=\\\"_blank\\\" rel=\\\"noopener noreferrer nofollow\\\" class=\\\"text-primary underline\\\" href=\\\"https:\\/\\/www.golem.de\\/news\\/hummingbird-neuer-suchalgorithmus-bei-google-1309-101828.html\\\">https:\\/\\/www.golem.de\\/news\\/hummingbird-neuer-suchalgorithmus-bei-google-1309-101828.html<\\/a><\\/p><\\/li><li><p><a target=\\\"_blank\\\" rel=\\\"noopener noreferrer nofollow\\\" class=\\\"text-primary underline\\\" href=\\\"https:\\/\\/www.trafficdesign.de\\/knowhow\\/seo\\/e-a-t\\\">https:\\/\\/www.trafficdesign.de\\/knowhow\\/seo\\/e-a-t<\\/a><\\/p><\\/li><li><p><a target=\\\"_blank\\\" rel=\\\"noopener noreferrer nofollow\\\" class=\\\"text-primary underline\\\" href=\\\"https:\\/\\/de.semrush.com\\/blog\\/top-der-meistbesuchten-webseiten\\/\\\">https:\\/\\/de.semrush.com\\/blog\\/top-der-meistbesuchten-webseiten\\/<\\/a><\\/p><\\/li><li><p><a target=\\\"_blank\\\" rel=\\\"noopener noreferrer nofollow\\\" class=\\\"text-primary underline\\\" href=\\\"https:\\/\\/about.google\\/intl\\/ALL_de\\/locations\\/?region=europe&amp;office=hamburg\\\">https:\\/\\/about.google\\/intl\\/ALL_de\\/locations\\/?region=europe&amp;office=hamburg<\\/a><\\/p><\\/li><li><p><a target=\\\"_blank\\\" rel=\\\"noopener noreferrer nofollow\\\" class=\\\"text-primary underline\\\" href=\\\"https:\\/\\/newmediapassion.com\\/suchmaschinenoptimierte-websites-weniger-ist-mehr-zumindest-bei-der-anzahl-der-seite\\/\\\">https:\\/\\/newmediapassion.com\\/suchmaschinenoptimierte-websites-weniger-ist-mehr-zumindest-bei-der-anzahl-der-seite\\/<\\/a><\\/p><\\/li><li><p><a target=\\\"_blank\\\" rel=\\\"noopener noreferrer nofollow\\\" class=\\\"text-primary underline\\\" href=\\\"https:\\/\\/www.businessinsider.com\\/google-biggest-product-flops-2018-11\\\">https:\\/\\/www.businessinsider.com\\/google-biggest-product-flops-2018-11<\\/a><\\/p><\\/li><li><p><a target=\\\"_blank\\\" rel=\\\"noopener noreferrer nofollow\\\" class=\\\"text-primary underline\\\" href=\\\"https:\\/\\/www.ingenieur.de\\/technik\\/fachbereiche\\/rekorde\\/diese-google-projekte-gigantische-flops\\/\\\">https:\\/\\/www.ingenieur.de\\/technik\\/fachbereiche\\/rekorde\\/diese-google-projekte-gigantische-flops\\/<\\/a><\\/p><\\/li><li><p><a target=\\\"_blank\\\" rel=\\\"noopener noreferrer nofollow\\\" class=\\\"text-primary underline\\\" href=\\\"https:\\/\\/trends.google.de\\/trends\\/yis\\/2020\\/DE\\/\\\">https:\\/\\/trends.google.de\\/trends\\/yis\\/2020\\/DE\\/<\\/a><\\/p><\\/li><li><p><a target=\\\"_blank\\\" rel=\\\"noopener noreferrer nofollow\\\" class=\\\"text-primary underline\\\" href=\\\"https:\\/\\/business.trustedshops.de\\/blog\\/voice-search\\/\\\">https:\\/\\/business.trustedshops.de\\/blog\\/voice-search\\/<\\/a><\\/p><\\/li><li><p><a target=\\\"_blank\\\" rel=\\\"noopener noreferrer nofollow\\\" class=\\\"text-primary underline\\\" href=\\\"https:\\/\\/www.zeit.de\\/digital\\/internet\\/2015-07\\/neuronale-netzwerke-google-inception?utm_referrer=https%3A%2F%2Fwww.google.com%2F\\\">https:\\/\\/www.zeit.de\\/digital\\/internet\\/2015-07\\/neuronale-netzwerke-google-inception?utm_referrer=https%3A%2F%2Fwww.google.com%2F<\\/a><\\/p><\\/li><li><p><a target=\\\"_blank\\\" rel=\\\"noopener noreferrer nofollow\\\" class=\\\"text-primary underline\\\" href=\\\"https:\\/\\/www.seo-kueche.de\\/blog\\/mobile-webseiten-einfluss-auf-ranking\\/\\\">https:\\/\\/www.seo-kueche.de\\/blog\\/mobile-webseiten-einfluss-auf-ranking\\/<\\/a><\\/p><\\/li><li><p>Bildquelle: <a target=\\\"_blank\\\" rel=\\\"noopener noreferrer nofollow\\\" class=\\\"text-primary underline\\\" href=\\\"https:\\/\\/www.freepik.com\\/\\\">https:\\/\\/www.freepik.com\\/<\\/a><\\/p><\\/li><\\/ol><p><\\/p>\"', '2026-05-11 04:01:26', '2026-06-24 02:16:41'),
(4, 2, 'en', '10 Tips for Better Sleep', '10-tips-for-better-sleep', 'Practical strategies you can apply tonight to improve your sleep quality.', '\"<p><\\/p>\"', '2026-05-11 04:01:26', '2026-05-13 05:47:44'),
(5, 3, 'de', 'Wie man 2026 einen Blog startet', 'wie-man-2026-einen-blog-startet-1', 'Vom Domain-Kauf bis zum ersten Beitrag — Ihr kompletter Leitfaden.', '\"<p>Einen Blog zu starten ist 2026 einfacher denn je \\u2014 und gleichzeitig wettbewerbsintensiver.<\\/p><h2>W\\u00e4hlen Sie Ihre Nische<\\/h2><p>Schmal anfangen, breit wachsen.<\\/p><h2>Plattform ausw\\u00e4hlen<\\/h2><p>Statische Seiten, Headless CMS oder klassisches WordPress?<\\/p>\"', '2026-05-11 04:01:26', '2026-05-11 04:01:26'),
(6, 3, 'en', 'How to Start a Blog in 2026', 'how-to-start-a-blog-in-2026', 'From domain purchase to your first post — the complete walkthrough.', '\"<p>Starting a blog is easier than ever in 2026 \\u2014 and more competitive.<\\/p><h2>Pick your niche<\\/h2><p>Start narrow, grow wide.<\\/p><h2>Choose a platform<\\/h2><p>Static site, headless CMS or classic WordPress?<\\/p>\"', '2026-05-11 04:01:26', '2026-05-11 04:01:26'),
(23, 12, 'de', 'Web Performance optimieren', 'web-performance-optimieren-1', 'Konkrete Techniken, die Ihre Seite messbar schneller machen.', '\"<p>Schnelle Seiten ranken besser und konvertieren besser.<\\/p><h2>Bilder<\\/h2><p>Modernes Format (WebP\\/AVIF), passende Gr\\u00f6\\u00dfe, Lazy Loading.<\\/p><h2>JavaScript<\\/h2><p>Code-Splitting und Dead-Code Elimination.<\\/p>\"', '2026-05-11 04:01:26', '2026-05-11 04:01:26'),
(24, 12, 'en', 'Web Performance Optimization', 'web-performance-optimization', 'Concrete techniques that make your site measurably faster.', '\"<p>Fast sites rank better and convert better.<\\/p><h2>Images<\\/h2><p>Modern format (WebP\\/AVIF), correct size, lazy loading.<\\/p><h2>JavaScript<\\/h2><p>Code splitting and dead-code elimination.<\\/p>\"', '2026-05-11 04:01:26', '2026-05-11 04:01:26');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('moovato-cache-61932d82c655c7e6e2ec1a1a6af3114f', 'i:1;', 1782296950),
('moovato-cache-61932d82c655c7e6e2ec1a1a6af3114f:timer', 'i:1782296950;', 1782296950),
('moovato-cache-admin.active_locale_codes', 'a:2:{i:0;s:2:\"de\";i:1;s:2:\"en\";}', 1782449204),
('moovato-cache-admin.languages.switcher', 'a:2:{i:0;a:3:{s:4:\"code\";s:2:\"de\";s:11:\"native_name\";s:7:\"Deutsch\";s:4:\"flag\";s:8:\"🇩🇪\";}i:1;a:3:{s:4:\"code\";s:2:\"en\";s:11:\"native_name\";s:7:\"English\";s:4:\"flag\";s:8:\"🇬🇧\";}}', 1782449198),
('moovato-cache-c525a5357e97fef8d3db25841c86da1a', 'i:1;', 1782448962),
('moovato-cache-c525a5357e97fef8d3db25841c86da1a:timer', 'i:1782448962;', 1782448962),
('moovato-cache-locales.active.codes', 'a:2:{i:0;s:2:\"de\";i:1;s:2:\"en\";}', 1782389045),
('moovato-cache-locales.default.code', 's:2:\"de\";', 1782449198),
('moovato-cache-menu:footer:de', 'a:2:{i:0;a:7:{s:2:\"id\";i:40;s:4:\"type\";s:3:\"url\";s:5:\"label\";s:12:\"Schnelllinks\";s:3:\"url\";s:1:\"#\";s:15:\"open_in_new_tab\";b:0;s:9:\"css_class\";N;s:8:\"children\";a:4:{i:0;a:7:{s:2:\"id\";i:27;s:4:\"type\";s:8:\"category\";s:5:\"label\";s:4:\"Home\";s:3:\"url\";N;s:15:\"open_in_new_tab\";b:0;s:9:\"css_class\";N;s:8:\"children\";a:0:{}}i:1;a:7:{s:2:\"id\";i:45;s:4:\"type\";s:4:\"home\";s:5:\"label\";s:10:\"Startseite\";s:3:\"url\";s:1:\"/\";s:15:\"open_in_new_tab\";b:0;s:9:\"css_class\";N;s:8:\"children\";a:0:{}}i:2;a:7:{s:2:\"id\";i:28;s:4:\"type\";s:8:\"category\";s:5:\"label\";s:9:\"Education\";s:3:\"url\";N;s:15:\"open_in_new_tab\";b:0;s:9:\"css_class\";N;s:8:\"children\";a:0:{}}i:3;a:7:{s:2:\"id\";i:29;s:4:\"type\";s:8:\"category\";s:5:\"label\";s:5:\"About\";s:3:\"url\";N;s:15:\"open_in_new_tab\";b:0;s:9:\"css_class\";N;s:8:\"children\";a:0:{}}}}i:1;a:7:{s:2:\"id\";i:41;s:4:\"type\";s:3:\"url\";s:5:\"label\";s:17:\"Unsere Leistungen\";s:3:\"url\";s:1:\"#\";s:15:\"open_in_new_tab\";b:0;s:9:\"css_class\";N;s:8:\"children\";a:2:{i:0;a:7:{s:2:\"id\";i:31;s:4:\"type\";s:4:\"page\";s:5:\"label\";s:4:\"Home\";s:3:\"url\";s:11:\"/startseite\";s:15:\"open_in_new_tab\";b:0;s:9:\"css_class\";N;s:8:\"children\";a:0:{}}i:1;a:7:{s:2:\"id\";i:33;s:4:\"type\";s:4:\"page\";s:5:\"label\";s:10:\"testWidget\";s:3:\"url\";N;s:15:\"open_in_new_tab\";b:0;s:9:\"css_class\";N;s:8:\"children\";a:0:{}}}}}', 1782390310),
('moovato-cache-menu:footer:en', 'a:2:{i:0;a:7:{s:2:\"id\";i:40;s:4:\"type\";s:3:\"url\";s:5:\"label\";s:11:\"Quick Links\";s:3:\"url\";s:1:\"#\";s:15:\"open_in_new_tab\";b:0;s:9:\"css_class\";N;s:8:\"children\";a:4:{i:0;a:7:{s:2:\"id\";i:27;s:4:\"type\";s:8:\"category\";s:5:\"label\";s:4:\"Home\";s:3:\"url\";N;s:15:\"open_in_new_tab\";b:0;s:9:\"css_class\";N;s:8:\"children\";a:0:{}}i:1;a:7:{s:2:\"id\";i:45;s:4:\"type\";s:4:\"home\";s:5:\"label\";s:4:\"Home\";s:3:\"url\";s:3:\"/en\";s:15:\"open_in_new_tab\";b:0;s:9:\"css_class\";N;s:8:\"children\";a:0:{}}i:2;a:7:{s:2:\"id\";i:28;s:4:\"type\";s:8:\"category\";s:5:\"label\";s:9:\"Education\";s:3:\"url\";N;s:15:\"open_in_new_tab\";b:0;s:9:\"css_class\";N;s:8:\"children\";a:0:{}}i:3;a:7:{s:2:\"id\";i:29;s:4:\"type\";s:8:\"category\";s:5:\"label\";s:5:\"About\";s:3:\"url\";N;s:15:\"open_in_new_tab\";b:0;s:9:\"css_class\";N;s:8:\"children\";a:0:{}}}}i:1;a:7:{s:2:\"id\";i:41;s:4:\"type\";s:3:\"url\";s:5:\"label\";s:12:\"Our Services\";s:3:\"url\";s:1:\"#\";s:15:\"open_in_new_tab\";b:0;s:9:\"css_class\";N;s:8:\"children\";a:2:{i:0;a:7:{s:2:\"id\";i:31;s:4:\"type\";s:4:\"page\";s:5:\"label\";s:4:\"Home\";s:3:\"url\";s:14:\"/en/startseite\";s:15:\"open_in_new_tab\";b:0;s:9:\"css_class\";N;s:8:\"children\";a:0:{}}i:1;a:7:{s:2:\"id\";i:33;s:4:\"type\";s:4:\"page\";s:5:\"label\";s:10:\"testWidget\";s:3:\"url\";N;s:15:\"open_in_new_tab\";b:0;s:9:\"css_class\";N;s:8:\"children\";a:0:{}}}}}', 1782452498),
('moovato-cache-menu:header:de', 'a:4:{i:0;a:7:{s:2:\"id\";i:17;s:4:\"type\";s:8:\"category\";s:5:\"label\";s:12:\"Socialgerman\";s:3:\"url\";N;s:15:\"open_in_new_tab\";b:0;s:9:\"css_class\";N;s:8:\"children\";a:1:{i:0;a:7:{s:2:\"id\";i:36;s:4:\"type\";s:4:\"page\";s:5:\"label\";s:9:\"testPage2\";s:3:\"url\";N;s:15:\"open_in_new_tab\";b:0;s:9:\"css_class\";N;s:8:\"children\";a:1:{i:0;a:7:{s:2:\"id\";i:37;s:4:\"type\";s:4:\"page\";s:5:\"label\";s:10:\"testWidget\";s:3:\"url\";N;s:15:\"open_in_new_tab\";b:0;s:9:\"css_class\";N;s:8:\"children\";a:0:{}}}}}}i:1;a:7:{s:2:\"id\";i:1;s:4:\"type\";s:4:\"home\";s:5:\"label\";s:10:\"Startseite\";s:3:\"url\";s:1:\"/\";s:15:\"open_in_new_tab\";b:0;s:9:\"css_class\";N;s:8:\"children\";a:1:{i:0;a:7:{s:2:\"id\";i:12;s:4:\"type\";s:4:\"page\";s:5:\"label\";s:9:\"testPage2\";s:3:\"url\";N;s:15:\"open_in_new_tab\";b:0;s:9:\"css_class\";N;s:8:\"children\";a:0:{}}}}i:2;a:7:{s:2:\"id\";i:3;s:4:\"type\";s:8:\"category\";s:5:\"label\";s:5:\"About\";s:3:\"url\";N;s:15:\"open_in_new_tab\";b:0;s:9:\"css_class\";N;s:8:\"children\";a:1:{i:0;a:7:{s:2:\"id\";i:4;s:4:\"type\";s:4:\"page\";s:5:\"label\";s:10:\"testWidget\";s:3:\"url\";N;s:15:\"open_in_new_tab\";b:0;s:9:\"css_class\";N;s:8:\"children\";a:0:{}}}}i:3;a:7:{s:2:\"id\";i:5;s:4:\"type\";s:8:\"category\";s:5:\"label\";s:9:\"Education\";s:3:\"url\";N;s:15:\"open_in_new_tab\";b:0;s:9:\"css_class\";N;s:8:\"children\";a:1:{i:0;a:7:{s:2:\"id\";i:25;s:4:\"type\";s:4:\"page\";s:5:\"label\";s:9:\"testPage2\";s:3:\"url\";N;s:15:\"open_in_new_tab\";b:0;s:9:\"css_class\";N;s:8:\"children\";a:0:{}}}}}', 1782390310),
('moovato-cache-menu:header:en', 'a:4:{i:0;a:7:{s:2:\"id\";i:17;s:4:\"type\";s:8:\"category\";s:5:\"label\";s:6:\"Social\";s:3:\"url\";N;s:15:\"open_in_new_tab\";b:0;s:9:\"css_class\";N;s:8:\"children\";a:1:{i:0;a:7:{s:2:\"id\";i:36;s:4:\"type\";s:4:\"page\";s:5:\"label\";s:10:\"testPageen\";s:3:\"url\";N;s:15:\"open_in_new_tab\";b:0;s:9:\"css_class\";N;s:8:\"children\";a:1:{i:0;a:7:{s:2:\"id\";i:37;s:4:\"type\";s:4:\"page\";s:5:\"label\";s:10:\"testWidget\";s:3:\"url\";N;s:15:\"open_in_new_tab\";b:0;s:9:\"css_class\";N;s:8:\"children\";a:0:{}}}}}}i:1;a:7:{s:2:\"id\";i:1;s:4:\"type\";s:4:\"home\";s:5:\"label\";s:4:\"Home\";s:3:\"url\";s:3:\"/en\";s:15:\"open_in_new_tab\";b:0;s:9:\"css_class\";N;s:8:\"children\";a:1:{i:0;a:7:{s:2:\"id\";i:12;s:4:\"type\";s:4:\"page\";s:5:\"label\";s:9:\"testPage2\";s:3:\"url\";N;s:15:\"open_in_new_tab\";b:0;s:9:\"css_class\";N;s:8:\"children\";a:0:{}}}}i:2;a:7:{s:2:\"id\";i:3;s:4:\"type\";s:8:\"category\";s:5:\"label\";s:7:\"Aboutdd\";s:3:\"url\";N;s:15:\"open_in_new_tab\";b:0;s:9:\"css_class\";N;s:8:\"children\";a:1:{i:0;a:7:{s:2:\"id\";i:4;s:4:\"type\";s:4:\"page\";s:5:\"label\";s:10:\"testWidget\";s:3:\"url\";N;s:15:\"open_in_new_tab\";b:0;s:9:\"css_class\";N;s:8:\"children\";a:0:{}}}}i:3;a:7:{s:2:\"id\";i:5;s:4:\"type\";s:8:\"category\";s:5:\"label\";s:9:\"Education\";s:3:\"url\";N;s:15:\"open_in_new_tab\";b:0;s:9:\"css_class\";N;s:8:\"children\";a:1:{i:0;a:7:{s:2:\"id\";i:25;s:4:\"type\";s:4:\"page\";s:5:\"label\";s:10:\"testPageen\";s:3:\"url\";N;s:15:\"open_in_new_tab\";b:0;s:9:\"css_class\";N;s:8:\"children\";a:0:{}}}}}', 1782452498),
('moovato-cache-site_settings:current', 'a:2:{s:5:\"attrs\";a:39:{s:2:\"id\";i:1;s:9:\"site_name\";s:7:\"Moovato\";s:8:\"timezone\";s:13:\"Europe/Berlin\";s:11:\"date_format\";s:5:\"d.m.Y\";s:10:\"about_text\";s:84:\"We deliver creative solutions to help your business grow faster and achieve success.\";s:7:\"address\";s:20:\"123, Berlin, Germany\";s:5:\"phone\";s:21:\"+49 123 456 7890 1234\";s:5:\"email\";s:16:\"info@example.com\";s:8:\"whatsapp\";s:12:\"491234567890\";s:12:\"facebook_url\";s:21:\"https://facebook.com/\";s:11:\"twitter_url\";s:20:\"https://twitter.com/\";s:12:\"linkedin_url\";s:21:\"https://linkedin.com/\";s:13:\"instagram_url\";s:22:\"https://instagram.com/\";s:15:\"logo_light_path\";s:44:\"media/2026/06/01KTP29F3DRY13P1KQG0F45YAX.svg\";s:14:\"logo_dark_path\";s:44:\"media/2026/06/01KTP29F3DRY13P1KQG0F45YAX.svg\";s:12:\"favicon_path\";s:44:\"media/2026/06/01KTP29F3DRY13P1KQG0F45YAX.svg\";s:11:\"theme_color\";s:7:\"#ff6600\";s:27:\"default_meta_title_template\";s:17:\"%page% — %site%\";s:21:\"default_og_image_path\";s:44:\"media/2026/06/01KTP29F3DRY13P1KQG0F45YAX.svg\";s:12:\"robots_index\";i:1;s:15:\"privacy_page_id\";N;s:13:\"terms_page_id\";N;s:15:\"imprint_page_id\";N;s:19:\"google_analytics_id\";N;s:21:\"google_tag_manager_id\";N;s:13:\"meta_pixel_id\";N;s:16:\"custom_head_code\";N;s:23:\"cookie_consent_required\";i:0;s:19:\"maintenance_enabled\";i:0;s:22:\"maintenance_bypass_ips\";N;s:13:\"header_sticky\";i:0;s:22:\"show_language_switcher\";i:1;s:16:\"show_back_to_top\";i:1;s:26:\"footer_copyright_auto_year\";i:1;s:22:\"require_2fa_for_admins\";i:0;s:24:\"session_lifetime_minutes\";i:120;s:23:\"login_throttle_attempts\";i:5;s:10:\"created_at\";s:19:\"2026-05-29 11:21:15\";s:10:\"updated_at\";s:19:\"2026-06-24 11:18:13\";}s:12:\"translations\";a:2:{i:0;a:10:{s:2:\"id\";i:1;s:15:\"site_setting_id\";i:1;s:4:\"lang\";s:2:\"de\";s:10:\"about_text\";s:102:\"Wir liefern kreative Lösungen, mit denen Ihr Unternehmen schneller wächst und erfolgreich ist.x cvxc\";s:12:\"site_tagline\";s:27:\"Best for digital Marketing.\";s:24:\"default_meta_description\";N;s:19:\"maintenance_heading\";s:41:\"Die Website ist gerade stark frequentiert\";s:19:\"maintenance_message\";s:15:\"Zweck des Tests\";s:10:\"created_at\";s:19:\"2026-05-29 13:00:42\";s:10:\"updated_at\";s:19:\"2026-06-03 12:48:46\";}i:1;a:10:{s:2:\"id\";i:2;s:15:\"site_setting_id\";i:1;s:4:\"lang\";s:2:\"en\";s:10:\"about_text\";s:84:\"We deliver creative solutions to help your business grow faster and achieve success.\";s:12:\"site_tagline\";N;s:24:\"default_meta_description\";N;s:19:\"maintenance_heading\";s:12:\"Site Is Busy\";s:19:\"maintenance_message\";s:12:\"Test purpose\";s:10:\"created_at\";s:19:\"2026-05-29 13:00:42\";s:10:\"updated_at\";s:19:\"2026-06-03 12:48:46\";}}}', 1782469325),
('moovato-cache-sitemap:locales', 'a:2:{i:0;s:2:\"de\";i:1;s:2:\"en\";}', 1782279958),
('moovato-cache-spatie.permission.cache', 'a:3:{s:5:\"alias\";a:9:{s:1:\"a\";s:2:\"id\";s:1:\"b\";s:4:\"name\";s:1:\"c\";s:10:\"guard_name\";s:1:\"d\";s:12:\"display_name\";s:1:\"e\";s:5:\"group\";s:1:\"r\";s:5:\"roles\";s:1:\"j\";s:11:\"description\";s:1:\"k\";s:5:\"color\";s:1:\"l\";s:9:\"is_system\";}s:11:\"permissions\";a:33:{i:0;a:6:{s:1:\"a\";i:1;s:1:\"b\";s:10:\"users.view\";s:1:\"c\";s:3:\"web\";s:1:\"d\";s:10:\"View users\";s:1:\"e\";s:5:\"Users\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:1;a:6:{s:1:\"a\";i:2;s:1:\"b\";s:12:\"users.create\";s:1:\"c\";s:3:\"web\";s:1:\"d\";s:12:\"Create users\";s:1:\"e\";s:5:\"Users\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:2;a:6:{s:1:\"a\";i:3;s:1:\"b\";s:12:\"users.update\";s:1:\"c\";s:3:\"web\";s:1:\"d\";s:12:\"Update users\";s:1:\"e\";s:5:\"Users\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:3;a:6:{s:1:\"a\";i:4;s:1:\"b\";s:12:\"users.delete\";s:1:\"c\";s:3:\"web\";s:1:\"d\";s:12:\"Delete users\";s:1:\"e\";s:5:\"Users\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:4;a:6:{s:1:\"a\";i:5;s:1:\"b\";s:9:\"users.ban\";s:1:\"c\";s:3:\"web\";s:1:\"d\";s:17:\"Ban / unban users\";s:1:\"e\";s:5:\"Users\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:5;a:6:{s:1:\"a\";i:6;s:1:\"b\";s:20:\"users.reset-password\";s:1:\"c\";s:3:\"web\";s:1:\"d\";s:20:\"Reset user passwords\";s:1:\"e\";s:5:\"Users\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:6;a:6:{s:1:\"a\";i:7;s:1:\"b\";s:10:\"roles.view\";s:1:\"c\";s:3:\"web\";s:1:\"d\";s:10:\"View roles\";s:1:\"e\";s:5:\"Roles\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:7;a:6:{s:1:\"a\";i:8;s:1:\"b\";s:12:\"roles.create\";s:1:\"c\";s:3:\"web\";s:1:\"d\";s:12:\"Create roles\";s:1:\"e\";s:5:\"Roles\";s:1:\"r\";a:1:{i:0;i:1;}}i:8;a:6:{s:1:\"a\";i:9;s:1:\"b\";s:12:\"roles.update\";s:1:\"c\";s:3:\"web\";s:1:\"d\";s:12:\"Update roles\";s:1:\"e\";s:5:\"Roles\";s:1:\"r\";a:1:{i:0;i:1;}}i:9;a:6:{s:1:\"a\";i:10;s:1:\"b\";s:12:\"roles.delete\";s:1:\"c\";s:3:\"web\";s:1:\"d\";s:12:\"Delete roles\";s:1:\"e\";s:5:\"Roles\";s:1:\"r\";a:1:{i:0;i:1;}}i:10;a:6:{s:1:\"a\";i:11;s:1:\"b\";s:12:\"roles.assign\";s:1:\"c\";s:3:\"web\";s:1:\"d\";s:21:\"Assign roles to users\";s:1:\"e\";s:5:\"Roles\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:11;a:6:{s:1:\"a\";i:12;s:1:\"b\";s:10:\"pages.view\";s:1:\"c\";s:3:\"web\";s:1:\"d\";s:10:\"View pages\";s:1:\"e\";s:5:\"Pages\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:5;}}i:12;a:6:{s:1:\"a\";i:13;s:1:\"b\";s:12:\"pages.create\";s:1:\"c\";s:3:\"web\";s:1:\"d\";s:12:\"Create pages\";s:1:\"e\";s:5:\"Pages\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;}}i:13;a:6:{s:1:\"a\";i:14;s:1:\"b\";s:12:\"pages.update\";s:1:\"c\";s:3:\"web\";s:1:\"d\";s:12:\"Update pages\";s:1:\"e\";s:5:\"Pages\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;}}i:14;a:6:{s:1:\"a\";i:15;s:1:\"b\";s:12:\"pages.delete\";s:1:\"c\";s:3:\"web\";s:1:\"d\";s:12:\"Delete pages\";s:1:\"e\";s:5:\"Pages\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:15;a:6:{s:1:\"a\";i:16;s:1:\"b\";s:13:\"pages.publish\";s:1:\"c\";s:3:\"web\";s:1:\"d\";s:25:\"Publish / unpublish pages\";s:1:\"e\";s:5:\"Pages\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:3;}}i:16;a:6:{s:1:\"a\";i:17;s:1:\"b\";s:9:\"blog.view\";s:1:\"c\";s:3:\"web\";s:1:\"d\";s:15:\"View blog posts\";s:1:\"e\";s:4:\"Blog\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:5;}}i:17;a:6:{s:1:\"a\";i:18;s:1:\"b\";s:11:\"blog.create\";s:1:\"c\";s:3:\"web\";s:1:\"d\";s:17:\"Create blog posts\";s:1:\"e\";s:4:\"Blog\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;}}i:18;a:6:{s:1:\"a\";i:19;s:1:\"b\";s:11:\"blog.update\";s:1:\"c\";s:3:\"web\";s:1:\"d\";s:17:\"Update blog posts\";s:1:\"e\";s:4:\"Blog\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;}}i:19;a:6:{s:1:\"a\";i:20;s:1:\"b\";s:11:\"blog.delete\";s:1:\"c\";s:3:\"web\";s:1:\"d\";s:17:\"Delete blog posts\";s:1:\"e\";s:4:\"Blog\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:20;a:6:{s:1:\"a\";i:21;s:1:\"b\";s:12:\"blog.publish\";s:1:\"c\";s:3:\"web\";s:1:\"d\";s:25:\"Publish / unpublish posts\";s:1:\"e\";s:4:\"Blog\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:3;}}i:21;a:6:{s:1:\"a\";i:22;s:1:\"b\";s:10:\"media.view\";s:1:\"c\";s:3:\"web\";s:1:\"d\";s:12:\"Browse media\";s:1:\"e\";s:5:\"Media\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;}}i:22;a:6:{s:1:\"a\";i:23;s:1:\"b\";s:12:\"media.upload\";s:1:\"c\";s:3:\"web\";s:1:\"d\";s:12:\"Upload files\";s:1:\"e\";s:5:\"Media\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;}}i:23;a:6:{s:1:\"a\";i:24;s:1:\"b\";s:12:\"media.delete\";s:1:\"c\";s:3:\"web\";s:1:\"d\";s:12:\"Delete media\";s:1:\"e\";s:5:\"Media\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:24;a:6:{s:1:\"a\";i:25;s:1:\"b\";s:18:\"settings.languages\";s:1:\"c\";s:3:\"web\";s:1:\"d\";s:16:\"Manage languages\";s:1:\"e\";s:8:\"Settings\";s:1:\"r\";a:1:{i:0;i:1;}}i:25;a:6:{s:1:\"a\";i:26;s:1:\"b\";s:17:\"settings.activity\";s:1:\"c\";s:3:\"web\";s:1:\"d\";s:17:\"View activity log\";s:1:\"e\";s:8:\"Settings\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:26;a:6:{s:1:\"a\";i:27;s:1:\"b\";s:10:\"menus.view\";s:1:\"c\";s:3:\"web\";s:1:\"d\";s:10:\"View menus\";s:1:\"e\";s:5:\"Menus\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:3;}}i:27;a:6:{s:1:\"a\";i:28;s:1:\"b\";s:12:\"menus.create\";s:1:\"c\";s:3:\"web\";s:1:\"d\";s:17:\"Create menu items\";s:1:\"e\";s:5:\"Menus\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:28;a:6:{s:1:\"a\";i:29;s:1:\"b\";s:12:\"menus.update\";s:1:\"c\";s:3:\"web\";s:1:\"d\";s:17:\"Update menu items\";s:1:\"e\";s:5:\"Menus\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:3;}}i:29;a:6:{s:1:\"a\";i:30;s:1:\"b\";s:12:\"menus.delete\";s:1:\"c\";s:3:\"web\";s:1:\"d\";s:17:\"Delete menu items\";s:1:\"e\";s:5:\"Menus\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:30;a:6:{s:1:\"a\";i:31;s:1:\"b\";s:13:\"settings.site\";s:1:\"c\";s:3:\"web\";s:1:\"d\";s:38:\"Manage site settings (footer, contact)\";s:1:\"e\";s:8:\"Settings\";s:1:\"r\";a:1:{i:0;i:1;}}i:31;a:6:{s:1:\"a\";i:32;s:1:\"b\";s:12:\"system.cache\";s:1:\"c\";s:3:\"web\";s:1:\"d\";s:24:\"Clear application caches\";s:1:\"e\";s:6:\"System\";s:1:\"r\";a:1:{i:0;i:1;}}i:32;a:6:{s:1:\"a\";i:33;s:1:\"b\";s:14:\"settings.email\";s:1:\"c\";s:3:\"web\";s:1:\"d\";s:33:\"Manage email / SMTP configuration\";s:1:\"e\";s:8:\"Settings\";s:1:\"r\";a:1:{i:0;i:1;}}}s:5:\"roles\";a:5:{i:0;a:7:{s:1:\"a\";i:1;s:1:\"b\";s:11:\"Super Admin\";s:1:\"c\";s:3:\"web\";s:1:\"d\";s:11:\"Super Admin\";s:1:\"j\";s:52:\"Unrestricted access. Bypasses all permission checks.\";s:1:\"k\";s:4:\"rose\";s:1:\"l\";i:1;}i:1;a:7:{s:1:\"a\";i:2;s:1:\"b\";s:5:\"Admin\";s:1:\"c\";s:3:\"web\";s:1:\"d\";s:5:\"Admin\";s:1:\"j\";s:48:\"Full content + user management, but no settings.\";s:1:\"k\";s:5:\"amber\";s:1:\"l\";i:1;}i:2;a:7:{s:1:\"a\";i:3;s:1:\"b\";s:6:\"Editor\";s:1:\"c\";s:3:\"web\";s:1:\"d\";s:6:\"Editor\";s:1:\"j\";s:57:\"Manage and publish content; cannot change users or roles.\";s:1:\"k\";s:3:\"sky\";s:1:\"l\";i:1;}i:3;a:7:{s:1:\"a\";i:4;s:1:\"b\";s:6:\"Author\";s:1:\"c\";s:3:\"web\";s:1:\"d\";s:6:\"Author\";s:1:\"j\";s:40:\"Draft content; cannot publish or delete.\";s:1:\"k\";s:7:\"emerald\";s:1:\"l\";i:1;}i:4;a:7:{s:1:\"a\";i:5;s:1:\"b\";s:9:\"Developer\";s:1:\"c\";s:3:\"web\";s:1:\"d\";s:15:\"Developer  Mode\";s:1:\"j\";s:40:\"Draft content; cannot publish or delete.\";s:1:\"k\";s:7:\"neutral\";s:1:\"l\";i:0;}}}', 1782535305);

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cookie_consents`
--

CREATE TABLE `cookie_consents` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `anonymized_ip` varchar(45) DEFAULT NULL,
  `user_agent_hash` char(64) DEFAULT NULL,
  `categories_accepted` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`categories_accepted`)),
  `action` varchar(16) NOT NULL,
  `banner_version` varchar(16) NOT NULL DEFAULT 'v1',
  `locale` varchar(5) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cookie_consents`
--

INSERT INTO `cookie_consents` (`id`, `anonymized_ip`, `user_agent_hash`, `categories_accepted`, `action`, `banner_version`, `locale`, `created_at`) VALUES
(1, '185.220.101.0', '9bcb1d02c50ee35107a0d0f4a3f9a46d1af6759fca9cef3b10d6131db1474fd5', '[\"analytics\"]', 'custom', 'v1', 'de', '2026-06-18 06:07:29'),
(5, '127.0.0.0', 'f9d9e5fc7a9e5166686bdd114f1297037eeccac3a3d2e78979e5f727bf4bb895', '[\"necessary\",\"analytics\",\"marketing\"]', 'accept_all', 'v1', 'de', '2026-06-18 07:33:03'),
(6, '127.0.0.0', 'f9d9e5fc7a9e5166686bdd114f1297037eeccac3a3d2e78979e5f727bf4bb895', '[\"necessary\",\"analytics\",\"marketing\"]', 'accept_all', 'v1', 'de', '2026-06-18 07:43:15'),
(7, '127.0.0.0', 'f9d9e5fc7a9e5166686bdd114f1297037eeccac3a3d2e78979e5f727bf4bb895', '[\"necessary\"]', 'reject_all', 'v1', 'de', '2026-06-18 23:52:01'),
(8, '127.0.0.0', 'f9d9e5fc7a9e5166686bdd114f1297037eeccac3a3d2e78979e5f727bf4bb895', '[\"necessary\"]', 'reject_all', 'v1', 'de', '2026-06-19 00:07:28'),
(9, '127.0.0.0', 'f9d9e5fc7a9e5166686bdd114f1297037eeccac3a3d2e78979e5f727bf4bb895', '[\"necessary\"]', 'reject_all', 'v1', 'de', '2026-06-19 00:17:44'),
(10, '127.0.0.0', 'f9d9e5fc7a9e5166686bdd114f1297037eeccac3a3d2e78979e5f727bf4bb895', '[\"necessary\"]', 'reject_all', 'v1', 'de', '2026-06-19 04:01:52'),
(11, '127.0.0.0', 'f9d9e5fc7a9e5166686bdd114f1297037eeccac3a3d2e78979e5f727bf4bb895', '[\"necessary\"]', 'reject_all', 'v1', 'de', '2026-06-19 04:04:22'),
(12, '127.0.0.0', 'f9d9e5fc7a9e5166686bdd114f1297037eeccac3a3d2e78979e5f727bf4bb895', '[\"necessary\"]', 'reject_all', 'v1', 'de', '2026-06-19 04:04:26'),
(13, '127.0.0.0', 'f9d9e5fc7a9e5166686bdd114f1297037eeccac3a3d2e78979e5f727bf4bb895', '[\"necessary\"]', 'reject_all', 'v1', 'de', '2026-06-19 04:18:19'),
(14, '127.0.0.0', 'f9d9e5fc7a9e5166686bdd114f1297037eeccac3a3d2e78979e5f727bf4bb895', '[\"necessary\"]', 'reject_all', 'v1', 'de', '2026-06-19 04:22:24'),
(15, '127.0.0.0', 'f9d9e5fc7a9e5166686bdd114f1297037eeccac3a3d2e78979e5f727bf4bb895', '[\"necessary\"]', 'reject_all', 'v1', 'de', '2026-06-19 04:24:54'),
(16, '127.0.0.0', 'f9d9e5fc7a9e5166686bdd114f1297037eeccac3a3d2e78979e5f727bf4bb895', '[\"necessary\"]', 'reject_all', 'v1', 'de', '2026-06-19 04:25:12'),
(17, '127.0.0.0', 'f9d9e5fc7a9e5166686bdd114f1297037eeccac3a3d2e78979e5f727bf4bb895', '[\"necessary\"]', 'reject_all', 'v1', 'de', '2026-06-19 04:25:25'),
(18, '127.0.0.0', 'f9d9e5fc7a9e5166686bdd114f1297037eeccac3a3d2e78979e5f727bf4bb895', '[\"necessary\"]', 'reject_all', 'v1', 'de', '2026-06-19 04:25:41'),
(19, '127.0.0.0', 'f9d9e5fc7a9e5166686bdd114f1297037eeccac3a3d2e78979e5f727bf4bb895', '[\"necessary\",\"analytics\",\"marketing\"]', 'accept_all', 'v1', 'de', '2026-06-19 04:26:33'),
(20, '127.0.0.0', 'f9d9e5fc7a9e5166686bdd114f1297037eeccac3a3d2e78979e5f727bf4bb895', '[\"necessary\",\"analytics\",\"marketing\"]', 'accept_all', 'v1', 'de', '2026-06-19 04:27:52'),
(21, '127.0.0.0', 'f9d9e5fc7a9e5166686bdd114f1297037eeccac3a3d2e78979e5f727bf4bb895', '[\"necessary\"]', 'reject_all', 'v1', 'de', '2026-06-19 04:27:53'),
(22, '127.0.0.0', 'f9d9e5fc7a9e5166686bdd114f1297037eeccac3a3d2e78979e5f727bf4bb895', '[\"necessary\",\"analytics\",\"marketing\"]', 'accept_all', 'v1', 'de', '2026-06-19 04:30:46'),
(23, '127.0.0.0', 'f9d9e5fc7a9e5166686bdd114f1297037eeccac3a3d2e78979e5f727bf4bb895', '[\"necessary\"]', 'reject_all', 'v1', 'de', '2026-06-19 04:30:47'),
(24, '127.0.0.0', 'f9d9e5fc7a9e5166686bdd114f1297037eeccac3a3d2e78979e5f727bf4bb895', '[\"necessary\",\"analytics\",\"marketing\"]', 'accept_all', 'v1', 'de', '2026-06-19 04:36:39'),
(25, '127.0.0.0', 'f9d9e5fc7a9e5166686bdd114f1297037eeccac3a3d2e78979e5f727bf4bb895', '[\"necessary\"]', 'reject_all', 'v1', 'de', '2026-06-19 04:36:40'),
(26, '127.0.0.0', 'f9d9e5fc7a9e5166686bdd114f1297037eeccac3a3d2e78979e5f727bf4bb895', '[\"necessary\",\"analytics\",\"marketing\"]', 'accept_all', 'v1', 'de', '2026-06-19 04:36:57'),
(27, '127.0.0.0', 'f9d9e5fc7a9e5166686bdd114f1297037eeccac3a3d2e78979e5f727bf4bb895', '[\"necessary\"]', 'reject_all', 'v1', 'de', '2026-06-19 04:36:58'),
(28, '127.0.0.0', 'f9d9e5fc7a9e5166686bdd114f1297037eeccac3a3d2e78979e5f727bf4bb895', '[\"necessary\",\"analytics\",\"marketing\"]', 'accept_all', 'v1', 'de', '2026-06-19 05:24:13'),
(29, '127.0.0.0', 'f9d9e5fc7a9e5166686bdd114f1297037eeccac3a3d2e78979e5f727bf4bb895', '[\"necessary\"]', 'reject_all', 'v1', 'de', '2026-06-19 05:24:14');

-- --------------------------------------------------------

--
-- Table structure for table `email_logs`
--

CREATE TABLE `email_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `message_id` varchar(255) DEFAULT NULL,
  `mailer` varchar(32) NOT NULL,
  `from_address` varchar(255) NOT NULL,
  `from_name` varchar(255) DEFAULT NULL,
  `to_addresses` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`to_addresses`)),
  `cc_addresses` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`cc_addresses`)),
  `bcc_addresses` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`bcc_addresses`)),
  `reply_to` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`reply_to`)),
  `subject` varchar(500) NOT NULL,
  `body_html` longtext DEFAULT NULL,
  `body_text` longtext DEFAULT NULL,
  `headers` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`headers`)),
  `attachment_count` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `status` varchar(16) NOT NULL DEFAULT 'pending',
  `error` text DEFAULT NULL,
  `triggered_by_user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `sent_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `email_logs`
--

INSERT INTO `email_logs` (`id`, `message_id`, `mailer`, `from_address`, `from_name`, `to_addresses`, `cc_addresses`, `bcc_addresses`, `reply_to`, `subject`, `body_html`, `body_text`, `headers`, `attachment_count`, `status`, `error`, `triggered_by_user_id`, `sent_at`, `created_at`, `updated_at`) VALUES
(1, NULL, 'log', 'hello@example.com', 'Moovato', '[{\"address\":\"admin@gmail.com\",\"name\":\"Admin User\"}]', '[{\"address\":\"cc@example.com\",\"name\":null}]', NULL, NULL, 'Smoke test 11:38:58', NULL, 'Hello from the email log smoke test!\nLine two here.', '[]', 0, 'sent', NULL, 1, '2026-06-15 06:08:59', '2026-06-15 06:08:58', '2026-06-15 06:08:59'),
(14, NULL, 'log', 'hello@example.com', 'Moovato', '[{\"address\":\"akashlistandsell@gmail.com\",\"name\":null}]', NULL, NULL, NULL, 'Moovato — Email configuration test', NULL, 'This is a test message from the Moovato admin to verify SMTP credentials. If you received this, outbound mail is working.', '[]', 0, 'sent', NULL, 1, '2026-06-17 05:38:35', '2026-06-17 05:38:35', '2026-06-17 05:38:35'),
(15, NULL, 'log', 'hello@example.com', 'Moovato', '[{\"address\":\"akashdeepdinkerlistandsell@gmail.com\",\"name\":null}]', NULL, NULL, NULL, 'Moovato — Email configuration test', NULL, 'This is a test message from the Moovato admin to verify SMTP credentials. If you received this, outbound mail is working.', '[]', 0, 'sent', NULL, 1, '2026-06-17 05:38:58', '2026-06-17 05:38:58', '2026-06-17 05:38:58'),
(16, NULL, 'log', 'hello@example.com', 'Moovato', '[{\"address\":\"akashlistandsell@gmail.com\",\"name\":null}]', NULL, NULL, NULL, 'Moovato — Email configuration test', NULL, 'This is a test message from the Moovato admin to verify SMTP credentials. If you received this, outbound mail is working.', '[]', 0, 'sent', NULL, 1, '2026-06-17 05:40:02', '2026-06-17 05:40:02', '2026-06-17 05:40:02'),
(22, NULL, 'smtp', 'viveklistandsell@gmail.com', 'Moovato', '[{\"address\":\"akashlistandsell@gmail.com\",\"name\":null}]', NULL, NULL, NULL, 'Moovato — Email configuration test', NULL, 'This is a test message from the Moovato admin to verify SMTP credentials. If you received this, outbound mail is working.', '[]', 0, 'sent', NULL, 1, '2026-06-17 06:09:09', '2026-06-17 06:09:05', '2026-06-17 06:09:09'),
(24, NULL, 'smtp', 'viveklistandsell@gmail.com', 'Moovato', '[{\"address\":\"akashlistandsell@gmail.com\",\"name\":null}]', NULL, NULL, NULL, 'Moovato — Email configuration test', NULL, 'This is a test message from the Moovato admin to verify SMTP credentials. If you received this, outbound mail is working.', '[]', 0, 'sent', NULL, 1, '2026-06-17 06:14:23', '2026-06-17 06:14:19', '2026-06-17 06:14:23'),
(25, NULL, 'smtp', 'viveklistandsell@gmail.com', 'Moovato', '[{\"address\":\"gurleenlistandsell@gmail.com\",\"name\":null}]', NULL, NULL, NULL, 'Moovato — Email configuration test', NULL, 'This is a test message from the Moovato admin to verify SMTP credentials. If you received this, outbound mail is working.', '[]', 0, 'sent', NULL, 1, '2026-06-17 07:02:45', '2026-06-17 07:02:39', '2026-06-17 07:02:45'),
(26, NULL, 'smtp', 'viveklistandsell@gmail.com', 'Moovato', '[{\"address\":\"gurleensinghlistandsell@gmail.com\",\"name\":null}]', NULL, NULL, NULL, 'Moovato — Email configuration test', NULL, 'This is a test message from the Moovato admin to verify SMTP credentials. If you received this, outbound mail is working.', '[]', 0, 'sent', NULL, 1, '2026-06-17 07:03:34', '2026-06-17 07:03:30', '2026-06-17 07:03:34'),
(27, NULL, 'smtp', 'dev@listandsell.de', 'Moovato', '[{\"address\":\"viveklistandsell@gmail.com\",\"name\":null}]', NULL, NULL, NULL, 'Moovato — Email configuration test', NULL, 'This is a test message from the Moovato admin to verify SMTP credentials. If you received this, outbound mail is working.', '[]', 0, 'sent', NULL, 1, '2026-06-17 07:24:38', '2026-06-17 07:24:33', '2026-06-17 07:24:38'),
(28, NULL, 'smtp', 'dev@listandsell.de', 'Moovato', '[{\"address\":\"akashlistandsell@gmail.com\",\"name\":null}]', NULL, NULL, NULL, 'Moovato — Email configuration test', NULL, 'This is a test message from the Moovato admin to verify SMTP credentials. If you received this, outbound mail is working.', '[]', 0, 'sent', NULL, 1, '2026-06-18 00:54:04', '2026-06-18 00:53:59', '2026-06-18 00:54:04'),
(29, NULL, 'smtp', 'dev@listandsell.de', 'Moovato', '[{\"address\":\"viveklistandsell@gmail.com\",\"name\":null}]', NULL, NULL, NULL, 'Moovato — Email configuration test', NULL, 'This is a test message from the Moovato admin to verify SMTP credentials. If you received this, outbound mail is working. vfgdfdfg', '[]', 0, 'sent', NULL, 1, '2026-06-18 03:00:23', '2026-06-18 03:00:18', '2026-06-18 03:00:23'),
(30, NULL, 'smtp', 'dev@listandsell.de', 'Moovato', '[{\"address\":\"viveklistandsell@gmail.com\",\"name\":null}]', NULL, NULL, NULL, 'Moovato — Email configuration test', '<img src=\"/public/uploaded/2026/Apr/Amazon_blog-1.webp\" alt=\"Erfolgreich verkaufen bei Amazon Marketplace\" title=\"Erfolgreich verkaufen bei Amazon Marketplace\"><p><span>Online-Marktplätze wie der Amazon Marketplace bieten <strong>riesige Sichtbarkeit, Bekanntheit und Reichweite</strong> und gelten als eine besonders effiziente Möglichkeit für den Online-Verkauf verschiedenster Produkte.</span></p><p>Große Handelsketten, aber auch Privatverkäufer setzen bereits seit Jahren auf die Dienste des <strong>US-Giganten aus Seattle –</strong> und die Corona-Pandemie hat dem Konzern Unmengen an zusätzlichem Kapital in die Kassen gespült.</p><p><em>Doch, was ist der </em><a target=\"_blank\" rel=\"noopener\" class=\"text-primary underline\" href=\"https://sellercentral.amazon.de/\"><em>Amazon Marketplace</em></a><em> überhaupt, lohnt es sich noch immer, dort zu verkaufen, und worauf sollten Amazon Seller achten?</em></p><p>Diesen Fragen gehe ich in diesem Blog-Beitrag zu beantworten und <strong>wünsche Ihnen viel Spaß beim Lesen!</strong></p><img src=\"https://dv3-listandsell.shop-template.de/public/uploaded/2026/Apr/1-1.webp\" alt=\"Erfolgreich verkaufen bei Amazon Marketplace\" title=\"Erfolgreich verkaufen bei Amazon Marketplace\" width=\"928\" height=\"655\"><h6 style=\"text-align: center;\">Quelle: Screenshot vom 16.09.2021 – https://sellercentral.amazon.de/</h6><blockquote><p>The best thing about being rich is the freedom; freedom to do whatever you want whenever you want. It doesn\'t suck.</p><p style=\"text-align: center;\"><strong>Tommy Lee</strong></p></blockquote><h2>1. Was ist Amazon Marketplace?</h2><p><strong>Der Amazon Marketplace</strong> ist eine E-Commerce-Plattform des US-Internet-Versand-Giganten Amazon.</p><p>Gegründet wurde er im Jahr 1999, damals unter dem Namen \"Z-Shops\", seit dem Jahr 2000 heißt die Plattform<strong> \"Marketplace\"</strong> – zu Deutsch ganz schlicht und einfach:&nbsp; Marktplatz.</p><table style=\"min-width: 25px;\"><colgroup><col style=\"min-width: 25px;\"></colgroup><tbody><tr><td colspan=\"1\" rowspan=\"1\"><h2><em>Anteil von Amazon am deutschen Onlineumsatz im Jahr 2020:</em> <strong><em>53%</em></strong></h2></td></tr></tbody></table><p>Weltweit gibt es mittlerweile <strong>3 Millionen</strong> Verkäuferinnen und Verkäufer auf Marketplace – in mittlerweile <strong>18 verschiedenen Ländern.</strong></p><img src=\"https://dv3-listandsell.shop-template.de/public/uploaded/2026/Apr/2-2.webp\" alt=\"Erfolgreich verkaufen bei Amazon Marketplace\" title=\"Erfolgreich verkaufen bei Amazon Marketplace\" width=\"929\" height=\"476\"><p></p>', NULL, '[]', 0, 'sent', NULL, 1, '2026-06-18 04:44:36', '2026-06-18 04:44:31', '2026-06-18 04:44:36'),
(31, NULL, 'smtp', 'dev@listandsell.de', 'Moovato', '[{\"address\":\"akashlistandsell@gmail.com\",\"name\":null}]', NULL, NULL, NULL, 'Moovato — Email configuration test', '<p>This is a test message from the Moovato admin to verify SMTP credentials. If you received this, outbound mail is working.</p><img src=\"/storage/media/2026/06/01KT9D8H2H5528A23Y7F5T6NMK.webp\" alt=\"homepage-ranking.webp\"><p></p>', NULL, '[]', 0, 'sent', NULL, 1, '2026-06-19 06:23:08', '2026-06-19 06:23:03', '2026-06-19 06:23:08'),
(32, NULL, 'smtp', 'dev@listandsell.de', 'Moovato', '[{\"address\":\"viveklistandsell@gmail.com\",\"name\":null}]', NULL, NULL, NULL, 'Moovato — Email configuration test', 'This is a test message from the Moovato admin to verify SMTP credentials. If you received this, outbound mail is working.', NULL, '[]', 0, 'sent', NULL, 1, '2026-06-22 07:02:01', '2026-06-22 07:01:51', '2026-06-22 07:02:01'),
(33, NULL, 'smtp', 'dev@listandsell.de', 'Moovato', '[{\"address\":\"viveklistandsell@gmail.com\",\"name\":null}]', NULL, NULL, NULL, 'Moovato — Email configuration test', 'This is a test message from the Moovato admin to verify SMTP credentials. If you received this, outbound mail is working.', NULL, '[]', 0, 'sent', NULL, 1, '2026-06-24 04:28:50', '2026-06-24 04:28:44', '2026-06-24 04:28:50');

-- --------------------------------------------------------

--
-- Table structure for table `email_settings`
--

CREATE TABLE `email_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `mail_transport` varchar(20) NOT NULL DEFAULT 'smtp',
  `mail_host` varchar(255) DEFAULT NULL,
  `mail_port` smallint(5) UNSIGNED DEFAULT NULL,
  `mail_username` varchar(255) DEFAULT NULL,
  `mail_password` text DEFAULT NULL,
  `mail_encryption` varchar(10) DEFAULT NULL,
  `mail_from_address` varchar(255) DEFAULT NULL,
  `mail_from_name` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `email_settings`
--

INSERT INTO `email_settings` (`id`, `mail_transport`, `mail_host`, `mail_port`, `mail_username`, `mail_password`, `mail_encryption`, `mail_from_address`, `mail_from_name`, `created_at`, `updated_at`) VALUES
(8, 'smtp', 'w01861c2.kasserver.com', 587, 'dev@listandsell.de', 'eyJpdiI6IjlTN1hxRjV5QUpnZU4zZnhia3ZPdUE9PSIsInZhbHVlIjoiWTViNnVXTTg4ZFJNVmgwdGtBNFVTMTBXRmZ5OW1LTC81K01EK3pOUmROOD0iLCJtYWMiOiI5YTJmZDdkYTEzY2ViMWUxMjJmZmEwMTIyOWYxYjQ2ODkzZTE2MDhhNjRmM2RiMjVjNTI1OTkwYjA1ZWNhMzI4IiwidGFnIjoiIn0=', 'tls', 'dev@listandsell.de', 'Moovato', '2026-06-17 05:40:51', '2026-06-17 07:24:23');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` smallint(5) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `languages`
--

CREATE TABLE `languages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `native_name` varchar(255) NOT NULL,
  `code` varchar(10) NOT NULL,
  `flag` varchar(255) DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `lang_locale` varchar(20) DEFAULT NULL,
  `lang_is_default` tinyint(1) NOT NULL DEFAULT 0,
  `sort_order` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `languages`
--

INSERT INTO `languages` (`id`, `name`, `native_name`, `code`, `flag`, `status`, `lang_locale`, `lang_is_default`, `sort_order`, `created_at`, `updated_at`) VALUES
(1, 'German', 'Deutsch', 'de', '🇩🇪', 1, 'de_DE', 1, 1, '2026-05-07 00:29:11', '2026-05-07 00:29:11'),
(2, 'English', 'English', 'en', '🇬🇧', 1, 'en_US', 0, 2, '2026-05-07 00:29:11', '2026-05-07 00:29:11');

-- --------------------------------------------------------

--
-- Table structure for table `media_files`
--

CREATE TABLE `media_files` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `folder_id` bigint(20) UNSIGNED DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `original_name` varchar(255) NOT NULL,
  `mime_type` varchar(255) NOT NULL,
  `extension` varchar(32) NOT NULL,
  `size` bigint(20) UNSIGNED NOT NULL,
  `disk` varchar(255) NOT NULL DEFAULT 'public',
  `path` varchar(255) NOT NULL,
  `thumb_path` varchar(255) DEFAULT NULL,
  `medium_path` varchar(255) DEFAULT NULL,
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`metadata`)),
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `media_files`
--

INSERT INTO `media_files` (`id`, `folder_id`, `user_id`, `name`, `original_name`, `mime_type`, `extension`, `size`, `disk`, `path`, `thumb_path`, `medium_path`, `metadata`, `deleted_at`, `created_at`, `updated_at`) VALUES
(20, 4, 1, '19198752-scaled.webp', '19198752-scaled.webp', 'image/webp', 'webp', 12772, 'public', 'media/2026/05/01KRQQTZ0V9P0FRGFWPZGTGEN8.webp', 'media/2026/05/01KRQQTZ0V9P0FRGFWPZGTGEN8_thumb.webp', 'media/2026/05/01KRQQTZ0V9P0FRGFWPZGTGEN8_medium.webp', '{\"width\":500,\"height\":500,\"alt_text\":null,\"title\":null,\"caption\":null,\"description\":null}', NULL, '2026-05-16 01:03:33', '2026-05-16 01:03:37'),
(28, 3, 1, 'AMP-sind-ein-unverzichtbares-Element-1024x800.webp', 'AMP-sind-ein-unverzichtbares-Element-1024x800.webp', 'image/webp', 'webp', 20086, 'public', 'media/2026/05/01KSHB76AM8352R3SW9ZBZSB8S.webp', 'media/2026/05/01KSHB76AM8352R3SW9ZBZSB8S_thumb.webp', 'media/2026/05/01KSHB76AM8352R3SW9ZBZSB8S_medium.webp', '{\"width\":1024,\"height\":800,\"alt_text\":null,\"title\":null,\"caption\":null,\"description\":null}', NULL, '2026-05-25 23:43:17', '2026-05-25 23:43:26'),
(30, NULL, 1, 'list_logo.webp', 'list_logo.webp', 'image/webp', 'webp', 4172, 'public', 'media/2026/05/01KSMKEKC69HX8BN8RM8WZ0WW1.webp', 'media/2026/05/01KSMKEKC69HX8BN8RM8WZ0WW1_thumb.webp', 'media/2026/05/01KSMKEKC69HX8BN8RM8WZ0WW1_medium.webp', '{\"width\":287,\"height\":106}', NULL, '2026-05-27 06:04:52', '2026-05-27 06:04:52'),
(31, NULL, 1, 'Abmahnung.webp', 'Abmahnung.webp', 'image/webp', 'webp', 20744, 'public', 'media/2026/05/01KSMMR39APNQVW7V3AEMDSRYW.webp', 'media/2026/05/01KSMMR39APNQVW7V3AEMDSRYW_thumb.webp', 'media/2026/05/01KSMMR39APNQVW7V3AEMDSRYW_medium.webp', '{\"width\":750,\"height\":350}', NULL, '2026-05-27 06:27:32', '2026-05-27 06:27:32'),
(36, NULL, 1, '3.webp', '3.webp', 'image/webp', 'webp', 7088, 'public', 'media/2026/06/01KT6P7VAESRAP022858CTG2PA.webp', 'media/2026/06/01KT6P7VAESRAP022858CTG2PA_thumb.webp', 'media/2026/06/01KT6P7VAESRAP022858CTG2PA_medium.webp', '{\"width\":913,\"height\":343,\"alt_text\":null,\"title\":null,\"caption\":null,\"description\":null}', NULL, '2026-06-03 06:39:56', '2026-06-03 06:40:01'),
(38, NULL, 1, 'logo.svg', 'logo.svg', 'image/svg+xml', 'svg', 13126, 'public', 'media/2026/06/01KT6PCY2MM93AMEVDSQAVV3RS.svg', NULL, NULL, NULL, NULL, '2026-06-03 06:42:43', '2026-06-03 06:42:43'),
(39, NULL, 1, 'logo-cropped.svg', 'logo-cropped.svg', 'image/svg+xml', 'svg', 13091, 'public', 'media/2026/06/01KT6PZ5F44W9P08E47MSBG0V3.svg', NULL, NULL, '{\"alt_text\":null,\"title\":null,\"caption\":null,\"description\":null}', NULL, '2026-06-03 06:52:40', '2026-06-03 06:52:44'),
(40, NULL, 1, 'list_logo.webp', 'list_logo.webp', 'image/webp', 'webp', 4172, 'public', 'media/2026/06/01KT6QBRHTRK07KWGDZ4GCB95F.webp', 'media/2026/06/01KT6QBRHTRK07KWGDZ4GCB95F_thumb.webp', 'media/2026/06/01KT6QBRHTRK07KWGDZ4GCB95F_medium.webp', '{\"width\":287,\"height\":106}', NULL, '2026-06-03 06:59:33', '2026-06-03 06:59:33'),
(41, NULL, 1, 'european-headquarters-google-barrow-street-historic-docklands-dublin.webp', 'european-headquarters-google-barrow-street-historic-docklands-dublin.webp', 'image/webp', 'webp', 88102, 'public', 'media/2026/06/01KT6QDB0SRD1NZC2WJ7ZV3J1W.webp', 'media/2026/06/01KT6QDB0SRD1NZC2WJ7ZV3J1W_thumb.webp', 'media/2026/06/01KT6QDB0SRD1NZC2WJ7ZV3J1W_medium.webp', '{\"width\":1024,\"height\":554}', NULL, '2026-06-03 07:00:25', '2026-06-03 07:00:25'),
(42, NULL, 1, 'Fabian.webp', 'Fabian.webp', 'image/webp', 'webp', 5822, 'public', 'media/2026/06/01KT6QDD6359XCZDHDJ8NPJRQ8.webp', 'media/2026/06/01KT6QDD6359XCZDHDJ8NPJRQ8_thumb.webp', 'media/2026/06/01KT6QDD6359XCZDHDJ8NPJRQ8_medium.webp', '{\"width\":244,\"height\":300}', NULL, '2026-06-03 07:00:27', '2026-06-03 07:00:27'),
(43, NULL, 1, 'farbpsychologie.webp', 'farbpsychologie.webp', 'image/webp', 'webp', 35696, 'public', 'media/2026/06/01KT6QDEYGHMSPX57Q19SQ7PWN.webp', 'media/2026/06/01KT6QDEYGHMSPX57Q19SQ7PWN_thumb.webp', 'media/2026/06/01KT6QDEYGHMSPX57Q19SQ7PWN_medium.webp', '{\"width\":1024,\"height\":768}', NULL, '2026-06-03 07:00:29', '2026-06-03 07:00:29'),
(44, NULL, 1, 'Fazit-Ready-for-the-future.webp', 'Fazit-Ready-for-the-future.webp', 'image/webp', 'webp', 30146, 'public', 'media/2026/06/01KT6QDH15FE3P7VMRR0T1TCFV.webp', 'media/2026/06/01KT6QDH15FE3P7VMRR0T1TCFV_thumb.webp', 'media/2026/06/01KT6QDH15FE3P7VMRR0T1TCFV_medium.webp', '{\"width\":684,\"height\":456}', NULL, '2026-06-03 07:00:31', '2026-06-03 07:00:31'),
(45, NULL, 1, 'fit-bleiben.webp', 'fit-bleiben.webp', 'image/webp', 'webp', 12494, 'public', 'media/2026/06/01KT6QDK1VRXAFQTS8HPX4SKWB.webp', 'media/2026/06/01KT6QDK1VRXAFQTS8HPX4SKWB_thumb.webp', 'media/2026/06/01KT6QDK1VRXAFQTS8HPX4SKWB_medium.webp', '{\"width\":1024,\"height\":647}', NULL, '2026-06-03 07:00:33', '2026-06-03 07:00:33'),
(46, NULL, 1, 'Ganzheitliche-Optimierungsansaetze.webp', 'Ganzheitliche-Optimierungsansaetze.webp', 'image/webp', 'webp', 12124, 'public', 'media/2026/06/01KT6QDN2J04BBXHCBFHGSBR2Z.webp', 'media/2026/06/01KT6QDN2J04BBXHCBFHGSBR2Z_thumb.webp', 'media/2026/06/01KT6QDN2J04BBXHCBFHGSBR2Z_medium.webp', '{\"width\":684,\"height\":456}', NULL, '2026-06-03 07:00:35', '2026-06-03 07:00:35'),
(47, NULL, 1, 'Geld-verdienen-mit-Gluecksspiel-Welches-Online-Casino-ist-zu-empfehlen.webp', 'Geld-verdienen-mit-Gluecksspiel-Welches-Online-Casino-ist-zu-empfehlen.webp', 'image/webp', 'webp', 26472, 'public', 'media/2026/06/01KT6QDPXM30DKGTM1M546TZ1X.webp', 'media/2026/06/01KT6QDPXM30DKGTM1M546TZ1X_thumb.webp', 'media/2026/06/01KT6QDPXM30DKGTM1M546TZ1X_medium.webp', '{\"width\":750,\"height\":350}', NULL, '2026-06-03 07:00:37', '2026-06-03 07:00:37'),
(48, NULL, 1, 'Geld-verdienen-mit-YouTube-Kanaelen.webp', 'Geld-verdienen-mit-YouTube-Kanaelen.webp', 'image/webp', 'webp', 16894, 'public', 'media/2026/06/01KT6QDRTDE4V41YQNRQFT7T7B.webp', 'media/2026/06/01KT6QDRTDE4V41YQNRQFT7T7B_thumb.webp', 'media/2026/06/01KT6QDRTDE4V41YQNRQFT7T7B_medium.webp', '{\"width\":684,\"height\":456}', NULL, '2026-06-03 07:00:39', '2026-06-03 07:00:39'),
(50, NULL, 1, 'Affiliate-Marketing.webp', 'Affiliate-Marketing.webp', 'image/webp', 'webp', 21872, 'public', 'media/2026/06/01KT9A80034EBMG9JB21PE97GX.webp', 'media/2026/06/01KT9A80034EBMG9JB21PE97GX_thumb.webp', 'media/2026/06/01KT9A80034EBMG9JB21PE97GX_medium.webp', '{\"width\":684,\"height\":456}', NULL, '2026-06-04 07:08:02', '2026-06-04 07:08:02'),
(51, NULL, 1, 'Answer-the-public-keywordssuche-768x423.webp', 'Answer-the-public-keywordssuche-768x423.webp', 'image/webp', 'webp', 17776, 'public', 'media/2026/06/01KT9A9BJMJMSYWWQKJR1PQ5KG.webp', 'media/2026/06/01KT9A9BJMJMSYWWQKJR1PQ5KG_thumb.webp', 'media/2026/06/01KT9A9BJMJMSYWWQKJR1PQ5KG_medium.webp', '{\"width\":768,\"height\":423,\"alt_text\":null,\"title\":null,\"caption\":null,\"description\":null}', NULL, '2026-06-04 07:08:46', '2026-06-04 07:08:57'),
(52, 3, 1, 'Abmahnung1.webp', 'Abmahnung1.webp', 'image/webp', 'webp', 20744, 'public', 'media/2026/06/01KT9AS6H81VAXR7MC3F8BM6RF.webp', 'media/2026/06/01KT9AS6H81VAXR7MC3F8BM6RF_thumb.webp', 'media/2026/06/01KT9AS6H81VAXR7MC3F8BM6RF_medium.webp', '{\"width\":750,\"height\":350}', NULL, '2026-06-04 07:17:25', '2026-06-04 07:17:25'),
(53, 4, 1, 'Erechnungspflicht-2025-1.webp', 'Erechnungspflicht-2025-1.webp', 'image/webp', 'webp', 52708, 'public', 'media/2026/06/01KT9ASSTDP044WFNFDCHQ5MFG.webp', 'media/2026/06/01KT9ASSTDP044WFNFDCHQ5MFG_thumb.webp', 'media/2026/06/01KT9ASSTDP044WFNFDCHQ5MFG_medium.webp', '{\"width\":1920,\"height\":1080}', NULL, '2026-06-04 07:17:45', '2026-06-05 04:57:02'),
(54, NULL, 1, 'donation_truck.webp', 'donation_truck.webp', 'image/webp', 'webp', 8016, 'public', 'media/2026/06/01KT9BSGM04Y0JH22X2QDQVVQJ.webp', 'media/2026/06/01KT9BSGM04Y0JH22X2QDQVVQJ_thumb.webp', 'media/2026/06/01KT9BSGM04Y0JH22X2QDQVVQJ_medium.webp', '{\"width\":694,\"height\":394}', NULL, '2026-06-04 07:35:04', '2026-06-04 07:35:04'),
(55, NULL, 1, 'shopping.webp', 'shopping.webp', 'image/webp', 'webp', 19276, 'public', 'media/2026/06/01KT9BXS8CJ0XR0EFP35QP1M8X.webp', 'media/2026/06/01KT9BXS8CJ0XR0EFP35QP1M8X_thumb.webp', 'media/2026/06/01KT9BXS8CJ0XR0EFP35QP1M8X_medium.webp', '{\"width\":750,\"height\":350}', NULL, '2026-06-04 07:37:24', '2026-06-04 07:37:24'),
(56, NULL, 1, 'silhouette-surfer-man-carrying-their-surfboards-sunset-beach-with-sun-light.webp', 'silhouette-surfer-man-carrying-their-surfboards-sunset-beach-with-sun-light.webp', 'image/webp', 'webp', 12356, 'public', 'media/2026/06/01KT9BXV2SKPWMYMCVM7A601D7.webp', 'media/2026/06/01KT9BXV2SKPWMYMCVM7A601D7_thumb.webp', 'media/2026/06/01KT9BXV2SKPWMYMCVM7A601D7_medium.webp', '{\"width\":750,\"height\":350}', NULL, '2026-06-04 07:37:26', '2026-06-04 07:37:26'),
(57, NULL, 1, 'Sit-on-the-beach-in-Malibu.webp', 'Sit-on-the-beach-in-Malibu.webp', 'image/webp', 'webp', 30368, 'public', 'media/2026/06/01KT9BXWW7DFKD6P96C6D4TT05.webp', 'media/2026/06/01KT9BXWW7DFKD6P96C6D4TT05_thumb.webp', 'media/2026/06/01KT9BXWW7DFKD6P96C6D4TT05_medium.webp', '{\"width\":750,\"height\":350}', NULL, '2026-06-04 07:37:28', '2026-06-04 07:37:28'),
(58, NULL, 1, 'skills.webp', 'skills.webp', 'image/webp', 'webp', 15176, 'public', 'media/2026/06/01KT9BXYN3CAZ8GJMDQ44XEEE2.webp', 'media/2026/06/01KT9BXYN3CAZ8GJMDQ44XEEE2_thumb.webp', 'media/2026/06/01KT9BXYN3CAZ8GJMDQ44XEEE2_medium.webp', '{\"width\":1000,\"height\":712}', NULL, '2026-06-04 07:37:30', '2026-06-04 07:37:30'),
(59, NULL, 1, 'social-media-and-content-sharing-utc.webp', 'social-media-and-content-sharing-utc.webp', 'image/webp', 'webp', 26682, 'public', 'media/2026/06/01KT9BY0N6SKEQZR94E94SWHSW.webp', 'media/2026/06/01KT9BY0N6SKEQZR94E94SWHSW_thumb.webp', 'media/2026/06/01KT9BY0N6SKEQZR94E94SWHSW_medium.webp', '{\"width\":680,\"height\":454}', NULL, '2026-06-04 07:37:32', '2026-06-04 07:37:32'),
(60, NULL, 1, 'sokommen.webp', 'sokommen.webp', 'image/webp', 'webp', 13446, 'public', 'media/2026/06/01KT9BY2K2Z1ERKWP3CVE3V9JV.webp', 'media/2026/06/01KT9BY2K2Z1ERKWP3CVE3V9JV_thumb.webp', 'media/2026/06/01KT9BY2K2Z1ERKWP3CVE3V9JV_medium.webp', '{\"width\":768,\"height\":480}', NULL, '2026-06-04 07:37:34', '2026-06-04 07:37:34'),
(61, NULL, 1, 'support-utc.webp', 'support-utc.webp', 'image/webp', 'webp', 29216, 'public', 'media/2026/06/01KT9BY4GJRYWC5VF9TE3JDMXG.webp', 'media/2026/06/01KT9BY4GJRYWC5VF9TE3JDMXG_thumb.webp', 'media/2026/06/01KT9BY4GJRYWC5VF9TE3JDMXG_medium.webp', '{\"width\":750,\"height\":500}', NULL, '2026-06-04 07:37:36', '2026-06-04 07:37:36'),
(62, 3, 1, 'take-a-look-at-our-website-utc.webp', 'take-a-look-at-our-website-utc.webp', 'image/webp', 'webp', 15102, 'public', 'media/2026/06/01KT9BY69ZWMC1KWVW8FHY330V.webp', 'media/2026/06/01KT9BY69ZWMC1KWVW8FHY330V_thumb.webp', 'media/2026/06/01KT9BY69ZWMC1KWVW8FHY330V_medium.webp', '{\"width\":750,\"height\":350,\"alt_text\":null,\"title\":null,\"caption\":null,\"description\":null}', NULL, '2026-06-04 07:37:37', '2026-06-05 04:56:46'),
(63, NULL, 1, 'homepage-ranking.webp', 'homepage-ranking.webp', 'image/webp', 'webp', 63178, 'public', 'media/2026/06/01KT9D8H2H5528A23Y7F5T6NMK.webp', 'media/2026/06/01KT9D8H2H5528A23Y7F5T6NMK_thumb.webp', 'media/2026/06/01KT9D8H2H5528A23Y7F5T6NMK_medium.webp', '{\"width\":1024,\"height\":1024}', NULL, '2026-06-04 08:00:45', '2026-06-04 08:00:45'),
(64, NULL, 1, '01KT0ZY7QXM3F9JY5BSHG6F4TR.svg', '01KT0ZY7QXM3F9JY5BSHG6F4TR.svg', 'image/svg+xml', 'svg', 13150, 'public', 'media/2026/06/01KTNY66HT1J9PPJRJNR01CVMP.svg', NULL, NULL, NULL, NULL, '2026-06-09 04:47:27', '2026-06-09 04:47:27'),
(67, NULL, 1, '01KTTRJQA6059Y61NQ2TFWAQC3.svg', '01KT0ZY7QXM3F9JY5BSHG6F4TR-cropped.svg', 'image/svg+xml', 'svg', 13089, 'public', 'media/2026/06/01KTP29F3DRY13P1KQG0F45YAX.svg', NULL, NULL, NULL, NULL, '2026-06-09 05:59:09', '2026-06-24 07:24:09'),
(70, NULL, 1, '20945347.webp', '20945347.webp', 'image/webp', 'webp', 26590, 'public', 'media/2026/06/01KTR4FTS55BME9Q2B5H3A7ZX0.webp', 'media/2026/06/01KTR4FTS55BME9Q2B5H3A7ZX0_thumb.webp', 'media/2026/06/01KTR4FTS55BME9Q2B5H3A7ZX0_medium.webp', '{\"width\":1024,\"height\":683}', NULL, '2026-06-10 01:16:03', '2026-06-10 01:16:07');

-- --------------------------------------------------------

--
-- Table structure for table `media_folders`
--

CREATE TABLE `media_folders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `parent_id` bigint(20) UNSIGNED DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `path` varchar(255) NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `media_folders`
--

INSERT INTO `media_folders` (`id`, `parent_id`, `user_id`, `name`, `path`, `deleted_at`, `created_at`, `updated_at`) VALUES
(3, NULL, 1, 'Blog', 'Blog', NULL, '2026-05-16 00:30:59', '2026-05-16 00:30:59'),
(4, NULL, 1, 'Test', 'Test', NULL, '2026-05-16 00:52:27', '2026-05-16 00:52:27');

-- --------------------------------------------------------

--
-- Table structure for table `menus`
--

CREATE TABLE `menus` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `key` varchar(50) NOT NULL,
  `name` varchar(100) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `menus`
--

INSERT INTO `menus` (`id`, `key`, `name`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'header', 'Header Menu', 1, '2026-05-29 00:31:07', '2026-05-29 00:31:07'),
(5, 'footer', 'Footer Menu', 1, '2026-06-01 05:42:29', '2026-06-01 05:42:29');

-- --------------------------------------------------------

--
-- Table structure for table `menu_items`
--

CREATE TABLE `menu_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `menu_id` bigint(20) UNSIGNED NOT NULL,
  `parent_id` bigint(20) UNSIGNED DEFAULT NULL,
  `sort_order` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `link_type` varchar(20) NOT NULL,
  `link_id` bigint(20) UNSIGNED DEFAULT NULL,
  `open_in_new_tab` tinyint(1) NOT NULL DEFAULT 0,
  `css_class` varchar(64) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `menu_items`
--

INSERT INTO `menu_items` (`id`, `menu_id`, `parent_id`, `sort_order`, `link_type`, `link_id`, `open_in_new_tab`, `css_class`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 1, NULL, 2, 'home', NULL, 0, NULL, 1, '2026-05-29 00:31:07', '2026-06-02 05:57:09'),
(3, 1, NULL, 3, 'category', 2, 0, NULL, 1, '2026-05-29 01:10:33', '2026-06-02 05:57:09'),
(4, 1, 3, 1, 'page', 5, 0, NULL, 1, '2026-05-29 01:10:42', '2026-06-02 05:57:09'),
(5, 1, NULL, 4, 'category', 3, 0, NULL, 1, '2026-05-29 01:11:42', '2026-06-02 05:57:09'),
(12, 1, 1, 1, 'page', 6, 0, NULL, 1, '2026-05-29 02:05:15', '2026-06-02 05:57:09'),
(17, 1, NULL, 1, 'category', 6, 0, NULL, 1, '2026-05-29 02:27:43', '2026-06-02 05:57:09'),
(25, 1, 5, 1, 'page', 6, 0, NULL, 1, '2026-05-29 05:21:02', '2026-06-02 05:57:09'),
(27, 5, 40, 1, 'category', 1, 0, NULL, 1, '2026-05-29 05:51:17', '2026-06-01 06:02:21'),
(28, 5, 40, 3, 'category', 3, 0, NULL, 1, '2026-05-29 05:51:17', '2026-06-01 06:02:21'),
(29, 5, 40, 4, 'category', 2, 0, NULL, 1, '2026-05-29 05:51:17', '2026-06-01 06:02:21'),
(31, 5, 41, 1, 'page', 1, 0, NULL, 1, '2026-05-29 05:51:17', '2026-06-01 06:02:21'),
(33, 5, 41, 2, 'page', 5, 0, NULL, 1, '2026-05-29 05:51:17', '2026-06-01 06:02:21'),
(36, 1, 17, 1, 'page', 6, 0, NULL, 1, '2026-06-01 00:52:45', '2026-06-02 05:57:09'),
(37, 1, 36, 1, 'page', 5, 0, NULL, 1, '2026-06-01 00:52:45', '2026-06-02 05:57:09'),
(40, 5, NULL, 1, 'url', NULL, 0, NULL, 1, '2026-06-01 05:42:29', '2026-06-01 06:02:21'),
(41, 5, NULL, 2, 'url', NULL, 0, NULL, 1, '2026-06-01 05:42:29', '2026-06-01 06:02:21'),
(45, 5, 40, 2, 'home', NULL, 0, NULL, 1, '2026-06-01 05:59:31', '2026-06-01 06:02:21');

-- --------------------------------------------------------

--
-- Table structure for table `menu_item_translation`
--

CREATE TABLE `menu_item_translation` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `menu_item_id` bigint(20) UNSIGNED NOT NULL,
  `lang` varchar(10) NOT NULL,
  `label` varchar(255) NOT NULL,
  `link_url` varchar(500) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `menu_item_translation`
--

INSERT INTO `menu_item_translation` (`id`, `menu_item_id`, `lang`, `label`, `link_url`, `created_at`, `updated_at`) VALUES
(1, 1, 'de', 'Startseite', NULL, '2026-05-29 00:31:07', '2026-05-29 00:31:07'),
(2, 1, 'en', 'Home', NULL, '2026-05-29 00:31:07', '2026-05-29 00:31:07'),
(5, 3, 'de', 'About', NULL, '2026-05-29 01:10:33', '2026-05-29 01:10:33'),
(6, 3, 'en', 'Aboutdd', NULL, '2026-05-29 01:10:33', '2026-05-29 05:18:37'),
(7, 4, 'de', 'testWidget', NULL, '2026-05-29 01:10:42', '2026-05-29 01:10:42'),
(8, 4, 'en', 'testWidget', NULL, '2026-05-29 01:10:42', '2026-05-29 01:10:42'),
(9, 5, 'de', 'Education', NULL, '2026-05-29 01:11:42', '2026-05-29 01:11:42'),
(10, 5, 'en', 'Education', NULL, '2026-05-29 01:11:42', '2026-05-29 01:11:42'),
(23, 12, 'de', 'testPage2', NULL, '2026-05-29 02:05:15', '2026-05-29 02:05:15'),
(24, 12, 'en', 'testPage2', NULL, '2026-05-29 02:05:15', '2026-05-29 02:05:15'),
(33, 17, 'de', 'Socialgerman', NULL, '2026-05-29 02:27:43', '2026-05-29 02:27:43'),
(34, 17, 'en', 'Social', NULL, '2026-05-29 02:27:43', '2026-05-29 02:27:43'),
(49, 25, 'de', 'testPage2', NULL, '2026-05-29 05:21:02', '2026-05-29 05:21:02'),
(50, 25, 'en', 'testPageen', NULL, '2026-05-29 05:21:02', '2026-05-29 05:21:02'),
(53, 27, 'de', 'Home', NULL, '2026-05-29 05:51:17', '2026-05-29 05:51:17'),
(54, 27, 'en', 'Home', NULL, '2026-05-29 05:51:17', '2026-05-29 05:51:17'),
(55, 28, 'de', 'Education', NULL, '2026-05-29 05:51:17', '2026-05-29 05:51:17'),
(56, 28, 'en', 'Education', NULL, '2026-05-29 05:51:17', '2026-05-29 05:51:17'),
(57, 29, 'de', 'About', NULL, '2026-05-29 05:51:17', '2026-05-29 05:51:17'),
(58, 29, 'en', 'About', NULL, '2026-05-29 05:51:17', '2026-05-29 05:51:17'),
(61, 31, 'de', 'Home', NULL, '2026-05-29 05:51:17', '2026-05-29 05:51:17'),
(62, 31, 'en', 'Home', NULL, '2026-05-29 05:51:17', '2026-05-29 05:51:17'),
(65, 33, 'de', 'testWidget', NULL, '2026-05-29 05:51:17', '2026-05-29 05:51:17'),
(66, 33, 'en', 'testWidget', NULL, '2026-05-29 05:51:17', '2026-05-29 05:51:17'),
(71, 36, 'de', 'testPage2', NULL, '2026-06-01 00:52:45', '2026-06-01 00:52:45'),
(72, 36, 'en', 'testPageen', NULL, '2026-06-01 00:52:45', '2026-06-01 00:52:45'),
(73, 37, 'de', 'testWidget', NULL, '2026-06-01 00:52:45', '2026-06-01 00:52:45'),
(74, 37, 'en', 'testWidget', NULL, '2026-06-01 00:52:45', '2026-06-01 00:52:45'),
(79, 40, 'de', 'Schnelllinks', '#', '2026-06-01 05:42:29', '2026-06-01 05:42:29'),
(80, 40, 'en', 'Quick Links', '#', '2026-06-01 05:42:29', '2026-06-01 05:42:29'),
(81, 41, 'de', 'Unsere Leistungen', '#', '2026-06-01 05:42:29', '2026-06-01 05:42:29'),
(82, 41, 'en', 'Our Services', '#', '2026-06-01 05:42:29', '2026-06-01 05:42:29'),
(89, 45, 'de', 'Startseite', NULL, '2026-06-01 05:59:31', '2026-06-01 05:59:31'),
(90, 45, 'en', 'Home', NULL, '2026-06-01 05:59:31', '2026-06-01 05:59:31');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_08_14_170933_add_two_factor_columns_to_users_table', 1),
(5, '2026_05_07_055157_create_languages_table', 2),
(6, '2026_05_07_055203_create_media_files_table', 2),
(7, '2026_05_07_055204_create_blog_categories_table', 2),
(8, '2026_05_07_055205_create_blog_category_translation_table', 2),
(9, '2026_05_07_055206_create_blog_tags_table', 2),
(10, '2026_05_07_055207_create_blog_tag_translation_table', 2),
(15, '2026_05_07_065818_add_is_default_to_blog_categories_table', 3),
(16, '2026_05_07_073014_drop_banner_from_blog_categories_table', 4),
(19, '2026_05_07_055208_create_blogs_table', 5),
(20, '2026_05_07_055209_create_blog_translation_table', 5),
(21, '2026_05_11_054216_create_blog_category_pivot_table', 5),
(22, '2026_05_11_054222_create_blog_tag_pivot_table', 5),
(23, '2026_05_07_125211_add_is_admin_to_users_table', 6),
(24, '2026_05_07_125211_create_media_folders_table', 6),
(25, '2026_05_07_125212_create_media_files_table', 6),
(26, '2026_05_14_100001_add_deleted_at_to_blogs_table', 7),
(27, '2026_05_14_100002_create_pages_table', 7),
(28, '2026_05_14_100003_create_page_translation_table', 7),
(29, '2026_05_14_100004_create_page_categories_table', 7),
(30, '2026_05_14_100005_create_page_category_translation_table', 7),
(31, '2026_05_14_100006_create_page_category_pivot_table', 7),
(32, '2026_05_14_120001_drop_is_rtl_from_languages_table', 8),
(33, '2026_05_19_065524_create_page_widgets_table', 9),
(34, '2026_05_19_065531_create_page_widget_translation_table', 9),
(35, '2026_05_20_061307_drop_content_from_pages_and_page_translation', 10),
(36, '2026_05_22_072715_add_visibility_and_css_class_to_page_widgets', 11),
(37, '2026_05_25_113528_create_permission_tables', 12),
(38, '2026_05_25_113716_extend_users_table_for_user_management', 12),
(39, '2026_05_25_113749_create_activity_logs_table', 12),
(40, '2026_05_26_045440_drop_is_admin_from_users_table', 12),
(41, '2026_05_27_095921_drop_description_from_permissions_table', 13),
(42, '2026_05_29_055438_create_menus_table', 14),
(43, '2026_05_29_055444_create_menu_items_table', 14),
(44, '2026_05_29_055445_create_menu_item_translation_table', 14),
(45, '2026_05_29_164533_create_site_settings_table', 15),
(46, '2026_05_29_182717_create_site_setting_translation_table', 16),
(47, '2026_06_01_163751_consolidate_footer_menus', 17),
(48, '2026_06_03_154221_extend_site_settings_for_global_settings', 18),
(49, '2026_06_03_161044_drop_recaptcha_columns_from_site_settings', 19),
(50, '2026_06_15_110631_create_email_logs_table', 20),
(51, '2026_06_17_093052_create_email_settings_table', 21),
(52, '2026_06_18_112821_create_cookie_consents_table', 22),
(53, '2026_06_23_072709_add_admin_locale_to_users_table', 23),
(54, '2026_06_24_074840_repair_pages_foreign_keys', 24);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 1),
(1, 'App\\Models\\User', 4),
(2, 'App\\Models\\User', 3),
(4, 'App\\Models\\User', 2);

-- --------------------------------------------------------

--
-- Table structure for table `pages`
--

CREATE TABLE `pages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `permalink` varchar(255) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `template` varchar(30) NOT NULL DEFAULT 'default',
  `is_home` tinyint(1) NOT NULL DEFAULT 0,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'published',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pages`
--

INSERT INTO `pages` (`id`, `title`, `permalink`, `image`, `template`, `is_home`, `user_id`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Startseite', 'startseite', 'media/2026/05/01KRQP0AVJPR87KF6GYPRPK5VT.webp', 'fullwidth', 0, 1, 'published', '2026-05-14 01:26:30', '2026-06-06 01:36:00'),
(10, 'All sections', 'all-sections', NULL, 'fullwidth', 0, 1, 'published', '2026-06-02 05:41:12', '2026-06-25 06:28:27'),
(11, 'Home', 'home', 'media/2026/06/01KT9D8H2H5528A23Y7F5T6NMK.webp', 'fullwidth', 1, 1, 'published', '2026-06-06 01:29:48', '2026-06-24 02:23:37');

-- --------------------------------------------------------

--
-- Table structure for table `page_categories`
--

CREATE TABLE `page_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `permalink` varchar(255) NOT NULL,
  `parent_id` bigint(20) UNSIGNED DEFAULT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT 0,
  `status` varchar(20) NOT NULL DEFAULT 'published',
  `sort_order` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `page_categories`
--

INSERT INTO `page_categories` (`id`, `title`, `permalink`, `parent_id`, `is_default`, `status`, `sort_order`, `created_at`, `updated_at`) VALUES
(1, 'Home', 'home', NULL, 0, 'published', 1, '2026-05-14 05:48:37', '2026-06-24 02:17:32'),
(2, 'About', 'abouthhghghghg', NULL, 0, 'published', 3, '2026-05-14 05:50:54', '2026-05-15 02:32:26'),
(3, 'Education', 'education', NULL, 0, 'published', 2, '2026-05-14 05:52:59', '2026-05-15 02:32:26');

-- --------------------------------------------------------

--
-- Table structure for table `page_category`
--

CREATE TABLE `page_category` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `page_id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `is_primary` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `page_category`
--

INSERT INTO `page_category` (`id`, `page_id`, `category_id`, `is_primary`, `created_at`, `updated_at`) VALUES
(15, 11, 1, 1, '2026-06-24 02:23:37', '2026-06-25 04:34:48');

-- --------------------------------------------------------

--
-- Table structure for table `page_category_translation`
--

CREATE TABLE `page_category_translation` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `lang` varchar(10) NOT NULL,
  `title` varchar(255) NOT NULL,
  `permalink` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `page_category_translation`
--

INSERT INTO `page_category_translation` (`id`, `category_id`, `lang`, `title`, `permalink`, `created_at`, `updated_at`) VALUES
(4, 2, 'de', 'About', 'abouthhghghghg', '2026-05-14 05:51:29', '2026-05-14 05:51:29'),
(8, 3, 'de', 'Education', 'education', '2026-05-14 05:57:34', '2026-05-14 05:57:34'),
(9, 3, 'en', 'Education', 'education', '2026-05-14 05:57:34', '2026-05-14 05:57:34'),
(17, 1, 'de', 'Home', 'home', '2026-06-24 02:17:32', '2026-06-24 02:17:32');

-- --------------------------------------------------------

--
-- Table structure for table `page_translation`
--

CREATE TABLE `page_translation` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `page_id` bigint(20) UNSIGNED NOT NULL,
  `lang` varchar(10) NOT NULL,
  `title` varchar(255) NOT NULL,
  `permalink` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `page_translation`
--

INSERT INTO `page_translation` (`id`, `page_id`, `lang`, `title`, `permalink`, `created_at`, `updated_at`) VALUES
(136, 1, 'de', 'Startseite', 'startseite', '2026-06-06 00:38:41', '2026-06-06 00:38:41'),
(148, 12, 'de', 'Home (copy)', 'home-copy', '2026-06-24 02:12:44', '2026-06-24 02:12:44'),
(155, 13, 'de', 'fgfdg', 'fgfdg', '2026-06-24 02:24:17', '2026-06-24 02:24:17'),
(156, 14, 'de', 'hhhh', 'hhhh', '2026-06-24 02:24:40', '2026-06-24 02:24:40'),
(157, 15, 'de', 'jjjj', 'jjjj', '2026-06-24 02:24:58', '2026-06-24 02:24:58'),
(161, 11, 'de', 'Home', 'home', '2026-06-25 04:34:48', '2026-06-25 04:34:48'),
(163, 10, 'de', 'All sections', 'all-sections', '2026-06-25 06:28:27', '2026-06-25 06:28:27');

-- --------------------------------------------------------

--
-- Table structure for table `page_widgets`
--

CREATE TABLE `page_widgets` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `page_id` bigint(20) UNSIGNED NOT NULL,
  `type` varchar(64) NOT NULL,
  `position` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `settings` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`settings`)),
  `visibility` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`visibility`)),
  `css_class` varchar(64) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `page_widgets`
--

INSERT INTO `page_widgets` (`id`, `page_id`, `type`, `position`, `settings`, `visibility`, `css_class`, `is_active`, `created_at`, `updated_at`) VALUES
(17, 1, 'heronew', 0, '{\"image_path\":\"media\\/2026\\/05\\/01KSHVWBKPMJBGS53WTC41GXD6.webp\",\"image_url\":\"\\/storage\\/media\\/2026\\/05\\/01KSHVWBKPMJBGS53WTC41GXD6.webp\"}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-05-26 04:19:46', '2026-06-02 02:32:30'),
(29, 1, 'marquee', 2, '{\"speed\":\"normal\",\"reverse\":false}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-05-27 02:01:32', '2026-05-27 02:01:32'),
(30, 1, 'quote_form', 3, '[]', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-05-27 02:01:32', '2026-05-27 02:01:32'),
(31, 1, 'service_cards', 4, '{\"columns\":4}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-05-27 02:01:32', '2026-05-27 02:01:32'),
(33, 1, 'trust_bar', 1, '{\"theme\":\"dark\",\"show_badge\":true}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-05-27 05:06:11', '2026-05-27 05:06:11'),
(34, 1, 'how_it_works', 5, '[]', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-05-27 05:29:54', '2026-05-27 05:29:54'),
(36, 1, 'reviews', 12, '[]', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-05-27 06:32:17', '2026-06-06 00:36:44'),
(37, 1, 'why_choose_us', 6, '{\"image_path\":\"media\\/2026\\/05\\/01KSHVWBKPMJBGS53WTC41GXD6.webp\",\"image_url\":\"\\/storage\\/media\\/2026\\/05\\/01KSHVWBKPMJBGS53WTC41GXD6.webp\"}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-05-27 07:07:00', '2026-06-06 00:36:44'),
(38, 1, 'partners', 10, '{\"partners\":[{\"path\":null,\"url\":null,\"name\":\"AM\\u00d6 Bundesverband\",\"link\":null},{\"path\":null,\"url\":null,\"name\":\"DEKRA\",\"link\":null},{\"path\":null,\"url\":null,\"name\":\"T\\u00dcV Rheinland\",\"link\":null},{\"path\":null,\"url\":null,\"name\":\"Berlin Partner\",\"link\":null},{\"path\":null,\"url\":null,\"name\":\"Deutsche Umzugslogistik\",\"link\":null}],\"certificates\":[],\"cards\":[{\"path\":null,\"url\":null,\"title\":\"Pers\\u00f6nliche Beratung\",\"description\":\"Wir planen Ihren Umzug in Berlin gemeinsam \\u2013 mit kostenloser Besichtigung und transparentem Festpreis.\"},{\"path\":null,\"url\":null,\"title\":\"Sorgf\\u00e4ltige Verpackung\",\"description\":\"Profimaterial und geschultes Team sch\\u00fctzen Ihr Hab und Gut vom ersten Karton bis zum Aufbau.\"},{\"path\":null,\"url\":null,\"title\":\"P\\u00fcnktliche Lieferung\",\"description\":\"Termintreue und ein eingespieltes Team sorgen f\\u00fcr einen reibungslosen Umzugstag.\"}]}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-05-27 07:07:00', '2026-06-06 00:37:57'),
(40, 1, 'blog', 14, '{\"count\":3,\"columns\":3,\"category\":null}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-05-27 07:23:18', '2026-06-06 00:36:44'),
(41, 1, 'map', 7, '{\"image_path\":\"media\\/2026\\/05\\/01KSMR1PB4JJ7QDKY9N91EQWAK.webp\",\"image_url\":\"\\/storage\\/media\\/2026\\/05\\/01KSMR1PB4JJ7QDKY9N91EQWAK.webp\",\"pins\":[{\"x\":41,\"y\":43,\"city\":\"Mitte\",\"label\":\"Hauptsitz · Umzugsservice\",\"flag_path\":null,\"flag_url\":null},{\"x\":30,\"y\":28,\"city\":\"Reinickendorf\",\"label\":\"Umzugsservice verfügbar\",\"flag_path\":null,\"flag_url\":null},{\"x\":50,\"y\":26,\"city\":\"Pankow\",\"label\":\"Umzugsservice verfügbar\",\"flag_path\":null,\"flag_url\":null},{\"x\":16,\"y\":47,\"city\":\"Spandau\",\"label\":\"Umzugsservice verfügbar\",\"flag_path\":null,\"flag_url\":null},{\"x\":28,\"y\":53,\"city\":\"Charlottenburg-Wilmersdorf\",\"label\":\"Umzugsservice verfügbar\",\"flag_path\":null,\"flag_url\":null},{\"x\":60,\"y\":42,\"city\":\"Lichtenberg\",\"label\":\"Umzugsservice verfügbar\",\"flag_path\":null,\"flag_url\":null},{\"x\":69,\"y\":44,\"city\":\"Marzahn-Hellersdorf\",\"label\":\"Umzugsservice verfügbar\",\"flag_path\":null,\"flag_url\":null},{\"x\":49,\"y\":50,\"city\":\"Friedrichshain-Kreuzberg\",\"label\":\"Umzugsservice verfügbar\",\"flag_path\":null,\"flag_url\":null},{\"x\":44,\"y\":67,\"city\":\"Tempelhof-Schöneberg\",\"label\":\"Umzugsservice verfügbar\",\"flag_path\":null,\"flag_url\":null},{\"x\":54,\"y\":66,\"city\":\"Neukölln\",\"label\":\"Umzugsservice verfügbar\",\"flag_path\":null,\"flag_url\":null},{\"x\":25,\"y\":70,\"city\":\"Steglitz-Zehlendorf\",\"label\":\"Umzugsservice verfügbar\",\"flag_path\":null,\"flag_url\":null},{\"x\":75,\"y\":68,\"city\":\"Treptow-Köpenick\",\"label\":\"Umzugsservice verfügbar\",\"flag_path\":null,\"flag_url\":null}]}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-05-27 07:25:45', '2026-06-06 02:22:51'),
(42, 1, 'faq_media', 13, '{\"image_path\":null,\"image_url\":null,\"first_open\":true}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-05-27 07:43:04', '2026-06-06 00:36:44'),
(43, 1, 'promo_cta', 11, '[]', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-05-27 07:43:04', '2026-06-06 00:36:44'),
(45, 1, 'comparison', 8, '[]', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-01 02:07:28', '2026-06-06 00:36:44'),
(46, 1, 'company_directory', 9, '{\"companies\":[{\"logo_path\":\"media\\/2026\\/05\\/01KSMR1PB4JJ7QDKY9N91EQWAK.webp\",\"logo_url\":\"\\/storage\\/media\\/2026\\/05\\/01KSMR1PB4JJ7QDKY9N91EQWAK.webp\",\"name\":\"Moovato Express Umz\\u00fcge\",\"verified\":true,\"top_pro\":true,\"score\":\"9,9\",\"reviews_count\":312,\"badges\":\"Sofort verf\\u00fcgbar, Antwort innerhalb 1 Stunde\",\"description\":\"Ihr Umzugsunternehmen in Berlin f\\u00fcr stressfreie Privat- und Firmenumz\\u00fcge. Festpreisgarantie, voll versichert und ein eingespieltes Team vom ersten Karton bis zum Aufbau.\",\"address\":\"Wei\\u00dfenseer Weg 2, Berlin\",\"founded\":\"Gegr\\u00fcndet 2014\",\"services\":\"Privatumzug, Firmenumzug, Fernumzug, M\\u00f6belmontage\",\"request_url\":\"#\",\"quote_url\":\"#\",\"logo_hover_path\":\"media\\/2026\\/05\\/01KSMR1PB4JJ7QDKY9N91EQWAK.webp\",\"logo_hover_url\":\"\\/storage\\/media\\/2026\\/05\\/01KSMR1PB4JJ7QDKY9N91EQWAK.webp\"},{\"logo_path\":null,\"logo_url\":null,\"name\":\"B\\u00e4renStark Umz\\u00fcge Berlin\",\"verified\":true,\"top_pro\":true,\"score\":\"9,8\",\"reviews_count\":248,\"badges\":\"Kostenlose Erstberatung, Reagiert schnell\",\"description\":\"Kr\\u00e4ftiges Team f\\u00fcr schwere M\\u00f6bel und enge Altbau-Treppenh\\u00e4user. Wir \\u00fcbernehmen Demontage, Transport und Montage \\u2013 p\\u00fcnktlich und sorgf\\u00e4ltig in ganz Berlin.\",\"address\":\"Sonnenallee 144, Berlin-Neuk\\u00f6lln\",\"founded\":\"Vor 12 Jahren gegr\\u00fcndet\",\"services\":\"Privatumzug, M\\u00f6belmontage, Einlagerung, Verpackungsservice\",\"request_url\":\"#\",\"quote_url\":\"#\"},{\"logo_path\":null,\"logo_url\":null,\"name\":\"Hauptstadt M\\u00f6beltransporte\",\"verified\":true,\"top_pro\":false,\"score\":\"9,7\",\"reviews_count\":176,\"badges\":\"Reagiert schnell\",\"description\":\"Spezialist f\\u00fcr B\\u00fcro- und Gewerbeumz\\u00fcge am Wochenende. Damit Sie am Montag ohne Ausfallzeit weiterarbeiten \\u2013 inklusive IT-Ab- und Aufbau.\",\"address\":\"Landsberger Allee 52, Berlin\",\"founded\":\"Vor 9 Jahren gegr\\u00fcndet\",\"services\":\"Firmenumzug, Fernumzug, Einlagerung\",\"request_url\":\"#\",\"quote_url\":\"#\"},{\"logo_path\":null,\"logo_url\":null,\"name\":\"Spree Umzugslogistik\",\"verified\":false,\"top_pro\":false,\"score\":\"9,6\",\"reviews_count\":134,\"badges\":\"Kostenlose Erstberatung\",\"description\":\"Fern- und Privatumz\\u00fcge mit transparenten Festpreisen. Auf Wunsch mit Entr\\u00fcmpelung und besenreiner \\u00dcbergabe der alten Wohnung.\",\"address\":\"M\\u00fcllerstra\\u00dfe 27, Berlin-Wedding\",\"founded\":\"Vor 7 Jahren gegr\\u00fcndet\",\"services\":\"Privatumzug, Fernumzug, Entr\\u00fcmpelung, Verpackungsservice\",\"request_url\":\"#\",\"quote_url\":\"#\"},{\"logo_path\":null,\"logo_url\":null,\"name\":\"Berlin Move Profis\",\"verified\":false,\"top_pro\":false,\"score\":\"9,5\",\"reviews_count\":98,\"badges\":\"Sofort verf\\u00fcgbar\",\"description\":\"Schnelle und faire Umz\\u00fcge f\\u00fcr Studenten und kleine Haushalte. Inklusive Stellung von Umzugskartons und Halteverbotszone.\",\"address\":\"Karl-Marx-Stra\\u00dfe 88, Berlin\",\"founded\":\"Gegr\\u00fcndet 2019\",\"services\":\"Privatumzug, Entr\\u00fcmpelung, Verpackungsservice\",\"request_url\":\"#\",\"quote_url\":\"#\"}]}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-02 00:16:48', '2026-06-06 00:36:44'),
(84, 10, 'about_stats', 1, '{\"image_path\":null,\"image_url\":null,\"image_2_path\":null,\"image_2_url\":null}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-02 07:37:47', '2026-06-25 05:55:29'),
(85, 10, 'about_experience', 2, '{\"image_path\":null,\"image_url\":null,\"image_2_path\":null,\"image_2_url\":null,\"founder_path\":null,\"founder_url\":null}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-02 07:37:47', '2026-06-25 05:55:29'),
(86, 10, 'experts_choice', 3, '[]', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-02 07:37:47', '2026-06-25 05:55:29'),
(87, 10, 'media_checklist', 4, '{\"image_path\":null,\"image_url\":null,\"image_side\":\"left\",\"marker_style\":\"check\",\"card\":true,\"heading_style\":\"bold\",\"bg\":\"none\"}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-02 07:37:47', '2026-06-25 05:55:29'),
(88, 10, 'text_columns', 5, '[]', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-02 07:37:47', '2026-06-25 05:55:29'),
(89, 10, 'dark_feature', 6, '{\"image_path\":null,\"image_url\":null,\"image_side\":\"left\"}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-02 07:37:47', '2026-06-25 05:55:29'),
(90, 10, 'team_cta', 7, '{\"image_path\":null,\"image_url\":null,\"image_side\":\"right\"}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-02 07:37:47', '2026-06-25 05:55:29'),
(91, 10, 'stat_features', 8, '{\"image_path\":null,\"image_url\":null}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-02 07:37:47', '2026-06-25 05:55:29'),
(92, 10, 'stats_band', 9, '{\"variant\":\"dark\"}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-02 07:37:47', '2026-06-25 05:55:29'),
(93, 10, 'why_choose_media', 10, '{\"image_path\":null,\"image_url\":null,\"image_side\":\"right\",\"marker_style\":\"check\",\"card\":false,\"heading_style\":\"bold\",\"bg\":\"none\"}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-02 07:37:47', '2026-06-25 05:55:29'),
(94, 10, 'supporting_media', 11, '{\"image_path\":null,\"image_url\":null,\"image_side\":\"left\",\"marker_style\":\"check\",\"card\":false,\"heading_style\":\"bold\",\"bg\":\"none\"}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-02 07:37:47', '2026-06-25 05:55:29'),
(95, 10, 'dark_intro', 12, '{\"image_path\":null,\"image_url\":null,\"image_side\":\"right\"}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-02 07:37:47', '2026-06-25 05:55:29'),
(96, 10, 'content_style_1', 13, '{\"image_path\":null,\"image_url\":null,\"image_side\":\"left\",\"marker_style\":\"check\",\"card\":false,\"heading_style\":\"italic\",\"bg\":\"none\"}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-02 07:37:47', '2026-06-25 05:55:29'),
(97, 10, 'content_style_2', 14, '{\"image_path\":null,\"image_url\":null,\"image_side\":\"right\",\"marker_style\":\"check\",\"card\":false,\"heading_style\":\"italic\",\"bg\":\"none\"}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-02 07:37:47', '2026-06-25 05:55:29'),
(98, 10, 'split_media', 15, '{\"image_path\":null,\"image_url\":null,\"image_side\":\"right\",\"marker_style\":\"check\",\"heading_style\":\"italic\"}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-02 07:37:47', '2026-06-25 05:55:29'),
(99, 10, 'split_media_left', 16, '{\"image_path\":null,\"image_url\":null,\"image_side\":\"left\",\"marker_style\":\"check\",\"heading_style\":\"italic\"}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-02 07:37:47', '2026-06-25 05:55:29'),
(100, 10, 'content_collage', 17, '{\"images\":[],\"image_side\":\"left\",\"marker_style\":\"check\"}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-02 07:37:47', '2026-06-25 05:55:29'),
(101, 10, 'image', 18, '{\"image_path\":null,\"image_url\":null,\"aspect\":\"16\\/9\",\"width\":\"wide\",\"rounded\":true,\"link_url\":null}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-02 07:37:47', '2026-06-25 05:55:29'),
(102, 10, 'gallery', 19, '{\"layout\":\"grid\",\"columns\":3,\"gap\":\"md\",\"images\":[]}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-02 07:37:47', '2026-06-25 05:55:29'),
(103, 10, 'banner', 20, '{\"variant\":\"info\",\"dismissible\":false,\"icon\":\"Megaphone\"}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-02 07:37:47', '2026-06-25 05:55:29'),
(104, 10, 'cta', 21, '{\"variant\":\"brand\",\"alignment\":\"center\"}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-02 07:37:47', '2026-06-25 05:55:29'),
(105, 10, 'testimonial', 22, '{\"layout\":\"grid\",\"columns\":2}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-02 07:37:47', '2026-06-25 05:55:29'),
(111, 10, 'banner', 23, '{\"variant\":\"info\",\"dismissible\":false,\"icon\":\"Megaphone\"}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-03 05:29:37', '2026-06-25 05:55:29'),
(112, 10, 'page_banner', 0, '{\"image_path\":\"media\\/2026\\/06\\/01KT6M257F7A55A62TQS7EDTDA.webp\",\"image_url\":\"\\/storage\\/media\\/2026\\/06\\/01KT6M257F7A55A62TQS7EDTDA.webp\"}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-03 05:54:26', '2026-06-03 06:01:58'),
(114, 10, 'orbit_banner', 24, '{\"image_path\":\"media\\/2026\\/06\\/01KT6M24F7D80DT5RPT7SVQYKE.webp\",\"image_url\":\"\\/storage\\/media\\/2026\\/06\\/01KT6M24F7D80DT5RPT7SVQYKE.webp\",\"inline_image_path\":null,\"inline_image_url\":null}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-04 04:37:36', '2026-06-25 05:55:29'),
(115, 10, 'pricing', 25, '[]', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-06 00:32:26', '2026-06-25 05:55:29'),
(116, 10, 'about', 26, '{\"image_path\":\"media\\/2026\\/05\\/01KSHVWBKPMJBGS53WTC41GXD6.webp\",\"image_url\":\"\\/storage\\/media\\/2026\\/05\\/01KSHVWBKPMJBGS53WTC41GXD6.webp\"}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-06 00:32:26', '2026-06-25 05:55:29'),
(133, 11, 'heronew', 0, '{\"image_path\":\"media\\/2026\\/05\\/01KSHVWBKPMJBGS53WTC41GXD6.webp\",\"image_url\":\"\\/storage\\/media\\/2026\\/05\\/01KSHVWBKPMJBGS53WTC41GXD6.webp\"}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-06 01:35:31', '2026-06-06 01:35:31'),
(134, 11, 'trust_bar', 1, '{\"theme\":\"dark\",\"show_badge\":true}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-06 01:35:31', '2026-06-06 01:35:31'),
(135, 11, 'marquee', 2, '{\"speed\":\"normal\",\"reverse\":false}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-06 01:35:31', '2026-06-06 01:35:31'),
(136, 11, 'quote_form', 3, '[]', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-06 01:35:31', '2026-06-06 01:35:31'),
(137, 11, 'service_cards', 4, '{\"columns\":4}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-06 01:35:31', '2026-06-06 01:35:31'),
(138, 11, 'how_it_works', 5, '[]', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-06 01:35:31', '2026-06-06 01:35:31'),
(139, 11, 'why_choose_us', 6, '{\"image_path\":null,\"image_url\":null}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-06 01:35:31', '2026-06-06 01:35:31'),
(141, 11, 'comparison', 8, '[]', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-06 01:35:31', '2026-06-06 02:12:51'),
(142, 11, 'company_directory', 9, '{\"companies\":[{\"logo_path\":null,\"logo_url\":null,\"name\":\"Moovato Express Umz\\u00fcge\",\"verified\":true,\"top_pro\":true,\"score\":\"9,9\",\"reviews_count\":312,\"badges\":\"Sofort verf\\u00fcgbar, Antwort innerhalb 1 Stunde\",\"description\":\"Ihr Umzugsunternehmen in Berlin f\\u00fcr stressfreie Privat- und Gewerbeumz\\u00fcge. Festpreisgarantie, voll versichert und ein eingespieltes Team vom ersten Karton bis zum Aufbau.\",\"address\":\"Wei\\u00dfenseer Weg 2, Berlin\",\"founded\":\"Gegr\\u00fcndet 2014\",\"services\":\"Privatumzug, Gewerbeumzug, Fernumzug, Spezialtransport\",\"request_url\":\"#\",\"quote_url\":\"#\"},{\"logo_path\":null,\"logo_url\":null,\"name\":\"B\\u00e4renStark Umz\\u00fcge Berlin\",\"verified\":true,\"top_pro\":true,\"score\":\"9,8\",\"reviews_count\":248,\"badges\":\"Kostenlose Erstberatung, Reagiert schnell\",\"description\":\"Kr\\u00e4ftiges Team f\\u00fcr schwere M\\u00f6bel und enge Altbau-Treppenh\\u00e4user. Wir \\u00fcbernehmen Demontage, Transport und Montage \\u2013 p\\u00fcnktlich und sorgf\\u00e4ltig in ganz Berlin.\",\"address\":\"Sonnenallee 144, Berlin-Neuk\\u00f6lln\",\"founded\":\"Vor 12 Jahren gegr\\u00fcndet\",\"services\":\"Privatumzug, Gewerbeumzug, Spezialtransport\",\"request_url\":\"#\",\"quote_url\":\"#\"},{\"logo_path\":null,\"logo_url\":null,\"name\":\"Hauptstadt M\\u00f6beltransporte\",\"verified\":true,\"top_pro\":false,\"score\":\"9,7\",\"reviews_count\":176,\"badges\":\"Reagiert schnell\",\"description\":\"Spezialist f\\u00fcr B\\u00fcro- und Gewerbeumz\\u00fcge am Wochenende. Damit Sie am Montag ohne Ausfallzeit weiterarbeiten \\u2013 inklusive IT-Ab- und Aufbau.\",\"address\":\"Landsberger Allee 52, Berlin\",\"founded\":\"Vor 9 Jahren gegr\\u00fcndet\",\"services\":\"Gewerbeumzug, Fernumzug, Spezialtransport\",\"request_url\":\"#\",\"quote_url\":\"#\"},{\"logo_path\":null,\"logo_url\":null,\"name\":\"Spree Umzugslogistik\",\"verified\":false,\"top_pro\":false,\"score\":\"9,6\",\"reviews_count\":134,\"badges\":\"Kostenlose Erstberatung\",\"description\":\"Fern- und Privatumz\\u00fcge mit transparenten Festpreisen. Auf Wunsch mit Spezialtransport und besenreiner \\u00dcbergabe der alten Wohnung.\",\"address\":\"M\\u00fcllerstra\\u00dfe 27, Berlin-Wedding\",\"founded\":\"Vor 7 Jahren gegr\\u00fcndet\",\"services\":\"Privatumzug, Fernumzug, Spezialtransport\",\"request_url\":\"#\",\"quote_url\":\"#\"},{\"logo_path\":null,\"logo_url\":null,\"name\":\"Berlin Move Profis\",\"verified\":false,\"top_pro\":false,\"score\":\"9,5\",\"reviews_count\":98,\"badges\":\"Sofort verf\\u00fcgbar\",\"description\":\"Schnelle und faire Umz\\u00fcge f\\u00fcr Studenten und kleine Haushalte. Inklusive Stellung von Umzugskartons und Halteverbotszone.\",\"address\":\"Karl-Marx-Stra\\u00dfe 88, Berlin\",\"founded\":\"Gegr\\u00fcndet 2019\",\"services\":\"Privatumzug, Gewerbeumzug, Fernumzug\",\"request_url\":\"#\",\"quote_url\":\"#\"}]}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-06 01:35:31', '2026-06-06 02:12:51'),
(143, 11, 'partners', 10, '{\"partners\":[{\"path\":null,\"url\":null,\"name\":\"AM\\u00d6 Bundesverband\",\"link\":null},{\"path\":null,\"url\":null,\"name\":\"DEKRA\",\"link\":null},{\"path\":null,\"url\":null,\"name\":\"T\\u00dcV Rheinland\",\"link\":null},{\"path\":null,\"url\":null,\"name\":\"Berlin Partner\",\"link\":null},{\"path\":null,\"url\":null,\"name\":\"Deutsche Umzugslogistik\",\"link\":null}],\"certificates\":[{\"icon\":\"ShieldCheck\",\"title\":\"DEKRA gepr\\u00fcft\"},{\"icon\":\"Award\",\"title\":\"AM\\u00d6 Mitglied\"},{\"icon\":\"Leaf\",\"title\":\"Klimaneutraler Umzug\"},{\"icon\":\"Lock\",\"title\":\"Datenschutz-zertifiziert\"}],\"cards\":[{\"path\":null,\"url\":null,\"title\":\"Pers\\u00f6nliche Beratung\",\"description\":\"Wir planen Ihren Umzug in Berlin gemeinsam \\u2013 mit kostenloser Besichtigung und transparentem Festpreis.\"},{\"path\":null,\"url\":null,\"title\":\"Sorgf\\u00e4ltige Verpackung\",\"description\":\"Profimaterial und geschultes Team sch\\u00fctzen Ihr Hab und Gut vom ersten Karton bis zum Aufbau.\"},{\"path\":null,\"url\":null,\"title\":\"P\\u00fcnktliche Lieferung\",\"description\":\"Termintreue und ein eingespieltes Team sorgen f\\u00fcr einen reibungslosen Umzugstag.\"}]}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-06 01:35:31', '2026-06-06 02:49:14'),
(144, 11, 'promo_cta', 11, '[]', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-06 01:35:31', '2026-06-06 02:49:14'),
(145, 11, 'reviews', 12, '[]', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-06 01:35:31', '2026-06-06 02:49:14'),
(146, 11, 'faq_media', 13, '{\"image_path\":\"media\\/2026\\/06\\/01KT6M21M7B7WQQBNT88AF8HYF.webp\",\"image_url\":\"\\/storage\\/media\\/2026\\/06\\/01KT6M21M7B7WQQBNT88AF8HYF.webp\",\"first_open\":true}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-06 01:35:31', '2026-06-06 02:49:14'),
(147, 11, 'blog', 14, '{\"count\":3,\"columns\":3,\"category\":null}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-06 01:35:31', '2026-06-06 02:49:14'),
(149, 11, 'map', 7, '{\"image_path\":null,\"image_url\":\"\\/images\\/berlin-map.webp\",\"pins\":[{\"x\":41,\"y\":43,\"city\":\"Mitte\",\"label\":\"Hauptsitz · Umzugsservice\",\"flag_path\":null,\"flag_url\":null},{\"x\":30,\"y\":28,\"city\":\"Reinickendorf\",\"label\":\"Umzugsservice verfügbar\",\"flag_path\":null,\"flag_url\":null},{\"x\":50,\"y\":26,\"city\":\"Pankow\",\"label\":\"Umzugsservice verfügbar\",\"flag_path\":null,\"flag_url\":null},{\"x\":16,\"y\":47,\"city\":\"Spandau\",\"label\":\"Umzugsservice verfügbar\",\"flag_path\":null,\"flag_url\":null},{\"x\":28,\"y\":53,\"city\":\"Charlottenburg-Wilmersdorf\",\"label\":\"Umzugsservice verfügbar\",\"flag_path\":null,\"flag_url\":null},{\"x\":60,\"y\":42,\"city\":\"Lichtenberg\",\"label\":\"Umzugsservice verfügbar\",\"flag_path\":null,\"flag_url\":null},{\"x\":69,\"y\":44,\"city\":\"Marzahn-Hellersdorf\",\"label\":\"Umzugsservice verfügbar\",\"flag_path\":null,\"flag_url\":null},{\"x\":49,\"y\":50,\"city\":\"Friedrichshain-Kreuzberg\",\"label\":\"Umzugsservice verfügbar\",\"flag_path\":null,\"flag_url\":null},{\"x\":44,\"y\":67,\"city\":\"Tempelhof-Schöneberg\",\"label\":\"Umzugsservice verfügbar\",\"flag_path\":null,\"flag_url\":null},{\"x\":54,\"y\":66,\"city\":\"Neukölln\",\"label\":\"Umzugsservice verfügbar\",\"flag_path\":null,\"flag_url\":null},{\"x\":25,\"y\":70,\"city\":\"Steglitz-Zehlendorf\",\"label\":\"Umzugsservice verfügbar\",\"flag_path\":null,\"flag_url\":null},{\"x\":75,\"y\":68,\"city\":\"Treptow-Köpenick\",\"label\":\"Umzugsservice verfügbar\",\"flag_path\":null,\"flag_url\":null}]}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-06 01:56:58', '2026-06-06 02:22:51'),
(150, 12, 'heronew', 0, '{\"image_path\":\"media\\/2026\\/05\\/01KSHVWBKPMJBGS53WTC41GXD6.webp\",\"image_url\":\"\\/storage\\/media\\/2026\\/05\\/01KSHVWBKPMJBGS53WTC41GXD6.webp\"}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-24 02:12:44', '2026-06-24 02:12:44'),
(151, 12, 'trust_bar', 1, '{\"theme\":\"dark\",\"show_badge\":true}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-24 02:12:44', '2026-06-24 02:12:44'),
(152, 12, 'marquee', 2, '{\"speed\":\"normal\",\"reverse\":false}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-24 02:12:44', '2026-06-24 02:12:44'),
(153, 12, 'quote_form', 3, '[]', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-24 02:12:44', '2026-06-24 02:12:44'),
(154, 12, 'service_cards', 4, '{\"columns\":4}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-24 02:12:44', '2026-06-24 02:12:44'),
(155, 12, 'how_it_works', 5, '[]', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-24 02:12:44', '2026-06-24 02:12:44'),
(156, 12, 'why_choose_us', 6, '{\"image_path\":null,\"image_url\":null}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-24 02:12:44', '2026-06-24 02:12:44'),
(157, 12, 'map', 7, '{\"image_path\":null,\"image_url\":\"\\/images\\/berlin-map.webp\",\"pins\":[{\"x\":41,\"y\":43,\"city\":\"Mitte\",\"label\":\"Hauptsitz \\u00b7 Umzugsservice\",\"flag_path\":null,\"flag_url\":null},{\"x\":30,\"y\":28,\"city\":\"Reinickendorf\",\"label\":\"Umzugsservice verf\\u00fcgbar\",\"flag_path\":null,\"flag_url\":null},{\"x\":50,\"y\":26,\"city\":\"Pankow\",\"label\":\"Umzugsservice verf\\u00fcgbar\",\"flag_path\":null,\"flag_url\":null},{\"x\":16,\"y\":47,\"city\":\"Spandau\",\"label\":\"Umzugsservice verf\\u00fcgbar\",\"flag_path\":null,\"flag_url\":null},{\"x\":28,\"y\":53,\"city\":\"Charlottenburg-Wilmersdorf\",\"label\":\"Umzugsservice verf\\u00fcgbar\",\"flag_path\":null,\"flag_url\":null},{\"x\":60,\"y\":42,\"city\":\"Lichtenberg\",\"label\":\"Umzugsservice verf\\u00fcgbar\",\"flag_path\":null,\"flag_url\":null},{\"x\":69,\"y\":44,\"city\":\"Marzahn-Hellersdorf\",\"label\":\"Umzugsservice verf\\u00fcgbar\",\"flag_path\":null,\"flag_url\":null},{\"x\":49,\"y\":50,\"city\":\"Friedrichshain-Kreuzberg\",\"label\":\"Umzugsservice verf\\u00fcgbar\",\"flag_path\":null,\"flag_url\":null},{\"x\":44,\"y\":67,\"city\":\"Tempelhof-Sch\\u00f6neberg\",\"label\":\"Umzugsservice verf\\u00fcgbar\",\"flag_path\":null,\"flag_url\":null},{\"x\":54,\"y\":66,\"city\":\"Neuk\\u00f6lln\",\"label\":\"Umzugsservice verf\\u00fcgbar\",\"flag_path\":null,\"flag_url\":null},{\"x\":25,\"y\":70,\"city\":\"Steglitz-Zehlendorf\",\"label\":\"Umzugsservice verf\\u00fcgbar\",\"flag_path\":null,\"flag_url\":null},{\"x\":75,\"y\":68,\"city\":\"Treptow-K\\u00f6penick\",\"label\":\"Umzugsservice verf\\u00fcgbar\",\"flag_path\":null,\"flag_url\":null}]}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-24 02:12:44', '2026-06-24 02:12:44'),
(158, 12, 'comparison', 8, '[]', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-24 02:12:44', '2026-06-24 02:12:44'),
(159, 12, 'company_directory', 9, '{\"companies\":[{\"logo_path\":null,\"logo_url\":null,\"name\":\"Moovato Express Umz\\u00fcge\",\"verified\":true,\"top_pro\":true,\"score\":\"9,9\",\"reviews_count\":312,\"badges\":\"Sofort verf\\u00fcgbar, Antwort innerhalb 1 Stunde\",\"description\":\"Ihr Umzugsunternehmen in Berlin f\\u00fcr stressfreie Privat- und Gewerbeumz\\u00fcge. Festpreisgarantie, voll versichert und ein eingespieltes Team vom ersten Karton bis zum Aufbau.\",\"address\":\"Wei\\u00dfenseer Weg 2, Berlin\",\"founded\":\"Gegr\\u00fcndet 2014\",\"services\":\"Privatumzug, Gewerbeumzug, Fernumzug, Spezialtransport\",\"request_url\":\"#\",\"quote_url\":\"#\"},{\"logo_path\":null,\"logo_url\":null,\"name\":\"B\\u00e4renStark Umz\\u00fcge Berlin\",\"verified\":true,\"top_pro\":true,\"score\":\"9,8\",\"reviews_count\":248,\"badges\":\"Kostenlose Erstberatung, Reagiert schnell\",\"description\":\"Kr\\u00e4ftiges Team f\\u00fcr schwere M\\u00f6bel und enge Altbau-Treppenh\\u00e4user. Wir \\u00fcbernehmen Demontage, Transport und Montage \\u2013 p\\u00fcnktlich und sorgf\\u00e4ltig in ganz Berlin.\",\"address\":\"Sonnenallee 144, Berlin-Neuk\\u00f6lln\",\"founded\":\"Vor 12 Jahren gegr\\u00fcndet\",\"services\":\"Privatumzug, Gewerbeumzug, Spezialtransport\",\"request_url\":\"#\",\"quote_url\":\"#\"},{\"logo_path\":null,\"logo_url\":null,\"name\":\"Hauptstadt M\\u00f6beltransporte\",\"verified\":true,\"top_pro\":false,\"score\":\"9,7\",\"reviews_count\":176,\"badges\":\"Reagiert schnell\",\"description\":\"Spezialist f\\u00fcr B\\u00fcro- und Gewerbeumz\\u00fcge am Wochenende. Damit Sie am Montag ohne Ausfallzeit weiterarbeiten \\u2013 inklusive IT-Ab- und Aufbau.\",\"address\":\"Landsberger Allee 52, Berlin\",\"founded\":\"Vor 9 Jahren gegr\\u00fcndet\",\"services\":\"Gewerbeumzug, Fernumzug, Spezialtransport\",\"request_url\":\"#\",\"quote_url\":\"#\"},{\"logo_path\":null,\"logo_url\":null,\"name\":\"Spree Umzugslogistik\",\"verified\":false,\"top_pro\":false,\"score\":\"9,6\",\"reviews_count\":134,\"badges\":\"Kostenlose Erstberatung\",\"description\":\"Fern- und Privatumz\\u00fcge mit transparenten Festpreisen. Auf Wunsch mit Spezialtransport und besenreiner \\u00dcbergabe der alten Wohnung.\",\"address\":\"M\\u00fcllerstra\\u00dfe 27, Berlin-Wedding\",\"founded\":\"Vor 7 Jahren gegr\\u00fcndet\",\"services\":\"Privatumzug, Fernumzug, Spezialtransport\",\"request_url\":\"#\",\"quote_url\":\"#\"},{\"logo_path\":null,\"logo_url\":null,\"name\":\"Berlin Move Profis\",\"verified\":false,\"top_pro\":false,\"score\":\"9,5\",\"reviews_count\":98,\"badges\":\"Sofort verf\\u00fcgbar\",\"description\":\"Schnelle und faire Umz\\u00fcge f\\u00fcr Studenten und kleine Haushalte. Inklusive Stellung von Umzugskartons und Halteverbotszone.\",\"address\":\"Karl-Marx-Stra\\u00dfe 88, Berlin\",\"founded\":\"Gegr\\u00fcndet 2019\",\"services\":\"Privatumzug, Gewerbeumzug, Fernumzug\",\"request_url\":\"#\",\"quote_url\":\"#\"}]}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-24 02:12:44', '2026-06-24 02:12:44'),
(160, 12, 'partners', 10, '{\"partners\":[{\"path\":null,\"url\":null,\"name\":\"AM\\u00d6 Bundesverband\",\"link\":null},{\"path\":null,\"url\":null,\"name\":\"DEKRA\",\"link\":null},{\"path\":null,\"url\":null,\"name\":\"T\\u00dcV Rheinland\",\"link\":null},{\"path\":null,\"url\":null,\"name\":\"Berlin Partner\",\"link\":null},{\"path\":null,\"url\":null,\"name\":\"Deutsche Umzugslogistik\",\"link\":null}],\"certificates\":[{\"icon\":\"ShieldCheck\",\"title\":\"DEKRA gepr\\u00fcft\"},{\"icon\":\"Award\",\"title\":\"AM\\u00d6 Mitglied\"},{\"icon\":\"Leaf\",\"title\":\"Klimaneutraler Umzug\"},{\"icon\":\"Lock\",\"title\":\"Datenschutz-zertifiziert\"}],\"cards\":[{\"path\":null,\"url\":null,\"title\":\"Pers\\u00f6nliche Beratung\",\"description\":\"Wir planen Ihren Umzug in Berlin gemeinsam \\u2013 mit kostenloser Besichtigung und transparentem Festpreis.\"},{\"path\":null,\"url\":null,\"title\":\"Sorgf\\u00e4ltige Verpackung\",\"description\":\"Profimaterial und geschultes Team sch\\u00fctzen Ihr Hab und Gut vom ersten Karton bis zum Aufbau.\"},{\"path\":null,\"url\":null,\"title\":\"P\\u00fcnktliche Lieferung\",\"description\":\"Termintreue und ein eingespieltes Team sorgen f\\u00fcr einen reibungslosen Umzugstag.\"}]}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-24 02:12:44', '2026-06-24 02:12:44'),
(161, 12, 'promo_cta', 11, '[]', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-24 02:12:44', '2026-06-24 02:12:44'),
(162, 12, 'reviews', 12, '[]', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-24 02:12:44', '2026-06-24 02:12:44'),
(163, 12, 'faq_media', 13, '{\"image_path\":\"media\\/2026\\/06\\/01KT6M21M7B7WQQBNT88AF8HYF.webp\",\"image_url\":\"\\/storage\\/media\\/2026\\/06\\/01KT6M21M7B7WQQBNT88AF8HYF.webp\",\"first_open\":true}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-24 02:12:44', '2026-06-24 02:12:44'),
(164, 12, 'blog', 14, '{\"count\":3,\"columns\":3,\"category\":null}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-24 02:12:44', '2026-06-24 02:12:44'),
(165, 10, 'heronew', 27, '{\"image_path\":\"media\\/2026\\/05\\/01KSHVWBKPMJBGS53WTC41GXD6.webp\",\"image_url\":\"\\/storage\\/media\\/2026\\/05\\/01KSHVWBKPMJBGS53WTC41GXD6.webp\"}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-25 02:02:19', '2026-06-25 05:55:29'),
(166, 10, 'trust_bar', 28, '{\"theme\":\"dark\",\"show_badge\":true}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-25 02:02:19', '2026-06-25 05:55:29'),
(168, 10, 'heronew', 29, '{\"image_path\":\"media\\/2026\\/05\\/01KSHVWBKPMJBGS53WTC41GXD6.webp\",\"image_url\":\"\\/storage\\/media\\/2026\\/05\\/01KSHVWBKPMJBGS53WTC41GXD6.webp\"}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-25 06:29:01', '2026-06-25 06:29:01'),
(169, 11, 'page_banner', 15, '{\"image_path\":\"media\\/2026\\/06\\/01KT6M257F7A55A62TQS7EDTDA.webp\",\"image_url\":\"\\/storage\\/media\\/2026\\/06\\/01KT6M257F7A55A62TQS7EDTDA.webp\"}', '{\"desktop\":true,\"tablet\":true,\"mobile\":true}', NULL, 1, '2026-06-25 06:29:40', '2026-06-25 06:29:40');

-- --------------------------------------------------------

--
-- Table structure for table `page_widget_translation`
--

CREATE TABLE `page_widget_translation` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `page_widget_id` bigint(20) UNSIGNED NOT NULL,
  `lang` varchar(10) NOT NULL,
  `data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`data`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `page_widget_translation`
--

INSERT INTO `page_widget_translation` (`id`, `page_widget_id`, `lang`, `data`, `created_at`, `updated_at`) VALUES
(33, 17, 'de', '{\"badge\":\"Moovato Umzugsservice \\u00b7 Berlin\",\"title_lead\":\"Dein modernes & effizientes\",\"title_highlight\":\"UMZUGS\",\"title_tail\":\"Unternehmen in Berlin\",\"image_alt\":\"Moovato Mover\",\"features\":[\"Festpreisgarantie\",\"Versichert & gepr\\u00fcft\",\"P\\u00fcnktlich & zuverl\\u00e4ssig\",\"Erfahrene Umzugsprofis\"],\"primary_label\":\"Angebot anfordern\",\"primary_url\":\"#angebot\",\"secondary_label\":null,\"secondary_url\":null,\"pills\":[{\"icon\":\"Home\",\"label\":\"Privatumzug\"},{\"icon\":\"Briefcase\",\"label\":\"B\\u00fcroumzug\"},{\"icon\":\"Wrench\",\"label\":\"M\\u00f6belmontage\"},{\"icon\":\"Warehouse\",\"label\":\"Einlagerung\"}],\"avatars\":[\"M\",\"T\",\"A\"],\"trust_title\":\"4,9 \\u2605 \\u00b7 1.200+ Umz\\u00fcge\",\"trust_subtitle\":\"in Berlin durchgef\\u00fchrt\"}', '2026-05-26 04:19:46', '2026-05-26 05:55:23'),
(34, 17, 'en', '{\"badge\":\"Moovato Umzugsservice \\u00b7 Berlin\",\"title_lead\":\"Dein modernes & effizientes\",\"title_highlight\":\"UMZUGS\",\"title_tail\":\"Unternehmen in Berlin\",\"image_alt\":\"Moovato Mover\",\"features\":[\"Festpreisgarantie\",\"Versichert & gepr\\u00fcft\",\"P\\u00fcnktlich & zuverl\\u00e4ssig\",\"Erfahrene Umzugsprofis\"],\"primary_label\":\"Angebot in 60 Sek. anfordern\",\"primary_url\":\"#angebot\",\"secondary_label\":\"Unsere Leistungen\",\"secondary_url\":\"#leistungen\",\"pills\":[{\"icon\":\"Home\",\"label\":\"Privatumzug\"},{\"icon\":\"Briefcase\",\"label\":\"B\\u00fcroumzug\"},{\"icon\":\"Wrench\",\"label\":\"M\\u00f6belmontage\"},{\"icon\":\"Warehouse\",\"label\":\"Einlagerung\"}],\"avatars\":[\"M\",\"T\",\"A\"],\"trust_title\":\"4,9 \\u2605 \\u00b7 1.200+ Umz\\u00fcge\",\"trust_subtitle\":\"in Berlin durchgef\\u00fchrt\"}', '2026-05-26 04:19:46', '2026-05-26 04:19:46'),
(57, 29, 'de', '{\"items\":[\"Mitte\",\"Kreuzberg\",\"Charlottenburg\",\"Prenzlauer Berg\",\"Neuk\\u00f6lln\",\"Friedrichshain\",\"Sch\\u00f6neberg\",\"Spandau\",\"Steglitz\",\"Pankow\",\"Privatumzug\",\"Gewerbeumzug\",\"Fernumzug\",\"Spezialtransport\"]}', '2026-05-27 02:01:32', '2026-05-27 02:01:32'),
(58, 29, 'en', '{\"items\":[\"Mitte\",\"Kreuzberg\",\"Charlottenburg\",\"Prenzlauer Berg\",\"Neuk\\u00f6lln\",\"Friedrichshain\",\"Sch\\u00f6neberg\",\"Spandau\",\"Steglitz\",\"Pankow\",\"Privatumzug\",\"Gewerbeumzug\",\"Fernumzug\",\"Spezialtransport\"]}', '2026-05-27 02:01:32', '2026-05-27 02:01:32'),
(59, 30, 'de', '{\"eyebrow\":\"Umzugsformular\",\"heading\":\"Kostenloses Angebot in 60 Sekunden\",\"lead\":\"Ein paar Angaben gen\\u00fcgen. Wir berechnen Ihren Festpreis und melden uns innerhalb von 24 Stunden.\",\"benefits\":[\"Kostenlos & unverbindlich\",\"Festpreisgarantie ohne versteckte Kosten\",\"Antwort innerhalb von 24 Stunden\",\"Versicherte Transporte in ganz Berlin\"],\"form_title\":\"Jetzt Festpreis anfordern\",\"form_subtitle\":\"Schnell, kostenlos und unverbindlich.\",\"success_title\":\"Vielen Dank!\",\"success_text\":\"Ihre Anfrage ist bei uns eingegangen. Wir melden uns innerhalb von 24 Stunden mit Ihrem kostenlosen Festpreis-Angebot.\"}', '2026-05-27 02:01:32', '2026-05-27 02:01:32'),
(60, 30, 'en', '{\"eyebrow\":\"Umzugsformular\",\"heading\":\"Kostenloses Angebot in 60 Sekunden\",\"lead\":\"Ein paar Angaben gen\\u00fcgen. Wir berechnen Ihren Festpreis und melden uns innerhalb von 24 Stunden.\",\"benefits\":[\"Kostenlos & unverbindlich\",\"Festpreisgarantie ohne versteckte Kosten\",\"Antwort innerhalb von 24 Stunden\",\"Versicherte Transporte in ganz Berlin\"],\"form_title\":\"Jetzt Festpreis anfordern\",\"form_subtitle\":\"Schnell, kostenlos und unverbindlich.\",\"success_title\":\"Vielen Dank!\",\"success_text\":\"Ihre Anfrage ist bei uns eingegangen. Wir melden uns innerhalb von 24 Stunden mit Ihrem kostenlosen Festpreis-Angebot.\"}', '2026-05-27 02:01:32', '2026-05-27 02:01:32'),
(61, 31, 'de', '{\"eyebrow\":\"Unsere Leistungen\",\"heading\":\"Vier Services – ein Ansprechpartner für Ihren Umzug\",\"items\":[{\"icon\":\"Home\",\"title\":\"Privat\",\"description\":\"Ihr Wohnungs- oder Hausumzug in Berlin: sorgfältig geplant, sicher verpackt und zum Festpreis durchgeführt.\"},{\"icon\":\"Building2\",\"title\":\"Gewerbe\",\"description\":\"Büro- und Firmenumzüge ohne lange Ausfallzeiten – auf Wunsch am Wochenende, damit Ihr Betrieb weiterläuft.\"},{\"icon\":\"Route\",\"title\":\"Fernumzug\",\"description\":\"Von Berlin in jede Stadt Deutschlands oder Europas – mit fester Route, festem Termin und festem Preis.\"},{\"icon\":\"PackageOpen\",\"title\":\"Spezialtransport\",\"description\":\"Klavier, Tresor oder Antiquitäten? Unser geschultes Team bringt auch das Empfindlichste sicher ans Ziel.\"}]}', '2026-05-27 02:01:32', '2026-06-06 01:25:51'),
(62, 31, 'en', '{\"eyebrow\":\"Unsere Leistungen\",\"heading\":\"Vier Services – ein Ansprechpartner für Ihren Umzug\",\"items\":[{\"icon\":\"Home\",\"title\":\"Privat\",\"description\":\"Ihr Wohnungs- oder Hausumzug in Berlin: sorgfältig geplant, sicher verpackt und zum Festpreis durchgeführt.\"},{\"icon\":\"Building2\",\"title\":\"Gewerbe\",\"description\":\"Büro- und Firmenumzüge ohne lange Ausfallzeiten – auf Wunsch am Wochenende, damit Ihr Betrieb weiterläuft.\"},{\"icon\":\"Route\",\"title\":\"Fernumzug\",\"description\":\"Von Berlin in jede Stadt Deutschlands oder Europas – mit fester Route, festem Termin und festem Preis.\"},{\"icon\":\"PackageOpen\",\"title\":\"Spezialtransport\",\"description\":\"Klavier, Tresor oder Antiquitäten? Unser geschultes Team bringt auch das Empfindlichste sicher ans Ziel.\"}]}', '2026-05-27 02:01:32', '2026-06-06 01:25:51'),
(65, 33, 'de', '{\"stats\":[{\"value\":\"1.200+\",\"line1\":\"Umz\\u00fcge in Berlin\",\"line2\":\"erfolgreich durchgef\\u00fchrt\"},{\"value\":\"4,9 \\u2605\",\"line1\":\"Google Bewertung\",\"line2\":\"von zufriedenen Kunden\"},{\"value\":\"100%\",\"line1\":\"Festpreisgarantie\",\"line2\":\"ohne versteckte Kosten\"}],\"badge_text\":\"MOOVATO \\u00b7 UMZUG \\u00b7 BERLIN \\u00b7\",\"badge_icon\":\"ArrowUpRight\"}', '2026-05-27 05:06:11', '2026-05-27 05:06:11'),
(66, 33, 'en', '{\"stats\":[{\"value\":\"1.200+\",\"line1\":\"Umz\\u00fcge in Berlin\",\"line2\":\"erfolgreich durchgef\\u00fchrt\"},{\"value\":\"4,9 \\u2605\",\"line1\":\"Google Bewertung\",\"line2\":\"von zufriedenen Kunden\"},{\"value\":\"100%\",\"line1\":\"Festpreisgarantie\",\"line2\":\"ohne versteckte Kosten\"}],\"badge_text\":\"MOOVATO \\u00b7 UMZUG \\u00b7 BERLIN \\u00b7\",\"badge_icon\":\"ArrowUpRight\"}', '2026-05-27 05:06:11', '2026-05-27 05:06:11'),
(67, 34, 'de', '{\"eyebrow\":\"In 4 Schritten\",\"heading\":\"So einfach l\\u00e4uft Ihr Umzug\",\"steps\":[{\"icon\":\"ClipboardList\",\"title\":\"Formular ausf\\u00fcllen\",\"description\":\"Teilen Sie uns in 60 Sekunden die wichtigsten Eckdaten zu Ihrem Umzug mit.\"},{\"icon\":\"Tag\",\"title\":\"Angebot erhalten\",\"description\":\"Sie bekommen innerhalb von 24 Stunden Ihren transparenten Festpreis.\"},{\"icon\":\"CalendarCheck\",\"title\":\"Termin buchen\",\"description\":\"W\\u00e4hlen Sie Ihren Wunschtermin \\u2013 den Rest \\u00fcbernehmen wir f\\u00fcr Sie.\"},{\"icon\":\"Truck\",\"title\":\"Umzug genie\\u00dfen\",\"description\":\"Unser Team packt, transportiert und baut auf. Sie lehnen sich entspannt zur\\u00fcck.\"}],\"cta_title\":\"Bereit f\\u00fcr Ihren stressfreien Umzug?\",\"cta_label\":\"Jetzt Angebot anfordern\",\"cta_url\":\"#angebot\"}', '2026-05-27 05:29:54', '2026-05-27 05:29:54'),
(68, 34, 'en', '{\"eyebrow\":\"In 4 Schritten\",\"heading\":\"So einfach l\\u00e4uft Ihr Umzug\",\"steps\":[{\"icon\":\"ClipboardList\",\"title\":\"Formular ausf\\u00fcllen\",\"description\":\"Teilen Sie uns in 60 Sekunden die wichtigsten Eckdaten zu Ihrem Umzug mit.\"},{\"icon\":\"Tag\",\"title\":\"Angebot erhalten\",\"description\":\"Sie bekommen innerhalb von 24 Stunden Ihren transparenten Festpreis.\"},{\"icon\":\"CalendarCheck\",\"title\":\"Termin buchen\",\"description\":\"W\\u00e4hlen Sie Ihren Wunschtermin \\u2013 den Rest \\u00fcbernehmen wir f\\u00fcr Sie.\"},{\"icon\":\"Truck\",\"title\":\"Umzug genie\\u00dfen\",\"description\":\"Unser Team packt, transportiert und baut auf. Sie lehnen sich entspannt zur\\u00fcck.\"}],\"cta_title\":\"Bereit f\\u00fcr Ihren stressfreien Umzug?\",\"cta_label\":\"Jetzt Angebot anfordern\",\"cta_url\":\"#angebot\"}', '2026-05-27 05:29:54', '2026-05-27 05:29:54'),
(71, 36, 'de', '{\"heading\":\"Erfolgsgeschichten: Was unsere Kunden sagen\",\"badge\":\"Moovato ist mit 4,9 \\/ 5 aus \\u00fcber 1.200 Google-Bewertungen ausgezeichnet\",\"rating_value\":\"4,9\",\"rating_label\":\"Sternebewertung auf Google\",\"rating_sub\":\"1.200+ erfolgreiche Umz\\u00fcge in Berlin & Umgebung\",\"cta_label\":\"Jetzt bewerten\",\"cta_url\":\"#\",\"testimonials\":[{\"quote\":\"Der Umzug lief absolut reibungslos \\u2013 p\\u00fcnktlich, freundlich und sorgf\\u00e4ltig. Nichts ist zu Bruch gegangen.\",\"author\":\"Sarah M.\",\"role\":\"Privatumzug \\u00b7 Berlin-Mitte\",\"avatar_url\":null,\"rating\":5},{\"quote\":\"Unser B\\u00fcroumzug am Wochenende war perfekt organisiert. Am Montag konnten wir direkt weiterarbeiten.\",\"author\":\"Daniel K.\",\"role\":\"Gewerbeumzug \\u00b7 Berlin-Kreuzberg\",\"avatar_url\":null,\"rating\":5},{\"quote\":\"Faires Festpreis-Angebot und ein eingespieltes Team. Vom Erstkontakt bis zum Aufbau alles top. Klare Empfehlung!\",\"author\":\"Mehmet Y.\",\"role\":\"Fernumzug \\u00b7 Berlin \\u2192 M\\u00fcnchen\",\"avatar_url\":null,\"rating\":5}]}', '2026-05-27 06:32:17', '2026-05-27 06:32:17'),
(72, 36, 'en', '{\"heading\":\"Erfolgsgeschichten: Was unsere Kunden sagen\",\"badge\":\"Moovato ist mit 4,9 \\/ 5 aus \\u00fcber 1.200 Google-Bewertungen ausgezeichnet\",\"rating_value\":\"4,9\",\"rating_label\":\"Sternebewertung auf Google\",\"rating_sub\":\"1.200+ erfolgreiche Umz\\u00fcge in Berlin & Umgebung\",\"cta_label\":\"Jetzt bewerten\",\"cta_url\":\"#\",\"testimonials\":[{\"quote\":\"Der Umzug lief absolut reibungslos \\u2013 p\\u00fcnktlich, freundlich und sorgf\\u00e4ltig. Nichts ist zu Bruch gegangen.\",\"author\":\"Sarah M.\",\"role\":\"Privatumzug \\u00b7 Berlin-Mitte\",\"avatar_url\":null,\"rating\":5},{\"quote\":\"Unser B\\u00fcroumzug am Wochenende war perfekt organisiert. Am Montag konnten wir direkt weiterarbeiten.\",\"author\":\"Daniel K.\",\"role\":\"Gewerbeumzug \\u00b7 Berlin-Kreuzberg\",\"avatar_url\":null,\"rating\":5},{\"quote\":\"Faires Festpreis-Angebot und ein eingespieltes Team. Vom Erstkontakt bis zum Aufbau alles top. Klare Empfehlung!\",\"author\":\"Mehmet Y.\",\"role\":\"Fernumzug \\u00b7 Berlin \\u2192 M\\u00fcnchen\",\"avatar_url\":null,\"rating\":5}]}', '2026-05-27 06:32:17', '2026-05-27 06:32:17'),
(73, 37, 'de', '{\"eyebrow\":\"Warum Moovato\",\"heading\":\"Darum vertraut Berlin auf Moovato\",\"subheading\":\"Tausende zufriedene Kundinnen und Kunden setzen bei ihrem Umzug auf unseren Service \\u2013 aus gutem Grund.\",\"image_alt\":\"Moovato Umzugsteam bei der Arbeit in Berlin\",\"cards\":[{\"icon\":\"ShieldCheck\",\"title\":\"Festpreisgarantie\",\"description\":\"Transparente Festpreise ohne versteckte Kosten \\u2013 Sie wissen vorab genau, was Ihr Umzug in Berlin kostet.\"},{\"icon\":\"BadgeCheck\",\"title\":\"Versichert & gepr\\u00fcft\",\"description\":\"Ihr Hab und Gut ist bei uns umfassend versichert. Geschultes Personal und gepr\\u00fcfte Ausr\\u00fcstung sorgen f\\u00fcr Sicherheit.\"},{\"icon\":\"Users\",\"title\":\"Erfahrenes Team\",\"description\":\"Unsere Umzugsprofis bringen jahrelange Erfahrung mit und behandeln Ihr Inventar mit gr\\u00f6\\u00dfter Sorgfalt.\"},{\"icon\":\"Clock\",\"title\":\"P\\u00fcnktlich & zuverl\\u00e4ssig\",\"description\":\"Wir halten Termine ein und arbeiten effizient \\u2013 damit Ihr Umzugstag in Berlin reibungslos verl\\u00e4uft.\"},{\"icon\":\"Sparkles\",\"title\":\"Rundum-sorglos-Service\",\"description\":\"Von der Planung \\u00fcber das Verpacken bis zur M\\u00f6belmontage \\u2013 Ihren kompletten Umzug erhalten Sie aus einer Hand.\"}]}', '2026-05-27 07:07:00', '2026-05-27 07:07:00'),
(74, 37, 'en', '{\"eyebrow\":\"Warum Moovato\",\"heading\":\"Darum vertraut Berlin auf Moovato\",\"subheading\":\"Tausende zufriedene Kundinnen und Kunden setzen bei ihrem Umzug auf unseren Service \\u2013 aus gutem Grund.\",\"image_alt\":\"Moovato Umzugsteam bei der Arbeit in Berlin\",\"cards\":[{\"icon\":\"ShieldCheck\",\"title\":\"Festpreisgarantie\",\"description\":\"Transparente Festpreise ohne versteckte Kosten \\u2013 Sie wissen vorab genau, was Ihr Umzug in Berlin kostet.\"},{\"icon\":\"BadgeCheck\",\"title\":\"Versichert & gepr\\u00fcft\",\"description\":\"Ihr Hab und Gut ist bei uns umfassend versichert. Geschultes Personal und gepr\\u00fcfte Ausr\\u00fcstung sorgen f\\u00fcr Sicherheit.\"},{\"icon\":\"Users\",\"title\":\"Erfahrenes Team\",\"description\":\"Unsere Umzugsprofis bringen jahrelange Erfahrung mit und behandeln Ihr Inventar mit gr\\u00f6\\u00dfter Sorgfalt.\"},{\"icon\":\"Clock\",\"title\":\"P\\u00fcnktlich & zuverl\\u00e4ssig\",\"description\":\"Wir halten Termine ein und arbeiten effizient \\u2013 damit Ihr Umzugstag in Berlin reibungslos verl\\u00e4uft.\"},{\"icon\":\"Sparkles\",\"title\":\"Rundum-sorglos-Service\",\"description\":\"Von der Planung \\u00fcber das Verpacken bis zur M\\u00f6belmontage \\u2013 Ihren kompletten Umzug erhalten Sie aus einer Hand.\"}]}', '2026-05-27 07:07:00', '2026-05-27 07:07:00'),
(75, 38, 'de', '{\"eyebrow\":\"Vertrauen & Qualit\\u00e4t\",\"heading\":\"Unsere Partner & Zertifikate\",\"subheading\":\"Moovato arbeitet mit etablierten Partnern zusammen und erf\\u00fcllt h\\u00f6chste Qualit\\u00e4tsstandards f\\u00fcr Ihren Umzug in Berlin.\",\"partners_title\":\"Starke Partner an unserer Seite\",\"certificates_title\":\"Gepr\\u00fcft & zertifiziert\"}', '2026-05-27 07:07:00', '2026-05-27 07:07:00'),
(76, 38, 'en', '{\"eyebrow\":\"Vertrauen & Qualit\\u00e4t\",\"heading\":\"Unsere Partner & Zertifikate\",\"subheading\":\"Moovato arbeitet mit etablierten Partnern zusammen und erf\\u00fcllt h\\u00f6chste Qualit\\u00e4tsstandards f\\u00fcr Ihren Umzug in Berlin.\",\"partners_title\":\"Starke Partner an unserer Seite\",\"certificates_title\":\"Gepr\\u00fcft & zertifiziert\"}', '2026-05-27 07:07:00', '2026-05-27 07:07:00'),
(79, 40, 'de', '{\"eyebrow\":\"News & Blog\",\"heading\":\"Aktuelles & Tipps rund um Ihren Umzug\",\"subheading\":null,\"read_more_label\":\"Mehr lesen\",\"cta_label\":\"Alle Beitr\\u00e4ge ansehen\",\"cta_url\":\"\\/blog\"}', '2026-05-27 07:23:18', '2026-05-27 07:23:18'),
(80, 40, 'en', '{\"eyebrow\":\"News & Blog\",\"heading\":\"Aktuelles & Tipps rund um Ihren Umzug\",\"subheading\":null,\"read_more_label\":\"Mehr lesen\",\"cta_label\":\"Alle Beitr\\u00e4ge ansehen\",\"cta_url\":\"\\/blog\"}', '2026-05-27 07:23:18', '2026-05-27 07:23:18'),
(81, 41, 'de', '{\"eyebrow\":\"Einsatzgebiete\",\"heading\":\"Moovato bringt Sie \\u00fcberall hin\",\"subheading\":\"Von Berlin aus f\\u00fcr Sie unterwegs \\u2013 in allen Bezirken, im Umland und deutschlandweit per Fernumzug.\"}', '2026-05-27 07:25:45', '2026-05-27 07:25:45'),
(82, 41, 'en', '{\"eyebrow\":\"Einsatzgebiete\",\"heading\":\"Moovato bringt Sie \\u00fcberall hin\",\"subheading\":\"Von Berlin aus f\\u00fcr Sie unterwegs \\u2013 in allen Bezirken, im Umland und deutschlandweit per Fernumzug.\"}', '2026-05-27 07:25:45', '2026-05-27 07:25:45'),
(83, 42, 'de', '{\"vertical_label\":\"Umzugsservice Berlin\",\"eyebrow\":\"Check FAQ\",\"heading_lead\":\"H\\u00e4ufig gestellte\",\"heading_highlight\":\"Fragen\",\"heading_tail\":\"rund um Ihren Umzug.\",\"items\":[{\"question\":\"Wie schnell erhalte ich ein Angebot?\",\"answer\":\"Nach Ihrer Anfrage erhalten Sie innerhalb von 24 Stunden ein kostenloses und unverbindliches Festpreis-Angebot von unserem Berliner Team.\"},{\"question\":\"Sind meine M\\u00f6bel w\\u00e4hrend des Umzugs versichert?\",\"answer\":\"Ja, alle Transporte sind versichert. Auf Wunsch bieten wir zus\\u00e4tzlichen Schutz f\\u00fcr besonders wertvolle Gegenst\\u00e4nde an.\"},{\"question\":\"\\u00dcbernehmt ihr auch den Auf- und Abbau der M\\u00f6bel?\",\"answer\":\"Selbstverst\\u00e4ndlich. Unsere Umzugsprofis demontieren und montieren Ihre M\\u00f6bel fachgerecht \\u2013 inklusive K\\u00fcchen und Einbauschr\\u00e4nke.\"},{\"question\":\"In welchen Gebieten ist Moovato t\\u00e4tig?\",\"answer\":\"Wir sind in ganz Berlin und Umgebung f\\u00fcr Sie da \\u2013 und \\u00fcbernehmen auf Anfrage auch deutschlandweite Fernumz\\u00fcge.\"}]}', '2026-05-27 07:43:04', '2026-05-27 07:43:04'),
(84, 42, 'en', '{\"vertical_label\":\"Umzugsservice Berlin\",\"eyebrow\":\"Check FAQ\",\"heading_lead\":\"H\\u00e4ufig gestellte\",\"heading_highlight\":\"Fragen\",\"heading_tail\":\"rund um Ihren Umzug.\",\"items\":[{\"question\":\"Wie schnell erhalte ich ein Angebot?\",\"answer\":\"Nach Ihrer Anfrage erhalten Sie innerhalb von 24 Stunden ein kostenloses und unverbindliches Festpreis-Angebot von unserem Berliner Team.\"},{\"question\":\"Sind meine M\\u00f6bel w\\u00e4hrend des Umzugs versichert?\",\"answer\":\"Ja, alle Transporte sind versichert. Auf Wunsch bieten wir zus\\u00e4tzlichen Schutz f\\u00fcr besonders wertvolle Gegenst\\u00e4nde an.\"},{\"question\":\"\\u00dcbernehmt ihr auch den Auf- und Abbau der M\\u00f6bel?\",\"answer\":\"Selbstverst\\u00e4ndlich. Unsere Umzugsprofis demontieren und montieren Ihre M\\u00f6bel fachgerecht \\u2013 inklusive K\\u00fcchen und Einbauschr\\u00e4nke.\"},{\"question\":\"In welchen Gebieten ist Moovato t\\u00e4tig?\",\"answer\":\"Wir sind in ganz Berlin und Umgebung f\\u00fcr Sie da \\u2013 und \\u00fcbernehmen auf Anfrage auch deutschlandweite Fernumz\\u00fcge.\"}]}', '2026-05-27 07:43:04', '2026-05-27 07:43:04'),
(85, 43, 'de', '{\"heading\":\"Warum Moovato?\",\"features\":[\"Festpreisgarantie\",\"Kostenlose Beratung\",\"Versichert & gepr\\u00fcft\",\"Erfahrene Umzugsprofis\"],\"button_label\":\"Mehr erfahren\",\"button_url\":\"#leistungen\",\"badge_number\":\"24\",\"badge_unit\":\"Stunden\",\"badge_label\":\"Service\",\"call_label\":\"Rufen Sie an\",\"phone\":\"030 1234 5678\"}', '2026-05-27 07:43:04', '2026-05-27 07:43:04'),
(86, 43, 'en', '{\"heading\":\"Warum Moovato?\",\"features\":[\"Festpreisgarantie\",\"Kostenlose Beratung\",\"Versichert & gepr\\u00fcft\",\"Erfahrene Umzugsprofis\"],\"button_label\":\"Mehr erfahren\",\"button_url\":\"#leistungen\",\"badge_number\":\"24\",\"badge_unit\":\"Stunden\",\"badge_label\":\"Service\",\"call_label\":\"Rufen Sie an\",\"phone\":\"030 1234 5678\"}', '2026-05-27 07:43:04', '2026-05-27 07:43:04'),
(89, 45, 'de', '{\"eyebrow\":\"Warum Moovato\",\"heading\":\"Moovato im Vergleich\",\"tabs\":[{\"label\":\"Preisvergleich\",\"mode\":\"value\",\"col_left\":\"Andere Anbieter\",\"col_right\":\"Moovato\",\"use_logo\":true,\"rows\":[{\"label\":\"2-Zimmer-Wohnung in Berlin\",\"left\":\"ab 890 \\u20ac\",\"right\":\"ab 540 \\u20ac\"},{\"label\":\"B\\u00fcroumzug (bis 10 Arbeitspl\\u00e4tze)\",\"left\":\"ab 2.400 \\u20ac\",\"right\":\"ab 1.690 \\u20ac\"},{\"label\":\"M\\u00f6belmontage pro Stunde\",\"left\":\"65 \\u20ac\",\"right\":\"45 \\u20ac\"},{\"label\":\"Einlagerung pro m\\u00b3 \\/ Monat\",\"left\":\"19 \\u20ac\",\"right\":\"12 \\u20ac\"},{\"label\":\"Anfahrt innerhalb Berlins\",\"left\":\"auf Anfrage\",\"right\":\"inklusive\"},{\"label\":\"Versteckte Zusatzkosten\",\"left\":\"m\\u00f6glich\",\"right\":\"keine\"}]},{\"label\":\"Leistungsvergleich\",\"mode\":\"check\",\"col_left\":\"Kein Vergleich\",\"col_right\":\"Moovato\",\"use_logo\":true,\"rows\":[{\"label\":\"Preistransparenz\",\"left\":false,\"right\":true},{\"label\":\"Festpreisgarantie\",\"left\":false,\"right\":true},{\"label\":\"Gepr\\u00fcfte Umzugsteams\",\"left\":false,\"right\":true},{\"label\":\"Angebot innerhalb 24 Stunden\",\"left\":false,\"right\":true},{\"label\":\"Pers\\u00f6nliche Beratung\",\"left\":false,\"right\":true},{\"label\":\"Kostenloses Angebot anfordern\",\"left\":false,\"right\":true},{\"label\":\"Bis zu 40% g\\u00fcnstiger\",\"left\":false,\"right\":true}]}]}', '2026-06-01 02:07:28', '2026-06-01 02:07:28'),
(90, 45, 'en', '{\"eyebrow\":\"Warum Moovato\",\"heading\":\"Moovato im Vergleich\",\"tabs\":[{\"label\":\"Preisvergleich\",\"mode\":\"value\",\"col_left\":\"Andere Anbieter\",\"col_right\":\"Moovato\",\"use_logo\":true,\"rows\":[{\"label\":\"2-Zimmer-Wohnung in Berlin\",\"left\":\"ab 890 \\u20ac\",\"right\":\"ab 540 \\u20ac\"},{\"label\":\"B\\u00fcroumzug (bis 10 Arbeitspl\\u00e4tze)\",\"left\":\"ab 2.400 \\u20ac\",\"right\":\"ab 1.690 \\u20ac\"},{\"label\":\"M\\u00f6belmontage pro Stunde\",\"left\":\"65 \\u20ac\",\"right\":\"45 \\u20ac\"},{\"label\":\"Einlagerung pro m\\u00b3 \\/ Monat\",\"left\":\"19 \\u20ac\",\"right\":\"12 \\u20ac\"},{\"label\":\"Anfahrt innerhalb Berlins\",\"left\":\"auf Anfrage\",\"right\":\"inklusive\"},{\"label\":\"Versteckte Zusatzkosten\",\"left\":\"m\\u00f6glich\",\"right\":\"keine\"}]},{\"label\":\"Leistungsvergleich\",\"mode\":\"check\",\"col_left\":\"Kein Vergleich\",\"col_right\":\"Moovato\",\"use_logo\":true,\"rows\":[{\"label\":\"Preistransparenz\",\"left\":false,\"right\":true},{\"label\":\"Festpreisgarantie\",\"left\":false,\"right\":true},{\"label\":\"Gepr\\u00fcfte Umzugsteams\",\"left\":false,\"right\":true},{\"label\":\"Angebot innerhalb 24 Stunden\",\"left\":false,\"right\":true},{\"label\":\"Pers\\u00f6nliche Beratung\",\"left\":false,\"right\":true},{\"label\":\"Kostenloses Angebot anfordern\",\"left\":false,\"right\":true},{\"label\":\"Bis zu 40% g\\u00fcnstiger\",\"left\":false,\"right\":true}]}]}', '2026-06-01 02:07:28', '2026-06-01 02:07:28'),
(91, 46, 'de', '{\"heading\":\"Umzugsunternehmen in Ihrer N\\u00e4he\",\"subheading\":\"Diese gepr\\u00fcften Umzugspartner haben \\u00fcber Moovato eine Umzugsanfrage erhalten. Vergleichen Sie Bewertungen, Leistungen und holen Sie kostenlos Ihr Angebot ein.\",\"all_label\":\"Alle Dienstleistungen\",\"score_label\":\"Bewertungen\",\"request_label\":\"Verf\\u00fcgbarkeit anfragen\",\"quote_label\":\"Angebot einholen\"}', '2026-06-02 00:16:48', '2026-06-02 00:16:48'),
(92, 46, 'en', '{\"heading\":\"Umzugsunternehmen in Ihrer N\\u00e4he\",\"subheading\":\"Diese gepr\\u00fcften Umzugspartner haben \\u00fcber Moovato eine Umzugsanfrage erhalten. Vergleichen Sie Bewertungen, Leistungen und holen Sie kostenlos Ihr Angebot ein.\",\"all_label\":\"Alle Dienstleistungen\",\"score_label\":\"Bewertungen\",\"request_label\":\"Verf\\u00fcgbarkeit anfragen\",\"quote_label\":\"Angebot einholen\"}', '2026-06-02 00:16:48', '2026-06-02 00:16:48'),
(167, 84, 'de', '{\"eyebrow\":\"\\u00dcber uns\",\"heading\":\"Erleben Sie einen besseren Umzug\",\"heading_accent\":\"mit einem Team, das wirklich anpackt\",\"body\":\"Von der ersten Beratung bis zur M\\u00f6belmontage steht Moovato f\\u00fcr termintreue, faire Festpreise und ein erfahrenes Team. So wird Ihr Umzug in Berlin von Anfang bis Ende planbar und stressfrei.\",\"reviews_label\":\"Basierend auf 204 Bewertungen\",\"avatars\":[\"M\",\"T\",\"A\",\"S\"],\"image_alt\":\"Moovato Team verpackt Umzugskartons in einer Berliner Wohnung\",\"image_2_alt\":\"L\\u00e4chelnder Moovato Umzugshelfer mit Paket\",\"stats\":[{\"value\":\"98%\",\"title\":\"Zufriedenheit\",\"description\":\"Garantierte Zufriedenheit\"},{\"value\":\"150+\",\"title\":\"Einsatzgebiete\",\"description\":\"Aktiv in 25 St\\u00e4dten\"}],\"button_label\":\"Mehr \\u00fcber uns\",\"button_url\":\"#leistungen\"}', '2026-06-02 07:37:47', '2026-06-02 07:37:47'),
(168, 84, 'en', '{\"eyebrow\":\"\\u00dcber uns\",\"heading\":\"Erleben Sie einen besseren Umzug\",\"heading_accent\":\"mit einem Team, das wirklich anpackt\",\"body\":\"Von der ersten Beratung bis zur M\\u00f6belmontage steht Moovato f\\u00fcr termintreue, faire Festpreise und ein erfahrenes Team. So wird Ihr Umzug in Berlin von Anfang bis Ende planbar und stressfrei.\",\"reviews_label\":\"Basierend auf 204 Bewertungen\",\"avatars\":[\"M\",\"T\",\"A\",\"S\"],\"image_alt\":\"Moovato Team verpackt Umzugskartons in einer Berliner Wohnung\",\"image_2_alt\":\"L\\u00e4chelnder Moovato Umzugshelfer mit Paket\",\"stats\":[{\"value\":\"98%\",\"title\":\"Zufriedenheit\",\"description\":\"Garantierte Zufriedenheit\"},{\"value\":\"150+\",\"title\":\"Einsatzgebiete\",\"description\":\"Aktiv in 25 St\\u00e4dten\"}],\"button_label\":\"Mehr \\u00fcber uns\",\"button_url\":\"#leistungen\"}', '2026-06-02 07:37:47', '2026-06-02 07:37:47'),
(169, 85, 'de', '{\"eyebrow\":\"\\u00dcber uns\",\"heading\":\"Wir bieten die beste Umzugsl\\u00f6sung\",\"heading_accent\":\"in Berlin\",\"body\":\"Die Umzugsbranche lebt von Vertrauen und einem guten Ruf. An jedem Ber\\u00fchrungspunkt soll unser Service professionell, zuverl\\u00e4ssig und f\\u00fcrsorglich wirken \\u2013 besonders an einem Tag voller Aufregung wie Ihrem Umzug.\",\"experience_value\":\"25+\",\"experience_label\":\"Jahre Erfahrung\",\"image_alt\":\"Moovato Kundin tr\\u00e4gt einen Umzugskarton in ihrer neuen Wohnung\",\"image_2_alt\":\"Moovato Mitarbeiter pr\\u00fcft Pakete im Umzugswagen\",\"points\":[\"Gewissheit, dass der Umzug wie geplant stattfindet\",\"Professionelles Management komplexer Logistik\",\"P\\u00fcnktlich, sorgf\\u00e4ltig und ohne versteckte Kosten\",\"Professionelle Verpackungsmaterialien und -techniken\"],\"button_label\":\"Mehr \\u00fcber uns\",\"button_url\":\"#leistungen\",\"founder_name\":\"Lukas Hoffmann\",\"founder_role\":\"Gr\\u00fcnder\",\"founder_alt\":\"Portr\\u00e4t von Lukas Hoffmann, Gr\\u00fcnder von Moovato\"}', '2026-06-02 07:37:47', '2026-06-02 07:37:47'),
(170, 85, 'en', '{\"eyebrow\":\"\\u00dcber uns\",\"heading\":\"Wir bieten die beste Umzugsl\\u00f6sung\",\"heading_accent\":\"in Berlin\",\"body\":\"Die Umzugsbranche lebt von Vertrauen und einem guten Ruf. An jedem Ber\\u00fchrungspunkt soll unser Service professionell, zuverl\\u00e4ssig und f\\u00fcrsorglich wirken \\u2013 besonders an einem Tag voller Aufregung wie Ihrem Umzug.\",\"experience_value\":\"25+\",\"experience_label\":\"Jahre Erfahrung\",\"image_alt\":\"Moovato Kundin tr\\u00e4gt einen Umzugskarton in ihrer neuen Wohnung\",\"image_2_alt\":\"Moovato Mitarbeiter pr\\u00fcft Pakete im Umzugswagen\",\"points\":[\"Gewissheit, dass der Umzug wie geplant stattfindet\",\"Professionelles Management komplexer Logistik\",\"P\\u00fcnktlich, sorgf\\u00e4ltig und ohne versteckte Kosten\",\"Professionelle Verpackungsmaterialien und -techniken\"],\"button_label\":\"Mehr \\u00fcber uns\",\"button_url\":\"#leistungen\",\"founder_name\":\"Lukas Hoffmann\",\"founder_role\":\"Gr\\u00fcnder\",\"founder_alt\":\"Portr\\u00e4t von Lukas Hoffmann, Gr\\u00fcnder von Moovato\"}', '2026-06-02 07:37:47', '2026-06-02 07:37:47'),
(171, 86, 'de', '{\"eyebrow\":\"Warum Moovato\",\"heading\":\"Die Wahl der Profis\",\"body\":\"Tausende Berlinerinnen und Berliner vertrauen bei ihrem Umzug auf unser eingespieltes Team \\u2013 aus gutem Grund.\",\"points\":[\"Saubere, beschriftete Umzugsfahrzeuge\",\"Professionelles, einheitlich gekleidetes Personal\",\"Garantiert p\\u00fcnktliche Reaktion\",\"T\\u00e4glich gewartete, zuverl\\u00e4ssige Ausr\\u00fcstung\"],\"button_label\":\"So arbeiten wir\",\"button_url\":\"#ablauf\",\"since_label\":\"Seit 2014\",\"cards\":[{\"icon\":\"Award\",\"title\":\"Erfahren\",\"description\":\"Jahrelange Erfahrung bei Umz\\u00fcgen aller Art in ganz Berlin.\"},{\"icon\":\"ShieldCheck\",\"title\":\"Voll versichert\",\"description\":\"Alle Kundenanliegen werden \\u00fcber unsere Versicherungspartner abgesichert.\"},{\"icon\":\"Heart\",\"title\":\"Sicher f\\u00fcr Kind & Tier\",\"description\":\"R\\u00fccksichtsvolles Arbeiten \\u2013 sicher f\\u00fcr Ihre Familie und Haustiere.\"},{\"icon\":\"Users\",\"title\":\"Professionelles Team\",\"description\":\"Geschultes Personal, das Ihr Inventar mit gr\\u00f6\\u00dfter Sorgfalt behandelt.\"}]}', '2026-06-02 07:37:47', '2026-06-02 07:37:47'),
(172, 86, 'en', '{\"eyebrow\":\"Warum Moovato\",\"heading\":\"Die Wahl der Profis\",\"body\":\"Tausende Berlinerinnen und Berliner vertrauen bei ihrem Umzug auf unser eingespieltes Team \\u2013 aus gutem Grund.\",\"points\":[\"Saubere, beschriftete Umzugsfahrzeuge\",\"Professionelles, einheitlich gekleidetes Personal\",\"Garantiert p\\u00fcnktliche Reaktion\",\"T\\u00e4glich gewartete, zuverl\\u00e4ssige Ausr\\u00fcstung\"],\"button_label\":\"So arbeiten wir\",\"button_url\":\"#ablauf\",\"since_label\":\"Seit 2014\",\"cards\":[{\"icon\":\"Award\",\"title\":\"Erfahren\",\"description\":\"Jahrelange Erfahrung bei Umz\\u00fcgen aller Art in ganz Berlin.\"},{\"icon\":\"ShieldCheck\",\"title\":\"Voll versichert\",\"description\":\"Alle Kundenanliegen werden \\u00fcber unsere Versicherungspartner abgesichert.\"},{\"icon\":\"Heart\",\"title\":\"Sicher f\\u00fcr Kind & Tier\",\"description\":\"R\\u00fccksichtsvolles Arbeiten \\u2013 sicher f\\u00fcr Ihre Familie und Haustiere.\"},{\"icon\":\"Users\",\"title\":\"Professionelles Team\",\"description\":\"Geschultes Personal, das Ihr Inventar mit gr\\u00f6\\u00dfter Sorgfalt behandelt.\"}]}', '2026-06-02 07:37:47', '2026-06-02 07:37:47'),
(173, 87, 'de', '{\"eyebrow\":null,\"heading\":\"Schritte zu einem stressfreien Umzug\",\"body\":\"Pers\\u00f6nliche Beratung und ein durchdachter Ablauf nehmen Ihnen den Stress \\u2013 damit Sie Ihren Umzug in Berlin von Anfang bis Ende entspannt angehen.\",\"image_alt\":\"Moovato Beraterin plant einen Umzug in Berlin\",\"points\":[\"Pers\\u00f6nlicher Ansprechpartner f\\u00fcr Ihren Umzug\",\"Termine, die zu Ihrem Zeitplan passen\",\"Faire Festpreise, transparent kalkuliert\",\"R\\u00fccksichtsvolles, geschultes Team\"],\"button_label\":\"Beratung anfragen\",\"button_url\":\"#kontakt\"}', '2026-06-02 07:37:47', '2026-06-02 07:37:47'),
(174, 87, 'en', '{\"eyebrow\":null,\"heading\":\"Schritte zu einem stressfreien Umzug\",\"body\":\"Pers\\u00f6nliche Beratung und ein durchdachter Ablauf nehmen Ihnen den Stress \\u2013 damit Sie Ihren Umzug in Berlin von Anfang bis Ende entspannt angehen.\",\"image_alt\":\"Moovato Beraterin plant einen Umzug in Berlin\",\"points\":[\"Pers\\u00f6nlicher Ansprechpartner f\\u00fcr Ihren Umzug\",\"Termine, die zu Ihrem Zeitplan passen\",\"Faire Festpreise, transparent kalkuliert\",\"R\\u00fccksichtsvolles, geschultes Team\"],\"button_label\":\"Beratung anfragen\",\"button_url\":\"#kontakt\"}', '2026-06-02 07:37:47', '2026-06-02 07:37:47'),
(175, 88, 'de', '{\"heading\":\"Umzug verstehen \\u2013 von A bis Z\",\"subheading\":\"Was bedeutet ein Rundum-Umzug?\",\"body\":\"Ein guter Umzug betrachtet nicht nur einzelne Kartons, sondern den gesamten Ablauf \\u2013 von der Planung \\u00fcber das Verpacken bis zur M\\u00f6belmontage in Ihrem neuen Zuhause.\\n\\nBei Moovato konzentrieren wir uns auf einen reibungslosen Gesamtablauf. Unser Ziel ist es, Privatpersonen und Unternehmen in Berlin einen planbaren, sorgenfreien Umzug zu erm\\u00f6glichen.\",\"intro\":\"Mit Moovato profitieren Sie von einem Service, der Folgendes erm\\u00f6glicht:\",\"points\":[\"Termintreue statt Unsicherheit\",\"Klare Festpreise statt versteckter Kosten\",\"Sorgf\\u00e4ltiger Umgang mit Ihrem Inventar\",\"Komplettservice aus einer Hand\",\"Erfahrenes, freundliches Team\"],\"outro\":\"Unser Umzugsprozess ist immer respektvoll, individuell und auf Ihre Bed\\u00fcrfnisse zugeschnitten.\"}', '2026-06-02 07:37:47', '2026-06-02 07:37:47'),
(176, 88, 'en', '{\"heading\":\"Umzug verstehen \\u2013 von A bis Z\",\"subheading\":\"Was bedeutet ein Rundum-Umzug?\",\"body\":\"Ein guter Umzug betrachtet nicht nur einzelne Kartons, sondern den gesamten Ablauf \\u2013 von der Planung \\u00fcber das Verpacken bis zur M\\u00f6belmontage in Ihrem neuen Zuhause.\\n\\nBei Moovato konzentrieren wir uns auf einen reibungslosen Gesamtablauf. Unser Ziel ist es, Privatpersonen und Unternehmen in Berlin einen planbaren, sorgenfreien Umzug zu erm\\u00f6glichen.\",\"intro\":\"Mit Moovato profitieren Sie von einem Service, der Folgendes erm\\u00f6glicht:\",\"points\":[\"Termintreue statt Unsicherheit\",\"Klare Festpreise statt versteckter Kosten\",\"Sorgf\\u00e4ltiger Umgang mit Ihrem Inventar\",\"Komplettservice aus einer Hand\",\"Erfahrenes, freundliches Team\"],\"outro\":\"Unser Umzugsprozess ist immer respektvoll, individuell und auf Ihre Bed\\u00fcrfnisse zugeschnitten.\"}', '2026-06-02 07:37:47', '2026-06-02 07:37:47'),
(177, 89, 'de', '{\"eyebrow\":null,\"heading\":\"Professionelle K\\u00fcchenmontage & -demontage\",\"body\":\"Egal ob Sie in eine neue Wohnung ziehen oder eine alte K\\u00fcche ersetzen: Unser erfahrenes Team sorgt f\\u00fcr eine sichere und professionelle Montage und Demontage Ihrer K\\u00fcche.\\n\\nWir bauen bestehende K\\u00fcchen sorgf\\u00e4ltig ab, transportieren die Komponenten bei Bedarf und installieren Ihre K\\u00fcche effizient \\u2013 mit Liebe zum Detail und Sauberkeit.\",\"list_title\":\"Enthaltene Leistungen\",\"points\":[\"K\\u00fcchendemontage\",\"K\\u00fcchenmontage\",\"Wiederaufbau beim Umzug\",\"Ger\\u00e4teanschluss\",\"Sicherer Umgang mit Bauteilen\"],\"button_label\":\"Service anfragen\",\"button_url\":\"#kontakt\"}', '2026-06-02 07:37:47', '2026-06-02 07:37:47'),
(178, 89, 'en', '{\"eyebrow\":null,\"heading\":\"Professionelle K\\u00fcchenmontage & -demontage\",\"body\":\"Egal ob Sie in eine neue Wohnung ziehen oder eine alte K\\u00fcche ersetzen: Unser erfahrenes Team sorgt f\\u00fcr eine sichere und professionelle Montage und Demontage Ihrer K\\u00fcche.\\n\\nWir bauen bestehende K\\u00fcchen sorgf\\u00e4ltig ab, transportieren die Komponenten bei Bedarf und installieren Ihre K\\u00fcche effizient \\u2013 mit Liebe zum Detail und Sauberkeit.\",\"list_title\":\"Enthaltene Leistungen\",\"points\":[\"K\\u00fcchendemontage\",\"K\\u00fcchenmontage\",\"Wiederaufbau beim Umzug\",\"Ger\\u00e4teanschluss\",\"Sicherer Umgang mit Bauteilen\"],\"button_label\":\"Service anfragen\",\"button_url\":\"#kontakt\"}', '2026-06-02 07:37:47', '2026-06-02 07:37:47'),
(179, 90, 'de', '{\"eyebrow\":null,\"heading\":\"Die Profis hinter unserem guten Ruf\",\"body\":\"Unser Team besteht nicht aus Aushilfen. Jedes Mitglied durchl\\u00e4uft eine fundierte Einarbeitung in Verpackung, Montage und das Heben schwerer Lasten \\u2013 mit Fokus auf Sicherheit, Effizienz und Kundenfreundlichkeit.\",\"points\":[\"Gepr\\u00fcfte Fachkr\\u00e4fte\",\"Laufende Sicherheitsschulungen\",\"Mehrsprachiger Support\",\"Kunde-zuerst-Mentalit\\u00e4t\"],\"image_alt\":\"Moovato Umzugsteam tr\\u00e4gt Kartons zum Transporter\",\"cta_title\":\"Werden Sie Teil des Moovato-Teams?\",\"cta_body\":\"Wir suchen stets engagierte, zuverl\\u00e4ssige Menschen f\\u00fcr unser wachsendes Berliner Team.\",\"cta_button_label\":\"Offene Stellen\",\"cta_button_url\":\"#karriere\"}', '2026-06-02 07:37:47', '2026-06-02 07:37:47'),
(180, 90, 'en', '{\"eyebrow\":null,\"heading\":\"Die Profis hinter unserem guten Ruf\",\"body\":\"Unser Team besteht nicht aus Aushilfen. Jedes Mitglied durchl\\u00e4uft eine fundierte Einarbeitung in Verpackung, Montage und das Heben schwerer Lasten \\u2013 mit Fokus auf Sicherheit, Effizienz und Kundenfreundlichkeit.\",\"points\":[\"Gepr\\u00fcfte Fachkr\\u00e4fte\",\"Laufende Sicherheitsschulungen\",\"Mehrsprachiger Support\",\"Kunde-zuerst-Mentalit\\u00e4t\"],\"image_alt\":\"Moovato Umzugsteam tr\\u00e4gt Kartons zum Transporter\",\"cta_title\":\"Werden Sie Teil des Moovato-Teams?\",\"cta_body\":\"Wir suchen stets engagierte, zuverl\\u00e4ssige Menschen f\\u00fcr unser wachsendes Berliner Team.\",\"cta_button_label\":\"Offene Stellen\",\"cta_button_url\":\"#karriere\"}', '2026-06-02 07:37:47', '2026-06-02 07:37:47'),
(181, 91, 'de', '{\"eyebrow\":null,\"heading\":\"Warum Kundinnen und Kunden Moovato vertrauen\",\"body\":\"Wir setzen auf strukturierte Umz\\u00fcge mit sorgf\\u00e4ltiger Planung, geschultem Personal und einem klar organisierten Ablauf.\",\"image_alt\":\"Moovato Mitarbeiter tr\\u00e4gt einen Karton vor einem Mehrfamilienhaus\",\"stat_value\":\"1.5k+\",\"stat_label\":\"Kunden\",\"features\":[{\"title\":\"Geschulte Umzugsprofis\",\"description\":\"Unser erfahrenes Team nutzt die richtigen Techniken und Schutzmaterialien f\\u00fcr einen sicheren Transport.\"},{\"title\":\"P\\u00fcnktliche Termine\",\"description\":\"Wir planen Zeitfenster und Routen so, dass Ihre Sachen genau wie vereinbart ankommen.\"},{\"title\":\"Sichere Verpackung\",\"description\":\"Hochwertige Materialien und ein klares Beschriftungssystem verhindern Sch\\u00e4den w\\u00e4hrend des Umzugs.\"}]}', '2026-06-02 07:37:47', '2026-06-02 07:37:47'),
(182, 91, 'en', '{\"eyebrow\":null,\"heading\":\"Warum Kundinnen und Kunden Moovato vertrauen\",\"body\":\"Wir setzen auf strukturierte Umz\\u00fcge mit sorgf\\u00e4ltiger Planung, geschultem Personal und einem klar organisierten Ablauf.\",\"image_alt\":\"Moovato Mitarbeiter tr\\u00e4gt einen Karton vor einem Mehrfamilienhaus\",\"stat_value\":\"1.5k+\",\"stat_label\":\"Kunden\",\"features\":[{\"title\":\"Geschulte Umzugsprofis\",\"description\":\"Unser erfahrenes Team nutzt die richtigen Techniken und Schutzmaterialien f\\u00fcr einen sicheren Transport.\"},{\"title\":\"P\\u00fcnktliche Termine\",\"description\":\"Wir planen Zeitfenster und Routen so, dass Ihre Sachen genau wie vereinbart ankommen.\"},{\"title\":\"Sichere Verpackung\",\"description\":\"Hochwertige Materialien und ein klares Beschriftungssystem verhindern Sch\\u00e4den w\\u00e4hrend des Umzugs.\"}]}', '2026-06-02 07:37:47', '2026-06-02 07:37:47'),
(183, 92, 'de', '{\"eyebrow\":null,\"heading\":\"Moovato in Zahlen\",\"stats\":[{\"value\":\"12.500+\",\"label\":\"Umz\\u00fcge in Berlin\"},{\"value\":\"15\",\"label\":\"Jahre Erfahrung\"},{\"value\":\"98%\",\"label\":\"Zufriedene Kunden\"},{\"value\":\"4.9\\/5\",\"label\":\"Durchschnittliche Bewertung\"}]}', '2026-06-02 07:37:47', '2026-06-02 07:37:47'),
(184, 92, 'en', '{\"eyebrow\":null,\"heading\":\"Moovato in Zahlen\",\"stats\":[{\"value\":\"12.500+\",\"label\":\"Umz\\u00fcge in Berlin\"},{\"value\":\"15\",\"label\":\"Jahre Erfahrung\"},{\"value\":\"98%\",\"label\":\"Zufriedene Kunden\"},{\"value\":\"4.9\\/5\",\"label\":\"Durchschnittliche Bewertung\"}]}', '2026-06-02 07:37:47', '2026-06-02 07:37:47'),
(185, 93, 'de', '{\"eyebrow\":\"Warum wir\",\"heading\":\"Warum Moovato die richtige Wahl ist\",\"body\":\"Wir verbinden Sie mit erfahrenen Umzugsprofis aus Berlin \\u2013 zuverl\\u00e4ssig, sicher und zu fairen Festpreisen, ganz bequem von zu Hause aus geplant.\",\"image_alt\":\"Moovato Berater im Gespr\\u00e4ch mit einem Kunden\",\"points\":[\"Der passende Umzugsexperte f\\u00fcr Sie\",\"Termine rund um Ihren Zeitplan\",\"Faire Preise, transparent kalkuliert\",\"Freundlicher, aufmerksamer Service\"],\"button_label\":null,\"button_url\":null}', '2026-06-02 07:37:47', '2026-06-02 07:37:47'),
(186, 93, 'en', '{\"eyebrow\":\"Warum wir\",\"heading\":\"Warum Moovato die richtige Wahl ist\",\"body\":\"Wir verbinden Sie mit erfahrenen Umzugsprofis aus Berlin \\u2013 zuverl\\u00e4ssig, sicher und zu fairen Festpreisen, ganz bequem von zu Hause aus geplant.\",\"image_alt\":\"Moovato Berater im Gespr\\u00e4ch mit einem Kunden\",\"points\":[\"Der passende Umzugsexperte f\\u00fcr Sie\",\"Termine rund um Ihren Zeitplan\",\"Faire Preise, transparent kalkuliert\",\"Freundlicher, aufmerksamer Service\"],\"button_label\":null,\"button_url\":null}', '2026-06-02 07:37:47', '2026-06-02 07:37:47'),
(187, 94, 'de', '{\"eyebrow\":null,\"heading\":\"Unterst\\u00fctzung bei Firmen- & B\\u00fcroumz\\u00fcgen\",\"body\":\"Unternehmen stehen beim Umzug vor besonderen Herausforderungen: enge Zeitfenster, sensible Technik und ein laufender Betrieb, der m\\u00f6glichst wenig gest\\u00f6rt werden soll.\\n\\nMoovato plant Ihren B\\u00fcroumzug in Berlin sorgf\\u00e4ltig durch \\u2013 mit klarer Logistik, geschultem Personal und einem Ablauf, der Ausfallzeiten auf ein Minimum reduziert.\",\"image_alt\":\"Moovato Mitarbeiterin bei der Umzugsberatung\",\"points\":[\"Klare Kommunikation ohne Fachjargon\",\"Sorgf\\u00e4ltige Planung jedes Schritts\",\"Sensibler Umgang mit Technik & Akten\",\"Minimale Ausfallzeiten f\\u00fcr Ihr Team\"],\"button_label\":null,\"button_url\":null}', '2026-06-02 07:37:47', '2026-06-02 07:37:47'),
(188, 94, 'en', '{\"eyebrow\":null,\"heading\":\"Unterst\\u00fctzung bei Firmen- & B\\u00fcroumz\\u00fcgen\",\"body\":\"Unternehmen stehen beim Umzug vor besonderen Herausforderungen: enge Zeitfenster, sensible Technik und ein laufender Betrieb, der m\\u00f6glichst wenig gest\\u00f6rt werden soll.\\n\\nMoovato plant Ihren B\\u00fcroumzug in Berlin sorgf\\u00e4ltig durch \\u2013 mit klarer Logistik, geschultem Personal und einem Ablauf, der Ausfallzeiten auf ein Minimum reduziert.\",\"image_alt\":\"Moovato Mitarbeiterin bei der Umzugsberatung\",\"points\":[\"Klare Kommunikation ohne Fachjargon\",\"Sorgf\\u00e4ltige Planung jedes Schritts\",\"Sensibler Umgang mit Technik & Akten\",\"Minimale Ausfallzeiten f\\u00fcr Ihr Team\"],\"button_label\":null,\"button_url\":null}', '2026-06-02 07:37:47', '2026-06-02 07:37:47'),
(189, 95, 'de', '{\"eyebrow\":null,\"heading\":\"Ihr zuverl\\u00e4ssiger Partner f\\u00fcr Umzug & Entr\\u00fcmpelung\",\"body\":\"Moovato unterst\\u00fctzt Kundinnen und Kunden in ganz Berlin \\u2013 zuverl\\u00e4ssig bei Umzug, Entsorgung und Montage. Unser Ziel ist einfach: ein professioneller Service vom ersten Kontakt bis zum letzten Karton.\\n\\nWir setzen auf Sorgfalt, Sauberkeit, transparente Kommunikation und Ihre Zufriedenheit bei jedem Projekt.\",\"list_title\":null,\"points\":[],\"button_label\":\"Mehr erfahren\",\"button_url\":\"#leistungen\"}', '2026-06-02 07:37:47', '2026-06-02 07:37:47'),
(190, 95, 'en', '{\"eyebrow\":null,\"heading\":\"Ihr zuverl\\u00e4ssiger Partner f\\u00fcr Umzug & Entr\\u00fcmpelung\",\"body\":\"Moovato unterst\\u00fctzt Kundinnen und Kunden in ganz Berlin \\u2013 zuverl\\u00e4ssig bei Umzug, Entsorgung und Montage. Unser Ziel ist einfach: ein professioneller Service vom ersten Kontakt bis zum letzten Karton.\\n\\nWir setzen auf Sorgfalt, Sauberkeit, transparente Kommunikation und Ihre Zufriedenheit bei jedem Projekt.\",\"list_title\":null,\"points\":[],\"button_label\":\"Mehr erfahren\",\"button_url\":\"#leistungen\"}', '2026-06-02 07:37:47', '2026-06-02 07:37:47'),
(191, 96, 'de', '{\"eyebrow\":null,\"heading\":\"Warum Berliner Kunden uns ihren M\\u00f6belaufbau anvertrauen\",\"body\":\"Vertrauen entsteht durch saubere Arbeit. Unsere geschulten Teams demontieren und montieren Ihre M\\u00f6bel sorgf\\u00e4ltig \\u2013 von der Einbauk\\u00fcche bis zum Kleiderschrank, schnell und ohne Besch\\u00e4digungen.\\n\\nMit Moovato wissen Sie genau, woran Sie sind: feste Ansprechpartner, klare Absprachen und ein Ergebnis, das h\\u00e4lt. So wird der M\\u00f6belaufbau in Berlin zur Nebensache.\",\"image_alt\":\"Moovato Monteur baut eine K\\u00fcche in einer Berliner Wohnung auf\",\"points\":[],\"button_label\":null,\"button_url\":null}', '2026-06-02 07:37:47', '2026-06-02 07:37:47'),
(192, 96, 'en', '{\"eyebrow\":null,\"heading\":\"Warum Berliner Kunden uns ihren M\\u00f6belaufbau anvertrauen\",\"body\":\"Vertrauen entsteht durch saubere Arbeit. Unsere geschulten Teams demontieren und montieren Ihre M\\u00f6bel sorgf\\u00e4ltig \\u2013 von der Einbauk\\u00fcche bis zum Kleiderschrank, schnell und ohne Besch\\u00e4digungen.\\n\\nMit Moovato wissen Sie genau, woran Sie sind: feste Ansprechpartner, klare Absprachen und ein Ergebnis, das h\\u00e4lt. So wird der M\\u00f6belaufbau in Berlin zur Nebensache.\",\"image_alt\":\"Moovato Monteur baut eine K\\u00fcche in einer Berliner Wohnung auf\",\"points\":[],\"button_label\":null,\"button_url\":null}', '2026-06-02 07:37:47', '2026-06-02 07:37:47'),
(193, 97, 'de', '{\"eyebrow\":null,\"heading\":\"Von Berlin aus f\\u00fcr Sie in ganz Europa da\",\"body\":\"Unser Zuhause ist Berlin, aber unser Einsatzgebiet endet l\\u00e4ngst nicht an der Stadtgrenze. Wir begleiten Sie bei Regionalumz\\u00fcgen innerhalb der Hauptstadtregion genauso zuverl\\u00e4ssig wie bei einem Fernumzug quer durch Deutschland oder einem Umzug ins europ\\u00e4ische Ausland. Egal wohin es Sie verschl\\u00e4gt \\u2013 wir kennen die Abl\\u00e4ufe, die Wege und die Anforderungen.\",\"image_alt\":\"Moovato Mitarbeiter mit Umzugskartons\",\"points\":[],\"button_label\":null,\"button_url\":null}', '2026-06-02 07:37:47', '2026-06-02 07:37:47'),
(194, 97, 'en', '{\"eyebrow\":null,\"heading\":\"Von Berlin aus f\\u00fcr Sie in ganz Europa da\",\"body\":\"Unser Zuhause ist Berlin, aber unser Einsatzgebiet endet l\\u00e4ngst nicht an der Stadtgrenze. Wir begleiten Sie bei Regionalumz\\u00fcgen innerhalb der Hauptstadtregion genauso zuverl\\u00e4ssig wie bei einem Fernumzug quer durch Deutschland oder einem Umzug ins europ\\u00e4ische Ausland. Egal wohin es Sie verschl\\u00e4gt \\u2013 wir kennen die Abl\\u00e4ufe, die Wege und die Anforderungen.\",\"image_alt\":\"Moovato Mitarbeiter mit Umzugskartons\",\"points\":[],\"button_label\":null,\"button_url\":null}', '2026-06-02 07:37:47', '2026-06-02 07:37:47'),
(195, 98, 'de', '{\"eyebrow\":null,\"heading\":\"Ihre Vorteile bei Moovato Berlin\",\"body\":null,\"image_alt\":\"Moovato Mitarbeiter bel\\u00e4dt einen Umzugswagen in Berlin\",\"points\":[\"G\\u00fcnstige Umzugskosten bei hoher Servicequalit\\u00e4t\",\"Pers\\u00f6nliche Beratung und individuelle Planung\",\"Zuverl\\u00e4ssige und diskrete Fachpersonen\",\"Auch Umz\\u00fcge ohne Ihre Anwesenheit m\\u00f6glich\",\"Transparente Preisgestaltung ohne versteckte Kosten\"],\"button_label\":null,\"button_url\":null}', '2026-06-02 07:37:47', '2026-06-02 07:37:47'),
(196, 98, 'en', '{\"eyebrow\":null,\"heading\":\"Ihre Vorteile bei Moovato Berlin\",\"body\":null,\"image_alt\":\"Moovato Mitarbeiter bel\\u00e4dt einen Umzugswagen in Berlin\",\"points\":[\"G\\u00fcnstige Umzugskosten bei hoher Servicequalit\\u00e4t\",\"Pers\\u00f6nliche Beratung und individuelle Planung\",\"Zuverl\\u00e4ssige und diskrete Fachpersonen\",\"Auch Umz\\u00fcge ohne Ihre Anwesenheit m\\u00f6glich\",\"Transparente Preisgestaltung ohne versteckte Kosten\"],\"button_label\":null,\"button_url\":null}', '2026-06-02 07:37:47', '2026-06-02 07:37:47'),
(197, 99, 'de', '{\"eyebrow\":null,\"heading\":\"Ihre Vorteile bei Moovato Berlin\",\"body\":null,\"image_alt\":\"Moovato Mitarbeiter bel\\u00e4dt einen Umzugswagen in Berlin\",\"points\":[\"G\\u00fcnstige Umzugskosten bei hoher Servicequalit\\u00e4t\",\"Pers\\u00f6nliche Beratung und individuelle Planung\",\"Zuverl\\u00e4ssige und diskrete Fachpersonen\",\"Auch Umz\\u00fcge ohne Ihre Anwesenheit m\\u00f6glich\",\"Transparente Preisgestaltung ohne versteckte Kosten\"],\"button_label\":null,\"button_url\":null}', '2026-06-02 07:37:47', '2026-06-02 07:37:47'),
(198, 99, 'en', '{\"eyebrow\":null,\"heading\":\"Ihre Vorteile bei Moovato Berlin\",\"body\":null,\"image_alt\":\"Moovato Mitarbeiter bel\\u00e4dt einen Umzugswagen in Berlin\",\"points\":[\"G\\u00fcnstige Umzugskosten bei hoher Servicequalit\\u00e4t\",\"Pers\\u00f6nliche Beratung und individuelle Planung\",\"Zuverl\\u00e4ssige und diskrete Fachpersonen\",\"Auch Umz\\u00fcge ohne Ihre Anwesenheit m\\u00f6glich\",\"Transparente Preisgestaltung ohne versteckte Kosten\"],\"button_label\":null,\"button_url\":null}', '2026-06-02 07:37:47', '2026-06-02 07:37:47'),
(199, 100, 'de', '{\"eyebrow\":null,\"heading\":\"Zuverl\\u00e4ssige Umzugsl\\u00f6sungen f\\u00fcr Privat & Gewerbe\",\"body\":\"Umz\\u00fcge k\\u00f6nnen stressig sein \\u2013 m\\u00fcssen es aber nicht. Wir nehmen Ihnen die Last ab: mit erfahrenen Teams, klarer Planung und einem Service, der genau auf Ihre Bed\\u00fcrfnisse zugeschnitten ist.\",\"points\":[\"Lokale & Fernumz\\u00fcge\",\"Professionelle Verpackung\",\"Sichere M\\u00f6belmontage\",\"Sorgf\\u00e4ltiger & zuverl\\u00e4ssiger Service\"],\"alts\":[\"Moovato Team bel\\u00e4dt einen Umzugswagen\",\"Moovato Mitarbeiter tr\\u00e4gt Umzugskartons\",\"Gestapelte Umzugskartons in einer Berliner Wohnung\"],\"button_label\":\"Angebot anfordern\",\"button_url\":\"#kontakt\"}', '2026-06-02 07:37:47', '2026-06-02 07:37:47'),
(200, 100, 'en', '{\"eyebrow\":null,\"heading\":\"Zuverl\\u00e4ssige Umzugsl\\u00f6sungen f\\u00fcr Privat & Gewerbe\",\"body\":\"Umz\\u00fcge k\\u00f6nnen stressig sein \\u2013 m\\u00fcssen es aber nicht. Wir nehmen Ihnen die Last ab: mit erfahrenen Teams, klarer Planung und einem Service, der genau auf Ihre Bed\\u00fcrfnisse zugeschnitten ist.\",\"points\":[\"Lokale & Fernumz\\u00fcge\",\"Professionelle Verpackung\",\"Sichere M\\u00f6belmontage\",\"Sorgf\\u00e4ltiger & zuverl\\u00e4ssiger Service\"],\"alts\":[\"Moovato Team bel\\u00e4dt einen Umzugswagen\",\"Moovato Mitarbeiter tr\\u00e4gt Umzugskartons\",\"Gestapelte Umzugskartons in einer Berliner Wohnung\"],\"button_label\":\"Angebot anfordern\",\"button_url\":\"#kontakt\"}', '2026-06-02 07:37:47', '2026-06-02 07:37:47'),
(201, 101, 'de', '{\"alt\":\"Moovato Umzugsteam bei der Arbeit in Berlin\",\"caption\":\"Unser erfahrenes Team sorgt f\\u00fcr einen reibungslosen Umzug.\"}', '2026-06-02 07:37:47', '2026-06-02 07:37:47'),
(202, 101, 'en', '{\"alt\":\"Moovato Umzugsteam bei der Arbeit in Berlin\",\"caption\":\"Unser erfahrenes Team sorgt f\\u00fcr einen reibungslosen Umzug.\"}', '2026-06-02 07:37:47', '2026-06-02 07:37:47'),
(203, 102, 'de', '{\"heading\":null,\"captions\":[]}', '2026-06-02 07:37:47', '2026-06-02 07:37:47'),
(204, 102, 'en', '{\"heading\":null,\"captions\":[]}', '2026-06-02 07:37:47', '2026-06-02 07:37:47'),
(205, 103, 'de', '{\"message\":null,\"cta_label\":null,\"cta_url\":null}', '2026-06-02 07:37:47', '2026-06-02 07:37:47'),
(206, 103, 'en', '{\"message\":null,\"cta_label\":null,\"cta_url\":null}', '2026-06-02 07:37:47', '2026-06-02 07:37:47'),
(207, 104, 'de', '{\"eyebrow\":null,\"title\":null,\"description\":null,\"primary_label\":null,\"primary_url\":null,\"secondary_label\":null,\"secondary_url\":null}', '2026-06-02 07:37:47', '2026-06-02 07:37:47');
INSERT INTO `page_widget_translation` (`id`, `page_widget_id`, `lang`, `data`, `created_at`, `updated_at`) VALUES
(208, 104, 'en', '{\"eyebrow\":null,\"title\":null,\"description\":null,\"primary_label\":null,\"primary_url\":null,\"secondary_label\":null,\"secondary_url\":null}', '2026-06-02 07:37:47', '2026-06-02 07:37:47'),
(209, 105, 'de', '{\"heading\":\"Das sagen unsere Kunden\",\"items\":[{\"quote\":\"P\\u00fcnktlich, freundlich und top organisiert. Unser Wohnungsumzug in Berlin lief v\\u00f6llig stressfrei \\u2013 absolute Empfehlung!\",\"author\":\"Sarah M.\",\"role\":\"Privatumzug, Berlin-Mitte\",\"avatar_path\":null,\"avatar_url\":null},{\"quote\":\"Moovato hat unseren B\\u00fcroumzug am Wochenende erledigt, sodass montags alles bereit war. Eingespieltes Team!\",\"author\":\"Daniel K.\",\"role\":\"B\\u00fcroumzug, Berlin-Kreuzberg\",\"avatar_path\":null,\"avatar_url\":null}]}', '2026-06-02 07:37:47', '2026-06-02 07:37:47'),
(210, 105, 'en', '{\"heading\":\"Das sagen unsere Kunden\",\"items\":[{\"quote\":\"P\\u00fcnktlich, freundlich und top organisiert. Unser Wohnungsumzug in Berlin lief v\\u00f6llig stressfrei \\u2013 absolute Empfehlung!\",\"author\":\"Sarah M.\",\"role\":\"Privatumzug, Berlin-Mitte\",\"avatar_path\":null,\"avatar_url\":null},{\"quote\":\"Moovato hat unseren B\\u00fcroumzug am Wochenende erledigt, sodass montags alles bereit war. Eingespieltes Team!\",\"author\":\"Daniel K.\",\"role\":\"B\\u00fcroumzug, Berlin-Kreuzberg\",\"avatar_path\":null,\"avatar_url\":null}]}', '2026-06-02 07:37:47', '2026-06-02 07:37:47'),
(221, 111, 'de', '{\"message\":\"hlo\",\"cta_label\":\"g\",\"cta_url\":\"k\"}', '2026-06-03 05:29:37', '2026-06-03 05:30:46'),
(222, 111, 'en', '{\"message\":null,\"cta_label\":null,\"cta_url\":null}', '2026-06-03 05:29:37', '2026-06-03 05:29:37'),
(223, 112, 'de', '{\"crumbs\":[{\"label\":\"Startseite\",\"url\":\"\\/\"},{\"label\":\"\\u00dcber uns\",\"url\":null}],\"heading\":\"Vertrauensvolle Umzugs- und Entr\\u00fcmpelungsprofis in Berlinfgfdgdfg\",\"primary_label\":\"Kostenloses Angebot anfordern\",\"primary_url\":\"#angebot\",\"secondary_label\":\"Jetzt anrufen\",\"secondary_url\":\"tel:+4930123456\",\"points\":[\"Erfahrene Profis f\\u00fcr Umzug und Entr\\u00fcmpelung\",\"Engagierter, zuverl\\u00e4ssiger und stressfreier Service\",\"Kundenorientiert mit transparenter Kommunikation\",\"F\\u00fcr Privatkunden und Unternehmen mit Sorgfalt\"],\"image_alt\":\"Moovato Umzugsteam bei der Arbeit in Berlin\"}', '2026-06-03 05:54:26', '2026-06-25 04:36:11'),
(224, 112, 'en', '{\"crumbs\":[{\"label\":\"Startseite\",\"url\":\"\\/\"},{\"label\":\"\\u00dcber uns\",\"url\":null}],\"heading\":\"Vertrauensvolle Umzugs- und Entr\\u00fcmpelungsprofis in Berlin\",\"primary_label\":\"Kostenloses Angebot anfordern\",\"primary_url\":\"#angebot\",\"secondary_label\":\"Jetzt anrufen\",\"secondary_url\":\"tel:+4930123456\",\"points\":[\"Erfahrene Profis f\\u00fcr Umzug und Entr\\u00fcmpelung\",\"Engagierter, zuverl\\u00e4ssiger und stressfreier Service\",\"Kundenorientiert mit transparenter Kommunikation\",\"F\\u00fcr Privatkunden und Unternehmen mit Sorgfalt\"],\"image_alt\":\"Moovato Umzugsteam bei der Arbeit in Berlin\"}', '2026-06-03 05:54:26', '2026-06-03 05:54:26'),
(227, 114, 'de', '{\"crumbs\":[{\"label\":\"Startseite\",\"url\":\"\\/\"},{\"label\":\"\\u00dcber uns\",\"url\":null}],\"eyebrow\":\"Wir sind\",\"highlight\":\"Ihr zuverl\\u00e4ssiges\",\"heading\":\"Umzugsunternehmen in Berlin\",\"description\":\"Wir planen Ihren Umzug gemeinsam mit Ihnen \\u2013 vom Privatumzug \\u00fcber den B\\u00fcroumzug bis zur Entr\\u00fcmpelung. Mit Festpreis, geschultem Team und transparenter Kommunikation wird Ihr Umzug in Berlin stressfrei.\",\"primary_label\":\"Mehr erfahren\",\"primary_url\":\"#angebot\",\"image_alt\":\"Moovato Umzugsteam in Berlin\",\"inline_image_alt\":\"Moovato Team beim Umzug\"}', '2026-06-04 04:37:36', '2026-06-04 04:37:36'),
(228, 114, 'en', '{\"crumbs\":[{\"label\":\"Startseite\",\"url\":\"\\/\"},{\"label\":\"\\u00dcber uns\",\"url\":null}],\"eyebrow\":\"Wir sind\",\"highlight\":\"Ihr zuverl\\u00e4ssiges\",\"heading\":\"Umzugsunternehmen in Berlin\",\"description\":\"Wir planen Ihren Umzug gemeinsam mit Ihnen \\u2013 vom Privatumzug \\u00fcber den B\\u00fcroumzug bis zur Entr\\u00fcmpelung. Mit Festpreis, geschultem Team und transparenter Kommunikation wird Ihr Umzug in Berlin stressfrei.\",\"primary_label\":\"Mehr erfahren\",\"primary_url\":\"#angebot\",\"image_alt\":\"Moovato Umzugsteam in Berlin\",\"inline_image_alt\":\"Moovato Team beim Umzug\"}', '2026-06-04 04:37:36', '2026-06-04 04:37:36'),
(229, 115, 'de', '{\"eyebrow\":\"Flexible Preise\",\"heading\":\"Transparente Umzugspakete\",\"plans\":[{\"name\":\"Basis\",\"price\":\"\\u20ac350\",\"icon\":\"Package\",\"cta_label\":\"Anfragen\",\"cta_url\":\"#angebot\",\"features\":[{\"label\":\"Transport & Fahrzeug\",\"included\":true},{\"label\":\"Be- und Entladen\",\"included\":true},{\"label\":\"Umzugsdecken & Spanngurte\",\"included\":true},{\"label\":\"Versicherter Transport\",\"included\":true},{\"label\":\"M\\u00f6belmontage\",\"included\":false},{\"label\":\"Einlagerung (1 Monat)\",\"included\":false}]},{\"name\":\"Komfort\",\"price\":\"\\u20ac450\",\"icon\":\"Truck\",\"cta_label\":\"Anfragen\",\"cta_url\":\"#angebot\",\"features\":[{\"label\":\"Transport & Fahrzeug\",\"included\":true},{\"label\":\"Be- und Entladen\",\"included\":true},{\"label\":\"Umzugsdecken & Spanngurte\",\"included\":true},{\"label\":\"Versicherter Transport\",\"included\":true},{\"label\":\"M\\u00f6belmontage\",\"included\":true},{\"label\":\"Einlagerung (1 Monat)\",\"included\":false}]},{\"name\":\"Premium\",\"price\":\"\\u20ac650\",\"icon\":\"Crown\",\"cta_label\":\"Anfragen\",\"cta_url\":\"#angebot\",\"features\":[{\"label\":\"Transport & Fahrzeug\",\"included\":true},{\"label\":\"Be- und Entladen\",\"included\":true},{\"label\":\"Umzugsdecken & Spanngurte\",\"included\":true},{\"label\":\"Versicherter Transport\",\"included\":true},{\"label\":\"M\\u00f6belmontage\",\"included\":true},{\"label\":\"Einlagerung (1 Monat)\",\"included\":true}]}]}', '2026-06-06 00:32:26', '2026-06-06 00:32:26'),
(230, 115, 'en', '{\"eyebrow\":\"Flexible Preise\",\"heading\":\"Transparente Umzugspakete\",\"plans\":[{\"name\":\"Basis\",\"price\":\"\\u20ac350\",\"icon\":\"Package\",\"cta_label\":\"Anfragen\",\"cta_url\":\"#angebot\",\"features\":[{\"label\":\"Transport & Fahrzeug\",\"included\":true},{\"label\":\"Be- und Entladen\",\"included\":true},{\"label\":\"Umzugsdecken & Spanngurte\",\"included\":true},{\"label\":\"Versicherter Transport\",\"included\":true},{\"label\":\"M\\u00f6belmontage\",\"included\":false},{\"label\":\"Einlagerung (1 Monat)\",\"included\":false}]},{\"name\":\"Komfort\",\"price\":\"\\u20ac450\",\"icon\":\"Truck\",\"cta_label\":\"Anfragen\",\"cta_url\":\"#angebot\",\"features\":[{\"label\":\"Transport & Fahrzeug\",\"included\":true},{\"label\":\"Be- und Entladen\",\"included\":true},{\"label\":\"Umzugsdecken & Spanngurte\",\"included\":true},{\"label\":\"Versicherter Transport\",\"included\":true},{\"label\":\"M\\u00f6belmontage\",\"included\":true},{\"label\":\"Einlagerung (1 Monat)\",\"included\":false}]},{\"name\":\"Premium\",\"price\":\"\\u20ac650\",\"icon\":\"Crown\",\"cta_label\":\"Anfragen\",\"cta_url\":\"#angebot\",\"features\":[{\"label\":\"Transport & Fahrzeug\",\"included\":true},{\"label\":\"Be- und Entladen\",\"included\":true},{\"label\":\"Umzugsdecken & Spanngurte\",\"included\":true},{\"label\":\"Versicherter Transport\",\"included\":true},{\"label\":\"M\\u00f6belmontage\",\"included\":true},{\"label\":\"Einlagerung (1 Monat)\",\"included\":true}]}]}', '2026-06-06 00:32:26', '2026-06-06 00:32:26'),
(231, 116, 'de', '{\"eyebrow\":\"\\u00dcber uns\",\"heading\":\"Ihr zuverl\\u00e4ssiger Partner f\\u00fcr stressfreie Umz\\u00fcge in Berlin\",\"image_alt\":\"Moovato Umzugsteam beim Be- und Entladen in Berlin\",\"body\":\"Von der ersten Beratung bis zur M\\u00f6belmontage steht Moovato f\\u00fcr Termintreue, faire Festpreise und ein erfahrenes Team \\u2013 damit Ihr Umzug reibungslos gelingt.\",\"badge\":\"Umzug & Montage\",\"features\":[\"Privat- & Firmenumz\\u00fcge\",\"Faire Festpreise\",\"Versichert & gepr\\u00fcft\",\"Erfahrenes Team\"],\"trusted_label\":\"Zufriedene Kunden\",\"avatars\":[\"M\",\"T\",\"A\",\"S\",\"L\"],\"button_label\":\"Mehr erfahren\",\"button_url\":\"#leistungen\"}', '2026-06-06 00:32:26', '2026-06-06 00:32:26'),
(232, 116, 'en', '{\"eyebrow\":\"\\u00dcber uns\",\"heading\":\"Ihr zuverl\\u00e4ssiger Partner f\\u00fcr stressfreie Umz\\u00fcge in Berlin\",\"image_alt\":\"Moovato Umzugsteam beim Be- und Entladen in Berlin\",\"body\":\"Von der ersten Beratung bis zur M\\u00f6belmontage steht Moovato f\\u00fcr Termintreue, faire Festpreise und ein erfahrenes Team \\u2013 damit Ihr Umzug reibungslos gelingt.\",\"badge\":\"Umzug & Montage\",\"features\":[\"Privat- & Firmenumz\\u00fcge\",\"Faire Festpreise\",\"Versichert & gepr\\u00fcft\",\"Erfahrenes Team\"],\"trusted_label\":\"Zufriedene Kunden\",\"avatars\":[\"M\",\"T\",\"A\",\"S\",\"L\"],\"button_label\":\"Mehr erfahren\",\"button_url\":\"#leistungen\"}', '2026-06-06 00:32:26', '2026-06-06 00:32:26'),
(265, 133, 'de', '{\"badge\":\"Moovato Umzugsservice \\u00b7 Berlin\",\"title_lead\":\"Dein modernes & effizientes\",\"title_highlight\":\"UMZUGS\",\"title_tail\":\"Unternehmen in Berlin\",\"image_alt\":\"Moovato Mover\",\"features\":[\"Festpreisgarantie\",\"Versichert & gepr\\u00fcft\",\"P\\u00fcnktlich & zuverl\\u00e4ssig\",\"Erfahrene Umzugsprofis\"],\"primary_label\":\"Angebot anfordern\",\"primary_url\":\"#angebot\",\"secondary_label\":\"Unsere Leistungen\",\"secondary_url\":\"#leistungen\",\"pills\":[{\"icon\":\"Home\",\"label\":\"Privatumzug\"},{\"icon\":\"Briefcase\",\"label\":\"Gewerbeumzug\"},{\"icon\":\"Truck\",\"label\":\"Fernumzug\"},{\"icon\":\"Package\",\"label\":\"Spezialtransport\"}],\"avatars\":[\"M\",\"T\",\"A\"],\"trust_title\":\"4,9 \\u2605 \\u00b7 1.200+ Umz\\u00fcge\",\"trust_subtitle\":\"in Berlin durchgef\\u00fchrt\"}', '2026-06-06 01:35:31', '2026-06-06 01:35:31'),
(266, 133, 'en', '{\"badge\":\"Moovato Umzugsservice \\u00b7 Berlin\",\"title_lead\":\"Dein modernes & effizientes\",\"title_highlight\":\"UMZUGS\",\"title_tail\":\"Unternehmen in Berlin\",\"image_alt\":\"Moovato Mover\",\"features\":[\"Festpreisgarantie\",\"Versichert & gepr\\u00fcft\",\"P\\u00fcnktlich & zuverl\\u00e4ssig\",\"Erfahrene Umzugsprofis\"],\"primary_label\":\"Angebot anfordern\",\"primary_url\":\"#angebot\",\"secondary_label\":\"Unsere Leistungen\",\"secondary_url\":\"#leistungen\",\"pills\":[{\"icon\":\"Home\",\"label\":\"Privatumzug\"},{\"icon\":\"Briefcase\",\"label\":\"Gewerbeumzug\"},{\"icon\":\"Truck\",\"label\":\"Fernumzug\"},{\"icon\":\"Package\",\"label\":\"Spezialtransport\"}],\"avatars\":[\"M\",\"T\",\"A\"],\"trust_title\":\"4,9 \\u2605 \\u00b7 1.200+ Umz\\u00fcge\",\"trust_subtitle\":\"in Berlin durchgef\\u00fchrt\"}', '2026-06-06 01:35:31', '2026-06-06 01:35:31'),
(267, 134, 'de', '{\"stats\":[{\"value\":\"1.200+\",\"line1\":\"Umz\\u00fcge in Berlin\",\"line2\":\"erfolgreich durchgef\\u00fchrt\"},{\"value\":\"4,9 \\u2605\",\"line1\":\"Google Bewertung\",\"line2\":\"von zufriedenen Kunden\"},{\"value\":\"100%\",\"line1\":\"Festpreisgarantie\",\"line2\":\"ohne versteckte Kosten\"}],\"badge_text\":\"MOOVATO \\u00b7 UMZUG \\u00b7 BERLIN \\u00b7\",\"badge_icon\":\"ArrowUpRight\"}', '2026-06-06 01:35:31', '2026-06-06 01:35:31'),
(268, 134, 'en', '{\"stats\":[{\"value\":\"1.200+\",\"line1\":\"Umz\\u00fcge in Berlin\",\"line2\":\"erfolgreich durchgef\\u00fchrt\"},{\"value\":\"4,9 \\u2605\",\"line1\":\"Google Bewertung\",\"line2\":\"von zufriedenen Kunden\"},{\"value\":\"100%\",\"line1\":\"Festpreisgarantie\",\"line2\":\"ohne versteckte Kosten\"}],\"badge_text\":\"MOOVATO \\u00b7 UMZUG \\u00b7 BERLIN \\u00b7\",\"badge_icon\":\"ArrowUpRight\"}', '2026-06-06 01:35:31', '2026-06-06 01:35:31'),
(269, 135, 'de', '{\"items\":[\"Mitte\",\"Kreuzberg\",\"Charlottenburg\",\"Prenzlauer Berg\",\"Neuk\\u00f6lln\",\"Friedrichshain\",\"Sch\\u00f6neberg\",\"Spandau\",\"Steglitz\",\"Pankow\",\"Privat\",\"Gewerbe\",\"Fernumzug\",\"Spezialtransport\"]}', '2026-06-06 01:35:31', '2026-06-06 01:35:31'),
(270, 135, 'en', '{\"items\":[\"Mitte\",\"Kreuzberg\",\"Charlottenburg\",\"Prenzlauer Berg\",\"Neuk\\u00f6lln\",\"Friedrichshain\",\"Sch\\u00f6neberg\",\"Spandau\",\"Steglitz\",\"Pankow\",\"Privat\",\"Gewerbe\",\"Fernumzug\",\"Spezialtransport\"]}', '2026-06-06 01:35:31', '2026-06-06 01:35:31'),
(271, 136, 'de', '{\"eyebrow\":\"Umzugsformular\",\"heading\":\"Kostenloses Angebot in 60 Sekunden\",\"lead\":\"Ein paar Angaben gen\\u00fcgen. Wir berechnen Ihren Festpreis und melden uns innerhalb von 24 Stunden.\",\"benefits\":[\"Kostenlos & unverbindlich\",\"Festpreisgarantie ohne versteckte Kosten\",\"Antwort innerhalb von 24 Stunden\",\"Versicherte Transporte in ganz Berlin\"],\"form_title\":\"Jetzt Festpreis anfordern\",\"form_subtitle\":\"Schnell, kostenlos und unverbindlich.\",\"success_title\":\"Vielen Dank!\",\"success_text\":\"Ihre Anfrage ist bei uns eingegangen. Wir melden uns innerhalb von 24 Stunden mit Ihrem kostenlosen Festpreis-Angebot.\"}', '2026-06-06 01:35:31', '2026-06-06 01:35:31'),
(272, 136, 'en', '{\"eyebrow\":\"Umzugsformular\",\"heading\":\"Kostenloses Angebot in 60 Sekunden\",\"lead\":\"Ein paar Angaben gen\\u00fcgen. Wir berechnen Ihren Festpreis und melden uns innerhalb von 24 Stunden.\",\"benefits\":[\"Kostenlos & unverbindlich\",\"Festpreisgarantie ohne versteckte Kosten\",\"Antwort innerhalb von 24 Stunden\",\"Versicherte Transporte in ganz Berlin\"],\"form_title\":\"Jetzt Festpreis anfordern\",\"form_subtitle\":\"Schnell, kostenlos und unverbindlich.\",\"success_title\":\"Vielen Dank!\",\"success_text\":\"Ihre Anfrage ist bei uns eingegangen. Wir melden uns innerhalb von 24 Stunden mit Ihrem kostenlosen Festpreis-Angebot.\"}', '2026-06-06 01:35:31', '2026-06-06 01:35:31'),
(273, 137, 'de', '{\"eyebrow\":\"Unsere Leistungen\",\"heading\":\"Umzugsservices f\\u00fcr jeden Bedarf\",\"items\":[{\"icon\":\"Home\",\"title\":\"Privat\",\"description\":\"Stressfreier Privatumzug in Berlin \\u2013 von der Einzimmerwohnung bis zum Familienhaus, sorgf\\u00e4ltig geplant und zuverl\\u00e4ssig durchgef\\u00fchrt.\"},{\"icon\":\"Building2\",\"title\":\"Gewerbe\",\"description\":\"B\\u00fcro- und Firmenumz\\u00fcge mit minimaler Ausfallzeit \\u2013 wir bringen Ihr Unternehmen strukturiert an den neuen Standort.\"},{\"icon\":\"Route\",\"title\":\"Fernumzug\",\"description\":\"Deutschland- und europaweite Fernumz\\u00fcge ab Berlin \\u2013 sicher verpackt, versichert transportiert und p\\u00fcnktlich geliefert.\"},{\"icon\":\"PackageOpen\",\"title\":\"Spezialtransport\",\"description\":\"Klaviere, Antiquit\\u00e4ten und empfindliche G\\u00fcter \\u2013 unser Spezialtransport bringt auch das Au\\u00dfergew\\u00f6hnliche sicher ans Ziel.\"}]}', '2026-06-06 01:35:31', '2026-06-06 01:35:31'),
(274, 137, 'en', '{\"eyebrow\":\"Unsere Leistungen\",\"heading\":\"Umzugsservices f\\u00fcr jeden Bedarf\",\"items\":[{\"icon\":\"Home\",\"title\":\"Privat\",\"description\":\"Stressfreier Privatumzug in Berlin \\u2013 von der Einzimmerwohnung bis zum Familienhaus, sorgf\\u00e4ltig geplant und zuverl\\u00e4ssig durchgef\\u00fchrt.\"},{\"icon\":\"Building2\",\"title\":\"Gewerbe\",\"description\":\"B\\u00fcro- und Firmenumz\\u00fcge mit minimaler Ausfallzeit \\u2013 wir bringen Ihr Unternehmen strukturiert an den neuen Standort.\"},{\"icon\":\"Route\",\"title\":\"Fernumzug\",\"description\":\"Deutschland- und europaweite Fernumz\\u00fcge ab Berlin \\u2013 sicher verpackt, versichert transportiert und p\\u00fcnktlich geliefert.\"},{\"icon\":\"PackageOpen\",\"title\":\"Spezialtransport\",\"description\":\"Klaviere, Antiquit\\u00e4ten und empfindliche G\\u00fcter \\u2013 unser Spezialtransport bringt auch das Au\\u00dfergew\\u00f6hnliche sicher ans Ziel.\"}]}', '2026-06-06 01:35:31', '2026-06-06 01:35:31'),
(275, 138, 'de', '{\"eyebrow\":\"In 4 Schritten\",\"heading\":\"So einfach l\\u00e4uft Ihr Umzug\",\"steps\":[{\"icon\":\"ClipboardList\",\"title\":\"Formular ausf\\u00fcllen\",\"description\":\"Teilen Sie uns in 60 Sekunden die wichtigsten Eckdaten zu Ihrem Umzug mit.\"},{\"icon\":\"Tag\",\"title\":\"Angebot erhalten\",\"description\":\"Sie bekommen innerhalb von 24 Stunden Ihren transparenten Festpreis.\"},{\"icon\":\"CalendarCheck\",\"title\":\"Termin buchen\",\"description\":\"W\\u00e4hlen Sie Ihren Wunschtermin \\u2013 den Rest \\u00fcbernehmen wir f\\u00fcr Sie.\"},{\"icon\":\"Truck\",\"title\":\"Umzug genie\\u00dfen\",\"description\":\"Unser Team packt, transportiert und baut auf. Sie lehnen sich entspannt zur\\u00fcck.\"}]}', '2026-06-06 01:35:31', '2026-06-06 01:35:31'),
(276, 138, 'en', '{\"eyebrow\":\"In 4 Schritten\",\"heading\":\"So einfach l\\u00e4uft Ihr Umzug\",\"steps\":[{\"icon\":\"ClipboardList\",\"title\":\"Formular ausf\\u00fcllen\",\"description\":\"Teilen Sie uns in 60 Sekunden die wichtigsten Eckdaten zu Ihrem Umzug mit.\"},{\"icon\":\"Tag\",\"title\":\"Angebot erhalten\",\"description\":\"Sie bekommen innerhalb von 24 Stunden Ihren transparenten Festpreis.\"},{\"icon\":\"CalendarCheck\",\"title\":\"Termin buchen\",\"description\":\"W\\u00e4hlen Sie Ihren Wunschtermin \\u2013 den Rest \\u00fcbernehmen wir f\\u00fcr Sie.\"},{\"icon\":\"Truck\",\"title\":\"Umzug genie\\u00dfen\",\"description\":\"Unser Team packt, transportiert und baut auf. Sie lehnen sich entspannt zur\\u00fcck.\"}]}', '2026-06-06 01:35:31', '2026-06-06 01:35:31'),
(277, 139, 'de', '{\"eyebrow\":\"Warum Moovato\",\"heading\":\"Darum vertraut Berlin auf Moovato\",\"subheading\":\"Tausende zufriedene Kundinnen und Kunden setzen bei ihrem Umzug auf unseren Service \\u2013 aus gutem Grund.\",\"image_alt\":\"Moovato Umzugsteam bei der Arbeit in Berlin\",\"cards\":[{\"icon\":\"ShieldCheck\",\"title\":\"Festpreisgarantie\",\"description\":\"Transparente Festpreise ohne versteckte Kosten \\u2013 Sie wissen vorab genau, was Ihr Umzug in Berlin kostet.\"},{\"icon\":\"BadgeCheck\",\"title\":\"Versichert & gepr\\u00fcft\",\"description\":\"Ihr Hab und Gut ist bei uns umfassend versichert. Geschultes Personal und gepr\\u00fcfte Ausr\\u00fcstung sorgen f\\u00fcr Sicherheit.\"},{\"icon\":\"Users\",\"title\":\"Erfahrenes Team\",\"description\":\"Unsere Umzugsprofis bringen jahrelange Erfahrung mit und behandeln Ihr Inventar mit gr\\u00f6\\u00dfter Sorgfalt.\"},{\"icon\":\"Clock\",\"title\":\"P\\u00fcnktlich & zuverl\\u00e4ssig\",\"description\":\"Wir halten Termine ein und arbeiten effizient \\u2013 damit Ihr Umzugstag in Berlin reibungslos verl\\u00e4uft.\"},{\"icon\":\"Sparkles\",\"title\":\"Rundum-sorglos-Service\",\"description\":\"Von der Planung \\u00fcber das Verpacken bis zur M\\u00f6belmontage \\u2013 Ihren kompletten Umzug erhalten Sie aus einer Hand.\"}]}', '2026-06-06 01:35:31', '2026-06-06 01:35:31'),
(278, 139, 'en', '{\"eyebrow\":\"Warum Moovato\",\"heading\":\"Darum vertraut Berlin auf Moovato\",\"subheading\":\"Tausende zufriedene Kundinnen und Kunden setzen bei ihrem Umzug auf unseren Service \\u2013 aus gutem Grund.\",\"image_alt\":\"Moovato Umzugsteam bei der Arbeit in Berlin\",\"cards\":[{\"icon\":\"ShieldCheck\",\"title\":\"Festpreisgarantie\",\"description\":\"Transparente Festpreise ohne versteckte Kosten \\u2013 Sie wissen vorab genau, was Ihr Umzug in Berlin kostet.\"},{\"icon\":\"BadgeCheck\",\"title\":\"Versichert & gepr\\u00fcft\",\"description\":\"Ihr Hab und Gut ist bei uns umfassend versichert. Geschultes Personal und gepr\\u00fcfte Ausr\\u00fcstung sorgen f\\u00fcr Sicherheit.\"},{\"icon\":\"Users\",\"title\":\"Erfahrenes Team\",\"description\":\"Unsere Umzugsprofis bringen jahrelange Erfahrung mit und behandeln Ihr Inventar mit gr\\u00f6\\u00dfter Sorgfalt.\"},{\"icon\":\"Clock\",\"title\":\"P\\u00fcnktlich & zuverl\\u00e4ssig\",\"description\":\"Wir halten Termine ein und arbeiten effizient \\u2013 damit Ihr Umzugstag in Berlin reibungslos verl\\u00e4uft.\"},{\"icon\":\"Sparkles\",\"title\":\"Rundum-sorglos-Service\",\"description\":\"Von der Planung \\u00fcber das Verpacken bis zur M\\u00f6belmontage \\u2013 Ihren kompletten Umzug erhalten Sie aus einer Hand.\"}]}', '2026-06-06 01:35:31', '2026-06-06 01:35:31'),
(281, 141, 'de', '{\"eyebrow\":\"Warum Moovato\",\"heading\":\"Moovato im Vergleich\",\"tabs\":[{\"label\":\"Preisvergleich\",\"mode\":\"value\",\"col_left\":\"Andere Anbieter\",\"col_right\":\"Moovato\",\"use_logo\":true,\"rows\":[{\"label\":\"Privatumzug (2-Zimmer-Wohnung in Berlin)\",\"left\":\"ab 890 \\u20ac\",\"right\":\"ab 540 \\u20ac\"},{\"label\":\"Gewerbeumzug (bis 10 Arbeitspl\\u00e4tze)\",\"left\":\"ab 2.400 \\u20ac\",\"right\":\"ab 1.690 \\u20ac\"},{\"label\":\"Fernumzug innerhalb Deutschlands\",\"left\":\"ab 1.900 \\u20ac\",\"right\":\"ab 1.290 \\u20ac\"},{\"label\":\"Spezialtransport (Klavier, Tresor)\",\"left\":\"ab 320 \\u20ac\",\"right\":\"ab 190 \\u20ac\"},{\"label\":\"Anfahrt innerhalb Berlins\",\"left\":\"auf Anfrage\",\"right\":\"inklusive\"},{\"label\":\"Versteckte Zusatzkosten\",\"left\":\"m\\u00f6glich\",\"right\":\"keine\"}]},{\"label\":\"Leistungsvergleich\",\"mode\":\"check\",\"col_left\":\"Kein Vergleich\",\"col_right\":\"Moovato\",\"use_logo\":true,\"rows\":[{\"label\":\"Preistransparenz\",\"left\":false,\"right\":true},{\"label\":\"Festpreisgarantie\",\"left\":false,\"right\":true},{\"label\":\"Gepr\\u00fcfte Umzugsteams\",\"left\":false,\"right\":true},{\"label\":\"Angebot innerhalb 24 Stunden\",\"left\":false,\"right\":true},{\"label\":\"Pers\\u00f6nliche Beratung\",\"left\":false,\"right\":true},{\"label\":\"Kostenloses Angebot anfordern\",\"left\":false,\"right\":true},{\"label\":\"Bis zu 40% g\\u00fcnstiger\",\"left\":false,\"right\":true}]}]}', '2026-06-06 01:35:31', '2026-06-06 01:35:31'),
(282, 141, 'en', '{\"eyebrow\":\"Warum Moovato\",\"heading\":\"Moovato im Vergleich\",\"tabs\":[{\"label\":\"Preisvergleich\",\"mode\":\"value\",\"col_left\":\"Andere Anbieter\",\"col_right\":\"Moovato\",\"use_logo\":true,\"rows\":[{\"label\":\"Privatumzug (2-Zimmer-Wohnung in Berlin)\",\"left\":\"ab 890 \\u20ac\",\"right\":\"ab 540 \\u20ac\"},{\"label\":\"Gewerbeumzug (bis 10 Arbeitspl\\u00e4tze)\",\"left\":\"ab 2.400 \\u20ac\",\"right\":\"ab 1.690 \\u20ac\"},{\"label\":\"Fernumzug innerhalb Deutschlands\",\"left\":\"ab 1.900 \\u20ac\",\"right\":\"ab 1.290 \\u20ac\"},{\"label\":\"Spezialtransport (Klavier, Tresor)\",\"left\":\"ab 320 \\u20ac\",\"right\":\"ab 190 \\u20ac\"},{\"label\":\"Anfahrt innerhalb Berlins\",\"left\":\"auf Anfrage\",\"right\":\"inklusive\"},{\"label\":\"Versteckte Zusatzkosten\",\"left\":\"m\\u00f6glich\",\"right\":\"keine\"}]},{\"label\":\"Leistungsvergleich\",\"mode\":\"check\",\"col_left\":\"Kein Vergleich\",\"col_right\":\"Moovato\",\"use_logo\":true,\"rows\":[{\"label\":\"Preistransparenz\",\"left\":false,\"right\":true},{\"label\":\"Festpreisgarantie\",\"left\":false,\"right\":true},{\"label\":\"Gepr\\u00fcfte Umzugsteams\",\"left\":false,\"right\":true},{\"label\":\"Angebot innerhalb 24 Stunden\",\"left\":false,\"right\":true},{\"label\":\"Pers\\u00f6nliche Beratung\",\"left\":false,\"right\":true},{\"label\":\"Kostenloses Angebot anfordern\",\"left\":false,\"right\":true},{\"label\":\"Bis zu 40% g\\u00fcnstiger\",\"left\":false,\"right\":true}]}]}', '2026-06-06 01:35:31', '2026-06-06 01:35:31'),
(283, 142, 'de', '{\"heading\":\"Umzugsunternehmen in Ihrer N\\u00e4he\",\"subheading\":\"Diese gepr\\u00fcften Umzugspartner haben \\u00fcber Moovato eine Umzugsanfrage erhalten. Vergleichen Sie Bewertungen, Leistungen und holen Sie kostenlos Ihr Angebot ein.\",\"all_label\":\"Alle Dienstleistungen\",\"score_label\":\"Bewertungen\",\"request_label\":\"Verf\\u00fcgbarkeit anfragen\",\"quote_label\":\"Angebot einholen\"}', '2026-06-06 01:35:31', '2026-06-06 01:35:31'),
(284, 142, 'en', '{\"heading\":\"Umzugsunternehmen in Ihrer N\\u00e4he\",\"subheading\":\"Diese gepr\\u00fcften Umzugspartner haben \\u00fcber Moovato eine Umzugsanfrage erhalten. Vergleichen Sie Bewertungen, Leistungen und holen Sie kostenlos Ihr Angebot ein.\",\"all_label\":\"Alle Dienstleistungen\",\"score_label\":\"Bewertungen\",\"request_label\":\"Verf\\u00fcgbarkeit anfragen\",\"quote_label\":\"Angebot einholen\"}', '2026-06-06 01:35:31', '2026-06-06 01:35:31'),
(285, 143, 'de', '{\"eyebrow\":\"Vertrauen & Qualit\\u00e4t\",\"heading\":\"Unsere Partner & Zertifikate\",\"subheading\":\"Moovato arbeitet mit etablierten Partnern zusammen und erf\\u00fcllt h\\u00f6chste Qualit\\u00e4tsstandards f\\u00fcr Ihren Umzug in Berlin.\",\"partners_title\":\"Starke Partner an unserer Seite\",\"certificates_title\":\"Gepr\\u00fcft & zertifiziert\"}', '2026-06-06 01:35:31', '2026-06-06 01:35:31'),
(286, 143, 'en', '{\"eyebrow\":\"Vertrauen & Qualit\\u00e4t\",\"heading\":\"Unsere Partner & Zertifikate\",\"subheading\":\"Moovato arbeitet mit etablierten Partnern zusammen und erf\\u00fcllt h\\u00f6chste Qualit\\u00e4tsstandards f\\u00fcr Ihren Umzug in Berlin.\",\"partners_title\":\"Starke Partner an unserer Seite\",\"certificates_title\":\"Gepr\\u00fcft & zertifiziert\"}', '2026-06-06 01:35:31', '2026-06-06 01:35:31'),
(287, 144, 'de', '{\"heading\":\"Warum Moovato?\",\"features\":[\"Festpreisgarantie\",\"Kostenlose Beratung\",\"Versichert & gepr\\u00fcft\",\"Erfahrene Umzugsprofis\"],\"button_label\":\"Mehr erfahren\",\"button_url\":\"#leistungen\",\"badge_number\":\"24\",\"badge_unit\":\"Stunden\",\"badge_label\":\"Service\",\"call_label\":\"Rufen Sie an\",\"phone\":\"030 1234 5678\"}', '2026-06-06 01:35:31', '2026-06-06 01:35:31'),
(288, 144, 'en', '{\"heading\":\"Warum Moovato?\",\"features\":[\"Festpreisgarantie\",\"Kostenlose Beratung\",\"Versichert & gepr\\u00fcft\",\"Erfahrene Umzugsprofis\"],\"button_label\":\"Mehr erfahren\",\"button_url\":\"#leistungen\",\"badge_number\":\"24\",\"badge_unit\":\"Stunden\",\"badge_label\":\"Service\",\"call_label\":\"Rufen Sie an\",\"phone\":\"030 1234 5678\"}', '2026-06-06 01:35:31', '2026-06-06 01:35:31'),
(289, 145, 'de', '{\"heading\":\"Erfolgsgeschichten: Was unsere Kunden sagen\",\"badge\":\"Moovato ist mit 4,9 \\/ 5 aus \\u00fcber 1.200 Google-Bewertungen ausgezeichnet\",\"rating_value\":\"4,9\",\"rating_label\":\"Sternebewertung auf Google\",\"rating_sub\":\"1.200+ erfolgreiche Umz\\u00fcge in Berlin & Umgebung\",\"cta_label\":\"Jetzt bewerten\",\"cta_url\":\"#\",\"testimonials\":[{\"quote\":\"Unser Privatumzug lief absolut reibungslos \\u2013 p\\u00fcnktlich, freundlich und sorgf\\u00e4ltig. Nichts ist zu Bruch gegangen.\",\"author\":\"Sarah M.\",\"role\":\"Privat \\u00b7 Berlin-Mitte\",\"avatar_url\":null,\"rating\":5},{\"quote\":\"Unser B\\u00fcroumzug am Wochenende war perfekt organisiert. Am Montag konnten wir direkt weiterarbeiten.\",\"author\":\"Daniel K.\",\"role\":\"Gewerbe \\u00b7 Berlin-Kreuzberg\",\"avatar_url\":null,\"rating\":5},{\"quote\":\"Mein Fl\\u00fcgel kam dank Spezialtransport ohne einen Kratzer an. Faires Festpreis-Angebot und ein eingespieltes Team. Klare Empfehlung!\",\"author\":\"Mehmet Y.\",\"role\":\"Spezialtransport \\u00b7 Berlin \\u2192 M\\u00fcnchen\",\"avatar_url\":null,\"rating\":5}]}', '2026-06-06 01:35:31', '2026-06-06 01:35:31'),
(290, 145, 'en', '{\"heading\":\"Erfolgsgeschichten: Was unsere Kunden sagen\",\"badge\":\"Moovato ist mit 4,9 \\/ 5 aus \\u00fcber 1.200 Google-Bewertungen ausgezeichnet\",\"rating_value\":\"4,9\",\"rating_label\":\"Sternebewertung auf Google\",\"rating_sub\":\"1.200+ erfolgreiche Umz\\u00fcge in Berlin & Umgebung\",\"cta_label\":\"Jetzt bewerten\",\"cta_url\":\"#\",\"testimonials\":[{\"quote\":\"Unser Privatumzug lief absolut reibungslos \\u2013 p\\u00fcnktlich, freundlich und sorgf\\u00e4ltig. Nichts ist zu Bruch gegangen.\",\"author\":\"Sarah M.\",\"role\":\"Privat \\u00b7 Berlin-Mitte\",\"avatar_url\":null,\"rating\":5},{\"quote\":\"Unser B\\u00fcroumzug am Wochenende war perfekt organisiert. Am Montag konnten wir direkt weiterarbeiten.\",\"author\":\"Daniel K.\",\"role\":\"Gewerbe \\u00b7 Berlin-Kreuzberg\",\"avatar_url\":null,\"rating\":5},{\"quote\":\"Mein Fl\\u00fcgel kam dank Spezialtransport ohne einen Kratzer an. Faires Festpreis-Angebot und ein eingespieltes Team. Klare Empfehlung!\",\"author\":\"Mehmet Y.\",\"role\":\"Spezialtransport \\u00b7 Berlin \\u2192 M\\u00fcnchen\",\"avatar_url\":null,\"rating\":5}]}', '2026-06-06 01:35:31', '2026-06-06 01:35:31'),
(291, 146, 'de', '{\"vertical_label\":\"Umzugsservice Berlin\",\"image_alt\":\"Moovato Umzugswagen vor einem Berliner Altbau\",\"eyebrow\":\"Check FAQ\",\"heading_lead\":\"H\\u00e4ufig gestellte\",\"heading_highlight\":\"Fragen\",\"heading_tail\":\"rund um Ihren Umzug.\",\"items\":[{\"question\":\"Welche Umz\\u00fcge f\\u00fchrt Moovato durch?\",\"answer\":\"Wir bieten Privatumzug, Gewerbeumzug, Fernumzug und Spezialtransport an \\u2013 von der Wohnung \\u00fcber das B\\u00fcro bis zum sicheren Transport empfindlicher G\\u00fcter, alles ab Berlin.\"},{\"question\":\"Wie schnell erhalte ich ein Angebot?\",\"answer\":\"Nach Ihrer Anfrage erhalten Sie innerhalb von 24 Stunden ein kostenloses und unverbindliches Festpreis-Angebot von unserem Berliner Team.\"},{\"question\":\"Sind meine M\\u00f6bel w\\u00e4hrend des Umzugs versichert?\",\"answer\":\"Ja, alle Transporte sind versichert \\u2013 vom Privatumzug bis zum Spezialtransport. Auf Wunsch bieten wir zus\\u00e4tzlichen Schutz f\\u00fcr besonders wertvolle Gegenst\\u00e4nde an.\"},{\"question\":\"In welchen Gebieten ist Moovato t\\u00e4tig?\",\"answer\":\"Wir sind in ganz Berlin und Umgebung f\\u00fcr Sie da \\u2013 und \\u00fcbernehmen mit unserem Fernumzug auf Anfrage auch deutschlandweite Umz\\u00fcge.\"}]}', '2026-06-06 01:35:31', '2026-06-06 01:35:31'),
(292, 146, 'en', '{\"vertical_label\":\"Umzugsservice Berlin\",\"image_alt\":\"Moovato Umzugswagen vor einem Berliner Altbau\",\"eyebrow\":\"Check FAQ\",\"heading_lead\":\"H\\u00e4ufig gestellte\",\"heading_highlight\":\"Fragen\",\"heading_tail\":\"rund um Ihren Umzug.\",\"items\":[{\"question\":\"Welche Umz\\u00fcge f\\u00fchrt Moovato durch?\",\"answer\":\"Wir bieten Privatumzug, Gewerbeumzug, Fernumzug und Spezialtransport an \\u2013 von der Wohnung \\u00fcber das B\\u00fcro bis zum sicheren Transport empfindlicher G\\u00fcter, alles ab Berlin.\"},{\"question\":\"Wie schnell erhalte ich ein Angebot?\",\"answer\":\"Nach Ihrer Anfrage erhalten Sie innerhalb von 24 Stunden ein kostenloses und unverbindliches Festpreis-Angebot von unserem Berliner Team.\"},{\"question\":\"Sind meine M\\u00f6bel w\\u00e4hrend des Umzugs versichert?\",\"answer\":\"Ja, alle Transporte sind versichert \\u2013 vom Privatumzug bis zum Spezialtransport. Auf Wunsch bieten wir zus\\u00e4tzlichen Schutz f\\u00fcr besonders wertvolle Gegenst\\u00e4nde an.\"},{\"question\":\"In welchen Gebieten ist Moovato t\\u00e4tig?\",\"answer\":\"Wir sind in ganz Berlin und Umgebung f\\u00fcr Sie da \\u2013 und \\u00fcbernehmen mit unserem Fernumzug auf Anfrage auch deutschlandweite Umz\\u00fcge.\"}]}', '2026-06-06 01:35:31', '2026-06-06 01:35:31'),
(293, 147, 'de', '{\"eyebrow\":\"News & Blog\",\"heading\":\"Aktuelles & Tipps rund um Ihren Umzug\",\"subheading\":null,\"read_more_label\":\"Mehr lesen\",\"cta_label\":\"Alle Beitr\\u00e4ge ansehen\",\"cta_url\":\"\\/blog\"}', '2026-06-06 01:35:31', '2026-06-06 01:35:31'),
(294, 147, 'en', '{\"eyebrow\":\"News & Blog\",\"heading\":\"Aktuelles & Tipps rund um Ihren Umzug\",\"subheading\":null,\"read_more_label\":\"Mehr lesen\",\"cta_label\":\"Alle Beitr\\u00e4ge ansehen\",\"cta_url\":\"\\/blog\"}', '2026-06-06 01:35:31', '2026-06-06 01:35:31'),
(297, 149, 'de', '{\"eyebrow\":\"Einsatzgebiete\",\"heading\":\"In jedem Berliner Bezirk f\\u00fcr Sie da\",\"subheading\":\"Von Mitte bis K\\u00f6penick \\u2013 Moovato \\u00fcbernimmt Ihren Umzug in ganz Berlin. Fahren Sie \\u00fcber die Bezirke, um mehr zu erfahren.\"}', '2026-06-06 01:56:58', '2026-06-06 01:56:58'),
(298, 149, 'en', '{\"eyebrow\":\"Einsatzgebiete\",\"heading\":\"In jedem Berliner Bezirk f\\u00fcr Sie da\",\"subheading\":\"Von Mitte bis K\\u00f6penick \\u2013 Moovato \\u00fcbernimmt Ihren Umzug in ganz Berlin. Fahren Sie \\u00fcber die Bezirke, um mehr zu erfahren.\"}', '2026-06-06 01:56:58', '2026-06-06 01:56:58'),
(299, 150, 'de', '{\"badge\":\"Moovato Umzugsservice \\u00b7 Berlin\",\"title_lead\":\"Dein modernes & effizientes\",\"title_highlight\":\"UMZUGS\",\"title_tail\":\"Unternehmen in Berlin\",\"image_alt\":\"Moovato Mover\",\"features\":[\"Festpreisgarantie\",\"Versichert & gepr\\u00fcft\",\"P\\u00fcnktlich & zuverl\\u00e4ssig\",\"Erfahrene Umzugsprofis\"],\"primary_label\":\"Angebot anfordern\",\"primary_url\":\"#angebot\",\"secondary_label\":\"Unsere Leistungen\",\"secondary_url\":\"#leistungen\",\"pills\":[{\"icon\":\"Home\",\"label\":\"Privatumzug\"},{\"icon\":\"Briefcase\",\"label\":\"Gewerbeumzug\"},{\"icon\":\"Truck\",\"label\":\"Fernumzug\"},{\"icon\":\"Package\",\"label\":\"Spezialtransport\"}],\"avatars\":[\"M\",\"T\",\"A\"],\"trust_title\":\"4,9 \\u2605 \\u00b7 1.200+ Umz\\u00fcge\",\"trust_subtitle\":\"in Berlin durchgef\\u00fchrt\"}', '2026-06-24 02:12:44', '2026-06-24 02:12:44'),
(300, 150, 'en', '{\"badge\":\"Moovato Umzugsservice \\u00b7 Berlin\",\"title_lead\":\"Dein modernes & effizientes\",\"title_highlight\":\"UMZUGS\",\"title_tail\":\"Unternehmen in Berlin\",\"image_alt\":\"Moovato Mover\",\"features\":[\"Festpreisgarantie\",\"Versichert & gepr\\u00fcft\",\"P\\u00fcnktlich & zuverl\\u00e4ssig\",\"Erfahrene Umzugsprofis\"],\"primary_label\":\"Angebot anfordern\",\"primary_url\":\"#angebot\",\"secondary_label\":\"Unsere Leistungen\",\"secondary_url\":\"#leistungen\",\"pills\":[{\"icon\":\"Home\",\"label\":\"Privatumzug\"},{\"icon\":\"Briefcase\",\"label\":\"Gewerbeumzug\"},{\"icon\":\"Truck\",\"label\":\"Fernumzug\"},{\"icon\":\"Package\",\"label\":\"Spezialtransport\"}],\"avatars\":[\"M\",\"T\",\"A\"],\"trust_title\":\"4,9 \\u2605 \\u00b7 1.200+ Umz\\u00fcge\",\"trust_subtitle\":\"in Berlin durchgef\\u00fchrt\"}', '2026-06-24 02:12:44', '2026-06-24 02:12:44'),
(301, 151, 'de', '{\"stats\":[{\"value\":\"1.200+\",\"line1\":\"Umz\\u00fcge in Berlin\",\"line2\":\"erfolgreich durchgef\\u00fchrt\"},{\"value\":\"4,9 \\u2605\",\"line1\":\"Google Bewertung\",\"line2\":\"von zufriedenen Kunden\"},{\"value\":\"100%\",\"line1\":\"Festpreisgarantie\",\"line2\":\"ohne versteckte Kosten\"}],\"badge_text\":\"MOOVATO \\u00b7 UMZUG \\u00b7 BERLIN \\u00b7\",\"badge_icon\":\"ArrowUpRight\"}', '2026-06-24 02:12:44', '2026-06-24 02:12:44'),
(302, 151, 'en', '{\"stats\":[{\"value\":\"1.200+\",\"line1\":\"Umz\\u00fcge in Berlin\",\"line2\":\"erfolgreich durchgef\\u00fchrt\"},{\"value\":\"4,9 \\u2605\",\"line1\":\"Google Bewertung\",\"line2\":\"von zufriedenen Kunden\"},{\"value\":\"100%\",\"line1\":\"Festpreisgarantie\",\"line2\":\"ohne versteckte Kosten\"}],\"badge_text\":\"MOOVATO \\u00b7 UMZUG \\u00b7 BERLIN \\u00b7\",\"badge_icon\":\"ArrowUpRight\"}', '2026-06-24 02:12:44', '2026-06-24 02:12:44'),
(303, 152, 'de', '{\"items\":[\"Mitte\",\"Kreuzberg\",\"Charlottenburg\",\"Prenzlauer Berg\",\"Neuk\\u00f6lln\",\"Friedrichshain\",\"Sch\\u00f6neberg\",\"Spandau\",\"Steglitz\",\"Pankow\",\"Privat\",\"Gewerbe\",\"Fernumzug\",\"Spezialtransport\"]}', '2026-06-24 02:12:44', '2026-06-24 02:12:44'),
(304, 152, 'en', '{\"items\":[\"Mitte\",\"Kreuzberg\",\"Charlottenburg\",\"Prenzlauer Berg\",\"Neuk\\u00f6lln\",\"Friedrichshain\",\"Sch\\u00f6neberg\",\"Spandau\",\"Steglitz\",\"Pankow\",\"Privat\",\"Gewerbe\",\"Fernumzug\",\"Spezialtransport\"]}', '2026-06-24 02:12:44', '2026-06-24 02:12:44'),
(305, 153, 'de', '{\"eyebrow\":\"Umzugsformular\",\"heading\":\"Kostenloses Angebot in 60 Sekunden\",\"lead\":\"Ein paar Angaben gen\\u00fcgen. Wir berechnen Ihren Festpreis und melden uns innerhalb von 24 Stunden.\",\"benefits\":[\"Kostenlos & unverbindlich\",\"Festpreisgarantie ohne versteckte Kosten\",\"Antwort innerhalb von 24 Stunden\",\"Versicherte Transporte in ganz Berlin\"],\"form_title\":\"Jetzt Festpreis anfordern\",\"form_subtitle\":\"Schnell, kostenlos und unverbindlich.\",\"success_title\":\"Vielen Dank!\",\"success_text\":\"Ihre Anfrage ist bei uns eingegangen. Wir melden uns innerhalb von 24 Stunden mit Ihrem kostenlosen Festpreis-Angebot.\"}', '2026-06-24 02:12:44', '2026-06-24 02:12:44'),
(306, 153, 'en', '{\"eyebrow\":\"Umzugsformular\",\"heading\":\"Kostenloses Angebot in 60 Sekunden\",\"lead\":\"Ein paar Angaben gen\\u00fcgen. Wir berechnen Ihren Festpreis und melden uns innerhalb von 24 Stunden.\",\"benefits\":[\"Kostenlos & unverbindlich\",\"Festpreisgarantie ohne versteckte Kosten\",\"Antwort innerhalb von 24 Stunden\",\"Versicherte Transporte in ganz Berlin\"],\"form_title\":\"Jetzt Festpreis anfordern\",\"form_subtitle\":\"Schnell, kostenlos und unverbindlich.\",\"success_title\":\"Vielen Dank!\",\"success_text\":\"Ihre Anfrage ist bei uns eingegangen. Wir melden uns innerhalb von 24 Stunden mit Ihrem kostenlosen Festpreis-Angebot.\"}', '2026-06-24 02:12:44', '2026-06-24 02:12:44'),
(307, 154, 'de', '{\"eyebrow\":\"Unsere Leistungen\",\"heading\":\"Umzugsservices f\\u00fcr jeden Bedarf\",\"items\":[{\"icon\":\"Home\",\"title\":\"Privat\",\"description\":\"Stressfreier Privatumzug in Berlin \\u2013 von der Einzimmerwohnung bis zum Familienhaus, sorgf\\u00e4ltig geplant und zuverl\\u00e4ssig durchgef\\u00fchrt.\"},{\"icon\":\"Building2\",\"title\":\"Gewerbe\",\"description\":\"B\\u00fcro- und Firmenumz\\u00fcge mit minimaler Ausfallzeit \\u2013 wir bringen Ihr Unternehmen strukturiert an den neuen Standort.\"},{\"icon\":\"Route\",\"title\":\"Fernumzug\",\"description\":\"Deutschland- und europaweite Fernumz\\u00fcge ab Berlin \\u2013 sicher verpackt, versichert transportiert und p\\u00fcnktlich geliefert.\"},{\"icon\":\"PackageOpen\",\"title\":\"Spezialtransport\",\"description\":\"Klaviere, Antiquit\\u00e4ten und empfindliche G\\u00fcter \\u2013 unser Spezialtransport bringt auch das Au\\u00dfergew\\u00f6hnliche sicher ans Ziel.\"}]}', '2026-06-24 02:12:44', '2026-06-24 02:12:44'),
(308, 154, 'en', '{\"eyebrow\":\"Unsere Leistungen\",\"heading\":\"Umzugsservices f\\u00fcr jeden Bedarf\",\"items\":[{\"icon\":\"Home\",\"title\":\"Privat\",\"description\":\"Stressfreier Privatumzug in Berlin \\u2013 von der Einzimmerwohnung bis zum Familienhaus, sorgf\\u00e4ltig geplant und zuverl\\u00e4ssig durchgef\\u00fchrt.\"},{\"icon\":\"Building2\",\"title\":\"Gewerbe\",\"description\":\"B\\u00fcro- und Firmenumz\\u00fcge mit minimaler Ausfallzeit \\u2013 wir bringen Ihr Unternehmen strukturiert an den neuen Standort.\"},{\"icon\":\"Route\",\"title\":\"Fernumzug\",\"description\":\"Deutschland- und europaweite Fernumz\\u00fcge ab Berlin \\u2013 sicher verpackt, versichert transportiert und p\\u00fcnktlich geliefert.\"},{\"icon\":\"PackageOpen\",\"title\":\"Spezialtransport\",\"description\":\"Klaviere, Antiquit\\u00e4ten und empfindliche G\\u00fcter \\u2013 unser Spezialtransport bringt auch das Au\\u00dfergew\\u00f6hnliche sicher ans Ziel.\"}]}', '2026-06-24 02:12:44', '2026-06-24 02:12:44'),
(309, 155, 'de', '{\"eyebrow\":\"In 4 Schritten\",\"heading\":\"So einfach l\\u00e4uft Ihr Umzug\",\"steps\":[{\"icon\":\"ClipboardList\",\"title\":\"Formular ausf\\u00fcllen\",\"description\":\"Teilen Sie uns in 60 Sekunden die wichtigsten Eckdaten zu Ihrem Umzug mit.\"},{\"icon\":\"Tag\",\"title\":\"Angebot erhalten\",\"description\":\"Sie bekommen innerhalb von 24 Stunden Ihren transparenten Festpreis.\"},{\"icon\":\"CalendarCheck\",\"title\":\"Termin buchen\",\"description\":\"W\\u00e4hlen Sie Ihren Wunschtermin \\u2013 den Rest \\u00fcbernehmen wir f\\u00fcr Sie.\"},{\"icon\":\"Truck\",\"title\":\"Umzug genie\\u00dfen\",\"description\":\"Unser Team packt, transportiert und baut auf. Sie lehnen sich entspannt zur\\u00fcck.\"}]}', '2026-06-24 02:12:44', '2026-06-24 02:12:44'),
(310, 155, 'en', '{\"eyebrow\":\"In 4 Schritten\",\"heading\":\"So einfach l\\u00e4uft Ihr Umzug\",\"steps\":[{\"icon\":\"ClipboardList\",\"title\":\"Formular ausf\\u00fcllen\",\"description\":\"Teilen Sie uns in 60 Sekunden die wichtigsten Eckdaten zu Ihrem Umzug mit.\"},{\"icon\":\"Tag\",\"title\":\"Angebot erhalten\",\"description\":\"Sie bekommen innerhalb von 24 Stunden Ihren transparenten Festpreis.\"},{\"icon\":\"CalendarCheck\",\"title\":\"Termin buchen\",\"description\":\"W\\u00e4hlen Sie Ihren Wunschtermin \\u2013 den Rest \\u00fcbernehmen wir f\\u00fcr Sie.\"},{\"icon\":\"Truck\",\"title\":\"Umzug genie\\u00dfen\",\"description\":\"Unser Team packt, transportiert und baut auf. Sie lehnen sich entspannt zur\\u00fcck.\"}]}', '2026-06-24 02:12:44', '2026-06-24 02:12:44'),
(311, 156, 'de', '{\"eyebrow\":\"Warum Moovato\",\"heading\":\"Darum vertraut Berlin auf Moovato\",\"subheading\":\"Tausende zufriedene Kundinnen und Kunden setzen bei ihrem Umzug auf unseren Service \\u2013 aus gutem Grund.\",\"image_alt\":\"Moovato Umzugsteam bei der Arbeit in Berlin\",\"cards\":[{\"icon\":\"ShieldCheck\",\"title\":\"Festpreisgarantie\",\"description\":\"Transparente Festpreise ohne versteckte Kosten \\u2013 Sie wissen vorab genau, was Ihr Umzug in Berlin kostet.\"},{\"icon\":\"BadgeCheck\",\"title\":\"Versichert & gepr\\u00fcft\",\"description\":\"Ihr Hab und Gut ist bei uns umfassend versichert. Geschultes Personal und gepr\\u00fcfte Ausr\\u00fcstung sorgen f\\u00fcr Sicherheit.\"},{\"icon\":\"Users\",\"title\":\"Erfahrenes Team\",\"description\":\"Unsere Umzugsprofis bringen jahrelange Erfahrung mit und behandeln Ihr Inventar mit gr\\u00f6\\u00dfter Sorgfalt.\"},{\"icon\":\"Clock\",\"title\":\"P\\u00fcnktlich & zuverl\\u00e4ssig\",\"description\":\"Wir halten Termine ein und arbeiten effizient \\u2013 damit Ihr Umzugstag in Berlin reibungslos verl\\u00e4uft.\"},{\"icon\":\"Sparkles\",\"title\":\"Rundum-sorglos-Service\",\"description\":\"Von der Planung \\u00fcber das Verpacken bis zur M\\u00f6belmontage \\u2013 Ihren kompletten Umzug erhalten Sie aus einer Hand.\"}]}', '2026-06-24 02:12:44', '2026-06-24 02:12:44'),
(312, 156, 'en', '{\"eyebrow\":\"Warum Moovato\",\"heading\":\"Darum vertraut Berlin auf Moovato\",\"subheading\":\"Tausende zufriedene Kundinnen und Kunden setzen bei ihrem Umzug auf unseren Service \\u2013 aus gutem Grund.\",\"image_alt\":\"Moovato Umzugsteam bei der Arbeit in Berlin\",\"cards\":[{\"icon\":\"ShieldCheck\",\"title\":\"Festpreisgarantie\",\"description\":\"Transparente Festpreise ohne versteckte Kosten \\u2013 Sie wissen vorab genau, was Ihr Umzug in Berlin kostet.\"},{\"icon\":\"BadgeCheck\",\"title\":\"Versichert & gepr\\u00fcft\",\"description\":\"Ihr Hab und Gut ist bei uns umfassend versichert. Geschultes Personal und gepr\\u00fcfte Ausr\\u00fcstung sorgen f\\u00fcr Sicherheit.\"},{\"icon\":\"Users\",\"title\":\"Erfahrenes Team\",\"description\":\"Unsere Umzugsprofis bringen jahrelange Erfahrung mit und behandeln Ihr Inventar mit gr\\u00f6\\u00dfter Sorgfalt.\"},{\"icon\":\"Clock\",\"title\":\"P\\u00fcnktlich & zuverl\\u00e4ssig\",\"description\":\"Wir halten Termine ein und arbeiten effizient \\u2013 damit Ihr Umzugstag in Berlin reibungslos verl\\u00e4uft.\"},{\"icon\":\"Sparkles\",\"title\":\"Rundum-sorglos-Service\",\"description\":\"Von der Planung \\u00fcber das Verpacken bis zur M\\u00f6belmontage \\u2013 Ihren kompletten Umzug erhalten Sie aus einer Hand.\"}]}', '2026-06-24 02:12:44', '2026-06-24 02:12:44'),
(313, 157, 'de', '{\"eyebrow\":\"Einsatzgebiete\",\"heading\":\"In jedem Berliner Bezirk f\\u00fcr Sie da\",\"subheading\":\"Von Mitte bis K\\u00f6penick \\u2013 Moovato \\u00fcbernimmt Ihren Umzug in ganz Berlin. Fahren Sie \\u00fcber die Bezirke, um mehr zu erfahren.\"}', '2026-06-24 02:12:44', '2026-06-24 02:12:44'),
(314, 157, 'en', '{\"eyebrow\":\"Einsatzgebiete\",\"heading\":\"In jedem Berliner Bezirk f\\u00fcr Sie da\",\"subheading\":\"Von Mitte bis K\\u00f6penick \\u2013 Moovato \\u00fcbernimmt Ihren Umzug in ganz Berlin. Fahren Sie \\u00fcber die Bezirke, um mehr zu erfahren.\"}', '2026-06-24 02:12:44', '2026-06-24 02:12:44'),
(315, 158, 'de', '{\"eyebrow\":\"Warum Moovato\",\"heading\":\"Moovato im Vergleich\",\"tabs\":[{\"label\":\"Preisvergleich\",\"mode\":\"value\",\"col_left\":\"Andere Anbieter\",\"col_right\":\"Moovato\",\"use_logo\":true,\"rows\":[{\"label\":\"Privatumzug (2-Zimmer-Wohnung in Berlin)\",\"left\":\"ab 890 \\u20ac\",\"right\":\"ab 540 \\u20ac\"},{\"label\":\"Gewerbeumzug (bis 10 Arbeitspl\\u00e4tze)\",\"left\":\"ab 2.400 \\u20ac\",\"right\":\"ab 1.690 \\u20ac\"},{\"label\":\"Fernumzug innerhalb Deutschlands\",\"left\":\"ab 1.900 \\u20ac\",\"right\":\"ab 1.290 \\u20ac\"},{\"label\":\"Spezialtransport (Klavier, Tresor)\",\"left\":\"ab 320 \\u20ac\",\"right\":\"ab 190 \\u20ac\"},{\"label\":\"Anfahrt innerhalb Berlins\",\"left\":\"auf Anfrage\",\"right\":\"inklusive\"},{\"label\":\"Versteckte Zusatzkosten\",\"left\":\"m\\u00f6glich\",\"right\":\"keine\"}]},{\"label\":\"Leistungsvergleich\",\"mode\":\"check\",\"col_left\":\"Kein Vergleich\",\"col_right\":\"Moovato\",\"use_logo\":true,\"rows\":[{\"label\":\"Preistransparenz\",\"left\":false,\"right\":true},{\"label\":\"Festpreisgarantie\",\"left\":false,\"right\":true},{\"label\":\"Gepr\\u00fcfte Umzugsteams\",\"left\":false,\"right\":true},{\"label\":\"Angebot innerhalb 24 Stunden\",\"left\":false,\"right\":true},{\"label\":\"Pers\\u00f6nliche Beratung\",\"left\":false,\"right\":true},{\"label\":\"Kostenloses Angebot anfordern\",\"left\":false,\"right\":true},{\"label\":\"Bis zu 40% g\\u00fcnstiger\",\"left\":false,\"right\":true}]}]}', '2026-06-24 02:12:44', '2026-06-24 02:12:44'),
(316, 158, 'en', '{\"eyebrow\":\"Warum Moovato\",\"heading\":\"Moovato im Vergleich\",\"tabs\":[{\"label\":\"Preisvergleich\",\"mode\":\"value\",\"col_left\":\"Andere Anbieter\",\"col_right\":\"Moovato\",\"use_logo\":true,\"rows\":[{\"label\":\"Privatumzug (2-Zimmer-Wohnung in Berlin)\",\"left\":\"ab 890 \\u20ac\",\"right\":\"ab 540 \\u20ac\"},{\"label\":\"Gewerbeumzug (bis 10 Arbeitspl\\u00e4tze)\",\"left\":\"ab 2.400 \\u20ac\",\"right\":\"ab 1.690 \\u20ac\"},{\"label\":\"Fernumzug innerhalb Deutschlands\",\"left\":\"ab 1.900 \\u20ac\",\"right\":\"ab 1.290 \\u20ac\"},{\"label\":\"Spezialtransport (Klavier, Tresor)\",\"left\":\"ab 320 \\u20ac\",\"right\":\"ab 190 \\u20ac\"},{\"label\":\"Anfahrt innerhalb Berlins\",\"left\":\"auf Anfrage\",\"right\":\"inklusive\"},{\"label\":\"Versteckte Zusatzkosten\",\"left\":\"m\\u00f6glich\",\"right\":\"keine\"}]},{\"label\":\"Leistungsvergleich\",\"mode\":\"check\",\"col_left\":\"Kein Vergleich\",\"col_right\":\"Moovato\",\"use_logo\":true,\"rows\":[{\"label\":\"Preistransparenz\",\"left\":false,\"right\":true},{\"label\":\"Festpreisgarantie\",\"left\":false,\"right\":true},{\"label\":\"Gepr\\u00fcfte Umzugsteams\",\"left\":false,\"right\":true},{\"label\":\"Angebot innerhalb 24 Stunden\",\"left\":false,\"right\":true},{\"label\":\"Pers\\u00f6nliche Beratung\",\"left\":false,\"right\":true},{\"label\":\"Kostenloses Angebot anfordern\",\"left\":false,\"right\":true},{\"label\":\"Bis zu 40% g\\u00fcnstiger\",\"left\":false,\"right\":true}]}]}', '2026-06-24 02:12:44', '2026-06-24 02:12:44'),
(317, 159, 'de', '{\"heading\":\"Umzugsunternehmen in Ihrer N\\u00e4he\",\"subheading\":\"Diese gepr\\u00fcften Umzugspartner haben \\u00fcber Moovato eine Umzugsanfrage erhalten. Vergleichen Sie Bewertungen, Leistungen und holen Sie kostenlos Ihr Angebot ein.\",\"all_label\":\"Alle Dienstleistungen\",\"score_label\":\"Bewertungen\",\"request_label\":\"Verf\\u00fcgbarkeit anfragen\",\"quote_label\":\"Angebot einholen\"}', '2026-06-24 02:12:44', '2026-06-24 02:12:44'),
(318, 159, 'en', '{\"heading\":\"Umzugsunternehmen in Ihrer N\\u00e4he\",\"subheading\":\"Diese gepr\\u00fcften Umzugspartner haben \\u00fcber Moovato eine Umzugsanfrage erhalten. Vergleichen Sie Bewertungen, Leistungen und holen Sie kostenlos Ihr Angebot ein.\",\"all_label\":\"Alle Dienstleistungen\",\"score_label\":\"Bewertungen\",\"request_label\":\"Verf\\u00fcgbarkeit anfragen\",\"quote_label\":\"Angebot einholen\"}', '2026-06-24 02:12:44', '2026-06-24 02:12:44'),
(319, 160, 'de', '{\"eyebrow\":\"Vertrauen & Qualit\\u00e4t\",\"heading\":\"Unsere Partner & Zertifikate\",\"subheading\":\"Moovato arbeitet mit etablierten Partnern zusammen und erf\\u00fcllt h\\u00f6chste Qualit\\u00e4tsstandards f\\u00fcr Ihren Umzug in Berlin.\",\"partners_title\":\"Starke Partner an unserer Seite\",\"certificates_title\":\"Gepr\\u00fcft & zertifiziert\"}', '2026-06-24 02:12:44', '2026-06-24 02:12:44'),
(320, 160, 'en', '{\"eyebrow\":\"Vertrauen & Qualit\\u00e4t\",\"heading\":\"Unsere Partner & Zertifikate\",\"subheading\":\"Moovato arbeitet mit etablierten Partnern zusammen und erf\\u00fcllt h\\u00f6chste Qualit\\u00e4tsstandards f\\u00fcr Ihren Umzug in Berlin.\",\"partners_title\":\"Starke Partner an unserer Seite\",\"certificates_title\":\"Gepr\\u00fcft & zertifiziert\"}', '2026-06-24 02:12:44', '2026-06-24 02:12:44'),
(321, 161, 'de', '{\"heading\":\"Warum Moovato?\",\"features\":[\"Festpreisgarantie\",\"Kostenlose Beratung\",\"Versichert & gepr\\u00fcft\",\"Erfahrene Umzugsprofis\"],\"button_label\":\"Mehr erfahren\",\"button_url\":\"#leistungen\",\"badge_number\":\"24\",\"badge_unit\":\"Stunden\",\"badge_label\":\"Service\",\"call_label\":\"Rufen Sie an\",\"phone\":\"030 1234 5678\"}', '2026-06-24 02:12:44', '2026-06-24 02:12:44'),
(322, 161, 'en', '{\"heading\":\"Warum Moovato?\",\"features\":[\"Festpreisgarantie\",\"Kostenlose Beratung\",\"Versichert & gepr\\u00fcft\",\"Erfahrene Umzugsprofis\"],\"button_label\":\"Mehr erfahren\",\"button_url\":\"#leistungen\",\"badge_number\":\"24\",\"badge_unit\":\"Stunden\",\"badge_label\":\"Service\",\"call_label\":\"Rufen Sie an\",\"phone\":\"030 1234 5678\"}', '2026-06-24 02:12:44', '2026-06-24 02:12:44');
INSERT INTO `page_widget_translation` (`id`, `page_widget_id`, `lang`, `data`, `created_at`, `updated_at`) VALUES
(323, 162, 'de', '{\"heading\":\"Erfolgsgeschichten: Was unsere Kunden sagen\",\"badge\":\"Moovato ist mit 4,9 \\/ 5 aus \\u00fcber 1.200 Google-Bewertungen ausgezeichnet\",\"rating_value\":\"4,9\",\"rating_label\":\"Sternebewertung auf Google\",\"rating_sub\":\"1.200+ erfolgreiche Umz\\u00fcge in Berlin & Umgebung\",\"cta_label\":\"Jetzt bewerten\",\"cta_url\":\"#\",\"testimonials\":[{\"quote\":\"Unser Privatumzug lief absolut reibungslos \\u2013 p\\u00fcnktlich, freundlich und sorgf\\u00e4ltig. Nichts ist zu Bruch gegangen.\",\"author\":\"Sarah M.\",\"role\":\"Privat \\u00b7 Berlin-Mitte\",\"avatar_url\":null,\"rating\":5},{\"quote\":\"Unser B\\u00fcroumzug am Wochenende war perfekt organisiert. Am Montag konnten wir direkt weiterarbeiten.\",\"author\":\"Daniel K.\",\"role\":\"Gewerbe \\u00b7 Berlin-Kreuzberg\",\"avatar_url\":null,\"rating\":5},{\"quote\":\"Mein Fl\\u00fcgel kam dank Spezialtransport ohne einen Kratzer an. Faires Festpreis-Angebot und ein eingespieltes Team. Klare Empfehlung!\",\"author\":\"Mehmet Y.\",\"role\":\"Spezialtransport \\u00b7 Berlin \\u2192 M\\u00fcnchen\",\"avatar_url\":null,\"rating\":5}]}', '2026-06-24 02:12:44', '2026-06-24 02:12:44'),
(324, 162, 'en', '{\"heading\":\"Erfolgsgeschichten: Was unsere Kunden sagen\",\"badge\":\"Moovato ist mit 4,9 \\/ 5 aus \\u00fcber 1.200 Google-Bewertungen ausgezeichnet\",\"rating_value\":\"4,9\",\"rating_label\":\"Sternebewertung auf Google\",\"rating_sub\":\"1.200+ erfolgreiche Umz\\u00fcge in Berlin & Umgebung\",\"cta_label\":\"Jetzt bewerten\",\"cta_url\":\"#\",\"testimonials\":[{\"quote\":\"Unser Privatumzug lief absolut reibungslos \\u2013 p\\u00fcnktlich, freundlich und sorgf\\u00e4ltig. Nichts ist zu Bruch gegangen.\",\"author\":\"Sarah M.\",\"role\":\"Privat \\u00b7 Berlin-Mitte\",\"avatar_url\":null,\"rating\":5},{\"quote\":\"Unser B\\u00fcroumzug am Wochenende war perfekt organisiert. Am Montag konnten wir direkt weiterarbeiten.\",\"author\":\"Daniel K.\",\"role\":\"Gewerbe \\u00b7 Berlin-Kreuzberg\",\"avatar_url\":null,\"rating\":5},{\"quote\":\"Mein Fl\\u00fcgel kam dank Spezialtransport ohne einen Kratzer an. Faires Festpreis-Angebot und ein eingespieltes Team. Klare Empfehlung!\",\"author\":\"Mehmet Y.\",\"role\":\"Spezialtransport \\u00b7 Berlin \\u2192 M\\u00fcnchen\",\"avatar_url\":null,\"rating\":5}]}', '2026-06-24 02:12:44', '2026-06-24 02:12:44'),
(325, 163, 'de', '{\"vertical_label\":\"Umzugsservice Berlin\",\"image_alt\":\"Moovato Umzugswagen vor einem Berliner Altbau\",\"eyebrow\":\"Check FAQ\",\"heading_lead\":\"H\\u00e4ufig gestellte\",\"heading_highlight\":\"Fragen\",\"heading_tail\":\"rund um Ihren Umzug.\",\"items\":[{\"question\":\"Welche Umz\\u00fcge f\\u00fchrt Moovato durch?\",\"answer\":\"Wir bieten Privatumzug, Gewerbeumzug, Fernumzug und Spezialtransport an \\u2013 von der Wohnung \\u00fcber das B\\u00fcro bis zum sicheren Transport empfindlicher G\\u00fcter, alles ab Berlin.\"},{\"question\":\"Wie schnell erhalte ich ein Angebot?\",\"answer\":\"Nach Ihrer Anfrage erhalten Sie innerhalb von 24 Stunden ein kostenloses und unverbindliches Festpreis-Angebot von unserem Berliner Team.\"},{\"question\":\"Sind meine M\\u00f6bel w\\u00e4hrend des Umzugs versichert?\",\"answer\":\"Ja, alle Transporte sind versichert \\u2013 vom Privatumzug bis zum Spezialtransport. Auf Wunsch bieten wir zus\\u00e4tzlichen Schutz f\\u00fcr besonders wertvolle Gegenst\\u00e4nde an.\"},{\"question\":\"In welchen Gebieten ist Moovato t\\u00e4tig?\",\"answer\":\"Wir sind in ganz Berlin und Umgebung f\\u00fcr Sie da \\u2013 und \\u00fcbernehmen mit unserem Fernumzug auf Anfrage auch deutschlandweite Umz\\u00fcge.\"}]}', '2026-06-24 02:12:44', '2026-06-24 02:12:44'),
(326, 163, 'en', '{\"vertical_label\":\"Umzugsservice Berlin\",\"image_alt\":\"Moovato Umzugswagen vor einem Berliner Altbau\",\"eyebrow\":\"Check FAQ\",\"heading_lead\":\"H\\u00e4ufig gestellte\",\"heading_highlight\":\"Fragen\",\"heading_tail\":\"rund um Ihren Umzug.\",\"items\":[{\"question\":\"Welche Umz\\u00fcge f\\u00fchrt Moovato durch?\",\"answer\":\"Wir bieten Privatumzug, Gewerbeumzug, Fernumzug und Spezialtransport an \\u2013 von der Wohnung \\u00fcber das B\\u00fcro bis zum sicheren Transport empfindlicher G\\u00fcter, alles ab Berlin.\"},{\"question\":\"Wie schnell erhalte ich ein Angebot?\",\"answer\":\"Nach Ihrer Anfrage erhalten Sie innerhalb von 24 Stunden ein kostenloses und unverbindliches Festpreis-Angebot von unserem Berliner Team.\"},{\"question\":\"Sind meine M\\u00f6bel w\\u00e4hrend des Umzugs versichert?\",\"answer\":\"Ja, alle Transporte sind versichert \\u2013 vom Privatumzug bis zum Spezialtransport. Auf Wunsch bieten wir zus\\u00e4tzlichen Schutz f\\u00fcr besonders wertvolle Gegenst\\u00e4nde an.\"},{\"question\":\"In welchen Gebieten ist Moovato t\\u00e4tig?\",\"answer\":\"Wir sind in ganz Berlin und Umgebung f\\u00fcr Sie da \\u2013 und \\u00fcbernehmen mit unserem Fernumzug auf Anfrage auch deutschlandweite Umz\\u00fcge.\"}]}', '2026-06-24 02:12:44', '2026-06-24 02:12:44'),
(327, 164, 'de', '{\"eyebrow\":\"News & Blog\",\"heading\":\"Aktuelles & Tipps rund um Ihren Umzug\",\"subheading\":null,\"read_more_label\":\"Mehr lesen\",\"cta_label\":\"Alle Beitr\\u00e4ge ansehen\",\"cta_url\":\"\\/blog\"}', '2026-06-24 02:12:44', '2026-06-24 02:12:44'),
(328, 164, 'en', '{\"eyebrow\":\"News & Blog\",\"heading\":\"Aktuelles & Tipps rund um Ihren Umzug\",\"subheading\":null,\"read_more_label\":\"Mehr lesen\",\"cta_label\":\"Alle Beitr\\u00e4ge ansehen\",\"cta_url\":\"\\/blog\"}', '2026-06-24 02:12:44', '2026-06-24 02:12:44'),
(329, 165, 'de', '{\"badge\":\"Moovato Umzugsservice \\u00b7 Berlin\",\"title_lead\":\"Dein modernes & effizientes\",\"title_highlight\":\"UMZUGS\",\"title_tail\":\"Unternehmen in Berlin\",\"image_alt\":\"Moovato Mover\",\"features\":[\"Festpreisgarantie\",\"Versichert & gepr\\u00fcft\",\"P\\u00fcnktlich & zuverl\\u00e4ssig\",\"Erfahrene Umzugsprofis\"],\"primary_label\":\"Angebot anfordern\",\"primary_url\":\"#angebot\",\"secondary_label\":\"Unsere Leistungen\",\"secondary_url\":\"#leistungen\",\"pills\":[{\"icon\":\"Home\",\"label\":\"Privatumzug\"},{\"icon\":\"Briefcase\",\"label\":\"Gewerbeumzug\"},{\"icon\":\"Truck\",\"label\":\"Fernumzug\"},{\"icon\":\"Package\",\"label\":\"Spezialtransport\"}],\"avatars\":[\"M\",\"T\",\"A\"],\"trust_title\":\"4,9 \\u2605 \\u00b7 1.200+ Umz\\u00fcge\",\"trust_subtitle\":\"in Berlin durchgef\\u00fchrt\"}', '2026-06-25 02:02:19', '2026-06-25 02:02:19'),
(330, 165, 'en', '{\"badge\":\"Moovato Umzugsservice \\u00b7 Berlin\",\"title_lead\":\"Dein modernes & effizientes\",\"title_highlight\":\"UMZUGS\",\"title_tail\":\"Unternehmen in Berlin\",\"image_alt\":\"Moovato Mover\",\"features\":[\"Festpreisgarantie\",\"Versichert & gepr\\u00fcft\",\"P\\u00fcnktlich & zuverl\\u00e4ssig\",\"Erfahrene Umzugsprofis\"],\"primary_label\":\"Angebot anfordern\",\"primary_url\":\"#angebot\",\"secondary_label\":\"Unsere Leistungen\",\"secondary_url\":\"#leistungen\",\"pills\":[{\"icon\":\"Home\",\"label\":\"Privatumzug\"},{\"icon\":\"Briefcase\",\"label\":\"Gewerbeumzug\"},{\"icon\":\"Truck\",\"label\":\"Fernumzug\"},{\"icon\":\"Package\",\"label\":\"Spezialtransport\"}],\"avatars\":[\"M\",\"T\",\"A\"],\"trust_title\":\"4,9 \\u2605 \\u00b7 1.200+ Umz\\u00fcge\",\"trust_subtitle\":\"in Berlin durchgef\\u00fchrt\"}', '2026-06-25 02:02:19', '2026-06-25 02:02:19'),
(331, 166, 'de', '{\"stats\":[{\"value\":\"1.200+\",\"line1\":\"Umz\\u00fcge in Berlin\",\"line2\":\"erfolgreich durchgef\\u00fchrt\"},{\"value\":\"4,9 \\u2605\",\"line1\":\"Google Bewertung\",\"line2\":\"von zufriedenen Kunden\"},{\"value\":\"100%\",\"line1\":\"Festpreisgarantie\",\"line2\":\"ohne versteckte Kosten\"}],\"badge_text\":\"MOOVATO \\u00b7 UMZUG \\u00b7 BERLIN \\u00b7\",\"badge_icon\":\"ArrowUpRight\"}', '2026-06-25 02:02:19', '2026-06-25 02:02:19'),
(332, 166, 'en', '{\"stats\":[{\"value\":\"1.200+\",\"line1\":\"Umz\\u00fcge in Berlin\",\"line2\":\"erfolgreich durchgef\\u00fchrt\"},{\"value\":\"4,9 \\u2605\",\"line1\":\"Google Bewertung\",\"line2\":\"von zufriedenen Kunden\"},{\"value\":\"100%\",\"line1\":\"Festpreisgarantie\",\"line2\":\"ohne versteckte Kosten\"}],\"badge_text\":\"MOOVATO \\u00b7 UMZUG \\u00b7 BERLIN \\u00b7\",\"badge_icon\":\"ArrowUpRight\"}', '2026-06-25 02:02:19', '2026-06-25 02:02:19'),
(333, 167, 'de', '{\"badge\":\"Moovato Umzugsservice \\u00b7 Berlinfghfghfghfg\",\"title_lead\":\"Dein modernes & effizientes\",\"title_highlight\":\"UMZUGS\",\"title_tail\":\"Unternehmen in Berlin\",\"image_alt\":\"Moovato Mover\",\"features\":[\"Festpreisgarantie\",\"Versichert & gepr\\u00fcft\",\"P\\u00fcnktlich & zuverl\\u00e4ssig\",\"Erfahrene Umzugsprofis\"],\"primary_label\":\"Angebot anfordern\",\"primary_url\":\"#angebot\",\"secondary_label\":\"Unsere Leistungen\",\"secondary_url\":\"#leistungen\",\"pills\":[{\"icon\":\"Home\",\"label\":\"Privatumzug\"},{\"icon\":\"Briefcase\",\"label\":\"Gewerbeumzug\"},{\"icon\":\"Truck\",\"label\":\"Fernumzug\"},{\"icon\":\"Package\",\"label\":\"Spezialtransport\"}],\"avatars\":[\"M\",\"T\",\"A\"],\"trust_title\":\"4,9 \\u2605 \\u00b7 1.200+ Umz\\u00fcge\",\"trust_subtitle\":\"in Berlin durchgef\\u00fchrt\"}', '2026-06-25 04:33:54', '2026-06-25 04:35:48'),
(334, 167, 'en', '{\"badge\":\"Moovato Umzugsservice \\u00b7 Berlin\",\"title_lead\":\"Dein modernes & effizientes\",\"title_highlight\":\"UMZUGS\",\"title_tail\":\"Unternehmen in Berlin\",\"image_alt\":\"Moovato Mover\",\"features\":[\"Festpreisgarantie\",\"Versichert & gepr\\u00fcft\",\"P\\u00fcnktlich & zuverl\\u00e4ssig\",\"Erfahrene Umzugsprofis\"],\"primary_label\":\"Angebot anfordern\",\"primary_url\":\"#angebot\",\"secondary_label\":\"Unsere Leistungen\",\"secondary_url\":\"#leistungen\",\"pills\":[{\"icon\":\"Home\",\"label\":\"Privatumzug\"},{\"icon\":\"Briefcase\",\"label\":\"Gewerbeumzug\"},{\"icon\":\"Truck\",\"label\":\"Fernumzug\"},{\"icon\":\"Package\",\"label\":\"Spezialtransport\"}],\"avatars\":[\"M\",\"T\",\"A\"],\"trust_title\":\"4,9 \\u2605 \\u00b7 1.200+ Umz\\u00fcge\",\"trust_subtitle\":\"in Berlin durchgef\\u00fchrt\"}', '2026-06-25 04:33:54', '2026-06-25 04:33:54'),
(335, 168, 'de', '{\"badge\":\"Moovato Umzugsservice \\u00b7 Berlin\",\"title_lead\":\"Dein modernes & effizientes\",\"title_highlight\":\"UMZUGS\",\"title_tail\":\"Unternehmen in Berlin\",\"image_alt\":\"Moovato Mover\",\"features\":[\"Festpreisgarantie\",\"Versichert & gepr\\u00fcft\",\"P\\u00fcnktlich & zuverl\\u00e4ssig\",\"Erfahrene Umzugsprofis\"],\"primary_label\":\"Angebot anfordern\",\"primary_url\":\"#angebot\",\"secondary_label\":\"Unsere Leistungen\",\"secondary_url\":\"#leistungen\",\"pills\":[{\"icon\":\"Home\",\"label\":\"Privatumzug\"},{\"icon\":\"Briefcase\",\"label\":\"Gewerbeumzug\"},{\"icon\":\"Truck\",\"label\":\"Fernumzug\"},{\"icon\":\"Package\",\"label\":\"Spezialtransport\"}],\"avatars\":[\"M\",\"T\",\"A\"],\"trust_title\":\"4,9 \\u2605 \\u00b7 1.200+ Umz\\u00fcge\",\"trust_subtitle\":\"in Berlin durchgef\\u00fchrt\"}', '2026-06-25 06:29:02', '2026-06-25 06:29:02'),
(336, 168, 'en', '{\"badge\":\"Moovato Umzugsservice \\u00b7 Berlin\",\"title_lead\":\"Dein modernes & effizientes\",\"title_highlight\":\"UMZUGS\",\"title_tail\":\"Unternehmen in Berlin\",\"image_alt\":\"Moovato Mover\",\"features\":[\"Festpreisgarantie\",\"Versichert & gepr\\u00fcft\",\"P\\u00fcnktlich & zuverl\\u00e4ssig\",\"Erfahrene Umzugsprofis\"],\"primary_label\":\"Angebot anfordern\",\"primary_url\":\"#angebot\",\"secondary_label\":\"Unsere Leistungen\",\"secondary_url\":\"#leistungen\",\"pills\":[{\"icon\":\"Home\",\"label\":\"Privatumzug\"},{\"icon\":\"Briefcase\",\"label\":\"Gewerbeumzug\"},{\"icon\":\"Truck\",\"label\":\"Fernumzug\"},{\"icon\":\"Package\",\"label\":\"Spezialtransport\"}],\"avatars\":[\"M\",\"T\",\"A\"],\"trust_title\":\"4,9 \\u2605 \\u00b7 1.200+ Umz\\u00fcge\",\"trust_subtitle\":\"in Berlin durchgef\\u00fchrt\"}', '2026-06-25 06:29:02', '2026-06-25 06:29:02'),
(337, 169, 'de', '{\"crumbs\":[{\"label\":\"Startseite\",\"url\":\"\\/\"},{\"label\":\"\\u00dcber uns\",\"url\":null}],\"heading\":\"Vertrauensvolle Umzugs- und Entr\\u00fcmpelungsprofis in Berlinfgfdgdfg\",\"primary_label\":\"Kostenloses Angebot anfordern\",\"primary_url\":\"#angebot\",\"secondary_label\":\"Jetzt anrufen\",\"secondary_url\":\"tel:+4930123456\",\"points\":[\"Erfahrene Profis f\\u00fcr Umzug und Entr\\u00fcmpelung\",\"Engagierter, zuverl\\u00e4ssiger und stressfreier Service\",\"Kundenorientiert mit transparenter Kommunikation\",\"F\\u00fcr Privatkunden und Unternehmen mit Sorgfalt\"],\"image_alt\":\"Moovato Umzugsteam bei der Arbeit in Berlin\"}', '2026-06-25 06:29:40', '2026-06-25 06:29:40'),
(338, 169, 'en', '{\"crumbs\":[{\"label\":\"Startseite\",\"url\":\"\\/\"},{\"label\":\"\\u00dcber uns\",\"url\":null}],\"heading\":\"Vertrauensvolle Umzugs- und Entr\\u00fcmpelungsprofis in Berlin\",\"primary_label\":\"Kostenloses Angebot anfordern\",\"primary_url\":\"#angebot\",\"secondary_label\":\"Jetzt anrufen\",\"secondary_url\":\"tel:+4930123456\",\"points\":[\"Erfahrene Profis f\\u00fcr Umzug und Entr\\u00fcmpelung\",\"Engagierter, zuverl\\u00e4ssiger und stressfreier Service\",\"Kundenorientiert mit transparenter Kommunikation\",\"F\\u00fcr Privatkunden und Unternehmen mit Sorgfalt\"],\"image_alt\":\"Moovato Umzugsteam bei der Arbeit in Berlin\"}', '2026-06-25 06:29:40', '2026-06-25 06:29:40');

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `display_name` varchar(255) DEFAULT NULL,
  `group` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `guard_name`, `display_name`, `group`, `created_at`, `updated_at`) VALUES
(1, 'users.view', 'web', 'View users', 'Users', '2026-05-25 23:29:36', '2026-05-25 23:29:36'),
(2, 'users.create', 'web', 'Create users', 'Users', '2026-05-25 23:29:36', '2026-05-25 23:29:36'),
(3, 'users.update', 'web', 'Update users', 'Users', '2026-05-25 23:29:36', '2026-05-25 23:29:36'),
(4, 'users.delete', 'web', 'Delete users', 'Users', '2026-05-25 23:29:36', '2026-05-25 23:29:36'),
(5, 'users.ban', 'web', 'Ban / unban users', 'Users', '2026-05-25 23:29:36', '2026-05-25 23:29:36'),
(6, 'users.reset-password', 'web', 'Reset user passwords', 'Users', '2026-05-25 23:29:36', '2026-05-25 23:29:36'),
(7, 'roles.view', 'web', 'View roles', 'Roles', '2026-05-25 23:29:36', '2026-05-25 23:29:36'),
(8, 'roles.create', 'web', 'Create roles', 'Roles', '2026-05-25 23:29:36', '2026-05-25 23:29:36'),
(9, 'roles.update', 'web', 'Update roles', 'Roles', '2026-05-25 23:29:36', '2026-05-25 23:29:36'),
(10, 'roles.delete', 'web', 'Delete roles', 'Roles', '2026-05-25 23:29:36', '2026-05-25 23:29:36'),
(11, 'roles.assign', 'web', 'Assign roles to users', 'Roles', '2026-05-25 23:29:36', '2026-05-25 23:29:36'),
(12, 'pages.view', 'web', 'View pages', 'Pages', '2026-05-25 23:29:36', '2026-05-25 23:29:36'),
(13, 'pages.create', 'web', 'Create pages', 'Pages', '2026-05-25 23:29:36', '2026-05-25 23:29:36'),
(14, 'pages.update', 'web', 'Update pages', 'Pages', '2026-05-25 23:29:36', '2026-05-25 23:29:36'),
(15, 'pages.delete', 'web', 'Delete pages', 'Pages', '2026-05-25 23:29:36', '2026-05-25 23:29:36'),
(16, 'pages.publish', 'web', 'Publish / unpublish pages', 'Pages', '2026-05-25 23:29:36', '2026-05-25 23:29:36'),
(17, 'blog.view', 'web', 'View blog posts', 'Blog', '2026-05-25 23:29:36', '2026-05-25 23:29:36'),
(18, 'blog.create', 'web', 'Create blog posts', 'Blog', '2026-05-25 23:29:36', '2026-05-25 23:29:36'),
(19, 'blog.update', 'web', 'Update blog posts', 'Blog', '2026-05-25 23:29:36', '2026-05-25 23:29:36'),
(20, 'blog.delete', 'web', 'Delete blog posts', 'Blog', '2026-05-25 23:29:36', '2026-05-25 23:29:36'),
(21, 'blog.publish', 'web', 'Publish / unpublish posts', 'Blog', '2026-05-25 23:29:36', '2026-05-25 23:29:36'),
(22, 'media.view', 'web', 'Browse media', 'Media', '2026-05-25 23:29:36', '2026-05-25 23:29:36'),
(23, 'media.upload', 'web', 'Upload files', 'Media', '2026-05-25 23:29:36', '2026-05-25 23:29:36'),
(24, 'media.delete', 'web', 'Delete media', 'Media', '2026-05-25 23:29:36', '2026-05-25 23:29:36'),
(25, 'settings.languages', 'web', 'Manage languages', 'Settings', '2026-05-25 23:29:36', '2026-05-25 23:29:36'),
(26, 'settings.activity', 'web', 'View activity log', 'Settings', '2026-05-25 23:29:36', '2026-05-25 23:29:36'),
(27, 'menus.view', 'web', 'View menus', 'Menus', '2026-05-29 00:36:34', '2026-05-29 00:36:34'),
(28, 'menus.create', 'web', 'Create menu items', 'Menus', '2026-05-29 00:36:34', '2026-05-29 00:36:34'),
(29, 'menus.update', 'web', 'Update menu items', 'Menus', '2026-05-29 00:36:34', '2026-05-29 00:36:34'),
(30, 'menus.delete', 'web', 'Delete menu items', 'Menus', '2026-05-29 00:36:34', '2026-05-29 00:36:34'),
(31, 'settings.site', 'web', 'Manage site settings (footer, contact)', 'Settings', '2026-05-29 05:51:14', '2026-05-29 05:51:14'),
(32, 'system.cache', 'web', 'Clear application caches', 'System', '2026-06-03 07:30:27', '2026-06-03 07:30:27'),
(33, 'settings.email', 'web', 'Manage email / SMTP configuration', 'Settings', '2026-06-17 04:08:29', '2026-06-17 04:08:29');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `display_name` varchar(255) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `color` varchar(32) DEFAULT NULL,
  `is_system` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `display_name`, `description`, `color`, `is_system`, `created_at`, `updated_at`) VALUES
(1, 'Super Admin', 'web', 'Super Admin', 'Unrestricted access. Bypasses all permission checks.', 'rose', 1, '2026-05-25 23:29:23', '2026-05-25 23:29:23'),
(2, 'Admin', 'web', 'Admin', 'Full content + user management, but no settings.', 'amber', 1, '2026-05-25 23:29:37', '2026-05-25 23:29:37'),
(3, 'Editor', 'web', 'Editor', 'Manage and publish content; cannot change users or roles.', 'sky', 1, '2026-05-25 23:29:37', '2026-05-25 23:29:37'),
(4, 'Author', 'web', 'Author', 'Draft content; cannot publish or delete.', 'emerald', 1, '2026-05-25 23:29:37', '2026-05-25 23:29:37'),
(5, 'Developer', 'web', 'Developer  Mode', 'Draft content; cannot publish or delete.', 'neutral', 0, '2026-05-26 00:51:23', '2026-05-26 00:51:44');

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_has_permissions`
--

INSERT INTO `role_has_permissions` (`permission_id`, `role_id`) VALUES
(1, 1),
(1, 2),
(2, 1),
(2, 2),
(3, 1),
(3, 2),
(4, 1),
(4, 2),
(5, 1),
(5, 2),
(6, 1),
(6, 2),
(7, 1),
(7, 2),
(8, 1),
(9, 1),
(10, 1),
(11, 1),
(11, 2),
(12, 1),
(12, 2),
(12, 3),
(12, 4),
(12, 5),
(13, 1),
(13, 2),
(13, 3),
(13, 4),
(14, 1),
(14, 2),
(14, 3),
(14, 4),
(15, 1),
(15, 2),
(16, 1),
(16, 2),
(16, 3),
(17, 1),
(17, 2),
(17, 3),
(17, 4),
(17, 5),
(18, 1),
(18, 2),
(18, 3),
(18, 4),
(19, 1),
(19, 2),
(19, 3),
(19, 4),
(20, 1),
(20, 2),
(21, 1),
(21, 2),
(21, 3),
(22, 1),
(22, 2),
(22, 3),
(22, 4),
(23, 1),
(23, 2),
(23, 3),
(23, 4),
(24, 1),
(24, 2),
(25, 1),
(26, 1),
(26, 2),
(27, 1),
(27, 2),
(27, 3),
(28, 1),
(28, 2),
(29, 1),
(29, 2),
(29, 3),
(30, 1),
(30, 2),
(31, 1),
(32, 1),
(33, 1);

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('GNY2KjTIym6eiA9K6ZJnbFfGVEWqkZbp4oQOuKVe', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJydXlYRkFFWG5PbURHVnJxMEoxM2diZXE4Mzk0YTRZRFZEV2h1dzFmIiwidXJsIjp7ImludGVuZGVkIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDBcL2FkbWluXC9wYWdlcyJ9LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDBcL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX0sImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjoxfQ==', 1782448924),
('IprRVZejZTSNImEx66ypIv6rT8IWtfk3UYv44jm0', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiI2UXd5S1UyNXkyS0lkWjlDNms4ZDJ5WEhvOU9MS0xBcFdWU0pOeFZaIiwidXJsIjp7ImludGVuZGVkIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDBcL2Rhc2hib2FyZCJ9LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDBcL2FkbWluXC9wYWdlcyIsInJvdXRlIjoiYWRtaW4ucGFnZXMuaW5kZXgifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI6MX0=', 1782393341),
('yb5wEoJ3qZWPmLu9GDmuYOBaqc63cfS3Ap7NWTuA', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJ6bUxSR3JXVllwWnduaVk3bjI3SUJXQXRyOXF0QzRZbjJRZVdOWWtOIiwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDBcL2Rhc2hib2FyZCIsInJvdXRlIjoiZGFzaGJvYXJkIn0sImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjoxfQ==', 1782307085);

-- --------------------------------------------------------

--
-- Table structure for table `site_settings`
--

CREATE TABLE `site_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `site_name` varchar(255) DEFAULT NULL,
  `timezone` varchar(64) DEFAULT NULL,
  `date_format` varchar(32) DEFAULT NULL,
  `about_text` text DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `whatsapp` varchar(255) DEFAULT NULL,
  `facebook_url` varchar(255) DEFAULT NULL,
  `twitter_url` varchar(255) DEFAULT NULL,
  `linkedin_url` varchar(255) DEFAULT NULL,
  `instagram_url` varchar(255) DEFAULT NULL,
  `logo_light_path` varchar(255) DEFAULT NULL,
  `logo_dark_path` varchar(255) DEFAULT NULL,
  `favicon_path` varchar(255) DEFAULT NULL,
  `theme_color` varchar(7) DEFAULT NULL,
  `default_meta_title_template` varchar(255) DEFAULT NULL,
  `default_og_image_path` varchar(255) DEFAULT NULL,
  `robots_index` tinyint(1) NOT NULL DEFAULT 1,
  `privacy_page_id` bigint(20) UNSIGNED DEFAULT NULL,
  `terms_page_id` bigint(20) UNSIGNED DEFAULT NULL,
  `imprint_page_id` bigint(20) UNSIGNED DEFAULT NULL,
  `google_analytics_id` varchar(64) DEFAULT NULL,
  `google_tag_manager_id` varchar(64) DEFAULT NULL,
  `meta_pixel_id` varchar(64) DEFAULT NULL,
  `custom_head_code` text DEFAULT NULL,
  `cookie_consent_required` tinyint(1) NOT NULL DEFAULT 0,
  `maintenance_enabled` tinyint(1) NOT NULL DEFAULT 0,
  `maintenance_bypass_ips` varchar(500) DEFAULT NULL,
  `header_sticky` tinyint(1) NOT NULL DEFAULT 1,
  `show_language_switcher` tinyint(1) NOT NULL DEFAULT 1,
  `show_back_to_top` tinyint(1) NOT NULL DEFAULT 1,
  `footer_copyright_auto_year` tinyint(1) NOT NULL DEFAULT 1,
  `require_2fa_for_admins` tinyint(1) NOT NULL DEFAULT 0,
  `session_lifetime_minutes` smallint(5) UNSIGNED DEFAULT NULL,
  `login_throttle_attempts` smallint(5) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `site_settings`
--

INSERT INTO `site_settings` (`id`, `site_name`, `timezone`, `date_format`, `about_text`, `address`, `phone`, `email`, `whatsapp`, `facebook_url`, `twitter_url`, `linkedin_url`, `instagram_url`, `logo_light_path`, `logo_dark_path`, `favicon_path`, `theme_color`, `default_meta_title_template`, `default_og_image_path`, `robots_index`, `privacy_page_id`, `terms_page_id`, `imprint_page_id`, `google_analytics_id`, `google_tag_manager_id`, `meta_pixel_id`, `custom_head_code`, `cookie_consent_required`, `maintenance_enabled`, `maintenance_bypass_ips`, `header_sticky`, `show_language_switcher`, `show_back_to_top`, `footer_copyright_auto_year`, `require_2fa_for_admins`, `session_lifetime_minutes`, `login_throttle_attempts`, `created_at`, `updated_at`) VALUES
(1, 'Moovato', 'Europe/Berlin', 'd.m.Y', 'We deliver creative solutions to help your business grow faster and achieve success.', '123, Berlin, Germany', '+49 123 456 7890 1234', 'info@example.com', '491234567890', 'https://facebook.com/', 'https://twitter.com/', 'https://linkedin.com/', 'https://instagram.com/', 'media/2026/06/01KTP29F3DRY13P1KQG0F45YAX.svg', 'media/2026/06/01KTP29F3DRY13P1KQG0F45YAX.svg', 'media/2026/06/01KTP29F3DRY13P1KQG0F45YAX.svg', '#ff6600', '%page% — %site%', 'media/2026/06/01KTP29F3DRY13P1KQG0F45YAX.svg', 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, NULL, 0, 1, 1, 1, 0, 120, 5, '2026-05-29 05:51:15', '2026-06-24 05:48:13');

-- --------------------------------------------------------

--
-- Table structure for table `site_setting_translation`
--

CREATE TABLE `site_setting_translation` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `site_setting_id` bigint(20) UNSIGNED NOT NULL,
  `lang` varchar(10) NOT NULL,
  `about_text` text DEFAULT NULL,
  `site_tagline` varchar(255) DEFAULT NULL,
  `default_meta_description` varchar(500) DEFAULT NULL,
  `maintenance_heading` varchar(255) DEFAULT NULL,
  `maintenance_message` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `site_setting_translation`
--

INSERT INTO `site_setting_translation` (`id`, `site_setting_id`, `lang`, `about_text`, `site_tagline`, `default_meta_description`, `maintenance_heading`, `maintenance_message`, `created_at`, `updated_at`) VALUES
(1, 1, 'de', 'Wir liefern kreative Lösungen, mit denen Ihr Unternehmen schneller wächst und erfolgreich ist.x cvxc', 'Best for digital Marketing.', NULL, 'Die Website ist gerade stark frequentiert', 'Zweck des Tests', '2026-05-29 07:30:42', '2026-06-03 07:18:46'),
(2, 1, 'en', 'We deliver creative solutions to help your business grow faster and achieve success.', NULL, NULL, 'Site Is Busy', 'Test purpose', '2026-05-29 07:30:42', '2026-06-03 07:18:46');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `admin_locale` varchar(5) DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `status` varchar(16) NOT NULL DEFAULT 'active',
  `last_login_at` timestamp NULL DEFAULT NULL,
  `last_login_ip` varchar(45) DEFAULT NULL,
  `login_count` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `two_factor_secret` text DEFAULT NULL,
  `two_factor_recovery_codes` text DEFAULT NULL,
  `two_factor_confirmed_at` timestamp NULL DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `admin_locale`, `email_verified_at`, `password`, `avatar`, `status`, `last_login_at`, `last_login_ip`, `login_count`, `two_factor_secret`, `two_factor_recovery_codes`, `two_factor_confirmed_at`, `remember_token`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'List&Sell', 'admin@gmail.com', 'en', NULL, '$2y$12$vyGlEGhsUDHiW4Z0p3uQ5O4oOxOZI43wmnRTfw5uVVcPXSwhEhac.', 'media/2026/06/01KTNY66HT1J9PPJRJNR01CVMP.svg', 'active', '2026-06-25 23:11:43', '127.0.0.1', 134, NULL, NULL, NULL, 'RYBBfxDFeMYOqWVeeQTBRfYU5IYycRNS0y212P2r5y6wsrPR2T3UKAvu4m02', '2026-05-06 23:48:46', '2026-06-25 23:11:44', NULL),
(2, 'Vivek', 'viveklistandsell@gmail.com', NULL, NULL, '$2y$12$od.y.6eKpLHRpdjpZEFxtent/NT8tAQlaMWcu8PAwrIRhC1a3hWl6', NULL, 'inactive', '2026-05-26 00:42:13', '127.0.0.1', 2, NULL, NULL, NULL, NULL, '2026-05-26 00:42:13', '2026-05-26 05:51:10', '2026-05-26 05:51:10'),
(3, 'testlist', 'testlist@gmail.com', NULL, NULL, '$2y$12$RrASwizI9pNaNlPKsOyy0.BPWWCwIgyBGRrBmJ.QNmR5Dy/hqv4tS', 'media/2026/05/01KSMMR39APNQVW7V3AEMDSRYW_thumb.webp', 'active', NULL, NULL, 0, NULL, NULL, NULL, NULL, '2026-05-27 06:11:14', '2026-06-14 23:54:33', NULL),
(4, 'testlocal', 'testlocal@gmail.com', 'de', NULL, '$2y$12$evwC6tQuIT2/R1tV3hdDmO/tSrC7o67XQmhm.DPnQ630L9h7RiIuO', NULL, 'active', '2026-06-24 04:58:11', '127.0.0.1', 2, NULL, NULL, NULL, NULL, '2026-06-24 04:57:27', '2026-06-24 04:58:44', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `activity_logs_user_id_foreign` (`user_id`),
  ADD KEY `activity_logs_subject_type_subject_id_index` (`subject_type`,`subject_id`),
  ADD KEY `activity_logs_action_index` (`action`),
  ADD KEY `activity_logs_created_at_index` (`created_at`);

--
-- Indexes for table `blogs`
--
ALTER TABLE `blogs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `blogs_permalink_unique` (`permalink`),
  ADD KEY `blogs_user_id_foreign` (`user_id`),
  ADD KEY `blogs_is_sticky_index` (`is_sticky`),
  ADD KEY `blogs_is_featured_index` (`is_featured`),
  ADD KEY `blogs_sort_order_index` (`sort_order`),
  ADD KEY `blogs_status_index` (`status`);

--
-- Indexes for table `blog_categories`
--
ALTER TABLE `blog_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `blog_categories_permalink_unique` (`permalink`),
  ADD KEY `blog_categories_parent_id_sort_order_index` (`parent_id`,`sort_order`),
  ADD KEY `blog_categories_is_featured_index` (`is_featured`),
  ADD KEY `blog_categories_status_index` (`status`),
  ADD KEY `blog_categories_is_default_index` (`is_default`);

--
-- Indexes for table `blog_category`
--
ALTER TABLE `blog_category`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `blog_category_blog_id_category_id_unique` (`blog_id`,`category_id`),
  ADD KEY `blog_category_category_id_foreign` (`category_id`);

--
-- Indexes for table `blog_category_translation`
--
ALTER TABLE `blog_category_translation`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `blog_category_translation_category_id_lang_unique` (`category_id`,`lang`),
  ADD UNIQUE KEY `blog_category_translation_lang_permalink_unique` (`lang`,`permalink`),
  ADD KEY `blog_category_translation_lang_index` (`lang`);

--
-- Indexes for table `blog_tag`
--
ALTER TABLE `blog_tag`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `blog_tag_blog_id_tag_id_unique` (`blog_id`,`tag_id`),
  ADD KEY `blog_tag_tag_id_foreign` (`tag_id`);

--
-- Indexes for table `blog_tags`
--
ALTER TABLE `blog_tags`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `blog_tags_permalink_unique` (`permalink`),
  ADD KEY `blog_tags_parent_id_sort_order_index` (`sort_order`),
  ADD KEY `blog_tags_status_index` (`status`);

--
-- Indexes for table `blog_tag_translation`
--
ALTER TABLE `blog_tag_translation`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `blog_tag_translation_tag_id_lang_unique` (`tag_id`,`lang`),
  ADD UNIQUE KEY `blog_tag_translation_lang_permalink_unique` (`lang`,`permalink`),
  ADD KEY `blog_tag_translation_lang_index` (`lang`);

--
-- Indexes for table `blog_translation`
--
ALTER TABLE `blog_translation`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `blog_translation_blog_id_lang_unique` (`blog_id`,`lang`),
  ADD UNIQUE KEY `blog_translation_lang_permalink_unique` (`lang`,`permalink`),
  ADD KEY `blog_translation_lang_index` (`lang`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `cookie_consents`
--
ALTER TABLE `cookie_consents`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cookie_consents_created_at_index` (`created_at`),
  ADD KEY `cookie_consents_action_index` (`action`);

--
-- Indexes for table `email_logs`
--
ALTER TABLE `email_logs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email_logs_message_id_unique` (`message_id`),
  ADD KEY `email_logs_created_at_index` (`created_at`),
  ADD KEY `email_logs_status_index` (`status`),
  ADD KEY `email_logs_triggered_by_user_id_index` (`triggered_by_user_id`);

--
-- Indexes for table `email_settings`
--
ALTER TABLE `email_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `languages`
--
ALTER TABLE `languages`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `languages_code_unique` (`code`),
  ADD KEY `languages_status_index` (`status`),
  ADD KEY `languages_lang_is_default_index` (`lang_is_default`);

--
-- Indexes for table `media_files`
--
ALTER TABLE `media_files`
  ADD PRIMARY KEY (`id`),
  ADD KEY `media_files_user_id_foreign` (`user_id`),
  ADD KEY `media_files_folder_id_name_index` (`folder_id`,`name`),
  ADD KEY `media_files_mime_type_index` (`mime_type`);

--
-- Indexes for table `media_folders`
--
ALTER TABLE `media_folders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `media_folders_user_id_foreign` (`user_id`),
  ADD KEY `media_folders_parent_id_name_index` (`parent_id`,`name`),
  ADD KEY `media_folders_path_index` (`path`);

--
-- Indexes for table `menus`
--
ALTER TABLE `menus`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `menus_key_unique` (`key`);

--
-- Indexes for table `menu_items`
--
ALTER TABLE `menu_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `menu_items_parent_id_foreign` (`parent_id`),
  ADD KEY `menu_items_tree_index` (`menu_id`,`parent_id`,`sort_order`),
  ADD KEY `menu_items_link_id_index` (`link_id`);

--
-- Indexes for table `menu_item_translation`
--
ALTER TABLE `menu_item_translation`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `menu_item_translation_unique` (`menu_item_id`,`lang`);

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
-- Indexes for table `pages`
--
ALTER TABLE `pages`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `pages_permalink_unique` (`permalink`),
  ADD KEY `pages_user_id_foreign` (`user_id`),
  ADD KEY `pages_template_index` (`template`),
  ADD KEY `pages_is_home_index` (`is_home`),
  ADD KEY `pages_status_index` (`status`);

--
-- Indexes for table `page_categories`
--
ALTER TABLE `page_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `page_categories_permalink_unique` (`permalink`),
  ADD KEY `page_categories_parent_id_sort_order_index` (`parent_id`,`sort_order`),
  ADD KEY `page_categories_is_default_index` (`is_default`),
  ADD KEY `page_categories_status_index` (`status`);

--
-- Indexes for table `page_category`
--
ALTER TABLE `page_category`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `page_category_page_id_category_id_unique` (`page_id`,`category_id`),
  ADD KEY `page_category_category_id_is_primary_index` (`category_id`,`is_primary`);

--
-- Indexes for table `page_category_translation`
--
ALTER TABLE `page_category_translation`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `page_category_translation_category_id_lang_unique` (`category_id`,`lang`),
  ADD UNIQUE KEY `page_category_translation_lang_permalink_unique` (`lang`,`permalink`),
  ADD KEY `page_category_translation_lang_index` (`lang`);

--
-- Indexes for table `page_translation`
--
ALTER TABLE `page_translation`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `page_translation_page_id_lang_unique` (`page_id`,`lang`),
  ADD UNIQUE KEY `page_translation_lang_permalink_unique` (`lang`,`permalink`),
  ADD KEY `page_translation_lang_index` (`lang`);

--
-- Indexes for table `page_widgets`
--
ALTER TABLE `page_widgets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `page_widgets_page_id_position_index` (`page_id`,`position`),
  ADD KEY `page_widgets_type_index` (`type`);

--
-- Indexes for table `page_widget_translation`
--
ALTER TABLE `page_widget_translation`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `page_widget_translation_page_widget_id_lang_unique` (`page_widget_id`,`lang`),
  ADD KEY `page_widget_translation_lang_index` (`lang`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`),
  ADD KEY `permissions_group_index` (`group`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`),
  ADD KEY `roles_is_system_index` (`is_system`);

--
-- Indexes for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `site_settings`
--
ALTER TABLE `site_settings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `site_settings_privacy_page_id_foreign` (`privacy_page_id`),
  ADD KEY `site_settings_terms_page_id_foreign` (`terms_page_id`),
  ADD KEY `site_settings_imprint_page_id_foreign` (`imprint_page_id`);

--
-- Indexes for table `site_setting_translation`
--
ALTER TABLE `site_setting_translation`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `site_setting_translation_unique` (`site_setting_id`,`lang`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD KEY `users_status_index` (`status`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activity_logs`
--
ALTER TABLE `activity_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=171;

--
-- AUTO_INCREMENT for table `blogs`
--
ALTER TABLE `blogs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `blog_categories`
--
ALTER TABLE `blog_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `blog_category`
--
ALTER TABLE `blog_category`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=52;

--
-- AUTO_INCREMENT for table `blog_category_translation`
--
ALTER TABLE `blog_category_translation`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `blog_tag`
--
ALTER TABLE `blog_tag`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=71;

--
-- AUTO_INCREMENT for table `blog_tags`
--
ALTER TABLE `blog_tags`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `blog_tag_translation`
--
ALTER TABLE `blog_tag_translation`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `blog_translation`
--
ALTER TABLE `blog_translation`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT for table `cookie_consents`
--
ALTER TABLE `cookie_consents`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `email_logs`
--
ALTER TABLE `email_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `email_settings`
--
ALTER TABLE `email_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `languages`
--
ALTER TABLE `languages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `media_files`
--
ALTER TABLE `media_files`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=72;

--
-- AUTO_INCREMENT for table `media_folders`
--
ALTER TABLE `media_folders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `menus`
--
ALTER TABLE `menus`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `menu_items`
--
ALTER TABLE `menu_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48;

--
-- AUTO_INCREMENT for table `menu_item_translation`
--
ALTER TABLE `menu_item_translation`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=95;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=55;

--
-- AUTO_INCREMENT for table `pages`
--
ALTER TABLE `pages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `page_categories`
--
ALTER TABLE `page_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `page_category`
--
ALTER TABLE `page_category`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `page_category_translation`
--
ALTER TABLE `page_category_translation`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `page_translation`
--
ALTER TABLE `page_translation`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=164;

--
-- AUTO_INCREMENT for table `page_widgets`
--
ALTER TABLE `page_widgets`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=170;

--
-- AUTO_INCREMENT for table `page_widget_translation`
--
ALTER TABLE `page_widget_translation`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=339;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `site_settings`
--
ALTER TABLE `site_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `site_setting_translation`
--
ALTER TABLE `site_setting_translation`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD CONSTRAINT `activity_logs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `blogs`
--
ALTER TABLE `blogs`
  ADD CONSTRAINT `blogs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `blog_categories`
--
ALTER TABLE `blog_categories`
  ADD CONSTRAINT `blog_categories_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `blog_categories` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `blog_category`
--
ALTER TABLE `blog_category`
  ADD CONSTRAINT `blog_category_blog_id_foreign` FOREIGN KEY (`blog_id`) REFERENCES `blogs` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `blog_category_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `blog_categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `blog_category_translation`
--
ALTER TABLE `blog_category_translation`
  ADD CONSTRAINT `blog_category_translation_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `blog_categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `blog_tag`
--
ALTER TABLE `blog_tag`
  ADD CONSTRAINT `blog_tag_blog_id_foreign` FOREIGN KEY (`blog_id`) REFERENCES `blogs` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `blog_tag_tag_id_foreign` FOREIGN KEY (`tag_id`) REFERENCES `blog_tags` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `blog_tag_translation`
--
ALTER TABLE `blog_tag_translation`
  ADD CONSTRAINT `blog_tag_translation_tag_id_foreign` FOREIGN KEY (`tag_id`) REFERENCES `blog_tags` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `blog_translation`
--
ALTER TABLE `blog_translation`
  ADD CONSTRAINT `blog_translation_blog_id_foreign` FOREIGN KEY (`blog_id`) REFERENCES `blogs` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `email_logs`
--
ALTER TABLE `email_logs`
  ADD CONSTRAINT `email_logs_triggered_by_user_id_foreign` FOREIGN KEY (`triggered_by_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `media_files`
--
ALTER TABLE `media_files`
  ADD CONSTRAINT `media_files_folder_id_foreign` FOREIGN KEY (`folder_id`) REFERENCES `media_folders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `media_files_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `media_folders`
--
ALTER TABLE `media_folders`
  ADD CONSTRAINT `media_folders_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `media_folders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `media_folders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `menu_items`
--
ALTER TABLE `menu_items`
  ADD CONSTRAINT `menu_items_menu_id_foreign` FOREIGN KEY (`menu_id`) REFERENCES `menus` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `menu_items_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `menu_items` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `menu_item_translation`
--
ALTER TABLE `menu_item_translation`
  ADD CONSTRAINT `menu_item_translation_menu_item_id_foreign` FOREIGN KEY (`menu_item_id`) REFERENCES `menu_items` (`id`) ON DELETE CASCADE;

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
-- Constraints for table `page_categories`
--
ALTER TABLE `page_categories`
  ADD CONSTRAINT `page_categories_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `page_categories` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `page_category`
--
ALTER TABLE `page_category`
  ADD CONSTRAINT `page_category_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `page_categories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `page_category_page_id_foreign` FOREIGN KEY (`page_id`) REFERENCES `pages` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `page_category_translation`
--
ALTER TABLE `page_category_translation`
  ADD CONSTRAINT `page_category_translation_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `page_categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `site_settings`
--
ALTER TABLE `site_settings`
  ADD CONSTRAINT `site_settings_imprint_page_id_foreign` FOREIGN KEY (`imprint_page_id`) REFERENCES `pages` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `site_settings_privacy_page_id_foreign` FOREIGN KEY (`privacy_page_id`) REFERENCES `pages` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `site_settings_terms_page_id_foreign` FOREIGN KEY (`terms_page_id`) REFERENCES `pages` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `site_setting_translation`
--
ALTER TABLE `site_setting_translation`
  ADD CONSTRAINT `site_setting_translation_site_setting_id_foreign` FOREIGN KEY (`site_setting_id`) REFERENCES `site_settings` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
