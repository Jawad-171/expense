-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Apr 10, 2025 at 11:50 AM
-- Server version: 8.3.0
-- PHP Version: 8.2.18

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00" ;


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `expense_management`
--

-- --------------------------------------------------------

--
-- Table structure for table `collections`
--

DROP TABLE IF EXISTS `collections`;
CREATE TABLE IF NOT EXISTS `collections` (
  `id` int NOT NULL AUTO_INCREMENT,
  `member_id` int NOT NULL,
  `amount` int NOT NULL,
  `created_at` date NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `collections`
--

INSERT INTO `collections` (`id`, `member_id`, `amount`, `created_at`) VALUES
(1, 2, 1500, '2025-01-21'),
(2, 11, 1000, '2025-01-21'),
(3, 22, 500, '2025-01-21'),
(4, 23, 1200, '2025-01-21'),
(5, 20, 1400, '2025-01-21'),
(6, 25, 1200, '2025-01-21'),
(7, 28, 1200, '2025-01-21'),
(8, 30, 1200, '2025-01-21');

-- --------------------------------------------------------

--
-- Table structure for table `expense`
--

DROP TABLE IF EXISTS `expense`;
CREATE TABLE IF NOT EXISTS `expense` (
  `id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(50) NOT NULL,
  `expense_type` varchar(50) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `created_at` datetime NOT NULL,
  `exclude_member` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `expense`
--

INSERT INTO `expense` (`id`, `Name`, `expense_type`, `amount`, `created_at`, `exclude_member`) VALUES
(1, '', 'Lunch', 800.00, '2025-01-21 09:13:48', ''),
(2, '', 'Dinner', 900.00, '2025-01-21 09:14:05', '2'),
(3, '', 'Lunch', 700.00, '2025-01-21 10:06:44', '19,20'),
(4, '', 'Lunch', 800.00, '2025-01-21 10:44:40', ''),
(5, '', 'Lunch', 800.00, '2025-01-21 11:12:14', ''),
(6, '', 'Dinner', 700.00, '2025-01-21 11:12:38', '19,28'),
(7, '', 'Lunch', 800.00, '2025-01-21 11:17:16', ''),
(8, '', 'Dinner', 700.00, '2025-01-21 11:17:41', '19,28');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
CREATE TABLE IF NOT EXISTS `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `phone` varchar(40) NOT NULL,
  `balance` decimal(50,0) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=MyISAM AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `phone`, `balance`) VALUES
(19, 'hasseb', 'hasseb@gmail.com', '$2y$10$94vt/2tKrBcUv8um4jqAoeJGdI.Wn5QPuozy4ak5vTGQ7ttLkya0S', '03023215487', -986),
(28, 'farhan', 'farhan@gmail.com', NULL, '03012154789', 953),
(11, 'waqas', 'waqas@gmail.com', '$2y$10$p5oBqr3BeQa3L1KjSigPreZNok9Tz0jctoiZY2cDaGuNXVPGvJbGS', '301245123', 1012),
(15, 'azharkhan', 'azhar3@gmail.com', '$2y$10$x0S2ki4SAL5oXQThw7y8suKylnhJD7lZMVd/q0huziZUWA2BGgqJe', '03012416789', -1301),
(29, 'izaz uddin', 'izaz@gmail.com', '$2y$10$hFmY8hDa0NAkH4hnHQt0hOQkbvLZbhzCP74butp4O.nKkvlcdO24e', '030145789', -254),
(30, 'jawad', 'jawad@gmail.com', NULL, '030124547889', 946),
(25, 'talha', 'talha@gmail.com', NULL, '0301245789', 558);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
