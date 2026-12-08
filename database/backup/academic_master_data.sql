-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 08 Des 2026 pada 08.30
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `academic_master_data`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('laravel-cache-42cafe32c11b8a4cde8742403d738a93', 'i:1;', 1796691985),
('laravel-cache-42cafe32c11b8a4cde8742403d738a93:timer', 'i:1796691985;', 1796691985),
('laravel-cache-4684f2610ca129af870af02bec3df7a4', 'i:5;', 1796699681),
('laravel-cache-4684f2610ca129af870af02bec3df7a4:timer', 'i:1796699681;', 1796699681),
('laravel-cache-93b7f44a6a79c084d0161d2313ec2226', 'i:1;', 1796699451),
('laravel-cache-93b7f44a6a79c084d0161d2313ec2226:timer', 'i:1796699451;', 1796699451),
('laravel-cache-da7e078f72636557f62500b02511cf6e', 'i:1;', 1796693386),
('laravel-cache-da7e078f72636557f62500b02511cf6e:timer', 'i:1796693386;', 1796693386);

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `dosens`
--

CREATE TABLE `dosens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nidn` varchar(20) DEFAULT NULL,
  `nama` varchar(100) NOT NULL,
  `email` varchar(255) NOT NULL,
  `aktif` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `dosens`
--

INSERT INTO `dosens` (`id`, `nidn`, `nama`, `email`, `aktif`, `created_at`, `updated_at`) VALUES
(1, '1532933642', 'Jo Towne', 'kwilkinson@example.org', 1, '2026-11-03 04:52:43', '2026-11-03 04:52:43'),
(2, '5347133928', 'Brent Reilly III', 'royal.herman@example.org', 1, '2026-11-03 04:52:43', '2026-11-03 04:52:43'),
(3, '6912473190', 'Jada Schuster Sr.', 'cboyer@example.org', 1, '2026-11-03 04:52:43', '2026-11-03 04:52:43'),
(4, '8080117507', 'Russ Hessel', 'lang.marcellus@example.com', 1, '2026-11-03 04:52:43', '2026-11-03 04:52:43'),
(5, '3404279382', 'Maude Sipes', 'schneider.elody@example.com', 1, '2026-11-03 04:52:43', '2026-11-03 04:52:43');

-- --------------------------------------------------------

--
-- Struktur dari tabel `failed_jobs`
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
-- Struktur dari tabel `jobs`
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
-- Struktur dari tabel `job_batches`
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
-- Struktur dari tabel `kelas_kuliahs`
--

CREATE TABLE `kelas_kuliahs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `mata_kuliah_id` bigint(20) UNSIGNED NOT NULL,
  `dosen_id` bigint(20) UNSIGNED DEFAULT NULL,
  `nama_kelas` varchar(20) NOT NULL,
  `tahun_akademik` varchar(9) NOT NULL,
  `semester` enum('ganjil','genap') NOT NULL,
  `kapasitas` smallint(5) UNSIGNED NOT NULL DEFAULT 30,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `kelas_kuliahs`
--

INSERT INTO `kelas_kuliahs` (`id`, `mata_kuliah_id`, `dosen_id`, `nama_kelas`, `tahun_akademik`, `semester`, `kapasitas`, `created_at`, `updated_at`) VALUES
(1, 4, 5, 'K00', '2026/2027', 'genap', 30, '2026-11-03 04:52:43', '2026-11-03 04:52:43'),
(2, 8, 1, 'K75', '2026/2027', 'genap', 30, '2026-11-03 04:52:43', '2026-11-03 04:52:43'),
(3, 10, 4, 'K12', '2026/2027', 'ganjil', 30, '2026-11-03 04:52:43', '2026-11-03 04:52:43'),
(4, 4, 5, 'K99', '2026/2027', 'genap', 30, '2026-11-03 04:52:43', '2026-11-03 04:52:43'),
(5, 10, 3, 'K27', '2026/2027', 'ganjil', 30, '2026-11-03 04:52:43', '2026-11-03 04:52:43'),
(6, 5, 3, 'K43', '2026/2027', 'ganjil', 30, '2026-11-03 04:52:43', '2026-11-03 04:52:43'),
(7, 5, 5, 'K76', '2026/2027', 'genap', 30, '2026-11-03 04:52:43', '2026-11-03 04:52:43'),
(8, 12, 3, 'K80', '2026/2027', 'genap', 30, '2026-11-03 04:52:43', '2026-11-03 04:52:43'),
(9, 12, 4, 'K26', '2026/2027', 'genap', 30, '2026-11-03 04:52:43', '2026-11-03 04:52:43'),
(10, 3, 4, 'K47', '2026/2027', 'ganjil', 30, '2026-11-03 04:52:43', '2026-11-03 04:52:43');

-- --------------------------------------------------------

--
-- Struktur dari tabel `krs`
--

CREATE TABLE `krs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `mahasiswa_id` bigint(20) UNSIGNED NOT NULL,
  `tahun_akademik` varchar(9) NOT NULL,
  `semester` enum('ganjil','genap') NOT NULL,
  `status` enum('draft','diajukan','disetujui') NOT NULL DEFAULT 'draft',
  `diajukan_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `krs_details`
--

CREATE TABLE `krs_details` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `krs_id` bigint(20) UNSIGNED NOT NULL,
  `kelas_kuliah_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `mahasiswas`
