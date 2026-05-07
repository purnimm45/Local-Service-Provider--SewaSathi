-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 07, 2026 at 12:26 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `sewasathi`
--

-- --------------------------------------------------------

--
-- Table structure for table `appointments`
--

CREATE TABLE `appointments` (
  `appointment_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `provider_id` int(11) DEFAULT NULL,
  `service_id` int(11) DEFAULT NULL,
  `appointment_date` date DEFAULT NULL,
  `appointment_time` time DEFAULT NULL,
  `service_address` text DEFAULT NULL,
  `latitude` decimal(10,8) DEFAULT NULL,
  `longitude` decimal(11,8) DEFAULT NULL,
  `status` enum('pending','confirmed','completed','cancelled') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

CREATE TABLE `bookings` (
  `booking_id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `provider_id` int(11) NOT NULL,
  `service_id` int(11) NOT NULL,
  `booking_date` date NOT NULL,
  `booking_time` time NOT NULL,
  `service_address` text NOT NULL,
  `special_instructions` text DEFAULT NULL,
  `status` enum('pending','confirmed','on_the_way','arrived','completed','cancelled') DEFAULT 'pending',
  `cancellation_reason` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `latitude` decimal(10,8) DEFAULT NULL,
  `longitude` decimal(11,8) DEFAULT NULL,
  `provider_start_lat` decimal(10,8) DEFAULT NULL,
  `provider_start_lng` decimal(11,8) DEFAULT NULL,
  `final_bill` decimal(10,2) DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bookings`
--

INSERT INTO `bookings` (`booking_id`, `customer_id`, `provider_id`, `service_id`, `booking_date`, `booking_time`, `service_address`, `special_instructions`, `status`, `cancellation_reason`, `created_at`, `latitude`, `longitude`, `provider_start_lat`, `provider_start_lng`, `final_bill`) VALUES
(4, 1, 26, 5, '2026-01-07', '23:20:00', 'Kalimati', 'ZZ', 'completed', NULL, '2026-01-25 17:32:54', 27.70568141, 85.32404094, NULL, NULL, 0.00),
(5, 1, 26, 5, '2026-01-14', '13:22:00', 'Kalimati, Pituruh, Purworejo, Central Java, Java, Indonesia', 'szxc', 'completed', NULL, '2026-01-25 17:35:57', -7.70619940, 109.84981190, NULL, NULL, 0.00),
(6, 1, 26, 5, '2026-01-03', '14:36:00', 'Panipokhari, Kathmandu-03, Kathmandu Metropolitan City, Kathmandu, Bagamati Province, 14600, Nepal', 'xc ', 'completed', NULL, '2026-01-25 17:49:00', 27.73118118, 85.31990911, NULL, NULL, 0.00),
(7, 1, 26, 5, '2026-01-07', '14:39:00', 'White Haven Academy, Shree Bhrikuti Marg, Gongabu, Kathmandu-26, Kathmandu Metropolitan City, Kathmandu, Bagamati Province, 00971, Nepal', 'cv ', 'completed', NULL, '2026-01-25 17:51:34', 27.73398401, 85.31028369, NULL, NULL, 0.00),
(8, 1, 26, 5, '2026-01-02', '14:43:00', 'Nikhil Marg, Gongabu, Kathmandu-26, Kathmandu Metropolitan City, Kathmandu, Bagamati Province, 44611, Nepal', 'zxc', 'cancelled', NULL, '2026-01-25 17:55:21', 27.73216071, 85.30994017, NULL, NULL, 0.00),
(9, 1, 26, 5, '2026-01-14', '03:09:00', 'Uttar Dhoka Road, Kholagaal, Kathmandu-02, Kathmandu Metropolitan City, Kathmandu, Bagamati Province, 21255, Nepal', 'ddd', 'completed', NULL, '2026-01-25 18:21:46', 27.71916880, 85.31987174, NULL, NULL, 0.00),
(10, 1, 26, 5, '2026-01-14', '01:38:00', 'Ann yeong, Amrit Marg, Thamel, Kathmandu-26, Kathmandu Metropolitan City, Kathmandu, Bagamati Province, 25511, Nepal', 'sdtgyh', 'completed', NULL, '2026-01-26 04:53:11', 27.71567364, 85.31343257, NULL, NULL, 0.00),
(11, 1, 26, 5, '2026-01-13', '17:54:00', 'Location at: 27.70995, 85.31896', 'gvhujvkjvbolb', 'completed', NULL, '2026-01-28 08:06:38', 27.70995255, 85.31895545, NULL, NULL, 0.00),
(12, 1, 26, 5, '2026-01-09', '08:57:00', 'Location at: 27.71900, 85.30686', '2nd floor', 'completed', NULL, '2026-01-29 03:09:48', 27.71900129, 85.30685977, NULL, NULL, 0.00),
(13, 1, 26, 5, '2026-01-20', '11:07:00', 'Location at: 27.72356, 85.32925', 'hqsjsgks', 'completed', NULL, '2026-01-29 05:20:29', 27.72356339, 85.32924965, NULL, NULL, 0.00),
(14, 28, 28, 9, '2026-01-01', '13:34:00', 'Location at: 27.70851, 85.32119', '402', 'cancelled', NULL, '2026-01-30 07:48:06', 27.70911607, 85.31981330, NULL, NULL, 0.00),
(23, 1, 55, 7, '2026-02-11', '15:49:00', 'Hotel Guatam Buddha, Pakhalati Marg, Lainchaur, Kathmandu-26, Kathmandu Metropolitan City, Kathmandu, Bagamati Province, 25515, Nepal', 'hhhhh', 'pending', NULL, '2026-02-02 10:01:45', 27.71948722, 85.31503893, NULL, NULL, 0.00),
(24, 1, 56, 5, '2026-02-05', '23:19:00', 'Location at: 27.71826, 85.30774', '404', 'pending', NULL, '2026-02-02 17:32:09', 27.71826429, 85.30774381, NULL, NULL, 0.00),
(25, 58, 57, 9, '2026-02-25', '16:57:00', 'Coordinates: 27.71152, 85.30844', 'xasxsaxa', 'cancelled', NULL, '2026-02-03 09:13:19', 27.70835305, 85.29244208, NULL, NULL, 0.00),
(26, 1, 25, 8, '2026-02-20', '21:54:00', 'Gurukul CA, Shanta Marg, Baghbazar, Kathmandu-28, Kathmandu Metropolitan City, Kathmandu, Bagamati Province, 46000, Nepal', '3rd floor', 'pending', NULL, '2026-02-03 16:07:39', 27.70615033, 85.32032801, NULL, NULL, 0.00),
(27, 58, 26, 5, '2026-02-26', '22:22:00', 'Location at: 27.70353, 85.31034', 'near shop', 'cancelled', NULL, '2026-02-04 04:34:16', 27.70334821, 85.31186239, NULL, NULL, 0.00),
(28, 1, 63, 6, '2026-02-19', '02:09:00', 'Chakre momo & Newari Khaja Ghar, Phasikyaba Marg, Makkhan, Kathmandu Metropolitan City, Kathmandu, Bagamati Province, 44066, Nepal', '2nd floor', 'cancelled', NULL, '2026-02-04 05:25:58', 27.70430309, 85.31032879, NULL, NULL, 0.00),
(29, 65, 26, 5, '2026-02-17', '09:45:00', 'Location at: 27.70640, 85.32102', 'college', 'completed', NULL, '2026-02-05 04:12:02', 27.70639631, 85.32102272, NULL, NULL, 0.00),
(30, 65, 57, 9, '2026-02-26', '11:40:00', 'Location at: 27.70301, 85.31483', '402', 'cancelled', NULL, '2026-02-05 04:53:36', 27.70300893, 85.31483236, NULL, NULL, 0.00),
(37, 65, 26, 5, '2026-02-20', '14:40:00', 'Location at: 27.69477, 85.30108', 'bbk', 'completed', NULL, '2026-02-05 05:52:35', 27.69476565, 85.30108016, 0.00000000, 0.00000000, 0.00),
(38, 65, 26, 5, '2026-03-05', '23:50:00', 'Location at: 27.69477, 85.30108', '2nd floor', 'completed', NULL, '2026-02-05 06:05:54', 27.69476565, 85.30108016, 27.70000000, 85.30000000, 0.00),
(39, 1, 26, 5, '2026-02-16', '17:10:00', 'Location at: 27.69469, 85.30126', 'vhjv', 'completed', NULL, '2026-02-05 07:19:29', 27.69468844, 85.30125739, 27.70000000, 85.30000000, 0.00),
(40, 1, 67, 8, '2026-03-03', '06:15:00', 'Location at: 27.69172, 85.29295', 'uuuuu', 'pending', NULL, '2026-02-05 07:27:09', 27.70087168, 85.29287141, 27.70169000, 85.32060000, 0.00),
(41, 69, 68, 7, '2026-02-09', '20:40:00', 'Teku, Kathmandu-12, Kathmandu Metropolitan City, Kathmandu, Bagamati Province, 44000, Nepal', '1st floor', 'completed', NULL, '2026-02-05 10:52:47', 27.69477124, 85.30108969, 27.67658000, 85.31417000, 0.00),
(51, 1, 26, 5, '2026-02-24', '04:55:00', 'Teku, Kathmandu-12, Kathmandu Metropolitan City, Kathmandu, Bagamati Province, 44614, Nepal', '555', 'cancelled', NULL, '2026-02-05 19:08:29', 27.69476565, 85.30108016, 27.69468844, 85.30125739, 0.00),
(52, 65, 26, 5, '2026-02-24', '18:20:00', 'Location at: 27.69476, 85.30109', 'near the temple', 'completed', NULL, '2026-02-05 19:32:41', 27.69476290, 85.30109155, 27.69476290, 85.30109155, 0.00),
(62, 65, 28, 9, '2026-02-14', '05:10:00', 'Teku, Kathmandu-12, Kathmandu Metropolitan City, Kathmandu, Bagamati Province, 44614, Nepal', 'jaldiii', 'completed', NULL, '2026-02-06 09:24:32', 27.69476565, 85.30108016, 27.69476565, 85.30108016, 0.00),
(63, 65, 28, 9, '2026-02-12', '20:17:00', 'Teku, Kathmandu-12, Kathmandu Metropolitan City, Kathmandu, Bagamati Province, 44000, Nepal', 'gheqytsqiustq', 'cancelled', NULL, '2026-02-06 09:33:03', 27.69468844, 85.30125739, 27.69476565, 85.30108016, 0.00),
(64, 65, 28, 9, '2026-02-26', '22:28:00', 'Teku, Kathmandu-12, Kathmandu Metropolitan City, Kathmandu, Bagamati Province, 44000, Nepal', 'bjbbjbljlj', 'cancelled', NULL, '2026-02-06 09:37:41', 27.69468844, 85.30125739, 27.69476565, 85.30108016, 0.00),
(65, 65, 57, 9, '2026-02-11', '20:30:00', 'Teku, Kathmandu-12, Kathmandu Metropolitan City, Kathmandu, Bagamati Province, 44614, Nepal', 'fvvdfvf', 'cancelled', NULL, '2026-02-06 09:44:55', 27.69476565, 85.30108016, 27.69468914, 85.30129177, 0.00),
(66, 65, 57, 9, '2026-02-03', '19:33:00', 'Teku, Kathmandu-12, Kathmandu Metropolitan City, Kathmandu, Bagamati Province, 44000, Nepal', 'gcj', 'completed', NULL, '2026-02-06 09:45:53', 27.69468844, 85.30125739, 27.69476565, 85.30108016, 0.00),
(67, 70, 26, 5, '2026-02-26', '23:45:00', 'Location at: 27.69477, 85.30109', 'pls work', 'completed', NULL, '2026-02-06 13:57:28', 27.69477124, 85.30108969, 27.69476565, 85.30108016, 0.00),
(68, 69, 26, 5, '2026-02-19', '12:51:00', 'Location at: 27.69477, 85.30109', 'n nnbn', 'completed', NULL, '2026-02-06 14:06:26', 27.69477124, 85.30108969, 27.69476565, 85.30108016, 0.00),
(70, 69, 63, 6, '2026-02-20', '19:59:00', 'Teku, Kathmandu-12, Kathmandu Metropolitan City, Kathmandu, Bagamati Province, 44614, Nepal', 'tfwtfu', 'cancelled', NULL, '2026-02-06 14:12:07', 27.69476565, 85.30108016, 27.68519000, 85.30887000, 0.00),
(71, 71, 28, 9, '2026-02-14', '14:45:00', 'Location at: 27.69477, 85.30108', 'vgghil', 'completed', NULL, '2026-02-06 15:55:08', 27.69476565, 85.30108016, 27.69476565, 85.30108016, 0.00),
(72, 65, 57, 9, '2026-02-20', '03:40:00', 'Location at: 27.69469, 85.30126', 'bbbbb', 'pending', NULL, '2026-02-07 05:53:03', 27.69468844, 85.30125739, 27.69468844, 85.30125739, 0.00),
(73, 65, 26, 5, '2026-02-26', '11:51:00', 'Teku, Kathmandu-12, Kathmandu Metropolitan City, Kathmandu, Bagamati Province, 44000, Nepal', '333', 'cancelled', NULL, '2026-02-07 06:02:36', 27.69468844, 85.30125739, 27.69475731, 85.30109671, 0.00),
(74, 65, 26, 5, '2026-02-19', '11:50:00', 'Teku, Kathmandu-12, Kathmandu Metropolitan City, Kathmandu, Bagamati Province, 44000, Nepal', 'fff', 'cancelled', NULL, '2026-02-07 06:03:28', 27.69468844, 85.30125739, 27.69475731, 85.30109671, 0.00),
(75, 65, 26, 5, '2026-02-21', '03:49:00', 'Teku, Kathmandu-12, Kathmandu Metropolitan City, Kathmandu, Bagamati Province, 44000, Nepal', '22222', 'completed', NULL, '2026-02-07 06:04:29', 27.69468914, 85.30129177, 27.69468914, 85.30129177, 0.00),
(76, 65, 26, 5, '2026-03-05', '03:56:00', 'Teku, Kathmandu-12, Kathmandu Metropolitan City, Kathmandu, Bagamati Province, 44000, Nepal', 'azzaa', 'completed', NULL, '2026-02-07 06:11:15', 27.69477124, 85.30108969, 27.69468914, 85.30129177, 0.00),
(77, 65, 26, 5, '2026-02-05', '16:27:00', 'Location at: 27.69469, 85.30126', 'aaaa', 'cancelled', NULL, '2026-02-07 06:42:34', 27.69468844, 85.30125739, 27.69468844, 85.30125739, 0.00),
(78, 65, 26, 5, '2026-02-20', '12:42:00', 'Location at: 27.69477, 85.30108', 'tyuio', 'cancelled', NULL, '2026-02-07 06:53:17', 27.69476565, 85.30108016, 27.69475731, 85.30109671, 0.00),
(79, 65, 26, 5, '2026-02-12', '12:36:00', 'Location at: 27.69469, 85.30129', '123456', 'cancelled', NULL, '2026-02-07 07:08:38', 27.69468914, 85.30129177, 27.69468914, 85.30129177, 0.00),
(80, 71, 26, 5, '2026-02-15', '14:19:00', 'Teku, Kathmandu-12, Kathmandu Metropolitan City, Kathmandu, Bagamati Province, 44614, Nepal', '23456', 'completed', NULL, '2026-02-07 07:34:43', 27.69476565, 85.30108016, 27.69468844, 85.30125739, 0.00),
(81, 72, 26, 5, '2026-02-12', '13:28:00', 'Teku, Kathmandu-12, Kathmandu Metropolitan City, Kathmandu, Bagamati Province, 44000, Nepal', 'dfgg', 'completed', NULL, '2026-02-07 07:39:37', 27.69468844, 85.30125739, 27.69468914, 85.30129177, 0.00),
(82, 65, 63, 6, '2026-02-12', '13:37:00', 'Teku, Kathmandu-12, Kathmandu Metropolitan City, Kathmandu, Bagamati Province, 44614, Nepal', '222', 'confirmed', NULL, '2026-02-07 07:47:27', 27.69476565, 85.30108016, 27.69468844, 85.30125739, 0.00),
(83, 65, 63, 6, '2026-02-27', '13:40:00', 'Location at: 27.69477, 85.30108', 'zxxxx', 'confirmed', NULL, '2026-02-07 07:53:59', 27.69476565, 85.30108016, 27.69477124, 85.30108969, 0.00),
(84, 70, 26, 5, '2026-02-14', '14:14:00', 'Location at: 27.69477, 85.30108', 'ss', 'completed', NULL, '2026-02-07 08:26:51', 27.69476565, 85.30108016, 27.69476565, 85.30108016, 0.00),
(85, 70, 26, 5, '2026-02-13', '15:36:00', 'Location at: 27.69477, 85.30108', 'dddddddddd', 'completed', NULL, '2026-02-07 09:48:52', 27.69476565, 85.30108016, 27.69476565, 85.30108016, 0.00),
(86, 1, 26, 5, '2026-02-14', '20:39:00', 'Location at: 27.69477, 85.30108', 'bbb', 'cancelled', NULL, '2026-02-07 09:50:34', 27.69476565, 85.30108016, 27.69477124, 85.30108969, 0.00),
(88, 1, 73, 7, '2026-02-10', '14:17:00', 'Location at: 27.70108, 85.29242', 'treee', 'completed', NULL, '2026-02-09 08:30:46', 27.69989652, 85.29189174, 27.70042898, 85.30118210, 0.00),
(92, 74, 26, 5, '2026-04-08', '15:11:00', 'Nilbarahi marg, Kalimati, Kathmandu-13, Kathmandu Metropolitan City, Kathmandu, Bagamati Province, 44000, Nepal', 'mandir', 'completed', NULL, '2026-04-02 07:26:42', 27.70043425, 85.30130186, 27.70047075, 85.30112877, 0.00),
(93, 74, 26, 5, '2026-04-06', '18:00:00', 'Nilbarahi marg, Kalimati, Kathmandu-13, Kathmandu Metropolitan City, Kathmandu, Bagamati Province, 44000, Nepal', 'mandire', 'confirmed', NULL, '2026-04-02 09:32:11', 27.70041109, 85.30132953, 27.70041600, 85.30129203, 0.00),
(94, 74, 26, 5, '2026-04-06', '18:15:00', 'Chhauni, Sewa Marg, Dallu, Kathmandu-15, Kathmandu Metropolitan City, Kathmandu, Bagamati Province, 44620, Nepal', 'hospital', 'completed', NULL, '2026-04-02 09:46:53', 27.70875896, 85.29266209, 27.70043418, 85.30129553, 6000.00),
(95, 74, 26, 5, '2026-04-07', '03:42:00', 'Nawaratna english secondary school, Purano Thimi- Naya Thimi, Inaya Tole, Madhyapur Thimi-05, Inaya Tole, Madhyapur Thimi Municipality, Bhaktapur, Bagamati Province, 44811, Nepal', 'yoyoso', 'on_the_way', NULL, '2026-04-02 09:55:36', 27.67957573, 85.38534072, 27.70045121, 85.30115389, 0.00),
(96, 74, 75, 6, '2026-04-08', '17:05:00', 'Otwo International Educational Pvt.Ltd, Baghbazar Sadak, Baghbazar, Kathmandu-28, Kathmandu Metropolitan City, Kathmandu, Bagamati Province, 46000, Nepal', 'near school', 'cancelled', 'm,', '2026-04-02 10:20:44', 27.70556743, 85.32065105, 27.86424000, 84.92830000, 0.00),
(97, 74, 26, 5, '2026-04-15', '16:13:00', 'Sirjana College Of Fine Arts, Uttar Dhoka Road, Kholagaal, Kathmandu-02, Kathmandu Metropolitan City, Kathmandu, Bagamati Province, 21255, Nepal', '', 'confirmed', NULL, '2026-04-02 10:26:24', 27.71825703, 85.32142380, 27.70041109, 85.30132953, 0.00),
(98, 74, 26, 5, '2026-04-04', '10:21:00', 'Nilbarahi marg, Kalimati, Kathmandu-13, Kathmandu Metropolitan City, Kathmandu, Bagamati Province, 44000, Nepal', 'mm', 'cancelled', NULL, '2026-04-03 04:48:15', 27.70044217, 85.30125119, 27.70044217, 85.30125119, 0.00),
(99, 74, 26, 5, '2026-04-06', '06:34:00', 'Nilbarahi marg, Kalimati, Kathmandu-13, Kathmandu Metropolitan City, Kathmandu, Bagamati Province, 44000, Nepal', 'kk', 'cancelled', NULL, '2026-04-03 04:50:03', 27.70044739, 85.30120511, 27.70044217, 85.30125119, 0.00),
(100, 76, 26, 5, '2026-04-05', '12:20:00', 'Pasang Lhamu Rajmarg, Nagarjun-01, Mudkhu, Nagarjun Municipality, Kathmandu, Bagamati Province, 19975, Nepal', 'mountain', 'completed', NULL, '2026-04-03 16:34:52', 27.74416355, 85.26498057, 27.69462159, 85.30135752, 1500.00),
(101, 72, 26, 5, '2026-04-04', '13:35:00', 'Chhauni, Sewa Marg, Dallu, Kathmandu-15, Kathmandu Metropolitan City, Kathmandu, Bagamati Province, 44620, Nepal', 'hospital', 'cancelled', 'i don\'t need it anymore', '2026-04-03 16:49:19', 27.70906292, 85.29171765, 27.69461771, 85.30160869, 0.00),
(102, 72, 26, 5, '2026-04-07', '23:16:00', 'Teku, Kathmandu-12, Kathmandu Metropolitan City, Kathmandu, Bagamati Province, 44000, Nepal', '', 'cancelled', 'noo', '2026-04-03 17:31:39', 27.69451478, 85.30122204, 27.69451478, 85.30122204, 0.00),
(103, 72, 26, 5, '2026-04-07', '23:16:00', 'Teku, Kathmandu-12, Kathmandu Metropolitan City, Kathmandu, Bagamati Province, 44000, Nepal', '', 'confirmed', NULL, '2026-04-03 17:42:40', 27.69465483, 85.30116421, 27.69465414, 85.30116817, 0.00),
(104, 72, 26, 5, '2026-04-04', '23:30:00', 'Teku, Kathmandu-12, Kathmandu Metropolitan City, Kathmandu, Bagamati Province, 44000, Nepal', '', 'cancelled', 'kkk', '2026-04-03 17:43:31', 27.69465483, 85.30116421, 27.69468429, 85.30107676, 0.00),
(105, 74, 77, 5, '2026-04-15', '20:06:00', 'Swotantra marg, Sitapaila, Nagarjun-04, Nagarjun, Nagarjun Municipality, Kathmandu, Bagamati Province, 44620, Nepal', '', 'completed', NULL, '2026-04-04 14:19:27', 27.71385318, 85.27564765, 27.70034062, 85.30143560, 1178.00);

-- --------------------------------------------------------

--
-- Table structure for table `contact_messages`
--

CREATE TABLE `contact_messages` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `message` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contact_messages`
--

INSERT INTO `contact_messages` (`id`, `name`, `email`, `message`, `created_at`) VALUES
(1, 'Purnima Tamangp', 'p@gmail.com', 'hello', '2026-01-21 08:48:42');

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `notification_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `message` text NOT NULL,
  `type` varchar(50) DEFAULT 'general',
  `is_read` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`notification_id`, `user_id`, `message`, `type`, `is_read`, `created_at`) VALUES
(1, 26, 'Booking #104 has been cancelled by Jenisha Mahar. Reason: kkk', 'cancellation', 0, '2026-04-03 17:45:15'),
(2, 75, 'Booking #96 has been cancelled by Subina Maharjann. Reason: m,', 'cancellation', 0, '2026-04-03 17:50:50'),
(3, 75, 'Booking #96 has been cancelled by Subina Maharjann. Reason: m,', 'cancellation', 0, '2026-04-03 17:50:57');

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `payment_id` int(11) NOT NULL,
  `appointment_id` int(11) DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `payment_method` varchar(50) DEFAULT NULL,
  `payment_status` enum('pending','completed','failed') DEFAULT 'pending',
  `payment_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `provider_services`
--

CREATE TABLE `provider_services` (
  `id` int(11) NOT NULL,
  `provider_id` int(11) DEFAULT NULL,
  `service_id` int(11) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `provider_services`
--

INSERT INTO `provider_services` (`id`, `provider_id`, `service_id`, `price`) VALUES
(10, 17, 8, NULL),
(11, 18, 5, 1000.00),
(12, 17, 7, 4000.00),
(13, 19, 9, 1000.00),
(14, 20, 7, NULL),
(15, 61, 8, NULL),
(16, 62, 9, NULL),
(17, 63, 7, NULL),
(18, 64, 5, NULL),
(19, 65, 9, NULL),
(20, 66, 8, NULL),
(34, 76, 8, NULL),
(35, 77, 8, 2000.00),
(36, 78, 7, NULL),
(37, 79, 7, NULL),
(41, 81, 5, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `review_id` int(11) NOT NULL,
  `booking_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `provider_id` int(11) NOT NULL,
  `rating` int(1) NOT NULL CHECK (`rating` between 1 and 5),
  `comment` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `reviews`
--

INSERT INTO `reviews` (`review_id`, `booking_id`, `user_id`, `provider_id`, `rating`, `comment`, `created_at`) VALUES
(2, 5, 1, 26, 3, 'gtrdrf', '2026-01-26 04:55:08'),
(3, 9, 1, 26, 5, 'cghcvjhcvkvj', '2026-01-28 08:09:48'),
(28, 29, 65, 26, 4, 'good work', '2026-02-05 04:13:32'),
(29, 41, 69, 68, 3, 'sloww', '2026-02-05 10:55:23'),
(31, 66, 65, 57, 4, 'bad girll', '2026-02-06 09:47:20'),
(32, 67, 70, 26, 5, 'love the workk', '2026-02-06 14:00:04'),
(33, 68, 69, 26, 3, 'sloww', '2026-02-06 14:07:37'),
(34, 71, 71, 28, 5, 'good', '2026-02-06 15:58:10'),
(35, 75, 65, 26, 3, 'crazyy', '2026-02-07 06:07:41'),
(36, 76, 65, 26, 2, 'hhh', '2026-02-07 06:19:47'),
(37, 80, 71, 26, 3, 'vbn', '2026-02-07 07:37:30'),
(40, 92, 74, 26, 2, 'very nice', '2026-04-02 08:54:48'),
(41, 81, 72, 26, 2, 'k', '2026-04-03 17:48:54'),
(42, 105, 74, 77, 5, 'good sevixce', '2026-04-04 14:21:58');

-- --------------------------------------------------------

--
-- Table structure for table `services`
--

CREATE TABLE `services` (
  `service_id` int(11) NOT NULL,
  `service_name` varchar(100) NOT NULL,
  `category_id` int(11) DEFAULT NULL,
  `base_price` decimal(10,2) DEFAULT NULL,
  `service_description` text DEFAULT NULL,
  `service_image` varchar(255) DEFAULT NULL,
  `status` enum('Active','Inactive') DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `services`
--

INSERT INTO `services` (`service_id`, `service_name`, `category_id`, `base_price`, `service_description`, `service_image`, `status`, `created_at`) VALUES
(5, 'Plumber', 3, 1000.00, 'Plumber service provides reliable solutions for all types of water and drainage problems in homes and small offices. The service includes installation and repair of pipes, taps, sinks, showers, and sanitary fittings. It also covers leakage detection, blockage removal, water tank maintenance, and bathroom or kitchen plumbing work. Skilled plumbers ensure proper water flow, prevent damage caused by leaks, and maintain hygiene and safety standards. This service is designed to provide quick, affordable, and professional plumbing assistance at the customer’s doorstep.', 'plumber.jpg', 'Active', '2026-01-20 09:01:27'),
(6, 'Electrician', 3, 1000.00, 'Electrician service offers professional solutions for electrical installation, repair, and maintenance in residential and small commercial buildings. The service includes wiring work, switch and socket repair, lighting installation, fan and appliance fitting, and troubleshooting electrical faults. It also covers safety inspections to prevent short circuits and electrical hazards. Skilled electricians ensure proper power distribution, reliable performance, and compliance with basic safety standards. This service provides convenient, safe, and efficient electrical assistance at the customer’s location.', 'electrician.jpg', 'Active', '2026-01-20 09:02:02'),
(7, 'Painting', 4, 1000.00, 'Painting service provides professional interior and exterior painting solutions for homes and small commercial spaces. The service includes wall preparation, surface cleaning, crack filling, primer application, and final painting using suitable colors and materials. It also covers repainting, touch-up work, and basic waterproof or protective coating where required. Skilled painters ensure a clean finish, proper color application, and minimal disturbance to the customer’s space. This service helps improve the appearance, durability, and overall aesthetic value of buildings.', 'painting.jpg', 'Active', '2026-01-20 09:02:16'),
(8, 'Health at home', 5, 1000.00, 'Health at Home service provides basic healthcare and support services to patients in the comfort of their own homes. The service includes nursing care, elderly assistance, physiotherapy support, medication monitoring, and post-illness or post-surgery care. It helps patients who have difficulty visiting hospitals or require regular medical attention at home. Trained healthcare providers ensure proper care, comfort, and safety while maintaining hygiene standards. This service improves accessibility to healthcare and supports patient recovery in a familiar environment.', 'health_at_home.jpeg', 'Active', '2026-01-20 09:02:31'),
(9, 'Parlour', 7, 1000.00, 'Parlour service offers professional beauty and personal grooming services at the customer’s home. The service includes hair cutting and styling, facial treatments, makeup, waxing, manicure and pedicure, and basic skin care services. It provides convenient beauty solutions for individuals who prefer comfort and privacy. Trained beauty professionals ensure hygienic practices, quality products, and customer satisfaction. This service saves time and provides a salon-like experience at home.', 'parlour.jpeg', 'Active', '2026-01-23 10:49:34');

-- --------------------------------------------------------

--
-- Table structure for table `service_categories`
--

CREATE TABLE `service_categories` (
  `category_id` int(11) NOT NULL,
  `category_name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `service_categories`
--

INSERT INTO `service_categories` (`category_id`, `category_name`, `description`) VALUES
(3, 'Home Repair', 'This is home repair'),
(4, 'Home Improvement', 'This is home improvement'),
(5, 'Health and Wellness', 'This is health'),
(7, 'Beauty', 'asdfg');

-- --------------------------------------------------------

--
-- Table structure for table `service_providers`
--

CREATE TABLE `service_providers` (
  `provider_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `category_id` int(11) DEFAULT NULL,
  `service_id` int(11) DEFAULT NULL,
  `experience` int(11) DEFAULT NULL,
  `cv_file` varchar(255) DEFAULT NULL,
  `document` varchar(255) DEFAULT NULL,
  `verification_status` enum('pending','approved','rejected') DEFAULT 'pending',
  `rating` decimal(2,1) DEFAULT 0.0,
  `latitude` decimal(10,8) DEFAULT NULL,
  `longitude` decimal(11,8) DEFAULT NULL,
  `address_text` varchar(255) DEFAULT NULL,
  `service_radius_km` int(11) DEFAULT 10,
  `is_available` tinyint(1) DEFAULT 1,
  `bio` text DEFAULT NULL,
  `profile_photo` varchar(255) DEFAULT 'default_user.png'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `service_providers`
--

INSERT INTO `service_providers` (`provider_id`, `user_id`, `category_id`, `service_id`, `experience`, `cv_file`, `document`, `verification_status`, `rating`, `latitude`, `longitude`, `address_text`, `service_radius_km`, `is_available`, `bio`, `profile_photo`) VALUES
(17, 25, 5, 8, 5, '1769002881_cv_nplab_235be125-bcf0-4e81-ac85-522e6b602489.pdf', '1769002881_ctz_nplab_235be125-bcf0-4e81-ac85-522e6b602489.pdf', 'approved', 0.0, NULL, NULL, 'Sanepa, Lalitpur', 10, 1, NULL, 'default_user.png'),
(18, 26, 3, 5, 2, '1769003011_cv_nplab_235be125-bcf0-4e81-ac85-522e6b602489.pdf', '1769003011_ctz_nplab_235be125-bcf0-4e81-ac85-522e6b602489.pdf', 'approved', 0.0, 27.70044632, 85.30121360, 'Sanepa, Lalitpur', 10, 1, 'I am extra lazy but can work crazy 24/7 bcsI love being crazy', 'provider_26_1769797328.jpg'),
(19, 28, 7, 9, 4, '1769759147_cv_lastlabnp.pdf', '1769759147_ctz_schema.png', 'approved', 0.0, 27.69476565, 85.30108016, 'Sanepa, Lalitpur', 5, 1, 'I eat keema noodles and I make you look like one. My hands works smooth as the noodle.', 'provider_28_1769798070.jpg'),
(20, 29, 4, 7, 3, '1769759543_cv_lastlabnp.pdf', '1769759543_ctz_dfd.png', 'approved', 0.0, 0.00000000, 0.00000000, 'Sanepa, Lalitpur', 3, 1, 'Loves horses that\'s why can work fast like a horse', 'provider_29_1769797786.jpg'),
(41, 31, 3, 5, 5, 'cv_31.pdf', 'id_31.jpg', 'approved', 4.5, 27.71720000, 85.32400000, 'Sanepa, Lalitpur', 10, 1, 'Expert plumber with 5 years experience.', 'default.png'),
(42, 32, 3, 5, 3, 'cv_32.pdf', 'id_32.jpg', 'approved', 4.0, 27.70000000, 85.30000000, 'Sanepa, Lalitpur', 15, 1, 'Reliable leak repair and pipe fitting.', 'default.png'),
(43, 33, 3, 5, 8, 'cv_33.pdf', 'id_33.jpg', 'pending', 0.0, 27.68000000, 85.33000000, 'Sanepa, Lalitpur', 5, 1, 'Available for urgent emergency calls.', 'default.png'),
(44, 34, 3, 5, 2, 'cv_34.pdf', 'id_34.jpg', 'approved', 4.2, 27.69475731, 85.30109671, 'Sanepa, Lalitpur', 10, 1, 'Specialist in bathroom installations.', 'default.png'),
(45, 35, 3, 5, 10, 'cv_35.pdf', 'id_35.jpg', 'approved', 4.9, 27.75000000, 85.31000000, 'Sanepa, Lalitpur', 20, 1, 'Master plumber for residential projects.', 'default.png'),
(46, 36, 4, 7, 4, 'cv_36.pdf', 'id_36.jpg', 'approved', 4.7, 27.71000000, 85.32000000, 'Sanepa, Lalitpur', 10, 1, 'Interior and exterior house painting.', 'default.png'),
(47, 37, 4, 7, 2, 'cv_37.pdf', 'id_37.jpg', 'approved', 3.8, 27.69000000, 85.29000000, 'Sanepa, Lalitpur', 12, 1, 'Decorative wall finish specialist.', 'default.png'),
(49, 39, 4, 7, 3, 'cv_39.pdf', 'id_39.jpg', 'pending', 0.0, 27.73000000, 85.34000000, 'Sanepa, Lalitpur', 10, 1, 'Wallpaper and paint professional.', 'default.png'),
(50, 40, 4, 7, 5, 'cv_40.pdf', 'id_40.jpg', 'approved', 4.4, 27.67000000, 85.36000000, 'Sanepa, Lalitpur', 15, 1, 'Commercial and residential painter.', 'default.png'),
(51, 41, 5, 8, 7, 'cv_41.pdf', 'id_41.jpg', 'approved', 5.0, 27.71500000, 85.32100000, 'Sanepa, Lalitpur', 5, 1, 'Certified nurse for home care.', 'default.png'),
(52, 42, 5, 8, 4, 'cv_42.pdf', 'id_42.jpg', 'approved', 4.3, 27.72500000, 85.30100000, 'Sanepa, Lalitpur', 10, 1, 'Physiotherapy sessions at home.', 'default.png'),
(53, 43, 5, 8, 12, 'cv_43.pdf', 'id_43.jpg', 'approved', 4.8, 27.69500000, 85.33500000, 'Sanepa, Lalitpur', 15, 1, 'Elderly care and medical assistance.', 'default.png'),
(54, 44, 5, 8, 5, 'cv_44.pdf', 'id_44.jpg', 'pending', 0.0, 27.74000000, 85.35500000, 'Sanepa, Lalitpur', 10, 1, 'Post-surgery recovery specialist.', 'default.png'),
(55, 45, 5, 8, 3, 'cv_45.pdf', 'id_45.jpg', 'approved', 4.1, 27.68500000, 85.31500000, 'Sanepa, Lalitpur', 7, 1, 'General health checkup visits.', 'default.png'),
(56, 46, 7, 9, 6, 'cv_46.pdf', 'id_46.jpg', 'approved', 4.9, 27.71200000, 85.31200000, 'Sanepa, Lalitpur', 5, 1, 'Expert makeup and hair stylist.', 'default.png'),
(57, 47, 7, 9, 4, 'cv_47.pdf', 'id_47.jpg', 'approved', 4.5, 27.70200000, 85.30200000, 'Sanepa, Lalitpur', 8, 1, 'Skin care and facial specialist.', 'default.png'),
(58, 48, 7, 9, 2, 'cv_48.pdf', 'id_48.jpg', 'pending', 0.0, 27.73200000, 85.34200000, 'Sanepa, Lalitpur', 10, 1, 'Bridal makeup artist at home.', 'default.png'),
(59, 49, 7, 9, 8, 'cv_49.pdf', 'id_49.jpg', 'approved', 4.7, 27.68200000, 85.33200000, 'Sanepa, Lalitpur', 12, 1, 'Professional nail artist.', 'default.png'),
(60, 50, 7, 9, 5, 'cv_50.pdf', 'id_50.jpg', 'approved', 4.6, 27.72200000, 85.32200000, 'Sanepa, Lalitpur', 6, 1, 'Home parlour and spa services.', 'default.png'),
(61, 51, 5, 8, 6, '1769798500_cv_final hm.pdf', '1769798500_ctz_contact.jpg', 'approved', 0.0, 0.00000000, 0.00000000, 'Sanepa, Lalitpur', 3, 1, 'I can\'t look like keema noodles that\'s why l check your health.', 'provider_51_1769798935.jpg'),
(62, 52, 7, 9, 6, '1770020396_cv_erd.pdf', '1770020396_ctz_er_diagram.png', 'approved', 0.0, 0.00000000, 0.00000000, 'Sanepa, Lalitpur', 7, 1, NULL, 'default_user.png'),
(63, 55, 4, 7, 7, '1770026385_cv_erd.pdf', '1770026385_ctz_er_diagram.png', 'approved', 0.0, 0.00000000, 0.00000000, 'Sanepa, Lalitpur', 7, 1, NULL, 'default_user.png'),
(64, 56, 3, 5, 7, '1770053405_cv_lastlabnp.pdf', '1770053405_ctz_er_diagram.png', 'approved', 0.0, 27.69755000, 85.30443000, 'Sanepa, Lalitpur', 9, 1, NULL, 'default_user.png'),
(65, 57, 7, 9, 8, '1770107510_cv_erd.pdf', '1770107510_ctz_er_diagram.png', 'approved', 0.0, 27.69468844, 85.30125739, 'Sanepa, Lalitpur', 9, 0, NULL, 'default_user.png'),
(66, 60, 5, 8, 5, '1770112704_cv_Intro_to_management.pdf', '1770112704_ctz_er_diagram.png', 'approved', 0.0, 27.69477124, 85.30108969, 'Sanepa, Lalitpur', 4, 1, NULL, 'default_user.png'),
(76, 64, 5, 8, 9, '1770184768_cv_misfinal.pdf', '1770184768_ctz_book.jpg', 'approved', 0.0, 27.67732000, 85.42897000, 'Bhaktapur, Bagmati Province NP', 10, 1, NULL, 'default_user.png'),
(77, 67, 5, 8, 8, '1770276297_cv_erd.pdf', '1770276297_ctz_er_diagram.png', 'approved', 0.0, 27.69476565, 85.30108016, 'Kathmandu City Center', 10, 0, NULL, 'default_user.png'),
(78, 68, 4, 7, 3, '1770288657_cv_SikshaSetu.pdf', '1770288657_ctz_erd.pdf', 'approved', 0.0, 27.69476202, 85.30110667, 'Pātan, Bagmati Province NP', 10, 1, NULL, 'default_user.png'),
(79, 73, 4, 7, 6, '1770625678_cv_LSP_Final__1___1_ (1).pdf', '1770625678_ctz_dfd.png', 'approved', 0.0, 27.70051425, 85.30111523, 'Bhaktapur, Bagmati Province NP', 30, 1, NULL, 'default_user.png'),
(81, 77, 3, 5, 1, '1775312164_cv_AdminflowFINAL.drawio (1).pdf', '1775312164_ctz_AdminflowFINAL.drawio (1).pdf', 'approved', 0.0, 27.70044896, 85.30120832, 'Pātan, Bagmati Province NP', 12, 1, NULL, 'default_user.png');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `role` enum('user','provider','admin') NOT NULL,
  `status` enum('active','pending','blocked') DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `latitude` decimal(10,8) DEFAULT NULL,
  `longitude` decimal(11,8) DEFAULT NULL,
  `city_name` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `full_name`, `email`, `password`, `phone`, `role`, `status`, `created_at`, `latitude`, `longitude`, `city_name`) VALUES
(1, 'Purnima Tamang', 'p@gmail.com', '$2y$10$DKnhq3pI/bvo24GZ6KpFzuwuNRRAZxY0ie.56F0yZ3bJz.aC2tFKu', '9845324568', 'user', 'active', '2026-01-19 03:33:36', NULL, NULL, NULL),
(2, 'admin', 'admin@gmail.com', '$2y$10$qUsP1UovJAxR9eRFd8bl1eesqMdAU1av1sdYbn0Oizw7.MxFyp5ti', '9845324567', 'admin', 'active', '2026-01-19 04:12:32', NULL, NULL, NULL),
(25, 'Simran ', 's@gmail.com', '$2y$10$Q0nn0Nkse9aiwTzf7R0A5eoEqk6NdBTQabMmlf.7V62pp2b94R5kq', '9845324567', 'provider', 'active', '2026-01-21 13:40:50', NULL, NULL, NULL),
(26, 'Prerana', 'sewasathi21@gmail.com', '$2y$10$5GDMgyc1MJYo0MaXOIb1tOdrxq0yn8EjRISMZ8by8krsQ7L0OEd2e', '9845215575', 'provider', 'active', '2026-01-21 13:43:07', NULL, NULL, NULL),
(28, 'Sanskriti Maharjan', 'san@gmail.com', '$2y$10$wi8FPDf05ljpxPKHcjcVD.csCnMdTTdp1/kBthbxw0eo0mkIUG3hK', '9813131880', 'provider', 'active', '2026-01-30 07:45:05', NULL, NULL, NULL),
(29, 'Simran Maharjan', 'simran@gmail.com', '$2y$10$l13g4fZP2of2CQyOndHNPeiWoIBG9xjcKXYQdqgaxcRhvAYP3NEU6', '9813425161', 'provider', 'active', '2026-01-30 07:51:48', NULL, NULL, NULL),
(30, 'Wangden Lama', 'wang@gmail.com', '$2y$10$RunGpQAtyGB6qreWhAtUheArVgnzwvXj7mDx3uRyyO1pSO5eLn1oG', '9812344165', '', 'active', '2026-01-30 08:11:29', NULL, NULL, NULL),
(31, 'Ram Bahadur', 'ram@example.com', '$2y$10$sIpWb0hdITZWbD6Cn/vVrO7jIu2AVsiGj1tBvC17rU8F/oZdic2f2', '9801234560', 'provider', 'active', '2026-01-30 08:28:23', NULL, NULL, NULL),
(32, 'Sita Kumari', 'sita@example.com', '$2y$10$sIpWb0hdITZWbD6Cn/vVrO7jIu2AVsiGj1tBvC17rU8F/oZdic2f2', '9801234561', 'provider', 'active', '2026-01-30 08:28:23', NULL, NULL, NULL),
(33, 'Hari Prasad', 'hari@example.com', '$2y$10$sIpWb0hdITZWbD6Cn/vVrO7jIu2AVsiGj1tBvC17rU8F/oZdic2f2', '9801234562', 'provider', 'active', '2026-01-30 08:28:23', NULL, NULL, NULL),
(34, 'Gita Devi', 'gita@example.com', '$2y$10$sIpWb0hdITZWbD6Cn/vVrO7jIu2AVsiGj1tBvC17rU8F/oZdic2f2', '9801234563', 'provider', 'active', '2026-01-30 08:28:23', NULL, NULL, NULL),
(35, 'Madan Krishna', 'madan@example.com', '$2y$10$sIpWb0hdITZWbD6Cn/vVrO7jIu2AVsiGj1tBvC17rU8F/oZdic2f2', '9801234564', 'provider', 'active', '2026-01-30 08:28:23', NULL, NULL, NULL),
(36, 'Arjun Thapa', 'arjun@example.com', '$2y$10$sIpWb0hdITZWbD6Cn/vVrO7jIu2AVsiGj1tBvC17rU8F/oZdic2f2', '9801234565', 'provider', 'active', '2026-01-30 08:28:23', NULL, NULL, NULL),
(37, 'Maya Rai', 'maya@example.com', '$2y$10$sIpWb0hdITZWbD6Cn/vVrO7jIu2AVsiGj1tBvC17rU8F/oZdic2f2', '9801234566', 'provider', 'active', '2026-01-30 08:28:23', NULL, NULL, NULL),
(39, 'Pooja Karki', 'pooja@example.com', '$2y$10$sIpWb0hdITZWbD6Cn/vVrO7jIu2AVsiGj1tBvC17rU8F/oZdic2f2', '9801234568', 'provider', 'active', '2026-01-30 08:28:23', NULL, NULL, NULL),
(40, 'Kiran Lama', 'kiran@example.com', '$2y$10$sIpWb0hdITZWbD6Cn/vVrO7jIu2AVsiGj1tBvC17rU8F/oZdic2f2', '9801234569', 'provider', 'active', '2026-01-30 08:28:23', NULL, NULL, NULL),
(41, 'Samir KC', 'samir@example.com', '$2y$10$sIpWb0hdITZWbD6Cn/vVrO7jIu2AVsiGj1tBvC17rU8F/oZdic2f2', '9801234570', 'provider', 'active', '2026-01-30 08:28:23', NULL, NULL, NULL),
(42, 'Anjali Gurung', 'anjali@example.com', '$2y$10$sIpWb0hdITZWbD6Cn/vVrO7jIu2AVsiGj1tBvC17rU8F/oZdic2f2', '9801234571', 'provider', 'active', '2026-01-30 08:28:23', NULL, NULL, NULL),
(43, 'Kabita Shah', 'kabita@example.com', '$2y$10$sIpWb0hdITZWbD6Cn/vVrO7jIu2AVsiGj1tBvC17rU8F/oZdic2f2', '9801234572', 'provider', 'active', '2026-01-30 08:28:23', NULL, NULL, NULL),
(44, 'Suman Pandey', 'suman@example.com', '$2y$10$sIpWb0hdITZWbD6Cn/vVrO7jIu2AVsiGj1tBvC17rU8F/oZdic2f2', '9801234573', 'provider', 'active', '2026-01-30 08:28:23', NULL, NULL, NULL),
(45, 'Bishal Tamang', 'bishal@example.com', '$2y$10$sIpWb0hdITZWbD6Cn/vVrO7jIu2AVsiGj1tBvC17rU8F/oZdic2f2', '9801234574', 'provider', 'active', '2026-01-30 08:28:23', NULL, NULL, NULL),
(46, 'Reema Sen', 'reema@example.com', '$2y$10$sIpWb0hdITZWbD6Cn/vVrO7jIu2AVsiGj1tBvC17rU8F/oZdic2f2', '9801234575', 'provider', 'active', '2026-01-30 08:28:23', NULL, NULL, NULL),
(47, 'Sunita Magar', 'sunita@example.com', 'Password123', '9801234576', 'provider', 'active', '2026-01-30 08:28:23', NULL, NULL, NULL),
(48, 'Priya Jha', 'priya@example.com', 'Password123', '9801234577', 'provider', 'active', '2026-01-30 08:28:23', NULL, NULL, NULL),
(49, 'Neha Bajracharya', 'neha@example.com', 'Password123', '9801234578', 'provider', 'active', '2026-01-30 08:28:23', NULL, NULL, NULL),
(50, 'Deepa Khatri', 'deepa@example.com', 'Password123', '9801234579', 'provider', 'active', '2026-01-30 08:28:23', NULL, NULL, NULL),
(51, 'Yumphuhang Tumbahangphe', 'yum@gmail.com', '$2y$10$BCJOU7ZudNj3tv.swBPuI.wwovkHwPhQ5y/5/6lmCwmLDNGHu0Re.', '9813131880', 'provider', 'active', '2026-01-30 18:40:44', NULL, NULL, NULL),
(52, 'Sahira Tamang', 'sahira@gmail.com', '$2y$10$jL43NiOeQ6fhndaXQaz2buKOdHE5TgDc2dzzAXA2gX1kS8qkbicpS', '9813131880', 'provider', 'active', '2026-02-02 08:19:24', NULL, NULL, NULL),
(53, 'Taju Maharjan', 'taju@gmail.com', '$2y$10$C9dHtsNsXDme4XsY/2pj1.fp7k0ngLEIBKaYDfiQ7uIsieKIUMlwG', '9876543211', '', 'active', '2026-02-02 09:17:54', NULL, NULL, NULL),
(54, 'Ray Lama', 'ray@gmail.com', '$2y$10$jQ//Wr54Balcx7RriLLXleyUAEXOSAZQZiWTCXIGZHsNrPWi/0czC', '9813293822', '', 'active', '2026-02-02 09:23:17', NULL, NULL, NULL),
(55, 'Sujita Gopali', 'su@gmail.com', '$2y$10$YfJrLdxb8CDfJq2cmya9A.YSei5NARfDPeSmz6XRDiZWuXS.JRC5O', '9813293822', 'provider', 'active', '2026-02-02 09:59:10', NULL, NULL, NULL),
(56, 'Sangita Rai', 'sang@gmail.com', '$2y$10$FQCjx9zJaH9Et6vwFEda0..tRJJFfj5XrKFV7j46GCZFWY9WD1l5i', '9845215575', 'provider', 'active', '2026-02-02 17:00:21', NULL, NULL, NULL),
(57, 'Manabi Ayer', 'manabi@gmail.com', '$2y$10$T3tePV/RUGfNa59yygVy6OxOL1SuZNpWpHM31K5/MybdUgZwAMNYO', '9813425161', 'provider', 'active', '2026-02-03 07:40:43', NULL, NULL, NULL),
(58, 'Smriti Chaudhary', 'smriti@gmail.com', '$2y$10$K/A4C5o0/0GcVxruvOzWy.BCiXoRD/mgWQqf0Kr.0Uvdx.lhuLcSa', '9876543211', 'user', 'active', '2026-02-03 08:33:48', NULL, NULL, NULL),
(60, 'Manish Ghising', 'manish@gmail.com', '$2y$10$aNxQGyDomPgwUNBa/8b5Pe5act24cKW/bM.xJO37tsrnEMP477ak6', '9812344165', 'provider', 'active', '2026-02-03 09:19:20', NULL, NULL, NULL),
(61, 'Maya Gurung', 'maya@gmail.com', '$2y$10$wGZrR9qpSi3.mxDFXs.mJO71FFX.JIl6Oc0IcHkYfjPTs2o2PWDvi', '9812344165', 'provider', 'pending', '2026-02-03 10:08:43', NULL, NULL, NULL),
(62, 'Tashi Gurung', 't@gmail.com', '$2y$10$Eb86YS8UuWasccryTyISh.WuDgrWCHWzlkKZYdqvR2xGCWlaz4f9y', '9812344165', 'provider', 'pending', '2026-02-03 15:16:22', NULL, NULL, NULL),
(63, 'Inaya Rai', 'i@gmail.com', '$2y$10$TVlLCpE/Za.yi2kOjxTI9u0.C5DmM2pVBOVytlBPi4joEdG0mwTs6', '9813425161', 'provider', 'active', '2026-02-04 04:44:34', 27.68519000, 85.30887000, NULL),
(64, 'Bishal Tamang', 'bb@gmail.com', '$2y$10$8L0u9M65HbM0/jE11vaoKerTn.bPYabDuHz32Q1TSwhauJy6jbg5W', '9876543211', 'provider', 'active', '2026-02-04 05:58:25', 27.67732000, 85.42897000, NULL),
(65, 'Dhawa Lama', 'dhawa@gmail.com', '$2y$10$2mxbaKHJRWW7FZIPTdcFm.BM3emALGlAJY.Ez2KPhsesBloiZ32Bu', '9813293825', 'user', 'active', '2026-02-05 03:57:51', NULL, NULL, NULL),
(67, 'Maya Singh', 'ms@gmail.com', '$2y$10$l6WI3PBdUZGB/518R/rqre2vXJBOH1XKvTXUzwI1JsianJj3/Peuy', '9812344165', 'provider', 'active', '2026-02-05 07:23:43', 27.70169000, 85.32060000, NULL),
(68, 'Linlin Tamang', 'linlin@gmail.com', '$2y$10$bI2ZpOAuI3z9./CQuWXPEe0vWJd.WYdRBsSFya9rHk/70EtpTN9my', '9813293825', 'provider', 'active', '2026-02-05 10:49:50', 27.67658000, 85.31417000, NULL),
(69, 'Raybin Tamang', 'raybin@gmail.com', '$2y$10$E89gfPksLvG28YqMc9Jp6OZZA0Qb80pm6.9BopO55EIINljxgFbum', '9813131880', 'user', 'active', '2026-02-05 10:52:03', NULL, NULL, NULL),
(70, 'Jenisha Maharjan', 'purnimatamang0077@gmail.com', '$2y$10$QPZ4n5WU7oTjV3HayDxbnO3V4wFlKR0FtFfFyPiP93WGjzTLrCFxK', '9813131880', 'user', 'active', '2026-02-05 19:49:58', NULL, NULL, NULL),
(71, 'Jenisha Magar', 'jenishamahrjan285@gmail.com', '$2y$10$dqEr.C1DLxY6OWfdp0SY/.TmdkG/O.LRxOl2ooiS5lAt.aJkwnzL2', '9813131880', 'user', 'active', '2026-02-06 15:54:13', NULL, NULL, NULL),
(72, 'Jenisha Mahar', 'jenishamaharjan285@gmail.com', '$2y$10$VhDw3FBt76V6IuXvK74M/efhdkdbtMYI62gx41LKqfuZWT2tYYZE.', '9813131880', 'user', 'active', '2026-02-07 07:39:00', NULL, NULL, NULL),
(73, 'Yogesh Rawat', 'yogesh@gmail.com', '$2y$10$EgCE186CvLTVRFMesS.2/OyRdDQfRzF.CkTaBaKWvqZ2HFdqyVCme', '9845215575', 'provider', 'active', '2026-02-09 08:26:56', 27.67298000, 85.43005000, NULL),
(74, 'Subina Maharjann', 'subina@gmail.com', '$2y$10$6rDIv3IgOsTIjkpODws7aemVSSlFKUipF3PqWNz8LjH1ZoNBVBKIy', '9845215575', 'user', 'active', '2026-04-01 16:32:35', NULL, NULL, NULL),
(75, 'sujal munikar', 'sujal@gmail.com', '$2y$10$BVW/mZrvYy32sPMGkmWG.O5.0z3XTD4It7pmiimwDMZkxDIemVbIO', '9845215575', 'provider', 'active', '2026-04-02 10:17:16', 27.86424000, 84.92830000, NULL),
(76, 'Sankriti Maharjan', 'sanskritimaharjan11@gmail.com', '$2y$10$WMQUfhhEce2aUjesdUNZeO9s13FB5ldnIQBHdL4hPcJsvo7MgWBhK', '9813425678', 'user', 'active', '2026-04-03 16:30:29', NULL, NULL, NULL),
(77, 'Poonam Tamang', 'poonam@gmail.com', '$2y$10$NkQOBQtgVKDKv7yrjWgzpujB9NjGwEh.4uWu/q5Hld3Z2L0ltZSf6', '9812344165', 'provider', 'active', '2026-04-04 14:15:08', 27.67658000, 85.31417000, NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `appointments`
--
ALTER TABLE `appointments`
  ADD PRIMARY KEY (`appointment_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `provider_id` (`provider_id`),
  ADD KEY `service_id` (`service_id`);

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`booking_id`),
  ADD KEY `customer_id` (`customer_id`),
  ADD KEY `provider_id` (`provider_id`),
  ADD KEY `service_id` (`service_id`);

--
-- Indexes for table `contact_messages`
--
ALTER TABLE `contact_messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`notification_id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`payment_id`),
  ADD KEY `appointment_id` (`appointment_id`);

--
-- Indexes for table `provider_services`
--
ALTER TABLE `provider_services`
  ADD PRIMARY KEY (`id`),
  ADD KEY `provider_id` (`provider_id`),
  ADD KEY `service_id` (`service_id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`review_id`),
  ADD UNIQUE KEY `unique_booking_review` (`booking_id`),
  ADD KEY `fk_review_user` (`user_id`),
  ADD KEY `fk_review_provider` (`provider_id`);

--
-- Indexes for table `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`service_id`),
  ADD KEY `fk_category` (`category_id`);

--
-- Indexes for table `service_categories`
--
ALTER TABLE `service_categories`
  ADD PRIMARY KEY (`category_id`);

--
-- Indexes for table `service_providers`
--
ALTER TABLE `service_providers`
  ADD PRIMARY KEY (`provider_id`),
  ADD KEY `user_id` (`user_id`);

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
-- AUTO_INCREMENT for table `appointments`
--
ALTER TABLE `appointments`
  MODIFY `appointment_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `booking_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=106;

--
-- AUTO_INCREMENT for table `contact_messages`
--
ALTER TABLE `contact_messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `notification_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `payment_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `provider_services`
--
ALTER TABLE `provider_services`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=42;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `review_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT for table `services`
--
ALTER TABLE `services`
  MODIFY `service_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `service_categories`
--
ALTER TABLE `service_categories`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `service_providers`
--
ALTER TABLE `service_providers`
  MODIFY `provider_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=82;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=78;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `appointments`
--
ALTER TABLE `appointments`
  ADD CONSTRAINT `appointments_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `appointments_ibfk_2` FOREIGN KEY (`provider_id`) REFERENCES `service_providers` (`provider_id`),
  ADD CONSTRAINT `appointments_ibfk_3` FOREIGN KEY (`service_id`) REFERENCES `services` (`service_id`);

--
-- Constraints for table `bookings`
--
ALTER TABLE `bookings`
  ADD CONSTRAINT `bookings_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `bookings_ibfk_2` FOREIGN KEY (`provider_id`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `bookings_ibfk_3` FOREIGN KEY (`service_id`) REFERENCES `services` (`service_id`);

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`appointment_id`) REFERENCES `appointments` (`appointment_id`);

--
-- Constraints for table `provider_services`
--
ALTER TABLE `provider_services`
  ADD CONSTRAINT `provider_services_ibfk_1` FOREIGN KEY (`provider_id`) REFERENCES `service_providers` (`provider_id`),
  ADD CONSTRAINT `provider_services_ibfk_2` FOREIGN KEY (`service_id`) REFERENCES `services` (`service_id`);

--
-- Constraints for table `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `fk_review_booking` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`booking_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_review_provider` FOREIGN KEY (`provider_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_review_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `services`
--
ALTER TABLE `services`
  ADD CONSTRAINT `fk_category` FOREIGN KEY (`category_id`) REFERENCES `service_categories` (`category_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `services_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `service_categories` (`category_id`);

--
-- Constraints for table `service_providers`
--
ALTER TABLE `service_providers`
  ADD CONSTRAINT `service_providers_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
