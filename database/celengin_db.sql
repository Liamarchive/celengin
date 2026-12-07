-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 04 Des 2026 pada 09.41
-- Versi server: 10.4.22-MariaDB
-- Versi PHP: 7.3.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `celengin_db`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `transactions`
--

CREATE TABLE `transactions` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `category` enum('Housing & Utilities','Food & Dining','Transport','Entertainment','Salary','Investment','Others') NOT NULL,
  `amount` int(11) NOT NULL CHECK (`amount` > 0),
  `is_income` tinyint(1) NOT NULL,
  `date` date NOT NULL,
  `description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `transactions`
--

INSERT INTO `transactions` (`id`, `user_id`, `category`, `amount`, `is_income`, `date`, `description`) VALUES
(1, 1, 'Salary', 500000, 1, '2026-12-01', 'Side job'),
(2, 1, 'Food & Dining', 65000, 0, '2026-12-01', 'Lunch'),
(3, 1, 'Transport', 20000, 0, '2026-12-01', 'Bus to campus'),
(4, 1, 'Food & Dining', 100000, 0, '2026-11-30', 'Dinner with friends'),
(5, 1, 'Transport', 20000, 0, '2026-11-30', NULL),
(6, 1, 'Salary', 200000, 1, '2026-11-29', 'Tutoring'),
(7, 1, 'Food & Dining', 125000, 0, '2026-11-29', NULL),
(8, 1, 'Housing & Utilities', 100000, 0, '2026-11-28', 'Internet bill'),
(9, 1, 'Transport', 20000, 0, '2026-11-28', NULL),
(10, 1, 'Entertainment', 75000, 0, '2026-11-27', 'Movie tickets'),
(11, 1, 'Food & Dining', 205000, 0, '2026-11-26', 'Groceries'),
(12, 1, 'Salary', 300000, 1, '2026-11-26', 'Design gig'),
(13, 1, 'Food & Dining', 45000, 0, '2026-11-25', 'Coffee & snacks'),
(14, 1, 'Housing & Utilities', 300000, 0, '2026-11-24', 'Electricity & water'),
(15, 1, 'Transport', 55000, 0, '2026-11-24', 'Online ride'),
(16, 1, 'Entertainment', 150000, 0, '2026-11-23', 'Streaming & games'),
(17, 1, 'Food & Dining', 95000, 0, '2026-11-22', NULL),
(18, 1, 'Salary', 700000, 1, '2026-11-22', 'Project bonus'),
(19, 1, 'Investment', 250000, 1, '2026-11-21', 'Mutual fund return'),
(20, 1, 'Transport', 30000, 0, '2026-11-20', 'Fuel top-up'),
(21, 1, 'Food & Dining', 350000, 0, '2026-11-19', 'Monthly groceries'),
(22, 1, 'Transport', 20000, 0, '2026-11-19', NULL),
(23, 1, 'Food & Dining', 80000, 0, '2026-11-18', 'Weekend brunch'),
(24, 1, 'Entertainment', 120000, 0, '2026-11-17', 'Concert merch'),
(25, 1, 'Housing & Utilities', 250000, 0, '2026-11-16', 'Boarding house fee'),
(26, 1, 'Salary', 1000000, 1, '2026-11-16', 'Freelance'),
(27, 1, 'Food & Dining', 60000, 0, '2026-11-14', 'Lunch'),
(28, 1, 'Transport', 40000, 0, '2026-11-13', 'Online ride'),
(29, 1, 'Salary', 400000, 1, '2026-11-12', 'Tutoring'),
(30, 1, 'Salary', 4000000, 1, '2026-11-11', 'Monthly salary'),
(31, 1, 'Food & Dining', 110000, 0, '2026-11-10', 'Dinner'),
(32, 1, 'Investment', 150000, 1, '2026-11-08', 'Stock dividend'),
(33, 1, 'Entertainment', 90000, 0, '2026-11-07', 'Bookstore'),
(34, 1, 'Housing & Utilities', 100000, 0, '2026-11-05', 'Internet bill'),
(35, 1, 'Food & Dining', 230000, 0, '2026-11-03', 'Groceries'),
(36, 1, 'Transport', 20000, 0, '2026-11-02', NULL),
(37, 1, 'Entertainment', 200000, 0, '2026-10-25', 'Hangout & karaoke'),
(38, 1, 'Food & Dining', 320000, 0, '2026-10-19', 'Monthly groceries'),
(39, 1, 'Housing & Utilities', 250000, 0, '2026-10-16', 'Boarding house fee'),
(40, 1, 'Salary', 4000000, 1, '2026-10-11', 'Monthly salary'),
(41, 2, 'Salary', 350000, 1, '2026-12-01', 'Freelance edit video'),
(42, 2, 'Food & Dining', 55000, 0, '2026-12-01', 'Breakfast & coffee'),
(43, 2, 'Transport', 35000, 0, '2026-12-01', 'Online ride'),
(44, 2, 'Food & Dining', 90000, 0, '2026-11-30', 'Dinner'),
(45, 2, 'Entertainment', 180000, 0, '2026-11-30', 'Futsal & snacks'),
(46, 2, 'Transport', 25000, 0, '2026-11-29', 'Fuel'),
(47, 2, 'Food & Dining', 135000, 0, '2026-11-29', 'Lunch with team'),
(48, 2, 'Salary', 600000, 1, '2026-11-28', 'Logo project'),
(49, 2, 'Housing & Utilities', 150000, 0, '2026-11-28', 'Internet bill'),
(50, 2, 'Food & Dining', 275000, 0, '2026-11-27', 'Groceries'),
(51, 2, 'Transport', 20000, 0, '2026-11-27', NULL),
(52, 2, 'Investment', 300000, 1, '2026-11-26', 'Crypto profit'),
(53, 2, 'Entertainment', 65000, 0, '2026-11-26', 'Game top-up'),
(54, 2, 'Food & Dining', 70000, 0, '2026-11-25', NULL),
(55, 2, 'Housing & Utilities', 350000, 0, '2026-11-24', 'Electricity & water'),
(56, 2, 'Transport', 45000, 0, '2026-11-24', 'Online ride'),
(57, 2, 'Salary', 250000, 1, '2026-11-23', 'Tutoring'),
(58, 2, 'Food & Dining', 120000, 0, '2026-11-22', 'Dinner with family'),
(59, 2, 'Entertainment', 250000, 0, '2026-11-21', 'Concert ticket'),
(60, 2, 'Transport', 30000, 0, '2026-11-20', 'Fuel'),
(61, 2, 'Food & Dining', 400000, 0, '2026-11-19', 'Monthly groceries'),
(62, 2, 'Salary', 800000, 1, '2026-11-18', 'Project bonus'),
(63, 2, 'Food & Dining', 85000, 0, '2026-11-17', 'Lunch'),
(64, 2, 'Housing & Utilities', 300000, 0, '2026-11-16', 'Boarding house fee'),
(65, 2, 'Transport', 20000, 0, '2026-11-15', NULL),
(66, 2, 'Investment', 200000, 1, '2026-11-14', 'Stock dividend'),
(67, 2, 'Entertainment', 95000, 0, '2026-11-13', 'Movie & popcorn'),
(68, 2, 'Food & Dining', 105000, 0, '2026-11-12', 'Dinner'),
(69, 2, 'Salary', 3500000, 1, '2026-11-10', 'Monthly salary'),
(70, 2, 'Transport', 50000, 0, '2026-11-08', 'Online ride'),
(71, 2, 'Food & Dining', 260000, 0, '2026-11-06', 'Groceries'),
(72, 2, 'Housing & Utilities', 150000, 0, '2026-11-05', 'Internet bill'),
(73, 2, 'Entertainment', 130000, 0, '2026-11-03', 'Streaming & games'),
(74, 2, 'Food & Dining', 75000, 0, '2026-11-02', 'Lunch'),
(75, 2, 'Salary', 450000, 1, '2026-10-27', 'Freelance'),
(76, 2, 'Food & Dining', 380000, 0, '2026-10-20', 'Monthly groceries'),
(77, 2, 'Housing & Utilities', 300000, 0, '2026-10-16', 'Boarding house fee'),
(78, 2, 'Salary', 3500000, 1, '2026-10-10', 'Monthly salary'),
(81, 4, 'Food & Dining', 250000, 0, '2026-12-04', 'Dinar Resto');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(100) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `date_of_birth` varchar(30) NOT NULL,
  `gender` enum('Laki-laki','Perempuan') NOT NULL,
  `phone` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `full_name`, `email`, `date_of_birth`, `gender`, `phone`) VALUES
(1, 'spookyijo', 'spooky123', 'Spooky Ijo', 'spookyijo@gmail.com', '1 September 2005', 'Perempuan', '0812 2583 4121'),
(2, 'spookybiru', 'spooky456', 'Spooky Biru', 'spookybiru@gmail.com', '14 Maret 2004', 'Perempuan', '0813 4477 2190'),
(4, 'variohitam', 'vario456', 'Vario 125', 'vario125@gmail.com', '6 January 2005', 'Laki-laki', '081222222222');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_transactions_user_date` (`user_id`,`date`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=82;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `transactions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