--

CREATE TABLE `mahasiswas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nim` varchar(20) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `email` varchar(255) NOT NULL,
  `prodi` varchar(100) NOT NULL,
  `semester` tinyint(3) UNSIGNED NOT NULL,
  `aktif` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `status` enum('aktif','cuti','nonaktif') NOT NULL DEFAULT 'aktif',
  `program_studi_id` bigint(20) UNSIGNED DEFAULT NULL,
  `angkatan` smallint(5) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `mahasiswas`
--

INSERT INTO `mahasiswas` (`id`, `nim`, `nama`, `email`, `prodi`, `semester`, `aktif`, `created_at`, `updated_at`, `status`, `program_studi_id`, `angkatan`) VALUES
(2, '003', 'Rafi Wijaya', 'blues.mantep@gmail.com', 'sistem informasi', 7, 1, '2026-10-10 09:41:57', '2026-11-03 05:22:20', 'aktif', NULL, NULL),
(4, '004', 'Dimas Saputra', 'salwa@gmail.com', 'sistem informasi', 4, 0, '2026-10-20 23:08:04', '2026-11-03 05:22:20', 'cuti', NULL, NULL),
(5, '005', 'Wulan Nugraha', 'galang@email.com', 'teknik informatika', 5, 1, '2026-10-20 23:16:44', '2026-11-03 05:22:20', 'aktif', NULL, NULL),
(7, '7718381148', 'Bayu Nugraha', 'arlie45@example.net', 'Sistem Informasi', 5, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 1, 2026),
(8, '1420716682', 'Dewi Purnama', 'rachelle73@example.org', 'Sistem Informasi', 8, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 1, 2023),
(9, '2625834602', 'Wulan Ramadhan', 'uconn@example.org', 'Manajemen Informatika', 8, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 3, 2023),
(10, '0251522649', 'Putri Purnama', 'verlie.hauck@example.com', 'Sistem Informasi', 5, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 1, 2022),
(11, '3089127091', 'Indah Permana', 'blanche16@example.net', 'Sistem Informasi', 1, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 1, 2023),
(12, '4790642223', 'Rafi Permana', 'franecki.micah@example.com', 'Manajemen Informatika', 8, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 3, 2025),
(13, '5727707791', 'Budi Purnama', 'yspencer@example.com', 'Sistem Informasi', 5, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 1, 2023),
(14, '8765304518', 'Dewi Wijaya', 'ddavis@example.org', 'Teknik Informatika', 4, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 2, 2024),
(15, '6754182592', 'Rizky Purnama', 'janelle.schneider@example.org', 'Teknik Informatika', 7, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 2, 2022),
(16, '6358775181', 'Fajar Setiawan', 'yhill@example.com', 'Teknik Informatika', 5, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 2, 2022),
(17, '0326894163', 'Dewi Pratama', 'charley65@example.com', 'Manajemen Informatika', 3, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 3, 2022),
(18, '3822554110', 'Rizky Purnama', 'xlittle@example.net', 'Teknik Informatika', 3, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 2, 2023),
(19, '3813348657', 'Reza Pratama', 'helena47@example.com', 'Teknik Informatika', 6, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 2, 2025),
(20, '3956966644', 'Rina Nugraha', 'casper.joanny@example.org', 'Teknik Informatika', 4, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 2, 2023),
(21, '1434473852', 'Ayu Saputra', 'hill.jena@example.net', 'Sistem Informasi', 6, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 1, 2022),
(22, '6463775371', 'Agus Ramadhan', 'jcasper@example.com', 'Teknik Informatika', 8, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 2, 2022),
(23, '4726092013', 'Rina Ramadhan', 'zaufderhar@example.org', 'Manajemen Informatika', 7, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 3, 2025),
(24, '8824443336', 'Fajar Lestari', 'craig86@example.com', 'Manajemen Informatika', 8, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 3, 2024),
(25, '3364440646', 'Ayu Lestari', 'hildegard.beatty@example.net', 'Sistem Informasi', 1, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 1, 2022),
(26, '0706396193', 'Budi Purnama', 'matt31@example.org', 'Teknik Informatika', 7, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 2, 2023),
(27, '2988651910', 'Andi Ramadhan', 'boehm.earnestine@example.org', 'Sistem Informasi', 5, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 1, 2024),
(28, '7349651375', 'Dian Pratama', 'karen42@example.com', 'Manajemen Informatika', 8, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 3, 2022),
(29, '9233444947', 'Ayu Setiawan', 'tiara.stroman@example.com', 'Teknik Informatika', 7, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 2, 2025),
(30, '4859107334', 'Citra Pratama', 'parker.schneider@example.com', 'Teknik Informatika', 4, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 2, 2026),
(31, '3681653318', 'Budi Nugraha', 'qharber@example.net', 'Sistem Informasi', 2, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 1, 2023),
(32, '3243121473', 'Rafi Ramadhan', 'melba.kuhlman@example.net', 'Teknik Informatika', 6, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 2, 2023),
(33, '6846326494', 'Reza Nugraha', 'lschroeder@example.com', 'Teknik Informatika', 3, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 2, 2025),
(34, '8699817163', 'Rafi Wijaya', 'mlesch@example.com', 'Manajemen Informatika', 1, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 3, 2026),
(35, '2944428673', 'Citra Purnama', 'hgutkowski@example.net', 'Manajemen Informatika', 6, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 3, 2024),
(36, '6671976595', 'Rizky Kusuma', 'pfeffer.francesco@example.net', 'Teknik Informatika', 2, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 2, 2022),
(37, '2495131145', 'Rizky Setiawan', 'donnelly.george@example.com', 'Sistem Informasi', 7, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 1, 2024),
(38, '5526356808', 'Rendi Ramadhan', 'cole.napoleon@example.net', 'Sistem Informasi', 5, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 1, 2022),
(39, '1087143781', 'Rendi Lestari', 'judah.nienow@example.org', 'Sistem Informasi', 5, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 1, 2026),
(40, '6594319840', 'Fajar Wijaya', 'dnienow@example.org', 'Manajemen Informatika', 1, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 3, 2024),
(41, '1157002421', 'Rendi Purnama', 'nbode@example.org', 'Sistem Informasi', 4, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 1, 2022),
(42, '6535082322', 'Indah Setiawan', 'wtremblay@example.net', 'Sistem Informasi', 5, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 1, 2026),
(43, '4373871649', 'Rafi Kusuma', 'ella15@example.org', 'Manajemen Informatika', 7, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 3, 2022),
(44, '2963329005', 'Reza Wijaya', 'emard.westley@example.net', 'Teknik Informatika', 4, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 2, 2026),
(45, '8168684019', 'Budi Lestari', 'pemard@example.net', 'Sistem Informasi', 1, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 1, 2023),
(46, '3900399409', 'Wulan Wijaya', 'elizabeth17@example.net', 'Teknik Informatika', 5, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 2, 2023),
(47, '2263339269', 'Dewi Permana', 'aditya48@example.com', 'Manajemen Informatika', 5, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 3, 2024),
(48, '4224692922', 'Agus Nugraha', 'vonrueden.kamille@example.net', 'Sistem Informasi', 1, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 1, 2023),
(49, '3544631025', 'Siti Pratama', 'annetta78@example.org', 'Manajemen Informatika', 7, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 3, 2026),
(50, '5582416764', 'Siti Purnama', 'hattie.barton@example.com', 'Manajemen Informatika', 2, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 3, 2022),
(51, '9225961790', 'Dimas Permana', 'ebert.jaime@example.net', 'Sistem Informasi', 8, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 1, 2026),
(52, '7057744264', 'Dimas Setiawan', 'jrohan@example.com', 'Sistem Informasi', 5, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 1, 2023),
(53, '9928659465', 'Ayu Permana', 'davion.rohan@example.net', 'Sistem Informasi', 2, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 1, 2026),
(54, '4260822365', 'Agus Saputra', 'lon22@example.com', 'Manajemen Informatika', 2, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 3, 2025),
(55, '4831701946', 'Andi Wijaya', 'quincy.feeney@example.com', 'Teknik Informatika', 5, 1, '2026-11-03 04:52:43', '2026-11-03 05:22:20', 'aktif', 2, 2023);

