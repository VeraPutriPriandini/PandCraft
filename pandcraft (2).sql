-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 12, 2026 at 03:26 PM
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
-- Database: `pandcraft`
--

-- --------------------------------------------------------

--
-- Table structure for table `activity_logs`
--

CREATE TABLE `activity_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `role` varchar(255) DEFAULT NULL,
  `action` varchar(255) NOT NULL,
  `table_name` varchar(255) DEFAULT NULL,
  `record_id` bigint(20) UNSIGNED DEFAULT NULL,
  `changes` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`changes`)),
  `ip_address` varchar(255) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `activity_logs`
--

INSERT INTO `activity_logs` (`id`, `user_id`, `role`, `action`, `table_name`, `record_id`, `changes`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES
(1, NULL, 'pemilik', 'CREATE', 'tb_produk', 19, '{\"old\":[],\"new\":{\"nama_produk\":\"Keranjang Anyam Pandan\",\"harga\":\"65000\",\"status_produk\":\"Tersedia\",\"stok\":\"3\",\"gambar\":\"1780564404_bosque.jpeg\",\"id_produk\":19}}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '2026-06-04 02:13:24', '2026-06-04 02:13:24'),
(2, NULL, 'pemilik', 'UPDATE', 'tb_produk', 19, '{\"old\":[],\"new\":{\"nama_produk\":\"Keranjang Anyam Pandan\",\"harga\":\"65000\",\"status_produk\":\"Tersedia\",\"stok\":\"3\",\"gambar\":\"1780564404_bosque.jpeg\",\"id_produk\":19}}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '2026-06-04 02:14:08', '2026-06-04 02:14:08'),
(3, NULL, 'pemilik', 'DELETE', 'tb_produk', 19, '{\"old\":{\"id_produk\":19,\"nama_produk\":\"Tikar Anyam Pandan\",\"harga\":\"75000\",\"stok\":3,\"status_produk\":\"Tersedia\",\"gambar\":\"1780564404_bosque.jpeg\"},\"new\":[]}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '2026-06-04 02:16:22', '2026-06-04 02:16:22'),
(4, NULL, 'pemilik', 'DELETE', 'tb_produk', 7, '{\"old\":{\"id_produk\":7,\"nama_produk\":\"Tikar Anyam Pandan\",\"harga\":\"45000\",\"stok\":1,\"status_produk\":\"Tersedia\",\"gambar\":\"Tikar.jpg\"},\"new\":[]}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '2026-06-04 02:19:01', '2026-06-04 02:19:01'),
(5, NULL, 'pemilik', 'CREATE', 'tb_produk', 20, '{\"old\":[],\"new\":{\"nama_produk\":\"Tas Anyam Pandan\",\"harga\":\"55000\",\"status_produk\":\"Tersedia\",\"stok\":\"10\",\"gambar\":\"1780564787_Desain Pemdes-08.jpg\",\"id_produk\":20}}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '2026-06-04 02:19:47', '2026-06-04 02:19:47'),
(6, NULL, 'pemilik', 'UPDATE', 'tb_produk', 6, '{\"stok\":{\"old\":1,\"new\":\"2\"}}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '2026-06-04 04:59:21', '2026-06-04 04:59:21'),
(7, NULL, 'pemilik', 'UPDATE', 'tb_produk', 6, '{\"stok\":{\"old\":2,\"new\":\"3\"}}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '2026-06-08 08:31:45', '2026-06-08 08:31:45'),
(8, NULL, 'pemilik', 'UPDATE', 'tb_produk', 4, '{\"stok\":{\"old\":2,\"new\":\"3\"}}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '2026-06-08 09:16:58', '2026-06-08 09:16:58'),
(9, NULL, 'pembeli', 'PROCESS_FAILED', 'tb_pesanan', NULL, '{\"reason\":\"SQLSTATE[42S22]: Column not found: 1054 Unknown column \'created_at\' in \'field list\' (Connection: mysql, Host: 127.0.0.1, Port: 3306, Database: pandcraft, SQL: insert into `tb_pembeli` (`nama_pembeli`, `no_hp`, `alamat`, `created_at`, `updated_at`) values (Diksa, 08765786543, Surabaya, 2026-06-08 16:55:33, 2026-06-08 16:55:33))\",\"user_id\":null}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '2026-06-08 09:55:33', '2026-06-08 09:55:33'),
(10, NULL, 'pembeli', 'PROCESS_FAILED', 'tb_pesanan', NULL, '{\"reason\":\"SQLSTATE[42S22]: Column not found: 1054 Unknown column \'created_at\' in \'field list\' (Connection: mysql, Host: 127.0.0.1, Port: 3306, Database: pandcraft, SQL: insert into `tb_pembeli` (`nama_pembeli`, `no_hp`, `alamat`, `created_at`, `updated_at`) values (PUTRI, 085304743039, GRESIK, 2026-06-08 17:11:37, 2026-06-08 17:11:37))\",\"user_id\":null}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '2026-06-08 10:11:37', '2026-06-08 10:11:37'),
(11, NULL, 'pembeli', 'PROCESS_FAILED', 'tb_pesanan', NULL, '{\"reason\":\"SQLSTATE[42S22]: Column not found: 1054 Unknown column \'created_at\' in \'field list\' (Connection: mysql, Host: 127.0.0.1, Port: 3306, Database: pandcraft, SQL: insert into `tb_pembeli` (`nama_pembeli`, `no_hp`, `alamat`, `created_at`, `updated_at`) values (DINI, 08765786543, GRESIK, 2026-06-08 17:12:35, 2026-06-08 17:12:35))\",\"user_id\":null}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '2026-06-08 10:12:35', '2026-06-08 10:12:35'),
(12, NULL, 'pemilik', 'CREATE', 'tb_produk', 24, '{\"old\":[],\"new\":{\"nama_produk\":\"Keranjang Anyam Pandan\",\"harga\":\"25000\",\"status_produk\":\"Tersedia\",\"stok\":\"2\",\"gambar\":\"1780940999_WhatsApp Image 2026-06-08 at 22.52.04.jpeg\",\"id_produk\":24}}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '2026-06-08 10:49:59', '2026-06-08 10:49:59'),
(13, NULL, 'pemilik', 'UPDATE', 'tb_produk', 24, '{\"stok\":{\"old\":2,\"new\":\"3\"},\"gambar\":{\"old\":\"1780940999_WhatsApp Image 2026-06-08 at 22.52.04.jpeg\",\"new\":\"1780941149_user flow foodsafe - Penjual.png\"}}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '2026-06-08 10:52:29', '2026-06-08 10:52:29'),
(14, NULL, 'admin', 'UPDATE', 'tb_produk', 24, '{\"stok\":{\"old\":3,\"new\":\"2\"},\"gambar\":{\"old\":\"1780941149_user flow foodsafe - Penjual.png\",\"new\":\"1780941398_photo.jpg\"}}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '2026-06-08 10:56:38', '2026-06-08 10:56:38'),
(15, NULL, 'admin', 'UPDATE', 'tb_produk', 24, '{\"stok\":{\"old\":2,\"new\":\"2\"},\"gambar\":{\"old\":\"1780941398_photo.jpg\",\"new\":\"1780941418_WhatsApp Image 2026-06-08 at 22.52.04.jpeg\"}}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '2026-06-08 10:56:58', '2026-06-08 10:56:58'),
(16, NULL, 'admin', 'UPDATE', 'tb_produk', 24, '{\"stok\":{\"old\":2,\"new\":\"3\"}}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '2026-06-08 11:00:39', '2026-06-08 11:00:39'),
(17, NULL, 'pemilik', 'UPDATE', 'tb_produk', 24, '{\"stok\":{\"old\":3,\"new\":\"4\"}}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '2026-06-08 11:02:06', '2026-06-08 11:02:06'),
(18, NULL, 'pembeli', 'PROCESS', 'tb_pesanan', 41, '{\"process\":\"ORDER_CREATED\",\"details\":{\"id_pembeli\":39,\"id_produk\":\"6\",\"jumlah\":\"1\",\"total_harga\":110000,\"metode_bayar\":\"COD\",\"stok_awal\":3,\"stok_akhir\":2}}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '2026-06-08 11:06:25', '2026-06-08 11:06:25'),
(19, NULL, 'pemilik', 'CREATE', 'tb_produk', 25, '{\"old\":[],\"new\":{\"nama_produk\":\"Tikar Anyam Pandan\",\"harga\":\"70000\",\"status_produk\":\"Tersedia\",\"stok\":\"2\",\"gambar\":\"1780942381_ilustrasi-restoran-1_169.jpeg\",\"id_produk\":25}}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '2026-06-08 11:13:01', '2026-06-08 11:13:01'),
(20, NULL, 'pemilik', 'DELETE', 'tb_produk', 25, '{\"old\":{\"id_produk\":25,\"nama_produk\":\"Tikar Anyam Pandan\",\"harga\":\"70000\",\"stok\":2,\"status_produk\":\"Tersedia\",\"gambar\":\"1780942381_ilustrasi-restoran-1_169.jpeg\"},\"new\":[]}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '2026-06-08 11:14:17', '2026-06-08 11:14:17'),
(21, NULL, 'pemilik', 'CREATE', 'tb_produk', 26, '{\"old\":[],\"new\":{\"nama_produk\":\"Tas Anyam Pandan\",\"harga\":\"33000\",\"status_produk\":\"Tersedia\",\"stok\":\"2\",\"gambar\":\"1780972637_49.jpg\",\"id_produk\":26}}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '2026-06-08 19:37:17', '2026-06-08 19:37:17'),
(22, NULL, 'pembeli', 'PROCESS', 'tb_pesanan', 42, '{\"process\":\"ORDER_CREATED\",\"details\":{\"id_pembeli\":40,\"id_produk\":\"4\",\"jumlah\":\"1\",\"total_harga\":60000,\"metode_bayar\":\"Transfer\",\"stok_awal\":3,\"stok_akhir\":2}}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '2026-06-08 19:38:58', '2026-06-08 19:38:58'),
(23, NULL, 'admin', 'UPDATE', 'tb_produk', 26, '{\"stok\":{\"old\":2,\"new\":\"5\"},\"gambar\":{\"old\":\"1780972637_49.jpg\",\"new\":\"1780972797_photo.jpg\"}}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '2026-06-08 19:39:57', '2026-06-08 19:39:57'),
(24, NULL, 'pemilik', 'DELETE', 'tb_produk', 26, '{\"old\":{\"id_produk\":26,\"nama_produk\":\"Tas Anyam Pandan\",\"harga\":\"33000\",\"stok\":5,\"status_produk\":\"Tersedia\",\"gambar\":\"1780972797_photo.jpg\"},\"new\":[]}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '2026-06-08 19:46:00', '2026-06-08 19:46:00'),
(25, NULL, 'pemilik', 'DELETE', 'tb_produk', 24, '{\"old\":{\"id_produk\":24,\"nama_produk\":\"Keranjang Anyam Pandan\",\"harga\":\"25000\",\"stok\":4,\"status_produk\":\"Tersedia\",\"gambar\":\"1780941418_WhatsApp Image 2026-06-08 at 22.52.04.jpeg\"},\"new\":[]}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '2026-06-08 21:13:41', '2026-06-08 21:13:41'),
(26, NULL, 'pembeli', 'PROCESS', 'tb_pesanan', 43, '{\"process\":\"ORDER_CREATED\",\"details\":{\"id_pembeli\":41,\"id_produk\":\"20\",\"jumlah\":\"1\",\"total_harga\":65000,\"metode_bayar\":\"Transfer\",\"stok_awal\":3,\"stok_akhir\":2}}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '2026-06-08 21:23:14', '2026-06-08 21:23:14'),
(27, NULL, 'pembeli', 'PROCESS', 'tb_pesanan', 44, '{\"process\":\"ORDER_CREATED\",\"details\":{\"id_pembeli\":42,\"id_produk\":\"4\",\"jumlah\":\"1\",\"total_harga\":60000,\"metode_bayar\":\"Transfer\",\"stok_awal\":2,\"stok_akhir\":1}}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '2026-06-08 22:08:31', '2026-06-08 22:08:31'),
(28, NULL, 'admin', 'CREATE', 'tb_produk', 27, '{\"old\":[],\"new\":{\"nama_produk\":\"Keranjang Anyam Pandan\",\"harga\":\"55000\",\"status_produk\":\"Tersedia\",\"stok\":\"2\",\"gambar\":\"1780982017_WhatsApp Image 2026-06-08 at 22.52.04.jpeg\",\"id_produk\":27}}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '2026-06-08 22:13:37', '2026-06-08 22:13:37'),
(29, NULL, 'pembeli', 'PROCESS', 'tb_pesanan', 45, '{\"process\":\"ORDER_CREATED\",\"details\":{\"id_pembeli\":43,\"id_produk\":\"27\",\"jumlah\":\"1\",\"total_harga\":65000,\"metode_bayar\":\"Transfer\",\"stok_awal\":2,\"stok_akhir\":1}}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '2026-06-08 22:22:26', '2026-06-08 22:22:26'),
(30, NULL, 'admin', 'CREATE', 'tb_produk', 28, '{\"old\":[],\"new\":{\"nama_produk\":\"Tas Anyam Skena Merah\",\"harga\":\"30000\",\"status_produk\":\"Tersedia\",\"stok\":\"0\",\"gambar\":\"oSuyojwbtCSgmo0jaUToTMA7V6BHQ9Ncj6GV2KRy.jpg\",\"id_produk\":28}}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-09 08:01:38', '2026-12-09 08:01:38'),
(31, NULL, 'admin', 'CREATE', 'tb_produk', 29, '{\"old\":[],\"new\":{\"nama_produk\":\"Tas Anyam Kuning Cute\",\"harga\":\"50000\",\"status_produk\":\"Tersedia\",\"stok\":\"3\",\"gambar\":\"HRwEDgclswXdPDuHbDz3uFf8at6mrDV8yQ0sfs5L.jpg\",\"id_produk\":29}}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-09 08:02:51', '2026-12-09 08:02:51'),
(32, NULL, 'admin', 'UPDATE', 'tb_produk', 28, '{\"stok\":{\"old\":0,\"new\":\"2\"}}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-09 08:03:14', '2026-12-09 08:03:14');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
  `attempts` tinyint(3) UNSIGNED NOT NULL,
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
(4, '2026_05_28_141756_create_sessions_table', 2),
(5, '2026_06_04_000000_create_activity_logs_table', 2),
(6, '2026_06_04_000001_add_stok_constraint_to_produk', 3);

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
('415dtDVnZadlKBQ19DywV0zYNruqcH528Ima4TLS', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOGxCZUI3QXZlbzBSNW9nVlFqMFJlZFAwajVKanE4alRHWEp5aDg1YSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJuZXciO2E6MDp7fXM6Mzoib2xkIjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9wZW1iZWxpL2xvZ2luIjtzOjU6InJvdXRlIjtzOjEzOiJwZW1iZWxpLmxvZ2luIjt9fQ==', 1797064826),
('600cdgAFQG0o6dN7tIiPoD58QlwNO4Lzmiwl7Ecc', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSkdxY1hHcFo5b0VKVnFnbDlrSGV2bll6N2g5WWttVkl5a3NFV29vNSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJuZXciO2E6MDp7fXM6Mzoib2xkIjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9vd25lci9sb2dpbiI7czo1OiJyb3V0ZSI7Tjt9fQ==', 1797068030),
('63xC2eKPxcUUklJeEyq4yFd9Dq2VC3pn00nWnL65', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYlprTW9yeW4zbUtsU1pkTTJROUkwd011T0tlV240UEwzSHI2MlR6diI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJuZXciO2E6MDp7fXM6Mzoib2xkIjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9vd25lci9sb2dpbiI7czo1OiJyb3V0ZSI7Tjt9fQ==', 1797063693),
('6qGmwu7oit04DzTj7aegMHoZAIpPEhCVQNHAa1bJ', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoibTl1RGg2aE1aYVZEWTBmdVdUS0NoNk9CeUhwRU9tajN3QnBIdFVmQSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797082767),
('7GaSEnY8dBco1IywroQATIuBPmpXLR9EyyBrLlDk', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYURJZUtldVZjemZsMEdCU01RNnlmaDJrUDlWTXBoWjVnSGlybW1FNSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJuZXciO2E6MDp7fXM6Mzoib2xkIjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9wZW1iZWxpL2xvZ2luIjtzOjU6InJvdXRlIjtzOjEzOiJwZW1iZWxpLmxvZ2luIjt9fQ==', 1797068247),
('9eBZaaz5LJhAsfhmzZkwNJESSUOc286SZHXNmciY', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'YTo2OntzOjY6Il90b2tlbiI7czo0MDoid1dSbnNTZlVXdks4U1liN3Ntc1k3S2JOblBaZVZSZlM4Rm12V0U3QiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJuZXciO2E6MDp7fXM6Mzoib2xkIjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7Tjt9czo0OiJ1c2VyIjtzOjU6IkRpa3NhIjtzOjc6InVzZXJfaWQiO3M6NjoiVVNSMDAyIjtzOjQ6InJvbGUiO3M6NToiYWRtaW4iO30=', 1797084033),
('bweX1rouFDk4kar21II0FfyC7Rb5nUSGSFx8E3Zs', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicEE4SGJvU3k0dmhHYXAyd290RkoxbFBPaEFxTjlobkNCZWpQSlgzZyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJuZXciO2E6MDp7fXM6Mzoib2xkIjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9vd25lci9sb2dpbiI7czo1OiJyb3V0ZSI7Tjt9fQ==', 1797065329),
('HRRZA0nfy9l7K0dSFEEHA0LqtWl4YORfDyKoeCEt', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib1RQUXdPakRCTDZFam15Qk9SdU5LcDgxRExRSENYVUxYb2hOeWZSMyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJuZXciO2E6MDp7fXM6Mzoib2xkIjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbi9sb2dpbiI7czo1OiJyb3V0ZSI7Tjt9fQ==', 1797065836),
('IkOylnoBzlzgC2gO4RbWlBfpkP8LV4X2TwAlfjL7', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidnRET3BneGtqY0FzcjE0QlNlUEtwcmRTanMwdUFOczdsWTNyc2tFMSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJuZXciO2E6MDp7fXM6Mzoib2xkIjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9vd25lci9sb2dpbiI7czo1OiJyb3V0ZSI7Tjt9fQ==', 1797064361),
('iWFVRHBFCyguXlleHNLi3PcM5IjAOhgLzRBAaXOq', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSEhlV3dOdERFY1VXQUNEOVcyNHlGdENqc0E5aWJCVXdvREZ0a2pnNSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9vd25lci9sb2dpbiI7czo1OiJyb3V0ZSI7Tjt9fQ==', 1797082782),
('MNSeC8Jwjo7Kk8kGMP6vAKhibBKBHsTIlWlSfTQi', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiekVjTllTRnEzMXFPUjhPWDNlUUZZQm05djZuN1NXYmZPc2JOYlNpUyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJuZXciO2E6MDp7fXM6Mzoib2xkIjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9wZW1iZWxpL2xvZ2luIjtzOjU6InJvdXRlIjtzOjEzOiJwZW1iZWxpLmxvZ2luIjt9fQ==', 1797064302),
('MQBrY7i9uULPXR7aoMahbmXAhXSycRoxh3HrgJMR', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZm96c3lRcVI2RGJQOUoxZ2VocjRrcmhyd2ZFRWc5QkZuaFRTRnAzQSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJuZXciO2E6MDp7fXM6Mzoib2xkIjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9wZW1iZWxpL2xvZ2luIjtzOjU6InJvdXRlIjtzOjEzOiJwZW1iZWxpLmxvZ2luIjt9fQ==', 1797069052),
('msAtXF64kqzRjg6egCoBj3mn7jR7xQEO4AkLqQ9k', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQjFwWVM2TDdqdDg2VzBLdkhZaVFEVE8yWHE5YU11WXphNDRMOFoydSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbi9sb2dpbiI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797063421),
('NIKn6ImCSLjVqpZMJh8A5ZHoU7tzFZH8cEA6v9Uf', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU1gySThycUp1R2l0VVBWeXhyb1RtNkZEMnZPcnFoMHU1NUM2QWtQbCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJuZXciO2E6MDp7fXM6Mzoib2xkIjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbi9sb2dpbiI7czo1OiJyb3V0ZSI7Tjt9fQ==', 1797066292),
('PG7TY6INmvq2GmvJE0KdoDTpGdKcbw0vo9CBnHJG', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibUprQkloZHF5QnpWQlFTMDVyMDlleGZ2UUhqTms1T2xSMzBoc2Q2aSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJuZXciO2E6MDp7fXM6Mzoib2xkIjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9wZW1iZWxpL2xvZ2luIjtzOjU6InJvdXRlIjtzOjEzOiJwZW1iZWxpLmxvZ2luIjt9fQ==', 1797063736),
('qYgNhBmyaApYzkVJbkHLHl0nn784BmG5RBQ4eJZH', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibjRNTVRVeXEyNWVuTUVzN2FLdEpXSzZLWkptQWMxV1dtVHF3WVRmUCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJuZXciO2E6MDp7fXM6Mzoib2xkIjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbi9sb2dpbiI7czo1OiJyb3V0ZSI7Tjt9fQ==', 1797067028),
('TkyPmHNJkVtK4H1Kaw5Dcy5HUlWxfOo65ve9lyjo', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUDI2aEtxbkhxZGJ1U3dNTmdGUFdFb29Rdkx4ZmdXVExiTGtUS2owbiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJuZXciO2E6MDp7fXM6Mzoib2xkIjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9wZW1iZWxpL2xvZ2luIjtzOjU6InJvdXRlIjtzOjEzOiJwZW1iZWxpLmxvZ2luIjt9fQ==', 1797064449),
('ttXT8rDu1mUfZ3d517OmlcZZasnl1SRJl6o2MNMn', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieHdZZ2ZtRXZMaGJ6OVJzeGVubWJBaHpQemFEVEpKZWs4WFk2bFRveSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJuZXciO2E6MDp7fXM6Mzoib2xkIjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9vd25lci9sb2dpbiI7czo1OiJyb3V0ZSI7Tjt9fQ==', 1797065889),
('Ub5M8i5swOauBhU1I7qXCEJJ84QejTnfqKOO2NK9', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'YTo2OntzOjY6Il90b2tlbiI7czo0MDoiQ2x2M1VsQUpTc2twN3VRc25BOGRnR2FPekQyanB2OHJaWGhxUDlGNyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJuZXciO2E6MDp7fXM6Mzoib2xkIjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mzc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9wZW1iZWxpL2thdGFsb2ciO3M6NToicm91dGUiO047fXM6NDoidXNlciI7czo1OiJGYWRpbCI7czo3OiJ1c2VyX2lkIjtzOjY6IlVTUjAwMyI7czo0OiJyb2xlIjtzOjc6InBlbWJlbGkiO30=', 1797069188),
('XVlGKg8LLTF3mC3MDkuVUcZc97ZywUT4OxHQ2m9b', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWnlJbm1QTXlIelRNbGRKTzdJTW9ZU3ZvMmpRZG1BdHFhOFFVSXRUbSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJuZXciO2E6MDp7fXM6Mzoib2xkIjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbi9sb2dpbiI7czo1OiJyb3V0ZSI7Tjt9fQ==', 1797082953),
('zn1CITrdoS9xcZsAOMwKTAoxZozTzlBIdGMUzzBX', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNkQyMVVPSFd3OFJoRkNvczBKcU1kNlg3TTJSeXp5SE9QR2ZLNmd0ZCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJuZXciO2E6MDp7fXM6Mzoib2xkIjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9vd25lci9sb2dpbiI7czo1OiJyb3V0ZSI7Tjt9fQ==', 1797066567);

-- --------------------------------------------------------

--
-- Table structure for table `tb_detail_pesanan`
--

CREATE TABLE `tb_detail_pesanan` (
  `id_detail` int(50) NOT NULL,
  `id_pesanan` int(11) NOT NULL,
  `id_produk` int(11) NOT NULL,
  `jumlah` int(50) NOT NULL,
  `harga_satuan` int(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tb_detail_pesanan`
