-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:8889
-- Waktu pembuatan: 18 Sep 2025 pada 08.16
-- Versi server: 8.0.40
-- Versi PHP: 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_cosmetic`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `booking_transactions`
--

CREATE TABLE `booking_transactions` (
  `id` bigint UNSIGNED NOT NULL,
  `booking_trx_id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `proof` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `post_code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `city` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantity` bigint UNSIGNED NOT NULL,
  `sub_total_amount` bigint UNSIGNED NOT NULL,
  `total_amount` bigint UNSIGNED NOT NULL,
  `total_tax_amount` bigint UNSIGNED NOT NULL,
  `is_paid` tinyint(1) NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `booking_transactions`
--

INSERT INTO `booking_transactions` (`id`, `booking_trx_id`, `name`, `phone`, `email`, `proof`, `post_code`, `city`, `address`, `quantity`, `sub_total_amount`, `total_amount`, `total_tax_amount`, `is_paid`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 'TRX865321', 'Rona Faroni', '085226118681', 'ronafaroni95@gmail.com', '01K4P6PETAQQAQ4P9F7TFV2YG3.png', '59453', 'Jepara', 'Kepuk RT 03 RW 06', 2, 224000, 248640, 24640, 1, NULL, '2025-09-08 20:00:49', '2025-09-08 20:20:36'),
(2, 'TRX856321', 'Nabila Bunga', '089553674636', 'nabila.bunga@gmail.com', '01K4P7ZQ3BF090XWGDSP034GQX.png', '59452', 'Kudus', 'Jl. Sunan Muria', 7, 875000, 971250, 96250, 1, NULL, '2025-09-08 20:23:21', '2025-09-10 17:18:38'),
(8, 'TRX791661', 'Bunga Citra', '067443219877', 'bunga@gmail.com', 'proofs/HxmUdRlaTOw7Oh63hNPRlwWOpbQvNWiVfrGuEFAT.jpg', '59455', 'Jakarta', 'Jl. Taman Siswa No. 06', 5, 449000, 498390, 49390, 1, NULL, '2025-09-10 17:03:16', '2025-09-10 17:09:21'),
(9, 'TRX503324', 'Rona Faroni', '085226118681', 'ronafaroni95@gmail.com', 'proofs/SI0jC8Y5DgzZHTBaV9Fhu7dFThWBdjClLqfJTV6l.jpg', '59453', 'Jepara', 'kepuk Bangsri Jepara', 6, 442500, 491175, 48675, 0, NULL, '2025-09-17 19:09:54', '2025-09-17 19:09:54'),
(10, 'TRX802121', 'Rona Faroni', '085226118681', 'ronafaroni95@gmail.com', 'proofs/0nZTJXfQgmp1zyF9KftVKYbNwzQLjH6TRSQecAjw.jpg', '59453', 'Jepara', 'Kepuk RT 03 RW 06 Bangsri Jepara', 10, 355000, 394050, 39050, 0, NULL, '2025-09-17 20:07:21', '2025-09-17 20:07:21'),
(11, 'TRX569506', 'Rona Faroni', '085226118681', 'ronafaroni95@gmail.com', 'proofs/vKIKkHvZ1gUXZtYq34cfz1TRoK3T2E4Ct0gdBGa0.jpg', '59453', 'Jepara', 'Kepuk Krajan RT 03 RW 06 Bangsri Jepara', 9, 2236000, 2481960, 245960, 1, NULL, '2025-09-18 00:39:49', '2025-09-18 00:41:43');

-- --------------------------------------------------------

--
-- Struktur dari tabel `brands`
--