-- --------------------------------------------------------

--
-- Struktur dari tabel `mata_kuliahs`
--

CREATE TABLE `mata_kuliahs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `kode` varchar(20) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `sks` tinyint(3) UNSIGNED NOT NULL,
  `semester` tinyint(3) UNSIGNED NOT NULL,
  `aktif` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `semester_rekomendasi` tinyint(3) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `mata_kuliahs`
--

INSERT INTO `mata_kuliahs` (`id`, `kode`, `nama`, `sks`, `semester`, `aktif`, `created_at`, `updated_at`, `semester_rekomendasi`) VALUES
(3, 'IF101', 'Pemrograman Web', 3, 4, 1, '2026-10-17 06:54:27', '2026-10-17 06:55:16', NULL),
(4, 'MK542', 'Basis Data', 2, 3, 1, '2026-11-03 04:52:43', '2026-11-03 05:26:18', 8),
(5, 'MK921', 'Analisis Sistem Informasi', 4, 5, 1, '2026-11-03 04:52:43', '2026-11-03 05:26:18', 2),
(6, 'MK044', 'Rekayasa Perangkat Lunak', 4, 5, 1, '2026-11-03 04:52:43', '2026-11-03 05:26:18', 2),
(7, 'MK977', 'Manajemen Proyek', 4, 5, 1, '2026-11-03 04:52:43', '2026-11-03 05:26:18', 2),
(8, 'MK975', 'Jaringan Komputer', 3, 8, 1, '2026-11-03 04:52:43', '2026-11-03 05:26:18', 1),
(9, 'MK861', 'Sistem Informasi Manajemen', 4, 6, 1, '2026-11-03 04:52:43', '2026-11-03 05:26:18', 6),
(10, 'MK364', 'Pemrograman Mobile', 4, 7, 1, '2026-11-03 04:52:43', '2026-11-03 05:26:18', 2),
(11, 'MK481', 'Data Mining', 4, 5, 1, '2026-11-03 04:52:43', '2026-11-03 05:26:18', 5),
(12, 'MK049', 'Keamanan Sistem Informasi', 4, 1, 1, '2026-11-03 04:52:43', '2026-11-03 05:26:18', 6),
(14, 'mk34', 'biologi', 3, 2, 1, '2026-11-03 05:27:37', '2026-11-03 05:27:37', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_10_10_062324_create_mahasiswas_table', 1),
(5, '2026_10_10_062333_create_mata_kuliahs_table', 1),
(6, '2026_10_21_054505_add_status_to_mahasiswas_table', 2),
(7, '2026_10_31_090741_create_program_studis_table', 3),
(8, '2026_10_31_090841_create_dosens_table', 3),
(9, '2026_10_31_090945_create_kelas_kuliahs_table', 3),
(10, '2026_10_31_091024_create_krs_table', 3),
(11, '2026_10_31_091059_create_krs_details_table', 3),
(12, '2026_10_31_091131_add_program_studi_id_to_mahasiswas_table', 3),
(13, '2026_10_31_091229_add_semester_rekomendasi_to_mata_kuliahs_table', 3),
(14, '2026_12_07_003417_create_praktikum_auth_tables', 4);

-- --------------------------------------------------------

--
-- Struktur dari tabel `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `label` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `label`, `created_at`, `updated_at`) VALUES
(1, 'reports.view', 'Lihat laporan pengumuman', '2026-12-07 17:49:36', '2026-12-07 17:49:36');