--

INSERT INTO `tb_detail_pesanan` (`id_detail`, `id_pesanan`, `id_produk`, `jumlah`, `harga_satuan`) VALUES
(21, 26, 6, 1, 100000),
(27, 32, 6, 1, 100000),
(29, 34, 5, 1, 10000000),
(30, 35, 4, 1, 50000),
(32, 37, 5, 1, 10000000),
(33, 38, 20, 1, 55000),
(34, 39, 20, 1, 55000),
(36, 41, 6, 1, 100000),
(37, 42, 4, 1, 50000),
(38, 43, 20, 1, 55000),
(39, 44, 4, 1, 50000),
(40, 45, 27, 1, 55000),
(41, 46, 4, 1, 50000),
(42, 47, 5, 2, 10000000),
(43, 48, 20, 1, 55000);

-- --------------------------------------------------------

--
-- Table structure for table `tb_kategori`
--

CREATE TABLE `tb_kategori` (
  `id_kategori` int(50) NOT NULL,
  `nama_kategori` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tb_pembayaran`
--

CREATE TABLE `tb_pembayaran` (
  `id_pembayaran` int(50) NOT NULL,
  `id_pesanan` int(11) NOT NULL,
  `metode_bayar` varchar(50) NOT NULL,
  `tgl_bayar` date NOT NULL,
  `status_pembayaran` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tb_pembayaran`
--

INSERT INTO `tb_pembayaran` (`id_pembayaran`, `id_pesanan`, `metode_bayar`, `tgl_bayar`, `status_pembayaran`) VALUES
(12, 26, 'COD', '0000-00-00', 'Pembayaran Berhasil'),
(16, 32, 'COD', '2026-06-01', 'Pembayaran Berhasil'),
(17, 33, 'Transfer', '2026-06-02', 'Pembayaran Berhasil'),
(18, 34, 'Transfer', '2026-06-03', 'Pembayaran Berhasil'),
(19, 35, 'Transfer', '2026-06-03', 'Pembayaran Berhasil'),
(20, 36, 'Transfer', '2026-06-04', 'Pembayaran Berhasil'),
(21, 37, 'COD', '2026-06-04', 'Pembayaran Berhasil'),
(22, 38, 'COD', '2026-06-04', 'Pembayaran Berhasil'),
(23, 39, 'Transfer', '2026-06-08', 'Pembayaran Berhasil'),
(25, 41, 'COD', '2026-06-08', 'Pembayaran Berhasil'),
(26, 42, 'Transfer', '2026-06-09', 'Menunggu Pembayaran'),
(27, 43, 'Transfer', '2026-06-09', 'Menunggu Pembayaran'),
(28, 44, 'Transfer', '2026-06-09', 'Pembayaran Berhasil'),
(29, 45, 'Transfer', '2026-06-09', 'Menunggu Pembayaran'),
(30, 46, 'COD', '2026-12-09', 'Belum Bayar'),
(31, 47, 'COD', '2026-12-09', 'Belum Bayar'),
(32, 48, 'Transfer', '2026-12-12', 'Pembayaran Berhasil');

-- --------------------------------------------------------

--
-- Table structure for table `tb_pembeli`
--

CREATE TABLE `tb_pembeli` (
  `id_pembeli` int(50) NOT NULL,
  `id_user` varchar(50) DEFAULT NULL,
  `nama_pembeli` varchar(50) NOT NULL,
  `no_hp` varchar(50) NOT NULL,
  `alamat` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tb_pembeli`
--

INSERT INTO `tb_pembeli` (`id_pembeli`, `id_user`, `nama_pembeli`, `no_hp`, `alamat`) VALUES
(24, NULL, 'Pudel', '0846213465', 'Surabaya'),
(30, NULL, 'Pacar Junghwan', '08765786543', 'Gresik'),
(31, NULL, 'Adeeva', '08985677939', 'Gresik'),
(32, NULL, 'Lala', '0876578637244', 'Nganjuk'),
(33, NULL, 'Siti Ainur', '08767354268', 'Pati'),
(34, NULL, 'Vera', '083122456326', 'Gresik'),
(35, NULL, 'Kiki', '089737898', 'Ngawi'),
(36, NULL, 'Fadilun', '0897567283', 'Jombang'),
(37, NULL, 'Nisa', '089745578', 'Nganjuk'),
(38, NULL, 'lolo', '039635728', 'pekalongan'),
(39, NULL, 'BELA', '08765786543', 'BENGKULU'),
(40, NULL, 'Bicis', '0846213465', 'Solo'),
(41, NULL, 'Ranti', '0846213465', 'Gresik'),
(42, NULL, 'Vera', '0846213465', 'Gresik'),
(43, NULL, 'Fadillll', '0854637876', 'Jombang'),
(44, '849d9a39-33c5-43fe-bd83-ff11aeb96f95', 'Ainur Rohmah', '081234567890', 'Rungkut'),
(45, 'USR003', 'Fadil', '2147483647', 'Rungkut');

-- --------------------------------------------------------

--
-- Table structure for table `tb_pesanan`
--

CREATE TABLE `tb_pesanan` (
  `id_pesanan` int(50) NOT NULL,
  `id_pembeli` int(11) NOT NULL,
  `tgl_pesanan` date NOT NULL,
  `total_harga` decimal(12,0) NOT NULL,
  `jumlah_pesanan` int(50) NOT NULL,
  `status_pesanan` varchar(50) NOT NULL,
  `status` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tb_pesanan`
--

INSERT INTO `tb_pesanan` (`id_pesanan`, `id_pembeli`, `tgl_pesanan`, `total_harga`, `jumlah_pesanan`, `status_pesanan`, `status`) VALUES
(26, 24, '2026-04-29', 100000, 1, 'Selesai', NULL),
(32, 30, '2026-06-01', 110000, 1, 'Selesai', NULL),
(33, 31, '2026-06-02', 55000, 1, 'Selesai', NULL),
(34, 32, '2026-06-03', 10010000, 1, 'Selesai', NULL),
(35, 33, '2026-06-03', 60000, 1, 'Selesai', NULL),
(36, 34, '2026-06-04', 55000, 1, 'Dikirim', NULL),
(37, 35, '2026-06-04', 10010000, 1, 'Selesai', NULL),
(38, 36, '2026-06-04', 65000, 1, 'Selesai', NULL),
(39, 37, '2026-06-08', 65000, 1, 'Selesai', NULL),
(41, 39, '2026-06-08', 110000, 1, 'Selesai', NULL),
(42, 40, '2026-06-09', 60000, 1, 'Menunggu', NULL),
(43, 41, '2026-06-09', 65000, 1, 'Menunggu', NULL),
(44, 42, '2026-06-09', 60000, 1, 'Dikirim', NULL),
(45, 43, '2026-06-09', 65000, 1, 'Menunggu', NULL),
(46, 44, '2026-12-09', 60000, 1, 'Menunggu', NULL),
(47, 44, '2026-12-09', 20010000, 2, 'Menunggu', NULL),
(48, 45, '2026-12-12', 65000, 1, 'Menunggu', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tb_produk`
--

CREATE TABLE `tb_produk` (
  `id_produk` int(50) NOT NULL,
  `nama_produk` varchar(50) NOT NULL,
  `harga` decimal(12,0) NOT NULL,
  `stok` int(45) NOT NULL,
  `status_produk` varchar(50) NOT NULL,
  `gambar` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tb_produk`
--

INSERT INTO `tb_produk` (`id_produk`, `nama_produk`, `harga`, `stok`, `status_produk`, `gambar`) VALUES
(4, 'Tas Anyam Pandan', 50000, 0, 'Tersedia', 'TasAnyamPandan.jpeg'),
(5, 'Keranjang Anyam Pandan', 10000000, 1, 'Tersedia', '1780591150_photo.jpg'),
(6, 'Dompet Anyam Pandan', 100000, 2, 'Tersedia', 'e7a488480418bfaa064472d1c9d0fc37.jpg'),
(20, 'Tikar Anyam Pandan', 55000, 1, 'Tersedia', '1780591034_Tikar.jpg'),
(27, 'Keranjang Anyam Pandan', 55000, 1, 'Tersedia', '1780982017_WhatsApp Image 2026-06-08 at 22.52.04.jpeg'),
(28, 'Tas Anyam Skena Merah', 30000, 2, 'Tersedia', 'oSuyojwbtCSgmo0jaUToTMA7V6BHQ9Ncj6GV2KRy.jpg'),
(29, 'Tas Anyam Kuning Cute', 50000, 3, 'Tersedia', 'HRwEDgclswXdPDuHbDz3uFf8at6mrDV8yQ0sfs5L.jpg'),
(30, 'Tas Pandan versi coquette', 120000, 2, 'Tersedia', 'cEMdx4nAvjNmxenKp3hFtnbJNAHhVd2AsYsShkc0.png');

-- --------------------------------------------------------

--
-- Table structure for table `tb_user`
--

CREATE TABLE `tb_user` (
  `id_user` varchar(50) NOT NULL,
  `nama` varchar(50) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(50) NOT NULL,
  `no_hp` varchar(20) NOT NULL,
  `remember_token` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tb_user`
--

INSERT INTO `tb_user` (`id_user`, `nama`, `email`, `password`, `role`, `no_hp`, `remember_token`) VALUES
('849d9a39-33c5-43fe-bd83-ff11aeb96f95', 'Ainur Rohmah', 'ainur@gmail.com', '$2y$12$RTI/GCT9m5IwNk5oJnYIfuQW0bvcST2GyD.bW480kGjtH5N6Z65hK', 'pembeli', '081234567890', NULL),
('USR001', 'Vera', 'vera@gmail.com', '$2y$12$EDvzAMHO3ZKkXuvYpwFMrO7.YsFb1ajkiA8vS5keVtDWZhmYwlj5a', 'pemilik', '2147483647', NULL),
('USR002', 'Diksa', 'diksa@gmail.com', '$2y$12$vZZ8zdEWIMfLZzpw/yVOfeMM17DjcLsS4uC/1UdEbQIAtJkTIl/Hi', 'admin', '2147483647', NULL),
('USR003', 'Fadil', 'fadil@gmail.com', '$2y$12$XVKzbO5CpZKEpxX8H5E5Se3ZNfp2PXOdq.Fw61TvkDqzTALkKrBt2', 'pembeli', '2147483647', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `activity_logs_user_id_index` (`user_id`),
  ADD KEY `activity_logs_table_name_index` (`table_name`);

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
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `tb_detail_pesanan`
--
ALTER TABLE `tb_detail_pesanan`
  ADD PRIMARY KEY (`id_detail`),
  ADD KEY `id_produk` (`id_produk`),
  ADD KEY `id_pesanan` (`id_pesanan`);

--
-- Indexes for table `tb_kategori`
--
ALTER TABLE `tb_kategori`
  ADD PRIMARY KEY (`id_kategori`);

--
-- Indexes for table `tb_pembayaran`
--
ALTER TABLE `tb_pembayaran`
  ADD PRIMARY KEY (`id_pembayaran`),
  ADD KEY `id_pesanan` (`id_pesanan`);

--
-- Indexes for table `tb_pembeli`
--
ALTER TABLE `tb_pembeli`
  ADD PRIMARY KEY (`id_pembeli`),
  ADD UNIQUE KEY `uq_tb_pembeli_id_user` (`id_user`);

--
-- Indexes for table `tb_pesanan`
--
ALTER TABLE `tb_pesanan`
  ADD PRIMARY KEY (`id_pesanan`),
  ADD KEY `id_pembeli` (`id_pembeli`);

--
-- Indexes for table `tb_produk`
--
ALTER TABLE `tb_produk`
  ADD PRIMARY KEY (`id_produk`),
  ADD UNIQUE KEY `id_produk` (`id_produk`);

--
-- Indexes for table `tb_user`
--
ALTER TABLE `tb_user`
  ADD PRIMARY KEY (`id_user`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activity_logs`
--
ALTER TABLE `activity_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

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
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `tb_detail_pesanan`
--
ALTER TABLE `tb_detail_pesanan`
  MODIFY `id_detail` int(50) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT for table `tb_pembayaran`
--
ALTER TABLE `tb_pembayaran`
  MODIFY `id_pembayaran` int(50) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `tb_pembeli`
--
ALTER TABLE `tb_pembeli`
  MODIFY `id_pembeli` int(50) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=46;

--
-- AUTO_INCREMENT for table `tb_pesanan`
--
ALTER TABLE `tb_pesanan`
  MODIFY `id_pesanan` int(50) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT for table `tb_produk`
--
ALTER TABLE `tb_produk`
  MODIFY `id_produk` int(50) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `tb_detail_pesanan`
--
ALTER TABLE `tb_detail_pesanan`
  ADD CONSTRAINT `tb_detail_pesanan_ibfk_1` FOREIGN KEY (`id_produk`) REFERENCES `tb_produk` (`id_produk`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `tb_detail_pesanan_ibfk_2` FOREIGN KEY (`id_pesanan`) REFERENCES `tb_pesanan` (`id_pesanan`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `tb_pembayaran`
--
ALTER TABLE `tb_pembayaran`
  ADD CONSTRAINT `tb_pembayaran_ibfk_1` FOREIGN KEY (`id_pesanan`) REFERENCES `tb_pesanan` (`id_pesanan`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `tb_pembeli`
--
ALTER TABLE `tb_pembeli`
  ADD CONSTRAINT `fk_tb_pembeli_user` FOREIGN KEY (`id_user`) REFERENCES `tb_user` (`id_user`) ON UPDATE CASCADE;

--
-- Constraints for table `tb_pesanan`
--
ALTER TABLE `tb_pesanan`
  ADD CONSTRAINT `tb_pesanan_ibfk_1` FOREIGN KEY (`id_pembeli`) REFERENCES `tb_pembeli` (`id_pembeli`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
