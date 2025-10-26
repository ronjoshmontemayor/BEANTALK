-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Oct 26, 2025 at 01:43 PM
-- Server version: 8.4.3
-- PHP Version: 8.3.16

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `beantalk`
--

-- --------------------------------------------------------

--
-- Table structure for table `answers`
--

CREATE TABLE `answers` (
  `id` int NOT NULL,
  `post_id` int NOT NULL,
  `user_id` int NOT NULL,
  `content` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `answers`
--

INSERT INTO `answers` (`id`, `post_id`, `user_id`, `content`, `created_at`, `updated_at`) VALUES
(1, 18, 43, 'lsahdfoiwhfoiqwhf', '2025-10-21 03:37:39', '2025-10-21 03:37:39'),
(2, 18, 43, 'this is the part where you', '2025-10-21 03:59:25', '2025-10-21 03:59:25'),
(3, 18, 42, 'asd\nwdflokuwehfwoiuefhi', '2025-10-26 12:53:16', '2025-10-26 12:53:16'),
(4, 18, 42, 'asd asd asd asd asd', '2025-10-26 13:10:58', '2025-10-26 13:10:58'),
(5, 18, 43, 'asd asd asd asd asd', '2025-10-26 13:11:37', '2025-10-26 13:11:37'),
(6, 18, 43, 'asd asd asd asd asd', '2025-10-26 13:26:42', '2025-10-26 13:26:42');

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `actor_id` int NOT NULL,
  `post_id` int DEFAULT NULL,
  `type` varchar(50) NOT NULL,
  `message` varchar(255) NOT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `user_id`, `actor_id`, `post_id`, `type`, `message`, `is_read`, `created_at`) VALUES
(1, 42, 43, 18, 'answer', '123123 123123 answered your question: 123 123 123 123', 0, '2025-10-26 13:11:37'),
(2, 42, 43, 18, 'answer', '123123 123123 answered your question: 123 123 123 123', 0, '2025-10-26 13:26:42');

-- --------------------------------------------------------

--
-- Table structure for table `post_likes`
--

CREATE TABLE `post_likes` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `post_id` int NOT NULL,
  `status` enum('like','unlike') NOT NULL DEFAULT 'like',
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `post_likes`
--

INSERT INTO `post_likes` (`id`, `user_id`, `post_id`, `status`, `updated_at`) VALUES
(1, 42, 18, 'like', '2025-10-26 13:10:49'),
(2, 43, 18, 'like', '2025-10-21 03:28:19');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `role_id` int NOT NULL,
  `user_type` enum('student','teacher','admin') NOT NULL DEFAULT 'student',
  `id_number` varchar(20) NOT NULL,
  `email` varchar(100) NOT NULL,
  `firstname` varchar(50) NOT NULL,
  `lastname` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `id_upload_path` varchar(255) DEFAULT NULL,
  `status` enum('pending','approved','rejected') DEFAULT 'pending',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `registration_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `rejected_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `role_id`, `user_type`, `id_number`, `email`, `firstname`, `lastname`, `password`, `id_upload_path`, `status`, `created_at`, `updated_at`, `registration_date`, `rejected_at`) VALUES
(41, 1, 'admin', '0', 'admin@gnc.edu.ph', 'System', 'Administrator', '$2b$10$bJiY6OJ/AEjfW6GCpFQ1eOJSv9rfBRdyepTEbOiwBhaRBn42qEz7K', NULL, 'approved', '2025-09-24 04:11:38', '2025-09-24 04:11:38', '2025-09-23 20:11:38', NULL),
(42, 3, 'student', '123123123', '123@gnc.edu.ph', '123', '123', '$2y$10$KbWJF8chu5mkRNJmGm46SONcTETD9vY80r15nr1mOzGsImsxPWvMu', '../students_ID_verification/68d300c246b86_1.jpg', 'approved', '2025-09-24 04:19:14', '2025-09-24 04:19:31', '2025-09-23 20:19:14', NULL),
(43, 3, 'student', '123123321', '123123@gnc.edu.ph', '123123', '123123', '$2y$10$bYjdSlD7H5zKB2AH1DrQAe64qnGlrifVBFzW85wZrhuHAERnS0bUy', '../students_ID_verification/68d9bb3e8693b_1.jpg', 'approved', '2025-09-29 06:48:30', '2025-09-29 06:48:41', '2025-09-28 22:48:30', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `user_posts`
--

CREATE TABLE `user_posts` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `title` varchar(150) NOT NULL,
  `details` text NOT NULL,
  `tags` varchar(255) DEFAULT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `user_posts`
--

INSERT INTO `user_posts` (`id`, `user_id`, `title`, `details`, `tags`, `image_path`, `created_at`) VALUES
(13, 42, 'how to print in python how to print in python', 'how to print in python how to print in python how to print in python how to print in python how to print in python how to print in python how to print in python how to print in python how to print in python how to print in python', 'asd', NULL, '2025-10-16 04:16:01'),
(14, 41, 'how to print in python how to print in python', 'how to print in python how to print in python how to print in python how to print in python how to print in python how to print in python how to print in python how to print in python how to print in python how to print in python how to print in python how to print in python how to print in python how to print in python how to print in python how to print in python how to print in python how to print in python how to print in python how to print in python', 'how to print in python', NULL, '2025-10-16 04:29:37'),
(15, 42, '123 123 123 123 123 123 123 123 123 123 123 123', '123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123', '123 123', NULL, '2025-10-16 04:35:15'),
(16, 42, '123 123 123 123 123 123 123 123 123 123 123 123', '123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123 123', '123 123', NULL, '2025-10-16 15:12:28'),
(17, 42, 'asd asd asd asd asd asd asd asd asd asd', 'asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd asd', 'java', NULL, '2025-10-16 17:01:15'),
(18, 42, '123 123 123 123', '123 123 123 123123 123 123 123123 123 123 123123 123 123 123123 123 123 123123 123 123 123123 123 123 123123 123 123 123123 123 123 123123 123 123 123123 123 123 123123 123 123 123123 123 123 123123 123 123 123123 123 123 123123 123 123 123123 123 123 123', 'java', NULL, '2025-10-18 17:55:21');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `answers`
--
ALTER TABLE `answers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_post_id` (`post_id`),
  ADD KEY `fk_ans_user` (`user_id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `post_id` (`post_id`),
  ADD KEY `fk_notif_actor` (`actor_id`);

--
-- Indexes for table `post_likes`
--
ALTER TABLE `post_likes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_user_post` (`user_id`,`post_id`),
  ADD KEY `idx_post_id` (`post_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `id_number` (`id_number`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `user_posts`
--
ALTER TABLE `user_posts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `answers`
--
ALTER TABLE `answers`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `post_likes`
--
ALTER TABLE `post_likes`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT for table `user_posts`
--
ALTER TABLE `user_posts`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `answers`
--
ALTER TABLE `answers`
  ADD CONSTRAINT `fk_ans_post` FOREIGN KEY (`post_id`) REFERENCES `user_posts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_ans_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `fk_notif_actor` FOREIGN KEY (`actor_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_notif_post` FOREIGN KEY (`post_id`) REFERENCES `user_posts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_notif_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `post_likes`
--
ALTER TABLE `post_likes`
  ADD CONSTRAINT `fk_pl_post` FOREIGN KEY (`post_id`) REFERENCES `user_posts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_pl_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_posts`
--
ALTER TABLE `user_posts`
  ADD CONSTRAINT `user_posts_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