-- --------------------------------------------------------

--
-- Struktur dari tabel `permission_role`
--

CREATE TABLE `permission_role` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `permission_role`
--

INSERT INTO `permission_role` (`permission_id`, `role_id`) VALUES
(1, 1),
(1, 2);

-- --------------------------------------------------------

--
-- Struktur dari tabel `posts`
--

CREATE TABLE `posts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(150) NOT NULL,
  `body` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `posts`
--

INSERT INTO `posts` (`id`, `user_id`, `title`, `body`, `created_at`, `updated_at`) VALUES
(1, 1, 'coba', 'buat laporan', '2026-12-07 18:21:07', '2026-12-07 18:24:21'),
(2, 2, 'coba 2', 'auah', '2026-12-07 18:29:56', '2026-12-07 18:30:24');

-- --------------------------------------------------------

--
-- Struktur dari tabel `program_studis`
--

CREATE TABLE `program_studis` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `kode` varchar(10) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `jenjang` varchar(10) NOT NULL DEFAULT 'S1',
  `aktif` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `program_studis`
--

INSERT INTO `program_studis` (`id`, `kode`, `nama`, `jenjang`, `aktif`, `created_at`, `updated_at`) VALUES
(1, 'SI', 'Sistem Informasi', 'S1', 1, '2026-11-03 04:52:40', '2026-11-03 04:52:40'),
(2, 'TI', 'Teknik Informatika', 'S1', 1, '2026-11-03 04:52:41', '2026-11-03 04:52:41'),
(3, 'MI', 'Manajemen Informatika', 'D3', 1, '2026-11-03 04:52:41', '2026-11-03 04:52:41');

-- --------------------------------------------------------

--
-- Struktur dari tabel `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(30) NOT NULL,
  `label` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `roles`