CREATE TABLE `brands` (
  `id` bigint UNSIGNED NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `photo` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `brands`
--

INSERT INTO `brands` (`id`, `slug`, `name`, `photo`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 'wardah', 'Wardah', 'brands/01K4V9QRWW7YV60D21YQ7HZZRZ.jpg', NULL, '2025-09-07 22:21:23', '2025-09-10 19:30:10'),
(2, 'garnier', 'Garnier', 'brands/01K4V9S9WWSPDRAF8X8JR5NQHR.png', NULL, '2025-09-07 22:21:45', '2025-09-10 19:31:00'),
(3, 'dove', 'Dove', 'brands/01K4V9T18CJX2QQMXFXHB47QT4.png', NULL, '2025-09-07 22:22:07', '2025-09-10 19:31:24');

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('cosmetic-app-cache-356a192b7913b04c54574d18c28d46e6395428ab', 'i:2;', 1757634685),
('cosmetic-app-cache-356a192b7913b04c54574d18c28d46e6395428ab:timer', 'i:1757634685;', 1757634685),
('cosmetic-app-cache-livewire-rate-limiter:16d36dff9abd246c67dfac3e63b993a169af77e6', 'i:1;', 1758161868),
('cosmetic-app-cache-livewire-rate-limiter:16d36dff9abd246c67dfac3e63b993a169af77e6:timer', 'i:1758161868;', 1758161868);

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `categories`
--

CREATE TABLE `categories` (
  `id` bigint UNSIGNED NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `photo` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `categories`
--

INSERT INTO `categories` (`id`, `slug`, `name`, `photo`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 'foundation', 'Foundation', 'categories/01K4V99SKHESPJPR8W19PHE02H.png', NULL, '2025-09-07 21:20:21', '2025-09-10 19:22:32'),
(2, 'face-mask', 'Face Mask', 'categories/01K4V9ATCVX7YJVSYE5VTY0QW4.png', NULL, '2025-09-07 21:25:07', '2025-09-10 19:23:05'),
(3, 'brushes', 'Brushes', 'categories/01K4V9BSQKZZDYB3WHSK5RZBEW.png', NULL, '2025-09-07 21:26:00', '2025-09-10 19:23:37'),
(4, 'lipsticks', 'Lipsticks', 'categories/01K4V9CWFCS7FBJ5DP9K3ABMB2.png', NULL, '2025-09-07 21:27:00', '2025-09-10 19:24:13'),
(5, 'mascaras', 'Mascaras', 'categories/01K4V9EA5Q5G66A18BBY7P34WG.png', NULL, '2025-09-07 21:27:58', '2025-09-10 19:25:00'),
(6, 'serums', 'Serums', '01K4KSB1E5NPJFHZ5GBN7M7KV7.png', '2025-09-10 18:00:49', '2025-09-07 21:28:54', '2025-09-10 18:00:49'),
(7, 'serums', 'Serums', '01K4V4NP9GJPR14T5A9MDM1D1R.png', '2025-09-10 18:07:40', '2025-09-10 18:01:38', '2025-09-10 18:07:40'),
(8, 'serums', 'Serums', '01K4V51N6R6PHJJ6ATGNVHGYZH.png', '2025-09-10 18:10:26', '2025-09-10 18:08:11', '2025-09-10 18:10:26'),
(9, 'serums', 'Serums', '01K4V5G6Z7WD0V7GN85359NYQS.png', '2025-09-10 18:18:38', '2025-09-10 18:16:08', '2025-09-10 18:18:38'),
(10, 'serums', 'Serums', '01K4V5NQJ52ZRS6VG42CVAB9DP.png', '2025-09-10 18:39:28', '2025-09-10 18:19:08', '2025-09-10 18:39:28'),
(11, 'serums', 'Serums', 'categories/01K4V98PT33SVJTSW3RFS0WVX2.png', NULL, '2025-09-10 18:41:23', '2025-09-10 19:21:56');

-- --------------------------------------------------------

--
-- Struktur dari tabel `cosmetics`
--

CREATE TABLE `cosmetics` (
  `id` bigint UNSIGNED NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `thumbnail` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `about` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `stock` bigint UNSIGNED NOT NULL,
  `price` bigint UNSIGNED NOT NULL,
  `is_popular` tinyint(1) NOT NULL,
  `category_id` bigint UNSIGNED NOT NULL,
  `brand_id` bigint UNSIGNED NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `cosmetics`
--

INSERT INTO `cosmetics` (`id`, `slug`, `name`, `thumbnail`, `about`, `stock`, `price`, `is_popular`, `category_id`, `brand_id`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 'noutriwear-flawless-cushion-foundation', 'NoutriWear+ Flawless Cushion Foundation', 'thumbnails/01K4VA52XQGFS218ZRFDMR4QFE.png', 'Chasion dengan kandungan skincare yang mudah dan coverage tinggi namun terasa puff normal dengan bentuk unik setiap sdut areanya wajah lebih muda dan merata', 1000, 35500, 1, 1, 2, NULL, '2025-09-07 23:43:05', '2025-09-10 19:37:26'),
(2, 'lumina-glow-brightening-serum', 'LUMINA GLOW – Brightening Serum', 'thumbnails/01K4VA8R21D9AV60853BAFFT4S.jpg', 'Lumina Glow adalah serum wajah dengan formula ringan berbasis Niacinamide 10%, Vitamin C stabil, dan Hyaluronic Acid. Dirancang khusus untuk mengatasi kusam, noda hitam, dan tekstur kulit tidak merata.\nTeksturnya cepat menyerap, tidak lengket, dan cocok digunakan sebelum makeup. Diperkaya dengan ekstrak licorice root untuk membantu mencerahkan alami tanpa membuat kulit kering.', 500, 35000, 0, 11, 3, NULL, '2025-09-08 17:07:52', '2025-09-10 19:39:26'),
(3, 'aurora-blush-lip-cheek-tint', 'AURORA BLUSH – Lip & Cheek Tint', 'thumbnails/01K4VABPZVFCCX3WG6SWKG1AHE.jpg', 'Aurora Blush adalah 2-in-1 Lip & Cheek Tint dengan kandungan Jojoba Oil dan Shea Butter yang menutrisi kulit. Warna yang dihasilkan natural, buildable, dan memberikan efek segar seharian.\nProduk ini smudge-proof & transfer-proof, sehingga cocok dipakai untuk aktivitas sehari-hari maupun acara spesial. Tersedia dalam 5 shade yang cocok untuk kulit Asia.', 800, 112000, 1, 4, 1, NULL, '2025-09-08 17:12:40', '2025-09-10 19:41:03'),
(4, 'velora-skin-hydrating-sleeping-mask', 'VELORA SKIN – Hydrating Sleeping Mask', 'thumbnails/01K4VAFCJPV9YB7C215CZBYHP5.png', 'Velora Skin adalah sleeping mask dengan kandungan Ceramide Complex, Aloe Vera Extract, dan Hyaluronic Acid yang bekerja semalaman untuk menjaga kelembapan dan memperbaiki lapisan pelindung kulit.\nDiperkaya dengan Green Tea Extract yang kaya antioksidan, membantu menenangkan kulit yang lelah akibat polusi. Tekstur gel-cream lembut, tidak lengket, dan aman untuk semua jenis kulit termasuk kulit sensitif', 500, 75000, 1, 2, 2, NULL, '2025-09-08 17:17:03', '2025-09-10 19:43:04'),
(5, 'solareve-sunscreen-gel-spf-50-pa', 'SOLAREVE – Sunscreen Gel SPF 50+ PA++++', 'thumbnails/01K4VAJ663REZ7DJ25YCDF4CEV.png', 'Solareve adalah sunscreen berbasis gel ringan dengan SPF 50+ PA++++, menggunakan teknologi Hybrid UV Filter yang melindungi kulit dari sinar matahari, blue light, dan polusi.\nTekstur gel transparan membuatnya nyaman dipakai sehari-hari tanpa meninggalkan whitecast. Diformulasikan dengan Centella Asiatica untuk menenangkan kulit, serta Vitamin E sebagai antioksidan.', 650, 250000, 0, 2, 2, NULL, '2025-09-08 17:22:18', '2025-09-10 19:44:35'),
(6, 'radiant-glow-brightening-serum', 'Radiant Glow – Brightening Serum', 'thumbnails/01K4VBFTM6T64NY0KQ7BBBJFQW.png', 'Radiant Glow adalah serum pencerah dengan kandungan Vitamin C 15%, Niacinamide, dan Hyaluronic Acid yang bekerja efektif untuk mencerahkan kulit yang kusam, meratakan warna kulit, serta memberikan hidrasi mendalam. Formula ringan dan cepat menyerap, cocok untuk kulit normal hingga kombinasi.', 500, 350000, 1, 11, 2, NULL, '2025-09-10 20:00:46', '2025-09-10 20:00:46'),
(7, 'age-defy-anti-aging-serum', 'Age-Defy – Anti-Aging Serum', 'thumbnails/01K4VBPJAZXH7HWPJWQNJXPHXK.png', 'Age-Defy adalah serum anti-aging yang diperkaya dengan Retinol, Peptides, dan Vitamin E untuk mengurangi tanda-tanda penuaan dini. Formula ini dirancang untuk merangsang regenerasi sel kulit, memperbaiki garis halus, dan menjaga kulit tetap kencang dan elastis', 750, 76500, 0, 11, 3, NULL, '2025-09-10 20:04:27', '2025-09-10 20:04:27'),
(8, 'pure-balance-oil-control-serum', 'Pure Balance – Oil Control Serum', 'thumbnails/01K4VBVDV3DR3KE284Q259TT0G.png', 'Pure Balance adalah serum pengontrol minyak yang cocok untuk kulit berminyak dan berjerawat. Diformulasikan dengan Salicylic Acid, Tea Tree Oil, dan Zinc untuk mengurangi minyak berlebih, mengatasi jerawat, dan menjaga keseimbangan kulit tanpa membuatnya kering', 1500, 64300, 0, 11, 2, NULL, '2025-09-10 20:07:07', '2025-09-10 20:07:07'),
(9, 'deep-hydrate-moisturizing-serum', 'Deep Hydrate – Moisturizing Serum', 'thumbnails/01K4VC18V5TVG38T3JBGDP77DY.png', 'Deep Hydrate adalah serum pelembap intensif dengan kandungan Hyaluronic Acid, Glycerin, dan Ceramide yang bekerja untuk menghidrasi kulit dari dalam, menjaga kelembapan, dan memperbaiki tekstur kulit yang kering dan kasar. Ideal untuk kulit kering dan dehidrasi.', 800, 88500, 0, 11, 3, NULL, '2025-09-10 20:10:18', '2025-09-10 20:10:18'),
(10, 'clear-complexion-acne-fighting-serum', 'Clear Complexion – Acne-Fighting Serum', 'thumbnails/01K4VC6ZQ3ZFEG6743P7FSHAJP.jpg', 'Clear Complexion adalah serum perawatan jerawat yang mengandung Salicylic Acid, Niacinamide, dan BHA untuk membantu membersihkan kulit dari jerawat, mengurangi inflamasi, serta mencegah timbulnya komedo. Serum ini juga menenangkan kulit yang sedang berjerawat tanpa membuatnya kering', 1000, 77500, 1, 11, 3, NULL, '2025-09-10 20:13:25', '2025-09-10 20:13:25');

-- --------------------------------------------------------

--
-- Struktur dari tabel `cosmetic_benefits`
--

CREATE TABLE `cosmetic_benefits` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cosmetic_id` bigint UNSIGNED NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `cosmetic_benefits`
--

INSERT INTO `cosmetic_benefits` (`id`, `name`, `cosmetic_id`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 'Kandungan tanpa tambahan toxic sehingga aman untuk wajahmu', 1, NULL, '2025-09-07 23:43:05', '2025-09-07 23:43:05'),
(2, 'Tanpa pengawet dan bahan alami demi kesehatan gel dan body skins', 1, NULL, '2025-09-07 23:43:05', '2025-09-07 23:43:05'),
(3, 'Kandungan pencerah wajah terang alami', 1, NULL, '2025-09-07 23:43:05', '2025-09-07 23:43:05'),
(4, 'Membantu mencerahkan kulit kusam secara bertahap', 2, NULL, '2025-09-08 17:07:52', '2025-09-08 17:07:52'),
(5, 'Menyamarkan noda hitam & bekas jerawat', 2, NULL, '2025-09-08 17:07:52', '2025-09-08 17:07:52'),
(6, 'Menghidrasi kulit sehingga tampak sehat dan segar', 2, NULL, '2025-09-08 17:07:52', '2025-09-08 17:07:52'),
(7, 'Meratakan warna kulit & memperbaiki tekstur', 2, NULL, '2025-09-08 17:07:52', '2025-09-08 17:07:52'),
(8, 'Formula ringan, cepat menyerap, dan tidak lengket', 2, NULL, '2025-09-08 17:07:52', '2025-09-08 17:07:52'),
(9, 'Memberikan warna natural pada bibir & pipi', 3, NULL, '2025-09-08 17:12:40', '2025-09-08 17:12:40'),
(10, 'Tahan lama, smudge-proof, dan transfer-proof', 3, NULL, '2025-09-08 17:12:40', '2025-09-08 17:12:40'),
(11, 'Melembapkan bibir agar tidak kering', 3, NULL, '2025-09-08 17:12:40', '2025-09-08 17:12:40'),
(12, 'Praktis 2-in-1 (bisa untuk bibir & blush on)', 3, NULL, '2025-09-08 17:12:40', '2025-09-08 17:12:40'),
(13, 'Memberikan tampilan segar dan awet muda', 3, NULL, '2025-09-08 17:12:40', '2025-09-08 17:12:40'),
(14, 'Menghidrasi kulit intensif semalaman', 4, NULL, '2025-09-08 17:17:03', '2025-09-08 17:17:03'),
(15, 'Memperbaiki skin barrier agar lebih sehat', 4, NULL, '2025-09-08 17:17:03', '2025-09-08 17:17:03'),
(16, 'Membantu menenangkan kulit yang iritasi atau lelah', 4, NULL, '2025-09-08 17:17:03', '2025-09-08 17:17:03'),
(17, 'Kulit terasa lebih kenyal, lembut, dan glowing di pagi hari', 4, NULL, '2025-09-08 17:17:03', '2025-09-08 17:17:03'),
(18, 'Perlindungan maksimal dari sinar UVA & UVB', 5, NULL, '2025-09-08 17:22:18', '2025-09-08 17:22:18'),
(19, 'Melindungi kulit dari blue light & polusi', 5, NULL, '2025-09-08 17:22:18', '2025-09-08 17:22:18'),
(20, 'Tekstur gel ringan, tidak lengket, dan tidak meninggalkan whitecast', 5, NULL, '2025-09-08 17:22:18', '2025-09-08 17:22:18'),
(21, 'Membantu menenangkan kulit berkat kandungan Centella Asiatica', 5, NULL, '2025-09-08 17:22:18', '2025-09-08 17:22:18'),
(22, 'Cocok untuk kulit berminyak, kombinasi, maupun sensitif', 5, NULL, '2025-09-08 17:22:18', '2025-09-08 17:22:18'),
(23, 'Mencerahkan kulit yang kusam dan tampak lelah', 6, NULL, '2025-09-10 20:00:46', '2025-09-10 20:00:46'),
(24, 'Mengurangi tampilan noda hitam dan bekas jerawat', 6, NULL, '2025-09-10 20:00:46', '2025-09-10 20:00:46'),
(25, 'Menghidrasi kulit sehingga tampak lebih sehat dan bercahaya', 6, NULL, '2025-09-10 20:00:46', '2025-09-10 20:00:46'),
(26, 'Meratakan warna kulit dan meningkatkan elastisitas kulit', 6, NULL, '2025-09-10 20:00:46', '2025-09-10 20:00:46'),
(27, 'Membantu melindungi kulit dari efek negatif polusi dan radikal bebas', 6, NULL, '2025-09-10 20:00:46', '2025-09-10 20:00:46'),
(28, 'Mengurangi garis halus dan kerutan di wajah', 7, NULL, '2025-09-10 20:04:27', '2025-09-10 20:04:27'),
(29, 'Meningkatkan kekenyalan dan kekencangan kulit', 7, NULL, '2025-09-10 20:04:27', '2025-09-10 20:04:27'),
(30, 'Merangsang produksi kolagen untuk kulit yang lebih elastis', 7, NULL, '2025-09-10 20:04:27', '2025-09-10 20:04:27'),
(31, 'Menyegarkan kulit yang tampak lelah dan kusam', 7, NULL, '2025-09-10 20:04:27', '2025-09-10 20:04:27'),
(32, 'Melindungi kulit dari kerusakan lebih lanjut akibat penuaan', 7, NULL, '2025-09-10 20:04:27', '2025-09-10 20:04:27'),
(33, 'Mengurangi produksi minyak berlebih pada wajah', 8, NULL, '2025-09-10 20:07:07', '2025-09-10 20:07:07'),
(34, 'Membantu mengatasi jerawat dan mencegah timbulnya jerawat baru', 8, NULL, '2025-09-10 20:07:07', '2025-09-10 20:07:07'),
(35, 'Menenangkan kulit dan mengurangi peradangan akibat jerawat', 8, NULL, '2025-09-10 20:07:07', '2025-09-10 20:07:07'),
(36, 'Membersihkan pori-pori dan mengurangi tampilan pori besar', 8, NULL, '2025-09-10 20:07:07', '2025-09-10 20:07:07'),
(37, 'Kulit tampak lebih matte dan halus sepanjang hari', 8, NULL, '2025-09-10 20:07:07', '2025-09-10 20:07:07'),
(38, 'Mengembalikan tekstur kulit yang kering dan kusam', 9, NULL, '2025-09-10 20:10:18', '2025-09-10 20:10:18'),
(39, 'Memberikan kelembapan instan dan jangka panjang', 9, NULL, '2025-09-10 20:10:18', '2025-09-10 20:10:18'),
(40, 'Meningkatkan elastisitas kulit dan mengurangi kekeringan', 9, NULL, '2025-09-10 20:10:18', '2025-09-10 20:10:18'),
(41, 'Meningkatkan penyerapan produk lain yang digunakan setelahnya', 9, NULL, '2025-09-10 20:10:18', '2025-09-10 20:10:18'),
(42, 'Membantu memperbaiki skin barrier yang rusak akibat kulit dehidrasi', 9, NULL, '2025-09-10 20:10:18', '2025-09-10 20:10:18'),
(43, 'Mengurangi peradangan dan kemerahan akibat jerawat', 10, NULL, '2025-09-10 20:13:25', '2025-09-10 20:13:25'),
(44, 'Mencegah munculnya jerawat dan komedo baru', 10, NULL, '2025-09-10 20:13:25', '2025-09-10 20:13:25'),
(45, 'Membersihkan pori-pori dari kotoran dan minyak berlebih', 10, NULL, '2025-09-10 20:13:25', '2025-09-10 20:13:25'),
(46, 'Menghidrasi dan menenangkan kulit yang teriritasi', 10, NULL, '2025-09-10 20:13:25', '2025-09-10 20:13:25'),
(47, 'Meningkatkan tekstur kulit dan membuatnya lebih halus', 10, NULL, '2025-09-10 20:13:25', '2025-09-10 20:13:25');

-- --------------------------------------------------------

--
-- Struktur dari tabel `cosmetic_photos`
--

CREATE TABLE `cosmetic_photos` (
  `id` bigint UNSIGNED NOT NULL,
  `photo` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cosmetic_id` bigint UNSIGNED NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `cosmetic_photos`
--

INSERT INTO `cosmetic_photos` (`id`, `photo`, `cosmetic_id`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 'photos/01K4VA52XWCCQSHHQ0ZY19G7V9.png', 1, NULL, '2025-09-07 23:43:05', '2025-09-10 19:37:26'),
(2, 'photos/01K4VA52XXJFXGPGXW2TRJ0JBB.png', 1, NULL, '2025-09-07 23:43:05', '2025-09-10 19:37:26'),
(3, 'photos/01K4VA52XY1GZBS2E42N9Q6FS1.png', 1, NULL, '2025-09-07 23:43:05', '2025-09-10 19:37:26'),
(4, '01K4NWSSTX2BFY5EXF4A035NDZ.jpg', 2, '2025-09-10 19:39:26', '2025-09-08 17:07:53', '2025-09-10 19:39:26'),
(5, '01K4NWSSTYYWJ5KKWPGG0JF4CH.jpg', 2, '2025-09-10 19:39:26', '2025-09-08 17:07:53', '2025-09-10 19:39:26'),
(6, '01K4NWSSTZRR98ZTM7B1WRX7G5.jpg', 2, '2025-09-10 19:39:26', '2025-09-08 17:07:53', '2025-09-10 19:39:26'),
(7, 'photos/01K4VABQ00FGTGR4JJ0S9BW3KN.jpg', 3, NULL, '2025-09-08 17:12:40', '2025-09-10 19:41:03'),
(8, 'photos/01K4VABQ0359D93H84XASHHHD0.jpg', 3, NULL, '2025-09-08 17:12:40', '2025-09-10 19:41:03'),
(9, 'photos/01K4VABQ0EFS3DK7G1F5B1H6M4.jpg', 3, NULL, '2025-09-08 17:12:40', '2025-09-10 19:41:03'),
(10, 'photos/01K4VABQ0FSY0AQC05WCJ8RYZ1.jpg', 3, NULL, '2025-09-08 17:12:40', '2025-09-10 19:41:03'),
(11, 'photos/01K4VAFCK30G4R47CZ35RHSQS1.png', 4, NULL, '2025-09-08 17:17:03', '2025-09-10 19:43:03'),
(12, 'photos/01K4VAFCK9KB3E2YZG9G16FK0T.png', 4, NULL, '2025-09-08 17:17:03', '2025-09-10 19:43:03'),
(13, 'photos/01K4VAFCKQRE1707X6R0CEQSZA.png', 4, NULL, '2025-09-08 17:17:03', '2025-09-10 19:43:03'),
(14, 'photos/01K4VAFCKVXXCEBREYQVNDS1ZK.png', 4, NULL, '2025-09-08 17:17:03', '2025-09-10 19:43:04'),
(15, 'photos/01K4VAJ669XGS7C294RHVV7B3K.jpg', 5, NULL, '2025-09-08 17:22:18', '2025-09-10 19:44:35'),
(16, 'photos/01K4VAJ66BW9W1E1FT2VNY2VCF.jpg', 5, NULL, '2025-09-08 17:22:18', '2025-09-10 19:44:35'),
(17, 'photos/01K4VAJ66D9RGF450ZMMW3ARWC.jpg', 5, NULL, '2025-09-08 17:22:18', '2025-09-10 19:44:35'),
(18, 'photos/01K4VAJ66EYZQM8GNG7GZE2KCE.jpg', 5, NULL, '2025-09-08 17:22:18', '2025-09-10 19:44:35'),
(19, 'photos/01K4VA8R25RD37P4YKN39XCRYX.jpg', 2, NULL, '2025-09-10 19:39:26', '2025-09-10 19:39:26'),
(20, 'photos/01K4VA8R2HDG30K9635CSYTS4W.jpg', 2, NULL, '2025-09-10 19:39:26', '2025-09-10 19:39:26'),
(21, 'photos/01K4VA8R2KSPE4YBCFSHFJX690.jpg', 2, NULL, '2025-09-10 19:39:26', '2025-09-10 19:39:26'),
(22, 'photos/01K4VBFTMKRG1W7NEF28R2R6EG.jpg', 6, NULL, '2025-09-10 20:00:47', '2025-09-10 20:00:47'),
(23, 'photos/01K4VBFTMNP0J6Z5JWHW3F0CRD.jpg', 6, NULL, '2025-09-10 20:00:47', '2025-09-10 20:00:47'),
(24, 'photos/01K4VBFTMP7SNB513PJ3VAFRH3.jpg', 6, NULL, '2025-09-10 20:00:47', '2025-09-10 20:00:47'),
(25, 'photos/01K4VBPJBMZE8HGK9318PC0G3F.jpg', 7, NULL, '2025-09-10 20:04:27', '2025-09-10 20:04:27'),
(26, 'photos/01K4VBPJBPRHFTE16KQPDDYYWE.jpg', 7, NULL, '2025-09-10 20:04:27', '2025-09-10 20:04:27'),
(27, 'photos/01K4VBPJBR27CK1CRCNGEQBR7G.jpg', 7, NULL, '2025-09-10 20:04:27', '2025-09-10 20:04:27'),
(28, 'photos/01K4VBPJBS2AW1YK28PBNSMFMY.jpg', 7, NULL, '2025-09-10 20:04:27', '2025-09-10 20:04:27'),
(29, 'photos/01K4VBVDVK2ZD2WDEAFJRXQNG9.png', 8, NULL, '2025-09-10 20:07:07', '2025-09-10 20:07:07'),
(30, 'photos/01K4VBVDVT5WRNFDJ8TV6QJNA9.jpeg', 8, NULL, '2025-09-10 20:07:07', '2025-09-10 20:07:07'),
(31, 'photos/01K4VBVDVVHTN2VG45K0KDK70W.jpeg', 8, NULL, '2025-09-10 20:07:07', '2025-09-10 20:07:07'),
(32, 'photos/01K4VBVDVXYHDYDKE5XA2VDP8N.jpeg', 8, NULL, '2025-09-10 20:07:07', '2025-09-10 20:07:07'),
(33, 'photos/01K4VC18VVEJYC6ZPCPFZ626AT.png', 9, NULL, '2025-09-10 20:10:18', '2025-09-10 20:10:18'),
(34, 'photos/01K4VC18W5XW01CPX72EMNEHCR.png', 9, NULL, '2025-09-10 20:10:18', '2025-09-10 20:10:18'),
(35, 'photos/01K4VC18WAMDRPMGC4AJMCQSBE.png', 9, NULL, '2025-09-10 20:10:18', '2025-09-10 20:10:18'),
(36, 'photos/01K4VC18WJGB8ZN8XHCA1M24MA.png', 9, NULL, '2025-09-10 20:10:18', '2025-09-10 20:10:18'),
(37, 'photos/01K4VC6ZQM321QN5KG48PJHS4S.jpg', 10, NULL, '2025-09-10 20:13:25', '2025-09-10 20:13:25'),
(38, 'photos/01K4VC6ZQN79Q73KF2MQK87STP.jpg', 10, NULL, '2025-09-10 20:13:25', '2025-09-10 20:13:25'),
(39, 'photos/01K4VC6ZQYT4R5YZ70JD7HK938.jpg', 10, NULL, '2025-09-10 20:13:25', '2025-09-10 20:13:25'),
(40, 'photos/01K4VC6ZR8A1SJ04G1DJXTKH9C.jpg', 10, NULL, '2025-09-10 20:13:26', '2025-09-10 20:13:26');

-- --------------------------------------------------------

--
-- Struktur dari tabel `cosmetic_testimonials`
--

CREATE TABLE `cosmetic_testimonials` (
  `id` bigint UNSIGNED NOT NULL,
  `rating` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `photo` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `cosmetic_id` bigint UNSIGNED NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `cosmetic_testimonials`
--

INSERT INTO `cosmetic_testimonials` (`id`, `rating`, `name`, `photo`, `message`, `cosmetic_id`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, '4.8', 'Rina Budiana', 'avatars/01K4XK03GM9ZVHKYBSCWYV8WGE.png', 'Aku udah coba banyak serum, tapi Lumina Glow bener-bener beda! Kulitku yang dulu kusam sekarang jadi lebih cerah dan lembap. Bekas jerawat juga perlahan memudar. Teksturnya ringan banget, cepat menyerap, nggak bikin lengket sama sekali', 2, NULL, '2025-09-08 17:37:28', '2025-09-11 16:50:29'),
(2, '4.9', 'Niko Wiliam', 'avatars/01K4XK0S8H73X8QXD1MFR9ECF4.png', 'Awalnya saya ragu karena sudah coba berbagai serum yang klaimnya bikin cerah tapi hasilnya biasa saja. Setelah pakai Lumina Glow selama 3 minggu, kulit saya benar-benar berubah: lebih cerah merata, bekas jerawat memudar, dan teksturnya lebih halus. Yang paling saya suka, serumnya cepat menyerap dan sama sekali tidak lengket. Bahkan saat dipakai sebelum makeup, kulit terasa lebih lembap dan hasil makeup jadi lebih flawless', 2, NULL, '2025-09-08 17:39:01', '2025-09-11 16:50:51');

-- --------------------------------------------------------

--
-- Struktur dari tabel `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_09_08_012449_create_categories_table', 2),
(5, '2025_09_08_012500_create_brands_table', 2),
(6, '2025_09_08_012512_create_cosmetics_table', 2),
(7, '2025_09_08_012524_create_cosmetic_benefits_table', 2),
(8, '2025_09_08_012535_create_cosmetic_photos_table', 2),
(9, '2025_09_08_012556_create_cosmetic_testimonials_table', 2),
(10, '2025_09_08_012623_create_booking_transactions_table', 2),
(11, '2025_09_08_012642_create_transaction_details_table', 2),
(12, '2025_09_09_035400_create_personal_access_tokens_table', 3);

-- --------------------------------------------------------

--
-- Struktur dari tabel `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('7FNRbPwgvdN25oGbYgZRBY8nwxoVpwWP1pwzTlJb', 1, '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'YTo3OntzOjY6Il90b2tlbiI7czo0MDoiYzhxYU9YcjBBbVplS0RPNHdSalNNU2YweHZnd1dzc0NsOWlYZVFGVyI7czozOiJ1cmwiO2E6MDp7fXM6OToiX3ByZXZpb3VzIjthOjE6e3M6MzoidXJsIjtzOjQ0OiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvYWRtaW4vY29zbWV0aWNzLzIvZWRpdCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjE7czoxNzoicGFzc3dvcmRfaGFzaF93ZWIiO3M6NjA6IiQyeSQxMiROdFZ5QVljQ21FTk5nZ2hQQmo3L3AuaEtJc1haZmM4bWtZd3c0Y2I1Z3YwZWpydzJNdXh0bSI7czo2OiJ0YWJsZXMiO2E6NDp7czo0MDoiNzAyYzU3MjFhZThmYTY4ODFlN2IxMGU4ODQ2NTUwNzlfY29sdW1ucyI7YTo0OntpOjA7YTo3OntzOjQ6InR5cGUiO3M6NjoiY29sdW1uIjtzOjQ6Im5hbWUiO3M6NDoibmFtZSI7czo1OiJsYWJlbCI7czo0OiJOYW1lIjtzOjg6ImlzSGlkZGVuIjtiOjA7czo5OiJpc1RvZ2dsZWQiO2I6MTtzOjEyOiJpc1RvZ2dsZWFibGUiO2I6MDtzOjI0OiJpc1RvZ2dsZWRIaWRkZW5CeURlZmF1bHQiO047fWk6MTthOjc6e3M6NDoidHlwZSI7czo2OiJjb2x1bW4iO3M6NDoibmFtZSI7czoxNDoiYm9va2luZ190cnhfaWQiO3M6NToibGFiZWwiO3M6MTQ6IkJvb2tpbmcgdHJ4IGlkIjtzOjg6ImlzSGlkZGVuIjtiOjA7czo5OiJpc1RvZ2dsZWQiO2I6MTtzOjEyOiJpc1RvZ2dsZWFibGUiO2I6MDtzOjI0OiJpc1RvZ2dsZWRIaWRkZW5CeURlZmF1bHQiO047fWk6MjthOjc6e3M6NDoidHlwZSI7czo2OiJjb2x1bW4iO3M6NDoibmFtZSI7czoxMDoiY3JlYXRlZF9hdCI7czo1OiJsYWJlbCI7czoxMDoiQ3JlYXRlZCBhdCI7czo4OiJpc0hpZGRlbiI7YjowO3M6OToiaXNUb2dnbGVkIjtiOjE7czoxMjoiaXNUb2dnbGVhYmxlIjtiOjA7czoyNDoiaXNUb2dnbGVkSGlkZGVuQnlEZWZhdWx0IjtOO31pOjM7YTo3OntzOjQ6InR5cGUiO3M6NjoiY29sdW1uIjtzOjQ6Im5hbWUiO3M6NzoiaXNfcGFpZCI7czo1OiJsYWJlbCI7czo2OiJTdGF0dXMiO3M6ODoiaXNIaWRkZW4iO2I6MDtzOjk6ImlzVG9nZ2xlZCI7YjoxO3M6MTI6ImlzVG9nZ2xlYWJsZSI7YjowO3M6MjQ6ImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI7Tjt9fXM6NDA6ImRkYzFkMDhlYmVmYTY1MjI5MDNhYjFmMzdjM2NiOGFjX2NvbHVtbnMiO2E6Mjp7aTowO2E6Nzp7czo0OiJ0eXBlIjtzOjY6ImNvbHVtbiI7czo0OiJuYW1lIjtzOjU6InBob3RvIjtzOjU6ImxhYmVsIjtzOjQ6IkZvdG8iO3M6ODoiaXNIaWRkZW4iO2I6MDtzOjk6ImlzVG9nZ2xlZCI7YjoxO3M6MTI6ImlzVG9nZ2xlYWJsZSI7YjowO3M6MjQ6ImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI7Tjt9aToxO2E6Nzp7czo0OiJ0eXBlIjtzOjY6ImNvbHVtbiI7czo0OiJuYW1lIjtzOjQ6Im5hbWUiO3M6NToibGFiZWwiO3M6NDoiTmFtZSI7czo4OiJpc0hpZGRlbiI7YjowO3M6OToiaXNUb2dnbGVkIjtiOjE7czoxMjoiaXNUb2dnbGVhYmxlIjtiOjA7czoyNDoiaXNUb2dnbGVkSGlkZGVuQnlEZWZhdWx0IjtOO319czo0MDoiMTdmOGNiNDRmNDljOWI2OTQ4MDMyNzY3MWYwYWUzNzlfY29sdW1ucyI7YTo1OntpOjA7YTo3OntzOjQ6InR5cGUiO3M6NjoiY29sdW1uIjtzOjQ6Im5hbWUiO3M6OToidGh1bWJuYWlsIjtzOjU6ImxhYmVsIjtzOjk6IlRodW1ibmFpbCI7czo4OiJpc0hpZGRlbiI7YjowO3M6OToiaXNUb2dnbGVkIjtiOjE7czoxMjoiaXNUb2dnbGVhYmxlIjtiOjA7czoyNDoiaXNUb2dnbGVkSGlkZGVuQnlEZWZhdWx0IjtOO31pOjE7YTo3OntzOjQ6InR5cGUiO3M6NjoiY29sdW1uIjtzOjQ6Im5hbWUiO3M6NDoibmFtZSI7czo1OiJsYWJlbCI7czo0OiJOYW1lIjtzOjg6ImlzSGlkZGVuIjtiOjA7czo5OiJpc1RvZ2dsZWQiO2I6MTtzOjEyOiJpc1RvZ2dsZWFibGUiO2I6MDtzOjI0OiJpc1RvZ2dsZWRIaWRkZW5CeURlZmF1bHQiO047fWk6MjthOjc6e3M6NDoidHlwZSI7czo2OiJjb2x1bW4iO3M6NDoibmFtZSI7czoxMzoiY2F0ZWdvcnkubmFtZSI7czo1OiJsYWJlbCI7czo4OiJDYXRlZ29yeSI7czo4OiJpc0hpZGRlbiI7YjowO3M6OToiaXNUb2dnbGVkIjtiOjE7czoxMjoiaXNUb2dnbGVhYmxlIjtiOjA7czoyNDoiaXNUb2dnbGVkSGlkZGVuQnlEZWZhdWx0IjtOO31pOjM7YTo3OntzOjQ6InR5cGUiO3M6NjoiY29sdW1uIjtzOjQ6Im5hbWUiO3M6MTA6ImJyYW5kLm5hbWUiO3M6NToibGFiZWwiO3M6NToiQnJhbmQiO3M6ODoiaXNIaWRkZW4iO2I6MDtzOjk6ImlzVG9nZ2xlZCI7YjoxO3M6MTI6ImlzVG9nZ2xlYWJsZSI7YjowO3M6MjQ6ImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI7Tjt9aTo0O2E6Nzp7czo0OiJ0eXBlIjtzOjY6ImNvbHVtbiI7czo0OiJuYW1lIjtzOjEwOiJpc19wb3B1bGFyIjtzOjU6ImxhYmVsIjtzOjc6IlBvcHVsYXIiO3M6ODoiaXNIaWRkZW4iO2I6MDtzOjk6ImlzVG9nZ2xlZCI7YjoxO3M6MTI6ImlzVG9nZ2xlYWJsZSI7YjowO3M6MjQ6ImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI7Tjt9fXM6NDA6ImQ2YzJhMzg3MDVjNTdjNGRjMDA5MDc3NjFkN2E4ZTVlX2NvbHVtbnMiO2E6Mzp7aTowO2E6Nzp7czo0OiJ0eXBlIjtzOjY6ImNvbHVtbiI7czo0OiJuYW1lIjtzOjU6InBob3RvIjtzOjU6ImxhYmVsIjtzOjU6IlBob3RvIjtzOjg6ImlzSGlkZGVuIjtiOjA7czo5OiJpc1RvZ2dsZWQiO2I6MTtzOjEyOiJpc1RvZ2dsZWFibGUiO2I6MDtzOjI0OiJpc1RvZ2dsZWRIaWRkZW5CeURlZmF1bHQiO047fWk6MTthOjc6e3M6NDoidHlwZSI7czo2OiJjb2x1bW4iO3M6NDoibmFtZSI7czo0OiJuYW1lIjtzOjU6ImxhYmVsIjtzOjQ6Ik5hbWUiO3M6ODoiaXNIaWRkZW4iO2I6MDtzOjk6ImlzVG9nZ2xlZCI7YjoxO3M6MTI6ImlzVG9nZ2xlYWJsZSI7YjowO3M6MjQ6ImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI7Tjt9aToyO2E6Nzp7czo0OiJ0eXBlIjtzOjY6ImNvbHVtbiI7czo0OiJuYW1lIjtzOjY6InJhdGluZyI7czo1OiJsYWJlbCI7czo2OiJSYXRpbmciO3M6ODoiaXNIaWRkZW4iO2I6MDtzOjk6ImlzVG9nZ2xlZCI7YjoxO3M6MTI6ImlzVG9nZ2xlYWJsZSI7YjowO3M6MjQ6ImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI7Tjt9fX19', 1757585968),
('DN9Qs4dh537leNj3IdC1YDY4zqk8ljetmzvBOD1f', 1, '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'YTo4OntzOjY6Il90b2tlbiI7czo0MDoiTTNzWEZMVWNBMlBPRGtpT3BzYUhRUFR3M2ZmZjA1Mkgwdm9MVVNPbCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NDg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbi9ib29raW5nLXRyYW5zYWN0aW9ucyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6MzoidXJsIjthOjA6e31zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxO3M6MTc6InBhc3N3b3JkX2hhc2hfd2ViIjtzOjYwOiIkMnkkMTIkTnRWeUFZY0NtRU5OZ2doUEJqNy9wLmhLSXNYWmZjOG1rWXd3NGNiNWd2MGVqcncyTXV4dG0iO3M6NjoidGFibGVzIjthOjE6e3M6NDA6IjcwMmM1NzIxYWU4ZmE2ODgxZTdiMTBlODg0NjU1MDc5X2NvbHVtbnMiO2E6NDp7aTowO2E6Nzp7czo0OiJ0eXBlIjtzOjY6ImNvbHVtbiI7czo0OiJuYW1lIjtzOjQ6Im5hbWUiO3M6NToibGFiZWwiO3M6NDoiTmFtZSI7czo4OiJpc0hpZGRlbiI7YjowO3M6OToiaXNUb2dnbGVkIjtiOjE7czoxMjoiaXNUb2dnbGVhYmxlIjtiOjA7czoyNDoiaXNUb2dnbGVkSGlkZGVuQnlEZWZhdWx0IjtOO31pOjE7YTo3OntzOjQ6InR5cGUiO3M6NjoiY29sdW1uIjtzOjQ6Im5hbWUiO3M6MTQ6ImJvb2tpbmdfdHJ4X2lkIjtzOjU6ImxhYmVsIjtzOjE0OiJCb29raW5nIHRyeCBpZCI7czo4OiJpc0hpZGRlbiI7YjowO3M6OToiaXNUb2dnbGVkIjtiOjE7czoxMjoiaXNUb2dnbGVhYmxlIjtiOjA7czoyNDoiaXNUb2dnbGVkSGlkZGVuQnlEZWZhdWx0IjtOO31pOjI7YTo3OntzOjQ6InR5cGUiO3M6NjoiY29sdW1uIjtzOjQ6Im5hbWUiO3M6MTA6ImNyZWF0ZWRfYXQiO3M6NToibGFiZWwiO3M6MTA6IkNyZWF0ZWQgYXQiO3M6ODoiaXNIaWRkZW4iO2I6MDtzOjk6ImlzVG9nZ2xlZCI7YjoxO3M6MTI6ImlzVG9nZ2xlYWJsZSI7YjowO3M6MjQ6ImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI7Tjt9aTozO2E6Nzp7czo0OiJ0eXBlIjtzOjY6ImNvbHVtbiI7czo0OiJuYW1lIjtzOjc6ImlzX3BhaWQiO3M6NToibGFiZWwiO3M6NjoiU3RhdHVzIjtzOjg6ImlzSGlkZGVuIjtiOjA7czo5OiJpc1RvZ2dsZWQiO2I6MTtzOjEyOiJpc1RvZ2dsZWFibGUiO2I6MDtzOjI0OiJpc1RvZ2dsZWRIaWRkZW5CeURlZmF1bHQiO047fX19czo4OiJmaWxhbWVudCI7YTowOnt9fQ==', 1758181341),
('Hsly1Nn0uLulAmXCp1jpIKFTld7ka4UPWfIiKlHJ', 1, '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'YTo4OntzOjY6Il90b2tlbiI7czo0MDoiSWdxd0pndzBRTE9ubGswbEljRVVMNmlDVzAzQ1NGdzBxWHZrblpKMCI7czozOiJ1cmwiO2E6MDp7fXM6OToiX3ByZXZpb3VzIjthOjE6e3M6MzoidXJsIjtzOjU1OiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvYWRtaW4vYm9va2luZy10cmFuc2FjdGlvbnMvMS9lZGl0Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTtzOjE3OiJwYXNzd29yZF9oYXNoX3dlYiI7czo2MDoiJDJ5JDEyJE50VnlBWWNDbUVOTmdnaFBCajcvcC5oS0lzWFpmYzhta1l3dzRjYjVndjBlanJ3Mk11eHRtIjtzOjY6InRhYmxlcyI7YTozOntzOjQwOiJkNmMyYTM4NzA1YzU3YzRkYzAwOTA3NzYxZDdhOGU1ZV9jb2x1bW5zIjthOjM6e2k6MDthOjc6e3M6NDoidHlwZSI7czo2OiJjb2x1bW4iO3M6NDoibmFtZSI7czo1OiJwaG90byI7czo1OiJsYWJlbCI7czo1OiJQaG90byI7czo4OiJpc0hpZGRlbiI7YjowO3M6OToiaXNUb2dnbGVkIjtiOjE7czoxMjoiaXNUb2dnbGVhYmxlIjtiOjA7czoyNDoiaXNUb2dnbGVkSGlkZGVuQnlEZWZhdWx0IjtOO31pOjE7YTo3OntzOjQ6InR5cGUiO3M6NjoiY29sdW1uIjtzOjQ6Im5hbWUiO3M6NDoibmFtZSI7czo1OiJsYWJlbCI7czo0OiJOYW1lIjtzOjg6ImlzSGlkZGVuIjtiOjA7czo5OiJpc1RvZ2dsZWQiO2I6MTtzOjEyOiJpc1RvZ2dsZWFibGUiO2I6MDtzOjI0OiJpc1RvZ2dsZWRIaWRkZW5CeURlZmF1bHQiO047fWk6MjthOjc6e3M6NDoidHlwZSI7czo2OiJjb2x1bW4iO3M6NDoibmFtZSI7czo2OiJyYXRpbmciO3M6NToibGFiZWwiO3M6NjoiUmF0aW5nIjtzOjg6ImlzSGlkZGVuIjtiOjA7czo5OiJpc1RvZ2dsZWQiO2I6MTtzOjEyOiJpc1RvZ2dsZWFibGUiO2I6MDtzOjI0OiJpc1RvZ2dsZWRIaWRkZW5CeURlZmF1bHQiO047fX1zOjQwOiIxN2Y4Y2I0NGY0OWM5YjY5NDgwMzI3NjcxZjBhZTM3OV9jb2x1bW5zIjthOjU6e2k6MDthOjc6e3M6NDoidHlwZSI7czo2OiJjb2x1bW4iO3M6NDoibmFtZSI7czo5OiJ0aHVtYm5haWwiO3M6NToibGFiZWwiO3M6OToiVGh1bWJuYWlsIjtzOjg6ImlzSGlkZGVuIjtiOjA7czo5OiJpc1RvZ2dsZWQiO2I6MTtzOjEyOiJpc1RvZ2dsZWFibGUiO2I6MDtzOjI0OiJpc1RvZ2dsZWRIaWRkZW5CeURlZmF1bHQiO047fWk6MTthOjc6e3M6NDoidHlwZSI7czo2OiJjb2x1bW4iO3M6NDoibmFtZSI7czo0OiJuYW1lIjtzOjU6ImxhYmVsIjtzOjQ6Ik5hbWUiO3M6ODoiaXNIaWRkZW4iO2I6MDtzOjk6ImlzVG9nZ2xlZCI7YjoxO3M6MTI6ImlzVG9nZ2xlYWJsZSI7YjowO3M6MjQ6ImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI7Tjt9aToyO2E6Nzp7czo0OiJ0eXBlIjtzOjY6ImNvbHVtbiI7czo0OiJuYW1lIjtzOjEzOiJjYXRlZ29yeS5uYW1lIjtzOjU6ImxhYmVsIjtzOjg6IkNhdGVnb3J5IjtzOjg6ImlzSGlkZGVuIjtiOjA7czo5OiJpc1RvZ2dsZWQiO2I6MTtzOjEyOiJpc1RvZ2dsZWFibGUiO2I6MDtzOjI0OiJpc1RvZ2dsZWRIaWRkZW5CeURlZmF1bHQiO047fWk6MzthOjc6e3M6NDoidHlwZSI7czo2OiJjb2x1bW4iO3M6NDoibmFtZSI7czoxMDoiYnJhbmQubmFtZSI7czo1OiJsYWJlbCI7czo1OiJCcmFuZCI7czo4OiJpc0hpZGRlbiI7YjowO3M6OToiaXNUb2dnbGVkIjtiOjE7czoxMjoiaXNUb2dnbGVhYmxlIjtiOjA7czoyNDoiaXNUb2dnbGVkSGlkZGVuQnlEZWZhdWx0IjtOO31pOjQ7YTo3OntzOjQ6InR5cGUiO3M6NjoiY29sdW1uIjtzOjQ6Im5hbWUiO3M6MTA6ImlzX3BvcHVsYXIiO3M6NToibGFiZWwiO3M6NzoiUG9wdWxhciI7czo4OiJpc0hpZGRlbiI7YjowO3M6OToiaXNUb2dnbGVkIjtiOjE7czoxMjoiaXNUb2dnbGVhYmxlIjtiOjA7czoyNDoiaXNUb2dnbGVkSGlkZGVuQnlEZWZhdWx0IjtOO319czo0MDoiNzAyYzU3MjFhZThmYTY4ODFlN2IxMGU4ODQ2NTUwNzlfY29sdW1ucyI7YTo0OntpOjA7YTo3OntzOjQ6InR5cGUiO3M6NjoiY29sdW1uIjtzOjQ6Im5hbWUiO3M6NDoibmFtZSI7czo1OiJsYWJlbCI7czo0OiJOYW1lIjtzOjg6ImlzSGlkZGVuIjtiOjA7czo5OiJpc1RvZ2dsZWQiO2I6MTtzOjEyOiJpc1RvZ2dsZWFibGUiO2I6MDtzOjI0OiJpc1RvZ2dsZWRIaWRkZW5CeURlZmF1bHQiO047fWk6MTthOjc6e3M6NDoidHlwZSI7czo2OiJjb2x1bW4iO3M6NDoibmFtZSI7czoxNDoiYm9va2luZ190cnhfaWQiO3M6NToibGFiZWwiO3M6MTQ6IkJvb2tpbmcgdHJ4IGlkIjtzOjg6ImlzSGlkZGVuIjtiOjA7czo5OiJpc1RvZ2dsZWQiO2I6MTtzOjEyOiJpc1RvZ2dsZWFibGUiO2I6MDtzOjI0OiJpc1RvZ2dsZWRIaWRkZW5CeURlZmF1bHQiO047fWk6MjthOjc6e3M6NDoidHlwZSI7czo2OiJjb2x1bW4iO3M6NDoibmFtZSI7czoxMDoiY3JlYXRlZF9hdCI7czo1OiJsYWJlbCI7czoxMDoiQ3JlYXRlZCBhdCI7czo4OiJpc0hpZGRlbiI7YjowO3M6OToiaXNUb2dnbGVkIjtiOjE7czoxMjoiaXNUb2dnbGVhYmxlIjtiOjA7czoyNDoiaXNUb2dnbGVkSGlkZGVuQnlEZWZhdWx0IjtOO31pOjM7YTo3OntzOjQ6InR5cGUiO3M6NjoiY29sdW1uIjtzOjQ6Im5hbWUiO3M6NzoiaXNfcGFpZCI7czo1OiJsYWJlbCI7czo2OiJTdGF0dXMiO3M6ODoiaXNIaWRkZW4iO2I6MDtzOjk6ImlzVG9nZ2xlZCI7YjoxO3M6MTI6ImlzVG9nZ2xlYWJsZSI7YjowO3M6MjQ6ImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI7Tjt9fX1zOjg6ImZpbGFtZW50IjthOjA6e319', 1757639641);

-- --------------------------------------------------------

--
-- Struktur dari tabel `transaction_details`
--

CREATE TABLE `transaction_details` (
  `id` bigint UNSIGNED NOT NULL,
  `quantity` bigint UNSIGNED NOT NULL,
  `price` bigint UNSIGNED NOT NULL,
  `booking_transaction_id` bigint UNSIGNED NOT NULL,
  `cosmetic_id` bigint UNSIGNED NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `transaction_details`
--

INSERT INTO `transaction_details` (`id`, `quantity`, `price`, `booking_transaction_id`, `cosmetic_id`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 2, 112000, 1, 3, NULL, '2025-09-08 20:00:49', '2025-09-08 20:00:49'),
(2, 2, 250000, 2, 5, NULL, '2025-09-08 20:23:21', '2025-09-08 20:23:21'),
(3, 5, 75000, 2, 4, NULL, '2025-09-08 20:23:21', '2025-09-08 20:23:21'),
(14, 2, 112000, 8, 3, NULL, '2025-09-10 17:03:16', '2025-09-10 17:03:16'),
(15, 3, 75000, 8, 4, NULL, '2025-09-10 17:03:16', '2025-09-10 17:03:16'),
(16, 3, 35500, 9, 1, NULL, '2025-09-17 19:09:54', '2025-09-17 19:09:54'),
(17, 3, 112000, 9, 3, NULL, '2025-09-17 19:09:54', '2025-09-17 19:09:54'),
(18, 10, 35500, 10, 1, NULL, '2025-09-17 20:07:21', '2025-09-17 20:07:21'),
(19, 3, 112000, 11, 3, NULL, '2025-09-18 00:39:49', '2025-09-18 00:39:49'),
(20, 2, 250000, 11, 5, NULL, '2025-09-18 00:39:49', '2025-09-18 00:39:49'),
(21, 4, 350000, 11, 6, NULL, '2025-09-18 00:39:49', '2025-09-18 00:39:49');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'admin@gmail.com', NULL, '$2y$12$NtVyAYcCmENNgghPBj7/p.hKIsXZfc8mkYww4cb5gv0ejrw2Muxtm', NULL, '2025-09-07 20:29:52', '2025-09-07 20:29:52');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `booking_transactions`
--
ALTER TABLE `booking_transactions`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indeks untuk tabel `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indeks untuk tabel `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `cosmetics`
--
ALTER TABLE `cosmetics`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cosmetics_category_id_foreign` (`category_id`),
  ADD KEY `cosmetics_brand_id_foreign` (`brand_id`);

--
-- Indeks untuk tabel `cosmetic_benefits`
--
ALTER TABLE `cosmetic_benefits`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cosmetic_benefits_cosmetic_id_foreign` (`cosmetic_id`);

--
-- Indeks untuk tabel `cosmetic_photos`
--
ALTER TABLE `cosmetic_photos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cosmetic_photos_cosmetic_id_foreign` (`cosmetic_id`);

--
-- Indeks untuk tabel `cosmetic_testimonials`
--
ALTER TABLE `cosmetic_testimonials`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cosmetic_testimonials_cosmetic_id_foreign` (`cosmetic_id`);

--
-- Indeks untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indeks untuk tabel `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indeks untuk tabel `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indeks untuk tabel `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indeks untuk tabel `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indeks untuk tabel `transaction_details`
--
ALTER TABLE `transaction_details`
  ADD PRIMARY KEY (`id`),
  ADD KEY `transaction_details_booking_transaction_id_foreign` (`booking_transaction_id`),
  ADD KEY `transaction_details_cosmetic_id_foreign` (`cosmetic_id`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `booking_transactions`
--
ALTER TABLE `booking_transactions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT untuk tabel `brands`
--
ALTER TABLE `brands`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT untuk tabel `cosmetics`
--
ALTER TABLE `cosmetics`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT untuk tabel `cosmetic_benefits`
--
ALTER TABLE `cosmetic_benefits`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48;

--
-- AUTO_INCREMENT untuk tabel `cosmetic_photos`
--
ALTER TABLE `cosmetic_photos`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT untuk tabel `cosmetic_testimonials`
--
ALTER TABLE `cosmetic_testimonials`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT untuk tabel `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `transaction_details`
--
ALTER TABLE `transaction_details`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `cosmetics`
--
ALTER TABLE `cosmetics`
  ADD CONSTRAINT `cosmetics_brand_id_foreign` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cosmetics_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `cosmetic_benefits`
--
ALTER TABLE `cosmetic_benefits`
  ADD CONSTRAINT `cosmetic_benefits_cosmetic_id_foreign` FOREIGN KEY (`cosmetic_id`) REFERENCES `cosmetics` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `cosmetic_photos`
--
ALTER TABLE `cosmetic_photos`
  ADD CONSTRAINT `cosmetic_photos_cosmetic_id_foreign` FOREIGN KEY (`cosmetic_id`) REFERENCES `cosmetics` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `cosmetic_testimonials`
--
ALTER TABLE `cosmetic_testimonials`
  ADD CONSTRAINT `cosmetic_testimonials_cosmetic_id_foreign` FOREIGN KEY (`cosmetic_id`) REFERENCES `cosmetics` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `transaction_details`
--
ALTER TABLE `transaction_details`
  ADD CONSTRAINT `transaction_details_booking_transaction_id_foreign` FOREIGN KEY (`booking_transaction_id`) REFERENCES `booking_transactions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `transaction_details_cosmetic_id_foreign` FOREIGN KEY (`cosmetic_id`) REFERENCES `cosmetics` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