--

INSERT INTO `roles` (`id`, `name`, `label`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'Administrator', '2026-12-07 17:49:36', '2026-12-07 17:49:36'),
(2, 'staff', 'Staff Akademik', '2026-12-07 17:49:37', '2026-12-07 17:49:37'),
(3, 'user', 'Mahasiswa', '2026-12-07 17:49:38', '2026-12-07 17:49:38');

-- --------------------------------------------------------

--
-- Struktur dari tabel `sessions`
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
-- Dumping data untuk tabel `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('rE4mpP28GiZOprcdwiBvM7tXvcUWVRqPvbYBK01G', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidEdIZlJKVnN1elRVM2tPQWd2T0tkMWFkMXZVRHhqMHpaQTJUZGpNWiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fX0=', 1796699640),
('xKfjbUVXqsutazaMWzYi3feIknh3yHPurDr9ICod', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieTE2VWcxdWNBNzM3SEFtT1VFM21CaFIzNTJOYW9WMGZVTEdQblFpTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly9sb2NhbGhvc3QvYWNhZGVtaWMtbWFzdGVyLWRhdGEvcHVibGljL2xvZ2luIjtzOjU6InJvdXRlIjtzOjU6ImxvZ2luIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796691260);

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `role` varchar(30) NOT NULL DEFAULT 'user'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `role`) VALUES
(1, 'Administrator', 'admin@example.test', NULL, '$2y$12$xIPhXCFp8WaEagsMqbAiLeX.zeeCPXy6v7sCh/3/MS8ZnW51pHNxm', 'xbxNa6Sv9jc2nevJ0Hp9vXAix57wbjEyi6XVXcHrrq3Wj9t01bkg3aOklnCl', '2026-12-07 17:49:37', '2026-12-07 17:49:37', 'admin'),
(2, 'Staff Akademik', 'staff@example.test', NULL, '$2y$12$ItwcoIF2w2IHm0CU6s6Ca.X823uwme0/179iDs1cJvlmX2L4yLpye', NULL, '2026-12-07 17:49:38', '2026-12-07 17:49:38', 'staff'),
(3, 'Mahasiswa', 'user@example.test', NULL, '$2y$12$crfkkJbPTN.p0f0Z59t8YO9WWrEyy7pBN6gkcSppI3X1QS2i0JclK', NULL, '2026-12-07 17:49:38', '2026-12-07 17:49:38', 'user');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indeks untuk tabel `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indeks untuk tabel `dosens`
--
ALTER TABLE `dosens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `dosens_email_unique` (`email`),
  ADD UNIQUE KEY `dosens_nidn_unique` (`nidn`);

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
-- Indeks untuk tabel `kelas_kuliahs`
--
ALTER TABLE `kelas_kuliahs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kelas_periode_unique` (`mata_kuliah_id`,`nama_kelas`,`tahun_akademik`,`semester`),
  ADD KEY `kelas_kuliahs_dosen_id_foreign` (`dosen_id`),
  ADD KEY `kelas_kuliahs_tahun_akademik_semester_index` (`tahun_akademik`,`semester`);

--
-- Indeks untuk tabel `krs`
--
ALTER TABLE `krs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `krs_mahasiswa_periode_unique` (`mahasiswa_id`,`tahun_akademik`,`semester`);

--
-- Indeks untuk tabel `krs_details`
--
ALTER TABLE `krs_details`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `krs_details_krs_id_kelas_kuliah_id_unique` (`krs_id`,`kelas_kuliah_id`),
  ADD KEY `krs_details_kelas_kuliah_id_foreign` (`kelas_kuliah_id`);

--
-- Indeks untuk tabel `mahasiswas`
--
ALTER TABLE `mahasiswas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `mahasiswas_nim_unique` (`nim`),
  ADD UNIQUE KEY `mahasiswas_email_unique` (`email`),
  ADD KEY `mahasiswa_prodi_angkatan_index` (`program_studi_id`,`angkatan`);

--
-- Indeks untuk tabel `mata_kuliahs`
--
ALTER TABLE `mata_kuliahs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `mata_kuliahs_kode_unique` (`kode`);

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
-- Indeks untuk tabel `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_unique` (`name`);

--
-- Indeks untuk tabel `permission_role`
--
ALTER TABLE `permission_role`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `permission_role_role_id_foreign` (`role_id`);

--
-- Indeks untuk tabel `posts`
--
ALTER TABLE `posts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `posts_user_id_foreign` (`user_id`);

--
-- Indeks untuk tabel `program_studis`
--
ALTER TABLE `program_studis`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `program_studis_kode_unique` (`kode`);

--
-- Indeks untuk tabel `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_unique` (`name`);

--
-- Indeks untuk tabel `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD KEY `users_role_index` (`role`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `dosens`
--
ALTER TABLE `dosens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `kelas_kuliahs`
--
ALTER TABLE `kelas_kuliahs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT untuk tabel `krs`
--
ALTER TABLE `krs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `krs_details`
--
ALTER TABLE `krs_details`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `mahasiswas`
--
ALTER TABLE `mahasiswas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=56;

--
-- AUTO_INCREMENT untuk tabel `mata_kuliahs`
--
ALTER TABLE `mata_kuliahs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT untuk tabel `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT untuk tabel `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `posts`
--
ALTER TABLE `posts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `program_studis`
--
ALTER TABLE `program_studis`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `kelas_kuliahs`
--
ALTER TABLE `kelas_kuliahs`
  ADD CONSTRAINT `kelas_kuliahs_dosen_id_foreign` FOREIGN KEY (`dosen_id`) REFERENCES `dosens` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `kelas_kuliahs_mata_kuliah_id_foreign` FOREIGN KEY (`mata_kuliah_id`) REFERENCES `mata_kuliahs` (`id`);

--
-- Ketidakleluasaan untuk tabel `krs`
--
ALTER TABLE `krs`
  ADD CONSTRAINT `krs_mahasiswa_id_foreign` FOREIGN KEY (`mahasiswa_id`) REFERENCES `mahasiswas` (`id`);

--
-- Ketidakleluasaan untuk tabel `krs_details`
--
ALTER TABLE `krs_details`
  ADD CONSTRAINT `krs_details_kelas_kuliah_id_foreign` FOREIGN KEY (`kelas_kuliah_id`) REFERENCES `kelas_kuliahs` (`id`),
  ADD CONSTRAINT `krs_details_krs_id_foreign` FOREIGN KEY (`krs_id`) REFERENCES `krs` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `mahasiswas`
--
ALTER TABLE `mahasiswas`
  ADD CONSTRAINT `mahasiswas_program_studi_id_foreign` FOREIGN KEY (`program_studi_id`) REFERENCES `program_studis` (`id`);

--
-- Ketidakleluasaan untuk tabel `permission_role`
--
ALTER TABLE `permission_role`
  ADD CONSTRAINT `permission_role_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `permission_role_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `posts`
--
ALTER TABLE `posts`
  ADD CONSTRAINT `posts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
