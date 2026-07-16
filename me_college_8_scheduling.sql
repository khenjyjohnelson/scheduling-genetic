-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:8889
-- Generation Time: Jul 12, 2026 at 01:33 PM
-- Server version: 8.0.44
-- PHP Version: 7.4.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `me_college_8_scheduling`
--

-- --------------------------------------------------------

--
-- Table structure for table `e8_semesters`
--

CREATE TABLE `e8_semesters` (
  `id` bigint NOT NULL,
  `name` varchar(255) NOT NULL,
  `year` smallint NOT NULL,
  `term` varchar(32) NOT NULL,
  `starts_on` date DEFAULT NULL,
  `ends_on` date DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '0',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` varchar(255) DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `e8_semesters`
--

INSERT INTO `e8_semesters` (`id`, `name`, `year`, `term`, `starts_on`, `ends_on`, `is_active`, `created_at`, `updated_at`, `updated_by`, `deleted_at`) VALUES
(800003, 'Genap 2025/2026', 2026, 'Genap', '2026-05-11', '2026-09-27', 1, '2026-05-11 20:47:20', '2026-06-22 22:39:26', '1', NULL);

--
-- Triggers `e8_semesters`
--
DELIMITER $$
CREATE TRIGGER `before_update_e8_semesters_history` BEFORE UPDATE ON `e8_semesters` FOR EACH ROW BEGIN
            INSERT INTO e8_semesters_history 
            SET 
                id_history = NULL,
                id = OLD.id, name = OLD.name, year = OLD.year, term = OLD.term, starts_on = OLD.starts_on, ends_on = OLD.ends_on, is_active = OLD.is_active, created_at = OLD.created_at, updated_at = OLD.updated_at, updated_by = OLD.updated_by, deleted_at = OLD.deleted_at;
        END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `e8_semesters_history`
--

CREATE TABLE `e8_semesters_history` (
  `id_history` int UNSIGNED NOT NULL,
  `id` bigint NOT NULL,
  `name` varchar(255) NOT NULL,
  `year` smallint NOT NULL,
  `term` varchar(32) NOT NULL,
  `starts_on` date DEFAULT NULL,
  `ends_on` date DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `updated_by` varchar(255) DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `e8_semesters_history`
--

INSERT INTO `e8_semesters_history` (`id_history`, `id`, `name`, `year`, `term`, `starts_on`, `ends_on`, `is_active`, `created_at`, `updated_at`, `updated_by`, `deleted_at`) VALUES
(1, 1, 'Genap 2025/2026', 2026, 'genap', NULL, NULL, 1, '2026-04-11 13:10:47', '2026-04-11 13:10:47', NULL, NULL),
(2, 1, 'Genap 2025/2026', 2026, 'genap', '2026-04-07', '2026-05-08', 1, '2026-04-11 13:10:47', '2026-04-19 15:07:02', '1', NULL),
(3, 1, 'Genap 2024/2025', 2026, 'genap', '2026-04-07', '2026-05-08', 1, '2026-04-11 13:10:47', '2026-04-22 15:47:24', '1', NULL),
(4, 1, 'Genap 2024/2025', 2026, 'genap', '2026-04-07', '2026-05-08', 0, '2026-04-11 13:10:47', '2026-04-22 15:47:31', '1', NULL),
(5, 1, 'Genap 2024/2025', 2026, 'genap', '2026-04-07', '2026-05-08', 1, '2026-04-11 13:10:47', '2026-04-22 15:47:47', '1', NULL),
(6, 800003, 'Ganjil 2026/2027', 2026, 'ganjil', '2026-04-22', '2026-12-31', 1, '2026-04-22 20:06:09', '2026-04-22 20:06:09', '1', NULL),
(7, 800003, 'Ganjil 2026/2028', 2026, 'ganjil', '2026-04-22', '2026-12-31', 1, '2026-04-22 20:06:09', '2026-04-22 20:06:27', '1', NULL),
(8, 800003, 'Ganjil 2026/2027', 2026, 'ganjil', '2026-04-22', '2026-12-31', 1, '2026-04-22 20:06:09', '2026-04-22 20:23:17', '1', NULL),
(9, 800003, 'Ganjil 2026/2027', 2026, 'ganjil', '2026-04-22', '2026-12-31', 1, '2026-04-22 20:06:09', '2026-04-22 20:55:28', '1', NULL),
(10, 2, 'Genap 2024/2025', 2024, 'Genap', '2025-03-03', '2025-07-31', 0, '2026-05-02 15:42:49', '2026-05-02 15:42:49', NULL, NULL),
(800004, 800003, '', 2026, 'Genap', '2026-05-11', '2026-09-27', 1, '2026-05-11 20:47:20', '2026-05-11 20:47:20', '1', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `e9_lecturers`
--

CREATE TABLE `e9_lecturers` (
  `id` bigint NOT NULL,
  `nidn` varchar(32) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `max_daily_slots` tinyint DEFAULT '8',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` varchar(255) DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `e9_lecturers`
--

INSERT INTO `e9_lecturers` (`id`, `nidn`, `name`, `email`, `max_daily_slots`, `created_at`, `updated_at`, `updated_by`, `deleted_at`) VALUES
(1, '1001001001', 'Raymond Erz Saragih, S.Kom., S.S., M.Kom', 'raymond.saragih@uvers.ac.id', 4, '2026-05-02 15:42:49', '2026-05-02 15:42:49', NULL, NULL),
(2, '1001001002', 'Dr. (C) Muhammad Khaerul Naim Mursalim, S.T., M.T.', 'khaerul.naim@uvers.ac.id', 4, '2026-05-02 15:42:49', '2026-05-02 15:42:49', NULL, NULL),
(3, '1001001003', 'Dr. (C) Ade Kurniawan, S.T., M.Kom., CHFI', 'ade.kurniawan@uvers.ac.id', 5, '2026-05-02 15:42:49', '2026-05-02 15:42:49', NULL, NULL),
(4, '1001001004', 'Dra. Rina Yuliana, M.Kom.', 'rina.yuliana@uvers.ac.id', 5, '2026-05-02 15:42:49', '2026-05-02 15:42:49', NULL, NULL),
(5, '1001001005', 'Hendra Gunawan, S.T., M.T.', 'hendra.g@uvers.ac.id', 4, '2026-05-02 15:42:49', '2026-05-02 15:42:49', NULL, NULL),
(6, '1001001006', 'Prof. Dr. Anton Sujarwo, S.E., M.Si.', 'anton.sujarwo@uvers.ac.id', 4, '2026-05-02 15:42:49', '2026-05-02 15:42:49', NULL, NULL),
(7, '1001001007', 'Andi Wijaya, S.E., M.M.', 'andi.wijaya@uvers.ac.id', 5, '2026-05-02 15:42:49', '2026-05-02 15:42:49', NULL, NULL),
(8, '1001001008', 'Siti Rahayu, S.E., M.Ak.', 'siti.rahayu@uvers.ac.id', 4, '2026-05-02 15:42:49', '2026-05-02 15:42:49', NULL, NULL),
(9, '1001001009', 'Ir. Riza Rahman, S.T., M.T.', 'riza.rahman@uvers.ac.id', 4, '2026-05-02 15:42:49', '2026-05-02 15:42:49', NULL, NULL),
(10, '1001001010', 'Dr. Dewi Kurnia, S.T., M.Sc.', 'dewi.kurnia@uvers.ac.id', 4, '2026-05-02 15:42:49', '2026-05-02 15:42:49', NULL, NULL),
(11, '1001001011', 'Dewi Sartika, S.Sn., M.Sn.', 'dewi.sartika@uvers.ac.id', 3, '2026-05-02 15:42:49', '2026-05-02 15:42:49', NULL, NULL),
(12, '1001001012', 'Liang Wei, M.A.', 'liang.wei@uvers.ac.id', 5, '2026-05-02 15:42:49', '2026-05-02 15:42:49', NULL, NULL),
(13, '1001001013', 'Wang Li, M.Pd.', 'wang.li@uvers.ac.id', 5, '2026-05-02 15:42:49', '2026-05-02 15:42:49', NULL, NULL),
(14, '1001001014', 'Maya Indah, S.H., M.H.', 'maya.indah@uvers.ac.id', 4, '2026-05-02 15:42:49', '2026-05-02 15:42:49', NULL, NULL),
(15, '1001001015', 'Budi Santoso, S.H., M.Hum.', 'budi.santoso.hk@uvers.ac.id', 4, '2026-05-02 15:42:49', '2026-05-02 15:42:49', NULL, NULL),
(9002, 'NEW-1781587370218', 'Dosen UVERS01', 'dosenuvers@uvers.ac.id', 40, '2026-06-16 05:22:50', '2026-06-26 18:40:49', '1', NULL),
(9003, 'NEW-1781587370920', 'Fazlul Rahman', 'fazlulrahman@uvers.ac.id', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(9004, 'NEW-1781587370148', 'Dosen Baru SI01', 'dosenbarusi@uvers.ac.id', 40, '2026-06-16 05:22:50', '2026-06-26 18:39:48', '1', NULL),
(9005, 'NEW-1781587370342', 'Suryo Widiantoro', 'suryowidiantoro@uvers.ac.id', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(9006, 'NEW-1781587370975', 'Marfuah', 'marfuah@uvers.ac.id', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(9007, 'NEW-1781587370131', 'Widya Henisaputri', 'widyahenisaputri@uvers.ac.id', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(9008, 'NEW-1781587370483', 'Dosen Honorer EKom', 'dosenhonorerekom@uvers.ac.id', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(9009, 'NEW-1781587370364', 'Yonky Pernando', 'yonkypernando@uvers.ac.id', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(9010, 'NEW-1781587370983', 'Musliadi KH', 'musliadikh@uvers.ac.id', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(9011, 'NEW-1781587370109', 'Dosen Honorer', 'dosenhonorer@uvers.ac.id', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(9012, 'NEW-1781587370123', 'Masparudin', 'masparudin@uvers.ac.id', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(9013, 'NEW-1781587370489', 'Dosen Baru TPL01', 'dosenbarutpl@uvers.ac.id', 40, '2026-06-16 05:22:50', '2026-06-26 18:41:24', '1', NULL),
(9014, 'NEW-1781587370655', 'Eka Lia Febrianti', 'ekaliafebrianti@uvers.ac.id', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(9015, 'NEW-1781587370441', 'Dr MK Naim Mursalim', 'drmknaimmursalim@uvers.ac.id', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(9016, 'NEW-1781587370529', 'Nurcahaya', 'nurcahaya@uvers.ac.id', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(9017, 'NEW-1781587370136', 'Agus Suwandi', 'agussuwandi@uvers.ac.id', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(9018, 'NEW-1781587370348', 'Ilwan Syafrinal', 'ilwansyafrinal@uvers.ac.id', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(9019, 'NEW-1781587370355', 'Kaharuddin', 'kaharuddin@uvers.ac.id', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(9020, 'NEW-1781587370720', 'Yodi', 'yodi@uvers.ac.id', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(9021, 'NEW-1781587370111', 'Steffi Adam', 'steffiadam@uvers.ac.id', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(9022, 'NEW-1781587370159', 'Raymond Erz Saragih', 'raymonderzsaragih@uvers.ac.id', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(9023, 'NEW-1781587370260', 'Handa', 'handa@uvers.ac.id', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(9024, 'NEW-1781587370656', 'Ihsan Verdian', 'ihsanverdian@uvers.ac.id', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(9025, 'NEW-1781587370967', 'Mega Jaya', 'megajaya@uvers.ac.id', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(9026, 'NEW-1781587370315', 'Steffi Adam-Tommy Th.', 'steffiadam-tommyth.@uvers.ac.id', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(9030, 'NEW-1781587370149', 'Dosen Baru SI02', 'dosenbarusi@uvers.ac.id', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(9038, 'NEW-1781586770489', 'Dosen Baru TPL02', 'dosenbarutpl@uvers.ac.id', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(9039, 'NEW-1781586770488', 'Dosen Baru TPL03', 'dosenbarutpl@uvers.ac.id', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(9040, 'NEW-1781587370278', 'Dosen UVERS02', 'dosenuvers@uvers.ac.id', 40, '2026-06-16 05:22:50', '2026-06-26 18:40:49', '1', NULL),
(9041, 'NEW-1781586770444', 'Dosen Baru TPL04', 'dosenbarutpl@uvers.ac.id', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(9043, 'NEW-1781587370255', 'Dosen UVERS03', 'dosenuvers@uvers.ac.id', 40, '2026-06-16 05:22:50', '2026-06-26 18:40:49', '1', NULL),
(9044, 'NEW-1781587370222', 'Dosen UVERS04', 'dosenuvers@uvers.ac.id', 40, '2026-06-16 05:22:50', '2026-06-26 18:40:49', '1', NULL),
(9045, 'NEW-1781587370000', 'Dosen UVERS05', 'dosenuvers@uvers.ac.id', 40, '2026-06-16 05:22:50', '2026-06-26 18:43:17', '1', NULL),
(9046, 'NEW-1781587370001', 'Dosen UVERS06', 'dosenuvers@uvers.ac.id', 40, '2026-06-16 05:22:50', '2026-06-26 18:43:17', '1', NULL),
(9047, 'NEW-1781587370188', 'Dosen FKOM01', 'dosenhonorer@uvers.ac.id', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(9048, 'NEW-1781587370133', 'Dosen FKOM02', 'dosenhonorer@uvers.ac.id', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(9050, 'NEW-1781587370100', 'Dosen FKOM03', 'dosenhonorer@uvers.ac.id', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(9052, 'NEW-1791587370109', 'Dosen FKOM04', 'dosenhonorer@uvers.ac.id', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL);

--
-- Triggers `e9_lecturers`
--
DELIMITER $$
CREATE TRIGGER `before_update_e9_lecturers_history` BEFORE UPDATE ON `e9_lecturers` FOR EACH ROW BEGIN
            INSERT INTO e9_lecturers_history 
            SET 
                id_history = NULL,
                id = OLD.id, nidn = OLD.nidn, name = OLD.name, email = OLD.email, max_daily_slots = OLD.max_daily_slots, created_at = OLD.created_at, updated_at = OLD.updated_at, updated_by = OLD.updated_by, deleted_at = OLD.deleted_at;
        END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `e9_lecturers_history`
--

CREATE TABLE `e9_lecturers_history` (
  `id_history` int UNSIGNED NOT NULL,
  `id` bigint NOT NULL,
  `nidn` varchar(32) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `max_daily_slots` tinyint DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `updated_by` varchar(255) DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `e9_lecturers_history`
--

INSERT INTO `e9_lecturers_history` (`id_history`, `id`, `nidn`, `name`, `email`, `max_daily_slots`, `created_at`, `updated_at`, `updated_by`, `deleted_at`) VALUES
(1, 400003, '1235566', 'John', 'john@example.com', 3, '2026-04-22 16:06:51', '2026-04-22 16:06:51', '1', NULL),
(2, 400003, '12355', '12355_name', 'john@example.id', 5, '2026-04-22 16:06:51', '2026-04-22 16:07:13', '1', NULL),
(400004, 9002, 'NEW-1781587370218', 'Dosen UVERS', 'dosenuvers@uvers.ac.id', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(400005, 9002, 'NEW-1781587370218', 'Pak Pandita Lias', 'dosenuvers@uvers.ac.id', 40, '2026-06-16 05:22:50', '2026-06-24 21:02:20', '1', NULL),
(400006, 9002, 'NEW-1781587370218', 'Pandita Lyas', 'dosenuvers@uvers.ac.id', 40, '2026-06-16 05:22:50', '2026-06-24 21:02:30', '1', NULL),
(400007, 9004, 'NEW-1781587370148', 'Dosen Baru SI', 'dosenbarusi@uvers.ac.id', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(400008, 9002, 'NEW-1781587370218', 'Dosen Baru', 'dosenuvers@uvers.ac.id', 40, '2026-06-16 05:22:50', '2026-06-25 16:49:05', '1', NULL),
(400009, 9002, 'NEW-1781587370218', 'Dosen UVERS', 'dosenuvers@uvers.ac.id', 40, '2026-06-16 05:22:50', '2026-06-26 18:40:44', '1', NULL),
(400010, 9013, 'NEW-1781587370489', 'Dosen Baru TPL', 'dosenbarutpl@uvers.ac.id', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(400011, 9045, 'NEW-178158737000', 'Dosen UVERS05', 'dosenuvers@uvers.ac.id', 40, '2026-06-16 05:22:50', '2026-06-26 18:40:49', '1', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `e10_rooms`
--

CREATE TABLE `e10_rooms` (
  `id` bigint NOT NULL,
  `code` varchar(32) NOT NULL,
  `name` varchar(255) NOT NULL,
  `building` varchar(255) DEFAULT NULL,
  `capacity` smallint DEFAULT '40',
  `type` varchar(16) DEFAULT 'classroom',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` varchar(255) DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `e10_rooms`
--

INSERT INTO `e10_rooms` (`id`, `code`, `name`, `building`, `capacity`, `type`, `created_at`, `updated_at`, `updated_by`, `deleted_at`) VALUES
(10001, 'R-301', 'Ruangan 301', NULL, 62, 'teori', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL),
(10002, 'R-302', 'Ruangan 302', NULL, 28, 'teori', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL),
(10003, 'R-303', 'Ruangan 303', NULL, 42, 'teori', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL),
(10004, 'R-304', 'Ruangan 304', NULL, 42, 'teori', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL),
(10005, 'R-305', 'Ruangan 305', NULL, 35, 'teori', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL),
(10006, 'R-306', 'Ruangan 306', NULL, 44, 'teori', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL),
(10007, 'R-307', 'Ruangan 307', NULL, 28, 'teori', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL),
(10008, 'R-308', 'Ruangan 308', NULL, 62, 'teori', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL),
(10009, 'R-309', 'Ruangan 309', NULL, 62, 'teori', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL),
(10010, 'R-310', 'Ruangan 310', NULL, 28, 'teori', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL),
(10011, 'R-311', 'Ruangan 311', NULL, 45, 'teori', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL),
(10012, 'R-312', 'Ruangan 312', NULL, 42, 'teori', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL),
(10013, 'R-313', 'Ruangan 313', NULL, 35, 'teori', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL),
(10014, 'R-314', 'Ruangan 314', NULL, 42, 'teori', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL),
(10015, 'R-315', 'Ruangan 315', NULL, 28, 'teori', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL),
(10016, 'R-316', 'Ruangan 316', NULL, 62, 'teori', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL),
(10017, 'R-402', 'Ruangan 402', NULL, 62, 'teori', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL),
(10018, 'R-403', 'Ruangan 403', NULL, 28, 'teori', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL),
(10019, 'R-404', 'Ruangan 404', NULL, 45, 'teori', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL),
(10020, 'R-405', 'Ruangan 405', NULL, 42, 'teori', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL),
(10021, 'R-406', 'Ruangan 406', NULL, 35, 'teori', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL),
(10022, 'R-407', 'Ruangan 407', NULL, 45, 'teori', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL),
(10023, 'R-408', 'Ruangan 408', NULL, 42, 'teori', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL),
(10024, 'R-409', 'Ruangan 409', NULL, 41, 'teori', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL),
(10025, 'R-410', 'Ruangan 410', NULL, 41, 'teori', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL),
(10026, 'R-411', 'Ruangan 411', NULL, 44, 'teori', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL),
(10027, 'R-412', 'Ruangan 412', NULL, 42, 'teori', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL),
(10028, 'R-413', 'Ruangan 413', NULL, 42, 'teori', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL),
(10029, 'R-414', 'Ruangan 414', NULL, 42, 'teori', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL),
(10030, 'R-415', 'Ruangan 415', NULL, 28, 'teori', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL),
(10031, 'R-416', 'Ruangan 416', NULL, 45, 'teori', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL),
(10032, 'R-417', 'Ruangan 417', NULL, 41, 'teori', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL),
(10033, 'R-503', 'Ruangan 503', NULL, 40, 'teori', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL),
(10034, 'R-504', 'Ruangan 504', NULL, 40, 'teori', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL),
(10035, 'R-505', 'Ruangan 505', NULL, 40, 'teori', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL),
(10036, 'R-506', 'Ruangan 506', NULL, 40, 'teori', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL),
(10037, 'R-507', 'Ruangan 507', NULL, 42, 'teori', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL),
(10038, 'R-508', 'Ruangan 508', NULL, 28, 'teori', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL),
(10039, 'R-509', 'Ruangan 509', NULL, 42, 'teori', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL),
(10040, 'R-510', 'Ruangan 510', NULL, 40, 'teori', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL),
(10041, 'R-601', 'Ruangan 601', NULL, 40, 'lab', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL),
(10042, 'R-602', 'Ruangan 602', NULL, 0, 'teori', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL),
(10043, 'R-605', 'Ruangan 605', NULL, 56, 'teori', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL),
(10044, 'R-606', 'R-606 (Computer Lab)', NULL, 40, 'lab', '2026-06-15 14:34:09', '2026-07-02 17:32:15', NULL, NULL),
(10045, 'R-300AB', 'Ruangan 300AB', NULL, 115, 'teori', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL),
(10046, 'R-400AB', 'Ruangan 400AB', NULL, 115, 'teori', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL),
(10047, 'R-401A', 'Ruangan 401A', NULL, 82, 'teori', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL),
(10048, 'R-401B', 'Ruangan 401B', NULL, 82, 'teori', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL),
(10049, 'R-502AB', 'Ruangan 502AB', NULL, 186, 'teori', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL);

--
-- Triggers `e10_rooms`
--
DELIMITER $$
CREATE TRIGGER `before_update_e10_rooms_history` BEFORE UPDATE ON `e10_rooms` FOR EACH ROW BEGIN
            INSERT INTO e10_rooms_history 
            SET 
                id_history = NULL,
                id = OLD.id, code = OLD.code, name = OLD.name, building = OLD.building, capacity = OLD.capacity, type = OLD.type, created_at = OLD.created_at, updated_at = OLD.updated_at, updated_by = OLD.updated_by, deleted_at = OLD.deleted_at;
        END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `e10_rooms_history`
--

CREATE TABLE `e10_rooms_history` (
  `id_history` int UNSIGNED NOT NULL,
  `id` bigint NOT NULL,
  `code` varchar(32) NOT NULL,
  `name` varchar(255) NOT NULL,
  `building` varchar(255) DEFAULT NULL,
  `capacity` smallint DEFAULT NULL,
  `type` varchar(16) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `updated_by` varchar(255) DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `e10_rooms_history`
--

INSERT INTO `e10_rooms_history` (`id_history`, `id`, `code`, `name`, `building`, `capacity`, `type`, `created_at`, `updated_at`, `updated_by`, `deleted_at`) VALUES
(1, 400003, 'L315', 'Test', 'Testku', 3, 'classroom', '2026-04-22 18:55:27', '2026-04-22 18:55:27', '1', NULL),
(2, 400009, 'L315', 'Ruangan Semhas', 'Gedung Rektorat', 30, 'classroom', '2026-04-22 20:09:15', '2026-04-22 20:09:15', '1', NULL),
(400010, 10044, 'R-606', 'Ruangan 606', NULL, 35, 'lab', '2026-06-15 14:34:09', '2026-06-15 14:34:09', NULL, NULL),
(400011, 10044, 'R-606', 'R-606 (Computer Lab)', NULL, 35, 'lab', '2026-06-15 14:34:09', '2026-07-02 17:26:44', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `e11_courses`
--

CREATE TABLE `e11_courses` (
  `id` bigint NOT NULL,
  `code` varchar(32) NOT NULL,
  `name` varchar(255) NOT NULL,
  `prodi` varchar(100) DEFAULT NULL,
  `fakultas` varchar(100) DEFAULT NULL,
  `sks` tinyint DEFAULT '2',
  `requires_lab` tinyint(1) DEFAULT '0',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` varchar(255) DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `e11_courses`
--

INSERT INTO `e11_courses` (`id`, `code`, `name`, `prodi`, `fakultas`, `sks`, `requires_lab`, `created_at`, `updated_at`, `updated_by`, `deleted_at`) VALUES
(2, 'TPL102', 'Algoritma dan Pemrograman', 'P01', 'F1', 4, 1, '2026-05-02 15:42:49', '2026-05-02 15:42:49', NULL, NULL),
(3, 'TPL201', 'Pemrograman Berorientasi Objek', 'P01', 'F1', 4, 1, '2026-05-02 15:42:49', '2026-05-02 15:42:49', NULL, NULL),
(8, 'TIF101', 'Pengantar Teknologi Informasi', 'P02', 'F1', 2, 0, '2026-05-02 15:42:49', '2026-05-02 15:42:49', NULL, NULL),
(14, 'TIF203', 'Sistem Basis Data', 'P02', 'F1', 4, 1, '2026-05-02 15:42:49', '2026-05-02 15:42:49', NULL, NULL),
(17, 'TIF303', 'Pengembangan Aplikasi Web', 'P02', 'F1', 4, 1, '2026-05-02 15:42:49', '2026-05-02 15:42:49', NULL, NULL),
(43, 'TI101', 'Pengantar Teknik Industri', 'P06', 'F3', 2, 0, '2026-05-02 15:42:49', '2026-05-02 15:42:49', NULL, NULL),
(50, 'ST201', 'Sejarah Seni Tari', 'P08', 'F4', 2, 0, '2026-05-02 15:42:49', '2026-05-02 15:42:49', NULL, NULL),
(53, 'PBM101', 'Mandarin Dasar I', 'P10', 'F5', 4, 0, '2026-05-02 15:42:49', '2026-05-02 15:42:49', NULL, NULL),
(11002, 'UV105', 'Kebudayaan dan Peradaban 1', '15001', '14001', 2, 0, '2026-06-16 03:16:56', '2026-06-16 03:16:56', '1', NULL),
(11003, 'UV106', 'Bahasa Inggris 1', '15001', '14001', 2, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11004, 'IS1104', 'Pengantar Pemrograman', '15001', '14001', 4, 1, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11005, 'IS1101', 'Konsep Sistem Informasi', '15001', '14001', 4, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11006, 'IS1110', 'Konsep Berpikir Kritis', '15001', '14001', 2, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11007, 'IS1118', 'Konsep Basis Data', '15001', '14001', 4, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11008, 'IS1119', 'Etika dan Komunikasi Profesional', '15001', '14001', 2, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11009, 'IF1101', 'Pengantar Teknik Informatika', '15001', '14001', 2, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11010, 'IF1110', 'Sistem Basis Data', '15001', '14001', 4, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11011, 'IF1111', 'Etika Komunikasi', '15001', '14001', 2, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11012, 'IF1112', 'Matematika Diskrit', '15001', '14001', 4, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11013, 'IF1113', 'Algoritma dan Pemrograman', '15001', '14001', 4, 1, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11014, 'SE1101', 'Dasar Pengembangan PL', '15001', '14001', 2, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11015, 'SE1111', 'Basis Data', '15001', '14001', 4, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11016, 'SE1112', 'Etika dan Literasi Komunikasi', '15001', '14001', 2, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11017, 'SE1114', 'Matematika Struktur Diskrit', '15001', '14001', 4, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11018, 'SE1115', 'Algoritma dan Pemrograman Dasar', '15001', '14001', 4, 1, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11019, 'UV205', 'Kebudayaan dan Peradaban 3', '15001', '14001', 2, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11020, 'UV5101', 'Literasi Teknologi dan PAI', '15001', '14001', 2, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11021, 'IS1106', 'Aplikasi Bisnis Berbasis Web', '15001', '14001', 4, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11022, 'IS1103', 'Analisis dan Perancangan SI', '15001', '14001', 4, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11023, 'IS1112', 'Kecerdasan Buatan untuk Bisnis', '15001', '14001', 2, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11024, 'IS1113', 'Tata Kelola dan Infrastruktur TI', '15001', '14001', 4, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11025, 'IS1125', 'Manajemen Proyek Sistem Informasi', '15001', '14001', 2, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11026, 'IF1109', 'Desain Interaksi Digital', '15001', '14001', 2, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11027, 'IF1104', 'Analisis Perancangan PL', '15001', '14001', 4, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11028, 'IF0109', 'Kecerdasan Buatan', '15001', '14001', 2, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11029, 'IF1118', 'Pemrograman Berbasis Web', '15001', '14001', 4, 1, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11030, 'IF0120', 'Dasar Multimedia', '15001', '14001', 2, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11031, 'IF1103', 'Keamanan Data dan Jaringan', '15001', '14001', 4, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11032, 'SE1103', 'Desain UI/UX', '15001', '14001', 4, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11033, 'SE1104', 'Desain Grafik 2 Dimensi', '15001', '14001', 4, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11034, 'SE1106', 'Penjaminan Mutu PL', '15001', '14001', 2, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11035, 'SE1120', 'Pemrograman Web', '15001', '14001', 4, 1, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11036, 'SE1105', 'Pemodelan Perangkat Lunak', '15001', '14001', 2, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11037, 'UV104', 'Pancasila', '15001', '14001', 2, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11038, 'IS1109', 'Keamanan Sistem Informasi', '15001', '14001', 2, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11039, 'IS1114', 'Audit Sistem Informasi', '15001', '14001', 4, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11040, 'IS1121', 'Kewirausahaan Berbasis TI', '15001', '14001', 2, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11041, 'IS0103', 'Sains Data', '15001', '14001', 4, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11042, 'IF1105', 'Modeling dan Simulasi 3D', '15001', '14001', 4, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11043, 'IF0112', 'Pembelajaran Mendalam', '15001', '14001', 4, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11044, 'IF0113', 'Pengolahan Citra', '15001', '14001', 4, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11045, 'IF1121', 'Startup dan Inovasi Digital', '15001', '14001', 2, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11046, 'IF0123', 'Fotografi', '15001', '14001', 4, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11047, 'IF0124', 'Animasi', '15001', '14001', 4, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11048, 'IF0125', 'Desain Grafik', '15001', '14001', 4, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11050, 'SE1110', 'Data Mining', '15001', '14001', 4, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11051, 'SE0111', 'Pemrograman Front End', '15001', '14001', 4, 1, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11052, 'SE0113', 'Pemrograman Framework MVC', '15001', '14001', 4, 1, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11053, 'SE0114', 'Aplikasi Pendukung Keputusan', '15001', '14001', 4, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11054, 'IS1116', 'Tata Tulis Akademik', '15001', '14001', 4, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11055, 'IS0110', 'Transformasi Digital', '15001', '14001', 2, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11056, 'IS0120', 'Komputasi Awan', '15001', '14001', 4, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11057, 'IS0117', 'Manajemen Konten Digital', '15001', '14001', 4, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11058, 'IF1106', 'Metodologi Riset Informatika', '15001', '14001', 4, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11059, 'IF1107', 'Sistem Terdistribusi', '15001', '14001', 4, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11060, 'IF0119', 'Kecerdasan Buatan Lanjut', '15001', '14001', 4, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11061, 'IF0129', 'Desain Komunikasi Visual', '15001', '14001', 4, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11062, 'IF0130', 'Realitas Maya VR/AR', '15001', '14001', 4, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11063, 'SE1123', 'Tata Tulis dan Komunikasi Ilmiah', '15001', '14001', 4, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11064, 'SE1124', 'Manajemen Konfigurasi PL', '15001', '14001', 2, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11065, 'SE0125', 'Sistem Berbasis Jaringan', '15001', '14001', 4, 0, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11066, 'SE0126', 'Pemrograman Python Lanjut', '15001', '14001', 4, 0, '2026-06-16 05:22:50', '2026-07-02 17:44:45', '1', NULL);

--
-- Triggers `e11_courses`
--
DELIMITER $$
CREATE TRIGGER `before_update_e11_courses_history` BEFORE UPDATE ON `e11_courses` FOR EACH ROW BEGIN
            INSERT INTO e11_courses_history 
            SET 
                id_history = NULL,
                id = OLD.id, code = OLD.code, name = OLD.name, prodi = OLD.prodi, fakultas = OLD.fakultas, sks = OLD.sks, requires_lab = OLD.requires_lab, created_at = OLD.created_at, updated_at = OLD.updated_at, updated_by = OLD.updated_by, deleted_at = OLD.deleted_at;
        END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `e11_courses_history`
--

CREATE TABLE `e11_courses_history` (
  `id_history` int UNSIGNED NOT NULL,
  `id` bigint NOT NULL,
  `code` varchar(32) NOT NULL,
  `name` varchar(255) NOT NULL,
  `sks` tinyint DEFAULT NULL,
  `requires_lab` tinyint(1) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `updated_by` varchar(255) DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `prodi` varchar(100) DEFAULT NULL,
  `fakultas` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `e11_courses_history`
--

INSERT INTO `e11_courses_history` (`id_history`, `id`, `code`, `name`, `sks`, `requires_lab`, `created_at`, `updated_at`, `updated_by`, `deleted_at`, `prodi`, `fakultas`) VALUES
(1, 11066, 'SE0126', 'Pemrograman Python Lanjut', 4, 1, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL, '15001', '14001');

-- --------------------------------------------------------

--
-- Table structure for table `e12_course_offerings`
--

CREATE TABLE `e12_course_offerings` (
  `id` bigint NOT NULL,
  `id_semester` bigint NOT NULL,
  `id_course` bigint NOT NULL,
  `id_lecturer` bigint NOT NULL,
  `section` varchar(50) DEFAULT NULL,
  `enrolled_students` smallint DEFAULT '30',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` varchar(255) DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `e12_course_offerings`
--

INSERT INTO `e12_course_offerings` (`id`, `id_semester`, `id_course`, `id_lecturer`, `section`, `enrolled_students`, `created_at`, `updated_at`, `updated_by`, `deleted_at`) VALUES
(12002, 800003, 11002, 9002, '1SI', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12003, 800003, 11002, 9002, '1TIF', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12004, 800003, 11002, 9002, '1TPL', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12005, 800003, 11003, 9040, '1SI', 40, '2026-06-16 05:22:50', '2026-06-26 19:38:13', '1', NULL),
(12006, 800003, 11003, 9040, '1TIF', 40, '2026-06-16 05:22:50', '2026-06-26 19:38:13', '1', NULL),
(12007, 800003, 11003, 9040, '1TPL', 40, '2026-06-16 05:22:50', '2026-06-26 19:38:13', '1', NULL),
(12008, 800003, 11004, 9003, '1SI.1', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12009, 800003, 11004, 9003, '1SI.2', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12010, 800003, 11005, 9004, '1SI.1', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12011, 800003, 11005, 9004, '1SI.2', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12012, 800003, 11006, 9005, '1SI.1', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12013, 800003, 11006, 9005, '1SI.2', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12014, 800003, 11007, 9006, '1SI.1', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12015, 800003, 11007, 9006, '1SI.2', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12016, 800003, 11008, 9007, '1SI.1', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12017, 800003, 11008, 9008, '1SI.2', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12018, 800003, 11009, 9009, '1TIF', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12019, 800003, 11010, 9010, '1TIF.1', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12020, 800003, 11010, 9010, '1TIF.2', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12021, 800003, 11011, 9007, '1TIF.1', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12022, 800003, 11011, 9008, '1TIF.2', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12023, 800003, 11012, 9011, '1TIF.1', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12024, 800003, 11012, 9011, '1TIF.2', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12025, 800003, 11013, 9012, '1TIF.1', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12026, 800003, 11013, 9013, '1TIF.2', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12027, 800003, 11014, 9014, '1TPL', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12028, 800003, 11015, 9038, '1TPL', 40, '2026-06-16 05:22:50', '2026-06-26 19:38:13', '1', NULL),
(12029, 800003, 11016, 9007, '1TPL', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12030, 800003, 11016, 9007, '5TIF', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12031, 800003, 11017, 9011, '1TPL', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12032, 800003, 11018, 9012, '1TPL', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12033, 800003, 11019, 9043, '3SI', 40, '2026-06-16 05:22:50', '2026-06-26 19:38:13', '1', NULL),
(12034, 800003, 11019, 9043, '3TIF', 40, '2026-06-16 05:22:50', '2026-06-26 19:38:13', '1', NULL),
(12035, 800003, 11019, 9043, '3TPL', 40, '2026-06-16 05:22:50', '2026-06-26 19:38:13', '1', NULL),
(12036, 800003, 11020, 9044, '3SI', 40, '2026-06-16 05:22:50', '2026-06-26 19:38:13', '1', NULL),
(12037, 800003, 11020, 9044, '3TIF', 40, '2026-06-16 05:22:50', '2026-06-26 19:38:13', '1', NULL),
(12038, 800003, 11020, 9044, '3TPL', 40, '2026-06-16 05:22:50', '2026-06-26 19:38:13', '1', NULL),
(12039, 800003, 11021, 9003, '3SI', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12040, 800003, 11022, 9006, '3SI', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12041, 800003, 11023, 9015, '3SI', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12042, 800003, 11024, 9005, '3SI', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12043, 800003, 11025, 9016, '3SI', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12044, 800003, 11026, 9017, '3TIF', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12045, 800003, 11027, 9017, '3TIF', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12046, 800003, 11028, 9009, '3TIF-IE', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12047, 800003, 11028, 9009, '5TIF-IE', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12048, 800003, 11028, 9009, '7TIF-IE', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12049, 800003, 11029, 9018, '3TIF', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12050, 800003, 11030, 9017, '3TIF-ME', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12051, 800003, 11031, 9010, '3TIF', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12052, 800003, 11032, 9019, '3TPL', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12053, 800003, 11033, 9019, '3TPL', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12054, 800003, 11034, 9039, '3TPL', 40, '2026-06-16 05:22:50', '2026-06-26 19:38:13', '1', NULL),
(12055, 800003, 11035, 9018, '3TPL', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12056, 800003, 11036, 9019, '3TPL', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12057, 800003, 11037, 9045, '5SI', 40, '2026-06-16 05:22:50', '2026-06-26 19:38:13', '1', NULL),
(12058, 800003, 11037, 9045, '5TIF', 40, '2026-06-16 05:22:50', '2026-06-26 19:38:13', '1', NULL),
(12059, 800003, 11037, 9045, '5TPL', 40, '2026-06-16 05:22:50', '2026-06-26 19:38:13', '1', NULL),
(12060, 800003, 11038, 9020, '5SI', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12061, 800003, 11039, 9021, '5SI', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12062, 800003, 11040, 9021, '5SI', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12063, 800003, 11040, 9021, '5TPL', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12064, 800003, 11024, 9005, '5SI', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12065, 800003, 11041, 9022, '5SI', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12066, 800003, 11042, 9023, '5TIF', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12067, 800003, 11043, 9015, '5TIF-IE', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12068, 800003, 11044, 9022, '5TIF-IE', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12069, 800003, 11045, 9015, '5TIF', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12070, 800003, 11046, 9024, '5TIF-ME', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12071, 800003, 11047, 9024, '5TIF-ME', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12072, 800003, 11048, 9023, '5TIF-ME', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12073, 800003, 11050, 9012, '5TPL', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12074, 800003, 11051, 9025, '5TPL', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12075, 800003, 11052, 9018, '5TPL', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12076, 800003, 11053, 9025, '5TPL', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12077, 800003, 11020, 9046, '7SI', 40, '2026-06-16 05:22:50', '2026-06-26 19:38:13', '1', NULL),
(12078, 800003, 11020, 9046, '7TIF', 40, '2026-06-16 05:22:50', '2026-06-26 19:38:13', '1', NULL),
(12079, 800003, 11020, 9046, '7TPL', 40, '2026-06-16 05:22:50', '2026-06-26 19:38:13', '1', NULL),
(12080, 800003, 11054, 9021, '7SI', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12081, 800003, 11055, 9016, '7SI-IB', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12082, 800003, 11055, 9016, '7SI-BD', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12083, 800003, 11056, 9030, '7SI-IB', 40, '2026-06-16 05:22:50', '2026-06-26 19:38:13', '1', NULL),
(12084, 800003, 11057, 9026, '7SI-BD', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12085, 800003, 11058, 9009, '7TIF', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12086, 800003, 11059, 9017, '7TIF', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12087, 800003, 11060, 9022, '7TIF-IE', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12088, 800003, 11061, 9024, '7TIF-ME', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12089, 800003, 11062, 9023, '7TIF-ME', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12090, 800003, 11063, 9014, '7TPL', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12091, 800003, 11064, 9041, '7TPL', 40, '2026-06-16 05:22:50', '2026-06-26 19:38:13', '1', NULL),
(12092, 800003, 11065, 9014, '7TPL', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12093, 800003, 11066, 9015, '7TPL', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL);

--
-- Triggers `e12_course_offerings`
--
DELIMITER $$
CREATE TRIGGER `before_update_e12_course_offerings_history` BEFORE UPDATE ON `e12_course_offerings` FOR EACH ROW BEGIN
            INSERT INTO e12_course_offerings_history 
            SET 
                id_history = NULL,
                id = OLD.id, id_semester = OLD.id_semester, id_course = OLD.id_course, id_lecturer = OLD.id_lecturer, section = OLD.section, enrolled_students = OLD.enrolled_students, created_at = OLD.created_at, updated_at = OLD.updated_at, updated_by = OLD.updated_by, deleted_at = OLD.deleted_at;
        END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `e12_course_offerings_history`
--

CREATE TABLE `e12_course_offerings_history` (
  `id_history` int UNSIGNED NOT NULL,
  `id` bigint NOT NULL,
  `id_semester` bigint NOT NULL,
  `id_course` bigint NOT NULL,
  `id_lecturer` bigint NOT NULL,
  `section` varchar(50) DEFAULT NULL,
  `enrolled_students` smallint DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `updated_by` varchar(255) DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `e12_course_offerings_history`
--

INSERT INTO `e12_course_offerings_history` (`id_history`, `id`, `id_semester`, `id_course`, `id_lecturer`, `section`, `enrolled_students`, `created_at`, `updated_at`, `updated_by`, `deleted_at`) VALUES
(1, 12005, 800003, 11003, 9002, '1SI', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(2, 12006, 800003, 11003, 9002, '1TIF', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(3, 12007, 800003, 11003, 9002, '1TPL', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(4, 12028, 800003, 11015, 9013, '1TPL', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(5, 12033, 800003, 11019, 9002, '3SI', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(6, 12034, 800003, 11019, 9002, '3TIF', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(7, 12035, 800003, 11019, 9002, '3TPL', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(8, 12036, 800003, 11020, 9002, '3SI', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(9, 12037, 800003, 11020, 9002, '3TIF', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(10, 12038, 800003, 11020, 9002, '3TPL', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(11, 12054, 800003, 11034, 9013, '3TPL', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(12, 12057, 800003, 11037, 9002, '5SI', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(13, 12058, 800003, 11037, 9002, '5TIF', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(14, 12059, 800003, 11037, 9002, '5TPL', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(15, 12077, 800003, 11020, 9002, '7SI', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(16, 12078, 800003, 11020, 9002, '7TIF', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(17, 12079, 800003, 11020, 9002, '7TPL', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(18, 12083, 800003, 11056, 9004, '7SI-IB', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL),
(19, 12091, 800003, 11064, 9013, '7TPL', 40, '2026-06-16 05:22:50', '2026-06-16 05:22:50', '1', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `e13_scheduled_classes`
--

CREATE TABLE `e13_scheduled_classes` (
  `id` bigint NOT NULL,
  `id_semester` bigint NOT NULL,
  `id_course_offering` bigint NOT NULL,
  `id_room` bigint NOT NULL,
  `id_lecturer` bigint NOT NULL,
  `day_of_week` tinyint NOT NULL,
  `start_slot` tinyint NOT NULL,
  `is_locked` tinyint(1) DEFAULT '0',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` varchar(255) DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `e13_scheduled_classes`
--

INSERT INTO `e13_scheduled_classes` (`id`, `id_semester`, `id_course_offering`, `id_room`, `id_lecturer`, `day_of_week`, `start_slot`, `is_locked`, `created_at`, `updated_at`, `updated_by`, `deleted_at`) VALUES
(1655, 800003, 12002, 10025, 9002, 2, 1, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1656, 800003, 12003, 10048, 9002, 4, 1, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1657, 800003, 12004, 10037, 9002, 5, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1658, 800003, 12005, 10037, 9040, 3, 1, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1659, 800003, 12006, 10034, 9040, 1, 1, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1660, 800003, 12007, 10029, 9040, 1, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1661, 800003, 12008, 10044, 9003, 5, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1662, 800003, 12009, 10044, 9003, 1, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1663, 800003, 12010, 10047, 9004, 4, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1664, 800003, 12011, 10009, 9004, 3, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1665, 800003, 12012, 10047, 9005, 2, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1666, 800003, 12013, 10031, 9005, 4, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1667, 800003, 12014, 10003, 9006, 1, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1668, 800003, 12015, 10024, 9006, 2, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1669, 800003, 12016, 10014, 9007, 3, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1670, 800003, 12017, 10023, 9008, 5, 1, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1671, 800003, 12018, 10019, 9009, 1, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1672, 800003, 12019, 10006, 9010, 3, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1673, 800003, 12020, 10006, 9010, 5, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1674, 800003, 12021, 10017, 9007, 5, 1, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1675, 800003, 12022, 10045, 9008, 4, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1676, 800003, 12023, 10003, 9011, 2, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1677, 800003, 12024, 10046, 9011, 3, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1678, 800003, 12025, 10044, 9012, 4, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1679, 800003, 12026, 10041, 9013, 2, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1680, 800003, 12027, 10048, 9014, 3, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1681, 800003, 12029, 10031, 9007, 1, 1, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1682, 800003, 12030, 10001, 9007, 1, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1683, 800003, 12031, 10022, 9011, 4, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1684, 800003, 12032, 10044, 9012, 2, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1685, 800003, 12033, 10040, 9043, 2, 1, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1686, 800003, 12034, 10032, 9043, 2, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1687, 800003, 12035, 10043, 9043, 1, 1, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1688, 800003, 12036, 10033, 9044, 5, 1, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1689, 800003, 12037, 10011, 9044, 4, 1, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1690, 800003, 12038, 10035, 9044, 2, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1691, 800003, 12039, 10003, 9003, 3, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1692, 800003, 12040, 10001, 9006, 4, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1693, 800003, 12041, 10045, 9015, 2, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1694, 800003, 12042, 10014, 9005, 1, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1695, 800003, 12043, 10048, 9016, 5, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1696, 800003, 12044, 10009, 9017, 2, 1, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1697, 800003, 12045, 10004, 9017, 5, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1698, 800003, 12046, 10039, 9009, 4, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1699, 800003, 12047, 10039, 9009, 5, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1700, 800003, 12048, 10029, 9009, 3, 1, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1701, 800003, 12049, 10041, 9018, 1, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1702, 800003, 12050, 10037, 9017, 4, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1703, 800003, 12052, 10011, 9019, 5, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1704, 800003, 12053, 10020, 9019, 4, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1705, 800003, 12054, 10046, 9039, 1, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1706, 800003, 12055, 10044, 9018, 3, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1707, 800003, 12056, 10049, 9019, 2, 1, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1708, 800003, 12057, 10026, 9045, 3, 1, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1709, 800003, 12058, 10011, 9045, 1, 1, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1710, 800003, 12059, 10020, 9045, 2, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1711, 800003, 12060, 10017, 9020, 1, 1, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1712, 800003, 12061, 10009, 9021, 4, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1713, 800003, 12062, 10006, 9021, 1, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1714, 800003, 12063, 10031, 9021, 2, 1, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1715, 800003, 12064, 10022, 9005, 5, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1716, 800003, 12065, 10008, 9022, 2, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1717, 800003, 12066, 10027, 9023, 3, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1718, 800003, 12068, 10012, 9022, 4, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1719, 800003, 12069, 10026, 9015, 4, 1, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1720, 800003, 12070, 10028, 9024, 2, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1721, 800003, 12071, 10033, 9024, 4, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1722, 800003, 12072, 10009, 9023, 5, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1723, 800003, 12073, 10033, 9012, 1, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1724, 800003, 12074, 10041, 9025, 3, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1725, 800003, 12075, 10041, 9018, 4, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1726, 800003, 12076, 10025, 9025, 5, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1727, 800003, 12077, 10032, 9046, 5, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1728, 800003, 12078, 10020, 9046, 3, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1729, 800003, 12079, 10017, 9046, 4, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1730, 800003, 12080, 10032, 9021, 3, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1731, 800003, 12081, 10021, 9016, 5, 1, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1732, 800003, 12082, 10033, 9016, 2, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1733, 800003, 12083, 10027, 9030, 4, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1734, 800003, 12084, 10036, 9026, 1, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1735, 800003, 12085, 10012, 9009, 2, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1736, 800003, 12087, 10049, 9022, 1, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1737, 800003, 12088, 10045, 9024, 5, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1738, 800003, 12089, 10025, 9023, 1, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1739, 800003, 12090, 10024, 9014, 5, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1740, 800003, 12091, 10040, 9041, 4, 1, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1741, 800003, 12092, 10001, 9014, 2, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL),
(1742, 800003, 12093, 10036, 9015, 3, 0, 0, '2026-07-12 21:24:47', '2026-07-12 21:24:47', NULL, NULL);

--
-- Triggers `e13_scheduled_classes`
--
DELIMITER $$
CREATE TRIGGER `before_update_e13_scheduled_classes_history` BEFORE UPDATE ON `e13_scheduled_classes` FOR EACH ROW BEGIN
            INSERT INTO e13_scheduled_classes_history 
            SET 
                id_history = NULL,
                id = OLD.id, id_semester = OLD.id_semester, id_course_offering = OLD.id_course_offering, id_room = OLD.id_room, id_lecturer = OLD.id_lecturer, day_of_week = OLD.day_of_week, start_slot = OLD.start_slot, is_locked = OLD.is_locked, created_at = OLD.created_at, updated_at = OLD.updated_at, updated_by = OLD.updated_by, deleted_at = OLD.deleted_at;
        END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `e13_scheduled_classes_history`
--

CREATE TABLE `e13_scheduled_classes_history` (
  `id_history` int UNSIGNED NOT NULL,
  `id` bigint NOT NULL,
  `id_semester` bigint NOT NULL,
  `id_course_offering` bigint NOT NULL,
  `id_room` bigint NOT NULL,
  `day_of_week` tinyint NOT NULL,
  `start_slot` tinyint NOT NULL,
  `is_locked` tinyint(1) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `updated_by` varchar(255) DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `id_lecturer` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `e13_scheduled_classes_history`
--

INSERT INTO `e13_scheduled_classes_history` (`id_history`, `id`, `id_semester`, `id_course_offering`, `id_room`, `day_of_week`, `start_slot`, `is_locked`, `created_at`, `updated_at`, `updated_by`, `deleted_at`, `id_lecturer`) VALUES
(1, 798, 800003, 12002, 10017, 2, 1, 0, '2026-06-26 21:09:41', '2026-06-26 21:09:41', NULL, NULL, 9002),
(2, 799, 800003, 12003, 10029, 1, 1, 0, '2026-06-26 21:09:41', '2026-06-26 21:09:41', NULL, NULL, 9002),
(3, 800, 800003, 12004, 10020, 3, 1, 0, '2026-06-26 21:09:41', '2026-06-26 21:09:41', NULL, NULL, 9002),
(4, 801, 800003, 12005, 10004, 1, 1, 0, '2026-06-26 21:09:41', '2026-06-26 21:09:41', NULL, NULL, 9040),
(5, 802, 800003, 12006, 10031, 3, 1, 0, '2026-06-26 21:09:41', '2026-06-26 21:09:41', NULL, NULL, 9040),
(6, 808, 800003, 12012, 10019, 4, 2, 0, '2026-06-26 21:09:41', '2026-06-26 21:09:41', NULL, NULL, 9005),
(7, 812, 800003, 12016, 10006, 5, 1, 0, '2026-06-26 21:09:41', '2026-06-26 21:09:41', NULL, NULL, 9007),
(8, 813, 800003, 12017, 10003, 1, 2, 0, '2026-06-26 21:09:41', '2026-06-26 21:09:41', NULL, NULL, 9008),
(9, 817, 800003, 12021, 10035, 1, 2, 0, '2026-06-26 21:09:41', '2026-06-26 21:09:41', NULL, NULL, 9007),
(10, 818, 800003, 12022, 10031, 4, 1, 0, '2026-06-26 21:09:41', '2026-06-26 21:09:41', NULL, NULL, 9008),
(11, 824, 800003, 12029, 10022, 2, 2, 0, '2026-06-26 21:09:41', '2026-06-26 21:09:41', NULL, NULL, 9007),
(12, 825, 800003, 12030, 10028, 3, 2, 0, '2026-06-26 21:09:41', '2026-06-26 21:09:41', NULL, NULL, 9007),
(13, 828, 800003, 12034, 10049, 5, 1, 0, '2026-06-26 21:09:41', '2026-06-26 21:09:41', NULL, NULL, 9043),
(14, 829, 800003, 12035, 10020, 4, 2, 0, '2026-06-26 21:09:41', '2026-06-26 21:09:41', NULL, NULL, 9043),
(15, 830, 800003, 12036, 10022, 4, 2, 0, '2026-06-26 21:09:41', '2026-06-26 21:09:41', NULL, NULL, 9044),
(16, 831, 800003, 12037, 10049, 3, 2, 0, '2026-06-26 21:09:41', '2026-06-26 21:09:41', NULL, NULL, 9044),
(17, 832, 800003, 12038, 10048, 5, 2, 0, '2026-06-26 21:09:41', '2026-06-26 21:09:41', NULL, NULL, 9044),
(18, 837, 800003, 12043, 10047, 3, 2, 0, '2026-06-26 21:09:41', '2026-06-26 21:09:41', NULL, NULL, 9016),
(19, 841, 800003, 12047, 10037, 3, 1, 0, '2026-06-26 21:09:41', '2026-06-26 21:09:41', NULL, NULL, 9009),
(20, 843, 800003, 12050, 10033, 4, 1, 0, '2026-06-26 21:09:41', '2026-06-26 21:09:41', NULL, NULL, 9017),
(21, 854, 800003, 12062, 10004, 3, 2, 0, '2026-06-26 21:09:41', '2026-06-26 21:09:41', NULL, NULL, 9021),
(22, 855, 800003, 12063, 10001, 5, 1, 0, '2026-06-26 21:09:41', '2026-06-26 21:09:41', NULL, NULL, 9021),
(23, 861, 800003, 12069, 10047, 4, 1, 0, '2026-06-26 21:09:41', '2026-06-26 21:09:41', NULL, NULL, 9015),
(24, 868, 800003, 12078, 10043, 3, 2, 0, '2026-06-26 21:09:41', '2026-06-26 21:09:41', NULL, NULL, 9046),
(25, 871, 800003, 12081, 10034, 4, 2, 0, '2026-06-26 21:09:41', '2026-06-26 21:09:41', NULL, NULL, 9016),
(26, 872, 800003, 12082, 10014, 1, 1, 0, '2026-06-26 21:09:41', '2026-06-26 21:09:41', NULL, NULL, 9016),
(27, 1151, 800003, 12024, 10004, 1, 0, 0, '2026-06-29 14:48:08', '2026-06-29 14:48:08', NULL, NULL, 9011),
(28, 1180, 800003, 12057, 10047, 1, 0, 0, '2026-06-29 14:48:08', '2026-06-29 14:48:08', NULL, NULL, 9045),
(29, 1186, 800003, 12063, 10022, 1, 1, 0, '2026-06-29 14:48:08', '2026-06-29 14:48:08', NULL, NULL, 9021),
(30, 1135, 800003, 12008, 10041, 1, 0, 0, '2026-06-29 14:48:08', '2026-06-29 14:48:08', NULL, NULL, 9003),
(31, 1579, 800003, 12016, 10001, 3, 1, 0, '2026-07-11 13:31:15', '2026-07-11 13:31:15', NULL, NULL, 9007),
(32, 1579, 800003, 12016, 10045, 3, 1, 0, '2026-07-11 13:31:15', '2026-07-11 13:32:15', NULL, NULL, 9007),
(33, 1579, 800003, 12016, 10001, 3, 1, 0, '2026-07-11 13:31:15', '2026-07-11 13:32:20', NULL, NULL, 9007),
(34, 1579, 800003, 12016, 10003, 3, 1, 0, '2026-07-11 13:31:15', '2026-07-11 13:32:23', NULL, NULL, 9007),
(35, 1579, 800003, 12016, 10001, 3, 1, 0, '2026-07-11 13:31:15', '2026-07-11 13:32:25', NULL, NULL, 9007),
(36, 1579, 800003, 12016, 10006, 3, 1, 0, '2026-07-11 13:31:15', '2026-07-11 13:32:27', NULL, NULL, 9007),
(37, 1579, 800003, 12016, 10009, 3, 1, 0, '2026-07-11 13:31:15', '2026-07-11 13:32:29', NULL, NULL, 9007),
(38, 1579, 800003, 12016, 10012, 3, 1, 0, '2026-07-11 13:31:15', '2026-07-11 13:32:30', NULL, NULL, 9007),
(39, 1579, 800003, 12016, 10014, 3, 1, 0, '2026-07-11 13:31:15', '2026-07-11 13:32:31', NULL, NULL, 9007),
(40, 1579, 800003, 12016, 10047, 3, 1, 0, '2026-07-11 13:31:15', '2026-07-11 13:32:35', NULL, NULL, 9007),
(41, 1579, 800003, 12016, 10048, 3, 1, 0, '2026-07-11 13:31:15', '2026-07-11 13:32:37', NULL, NULL, 9007),
(42, 1579, 800003, 12016, 10047, 3, 1, 0, '2026-07-11 13:31:15', '2026-07-11 13:32:38', NULL, NULL, 9007),
(43, 1579, 800003, 12016, 10048, 3, 1, 0, '2026-07-11 13:31:15', '2026-07-11 13:32:42', NULL, NULL, 9007),
(44, 1579, 800003, 12016, 10018, 3, 1, 0, '2026-07-11 13:31:15', '2026-07-11 13:32:43', NULL, NULL, 9007),
(45, 1579, 800003, 12016, 10019, 3, 1, 0, '2026-07-11 13:31:15', '2026-07-11 13:32:44', NULL, NULL, 9007),
(46, 1579, 800003, 12016, 10024, 3, 1, 0, '2026-07-11 13:31:15', '2026-07-11 13:32:45', NULL, NULL, 9007);

-- --------------------------------------------------------

--
-- Table structure for table `e14_form_p3_raw`
--

CREATE TABLE `e14_form_p3_raw` (
  `id` varchar(10) NOT NULL,
  `batch_id` varchar(64) NOT NULL,
  `semester` varchar(50) DEFAULT NULL,
  `kode_mk` varchar(32) DEFAULT NULL,
  `mata_kuliah` varchar(255) DEFAULT NULL,
  `sks` varchar(10) DEFAULT NULL,
  `kelas_paralel` varchar(100) DEFAULT NULL,
  `dosen_pengampu` varchar(500) DEFAULT NULL,
  `rps` varchar(50) DEFAULT NULL,
  `bahan_ajar` varchar(50) DEFAULT NULL,
  `buku_referensi` varchar(50) DEFAULT NULL,
  `sarana_prasarana` varchar(500) DEFAULT NULL,
  `keterangan_tambahan` varchar(1000) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `updated_by` varchar(255) DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `e14_form_p3_raw`
--

INSERT INTO `e14_form_p3_raw` (`id`, `batch_id`, `semester`, `kode_mk`, `mata_kuliah`, `sks`, `kelas_paralel`, `dosen_pengampu`, `rps`, `bahan_ajar`, `buku_referensi`, `sarana_prasarana`, `keterangan_tambahan`, `created_at`, `updated_at`, `updated_by`, `deleted_at`) VALUES
('16001', 'p3_20260702_203526_8fd2b3', '1MKU', 'UV105', 'Kebudayaan dan Peradaban 1', '2', '1SI, 1TIF, 1TPL', 'Dosen UVERS 01', NULL, NULL, NULL, NULL, NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16002', 'p3_20260702_203526_8fd2b3', '1MKU', 'UV106', 'Bahasa Inggris 1', '2', '1SI, 1TIF, 1TPL', 'Dosen UVERS 02', NULL, NULL, NULL, NULL, NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16003', 'p3_20260702_203526_8fd2b3', '1SI', 'IS1104', 'Pengantar Pemrograman', '4', '1SI.1', 'Fazlul Rahman', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI', NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16004', 'p3_20260702_203526_8fd2b3', '1SI', 'IS1104', 'Pengantar Pemrograman', '4', '1SI.2', 'Fazlul Rahman', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI', NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16005', 'p3_20260702_203526_8fd2b3', '1SI', 'IS1101', 'Konsep Sistem Informasi', '4', '1SI.1', 'Dosen Baru SI 01', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI', NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16006', 'p3_20260702_203526_8fd2b3', '1SI', 'IS1101', 'Konsep Sistem Informasi', '4', '1SI.2', 'Dosen Baru SI 02', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI', NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16007', 'p3_20260702_203526_8fd2b3', '1SI', 'IS1110', 'Konsep Berpikir Kritis', '2', '1SI.1', 'Suryo Widiantoro', 'ada', 'ada', 'ada', NULL, NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16008', 'p3_20260702_203526_8fd2b3', '1SI', 'IS1110', 'Konsep Berpikir Kritis', '2', '1SI.2', 'Suryo Widiantoro', 'ada', 'ada', 'ada', NULL, NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16009', 'p3_20260702_203526_8fd2b3', '1SI', 'IS1118', 'Konsep Basis Data', '4', '1SI.1', 'Marfuah', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI', NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16010', 'p3_20260702_203526_8fd2b3', '1SI', 'IS1118', 'Konsep Basis Data', '4', '1SI.2', 'Marfuah', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI', NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16011', 'p3_20260702_203526_8fd2b3', '1SI', 'IS1119', 'Etika dan Komunikasi Profesional', '2', '1SI.1', 'Widya Henisaputri', 'ada', 'ada', 'ada', NULL, NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16012', 'p3_20260702_203526_8fd2b3', '1SI', 'IS1119', 'Etika dan Komunikasi Profesional', '2', '1SI.2', 'Dosen Honorer EKom 01', 'ada', 'ada', 'ada', NULL, NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16013', 'p3_20260702_203526_8fd2b3', '1TIF', 'IF1101', 'Pengantar Teknik Informatika', '2', '1TIF', 'Yonky Pernando', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI (Access Point)', 'Senin (Sesi 1) | Ruang 503', '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16014', 'p3_20260702_203526_8fd2b3', '1TIF', 'IF1110', 'Sistem Basis Data', '4', '1TIF.1', 'Musliadi KH', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI (Access Point)', NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16015', 'p3_20260702_203526_8fd2b3', '1TIF', 'IF1110', 'Sistem Basis Data', '4', '1TIF.2', 'Musliadi KH', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI (Access Point)', NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16016', 'p3_20260702_203526_8fd2b3', '1TIF', 'IF1111', 'Etika Komunikasi', '2', '1TIF.1', 'Widya Henisaputri', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI (Access Point)', NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16017', 'p3_20260702_203526_8fd2b3', '1TIF', 'IF1111', 'Etika Komunikasi', '2', '1TIF.2', 'Dosen Honorer EKom 02', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI (Access Point)', NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16018', 'p3_20260702_203526_8fd2b3', '1TIF', 'IF1112', 'Matematika Diskrit', '4', '1TIF.1', 'Dosen Honorer 01', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI (Access Point)', NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16019', 'p3_20260702_203526_8fd2b3', '1TIF', 'IF1112', 'Matematika Diskrit', '4', '1TIF.2', 'Dosen Honorer 02', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI (Access Point)', NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16020', 'p3_20260702_203526_8fd2b3', '1TIF', 'IF1113', 'Algoritma dan Pemrograman', '4', '1TIF.1', 'Masparudin', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI (Access Point)', NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16021', 'p3_20260702_203526_8fd2b3', '1TIF', 'IF1113', 'Algoritma dan Pemrograman', '4', '1TIF.2', 'Dosen Baru TPL 01', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI (Access Point)', NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16022', 'p3_20260702_203526_8fd2b3', '1TPL', 'SE1101', 'Dasar Pengembangan PL', '2', '1TPL', 'Eka Lia Febrianti', 'ada', 'ada', 'ada', 'Colokan kabel+WIFI', NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16023', 'p3_20260702_203526_8fd2b3', '1TPL', 'SE1111', 'Basis Data', '4', '1TPL', 'Dosen Baru TPL 02', 'revisi', 'revisi', 'ada', NULL, NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16024', 'p3_20260702_203526_8fd2b3', '1TPL', 'SE1112', 'Etika dan Literasi Komunikasi', '2', '1TPL, 5TIF', 'Widya Henisaputri', 'ada', 'ada', 'ada', 'Gabung 5TIF', 'Gabung 5TIF', '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16025', 'p3_20260702_203526_8fd2b3', '1TPL', 'SE1114', 'Matematika Struktur Diskrit', '4', '1TPL', 'Dosen Honorer 03', 'revisi', 'revisi', 'ada', NULL, NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16026', 'p3_20260702_203526_8fd2b3', '1TPL', 'SE1115', 'Algoritma dan Pemrograman Dasar', '4', '1TPL', 'Masparudin', 'ada', 'ada', 'ada', NULL, NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16027', 'p3_20260702_203526_8fd2b3', '3MKU', 'UV205', 'Kebudayaan dan Peradaban 3', '2', '3SI, 3TIF, 3TPL', 'Dosen UVERS 03', NULL, NULL, NULL, NULL, NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16028', 'p3_20260702_203526_8fd2b3', '3MKU', 'UV5101', 'Literasi Teknologi dan PAI', '2', '3SI, 3TIF, 3TPL', 'Dosen UVERS 04', NULL, NULL, NULL, NULL, NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16029', 'p3_20260702_203526_8fd2b3', '3SI', 'IS1106', 'Aplikasi Bisnis Berbasis Web', '4', '3SI', 'Fazlul Rahman', 'ada', 'ada', 'ada', 'Lab Komputer', 'PHP v.8.2', '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16030', 'p3_20260702_203526_8fd2b3', '3SI', 'IS1103', 'Analisis dan Perancangan SI', '4', '3SI', 'Marfuah', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI', NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16031', 'p3_20260702_203526_8fd2b3', '3SI', 'IS1112', 'Kecerdasan Buatan untuk Bisnis', '2', '3SI', 'Dr MK Naim Mursalim', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI (Access Point)', 'Lantai 5 | Satu hari dengan IF1121', '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16032', 'p3_20260702_203526_8fd2b3', '3SI', 'IS1113', 'Tata Kelola dan Infrastruktur TI', '4', '3SI', 'Suryo Widiantoro', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI', NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16033', 'p3_20260702_203526_8fd2b3', '3SI', 'IS1125', 'Manajemen Proyek Sistem Informasi', '2', '3SI', 'Nurcahaya', 'ada', 'ada', 'ada', NULL, NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16034', 'p3_20260702_203526_8fd2b3', '3TIF', 'IF1109', 'Desain Interaksi Digital', '2', '3TIF', 'Agus Suwandi', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI (Access Point)', 'Hari Senin sesi 1 lantai 6', '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16035', 'p3_20260702_203526_8fd2b3', '3TIF', 'IF1104', 'Analisis Perancangan PL', '4', '3TIF', 'Agus Suwandi', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI (Access Point)', 'Lantai 6 (ruangan 605)', '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16036', 'p3_20260702_203526_8fd2b3', '3TIF', 'IF0109', 'Kecerdasan Buatan', '2', '3TIF-IE, 5TIF-IE, 7TIF-IE', 'Yonky Pernando', 'tidak ada', 'tidak ada', 'tidak ada', 'Colokan kabel, WIFI (Access Point)', 'Lantai 5 | Gabung 5TIF-IE dan 7TIF-IE | Satu hari dengan Desain Interaksi Digital dan Dasar Multimedia', '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16037', 'p3_20260702_203526_8fd2b3', '3TIF', 'IF1118', 'Pemrograman Berbasis Web', '4', '3TIF', 'Ilwan Syafrinal', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI (Access Point)', 'Lantai 6 (ruangan 605)', '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16038', 'p3_20260702_203526_8fd2b3', '3TIF', 'IF0120', 'Dasar Multimedia', '2', '3TIF-ME', 'Agus Suwandi', 'tidak ada', 'tidak ada', 'tidak ada', 'Colokan kabel, WIFI (Access Point)', 'Lantai 6 | | Satu hari dengan Desain Interaksi Digital dan Kecerdasan Buatan', '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16039', 'p3_20260702_203526_8fd2b3', '3TIF', 'IF1103', 'Keamanan Data dan Jaringan', '4', '3TIF', 'Musliadi KH', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI (Access Point)', 'Lantai 6 (ruangan 605)', '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16040', 'p3_20260702_203526_8fd2b3', '3TPL', 'SE1103', 'Desain UI/UX', '4', '3TPL', 'Kaharuddin', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI (Access Point)', NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16041', 'p3_20260702_203526_8fd2b3', '3TPL', 'SE1104', 'Desain Grafik 2 Dimensi', '4', '3TPL', 'Kaharuddin', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI (Access Point)', NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16042', 'p3_20260702_203526_8fd2b3', '3TPL', 'SE1106', 'Penjaminan Mutu PL', '2', '3TPL', 'Dosen Baru TPL 03', 'ada', 'ada', 'ada', NULL, NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16043', 'p3_20260702_203526_8fd2b3', '3TPL', 'SE1120', 'Pemrograman Web', '4', '3TPL', 'Ilwan Syafrinal', 'ada', 'ada', 'ada', NULL, NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16044', 'p3_20260702_203526_8fd2b3', '3TPL', 'SE1105', 'Pemodelan Perangkat Lunak', '2', '3TPL', 'Kaharuddin', 'revisi', 'revisi', 'ada', 'Colokan kabel, WIFI (Access Point)', NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16045', 'p3_20260702_203526_8fd2b3', '5MKU', 'UV104', 'Pancasila', '2', '5SI, 5TIF, 5TPL', 'Dosen UVERS 05', NULL, NULL, NULL, NULL, NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16046', 'p3_20260702_203526_8fd2b3', '5SI', 'IS1109', 'Keamanan Sistem Informasi', '2', '5SI', 'Yodi', 'ada', 'ada', 'ada', NULL, NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16047', 'p3_20260702_203526_8fd2b3', '5SI', 'IS1114', 'Audit Sistem Informasi', '4', '5SI', 'Steffi Adam', 'ada', 'ada', 'ada', NULL, NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16048', 'p3_20260702_203526_8fd2b3', '5SI', 'IS1121', 'Kewirausahaan Berbasis TI', '2', '5SI, 5TPL', 'Steffi Adam', 'tidak ada', 'tidak ada', 'tidak ada', NULL, 'Gabung 5TPL', '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16049', 'p3_20260702_203526_8fd2b3', '5SI', 'IS1113', 'Tata Kelola dan Infrastruktur Teknologi Informasi', '4', '5SI', 'Suryo Widiantoro', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI', NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16050', 'p3_20260702_203526_8fd2b3', '5SI', 'IS0103', 'Sains Data', '4', '5SI', 'Raymond Erz Saragih', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI', NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16051', 'p3_20260702_203526_8fd2b3', '5TIF', 'IF1111', 'Etika Komunikasi', '2', '5TIF-IE, 1TPL', NULL, 'ada', 'ada', 'ada', 'Gabung 1TPL', 'Gabung 1TPL', '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16052', 'p3_20260702_203526_8fd2b3', '5TIF', 'IF0109', 'Kecerdasan Buatan', '0', '3TIF-IE, 5TIF-IE, 7TIF-IE', NULL, 'tidak ada', 'tidak ada', 'tidak ada', 'Colokan kabel, WIFI (Access Point)', 'Gabung 3TIF-IE dan 7TIF-IE | Senin (1 hari dengan MK Pengantar Teknik Informatika)', '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16053', 'p3_20260702_203526_8fd2b3', '5TIF', 'IF1105', 'Modeling dan Simulasi 3D', '4', '5TIF', 'Handa', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI (Access Point)', 'Lantai 5', '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16054', 'p3_20260702_203526_8fd2b3', '5TIF', 'IF0112', 'Pembelajaran Mendalam', '4', '5TIF-IE', 'Dr MK Naim Mursalim', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI (Access Point)', 'Lantai 5', '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16055', 'p3_20260702_203526_8fd2b3', '5TIF', 'IF0113', 'Pengolahan Citra', '4', '5TIF-IE', 'Raymond Erz Saragih', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI (Access Point)', 'Request R604 |', '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16056', 'p3_20260702_203526_8fd2b3', '5TIF', 'IF1121', 'Startup dan Inovasi Digital', '2', '5TIF', 'Dr MK Naim Mursalim', 'tidak ada', 'tidak ada', 'tidak ada', 'Colokan kabel, WIFI (Access Point)', 'Lantai 5 | Satu hari dengan IF1121', '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16057', 'p3_20260702_203526_8fd2b3', '5TIF', 'IF0123', 'Fotografi', '4', '5TIF-ME', 'Ihsan Verdian', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI (Access Point)', 'Lab Multimedia', '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16058', 'p3_20260702_203526_8fd2b3', '5TIF', 'IF0124', 'Animasi', '4', '5TIF-ME', 'Ihsan Verdian', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI (Access Point)', 'Lantai 5', '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16059', 'p3_20260702_203526_8fd2b3', '5TIF', 'IF0125', 'Desain Grafik', '4', '5TIF-ME', 'Handa', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI (Access Point)', 'Lantai 5', '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16060', 'p3_20260702_203526_8fd2b3', '5TPL', 'SE1125', 'Kewirausahaan Digital', '0', '5TPL, 5SI', NULL, 'tidak ada', 'tidak ada', 'tidak ada', NULL, 'Gabung 5SI', '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16061', 'p3_20260702_203526_8fd2b3', '5TPL', 'SE1110', 'Data Mining', '4', '5TPL', 'Masparudin', 'ada', 'ada', 'ada', NULL, NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16062', 'p3_20260702_203526_8fd2b3', '5TPL', 'SE0111', 'Pemrograman Front End', '4', '5TPL', 'Mega Jaya', 'ada', 'ada', 'ada', NULL, NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16063', 'p3_20260702_203526_8fd2b3', '5TPL', 'SE0113', 'Pemrograman Framework MVC', '4', '5TPL', 'Ilwan Syafrinal', 'ada', 'ada', 'ada', NULL, NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16064', 'p3_20260702_203526_8fd2b3', '5TPL', 'SE0114', 'Aplikasi Pendukung Keputusan', '4', '5TPL', 'Mega Jaya', 'revisi', 'revisi', 'ada', NULL, NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16065', 'p3_20260702_203526_8fd2b3', '7MKU', 'UV5101', 'Literasi Teknologi dan PAI', '2', '7SI, 7TIF, 7TPL', 'Dosen UVERS 06', NULL, NULL, NULL, NULL, NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16066', 'p3_20260702_203526_8fd2b3', '7SI', 'IS1116', 'Tata Tulis Akademik', '4', '7SI', 'Steffi Adam', 'tidak ada', 'tidak ada', 'tidak ada', 'Colokan kabel, WIFI', 'Lantai 5', '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16067', 'p3_20260702_203526_8fd2b3', '7SI', NULL, 'Riset SI', '2', '7SI', 'Steffi Adam', NULL, NULL, NULL, NULL, NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16068', 'p3_20260702_203526_8fd2b3', '7SI', NULL, 'Program Pengayaan:', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16069', 'p3_20260702_203526_8fd2b3', '7SI', 'IS0110', 'Transformasi Digital', '2', '7SI-IB, 7SI-BD', 'Nurcahaya', 'tidak ada', 'tidak ada', 'tidak ada', NULL, NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16070', 'p3_20260702_203526_8fd2b3', '7SI', 'IS0120', 'Komputasi Awan', '4', '7SI-IB', 'Dosen Baru SI 03', 'tidak ada', 'tidak ada', 'tidak ada', NULL, NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16071', 'p3_20260702_203526_8fd2b3', '7SI', 'IS0117', 'Manajemen Konten Digital', '4', '7SI-BD', 'Steffi Adam-Tommy Th.', 'tidak ada', 'tidak ada', 'tidak ada', NULL, 'Asisten', '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16072', 'p3_20260702_203526_8fd2b3', '7TIF', 'IF0109', 'Kecerdasan Buatan', '0', '3TIF-IE, 5TIF-IE, 7TIF-IE', NULL, 'tidak ada', 'tidak ada', 'tidak ada', 'Colokan kabel, WIFI (Access Point)', 'Gabung 3TIF-IE dan 5TIF-IE | Senin (1 hari dengan MK Pengantar Teknik Informatika)', '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16073', 'p3_20260702_203526_8fd2b3', '7TIF', 'IF1106', 'Metodologi Riset Informatika', '4', '7TIF', 'Yonky Pernando', 'tidak ada', 'tidak ada', 'tidak ada', 'Colokan kabel, WIFI (Access Point)', 'Lantai 5 dan Request hari Selasa', '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16074', 'p3_20260702_203526_8fd2b3', '7TIF', 'IF1107', 'Sistem Terdistribusi', '4', '7TIF', 'Agus Suwandi', 'tidak ada', 'tidak ada', 'tidak ada', 'Colokan kabel, WIFI (Access Point)', 'Lantai 5', '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16075', 'p3_20260702_203526_8fd2b3', '7TIF', 'IF0119', 'Kecerdasan Buatan Lanjut', '4', '7TIF-IE', 'Raymond Erz Saragih', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI (Access Point)', 'Lantai 5', '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16076', 'p3_20260702_203526_8fd2b3', '7TIF', 'IF0129', 'Desain Komunikasi Visual', '4', '7TIF-ME', 'Ihsan Verdian', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI (Access Point)', 'Request meja, colokan kabel, dan monitor untuk pameran produk di akhir semester', '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16077', 'p3_20260702_203526_8fd2b3', '7TIF', 'IF0130', 'Realitas Maya VR/AR', '4', '7TIF-ME', 'Handa', 'ada', 'ada', 'ada', 'Lab Komputer + Jaringan, Colokan kabel, WIFI (Access Point)', '3DSMAX, Unreal Engine 5, Photosop, Request meja, colokan kabel, dan monitor untuk pameran produk di akhir semester', '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16078', 'p3_20260702_203526_8fd2b3', '7TPL', 'SE1123', 'Tata Tulis dan Komunikasi Ilmiah', '4', '7TPL', 'Eka Lia Febrianti', 'ada', 'ada', 'ada', 'Colokan kabel+WIFI', NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16079', 'p3_20260702_203526_8fd2b3', '7TPL', 'SE1124', 'Manajemen Konfigurasi PL', '2', '7TPL', 'Dosen Baru TPL 04', 'tidak ada', 'tidak ada', 'ada', 'Colokan kabel+WIFI', NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16080', 'p3_20260702_203526_8fd2b3', '7TPL', 'SE0125', 'Sistem Berbasis Jaringan', '4', '7TPL', 'Eka Lia Febrianti', 'ada', 'ada', 'ada', 'Colokan kabel+WIFI', NULL, '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16081', 'p3_20260702_203526_8fd2b3', '7TPL', 'SE0126', 'Pemrograman Python Lanjut', '4', '7TPL', 'Dr MK Naim Mursalim', 'ada', 'ada', 'ada', 'Colokan kabel+WIFI', 'Lantai 5', '2026-07-02 20:35:26', '2026-07-02 20:35:26', NULL, NULL),
('16082', 'p3_20260712_183504_9705cd', '1MKU', 'UV105', 'Kebudayaan dan Peradaban 1', '2', '1SI, 1TIF, 1TPL', 'Dosen UVERS 01', NULL, NULL, NULL, NULL, NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16083', 'p3_20260712_183504_9705cd', '1MKU', 'UV106', 'Bahasa Inggris 1', '2', '1SI, 1TIF, 1TPL', 'Dosen UVERS 02', NULL, NULL, NULL, NULL, NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16084', 'p3_20260712_183504_9705cd', '1SI', 'IS1104', 'Pengantar Pemrograman', '4', '1SI.1', 'Fazlul Rahman', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI', NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16085', 'p3_20260712_183504_9705cd', '1SI', 'IS1104', 'Pengantar Pemrograman', '4', '1SI.2', 'Fazlul Rahman', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI', NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16086', 'p3_20260712_183504_9705cd', '1SI', 'IS1101', 'Konsep Sistem Informasi', '4', '1SI.1', 'Dosen Baru SI 01', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI', NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16087', 'p3_20260712_183504_9705cd', '1SI', 'IS1101', 'Konsep Sistem Informasi', '4', '1SI.2', 'Dosen Baru SI 02', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI', NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16088', 'p3_20260712_183504_9705cd', '1SI', 'IS1110', 'Konsep Berpikir Kritis', '2', '1SI.1', 'Suryo Widiantoro', 'ada', 'ada', 'ada', NULL, NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16089', 'p3_20260712_183504_9705cd', '1SI', 'IS1110', 'Konsep Berpikir Kritis', '2', '1SI.2', 'Suryo Widiantoro', 'ada', 'ada', 'ada', NULL, NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16090', 'p3_20260712_183504_9705cd', '1SI', 'IS1118', 'Konsep Basis Data', '4', '1SI.1', 'Marfuah', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI', NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16091', 'p3_20260712_183504_9705cd', '1SI', 'IS1118', 'Konsep Basis Data', '4', '1SI.2', 'Marfuah', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI', NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16092', 'p3_20260712_183504_9705cd', '1SI', 'IS1119', 'Etika dan Komunikasi Profesional', '2', '1SI.1', 'Widya Henisaputri', 'ada', 'ada', 'ada', NULL, NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16093', 'p3_20260712_183504_9705cd', '1SI', 'IS1119', 'Etika dan Komunikasi Profesional', '2', '1SI.2', 'Dosen Honorer EKom 01', 'ada', 'ada', 'ada', NULL, NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16094', 'p3_20260712_183504_9705cd', '1TIF', 'IF1101', 'Pengantar Teknik Informatika', '2', '1TIF', 'Yonky Pernando', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI (Access Point)', 'Senin (Sesi 1) | Ruang 503', '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16095', 'p3_20260712_183504_9705cd', '1TIF', 'IF1110', 'Sistem Basis Data', '4', '1TIF.1', 'Musliadi KH', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI (Access Point)', NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16096', 'p3_20260712_183504_9705cd', '1TIF', 'IF1110', 'Sistem Basis Data', '4', '1TIF.2', 'Musliadi KH', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI (Access Point)', NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16097', 'p3_20260712_183504_9705cd', '1TIF', 'IF1111', 'Etika Komunikasi', '2', '1TIF.1', 'Widya Henisaputri', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI (Access Point)', NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16098', 'p3_20260712_183504_9705cd', '1TIF', 'IF1111', 'Etika Komunikasi', '2', '1TIF.2', 'Dosen Honorer EKom 02', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI (Access Point)', NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16099', 'p3_20260712_183504_9705cd', '1TIF', 'IF1112', 'Matematika Diskrit', '4', '1TIF.1', 'Dosen Honorer 01', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI (Access Point)', NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16100', 'p3_20260712_183504_9705cd', '1TIF', 'IF1112', 'Matematika Diskrit', '4', '1TIF.2', 'Dosen Honorer 02', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI (Access Point)', NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16101', 'p3_20260712_183504_9705cd', '1TIF', 'IF1113', 'Algoritma dan Pemrograman', '4', '1TIF.1', 'Masparudin', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI (Access Point)', NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16102', 'p3_20260712_183504_9705cd', '1TIF', 'IF1113', 'Algoritma dan Pemrograman', '4', '1TIF.2', 'Dosen Baru TPL 01', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI (Access Point)', NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16103', 'p3_20260712_183504_9705cd', '1TPL', 'SE1101', 'Dasar Pengembangan PL', '2', '1TPL', 'Eka Lia Febrianti', 'ada', 'ada', 'ada', 'Colokan kabel+WIFI', NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16104', 'p3_20260712_183504_9705cd', '1TPL', 'SE1111', 'Basis Data', '4', '1TPL', 'Dosen Baru TPL 02', 'revisi', 'revisi', 'ada', NULL, NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16105', 'p3_20260712_183504_9705cd', '1TPL', 'SE1112', 'Etika dan Literasi Komunikasi', '2', '1TPL, 5TIF', 'Widya Henisaputri', 'ada', 'ada', 'ada', 'Gabung 5TIF', 'Gabung 5TIF', '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16106', 'p3_20260712_183504_9705cd', '1TPL', 'SE1114', 'Matematika Struktur Diskrit', '4', '1TPL', 'Dosen Honorer 03', 'revisi', 'revisi', 'ada', NULL, NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16107', 'p3_20260712_183504_9705cd', '1TPL', 'SE1115', 'Algoritma dan Pemrograman Dasar', '4', '1TPL', 'Masparudin', 'ada', 'ada', 'ada', NULL, NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16108', 'p3_20260712_183504_9705cd', '3MKU', 'UV205', 'Kebudayaan dan Peradaban 3', '2', '3SI, 3TIF, 3TPL', 'Dosen UVERS 03', NULL, NULL, NULL, NULL, NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16109', 'p3_20260712_183504_9705cd', '3MKU', 'UV5101', 'Literasi Teknologi dan PAI', '2', '3SI, 3TIF, 3TPL', 'Dosen UVERS 04', NULL, NULL, NULL, NULL, NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16110', 'p3_20260712_183504_9705cd', '3SI', 'IS1106', 'Aplikasi Bisnis Berbasis Web', '4', '3SI', 'Fazlul Rahman', 'ada', 'ada', 'ada', 'Lab Komputer', 'PHP v.8.2', '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16111', 'p3_20260712_183504_9705cd', '3SI', 'IS1103', 'Analisis dan Perancangan SI', '4', '3SI', 'Marfuah', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI', NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16112', 'p3_20260712_183504_9705cd', '3SI', 'IS1112', 'Kecerdasan Buatan untuk Bisnis', '2', '3SI', 'Dr MK Naim Mursalim', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI (Access Point)', 'Lantai 5 | Satu hari dengan IF1121', '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16113', 'p3_20260712_183504_9705cd', '3SI', 'IS1113', 'Tata Kelola dan Infrastruktur TI', '4', '3SI', 'Suryo Widiantoro', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI', NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16114', 'p3_20260712_183504_9705cd', '3SI', 'IS1125', 'Manajemen Proyek Sistem Informasi', '2', '3SI', 'Nurcahaya', 'ada', 'ada', 'ada', NULL, NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16115', 'p3_20260712_183504_9705cd', '3TIF', 'IF1109', 'Desain Interaksi Digital', '2', '3TIF', 'Agus Suwandi', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI (Access Point)', 'Hari Senin sesi 1 lantai 6', '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16116', 'p3_20260712_183504_9705cd', '3TIF', 'IF1104', 'Analisis Perancangan PL', '4', '3TIF', 'Agus Suwandi', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI (Access Point)', 'Lantai 6 (ruangan 605)', '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16117', 'p3_20260712_183504_9705cd', '3TIF', 'IF0109', 'Kecerdasan Buatan', '2', '3TIF-IE, 5TIF-IE, 7TIF-IE', 'Yonky Pernando', 'tidak ada', 'tidak ada', 'tidak ada', 'Colokan kabel, WIFI (Access Point)', 'Lantai 5 | Gabung 5TIF-IE dan 7TIF-IE | Satu hari dengan Desain Interaksi Digital dan Dasar Multimedia', '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16118', 'p3_20260712_183504_9705cd', '3TIF', 'IF1118', 'Pemrograman Berbasis Web', '4', '3TIF', 'Ilwan Syafrinal', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI (Access Point)', 'Lantai 6 (ruangan 605)', '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16119', 'p3_20260712_183504_9705cd', '3TIF', 'IF0120', 'Dasar Multimedia', '2', '3TIF-ME', 'Agus Suwandi', 'tidak ada', 'tidak ada', 'tidak ada', 'Colokan kabel, WIFI (Access Point)', 'Lantai 6 | | Satu hari dengan Desain Interaksi Digital dan Kecerdasan Buatan', '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16120', 'p3_20260712_183504_9705cd', '3TIF', 'IF1103', 'Keamanan Data dan Jaringan', '4', '3TIF', 'Musliadi KH', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI (Access Point)', 'Lantai 6 (ruangan 605)', '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16121', 'p3_20260712_183504_9705cd', '3TPL', 'SE1103', 'Desain UI/UX', '4', '3TPL', 'Kaharuddin', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI (Access Point)', NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16122', 'p3_20260712_183504_9705cd', '3TPL', 'SE1104', 'Desain Grafik 2 Dimensi', '4', '3TPL', 'Kaharuddin', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI (Access Point)', NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16123', 'p3_20260712_183504_9705cd', '3TPL', 'SE1106', 'Penjaminan Mutu PL', '2', '3TPL', 'Dosen Baru TPL 03', 'ada', 'ada', 'ada', NULL, NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16124', 'p3_20260712_183504_9705cd', '3TPL', 'SE1120', 'Pemrograman Web', '4', '3TPL', 'Ilwan Syafrinal', 'ada', 'ada', 'ada', NULL, NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16125', 'p3_20260712_183504_9705cd', '3TPL', 'SE1105', 'Pemodelan Perangkat Lunak', '2', '3TPL', 'Kaharuddin', 'revisi', 'revisi', 'ada', 'Colokan kabel, WIFI (Access Point)', NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16126', 'p3_20260712_183504_9705cd', '5MKU', 'UV104', 'Pancasila', '2', '5SI, 5TIF, 5TPL', 'Dosen UVERS 05', NULL, NULL, NULL, NULL, NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16127', 'p3_20260712_183504_9705cd', '5SI', 'IS1109', 'Keamanan Sistem Informasi', '2', '5SI', 'Yodi', 'ada', 'ada', 'ada', NULL, NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16128', 'p3_20260712_183504_9705cd', '5SI', 'IS1114', 'Audit Sistem Informasi', '4', '5SI', 'Steffi Adam', 'ada', 'ada', 'ada', NULL, NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16129', 'p3_20260712_183504_9705cd', '5SI', 'IS1121', 'Kewirausahaan Berbasis TI', '2', '5SI, 5TPL', 'Steffi Adam', 'tidak ada', 'tidak ada', 'tidak ada', NULL, 'Gabung 5TPL', '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16130', 'p3_20260712_183504_9705cd', '5SI', 'IS1113', 'Tata Kelola dan Infrastruktur Teknologi Informasi', '4', '5SI', 'Suryo Widiantoro', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI', NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16131', 'p3_20260712_183504_9705cd', '5SI', 'IS0103', 'Sains Data', '4', '5SI', 'Raymond Erz Saragih', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI', NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16132', 'p3_20260712_183504_9705cd', '5TIF', 'IF1111', 'Etika Komunikasi', '2', '5TIF-IE, 1TPL', NULL, 'ada', 'ada', 'ada', 'Gabung 1TPL', 'Gabung 1TPL', '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16133', 'p3_20260712_183504_9705cd', '5TIF', 'IF0109', 'Kecerdasan Buatan', '0', '3TIF-IE, 5TIF-IE, 7TIF-IE', NULL, 'tidak ada', 'tidak ada', 'tidak ada', 'Colokan kabel, WIFI (Access Point)', 'Gabung 3TIF-IE dan 7TIF-IE | Senin (1 hari dengan MK Pengantar Teknik Informatika)', '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16134', 'p3_20260712_183504_9705cd', '5TIF', 'IF1105', 'Modeling dan Simulasi 3D', '4', '5TIF', 'Handa', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI (Access Point)', 'Lantai 5', '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16135', 'p3_20260712_183504_9705cd', '5TIF', 'IF0112', 'Pembelajaran Mendalam', '4', '5TIF-IE', 'Dr MK Naim Mursalim', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI (Access Point)', 'Lantai 5', '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16136', 'p3_20260712_183504_9705cd', '5TIF', 'IF0113', 'Pengolahan Citra', '4', '5TIF-IE', 'Raymond Erz Saragih', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI (Access Point)', 'Request R604 |', '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16137', 'p3_20260712_183504_9705cd', '5TIF', 'IF1121', 'Startup dan Inovasi Digital', '2', '5TIF', 'Dr MK Naim Mursalim', 'tidak ada', 'tidak ada', 'tidak ada', 'Colokan kabel, WIFI (Access Point)', 'Lantai 5 | Satu hari dengan IF1121', '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16138', 'p3_20260712_183504_9705cd', '5TIF', 'IF0123', 'Fotografi', '4', '5TIF-ME', 'Ihsan Verdian', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI (Access Point)', 'Lab Multimedia', '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16139', 'p3_20260712_183504_9705cd', '5TIF', 'IF0124', 'Animasi', '4', '5TIF-ME', 'Ihsan Verdian', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI (Access Point)', 'Lantai 5', '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16140', 'p3_20260712_183504_9705cd', '5TIF', 'IF0125', 'Desain Grafik', '4', '5TIF-ME', 'Handa', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI (Access Point)', 'Lantai 5', '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16141', 'p3_20260712_183504_9705cd', '5TPL', 'SE1125', 'Kewirausahaan Digital', '0', '5TPL, 5SI', NULL, 'tidak ada', 'tidak ada', 'tidak ada', NULL, 'Gabung 5SI', '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16142', 'p3_20260712_183504_9705cd', '5TPL', 'SE1110', 'Data Mining', '4', '5TPL', 'Masparudin', 'ada', 'ada', 'ada', NULL, NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16143', 'p3_20260712_183504_9705cd', '5TPL', 'SE0111', 'Pemrograman Front End', '4', '5TPL', 'Mega Jaya', 'ada', 'ada', 'ada', NULL, NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16144', 'p3_20260712_183504_9705cd', '5TPL', 'SE0113', 'Pemrograman Framework MVC', '4', '5TPL', 'Ilwan Syafrinal', 'ada', 'ada', 'ada', NULL, NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16145', 'p3_20260712_183504_9705cd', '5TPL', 'SE0114', 'Aplikasi Pendukung Keputusan', '4', '5TPL', 'Mega Jaya', 'revisi', 'revisi', 'ada', NULL, NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16146', 'p3_20260712_183504_9705cd', '7MKU', 'UV5101', 'Literasi Teknologi dan PAI', '2', '7SI, 7TIF, 7TPL', 'Dosen UVERS 06', NULL, NULL, NULL, NULL, NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16147', 'p3_20260712_183504_9705cd', '7SI', 'IS1116', 'Tata Tulis Akademik', '4', '7SI', 'Steffi Adam', 'tidak ada', 'tidak ada', 'tidak ada', 'Colokan kabel, WIFI', 'Lantai 5', '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16148', 'p3_20260712_183504_9705cd', '7SI', NULL, 'Riset SI', '2', '7SI', 'Steffi Adam', NULL, NULL, NULL, NULL, NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16149', 'p3_20260712_183504_9705cd', '7SI', NULL, 'Program Pengayaan:', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16150', 'p3_20260712_183504_9705cd', '7SI', 'IS0110', 'Transformasi Digital', '2', '7SI-IB, 7SI-BD', 'Nurcahaya', 'tidak ada', 'tidak ada', 'tidak ada', NULL, NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16151', 'p3_20260712_183504_9705cd', '7SI', 'IS0120', 'Komputasi Awan', '4', '7SI-IB', 'Dosen Baru SI 03', 'tidak ada', 'tidak ada', 'tidak ada', NULL, NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16152', 'p3_20260712_183504_9705cd', '7SI', 'IS0117', 'Manajemen Konten Digital', '4', '7SI-BD', 'Steffi Adam-Tommy Th.', 'tidak ada', 'tidak ada', 'tidak ada', NULL, 'Asisten', '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16153', 'p3_20260712_183504_9705cd', '7TIF', 'IF0109', 'Kecerdasan Buatan', '0', '3TIF-IE, 5TIF-IE, 7TIF-IE', NULL, 'tidak ada', 'tidak ada', 'tidak ada', 'Colokan kabel, WIFI (Access Point)', 'Gabung 3TIF-IE dan 5TIF-IE | Senin (1 hari dengan MK Pengantar Teknik Informatika)', '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16154', 'p3_20260712_183504_9705cd', '7TIF', 'IF1106', 'Metodologi Riset Informatika', '4', '7TIF', 'Yonky Pernando', 'tidak ada', 'tidak ada', 'tidak ada', 'Colokan kabel, WIFI (Access Point)', 'Lantai 5 dan Request hari Selasa', '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16155', 'p3_20260712_183504_9705cd', '7TIF', 'IF1107', 'Sistem Terdistribusi', '4', '7TIF', 'Agus Suwandi', 'tidak ada', 'tidak ada', 'tidak ada', 'Colokan kabel, WIFI (Access Point)', 'Lantai 5', '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16156', 'p3_20260712_183504_9705cd', '7TIF', 'IF0119', 'Kecerdasan Buatan Lanjut', '4', '7TIF-IE', 'Raymond Erz Saragih', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI (Access Point)', 'Lantai 5', '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16157', 'p3_20260712_183504_9705cd', '7TIF', 'IF0129', 'Desain Komunikasi Visual', '4', '7TIF-ME', 'Ihsan Verdian', 'ada', 'ada', 'ada', 'Colokan kabel, WIFI (Access Point)', 'Request meja, colokan kabel, dan monitor untuk pameran produk di akhir semester', '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16158', 'p3_20260712_183504_9705cd', '7TIF', 'IF0130', 'Realitas Maya VR/AR', '4', '7TIF-ME', 'Handa', 'ada', 'ada', 'ada', 'Lab Komputer + Jaringan, Colokan kabel, WIFI (Access Point)', '3DSMAX, Unreal Engine 5, Photosop, Request meja, colokan kabel, dan monitor untuk pameran produk di akhir semester', '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16159', 'p3_20260712_183504_9705cd', '7TPL', 'SE1123', 'Tata Tulis dan Komunikasi Ilmiah', '4', '7TPL', 'Eka Lia Febrianti', 'ada', 'ada', 'ada', 'Colokan kabel+WIFI', NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16160', 'p3_20260712_183504_9705cd', '7TPL', 'SE1124', 'Manajemen Konfigurasi PL', '2', '7TPL', 'Dosen Baru TPL 04', 'tidak ada', 'tidak ada', 'ada', 'Colokan kabel+WIFI', NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16161', 'p3_20260712_183504_9705cd', '7TPL', 'SE0125', 'Sistem Berbasis Jaringan', '4', '7TPL', 'Eka Lia Febrianti', 'ada', 'ada', 'ada', 'Colokan kabel+WIFI', NULL, '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL),
('16162', 'p3_20260712_183504_9705cd', '7TPL', 'SE0126', 'Pemrograman Python Lanjut', '4', '7TPL', 'Dr MK Naim Mursalim', 'ada', 'ada', 'ada', 'Colokan kabel+WIFI', 'Lantai 5', '2026-07-12 18:35:05', '2026-07-12 18:35:05', NULL, NULL);

--
-- Triggers `e14_form_p3_raw`
--
DELIMITER $$
CREATE TRIGGER `before_update_e14_form_p3_raw_history` BEFORE UPDATE ON `e14_form_p3_raw` FOR EACH ROW BEGIN
            INSERT INTO e14_form_p3_raw_history 
            SET 
                id_history = NULL,
                id = OLD.id, batch_id = OLD.batch_id, semester = OLD.semester, kode_mk = OLD.kode_mk, mata_kuliah = OLD.mata_kuliah, sks = OLD.sks, kelas_paralel = OLD.kelas_paralel, dosen_pengampu = OLD.dosen_pengampu, rps = OLD.rps, bahan_ajar = OLD.bahan_ajar, buku_referensi = OLD.buku_referensi, sarana_prasarana = OLD.sarana_prasarana, keterangan_tambahan = OLD.keterangan_tambahan, created_at = OLD.created_at, updated_at = OLD.updated_at, updated_by = OLD.updated_by, deleted_at = OLD.deleted_at;
        END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `e14_form_p3_raw_history`
--

CREATE TABLE `e14_form_p3_raw_history` (
  `id_history` int UNSIGNED NOT NULL,
  `id` varchar(10) NOT NULL,
  `batch_id` varchar(64) NOT NULL,
  `semester` varchar(50) DEFAULT NULL,
  `kode_mk` varchar(32) DEFAULT NULL,
  `mata_kuliah` varchar(255) DEFAULT NULL,
  `sks` varchar(10) DEFAULT NULL,
  `kelas_paralel` varchar(100) DEFAULT NULL,
  `dosen_pengampu` varchar(500) DEFAULT NULL,
  `rps` varchar(50) DEFAULT NULL,
  `bahan_ajar` varchar(50) DEFAULT NULL,
  `buku_referensi` varchar(50) DEFAULT NULL,
  `sarana_prasarana` varchar(500) DEFAULT NULL,
  `keterangan_tambahan` varchar(1000) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `updated_by` varchar(255) DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Table structure for table `e14_jurusan`
--

CREATE TABLE `e14_jurusan` (
  `id` varchar(10) NOT NULL,
  `name` varchar(100) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `updated_by` varchar(50) DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `e14_jurusan`
--

INSERT INTO `e14_jurusan` (`id`, `name`, `created_at`, `updated_at`, `updated_by`, `deleted_at`) VALUES
('1400001', 'Test', '2026-05-30 15:32:03', NULL, '1', '2026-06-01 14:54:27'),
('1400002', 'Teknik Perkapalan', '2026-06-05 21:33:32', '2026-06-05 21:33:32', '1', NULL),
('1400003', 'Fakultas Pertanian', '2026-07-02 19:39:56', NULL, '1', NULL),
('F1', 'Fakultas Komputer', '2026-05-02 15:42:49', NULL, NULL, NULL),
('F2', 'Fakultas Bisnis', '2026-05-02 15:42:49', NULL, NULL, NULL),
('F3', 'Fakultas Teknik', '2026-05-02 15:42:49', NULL, NULL, NULL),
('F4', 'Fakultas Seni', '2026-05-02 15:42:49', NULL, NULL, NULL),
('F5', 'Fakultas Pendidikan', '2026-05-02 15:42:49', NULL, NULL, NULL),
('F6', 'Fakultas Hukum Bisnis', '2026-05-02 15:42:49', NULL, NULL, NULL);

--
-- Triggers `e14_jurusan`
--
DELIMITER $$
CREATE TRIGGER `before_update_e14_jurusan_history` BEFORE UPDATE ON `e14_jurusan` FOR EACH ROW BEGIN
            INSERT INTO e14_jurusan_history 
            SET 
                id_history = NULL,
                id = OLD.id, name = OLD.name, created_at = OLD.created_at, updated_at = OLD.updated_at, updated_by = OLD.updated_by, deleted_at = OLD.deleted_at;
        END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `e14_jurusan_history`
--

CREATE TABLE `e14_jurusan_history` (
  `id_history` int UNSIGNED NOT NULL,
  `id` varchar(10) NOT NULL,
  `name` varchar(100) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `updated_by` varchar(50) DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Table structure for table `e15_prodi`
--

CREATE TABLE `e15_prodi` (
  `id` varchar(10) NOT NULL,
  `id_jurusan` varchar(10) NOT NULL,
  `name` varchar(100) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `updated_by` varchar(50) DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `e15_prodi`
--

INSERT INTO `e15_prodi` (`id`, `id_jurusan`, `name`, `created_at`, `updated_at`, `updated_by`, `deleted_at`) VALUES
('1500001', '1', 'Fakultas Hukum Bisnis', '2026-06-05 21:24:07', '2026-06-05 21:24:07', '1', NULL),
('P01', 'F1', 'Teknik Perangkat Lunak', '2026-05-02 15:42:49', NULL, NULL, NULL),
('P02', 'F1', 'Teknik Informatika', '2026-05-02 15:42:49', NULL, NULL, NULL),
('P03', 'F1', 'Sistem Informasi', '2026-05-02 15:42:49', NULL, NULL, NULL),
('P04', 'F2', 'Manajemen', '2026-05-02 15:42:49', NULL, NULL, NULL),
('P05', 'F2', 'Akuntansi', '2026-05-02 15:42:49', NULL, NULL, NULL),
('P06', 'F3', 'Teknik Industri', '2026-05-02 15:42:49', NULL, NULL, NULL),
('P07', 'F3', 'Teknik Lingkungan', '2026-05-02 15:42:49', NULL, NULL, NULL),
('P08', 'F4', 'Seni Tari', '2026-05-02 15:42:49', NULL, NULL, NULL),
('P09', 'F4', 'Seni Musik', '2026-05-02 15:42:49', NULL, NULL, NULL),
('P10', 'F5', 'Pendidikan Bahasa Mandarin', '2026-05-02 15:42:49', NULL, NULL, NULL),
('P11', 'F6', 'Hukum Bisnis', '2026-05-02 15:42:49', NULL, NULL, NULL);

--
-- Triggers `e15_prodi`
--
DELIMITER $$
CREATE TRIGGER `before_update_e15_prodi_history` BEFORE UPDATE ON `e15_prodi` FOR EACH ROW BEGIN
            INSERT INTO e15_prodi_history 
            SET 
                id_history = NULL,
                id = OLD.id, id_jurusan = OLD.id_jurusan, name = OLD.name, created_at = OLD.created_at, updated_at = OLD.updated_at, updated_by = OLD.updated_by, deleted_at = OLD.deleted_at;
        END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `e15_prodi_history`
--

CREATE TABLE `e15_prodi_history` (
  `id_history` int UNSIGNED NOT NULL,
  `id` varchar(10) NOT NULL,
  `id_jurusan` varchar(10) NOT NULL,
  `name` varchar(100) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `updated_by` varchar(50) DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Table structure for table `enrollments`
--

CREATE TABLE `enrollments` (
  `id` int NOT NULL,
  `student_id` int DEFAULT NULL,
  `course_id` int DEFAULT NULL,
  `semester` varchar(20) DEFAULT NULL,
  `year` int DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `updated_by` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `enrollments`
--

INSERT INTO `enrollments` (`id`, `student_id`, `course_id`, `semester`, `year`, `created_at`, `updated_at`, `deleted_at`, `updated_by`) VALUES
(800001, 100001, 300002, NULL, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `enrollments_history`
--

CREATE TABLE `enrollments_history` (
  `id_history` int UNSIGNED NOT NULL,
  `student_id` int DEFAULT NULL,
  `course_id` int DEFAULT NULL,
  `semester` varchar(20) DEFAULT NULL,
  `year` int DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `updated_by` int DEFAULT NULL,
  `id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `updated_by` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `gallery`
--

CREATE TABLE `gallery` (
  `id` int NOT NULL,
  `img` varchar(255) NOT NULL,
  `keterangan` text NOT NULL,
  `department_id` int NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `updated_by` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `gallery`
--

INSERT INTO `gallery` (`id`, `img`, `keterangan`, `department_id`, `created_at`, `updated_at`, `deleted_at`, `updated_by`) VALUES
(1, 'Lomba_Game.png', 'Lomba Game', 400002, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `login_histories`
--

CREATE TABLE `login_histories` (
  `id` bigint UNSIGNED NOT NULL,
  `id_user` bigint UNSIGNED NOT NULL,
  `device_type` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `updated_by` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `login_histories`
--

INSERT INTO `login_histories` (`id`, `id_user`, `device_type`, `created_at`, `updated_at`, `deleted_at`, `updated_by`) VALUES
(1, 1, 'Desktop', '2024-05-05 12:48:47', '2024-05-05 12:48:47', NULL, NULL),
(2, 1, 'Desktop', '2024-05-05 14:42:47', '2024-05-05 14:42:47', NULL, NULL),
(3, 1, 'Desktop', '2024-05-05 16:33:07', '2024-05-05 16:33:07', NULL, NULL),
(4, 1, 'Desktop', '2024-05-05 20:38:59', '2024-05-05 20:38:59', NULL, NULL),
(5, 1, 'Desktop', '2024-05-05 21:21:45', '2024-05-05 21:21:45', NULL, NULL),
(6, 1, 'Desktop', '2024-05-06 08:35:30', '2024-05-06 08:35:30', NULL, NULL),
(7, 1, 'Desktop', '2024-05-06 08:35:30', '2024-05-06 08:35:30', NULL, NULL),
(8, 1, 'Desktop', '2024-05-06 15:31:47', '2024-05-06 15:31:47', NULL, NULL),
(9, 1, 'Desktop', '2024-05-06 16:13:28', '2024-05-06 16:13:28', NULL, NULL),
(10, 1, 'Desktop', '2024-05-06 16:43:40', '2024-05-06 16:43:40', NULL, NULL),
(11, 1, 'Desktop', '2024-05-06 18:58:24', '2024-05-06 18:58:24', NULL, NULL),
(12, 1, 'Desktop', '2024-05-06 19:10:40', '2024-05-06 19:10:40', NULL, NULL),
(13, 1, 'Desktop', '2024-05-06 19:29:17', '2024-05-06 19:29:17', NULL, NULL),
(14, 2, 'Desktop', '2024-05-06 19:39:35', '2024-05-06 19:39:35', NULL, NULL),
(15, 1, 'Desktop', '2024-05-06 19:43:48', '2024-05-06 19:43:48', NULL, NULL),
(16, 1, 'Desktop', '2024-05-06 20:06:00', '2024-05-06 20:06:00', NULL, NULL),
(17, 1, 'Desktop', '2024-05-06 20:07:02', '2024-05-06 20:07:02', NULL, NULL),
(18, 1, 'Desktop', '2024-05-06 20:15:04', '2024-05-06 20:15:04', NULL, NULL),
(19, 1, 'Desktop', '2024-05-06 20:31:32', '2024-05-06 20:31:32', NULL, NULL),
(20, 1, 'Desktop', '2024-05-06 20:32:45', '2024-05-06 20:32:45', NULL, NULL),
(21, 1, 'Desktop', '2024-05-06 22:30:34', '2024-05-06 22:30:34', NULL, NULL),
(22, 1, 'Desktop', '2024-05-06 22:56:35', '2024-05-06 22:56:35', NULL, NULL),
(23, 1, 'Desktop', '2024-05-07 11:19:22', '2024-05-07 11:19:22', NULL, NULL),
(24, 1, 'Desktop', '2024-05-07 18:24:18', '2024-05-07 18:24:18', NULL, NULL),
(25, 1, 'Desktop on Windows', '2024-05-07 20:44:25', '2024-05-07 20:44:25', NULL, NULL),
(26, 1, 'Desktop on Windows', '2024-05-07 20:49:29', '2024-05-07 20:49:29', NULL, NULL),
(31, 1, 'Desktop on Windows', '2024-05-07 21:10:02', '2024-05-07 21:10:02', NULL, NULL),
(32, 2, 'Desktop on Windows', '2024-05-07 21:10:20', '2024-05-07 21:10:20', NULL, NULL),
(34, 4, 'Desktop on Windows', '2024-05-07 21:10:50', '2024-05-07 21:10:50', NULL, NULL),
(35, 5, 'Desktop on Windows', '2024-05-07 21:11:07', '2024-05-07 21:11:07', NULL, NULL),
(36, 6, 'Desktop on Windows', '2024-05-07 21:11:23', '2024-05-07 21:11:23', NULL, NULL),
(37, 7, 'Desktop on Windows', '2024-05-07 21:11:36', '2024-05-07 21:11:36', NULL, NULL),
(38, 1, 'Desktop on Windows', '2024-05-08 10:53:19', '2024-05-08 10:53:19', NULL, NULL),
(39, 1, 'Desktop on Windows', '2024-05-08 15:09:19', '2024-05-08 15:09:19', NULL, NULL),
(40, 1, 'Desktop (Unknown OS)', '2024-05-08 15:29:59', '2024-05-08 15:29:59', NULL, NULL),
(41, 1, 'Desktop on Windows', '2024-05-08 15:43:28', '2024-05-08 15:43:28', NULL, NULL),
(42, 2, 'Desktop on Windows', '2024-05-08 15:43:40', '2024-05-08 15:43:40', NULL, NULL),
(43, 1, 'Desktop on Windows', '2024-05-08 21:13:56', '2024-05-08 21:13:56', NULL, NULL),
(44, 1, 'Desktop on Windows', '2024-05-09 06:31:10', '2024-05-09 06:31:10', NULL, NULL),
(45, 1, 'Desktop on Windows', '2024-05-09 13:44:09', '2024-05-09 13:44:09', NULL, NULL),
(46, 1, 'Desktop on Windows', '2024-05-10 07:05:05', '2024-05-10 07:05:05', NULL, NULL),
(47, 1, 'Desktop on Windows', '2024-05-10 07:47:45', '2024-05-10 07:47:45', NULL, NULL),
(48, 1, 'Desktop on Windows', '2024-05-10 07:52:47', '2024-05-10 07:52:47', NULL, NULL),
(51, 1, 'Desktop on Windows', '2024-05-10 09:37:49', '2024-05-10 09:37:49', NULL, NULL),
(52, 2, 'Desktop on Windows', '2024-05-10 09:38:00', '2024-05-10 09:38:00', NULL, NULL),
(54, 1, 'Desktop on Windows', '2024-05-10 09:47:03', '2024-05-10 09:47:03', NULL, NULL),
(57, 1, 'Desktop on Windows', '2024-05-10 16:26:25', '2024-05-10 16:26:25', NULL, NULL),
(58, 1, 'Desktop on Windows', '2024-05-10 18:31:18', '2024-05-10 18:31:18', NULL, NULL),
(59, 1, 'Desktop on Windows', '2024-05-10 19:52:14', '2024-05-10 19:52:14', NULL, NULL),
(60, 1, 'Desktop on Windows', '2024-05-11 10:50:23', '2024-05-11 10:50:23', NULL, NULL),
(61, 1, 'Desktop on Windows', '2024-05-11 12:41:00', '2024-05-11 12:41:00', NULL, NULL),
(62, 1, 'Desktop on Windows', '2024-05-11 16:10:56', '2024-05-11 16:10:56', NULL, NULL),
(63, 1, 'Desktop on Windows', '2024-05-11 16:12:19', '2024-05-11 16:12:19', NULL, NULL),
(64, 1, 'Desktop on Windows', '2024-05-11 16:14:39', '2024-05-11 16:14:39', NULL, NULL),
(65, 1, 'Desktop on Windows', '2024-05-11 16:29:55', '2024-05-11 16:29:55', NULL, NULL),
(66, 1, 'Desktop on Windows', '2024-05-11 16:30:24', '2024-05-11 16:30:24', NULL, NULL),
(67, 1, 'Desktop on Windows', '2024-05-13 13:07:13', '2024-05-13 13:07:13', NULL, NULL),
(68, 1, 'Desktop on Windows', '2024-05-13 13:56:23', '2024-05-13 13:56:23', NULL, NULL),
(69, 1, 'Desktop on Windows', '2024-05-13 14:30:49', '2024-05-13 14:30:49', NULL, NULL),
(74, 3, 'Desktop on Windows', '2024-05-13 21:03:58', '2024-05-13 21:03:58', NULL, NULL),
(75, 3, 'Desktop on Windows', '2024-05-13 21:06:06', '2024-05-13 21:06:06', NULL, NULL),
(76, 3, 'Desktop on Windows', '2024-05-13 21:06:14', '2024-05-13 21:06:14', NULL, NULL),
(78, 8, 'Desktop on Windows', '2024-05-13 21:07:33', '2024-05-13 21:07:33', NULL, NULL),
(79, 3, 'Desktop on Windows', '2024-05-13 21:14:21', '2024-05-13 21:14:21', NULL, NULL),
(80, 1, 'Desktop on Windows', '2024-05-13 21:14:40', '2024-05-13 21:14:40', NULL, NULL),
(81, 1, 'Desktop on Windows', '2024-05-13 21:19:13', '2024-05-13 21:19:13', NULL, NULL),
(82, 1, 'Desktop on Windows', '2024-05-13 21:21:22', '2024-05-13 21:21:22', NULL, NULL),
(83, 1, 'Desktop on Windows', '2024-05-13 21:23:30', '2024-05-13 21:23:30', NULL, NULL),
(84, 1, 'Desktop on Windows', '2024-05-13 21:30:25', '2024-05-13 21:30:25', NULL, NULL),
(85, 1, 'Desktop on Windows', '2024-05-14 19:35:22', '2024-05-14 19:35:22', NULL, NULL),
(86, 1, 'Desktop on Windows', '2024-05-15 06:30:44', '2024-05-15 06:30:44', NULL, NULL),
(87, 1, 'Desktop on Windows', '2024-05-15 13:33:01', '2024-05-15 13:33:01', NULL, NULL),
(88, 1, 'Desktop on Windows', '2024-05-15 14:15:17', '2024-05-15 14:15:17', NULL, NULL),
(89, 1, 'Desktop on Windows', '2024-05-17 09:22:24', '2024-05-17 09:22:24', NULL, NULL),
(90, 2, 'Desktop on Windows', '2024-05-17 10:20:02', '2024-05-17 10:20:02', NULL, NULL),
(91, 2, 'Desktop on Windows', '2024-05-17 20:32:13', '2024-05-17 20:32:13', NULL, NULL),
(92, 1, 'Desktop on Windows', '2024-05-17 20:32:25', '2024-05-17 20:32:25', NULL, NULL),
(93, 1, 'Desktop on Windows', '2024-05-18 05:43:02', '2024-05-18 05:43:02', NULL, NULL),
(94, 1, 'Desktop on Windows', '2024-05-18 06:24:45', '2024-05-18 06:24:45', NULL, NULL),
(95, 1, 'Desktop on Windows', '2024-05-18 08:36:24', '2024-05-18 08:36:24', NULL, NULL),
(96, 2, 'Desktop on Windows', '2024-05-18 08:36:33', '2024-05-18 08:36:33', NULL, NULL),
(97, 3, 'Desktop on Windows', '2024-05-18 08:39:08', '2024-05-18 08:39:08', NULL, NULL),
(98, 1, 'Desktop on Windows', '2024-05-18 08:58:40', '2024-05-18 08:58:40', NULL, NULL),
(99, 3, 'Desktop on Windows', '2024-05-18 09:04:30', '2024-05-18 09:04:30', NULL, NULL),
(100, 2, 'Desktop on Windows', '2024-05-18 09:39:17', '2024-05-18 09:39:17', NULL, NULL),
(101, 3, 'Desktop on Windows', '2024-05-18 10:38:09', '2024-05-18 10:38:09', NULL, NULL),
(102, 3, 'Desktop on Windows', '2024-05-18 21:38:33', '2024-05-18 21:38:33', NULL, NULL),
(103, 3, 'Desktop on Windows', '2024-05-19 12:09:22', '2024-05-19 12:09:22', NULL, NULL),
(104, 3, 'Desktop on Windows', '2024-05-19 17:54:48', '2024-05-19 17:54:48', NULL, NULL),
(105, 3, 'Desktop on Windows', '2024-05-19 17:57:09', '2024-05-19 17:57:09', NULL, NULL),
(106, 3, 'Desktop on Windows', '2024-05-19 17:59:40', '2024-05-19 17:59:40', NULL, NULL),
(107, 1, 'Desktop on Windows', '2024-05-19 17:59:50', '2024-05-19 17:59:50', NULL, NULL),
(108, 1, 'Desktop on Windows', '2024-05-19 18:05:09', '2024-05-19 18:05:09', NULL, NULL),
(109, 3, 'Desktop on Windows', '2024-05-19 18:22:50', '2024-05-19 18:22:50', NULL, NULL),
(110, 3, 'Android (Mobile)', '2024-05-19 21:16:33', '2024-05-19 21:16:33', NULL, NULL),
(111, 1, 'Desktop on Windows', '2024-05-20 09:05:42', '2024-05-20 09:05:42', NULL, NULL),
(112, 1, 'Desktop on Windows', '2024-05-20 14:03:08', '2024-05-20 14:03:08', NULL, NULL),
(113, 1, 'Desktop on Windows', '2024-05-20 15:44:56', '2024-05-20 15:44:56', NULL, NULL),
(114, 1, 'Desktop on Windows', '2024-05-20 19:21:37', '2024-05-20 19:21:37', NULL, NULL),
(115, 1, 'Desktop on Windows', '2024-05-21 12:27:17', '2024-05-21 12:27:17', NULL, NULL),
(116, 1, 'Desktop on Windows', '2024-05-22 07:24:04', '2024-05-22 07:24:04', NULL, NULL),
(117, 1, 'Desktop on Windows', '2024-05-22 10:40:59', '2024-05-22 10:40:59', NULL, NULL),
(118, 1, 'Desktop on Windows', '2024-05-22 13:22:56', '2024-05-22 13:22:56', NULL, NULL),
(119, 3, 'Desktop on Windows', '2024-05-22 15:03:50', '2024-05-22 15:03:50', NULL, NULL),
(120, 3, 'Desktop on Windows', '2024-05-22 15:04:30', '2024-05-22 15:04:30', NULL, NULL),
(121, 1, 'Desktop on Windows', '2024-05-22 18:09:55', '2024-05-22 18:09:55', NULL, NULL),
(122, 1, 'Desktop on Windows', '2024-05-22 23:53:50', '2024-05-22 23:53:50', NULL, NULL),
(123, 1, 'Desktop on Windows', '2024-05-23 10:31:25', '2024-05-23 10:31:25', NULL, NULL),
(124, 1, 'Desktop on Windows', '2024-05-24 09:30:16', '2024-05-24 09:30:16', NULL, NULL),
(125, 1, 'Desktop on Windows', '2024-05-24 11:11:04', '2024-05-24 11:11:04', NULL, NULL),
(126, 1, 'Desktop on Windows', '2024-05-24 15:37:18', '2024-05-24 15:37:18', NULL, NULL),
(127, 1, 'Desktop on Windows', '2024-05-25 07:07:44', '2024-05-25 07:07:44', NULL, NULL),
(128, 1, 'Desktop on Windows', '2024-05-25 07:09:08', '2024-05-25 07:09:08', NULL, NULL),
(129, 1, 'Desktop on Windows', '2024-05-25 07:23:34', '2024-05-25 07:23:34', NULL, NULL),
(130, 1, 'Desktop on Windows', '2024-05-25 07:33:24', '2024-05-25 07:33:24', NULL, NULL),
(131, 2, 'Desktop on Windows', '2024-05-25 07:33:40', '2024-05-25 07:33:40', NULL, NULL),
(132, 1, 'Desktop on Windows', '2024-05-25 09:01:57', '2024-05-25 09:01:57', NULL, NULL),
(133, 1, 'Desktop on Windows', '2024-05-25 11:43:08', '2024-05-25 11:43:08', NULL, NULL),
(134, 3, 'Desktop on Windows', '2024-05-25 15:29:01', '2024-05-25 15:29:01', NULL, NULL),
(135, 1, 'Desktop on Windows', '2024-05-25 15:45:31', '2024-05-25 15:45:31', NULL, NULL),
(136, 1, 'Desktop on Windows', '2024-05-26 13:22:59', '2024-05-26 13:22:59', NULL, NULL),
(137, 1, 'Desktop on Windows', '2024-05-26 20:01:11', '2024-05-26 20:01:11', NULL, NULL),
(138, 1, 'Desktop on Windows', '2024-05-26 21:04:53', '2024-05-26 21:04:53', NULL, NULL),
(139, 1, 'Desktop on Windows', '2024-05-27 07:18:35', '2024-05-27 07:18:35', NULL, NULL),
(140, 1, 'Desktop on Windows', '2024-05-27 11:03:26', '2024-05-27 11:03:26', NULL, NULL),
(141, 1, 'Desktop on Windows', '2024-05-27 11:31:42', '2024-05-27 11:31:42', NULL, NULL),
(142, 1, 'Desktop on Windows', '2024-05-27 20:34:46', '2024-05-27 20:34:46', NULL, NULL),
(143, 1, 'Desktop on Windows', '2024-05-29 19:54:48', '2024-05-29 19:54:48', NULL, NULL),
(144, 3, 'Desktop on Windows', '2024-05-30 08:17:19', '2024-05-30 08:17:19', NULL, NULL),
(145, 3, 'Desktop on Windows', '2024-05-30 16:13:42', '2024-05-30 16:13:42', NULL, NULL),
(146, 1, 'Desktop on Windows', '2024-05-30 16:13:53', '2024-05-30 16:13:53', NULL, NULL),
(147, 1, 'Desktop on Windows', '2024-05-30 19:12:32', '2024-05-30 19:12:32', NULL, NULL),
(148, 1, 'Desktop on Windows', '2024-05-31 09:34:32', '2024-05-31 09:34:32', NULL, NULL),
(149, 1, 'Desktop on Windows', '2024-05-31 09:51:01', '2024-05-31 09:51:01', NULL, NULL),
(150, 1, 'Desktop on Windows', '2024-05-31 13:54:20', '2024-05-31 13:54:20', NULL, NULL),
(151, 1, 'Desktop on Windows', '2024-05-31 18:01:55', '2024-05-31 18:01:55', NULL, NULL),
(152, 1, 'Desktop on Windows', '2024-06-01 16:42:15', '2024-06-01 16:42:15', NULL, NULL),
(153, 1, 'Desktop on Windows', '2024-06-08 16:49:10', '2024-06-08 16:49:10', NULL, NULL),
(154, 1, 'Desktop on Windows', '2024-06-09 07:51:22', '2024-06-09 07:51:22', NULL, NULL),
(155, 1, 'Desktop on Windows', '2024-06-09 09:10:04', '2024-06-09 09:10:04', NULL, NULL),
(156, 1, 'Desktop on Windows', '2024-06-09 16:19:01', '2024-06-09 16:19:01', NULL, NULL),
(157, 1, 'Android (Mobile)', '2024-06-09 20:01:27', '2024-06-09 20:01:27', NULL, NULL),
(158, 1, 'Desktop on Windows', '2024-06-09 21:22:58', '2024-06-09 21:22:58', NULL, NULL),
(159, 1, 'Desktop on Windows', '2024-06-09 21:40:03', '2024-06-09 21:40:03', NULL, NULL),
(160, 3, 'Desktop on Windows', '2024-06-09 21:40:29', '2024-06-09 21:40:29', NULL, NULL),
(161, 3, 'Desktop on Windows', '2024-06-09 21:43:57', '2024-06-09 21:43:57', NULL, NULL),
(162, 1, 'Desktop on Windows', '2024-06-09 22:57:43', '2024-06-09 22:57:43', NULL, NULL),
(163, 1, 'Desktop on Windows', '2024-06-10 08:46:08', '2024-06-10 08:46:08', NULL, NULL),
(164, 1, 'Desktop on Windows', '2024-06-10 14:44:41', '2024-06-10 14:44:41', NULL, NULL),
(165, 1, 'Desktop on Windows', '2024-06-10 16:47:08', '2024-06-10 16:47:08', NULL, NULL),
(166, 3, 'Desktop on Windows', '2024-06-10 16:47:31', '2024-06-10 16:47:31', NULL, NULL),
(167, 3, 'Desktop on Windows', '2024-06-11 15:08:27', '2024-06-11 15:08:27', NULL, NULL),
(168, 3, 'Desktop on Windows', '2024-06-11 15:15:20', '2024-06-11 15:15:20', NULL, NULL),
(169, 3, 'Desktop on Windows', '2024-06-11 15:17:50', '2024-06-11 15:17:50', NULL, NULL),
(170, 3, 'iPhone (Mobile)', '2024-06-11 15:18:23', '2024-06-11 15:18:23', NULL, NULL),
(171, 1, 'Desktop on Windows', '2024-06-11 18:52:30', '2024-06-11 18:52:30', NULL, NULL),
(172, 1, 'Desktop on Windows', '2024-06-12 08:45:28', '2024-06-12 08:45:28', NULL, NULL),
(173, 3, 'Desktop on Windows', '2024-06-12 11:17:40', '2024-06-12 11:17:40', NULL, NULL),
(174, 2, 'Desktop on Windows', '2024-06-12 12:38:58', '2024-06-12 12:38:58', NULL, NULL),
(175, 2, 'Desktop on Windows', '2024-06-12 13:03:58', '2024-06-12 13:03:58', NULL, NULL),
(176, 1, 'Desktop on Windows', '2024-06-12 13:04:11', '2024-06-12 13:04:11', NULL, NULL),
(177, 1, 'Desktop on Windows', '2024-06-12 17:14:03', '2024-06-12 17:14:03', NULL, NULL),
(178, 1, 'Desktop on Windows', '2024-06-12 18:30:47', '2024-06-12 18:30:47', NULL, NULL),
(179, 1, 'Desktop on Windows', '2024-06-13 08:04:08', '2024-06-13 08:04:08', NULL, NULL),
(180, 1, 'Desktop on Windows', '2024-06-13 08:18:42', '2024-06-13 08:18:42', NULL, NULL),
(181, 1, 'Desktop on Windows', '2024-06-13 08:29:11', '2024-06-13 08:29:11', NULL, NULL),
(182, 1, 'Desktop on Windows', '2024-06-13 11:01:16', '2024-06-13 11:01:16', NULL, NULL),
(183, 1, 'Desktop on Windows', '2024-06-13 12:14:00', '2024-06-13 12:14:00', NULL, NULL),
(184, 1, 'Desktop on Windows', '2024-06-13 15:02:03', '2024-06-13 15:02:03', NULL, NULL),
(185, 1, 'Desktop on Windows', '2024-06-13 18:40:19', '2024-06-13 18:40:19', NULL, NULL),
(186, 1, 'Desktop on Windows', '2024-06-13 23:28:58', '2024-06-13 23:28:58', NULL, NULL),
(187, 1, 'Desktop on Windows', '2024-06-14 08:02:51', '2024-06-14 08:02:51', NULL, NULL),
(188, 1, 'Desktop on Windows', '2024-06-14 12:12:59', '2024-06-14 12:12:59', NULL, NULL),
(189, 3, 'Desktop on Windows', '2024-06-14 14:19:02', '2024-06-14 14:19:02', NULL, NULL),
(190, 1, 'Desktop on Windows', '2024-06-14 14:33:39', '2024-06-14 14:33:39', NULL, NULL),
(191, 1, 'Desktop on Windows', '2024-06-14 18:05:26', '2024-06-14 18:05:26', NULL, NULL),
(192, 1, 'Desktop on Windows', '2024-06-14 20:05:46', '2024-06-14 20:05:46', NULL, NULL),
(193, 1, 'Desktop on Windows', '2024-06-14 20:15:35', '2024-06-14 20:15:35', NULL, NULL),
(194, 1, 'Desktop on Windows', '2024-06-14 23:20:11', '2024-06-14 23:20:11', NULL, NULL),
(195, 1, 'Desktop on Windows', '2024-06-14 23:31:40', '2024-06-14 23:31:40', NULL, NULL),
(196, 3, 'Desktop on Windows', '2024-06-15 00:06:56', '2024-06-15 00:06:56', NULL, NULL),
(197, 2, 'Desktop on Windows', '2024-06-15 00:46:46', '2024-06-15 00:46:46', NULL, NULL),
(198, 2, 'Desktop on Windows', '2024-06-15 08:57:43', '2024-06-15 08:57:43', NULL, NULL),
(199, 3, 'iPhone (Mobile)', '2024-06-15 09:07:31', '2024-06-15 09:07:31', NULL, NULL),
(200, 2, 'iPhone (Mobile)', '2024-06-15 09:08:23', '2024-06-15 09:08:23', NULL, NULL),
(201, 3, 'Desktop on Windows', '2024-06-15 09:16:31', '2024-06-15 09:16:31', NULL, NULL),
(202, 2, 'Desktop on Windows', '2024-06-15 09:16:50', '2024-06-15 09:16:50', NULL, NULL),
(203, 2, 'Desktop on Windows', '2024-06-15 09:39:22', '2024-06-15 09:39:22', NULL, NULL),
(204, 3, 'Desktop on Windows', '2024-06-15 12:20:22', '2024-06-15 12:20:22', NULL, NULL),
(205, 1, 'Desktop on Windows', '2024-06-15 14:29:46', '2024-06-15 14:29:46', NULL, NULL),
(206, 2, 'Desktop on Windows', '2024-06-15 14:39:15', '2024-06-15 14:39:15', NULL, NULL),
(207, 1, 'Desktop on Windows', '2024-06-15 15:29:52', '2024-06-15 15:29:52', NULL, NULL),
(208, 1, 'Desktop on Windows', '2024-06-15 20:25:22', '2024-06-15 20:25:22', NULL, NULL),
(209, 2, 'Desktop on Windows', '2024-06-16 16:57:39', '2024-06-16 16:57:39', NULL, NULL),
(210, 3, 'Desktop on Windows', '2024-06-16 16:57:56', '2024-06-16 16:57:56', NULL, NULL),
(211, 2, 'Desktop on Windows', '2024-06-16 17:00:27', '2024-06-16 17:00:27', NULL, NULL),
(212, 3, 'Desktop on Windows', '2024-06-16 17:08:46', '2024-06-16 17:08:46', NULL, NULL),
(213, 1, 'Desktop on Windows', '2024-06-16 19:44:30', '2024-06-16 19:44:30', NULL, NULL),
(214, 2, 'Desktop on Windows', '2024-06-16 20:15:10', '2024-06-16 20:15:10', NULL, NULL),
(215, 1, 'Desktop on Windows', '2024-06-16 20:25:49', '2024-06-16 20:25:49', NULL, NULL),
(216, 2, 'Desktop on Windows', '2024-06-16 20:46:20', '2024-06-16 20:46:20', NULL, NULL),
(217, 1, 'Desktop on Windows', '2024-06-16 22:41:41', '2024-06-16 22:41:41', NULL, NULL),
(218, 2, 'Desktop on Windows', '2024-06-16 23:32:40', '2024-06-16 23:32:40', NULL, NULL),
(219, 1, 'Desktop on Windows', '2024-06-16 23:33:45', '2024-06-16 23:33:45', NULL, NULL),
(220, 2, 'Desktop on Windows', '2024-06-16 23:55:31', '2024-06-16 23:55:31', NULL, NULL),
(221, 2, 'Desktop on Windows', '2024-06-17 08:07:08', '2024-06-17 08:07:08', NULL, NULL),
(222, 1, 'Desktop (Unknown OS)', '2024-06-18 12:58:18', '2024-06-18 12:58:18', NULL, NULL),
(223, 1, 'Desktop (Unknown OS)', '2024-06-18 13:04:52', '2024-06-18 13:04:52', NULL, NULL),
(224, 1, 'Desktop (Unknown OS)', '2024-06-18 13:06:11', '2024-06-18 13:06:11', NULL, NULL),
(225, 1, 'Desktop on Windows', '2024-06-18 14:34:45', '2024-06-18 14:34:45', NULL, NULL),
(226, 1, 'Desktop (Unknown OS)', '2024-06-18 20:13:59', '2024-06-18 20:13:59', NULL, NULL),
(227, 1, 'Desktop (Unknown OS)', '2024-06-19 16:03:07', '2024-06-19 16:03:07', NULL, NULL),
(228, 1, 'Desktop on Windows', '2024-06-19 19:43:06', '2024-06-19 19:43:06', NULL, NULL),
(229, 3, 'Desktop on Windows', '2024-06-19 20:06:24', '2024-06-19 20:06:24', NULL, NULL),
(230, 1, 'Desktop on Windows', '2024-06-19 20:06:56', '2024-06-19 20:06:56', NULL, NULL),
(231, 1, 'Desktop (Unknown OS)', '2024-06-21 10:39:42', '2024-06-21 10:39:42', NULL, NULL),
(232, 1, 'Desktop on Windows', '2024-06-21 14:52:10', '2024-06-21 14:52:10', NULL, NULL),
(233, 3, 'Desktop on Windows', '2024-06-21 14:53:54', '2024-06-21 14:53:54', NULL, NULL),
(234, 3, 'Desktop on Windows', '2024-06-21 15:05:32', '2024-06-21 15:05:32', NULL, NULL),
(235, 9, 'Desktop on Windows', '2024-06-21 22:34:34', '2024-06-21 22:34:34', NULL, NULL),
(236, 2, 'Desktop on Windows', '2024-06-21 22:37:04', '2024-06-21 22:37:04', NULL, NULL),
(237, 9, 'Desktop on Windows', '2024-06-21 22:37:45', '2024-06-21 22:37:45', NULL, NULL),
(238, 2, 'Desktop on Windows', '2024-06-21 22:39:06', '2024-06-21 22:39:06', NULL, NULL),
(239, 1, 'Desktop on Windows', '2024-06-21 22:47:16', '2024-06-21 22:47:16', NULL, NULL),
(240, 1, 'Desktop (Unknown OS)', '2024-06-21 22:56:38', '2024-06-21 22:56:38', NULL, NULL),
(241, 3, 'Desktop on Windows', '2024-06-22 11:07:02', '2024-06-22 11:07:02', NULL, NULL),
(242, 9, 'Desktop on Windows', '2024-06-22 11:07:23', '2024-06-22 11:07:23', NULL, NULL),
(243, 3, 'Desktop on Windows', '2024-06-22 11:37:31', '2024-06-22 11:37:31', NULL, NULL),
(244, 1, 'Desktop on Windows', '2024-06-22 11:38:03', '2024-06-22 11:38:03', NULL, NULL),
(245, 1, 'Desktop on Windows', '2024-06-22 14:07:02', '2024-06-22 14:07:02', NULL, NULL),
(246, 1, 'Desktop on Windows', '2024-06-22 14:09:17', '2024-06-22 14:09:17', NULL, NULL),
(247, 1, 'Desktop on Windows', '2024-06-22 14:22:57', '2024-06-22 14:22:57', NULL, NULL),
(248, 3, 'Desktop on Windows', '2024-06-22 14:35:07', '2024-06-22 14:35:07', NULL, NULL),
(249, 3, 'Desktop on Windows', '2024-06-23 09:33:41', '2024-06-23 09:33:41', NULL, NULL),
(250, 2, 'Desktop on Windows', '2024-06-23 10:00:37', '2024-06-23 10:00:37', NULL, NULL),
(251, 1, 'Desktop on Windows', '2024-06-23 14:54:35', '2024-06-23 14:54:35', NULL, NULL),
(252, 2, 'Desktop on Windows', '2024-06-23 14:54:42', '2024-06-23 14:54:42', NULL, NULL),
(253, 2, 'Desktop on Windows', '2024-06-23 17:19:01', '2024-06-23 17:19:01', NULL, NULL),
(254, 0, 'Desktop on Windows', '2024-06-23 17:41:14', '2024-06-23 17:41:14', NULL, NULL),
(255, 0, 'Desktop on Windows', '2024-06-23 17:54:39', '2024-06-23 17:54:39', NULL, NULL),
(256, 1, 'Desktop on Windows', '2024-06-24 07:46:34', '2024-06-24 07:46:34', NULL, NULL),
(257, 1, 'Desktop on Windows', '2024-06-24 08:06:02', '2024-06-24 08:06:02', NULL, NULL),
(258, 2, 'Desktop on Windows', '2024-06-24 08:09:03', '2024-06-24 08:09:03', NULL, NULL),
(259, 1, 'Desktop on Windows', '2024-06-24 08:25:51', '2024-06-24 08:25:51', NULL, NULL),
(260, 1, 'Desktop on Windows', '2024-06-24 08:45:38', '2024-06-24 08:45:38', NULL, NULL),
(261, 2, 'Desktop on Windows', '2024-06-24 08:45:49', '2024-06-24 08:45:49', NULL, NULL),
(262, 1, 'Desktop on Windows', '2024-06-24 08:58:50', '2024-06-24 08:58:50', NULL, NULL),
(263, 1, 'Desktop on Windows', '2024-06-24 11:26:27', '2024-06-24 11:26:27', NULL, NULL),
(264, 2, 'Desktop on Windows', '2024-06-24 19:13:54', '2024-06-24 19:13:54', NULL, NULL),
(265, 1, 'Desktop on Windows', '2024-06-26 09:51:43', '2024-06-26 09:51:43', NULL, NULL),
(266, 1, 'Desktop on Windows', '2024-06-26 13:21:45', '2024-06-26 13:21:45', NULL, NULL),
(267, 1, 'Desktop on Windows', '2024-06-26 15:04:07', '2024-06-26 15:04:07', NULL, NULL),
(268, 3, 'Desktop on Windows', '2024-06-26 15:05:18', '2024-06-26 15:05:18', NULL, NULL),
(269, 1, 'Desktop on Windows', '2024-07-11 17:36:53', '2024-07-11 17:36:53', NULL, NULL),
(270, 1, 'Desktop on Windows', '2024-08-05 09:51:08', '2024-08-05 09:51:08', NULL, NULL),
(271, 2, 'Desktop on Windows', '2024-08-05 09:51:26', '2024-08-05 09:51:26', NULL, NULL),
(272, 1, 'Desktop on Windows', '2024-08-29 15:28:28', '2024-08-29 15:28:28', NULL, NULL),
(273, 1, 'Desktop on Windows', '2024-08-29 15:33:21', '2024-08-29 15:33:21', NULL, NULL),
(274, 1, 'Desktop on Windows', '2024-08-30 13:18:27', '2024-08-30 13:18:27', NULL, NULL),
(275, 1, 'Desktop on Windows', '2024-08-31 09:13:10', '2024-08-31 09:13:10', NULL, NULL),
(276, 1, 'Desktop on Windows', '2024-08-31 16:38:08', '2024-08-31 16:38:08', NULL, NULL),
(277, 1, 'Desktop on Windows', '2024-09-02 17:33:43', '2024-09-02 17:33:43', NULL, NULL),
(278, 1, 'Desktop on Windows', '2024-09-02 17:55:31', '2024-09-02 17:55:31', NULL, NULL),
(279, 1, 'Desktop on Windows', '2024-09-02 20:20:43', '2024-09-02 20:20:43', NULL, NULL),
(280, 1, 'Desktop on Windows', '2024-09-03 08:12:16', '2024-09-03 08:12:16', NULL, NULL),
(281, 2, 'Desktop on Windows', '2024-09-03 18:25:12', '2024-09-03 18:25:12', NULL, NULL),
(282, 1, 'Desktop on Windows', '2024-09-03 18:25:22', '2024-09-03 18:25:22', NULL, NULL),
(283, 1, 'Desktop on Windows', '2024-09-03 18:59:48', '2024-09-03 18:59:48', NULL, NULL),
(284, 1, 'Desktop on Windows', '2024-09-03 22:01:31', '2024-09-03 22:01:31', NULL, NULL),
(285, 1, 'Desktop on Windows', '2024-09-04 07:54:57', '2024-09-04 07:54:57', NULL, NULL),
(286, 1, 'Desktop on Windows', '2024-09-04 18:39:48', '2024-09-04 18:39:48', NULL, NULL),
(287, 1, 'Desktop on Windows', '2024-09-05 10:22:19', '2024-09-05 10:22:19', NULL, NULL),
(288, 1, 'Desktop on Windows', '2024-09-05 22:37:39', '2024-09-05 22:37:39', NULL, NULL),
(289, 1, 'Desktop on Windows', '2024-09-10 06:39:32', '2024-09-10 06:39:32', NULL, NULL),
(290, 1, 'Desktop on Windows', '2024-09-10 17:31:36', '2024-09-10 17:31:36', NULL, NULL),
(291, 1, 'Desktop on Windows', '2024-09-11 08:02:53', '2024-09-11 08:02:53', NULL, NULL),
(292, 1, 'Desktop on Windows', '2024-09-11 18:32:35', '2024-09-11 18:32:35', NULL, NULL),
(293, 1, 'Desktop on Windows', '2024-09-12 19:35:50', '2024-09-12 19:35:50', NULL, NULL),
(294, 1, 'Desktop on Windows', '2024-09-13 16:06:40', '2024-09-13 16:06:40', NULL, NULL),
(295, 1, 'Desktop on Windows', '2024-09-14 22:46:01', '2024-09-14 22:46:01', NULL, NULL),
(296, 1, 'Desktop on Windows', '2024-09-14 23:23:31', '2024-09-14 23:23:31', NULL, NULL),
(297, 1, 'Desktop on Windows', '2024-09-17 10:19:55', '2024-09-17 10:19:55', NULL, NULL),
(298, 1, 'Desktop on Windows', '2024-09-17 18:08:20', '2024-09-17 18:08:20', NULL, NULL),
(299, 1, 'Desktop on Windows', '2024-09-18 08:16:22', '2024-09-18 08:16:22', NULL, NULL),
(300, 1, 'Desktop on Windows', '2024-09-18 15:59:49', '2024-09-18 15:59:49', NULL, NULL),
(301, 1, 'Desktop on Windows', '2024-09-18 16:03:13', '2024-09-18 16:03:13', NULL, NULL),
(302, 1, 'Desktop on Windows', '2024-09-18 16:04:10', '2024-09-18 16:04:10', NULL, NULL),
(303, 1, 'Desktop on Windows', '2024-09-18 16:06:34', '2024-09-18 16:06:34', NULL, NULL),
(304, 1, 'Desktop on Windows', '2024-09-19 15:09:54', '2024-09-19 15:09:54', NULL, NULL),
(305, 1, 'Desktop on Windows', '2024-09-20 09:20:00', '2024-09-20 09:20:00', NULL, NULL),
(306, 1, 'Desktop on Windows', '2024-09-20 12:18:05', '2024-09-20 12:18:05', NULL, NULL),
(307, 1, 'Desktop on Windows', '2024-09-20 20:14:36', '2024-09-20 20:14:36', NULL, NULL),
(308, 1, 'Desktop on Windows', '2024-09-20 21:52:48', '2024-09-20 21:52:48', NULL, NULL),
(309, 1, 'Desktop on Windows', '2024-09-20 23:21:19', '2024-09-20 23:21:19', NULL, NULL),
(310, 3, 'Desktop on Windows', '2024-09-20 23:23:49', '2024-09-20 23:23:49', NULL, NULL),
(311, 3, 'Desktop on Windows', '2024-09-21 13:05:25', '2024-09-21 13:05:25', NULL, NULL),
(312, 1, 'Desktop on Windows', '2024-09-21 13:06:45', '2024-09-21 13:06:45', NULL, NULL),
(313, 1, 'Desktop on Windows', '2024-09-22 07:44:26', '2024-09-22 07:44:26', NULL, NULL),
(314, 1, 'Desktop on Windows', '2024-09-22 14:12:01', '2024-09-22 14:12:01', NULL, NULL),
(315, 1, 'Desktop on Windows', '2024-09-22 17:31:39', '2024-09-22 17:31:39', NULL, NULL),
(316, 1, 'Desktop on Windows', '2024-09-23 08:26:15', '2024-09-23 08:26:15', NULL, NULL),
(317, 1, 'Desktop on Windows', '2024-09-23 10:47:34', '2024-09-23 10:47:34', NULL, NULL),
(318, 1, 'Desktop on Windows', '2024-09-23 16:42:25', '2024-09-23 16:42:25', NULL, NULL),
(319, 1, 'Desktop on Windows', '2024-09-24 07:04:43', '2024-09-24 07:04:43', NULL, NULL),
(320, 1, 'Desktop on Windows', '2024-09-24 14:10:49', '2024-09-24 14:10:49', NULL, NULL),
(321, 1, 'Desktop on Windows', '2024-09-25 11:42:48', '2024-09-25 11:42:48', NULL, NULL),
(322, 2, 'Desktop on Windows', '2024-09-25 11:46:13', '2024-09-25 11:46:13', NULL, NULL),
(323, 1, 'Desktop on Windows', '2024-09-25 11:46:23', '2024-09-25 11:46:23', NULL, NULL),
(324, 1, 'Desktop on Windows', '2024-09-26 17:56:13', '2024-09-26 17:56:13', NULL, NULL),
(325, 1, 'Desktop on Windows', '2024-09-26 18:05:36', '2024-09-26 18:05:36', NULL, NULL),
(326, 1, 'Desktop on Windows', '2024-09-26 21:15:49', '2024-09-26 21:15:49', NULL, NULL),
(327, 1, 'Desktop on Windows', '2024-09-27 07:12:22', '2024-09-27 07:12:22', NULL, NULL),
(328, 1, 'Desktop on Windows', '2024-09-28 08:49:24', '2024-09-28 08:49:24', NULL, NULL),
(329, 1, 'Desktop on Windows', '2024-09-28 13:28:11', '2024-09-28 13:28:11', NULL, NULL),
(330, 1, 'Desktop on Windows', '2024-10-08 11:50:57', '2024-10-08 11:50:57', NULL, NULL),
(331, 1, 'Desktop on Windows', '2024-10-08 11:55:50', '2024-10-08 11:55:50', NULL, NULL),
(332, 1, 'Desktop on Windows', '2024-10-08 13:04:43', '2024-10-08 13:04:43', NULL, NULL),
(333, 1, 'Desktop on Windows', '2024-10-08 13:10:08', '2024-10-08 13:10:08', NULL, NULL),
(334, 1, 'Desktop on Windows', '2024-10-09 10:59:16', '2024-10-09 10:59:16', NULL, NULL),
(335, 1, 'Desktop on Windows', '2024-10-09 15:25:46', '2024-10-09 15:25:46', NULL, NULL),
(336, 1, 'Desktop on Windows', '2024-10-10 12:59:16', '2024-10-10 12:59:16', NULL, NULL),
(337, 1, 'Desktop on Windows', '2024-10-10 16:15:51', '2024-10-10 16:15:51', NULL, NULL),
(338, 3200010, 'Desktop on Macintosh', '2024-10-17 20:05:23', '2024-10-17 20:05:23', NULL, NULL),
(339, 1, 'Desktop on Macintosh', '2026-04-10 13:07:23', '2026-04-10 13:07:23', NULL, NULL),
(340, 1, 'Desktop on Macintosh', '2026-04-10 17:15:54', '2026-04-10 17:15:54', NULL, NULL),
(341, 1, 'Desktop on Macintosh', '2026-04-11 08:15:18', '2026-04-11 08:15:18', NULL, NULL),
(342, 1, 'Desktop on Macintosh', '2026-04-12 20:11:12', '2026-04-12 20:11:12', NULL, NULL),
(343, 1, 'Desktop on Macintosh', '2026-04-12 20:17:38', '2026-04-12 20:17:38', NULL, NULL),
(344, 1, 'Desktop on Macintosh', '2026-04-15 20:12:18', '2026-04-15 20:12:18', NULL, NULL),
(345, 1, 'Desktop on Macintosh', '2026-04-15 21:50:26', '2026-04-15 21:50:26', NULL, NULL),
(346, 1, 'Desktop on Macintosh', '2026-04-16 16:46:32', '2026-04-16 16:46:32', NULL, NULL),
(347, 1, 'Desktop on Macintosh', '2026-04-18 09:31:19', '2026-04-18 09:31:19', NULL, NULL),
(348, 1, 'Desktop on Macintosh', '2026-04-18 12:22:38', '2026-04-18 12:22:38', NULL, NULL),
(349, 1, 'Desktop on Macintosh', '2026-04-19 07:33:48', '2026-04-19 07:33:48', NULL, NULL),
(350, 1, 'Desktop on Macintosh', '2026-04-19 14:33:02', '2026-04-19 14:33:02', NULL, NULL),
(351, 1, 'Desktop on Macintosh', '2026-04-19 20:24:40', '2026-04-19 20:24:40', NULL, NULL),
(352, 1, 'Desktop on Macintosh', '2026-04-20 19:23:09', '2026-04-20 19:23:09', NULL, NULL),
(353, 1, 'Desktop on Macintosh', '2026-04-20 22:54:52', '2026-04-20 22:54:52', NULL, NULL),
(354, 1, 'Desktop on Macintosh', '2026-04-21 07:54:41', '2026-04-21 07:54:41', NULL, NULL),
(355, 1, 'Desktop on Macintosh', '2026-04-21 08:08:49', '2026-04-21 08:08:49', NULL, NULL),
(356, 1, 'Desktop on Linux', '2026-04-21 08:32:18', '2026-04-21 08:32:18', NULL, NULL),
(357, 1, 'Desktop on Linux', '2026-04-21 08:32:20', '2026-04-21 08:32:20', NULL, NULL),
(358, 1, 'Desktop on Macintosh', '2026-04-21 08:33:56', '2026-04-21 08:33:56', NULL, NULL),
(359, 1, 'Android (Mobile)', '2026-04-21 09:49:21', '2026-04-21 09:49:21', NULL, NULL),
(360, 1, 'Desktop on Windows', '2026-04-21 21:08:49', '2026-04-21 21:08:49', NULL, NULL),
(361, 1, 'Desktop on Macintosh', '2026-04-21 21:19:21', '2026-04-21 21:19:21', NULL, NULL),
(362, 1, 'Desktop on Macintosh', '2026-04-22 14:09:30', '2026-04-22 14:09:30', NULL, NULL),
(363, 1, 'Desktop on Windows', '2026-04-22 14:31:48', '2026-04-22 14:31:48', NULL, NULL),
(364, 1, 'Desktop on Windows', '2026-04-22 14:40:40', '2026-04-22 14:40:40', NULL, NULL),
(365, 1, 'Desktop on Macintosh', '2026-04-22 15:47:11', '2026-04-22 15:47:11', NULL, NULL),
(366, 1, 'Desktop on Macintosh', '2026-04-22 17:33:34', '2026-04-22 17:33:34', NULL, NULL),
(367, 1, 'Desktop on Macintosh', '2026-04-22 17:42:14', '2026-04-22 17:42:14', NULL, NULL),
(368, 1, 'Desktop on Macintosh', '2026-04-22 19:47:38', '2026-04-22 19:47:38', NULL, NULL),
(369, 1, 'Desktop on Macintosh', '2026-04-22 20:05:01', '2026-04-22 20:05:01', NULL, NULL),
(370, 1, 'Desktop on Macintosh', '2026-04-23 07:53:11', '2026-04-23 07:53:11', NULL, NULL),
(371, 1, 'Desktop on Macintosh', '2026-04-23 22:48:14', '2026-04-23 22:48:14', NULL, NULL),
(372, 1, 'Desktop on Macintosh', '2026-04-25 14:12:22', '2026-04-25 14:12:22', NULL, NULL),
(373, 1, 'Desktop on Macintosh', '2026-04-28 11:32:56', '2026-04-28 11:32:56', NULL, NULL),
(374, 1, 'Desktop on Macintosh', '2026-05-01 21:31:53', '2026-05-01 21:31:53', NULL, NULL),
(375, 1, 'Desktop on Macintosh', '2026-05-02 14:21:48', '2026-05-02 14:21:48', NULL, NULL),
(376, 1, 'Desktop on Macintosh', '2026-05-03 10:21:07', '2026-05-03 10:21:07', NULL, NULL),
(377, 1, 'Desktop on Macintosh', '2026-05-10 20:45:15', '2026-05-10 20:45:15', NULL, NULL),
(378, 1, 'Desktop on Macintosh', '2026-05-11 20:33:41', '2026-05-11 20:33:41', NULL, NULL),
(379, 1, 'Desktop on Macintosh', '2026-05-15 19:15:14', '2026-05-15 19:15:14', NULL, NULL),
(380, 1, 'Desktop on Macintosh', '2026-05-15 21:20:24', '2026-05-15 21:20:24', NULL, NULL),
(381, 1, 'Desktop on Macintosh', '2026-05-16 00:10:38', '2026-05-16 00:10:38', NULL, NULL),
(382, 1, 'Desktop on Macintosh', '2026-06-04 12:28:40', '2026-06-04 12:28:40', NULL, NULL),
(383, 1, 'Desktop on Macintosh', '2026-06-04 18:41:57', '2026-06-04 18:41:57', NULL, NULL),
(384, 1, 'Desktop on Macintosh', '2026-06-05 07:56:50', '2026-06-05 07:56:50', NULL, NULL),
(385, 1, 'Desktop on Macintosh', '2026-06-05 18:44:30', '2026-06-05 18:44:30', NULL, NULL),
(386, 1, 'Desktop on Macintosh', '2026-06-15 20:17:44', '2026-06-15 20:17:44', NULL, NULL),
(387, 1, 'Desktop on Macintosh', '2026-06-16 15:30:02', '2026-06-16 15:30:02', NULL, NULL),
(388, 1, 'Desktop on Macintosh', '2026-06-17 20:37:18', '2026-06-17 20:37:18', NULL, NULL),
(389, 1, 'Desktop on Macintosh', '2026-06-18 20:09:32', '2026-06-18 20:09:32', NULL, NULL),
(390, 1, 'Desktop on Macintosh', '2026-06-18 20:16:13', '2026-06-18 20:16:13', NULL, NULL),
(391, 1, 'Desktop on Macintosh', '2026-06-21 21:18:34', '2026-06-21 21:18:34', NULL, NULL),
(392, 1, 'Desktop on Macintosh', '2026-06-22 21:07:26', '2026-06-22 21:07:26', NULL, NULL),
(393, 1, 'Desktop on Macintosh', '2026-06-23 12:32:19', '2026-06-23 12:32:19', NULL, NULL),
(394, 1, 'Desktop on Macintosh', '2026-06-23 15:12:18', '2026-06-23 15:12:18', NULL, NULL),
(395, 1, 'Desktop on Macintosh', '2026-06-23 19:40:31', '2026-06-23 19:40:31', NULL, NULL),
(396, 1, 'Desktop on Macintosh', '2026-06-24 20:09:26', '2026-06-24 20:09:26', NULL, NULL),
(397, 1, 'Desktop on Macintosh', '2026-06-25 13:38:55', '2026-06-25 13:38:55', NULL, NULL),
(398, 1, 'Desktop on Macintosh', '2026-06-25 13:39:05', '2026-06-25 13:39:05', NULL, NULL),
(399, 1, 'Desktop on Macintosh', '2026-07-01 18:28:59', '2026-07-01 18:28:59', NULL, NULL),
(400, 1, 'Desktop on Macintosh', '2026-07-02 13:21:01', '2026-07-02 13:21:01', NULL, NULL),
(401, 1, 'Desktop on Macintosh', '2026-07-02 14:51:32', '2026-07-02 14:51:32', NULL, NULL),
(402, 1, 'Desktop on Macintosh', '2026-07-02 17:32:51', '2026-07-02 17:32:51', NULL, NULL),
(403, 1, 'Desktop on Macintosh', '2026-07-02 19:27:23', '2026-07-02 19:27:23', NULL, NULL),
(404, 1, 'Desktop on Macintosh', '2026-07-02 19:59:28', '2026-07-02 19:59:28', NULL, NULL),
(405, 1, 'Desktop on Macintosh', '2026-07-09 19:55:50', '2026-07-09 19:55:50', NULL, NULL),
(406, 1, 'Desktop on Macintosh', '2026-07-10 18:25:43', '2026-07-10 18:25:43', NULL, NULL),
(407, 1, 'Desktop on Macintosh', '2026-07-11 12:18:54', '2026-07-11 12:18:54', NULL, NULL),
(408, 1, 'Desktop on Macintosh', '2026-07-11 15:22:55', '2026-07-11 15:22:55', NULL, NULL),
(409, 1, 'Desktop on Macintosh', '2026-07-12 14:20:11', '2026-07-12 14:20:11', NULL, NULL),
(410, 1, 'Desktop on Macintosh', '2026-07-12 16:29:17', '2026-07-12 16:29:17', NULL, NULL),
(411, 1, 'Desktop on Macintosh', '2026-07-12 20:23:04', '2026-07-12 20:23:04', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `login_histories_history`
--

CREATE TABLE `login_histories_history` (
  `id_history` int UNSIGNED NOT NULL,
  `id` bigint UNSIGNED NOT NULL,
  `id_user` bigint UNSIGNED NOT NULL,
  `device_type` varchar(35) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `updated_by` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `updated_by` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`, `created_at`, `updated_at`, `deleted_at`, `updated_by`) VALUES
(1, '2014_10_12_100000_create_password_resets_table', 1, NULL, NULL, NULL, NULL),
(2, '2019_08_19_000000_create_failed_jobs_table', 1, NULL, NULL, NULL, NULL),
(3, '2019_12_14_000001_create_personal_access_tokens_table', 1, NULL, NULL, NULL, NULL),
(4, '2024_01_27_164100_create_faculties_table', 1, NULL, NULL, NULL, NULL),
(5, '2024_01_27_164108_create_majors_table', 1, NULL, NULL, NULL, NULL),
(6, '2024_01_29_163913_create_institutions_table', 1, NULL, NULL, NULL, NULL),
(7, '2024_01_29_163946_create_languages_table', 1, NULL, NULL, NULL, NULL),
(8, '2024_01_29_164021_create_categories_table', 1, NULL, NULL, NULL, NULL),
(9, '2024_01_29_164025_create_users_table', 1, NULL, NULL, NULL, NULL),
(10, '2024_01_29_170452_create_books_table', 1, NULL, NULL, NULL, NULL),
(11, '2024_01_29_171541_create_book_moves_table', 1, NULL, NULL, NULL, NULL),
(12, '2024_01_29_172044_create_comments_table', 1, NULL, NULL, NULL, NULL),
(13, '2024_02_01_023838_create_wish_lists_table', 1, NULL, NULL, NULL, NULL),
(14, '2024_02_25_110659_create_login_histories_table', 1, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `operations`
--

CREATE TABLE `operations` (
  `id` int NOT NULL,
  `no_kamar` int NOT NULL,
  `id_user` int NOT NULL,
  `id_petugas` int NOT NULL,
  `status` varchar(11) NOT NULL,
  `keterangan` text,
  `tgl_perubahan` datetime NOT NULL,
  `created_at` date DEFAULT NULL,
  `updated_at` date DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `updated_by` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `operations`
--

INSERT INTO `operations` (`id`, `no_kamar`, `id_user`, `id_petugas`, `status`, `keterangan`, `tgl_perubahan`, `created_at`, `updated_at`, `deleted_at`, `updated_by`) VALUES
(1, 1, 2, 1, '0', NULL, '2023-12-02 05:12:42', NULL, NULL, NULL, NULL),
(2, 1, 2, 1, '0', NULL, '2023-12-09 08:12:17', NULL, NULL, NULL, NULL),
(3, 1, 2, 1, '0', NULL, '2023-12-09 08:12:02', NULL, NULL, NULL, NULL),
(4, 1, 2, 1, '0', NULL, '2023-12-09 08:12:08', NULL, NULL, NULL, NULL),
(5, 1, 2, 2, '0', NULL, '2023-12-09 08:12:47', NULL, NULL, NULL, NULL),
(6, 3, 2, 1, '0', 'Semua sudah bersih', '2023-12-09 08:12:57', NULL, NULL, NULL, NULL),
(7, 5, 2, 1, '0', 'sudah diperbaiki', '2023-12-09 08:12:06', NULL, NULL, NULL, NULL),
(8, 4, 2, 2, '0', 'Semua sudah diperbaiki', '2023-12-09 08:12:14', NULL, NULL, NULL, NULL),
(9, 2, 2, 1, '0', 'Kotor banget, udh dibersihkan', '2023-12-11 03:12:54', NULL, NULL, NULL, NULL),
(10, 1, 2, 2, '0', 'Butuh perbaikian wastafel', '2023-12-11 03:12:34', NULL, NULL, NULL, NULL),
(11, 2, 2, 2, '0', 'test', '2023-12-12 09:12:36', NULL, NULL, NULL, NULL),
(12, 5, 2, 2, '0', 'Pembersihan berhasil', '2023-12-12 02:12:47', NULL, NULL, NULL, NULL),
(13, 13, 2, 2, '0', 'kamar sudah bersih', '2023-12-15 12:12:33', NULL, NULL, NULL, NULL),
(14, 13, 2, 2, '0', 'Kamar sudah dibersihkan', '2023-12-15 02:12:15', NULL, NULL, NULL, NULL),
(15, 12, 2, 1, 'Available', 'Kamar yg rusak udah diperbaiki, naikin gajinya bos', '2023-12-15 03:12:46', NULL, NULL, NULL, NULL),
(16, 15, 2, 2, 'Available', '2024-04-06 07:04:55', '0000-00-00 00:00:00', NULL, NULL, NULL, NULL),
(17, 15, 2, 2, 'Available', '2024-04-06 08:04:41', '0000-00-00 00:00:00', NULL, NULL, NULL, NULL),
(18, 26, 1, 2, 'Available', '2024-04-11 03:04:15', '0000-00-00 00:00:00', NULL, NULL, NULL, NULL),
(19, 22, 2, 2, 'Available', 'Test', '2024-06-16 08:06:54', NULL, NULL, NULL, NULL),
(20, 1, 2, 2, 'Available', '', '2024-06-17 10:06:50', NULL, NULL, NULL, NULL),
(21, 3, 2, 1, 'Available', '', '2024-06-17 10:06:00', NULL, NULL, NULL, NULL),
(22, 25, 2, 2, 'Available', '', '2024-06-17 10:06:40', NULL, NULL, NULL, NULL),
(23, 26, 2, 2, 'Available', '', '2024-06-21 10:06:21', NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `ot_clicks`
--

CREATE TABLE `ot_clicks` (
  `id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `page_id` int NOT NULL,
  `created_at` datetime NOT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `updated_by` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `ot_clicks`
--

INSERT INTO `ot_clicks` (`id`, `user_id`, `page_id`, `created_at`, `deleted_at`, `updated_by`) VALUES
(1, NULL, 7, '2024-09-17 00:00:00', NULL, NULL),
(2, NULL, 8, '2024-09-17 00:00:00', NULL, NULL),
(3, 1, 9, '2024-09-17 00:00:00', NULL, NULL),
(4, 1, 10, '2024-09-17 00:00:00', NULL, NULL),
(5, 1, 11, '2024-09-17 00:00:00', NULL, NULL),
(6, 1, 12, '2024-09-17 00:00:00', NULL, NULL),
(7, 1, 12, '2024-09-17 00:00:00', NULL, NULL),
(8, 1, 12, '2024-09-17 00:00:00', NULL, NULL),
(9, 1, 9, '2024-09-17 00:00:00', NULL, NULL),
(10, 1, 9, '2024-09-17 00:00:00', NULL, NULL),
(11, 1, 9, '2024-09-17 00:00:00', NULL, NULL),
(12, 1, 9, '2024-09-17 00:00:00', NULL, NULL),
(13, 1, 13, '2024-09-17 10:35:44', NULL, NULL),
(14, 1, 13, '2024-09-17 10:53:27', NULL, NULL),
(15, 1, 13, '2024-09-17 10:54:35', NULL, NULL),
(16, 1, 14, '2024-09-17 10:54:43', NULL, NULL),
(17, 1, 14, '2024-09-17 10:57:15', NULL, NULL),
(18, 1, 14, '2024-09-17 10:59:38', NULL, NULL),
(19, 1, 14, '2024-09-17 11:02:38', NULL, NULL),
(20, 1, 14, '2024-09-17 11:03:21', NULL, NULL),
(21, 1, 14, '2024-09-17 11:04:00', NULL, NULL),
(22, 1, 14, '2024-09-17 11:04:03', NULL, NULL),
(23, 1, 14, '2024-09-17 11:04:21', NULL, NULL),
(24, 1, 14, '2024-09-17 11:04:23', NULL, NULL),
(25, 1, 14, '2024-09-17 11:04:30', NULL, NULL),
(26, 1, 14, '2024-09-17 11:04:36', NULL, NULL),
(27, 1, 14, '2024-09-17 11:04:39', NULL, NULL),
(28, 1, 15, '2024-09-17 11:06:52', NULL, NULL),
(29, 1, 16, '2024-09-17 11:06:54', NULL, NULL),
(30, 1, 16, '2024-09-17 11:07:50', NULL, NULL),
(31, 1, 14, '2024-09-17 11:07:55', NULL, NULL),
(32, 1, 15, '2024-09-17 12:00:38', NULL, NULL),
(33, 1, 15, '2024-09-17 12:01:25', NULL, NULL),
(34, 1, 17, '2024-09-17 12:04:32', NULL, NULL),
(35, 1, 17, '2024-09-17 12:05:26', NULL, NULL),
(36, 1, 17, '2024-09-17 12:05:32', NULL, NULL),
(37, 1, 18, '2024-09-17 12:07:01', NULL, NULL),
(38, 1, 15, '2024-09-17 12:09:33', NULL, NULL),
(39, 1, 19, '2024-09-17 12:11:54', NULL, NULL),
(40, 1, 15, '2024-09-17 12:12:08', NULL, NULL),
(41, NULL, 20, '2024-09-17 17:56:18', NULL, NULL),
(42, NULL, 20, '2024-09-17 17:58:47', NULL, NULL),
(43, NULL, 21, '2024-09-17 18:00:12', NULL, NULL),
(44, NULL, 22, '2024-09-17 18:00:16', NULL, NULL),
(45, NULL, 20, '2024-09-17 18:03:59', NULL, NULL),
(46, NULL, 20, '2024-09-17 18:05:16', NULL, NULL),
(47, NULL, 20, '2024-09-17 18:06:48', NULL, NULL),
(48, NULL, 20, '2024-09-17 18:06:49', NULL, NULL),
(49, NULL, 20, '2024-09-17 18:07:26', NULL, NULL),
(50, NULL, 8, '2024-09-17 18:08:18', NULL, NULL),
(51, 1, 9, '2024-09-17 18:08:20', NULL, NULL),
(52, 1, 15, '2024-09-17 18:08:22', NULL, NULL),
(53, 1, 17, '2024-09-17 18:08:25', NULL, NULL),
(54, 1, 15, '2024-09-17 18:08:37', NULL, NULL),
(55, 1, 19, '2024-09-17 18:08:39', NULL, NULL),
(56, 1, 15, '2024-09-17 18:12:05', NULL, NULL),
(57, 1, 17, '2024-09-17 18:12:07', NULL, NULL),
(58, 1, 15, '2024-09-17 18:12:16', NULL, NULL),
(59, 1, 17, '2024-09-17 18:12:18', NULL, NULL),
(60, 1, 15, '2024-09-17 18:12:23', NULL, NULL),
(61, 1, 19, '2024-09-17 18:12:24', NULL, NULL),
(62, 1, 9, '2024-09-17 18:12:33', NULL, NULL),
(63, 1, 19, '2024-09-17 18:12:34', NULL, NULL),
(64, 1, 9, '2024-09-17 18:12:53', NULL, NULL),
(65, 1, 21, '2024-09-17 18:14:02', NULL, NULL),
(66, 1, 19, '2024-09-17 18:25:00', NULL, NULL),
(67, 1, 19, '2024-09-17 18:25:09', NULL, NULL),
(68, 1, 19, '2024-09-17 18:25:11', NULL, NULL),
(69, 1, 20, '2024-09-17 18:25:22', NULL, NULL),
(70, 1, 20, '2024-09-17 18:39:15', NULL, NULL),
(71, 1, 13, '2024-09-17 18:39:21', NULL, NULL),
(72, 1, 13, '2024-09-17 18:41:10', NULL, NULL),
(73, 1, 15, '2024-09-17 18:41:38', NULL, NULL),
(74, 1, 17, '2024-09-17 18:41:40', NULL, NULL),
(75, 1, 15, '2024-09-17 18:44:16', NULL, NULL),
(76, 1, 19, '2024-09-17 18:44:19', NULL, NULL),
(77, 1, 15, '2024-09-17 18:44:22', NULL, NULL),
(78, 1, 12, '2024-09-17 18:44:24', NULL, NULL),
(79, 1, 12, '2024-09-17 18:47:44', NULL, NULL),
(80, 1, 12, '2024-09-17 18:48:45', NULL, NULL),
(81, 1, 15, '2024-09-17 18:48:49', NULL, NULL),
(82, 1, 17, '2024-09-17 18:48:51', NULL, NULL),
(83, 1, 19, '2024-09-17 19:18:49', NULL, NULL),
(84, 1, 17, '2024-09-17 19:19:15', NULL, NULL),
(85, 1, 19, '2024-09-17 19:19:56', NULL, NULL),
(86, 1, 19, '2024-09-17 19:19:59', NULL, NULL),
(87, 1, 19, '2024-09-17 19:20:07', NULL, NULL),
(88, 1, 19, '2024-09-17 19:20:08', NULL, NULL),
(89, 1, 19, '2024-09-17 19:20:16', NULL, NULL),
(90, NULL, 20, '2024-09-18 08:15:42', NULL, NULL),
(91, NULL, 8, '2024-09-18 08:15:43', NULL, NULL),
(92, NULL, 8, '2024-09-18 08:15:53', NULL, NULL),
(93, 1, 9, '2024-09-18 08:16:22', NULL, NULL),
(94, 1, 15, '2024-09-18 08:17:08', NULL, NULL),
(95, 1, 17, '2024-09-18 08:17:10', NULL, NULL),
(96, 1, 12, '2024-09-18 08:17:12', NULL, NULL),
(97, 1, 12, '2024-09-18 08:17:46', NULL, NULL),
(98, 1, 12, '2024-09-18 08:20:28', NULL, NULL),
(99, 1, 12, '2024-09-18 08:23:34', NULL, NULL),
(100, 1, 12, '2024-09-18 08:24:13', NULL, NULL),
(101, 1, 12, '2024-09-18 08:30:50', NULL, NULL),
(102, 1, 12, '2024-09-18 08:34:18', NULL, NULL),
(103, 1, 12, '2024-09-18 08:36:34', NULL, NULL),
(104, 1, 12, '2024-09-18 08:37:16', NULL, NULL),
(105, 1, 12, '2024-09-18 08:40:18', NULL, NULL),
(106, 1, 12, '2024-09-18 08:40:21', NULL, NULL),
(107, 1, 12, '2024-09-18 08:41:11', NULL, NULL),
(108, 1, 12, '2024-09-18 08:52:26', NULL, NULL),
(109, 1, 12, '2024-09-18 08:52:34', NULL, NULL),
(110, 1, 12, '2024-09-18 08:53:05', NULL, NULL),
(111, 1, 12, '2024-09-18 08:53:06', NULL, NULL),
(112, 1, 12, '2024-09-18 08:53:09', NULL, NULL),
(113, 1, 12, '2024-09-18 08:53:10', NULL, NULL),
(114, 1, 12, '2024-09-18 08:53:27', NULL, NULL),
(115, 1, 12, '2024-09-18 08:53:29', NULL, NULL),
(116, 1, 12, '2024-09-18 08:53:30', NULL, NULL),
(117, 1, 12, '2024-09-18 08:53:51', NULL, NULL),
(118, 1, 12, '2024-09-18 08:54:10', NULL, NULL),
(119, 1, 12, '2024-09-18 08:54:19', NULL, NULL),
(120, 1, 12, '2024-09-18 08:54:41', NULL, NULL),
(121, 1, 12, '2024-09-18 08:55:31', NULL, NULL),
(122, 1, 12, '2024-09-18 08:55:31', NULL, NULL),
(123, 1, 12, '2024-09-18 08:56:57', NULL, NULL),
(124, 1, 12, '2024-09-18 09:05:36', NULL, NULL),
(125, 1, 12, '2024-09-18 09:09:48', NULL, NULL),
(126, 1, 12, '2024-09-18 09:09:52', NULL, NULL),
(127, 1, 12, '2024-09-18 09:11:00', NULL, NULL),
(128, 1, 12, '2024-09-18 09:14:33', NULL, NULL),
(129, 1, 12, '2024-09-18 09:14:36', NULL, NULL),
(130, 1, 12, '2024-09-18 09:14:52', NULL, NULL),
(131, 1, 12, '2024-09-18 09:20:16', NULL, NULL),
(132, 1, 12, '2024-09-18 09:26:58', NULL, NULL),
(133, 1, 12, '2024-09-18 09:27:15', NULL, NULL),
(134, 1, 12, '2024-09-18 09:27:19', NULL, NULL),
(135, 1, 12, '2024-09-18 09:28:26', NULL, NULL),
(136, 1, 12, '2024-09-18 09:28:30', NULL, NULL),
(137, 1, 12, '2024-09-18 09:28:32', NULL, NULL),
(138, 1, 12, '2024-09-18 09:28:35', NULL, NULL),
(139, 1, 12, '2024-09-18 09:28:39', NULL, NULL),
(140, 1, 12, '2024-09-18 09:28:47', NULL, NULL),
(141, 1, 12, '2024-09-18 09:28:54', NULL, NULL),
(142, 1, 12, '2024-09-18 09:29:11', NULL, NULL),
(143, 1, 12, '2024-09-18 09:46:34', NULL, NULL),
(144, 1, 12, '2024-09-18 09:46:37', NULL, NULL),
(145, 1, 12, '2024-09-18 09:49:16', NULL, NULL),
(146, 1, 12, '2024-09-18 09:49:41', NULL, NULL),
(147, 1, 12, '2024-09-18 09:49:45', NULL, NULL),
(148, 1, 12, '2024-09-18 09:50:36', NULL, NULL),
(149, 1, 12, '2024-09-18 09:51:25', NULL, NULL),
(150, 1, 12, '2024-09-18 09:54:25', NULL, NULL),
(151, 1, 12, '2024-09-18 09:54:35', NULL, NULL),
(152, 1, 15, '2024-09-18 10:18:34', NULL, NULL),
(153, 1, 23, '2024-09-18 10:18:39', NULL, NULL),
(154, 1, 23, '2024-09-18 10:18:54', NULL, NULL),
(155, 1, 23, '2024-09-18 10:19:08', NULL, NULL),
(156, 1, 23, '2024-09-18 10:19:13', NULL, NULL),
(157, 1, 23, '2024-09-18 10:27:05', NULL, NULL),
(158, 1, 23, '2024-09-18 10:27:32', NULL, NULL),
(159, 1, 23, '2024-09-18 10:28:08', NULL, NULL),
(160, 1, 23, '2024-09-18 10:28:34', NULL, NULL),
(161, 1, 23, '2024-09-18 10:28:40', NULL, NULL),
(162, 1, 23, '2024-09-18 10:40:13', NULL, NULL),
(163, 1, 23, '2024-09-18 10:40:23', NULL, NULL),
(164, 1, 23, '2024-09-18 11:17:35', NULL, NULL),
(165, 1, 23, '2024-09-18 11:17:45', NULL, NULL),
(166, 1, 23, '2024-09-18 11:21:09', NULL, NULL),
(167, 1, 23, '2024-09-18 11:21:15', NULL, NULL),
(168, 1, 9, '2024-09-18 11:21:20', NULL, NULL),
(169, 1, 15, '2024-09-18 11:21:24', NULL, NULL),
(170, 1, 23, '2024-09-18 11:21:36', NULL, NULL),
(171, 1, 23, '2024-09-18 11:23:14', NULL, NULL),
(172, 1, 23, '2024-09-18 11:23:19', NULL, NULL),
(173, 1, 23, '2024-09-18 11:23:27', NULL, NULL),
(174, 1, 23, '2024-09-18 11:23:58', NULL, NULL),
(175, 1, 23, '2024-09-18 11:25:25', NULL, NULL),
(176, 1, 23, '2024-09-18 11:25:41', NULL, NULL),
(177, 1, 23, '2024-09-18 11:25:48', NULL, NULL),
(178, 1, 9, '2024-09-18 11:25:53', NULL, NULL),
(179, 1, 9, '2024-09-18 11:26:02', NULL, NULL),
(180, 1, 15, '2024-09-18 11:26:04', NULL, NULL),
(181, 1, 12, '2024-09-18 11:26:06', NULL, NULL),
(182, 1, 9, '2024-09-18 11:28:57', NULL, NULL),
(183, 1, 9, '2024-09-18 11:29:06', NULL, NULL),
(184, NULL, 20, '2024-09-18 11:29:48', NULL, NULL),
(185, 1, 15, '2024-09-18 11:30:05', NULL, NULL),
(186, 1, 15, '2024-09-18 11:39:02', NULL, NULL),
(187, 1, 9, '2024-09-18 11:39:18', NULL, NULL),
(188, 1, 9, '2024-09-18 11:39:46', NULL, NULL),
(189, 1, 15, '2024-09-18 13:29:25', NULL, NULL),
(190, 1, 24, '2024-09-18 13:29:33', NULL, NULL),
(191, 1, 25, '2024-09-18 13:29:41', NULL, NULL),
(192, 1, 16, '2024-09-18 13:30:48', NULL, NULL),
(193, NULL, 20, '2024-09-18 15:59:44', NULL, NULL),
(194, NULL, 8, '2024-09-18 15:59:47', NULL, NULL),
(195, 1, 9, '2024-09-18 15:59:49', NULL, NULL),
(196, 1, 15, '2024-09-18 15:59:51', NULL, NULL),
(197, 1, 19, '2024-09-18 16:00:28', NULL, NULL),
(198, 1, 15, '2024-09-18 16:02:58', NULL, NULL),
(199, 1, 9, '2024-09-18 16:03:06', NULL, NULL),
(200, NULL, 21, '2024-09-18 16:03:08', NULL, NULL),
(201, NULL, 8, '2024-09-18 16:03:11', NULL, NULL),
(202, 1, 9, '2024-09-18 16:03:13', NULL, NULL),
(203, 1, 15, '2024-09-18 16:03:14', NULL, NULL),
(204, 1, 24, '2024-09-18 16:03:16', NULL, NULL),
(205, 1, 24, '2024-09-18 16:03:22', NULL, NULL),
(206, 1, 24, '2024-09-18 16:03:28', NULL, NULL),
(207, NULL, 21, '2024-09-18 16:03:41', NULL, NULL),
(208, NULL, 7, '2024-09-18 16:04:02', NULL, NULL),
(209, NULL, 8, '2024-09-18 16:04:08', NULL, NULL),
(210, 1, 9, '2024-09-18 16:04:10', NULL, NULL),
(211, 1, 13, '2024-09-18 16:04:17', NULL, NULL),
(212, 1, 26, '2024-09-18 16:04:22', NULL, NULL),
(213, 1, 27, '2024-09-18 16:04:40', NULL, NULL),
(214, 1, 28, '2024-09-18 16:04:41', NULL, NULL),
(215, 1, 14, '2024-09-18 16:04:46', NULL, NULL),
(216, 1, 16, '2024-09-18 16:04:51', NULL, NULL),
(217, 1, 29, '2024-09-18 16:04:58', NULL, NULL),
(218, 1, 15, '2024-09-18 16:05:02', NULL, NULL),
(219, 1, 12, '2024-09-18 16:05:16', NULL, NULL),
(220, 1, 24, '2024-09-18 16:05:30', NULL, NULL),
(221, 1, 30, '2024-09-18 16:05:36', NULL, NULL),
(222, 1, 31, '2024-09-18 16:05:53', NULL, NULL),
(223, 1, 32, '2024-09-18 16:05:59', NULL, NULL),
(224, 1, 19, '2024-09-18 16:06:05', NULL, NULL),
(225, 1, 17, '2024-09-18 16:06:12', NULL, NULL),
(226, 1, 15, '2024-09-18 16:06:22', NULL, NULL),
(227, NULL, 21, '2024-09-18 16:06:25', NULL, NULL),
(228, NULL, 8, '2024-09-18 16:06:32', NULL, NULL),
(229, 1, 9, '2024-09-18 16:06:35', NULL, NULL),
(230, 1, 15, '2024-09-18 16:06:37', NULL, NULL),
(231, 1, 15, '2024-09-18 16:06:42', NULL, NULL),
(232, 1, 15, '2024-09-18 16:06:48', NULL, NULL),
(233, NULL, 21, '2024-09-18 21:27:13', NULL, NULL),
(234, NULL, 7, '2024-09-18 21:27:15', NULL, NULL),
(235, NULL, 33, '2024-09-18 21:27:22', NULL, NULL),
(236, NULL, 20, '2024-09-18 23:38:35', NULL, NULL),
(237, NULL, 20, '2024-09-18 23:40:32', NULL, NULL),
(238, 1, 9, '2024-09-19 09:53:10', NULL, NULL),
(239, 1, 9, '2024-09-19 11:42:14', NULL, NULL),
(240, 1, 9, '2024-09-19 11:42:18', NULL, NULL),
(241, NULL, 21, '2024-09-19 15:09:15', NULL, NULL),
(242, NULL, 8, '2024-09-19 15:09:19', NULL, NULL),
(243, 1, 9, '2024-09-19 15:09:54', NULL, NULL),
(244, 1, 34, '2024-09-19 15:15:05', NULL, NULL),
(245, 1, 15, '2024-09-19 21:53:33', NULL, NULL),
(246, 1, 12, '2024-09-19 21:53:36', NULL, NULL),
(247, 1, 12, '2024-09-19 21:53:45', NULL, NULL),
(248, 1, 12, '2024-09-19 21:53:46', NULL, NULL),
(249, 1, 12, '2024-09-19 21:54:22', NULL, NULL),
(250, 1, 12, '2024-09-19 21:54:31', NULL, NULL),
(251, 1, 12, '2024-09-19 21:54:54', NULL, NULL),
(252, 1, 12, '2024-09-19 21:55:19', NULL, NULL),
(253, 1, 12, '2024-09-19 21:55:21', NULL, NULL),
(254, 1, 12, '2024-09-19 21:55:22', NULL, NULL),
(255, 1, 35, '2024-09-19 22:10:51', NULL, NULL),
(256, 1, 9, '2024-09-19 22:11:00', NULL, NULL),
(257, 1, 15, '2024-09-19 22:11:04', NULL, NULL),
(258, 1, 15, '2024-09-19 22:11:36', NULL, NULL),
(259, 1, 15, '2024-09-19 22:11:37', NULL, NULL),
(260, 1, 15, '2024-09-19 22:11:38', NULL, NULL),
(261, 1, 15, '2024-09-19 22:11:56', NULL, NULL),
(262, 1, 12, '2024-09-19 22:12:04', NULL, NULL),
(263, 1, 36, '2024-09-19 22:12:06', NULL, NULL),
(264, 1, 36, '2024-09-19 22:12:08', NULL, NULL),
(265, 1, 36, '2024-09-19 22:12:12', NULL, NULL),
(266, 1, 36, '2024-09-19 22:13:45', NULL, NULL),
(267, 1, 15, '2024-09-19 22:17:28', NULL, NULL),
(268, 1, 15, '2024-09-19 22:17:35', NULL, NULL),
(269, 1, 15, '2024-09-19 22:17:36', NULL, NULL),
(270, 1, 15, '2024-09-19 22:18:05', NULL, NULL),
(271, 1, 15, '2024-09-19 22:18:19', NULL, NULL),
(272, 1, 15, '2024-09-19 22:18:20', NULL, NULL),
(273, 1, 15, '2024-09-19 22:18:27', NULL, NULL),
(274, 1, 15, '2024-09-19 22:18:27', NULL, NULL),
(275, 1, 15, '2024-09-19 22:18:32', NULL, NULL),
(276, 1, 15, '2024-09-19 22:18:33', NULL, NULL),
(277, 1, 15, '2024-09-19 22:18:40', NULL, NULL),
(278, 1, 15, '2024-09-19 22:18:41', NULL, NULL),
(279, 1, 15, '2024-09-19 22:18:48', NULL, NULL),
(280, 1, 15, '2024-09-19 22:18:49', NULL, NULL),
(281, 1, 15, '2024-09-19 22:18:56', NULL, NULL),
(282, 1, 15, '2024-09-19 22:18:56', NULL, NULL),
(283, 1, 16, '2024-09-19 22:19:58', NULL, NULL),
(284, 1, 16, '2024-09-19 22:23:18', NULL, NULL),
(285, 1, 16, '2024-09-19 22:23:21', NULL, NULL),
(286, 1, 16, '2024-09-19 22:24:20', NULL, NULL),
(287, 1, 16, '2024-09-19 22:24:27', NULL, NULL),
(288, 1, 16, '2024-09-19 22:24:33', NULL, NULL),
(289, 1, 16, '2024-09-19 22:25:03', NULL, NULL),
(290, 1, 16, '2024-09-19 22:25:06', NULL, NULL),
(291, 1, 16, '2024-09-19 22:25:07', NULL, NULL),
(292, 1, 16, '2024-09-19 22:25:11', NULL, NULL),
(293, 1, 16, '2024-09-19 22:25:31', NULL, NULL),
(294, 1, 16, '2024-09-19 22:26:13', NULL, NULL),
(295, 1, 16, '2024-09-19 22:26:25', NULL, NULL),
(296, 1, 16, '2024-09-19 22:26:48', NULL, NULL),
(297, 1, 16, '2024-09-19 22:27:25', NULL, NULL),
(298, 1, 16, '2024-09-19 22:27:45', NULL, NULL),
(299, 1, 16, '2024-09-19 22:27:58', NULL, NULL),
(300, 1, 16, '2024-09-19 22:28:39', NULL, NULL),
(301, 1, 16, '2024-09-19 22:29:26', NULL, NULL),
(302, 1, 14, '2024-09-19 22:36:42', NULL, NULL),
(303, NULL, 20, '2024-09-20 09:04:32', NULL, NULL),
(304, NULL, 37, '2024-09-20 09:19:58', NULL, NULL),
(305, 1, 9, '2024-09-20 09:20:00', NULL, NULL),
(306, 1, 9, '2024-09-20 09:20:16', NULL, NULL),
(307, 1, 9, '2024-09-20 09:20:18', NULL, NULL),
(308, 1, 9, '2024-09-20 09:21:03', NULL, NULL),
(309, 1, 9, '2024-09-20 09:22:10', NULL, NULL),
(310, 1, 9, '2024-09-20 09:25:31', NULL, NULL),
(311, 1, 9, '2024-09-20 09:26:39', NULL, NULL),
(312, 1, 9, '2024-09-20 09:26:41', NULL, NULL),
(313, 1, 9, '2024-09-20 09:26:59', NULL, NULL),
(314, NULL, 21, '2024-09-20 12:18:02', NULL, NULL),
(315, NULL, 37, '2024-09-20 12:18:03', NULL, NULL),
(316, 1, 9, '2024-09-20 12:18:05', NULL, NULL),
(317, 1, 9, '2024-09-20 12:18:23', NULL, NULL),
(318, 1, 38, '2024-09-20 12:18:39', NULL, NULL),
(319, 1, 9, '2024-09-20 12:18:41', NULL, NULL),
(320, 1, 14, '2024-09-20 12:19:20', NULL, NULL),
(321, 1, 14, '2024-09-20 12:19:24', NULL, NULL),
(322, 1, 14, '2024-09-20 12:21:36', NULL, NULL),
(323, 1, 14, '2024-09-20 12:21:36', NULL, NULL),
(324, 1, 14, '2024-09-20 12:21:55', NULL, NULL),
(325, 1, 14, '2024-09-20 12:21:55', NULL, NULL),
(326, 1, 14, '2024-09-20 12:21:56', NULL, NULL),
(327, 1, 14, '2024-09-20 12:27:34', NULL, NULL),
(328, 1, 14, '2024-09-20 12:27:45', NULL, NULL),
(329, 1, 14, '2024-09-20 13:31:58', NULL, NULL),
(330, 1, 15, '2024-09-20 13:51:21', NULL, NULL),
(331, 1, 15, '2024-09-20 13:51:28', NULL, NULL),
(332, 1, 39, '2024-09-20 13:56:07', NULL, NULL),
(333, 1, 15, '2024-09-20 13:56:11', NULL, NULL),
(334, 1, 14, '2024-09-20 13:56:21', NULL, NULL),
(335, 1, 14, '2024-09-20 14:25:59', NULL, NULL),
(336, 1, 14, '2024-09-20 14:26:09', NULL, NULL),
(337, 1, 14, '2024-09-20 14:26:12', NULL, NULL),
(338, 1, 14, '2024-09-20 14:26:14', NULL, NULL),
(339, 1, 14, '2024-09-20 14:26:16', NULL, NULL),
(340, 1, 14, '2024-09-20 14:26:17', NULL, NULL),
(341, 1, 14, '2024-09-20 14:26:20', NULL, NULL),
(342, 1, 14, '2024-09-20 14:26:49', NULL, NULL),
(343, 1, 14, '2024-09-20 14:28:42', NULL, NULL),
(344, 1, 14, '2024-09-20 14:28:46', NULL, NULL),
(345, 1, 14, '2024-09-20 14:29:53', NULL, NULL),
(346, 1, 14, '2024-09-20 15:11:55', NULL, NULL),
(347, 1, 14, '2024-09-20 15:13:10', NULL, NULL),
(348, 1, 14, '2024-09-20 15:13:15', NULL, NULL),
(349, 1, 40, '2024-09-20 15:13:20', NULL, NULL),
(350, 1, 41, '2024-09-20 15:13:22', NULL, NULL),
(351, 1, 42, '2024-09-20 15:13:25', NULL, NULL),
(352, 1, 41, '2024-09-20 15:13:49', NULL, NULL),
(353, 1, 15, '2024-09-20 15:13:58', NULL, NULL),
(354, 1, 15, '2024-09-20 15:14:02', NULL, NULL),
(355, 1, 15, '2024-09-20 15:14:33', NULL, NULL),
(356, 1, 14, '2024-09-20 15:14:44', NULL, NULL),
(357, 1, 14, '2024-09-20 15:14:51', NULL, NULL),
(358, 1, 14, '2024-09-20 15:14:53', NULL, NULL),
(359, 1, 14, '2024-09-20 15:15:53', NULL, NULL),
(360, 1, 14, '2024-09-20 15:15:56', NULL, NULL),
(361, 1, 14, '2024-09-20 15:16:04', NULL, NULL),
(362, 1, 14, '2024-09-20 15:16:06', NULL, NULL),
(363, 1, 14, '2024-09-20 15:16:23', NULL, NULL),
(364, 1, 43, '2024-09-20 15:16:26', NULL, NULL),
(365, 1, 41, '2024-09-20 15:18:00', NULL, NULL),
(366, 1, 41, '2024-09-20 15:18:29', NULL, NULL),
(367, 1, 41, '2024-09-20 15:18:31', NULL, NULL),
(368, 1, 41, '2024-09-20 15:19:06', NULL, NULL),
(369, 1, 41, '2024-09-20 15:19:55', NULL, NULL),
(370, 1, 41, '2024-09-20 15:20:10', NULL, NULL),
(371, 1, 44, '2024-09-20 15:21:23', NULL, NULL),
(372, 1, 41, '2024-09-20 15:23:06', NULL, NULL),
(373, 1, 41, '2024-09-20 15:26:53', NULL, NULL),
(374, 1, 41, '2024-09-20 15:27:01', NULL, NULL),
(375, 1, 41, '2024-09-20 15:27:02', NULL, NULL),
(376, 1, 41, '2024-09-20 15:27:13', NULL, NULL),
(377, 1, 9, '2024-09-20 15:29:26', NULL, NULL),
(378, 1, 9, '2024-09-20 15:30:11', NULL, NULL),
(379, 1, 9, '2024-09-20 15:30:17', NULL, NULL),
(380, 1, 14, '2024-09-20 15:30:27', NULL, NULL),
(381, 1, 14, '2024-09-20 15:30:53', NULL, NULL),
(382, 1, 14, '2024-09-20 15:30:54', NULL, NULL),
(383, 1, 14, '2024-09-20 15:31:14', NULL, NULL),
(384, 1, 14, '2024-09-20 15:31:16', NULL, NULL),
(385, 1, 14, '2024-09-20 15:31:42', NULL, NULL),
(386, 1, 14, '2024-09-20 15:31:47', NULL, NULL),
(387, 1, 14, '2024-09-20 15:31:51', NULL, NULL),
(388, 1, 14, '2024-09-20 15:32:01', NULL, NULL),
(389, 1, 14, '2024-09-20 15:32:55', NULL, NULL),
(390, 1, 14, '2024-09-20 15:32:57', NULL, NULL),
(391, 1, 14, '2024-09-20 15:34:10', NULL, NULL),
(392, 1, 14, '2024-09-20 15:34:12', NULL, NULL),
(393, 1, 14, '2024-09-20 15:34:28', NULL, NULL),
(394, 1, 14, '2024-09-20 15:34:30', NULL, NULL),
(395, 1, 14, '2024-09-20 15:34:36', NULL, NULL),
(396, 1, 14, '2024-09-20 15:35:22', NULL, NULL),
(397, 1, 14, '2024-09-20 15:35:36', NULL, NULL),
(398, 1, 14, '2024-09-20 15:35:38', NULL, NULL),
(399, 1, 14, '2024-09-20 15:35:53', NULL, NULL),
(400, 1, 14, '2024-09-20 15:35:58', NULL, NULL),
(401, 1, 14, '2024-09-20 15:37:06', NULL, NULL),
(402, 1, 45, '2024-09-20 15:37:07', NULL, NULL),
(403, 1, 41, '2024-09-20 15:37:10', NULL, NULL),
(404, 1, 41, '2024-09-20 15:37:12', NULL, NULL),
(405, 1, 41, '2024-09-20 17:24:40', NULL, NULL),
(406, 1, 41, '2024-09-20 17:26:04', NULL, NULL),
(407, 1, 41, '2024-09-20 17:26:40', NULL, NULL),
(408, 1, 41, '2024-09-20 17:27:04', NULL, NULL),
(409, 1, 41, '2024-09-20 17:27:08', NULL, NULL),
(410, 1, 41, '2024-09-20 17:27:09', NULL, NULL),
(411, 1, 41, '2024-09-20 17:27:39', NULL, NULL),
(412, 1, 41, '2024-09-20 17:27:40', NULL, NULL),
(413, 1, 41, '2024-09-20 17:27:45', NULL, NULL),
(414, 1, 41, '2024-09-20 17:30:49', NULL, NULL),
(415, 1, 41, '2024-09-20 17:30:58', NULL, NULL),
(416, 1, 41, '2024-09-20 17:30:59', NULL, NULL),
(417, 1, 41, '2024-09-20 17:31:07', NULL, NULL),
(418, 1, 41, '2024-09-20 17:31:08', NULL, NULL),
(419, 1, 41, '2024-09-20 17:31:48', NULL, NULL),
(420, 1, 41, '2024-09-20 17:32:45', NULL, NULL),
(421, 1, 41, '2024-09-20 17:33:00', NULL, NULL),
(422, 1, 41, '2024-09-20 17:33:02', NULL, NULL),
(423, 1, 41, '2024-09-20 17:34:20', NULL, NULL),
(424, 1, 41, '2024-09-20 17:34:22', NULL, NULL),
(425, 1, 41, '2024-09-20 17:34:32', NULL, NULL),
(426, 1, 41, '2024-09-20 17:34:33', NULL, NULL),
(427, 1, 41, '2024-09-20 17:37:11', NULL, NULL),
(428, 1, 41, '2024-09-20 17:37:52', NULL, NULL),
(429, 1, 46, '2024-09-20 17:37:57', NULL, NULL),
(430, 1, 41, '2024-09-20 17:38:07', NULL, NULL),
(431, 1, 41, '2024-09-20 17:39:57', NULL, NULL),
(432, 1, 41, '2024-09-20 17:40:05', NULL, NULL),
(433, 1, 41, '2024-09-20 17:43:25', NULL, NULL),
(434, 1, 43, '2024-09-20 17:43:27', NULL, NULL),
(435, 1, 47, '2024-09-20 17:43:27', NULL, NULL),
(436, 1, 47, '2024-09-20 17:44:15', NULL, NULL),
(437, 1, 47, '2024-09-20 17:44:15', NULL, NULL),
(438, 1, 47, '2024-09-20 17:46:15', NULL, NULL),
(439, 1, 48, '2024-09-20 17:46:17', NULL, NULL),
(440, 1, 49, '2024-09-20 17:46:18', NULL, NULL),
(441, 1, 49, '2024-09-20 17:50:39', NULL, NULL),
(442, 1, 14, '2024-09-20 17:50:42', NULL, NULL),
(443, 1, 14, '2024-09-20 17:51:49', NULL, NULL),
(444, 1, 14, '2024-09-20 17:51:50', NULL, NULL),
(445, 1, 14, '2024-09-20 17:51:53', NULL, NULL),
(446, 1, 14, '2024-09-20 17:52:07', NULL, NULL),
(447, 1, 14, '2024-09-20 17:52:19', NULL, NULL),
(448, 1, 14, '2024-09-20 17:52:20', NULL, NULL),
(449, 1, 14, '2024-09-20 17:53:10', NULL, NULL),
(450, 1, 14, '2024-09-20 17:54:08', NULL, NULL),
(451, 1, 14, '2024-09-20 17:54:17', NULL, NULL),
(452, 1, 14, '2024-09-20 17:54:18', NULL, NULL),
(453, 1, 14, '2024-09-20 17:54:41', NULL, NULL),
(454, 1, 14, '2024-09-20 17:54:42', NULL, NULL),
(455, 1, 14, '2024-09-20 17:56:53', NULL, NULL),
(456, 1, 14, '2024-09-20 17:58:14', NULL, NULL),
(457, 1, 14, '2024-09-20 17:58:16', NULL, NULL),
(458, 1, 14, '2024-09-20 17:58:22', NULL, NULL),
(459, 1, 14, '2024-09-20 18:08:45', NULL, NULL),
(460, 1, 14, '2024-09-20 18:09:17', NULL, NULL),
(461, 1, 14, '2024-09-20 18:09:18', NULL, NULL),
(462, 1, 14, '2024-09-20 18:09:19', NULL, NULL),
(463, 1, 14, '2024-09-20 18:09:25', NULL, NULL),
(464, 1, 14, '2024-09-20 18:09:26', NULL, NULL),
(465, 1, 14, '2024-09-20 18:09:26', NULL, NULL),
(466, 1, 14, '2024-09-20 18:09:58', NULL, NULL),
(467, 1, 14, '2024-09-20 18:09:59', NULL, NULL),
(468, 1, 14, '2024-09-20 18:10:00', NULL, NULL),
(469, 1, 14, '2024-09-20 18:10:04', NULL, NULL),
(470, 1, 14, '2024-09-20 18:10:05', NULL, NULL),
(471, 1, 14, '2024-09-20 18:10:05', NULL, NULL),
(472, 1, 14, '2024-09-20 18:11:10', NULL, NULL),
(473, 1, 14, '2024-09-20 18:11:13', NULL, NULL),
(474, 1, 14, '2024-09-20 18:12:45', NULL, NULL),
(475, 1, 14, '2024-09-20 18:12:46', NULL, NULL),
(476, 1, 14, '2024-09-20 18:13:12', NULL, NULL),
(477, 1, 14, '2024-09-20 18:14:02', NULL, NULL),
(478, 1, 14, '2024-09-20 18:14:03', NULL, NULL),
(479, 1, 14, '2024-09-20 18:21:44', NULL, NULL),
(480, 1, 14, '2024-09-20 18:21:45', NULL, NULL),
(481, 1, 14, '2024-09-20 18:22:09', NULL, NULL),
(482, 1, 14, '2024-09-20 18:22:10', NULL, NULL),
(483, 1, 14, '2024-09-20 18:22:11', NULL, NULL),
(484, 1, 14, '2024-09-20 18:22:14', NULL, NULL),
(485, 1, 14, '2024-09-20 18:22:18', NULL, NULL),
(486, 1, 14, '2024-09-20 18:22:37', NULL, NULL),
(487, 1, 14, '2024-09-20 18:22:39', NULL, NULL),
(488, 1, 14, '2024-09-20 18:22:40', NULL, NULL),
(489, 1, 14, '2024-09-20 18:23:39', NULL, NULL),
(490, 1, 14, '2024-09-20 18:23:40', NULL, NULL),
(491, 1, 14, '2024-09-20 18:26:36', NULL, NULL),
(492, 1, 14, '2024-09-20 18:26:38', NULL, NULL),
(493, 1, 14, '2024-09-20 18:26:39', NULL, NULL),
(494, 1, 14, '2024-09-20 18:26:49', NULL, NULL),
(495, 1, 14, '2024-09-20 18:26:50', NULL, NULL),
(496, 1, 14, '2024-09-20 18:26:50', NULL, NULL),
(497, 1, 14, '2024-09-20 18:26:58', NULL, NULL),
(498, 1, 14, '2024-09-20 18:26:58', NULL, NULL),
(499, 1, 14, '2024-09-20 18:26:59', NULL, NULL),
(500, 1, 14, '2024-09-20 18:27:01', NULL, NULL),
(501, 1, 14, '2024-09-20 18:27:10', NULL, NULL),
(502, 1, 14, '2024-09-20 18:31:00', NULL, NULL),
(503, 1, 14, '2024-09-20 18:31:01', NULL, NULL),
(504, 1, 14, '2024-09-20 18:32:09', NULL, NULL),
(505, 1, 14, '2024-09-20 18:32:12', NULL, NULL),
(506, 1, 14, '2024-09-20 18:36:01', NULL, NULL),
(507, 1, 14, '2024-09-20 18:39:00', NULL, NULL),
(508, 1, 14, '2024-09-20 18:39:01', NULL, NULL),
(509, 1, 14, '2024-09-20 18:39:07', NULL, NULL),
(510, 1, 14, '2024-09-20 18:39:09', NULL, NULL),
(511, 1, 14, '2024-09-20 18:39:29', NULL, NULL),
(512, 1, 14, '2024-09-20 18:39:32', NULL, NULL),
(513, 1, 14, '2024-09-20 18:39:44', NULL, NULL),
(514, 1, 14, '2024-09-20 18:40:47', NULL, NULL),
(515, 1, 14, '2024-09-20 18:40:49', NULL, NULL),
(516, 1, 14, '2024-09-20 18:40:59', NULL, NULL),
(517, 1, 14, '2024-09-20 18:41:18', NULL, NULL),
(518, 1, 14, '2024-09-20 18:41:19', NULL, NULL),
(519, 1, 14, '2024-09-20 18:41:23', NULL, NULL),
(520, 1, 14, '2024-09-20 18:41:25', NULL, NULL),
(521, 1, 14, '2024-09-20 18:41:36', NULL, NULL),
(522, 1, 14, '2024-09-20 18:41:39', NULL, NULL),
(523, 1, 14, '2024-09-20 18:41:40', NULL, NULL),
(524, 1, 14, '2024-09-20 18:41:42', NULL, NULL),
(525, 1, 14, '2024-09-20 18:41:45', NULL, NULL),
(526, 1, 14, '2024-09-20 18:41:51', NULL, NULL),
(527, 1, 14, '2024-09-20 18:41:52', NULL, NULL),
(528, 1, 14, '2024-09-20 18:41:54', NULL, NULL),
(529, 1, 14, '2024-09-20 18:41:58', NULL, NULL),
(530, 1, 14, '2024-09-20 18:42:02', NULL, NULL),
(531, 1, 14, '2024-09-20 18:42:05', NULL, NULL),
(532, 1, 14, '2024-09-20 18:42:07', NULL, NULL),
(533, 1, 14, '2024-09-20 18:42:08', NULL, NULL),
(534, 1, 14, '2024-09-20 18:42:11', NULL, NULL),
(535, 1, 14, '2024-09-20 18:42:13', NULL, NULL),
(536, 1, 14, '2024-09-20 18:42:14', NULL, NULL),
(537, 1, 14, '2024-09-20 18:48:04', NULL, NULL),
(538, 1, 14, '2024-09-20 18:48:08', NULL, NULL),
(539, 1, 14, '2024-09-20 18:58:16', NULL, NULL),
(540, 1, 14, '2024-09-20 18:58:19', NULL, NULL),
(541, 1, 14, '2024-09-20 18:58:39', NULL, NULL),
(542, 1, 14, '2024-09-20 18:58:40', NULL, NULL),
(543, 1, 14, '2024-09-20 19:00:31', NULL, NULL),
(544, 1, 14, '2024-09-20 19:00:32', NULL, NULL),
(545, 1, 14, '2024-09-20 19:00:43', NULL, NULL),
(546, 1, 14, '2024-09-20 19:01:02', NULL, NULL),
(547, 1, 14, '2024-09-20 19:05:12', NULL, NULL),
(548, 1, 14, '2024-09-20 19:05:46', NULL, NULL),
(549, 1, 14, '2024-09-20 19:06:40', NULL, NULL),
(550, 1, 14, '2024-09-20 19:08:01', NULL, NULL),
(551, 1, 14, '2024-09-20 19:08:03', NULL, NULL),
(552, 1, 14, '2024-09-20 19:08:32', NULL, NULL),
(553, 1, 14, '2024-09-20 19:08:33', NULL, NULL),
(554, 1, 14, '2024-09-20 19:08:34', NULL, NULL),
(555, 1, 14, '2024-09-20 19:09:13', NULL, NULL),
(556, 1, 14, '2024-09-20 19:09:14', NULL, NULL),
(557, 1, 14, '2024-09-20 19:11:41', NULL, NULL),
(558, 1, 14, '2024-09-20 19:11:43', NULL, NULL),
(559, 1, 14, '2024-09-20 19:11:58', NULL, NULL),
(560, 1, 14, '2024-09-20 19:12:21', NULL, NULL),
(561, 1, 14, '2024-09-20 19:12:22', NULL, NULL),
(562, 1, 14, '2024-09-20 19:13:48', NULL, NULL),
(563, 1, 14, '2024-09-20 19:14:46', NULL, NULL),
(564, 1, 14, '2024-09-20 19:16:04', NULL, NULL),
(565, 1, 14, '2024-09-20 19:16:05', NULL, NULL),
(566, 1, 14, '2024-09-20 19:54:07', NULL, NULL),
(567, 1, 15, '2024-09-20 19:54:23', NULL, NULL),
(568, 1, 23, '2024-09-20 19:54:26', NULL, NULL),
(569, 1, 23, '2024-09-20 19:57:06', NULL, NULL),
(570, 1, 15, '2024-09-20 19:57:14', NULL, NULL),
(571, 1, 12, '2024-09-20 19:57:15', NULL, NULL),
(572, 1, 12, '2024-09-20 19:58:21', NULL, NULL),
(573, 1, 12, '2024-09-20 19:58:34', NULL, NULL),
(574, 1, 12, '2024-09-20 19:58:36', NULL, NULL),
(575, 1, 12, '2024-09-20 20:01:22', NULL, NULL),
(576, 1, 15, '2024-09-20 20:06:19', NULL, NULL),
(577, 1, 31, '2024-09-20 20:06:23', NULL, NULL),
(578, 1, 32, '2024-09-20 20:06:32', NULL, NULL),
(579, 1, 32, '2024-09-20 20:06:57', NULL, NULL),
(580, 1, 15, '2024-09-20 20:08:58', NULL, NULL),
(581, 1, 12, '2024-09-20 20:09:00', NULL, NULL),
(582, 1, 12, '2024-09-20 20:09:07', NULL, NULL),
(583, 1, 34, '2024-09-20 20:10:16', NULL, NULL),
(584, 1, 15, '2024-09-20 20:10:39', NULL, NULL),
(585, 1, 24, '2024-09-20 20:10:46', NULL, NULL),
(586, 1, 32, '2024-09-20 20:10:59', NULL, NULL),
(587, 1, 32, '2024-09-20 20:11:13', NULL, NULL),
(588, 1, 32, '2024-09-20 20:11:14', NULL, NULL),
(589, 1, 32, '2024-09-20 20:11:14', NULL, NULL),
(590, 1, 32, '2024-09-20 20:11:25', NULL, NULL),
(591, 1, 32, '2024-09-20 20:11:26', NULL, NULL),
(592, 1, 32, '2024-09-20 20:11:27', NULL, NULL),
(593, 1, 32, '2024-09-20 20:11:34', NULL, NULL),
(594, 1, 32, '2024-09-20 20:11:35', NULL, NULL),
(595, 1, 32, '2024-09-20 20:11:45', NULL, NULL),
(596, 1, 32, '2024-09-20 20:11:45', NULL, NULL),
(597, 1, 32, '2024-09-20 20:11:46', NULL, NULL),
(598, 1, 32, '2024-09-20 20:12:46', NULL, NULL),
(599, 1, 32, '2024-09-20 20:12:46', NULL, NULL),
(600, 1, 32, '2024-09-20 20:12:52', NULL, NULL),
(601, 1, 32, '2024-09-20 20:13:15', NULL, NULL),
(602, 1, 32, '2024-09-20 20:13:16', NULL, NULL),
(603, 1, 32, '2024-09-20 20:13:32', NULL, NULL),
(604, 1, 50, '2024-09-20 20:13:34', NULL, NULL),
(605, 1, 15, '2024-09-20 20:13:37', NULL, NULL),
(606, 1, 12, '2024-09-20 20:13:39', NULL, NULL),
(607, NULL, 21, '2024-09-20 20:13:59', NULL, NULL),
(608, NULL, 22, '2024-09-20 20:14:01', NULL, NULL),
(609, NULL, 33, '2024-09-20 20:14:05', NULL, NULL),
(610, NULL, 51, '2024-09-20 20:14:08', NULL, NULL),
(611, NULL, 37, '2024-09-20 20:14:35', NULL, NULL),
(612, 1, 9, '2024-09-20 20:14:36', NULL, NULL),
(613, 1, 15, '2024-09-20 20:14:38', NULL, NULL),
(614, 1, 31, '2024-09-20 20:14:40', NULL, NULL),
(615, 1, 31, '2024-09-20 20:14:57', NULL, NULL),
(616, 1, 31, '2024-09-20 20:35:54', NULL, NULL),
(617, 1, 31, '2024-09-20 20:36:40', NULL, NULL),
(618, 1, 31, '2024-09-20 20:36:42', NULL, NULL),
(619, 1, 31, '2024-09-20 20:37:20', NULL, NULL),
(620, 1, 31, '2024-09-20 20:37:21', NULL, NULL),
(621, 1, 31, '2024-09-20 20:37:24', NULL, NULL),
(622, 1, 31, '2024-09-20 20:37:25', NULL, NULL),
(623, 1, 14, '2024-09-20 20:38:43', NULL, NULL),
(624, 1, 15, '2024-09-20 20:59:15', NULL, NULL),
(625, NULL, 21, '2024-09-20 21:49:14', NULL, NULL),
(626, NULL, 37, '2024-09-20 21:49:22', NULL, NULL),
(627, NULL, 37, '2024-09-20 21:52:16', NULL, NULL),
(628, 1, 9, '2024-09-20 21:52:48', NULL, NULL),
(629, 1, 9, '2024-09-20 22:18:48', NULL, NULL),
(630, 1, 15, '2024-09-20 23:15:29', NULL, NULL),
(631, 1, 15, '2024-09-20 23:15:43', NULL, NULL),
(632, 1, 16, '2024-09-20 23:15:49', NULL, NULL),
(633, 1, 16, '2024-09-20 23:18:39', NULL, NULL),
(634, NULL, 21, '2024-09-20 23:21:01', NULL, NULL),
(635, NULL, 37, '2024-09-20 23:21:02', NULL, NULL),
(636, 1, 9, '2024-09-20 23:21:19', NULL, NULL),
(637, 1, 15, '2024-09-20 23:21:22', NULL, NULL),
(638, 1, 16, '2024-09-20 23:21:25', NULL, NULL),
(639, 1, 16, '2024-09-20 23:21:46', NULL, NULL),
(640, NULL, 21, '2024-09-20 23:23:41', NULL, NULL),
(641, NULL, 37, '2024-09-20 23:23:42', NULL, NULL),
(642, 3, 21, '2024-09-20 23:23:49', NULL, NULL),
(643, 3, 16, '2024-09-20 23:23:51', NULL, NULL),
(644, 3, 16, '2024-09-20 23:24:18', NULL, NULL),
(645, NULL, 21, '2024-09-20 23:32:03', NULL, NULL),
(646, NULL, 37, '2024-09-20 23:32:04', NULL, NULL),
(647, NULL, 20, '2024-09-21 13:05:21', NULL, NULL),
(648, NULL, 37, '2024-09-21 13:05:24', NULL, NULL),
(649, 3, 21, '2024-09-21 13:05:25', NULL, NULL),
(650, NULL, 21, '2024-09-21 13:05:30', NULL, NULL),
(651, NULL, 37, '2024-09-21 13:05:31', NULL, NULL),
(652, NULL, 8, '2024-09-21 13:05:40', NULL, NULL),
(653, NULL, 8, '2024-09-21 13:05:49', NULL, NULL),
(654, 1, 9, '2024-09-21 13:06:45', NULL, NULL),
(655, 1, 34, '2024-09-21 13:06:49', NULL, NULL),
(656, 1, 15, '2024-09-21 13:07:36', NULL, NULL),
(657, NULL, 21, '2024-09-22 07:44:22', NULL, NULL),
(658, NULL, 37, '2024-09-22 07:44:24', NULL, NULL),
(659, 1, 9, '2024-09-22 07:44:26', NULL, NULL),
(660, 1, 15, '2024-09-22 07:44:30', NULL, NULL),
(661, 1, 17, '2024-09-22 07:44:34', NULL, NULL),
(662, 1, 17, '2024-09-22 07:48:54', NULL, NULL),
(663, 1, 13, '2024-09-22 09:08:30', NULL, NULL),
(664, 1, 15, '2024-09-22 09:09:13', NULL, NULL),
(665, 1, 13, '2024-09-22 09:20:51', NULL, NULL),
(666, 1, 52, '2024-09-22 09:20:55', NULL, NULL),
(667, 1, 52, '2024-09-22 09:21:44', NULL, NULL),
(668, 1, 15, '2024-09-22 09:22:42', NULL, NULL),
(669, 1, 15, '2024-09-22 09:22:45', NULL, NULL),
(670, 1, 15, '2024-09-22 09:26:13', NULL, NULL),
(671, 1, 15, '2024-09-22 09:26:32', NULL, NULL),
(672, 1, 15, '2024-09-22 09:26:43', NULL, NULL),
(673, 1, 15, '2024-09-22 09:26:50', NULL, NULL),
(674, 1, 15, '2024-09-22 09:27:22', NULL, NULL),
(675, 1, 15, '2024-09-22 09:28:05', NULL, NULL),
(676, 1, 15, '2024-09-22 09:28:08', NULL, NULL),
(677, 1, 15, '2024-09-22 09:28:11', NULL, NULL),
(678, 1, 15, '2024-09-22 09:28:57', NULL, NULL),
(679, 1, 53, '2024-09-22 09:29:06', NULL, NULL),
(680, 1, 53, '2024-09-22 09:29:40', NULL, NULL),
(681, 1, 12, '2024-09-22 09:29:44', NULL, NULL),
(682, 1, 54, '2024-09-22 09:29:53', NULL, NULL),
(683, 1, 53, '2024-09-22 09:29:57', NULL, NULL),
(684, 1, 53, '2024-09-22 09:31:23', NULL, NULL),
(685, 1, 53, '2024-09-22 09:31:23', NULL, NULL),
(686, 1, 53, '2024-09-22 09:31:24', NULL, NULL),
(687, 1, 53, '2024-09-22 09:32:22', NULL, NULL),
(688, 1, 53, '2024-09-22 09:32:23', NULL, NULL),
(689, 1, 53, '2024-09-22 09:32:24', NULL, NULL),
(690, 1, 53, '2024-09-22 09:32:32', NULL, NULL),
(691, 1, 53, '2024-09-22 09:32:33', NULL, NULL),
(692, 1, 53, '2024-09-22 09:32:37', NULL, NULL),
(693, 1, 53, '2024-09-22 09:32:37', NULL, NULL),
(694, 1, 53, '2024-09-22 09:32:43', NULL, NULL),
(695, 1, 53, '2024-09-22 09:32:43', NULL, NULL),
(696, 1, 53, '2024-09-22 09:32:47', NULL, NULL),
(697, 1, 53, '2024-09-22 09:33:06', NULL, NULL),
(698, 1, 53, '2024-09-22 09:33:07', NULL, NULL),
(699, 1, 53, '2024-09-22 09:33:13', NULL, NULL),
(700, 1, 53, '2024-09-22 09:33:14', NULL, NULL),
(701, 1, 53, '2024-09-22 09:33:31', NULL, NULL),
(702, 1, 53, '2024-09-22 09:33:31', NULL, NULL),
(703, 1, 53, '2024-09-22 09:33:32', NULL, NULL),
(704, 1, 53, '2024-09-22 09:33:33', NULL, NULL),
(705, 1, 53, '2024-09-22 09:35:08', NULL, NULL),
(706, 1, 15, '2024-09-22 09:35:18', NULL, NULL),
(707, 1, 55, '2024-09-22 09:35:26', NULL, NULL),
(708, 1, 55, '2024-09-22 09:35:36', NULL, NULL),
(709, 1, 55, '2024-09-22 09:38:52', NULL, NULL),
(710, 1, 55, '2024-09-22 09:38:53', NULL, NULL),
(711, 1, 55, '2024-09-22 09:39:04', NULL, NULL),
(712, 1, 55, '2024-09-22 09:39:06', NULL, NULL),
(713, 1, 55, '2024-09-22 09:39:45', NULL, NULL),
(714, 1, 55, '2024-09-22 09:41:14', NULL, NULL),
(715, 1, 55, '2024-09-22 09:41:25', NULL, NULL),
(716, 1, 55, '2024-09-22 09:41:34', NULL, NULL),
(717, 1, 55, '2024-09-22 09:41:34', NULL, NULL),
(718, 1, 55, '2024-09-22 09:41:41', NULL, NULL),
(719, 1, 55, '2024-09-22 09:41:54', NULL, NULL),
(720, 1, 55, '2024-09-22 09:41:57', NULL, NULL),
(721, 1, 55, '2024-09-22 09:41:58', NULL, NULL),
(722, 1, 55, '2024-09-22 09:42:05', NULL, NULL),
(723, 1, 55, '2024-09-22 09:42:07', NULL, NULL),
(724, 1, 55, '2024-09-22 09:42:32', NULL, NULL),
(725, 1, 55, '2024-09-22 09:42:33', NULL, NULL),
(726, 1, 13, '2024-09-22 09:43:28', NULL, NULL),
(727, 1, 56, '2024-09-22 09:43:31', NULL, NULL),
(728, 1, 26, '2024-09-22 09:43:33', NULL, NULL),
(729, 1, 15, '2024-09-22 09:43:36', NULL, NULL),
(730, 1, 12, '2024-09-22 09:43:38', NULL, NULL),
(731, 1, 12, '2024-09-22 09:43:50', NULL, NULL),
(732, 1, 12, '2024-09-22 09:44:13', NULL, NULL),
(733, 1, 12, '2024-09-22 09:44:17', NULL, NULL),
(734, 1, 12, '2024-09-22 09:44:18', NULL, NULL),
(735, 1, 12, '2024-09-22 09:45:57', NULL, NULL),
(736, 1, 12, '2024-09-22 09:46:20', NULL, NULL),
(737, 1, 12, '2024-09-22 09:46:22', NULL, NULL),
(738, 1, 12, '2024-09-22 09:48:32', NULL, NULL),
(739, 1, 12, '2024-09-22 09:48:33', NULL, NULL),
(740, 1, 12, '2024-09-22 09:50:58', NULL, NULL),
(741, 1, 12, '2024-09-22 09:51:01', NULL, NULL),
(742, 1, 12, '2024-09-22 09:51:10', NULL, NULL),
(743, 1, 13, '2024-09-22 09:52:11', NULL, NULL),
(744, 1, 13, '2024-09-22 09:52:13', NULL, NULL),
(745, 1, 13, '2024-09-22 09:52:45', NULL, NULL),
(746, 1, 52, '2024-09-22 09:52:47', NULL, NULL),
(747, 1, 12, '2024-09-22 09:53:03', NULL, NULL),
(748, 1, 53, '2024-09-22 09:53:04', NULL, NULL),
(749, 1, 15, '2024-09-22 09:53:15', NULL, NULL),
(750, 1, 55, '2024-09-22 09:53:25', NULL, NULL),
(751, 1, 55, '2024-09-22 09:53:32', NULL, NULL),
(752, 1, 55, '2024-09-22 09:57:06', NULL, NULL),
(753, 1, 14, '2024-09-22 09:57:14', NULL, NULL),
(754, 1, 55, '2024-09-22 09:57:23', NULL, NULL),
(755, 1, 14, '2024-09-22 09:57:27', NULL, NULL),
(756, 1, 14, '2024-09-22 09:57:52', NULL, NULL),
(757, 1, 9, '2024-09-22 11:10:20', NULL, NULL),
(758, 1, 39, '2024-09-22 11:18:40', NULL, NULL),
(759, 1, 57, '2024-09-22 11:18:42', NULL, NULL),
(760, NULL, 21, '2024-09-22 14:11:58', NULL, NULL),
(761, NULL, 37, '2024-09-22 14:11:59', NULL, NULL),
(762, 1, 9, '2024-09-22 14:12:01', NULL, NULL),
(763, 1, 15, '2024-09-22 14:12:03', NULL, NULL),
(764, 1, 12, '2024-09-22 14:12:04', NULL, NULL),
(765, 1, 12, '2024-09-22 14:13:12', NULL, NULL),
(766, NULL, 21, '2024-09-22 17:31:14', NULL, NULL),
(767, NULL, 37, '2024-09-22 17:31:34', NULL, NULL),
(768, 1, 9, '2024-09-22 17:31:39', NULL, NULL),
(769, 1, 15, '2024-09-22 17:31:43', NULL, NULL),
(770, 1, 12, '2024-09-22 17:31:45', NULL, NULL),
(771, 1, 12, '2024-09-22 17:32:18', NULL, NULL),
(772, 1, 12, '2024-09-22 17:32:37', NULL, NULL),
(773, 1, 58, '2024-09-22 17:32:42', NULL, NULL),
(774, 1, 58, '2024-09-22 17:35:12', NULL, NULL),
(775, 1, 56, '2024-09-22 17:35:22', NULL, NULL),
(776, 1, 56, '2024-09-22 18:10:46', NULL, NULL),
(777, 1, 56, '2024-09-22 18:10:57', NULL, NULL),
(778, 1, 59, '2024-09-22 18:11:13', NULL, NULL),
(779, 1, 56, '2024-09-22 18:16:14', NULL, NULL),
(780, 1, 56, '2024-09-22 18:16:25', NULL, NULL),
(781, 1, 59, '2024-09-22 18:16:30', NULL, NULL),
(782, 1, 9, '2024-09-22 19:49:06', NULL, NULL),
(783, 1, 13, '2024-09-22 19:49:10', NULL, NULL),
(784, 1, 56, '2024-09-22 19:49:12', NULL, NULL),
(785, 1, 56, '2024-09-22 19:50:56', NULL, NULL),
(786, 1, 56, '2024-09-22 19:57:20', NULL, NULL),
(787, 1, 59, '2024-09-22 19:57:25', NULL, NULL),
(788, 1, 59, '2024-09-22 19:57:47', NULL, NULL),
(789, 1, 59, '2024-09-22 19:57:59', NULL, NULL),
(790, 1, 59, '2024-09-22 19:58:54', NULL, NULL),
(791, 1, 59, '2024-09-22 20:00:23', NULL, NULL),
(792, 1, 56, '2024-09-22 20:00:27', NULL, NULL),
(793, 1, 34, '2024-09-22 20:02:13', NULL, NULL),
(794, 1, 26, '2024-09-22 20:02:18', NULL, NULL),
(795, 1, 60, '2024-09-22 20:02:25', NULL, NULL),
(796, 1, 61, '2024-09-22 20:02:25', NULL, NULL),
(797, 1, 9, '2024-09-22 20:09:32', NULL, NULL),
(798, 1, 62, '2024-09-22 20:09:37', NULL, NULL),
(799, 1, 63, '2024-09-22 20:10:09', NULL, NULL),
(800, 1, 14, '2024-09-22 20:10:17', NULL, NULL),
(801, 1, 14, '2024-09-22 20:10:23', NULL, NULL),
(802, 1, 14, '2024-09-22 20:10:28', NULL, NULL),
(803, 1, 15, '2024-09-22 20:10:34', NULL, NULL),
(804, 1, 64, '2024-09-22 20:10:42', NULL, NULL),
(805, 1, 55, '2024-09-22 20:10:43', NULL, NULL),
(806, 1, 55, '2024-09-22 20:10:54', NULL, NULL),
(807, 1, 55, '2024-09-22 20:11:00', NULL, NULL),
(808, 1, 14, '2024-09-22 20:11:03', NULL, NULL),
(809, 1, 56, '2024-09-22 20:11:15', NULL, NULL),
(810, 1, 59, '2024-09-22 20:11:21', NULL, NULL),
(811, 1, 56, '2024-09-22 20:11:41', NULL, NULL),
(812, 1, 59, '2024-09-22 20:11:46', NULL, NULL),
(813, 1, 59, '2024-09-22 20:11:54', NULL, NULL),
(814, 1, 56, '2024-09-22 20:13:14', NULL, NULL),
(815, 1, 59, '2024-09-22 20:13:16', NULL, NULL),
(816, 1, 59, '2024-09-22 20:13:18', NULL, NULL),
(817, 1, 59, '2024-09-22 21:18:48', NULL, NULL),
(818, 1, 59, '2024-09-22 21:19:36', NULL, NULL),
(819, 1, 59, '2024-09-22 21:19:54', NULL, NULL),
(820, 1, 59, '2024-09-22 21:21:50', NULL, NULL),
(821, 1, 59, '2024-09-22 21:21:52', NULL, NULL),
(822, 1, 59, '2024-09-22 21:22:36', NULL, NULL),
(823, 1, 59, '2024-09-22 21:22:37', NULL, NULL),
(824, 1, 59, '2024-09-22 21:22:55', NULL, NULL),
(825, 1, 59, '2024-09-22 21:27:35', NULL, NULL),
(826, 1, 59, '2024-09-22 21:29:11', NULL, NULL),
(827, 1, 59, '2024-09-22 21:29:13', NULL, NULL),
(828, 1, 59, '2024-09-22 21:29:31', NULL, NULL),
(829, 1, 59, '2024-09-22 21:29:37', NULL, NULL),
(830, 1, 59, '2024-09-22 21:30:03', NULL, NULL),
(831, 1, 65, '2024-09-22 21:30:17', NULL, NULL),
(832, 1, 59, '2024-09-22 21:30:30', NULL, NULL),
(833, 1, 56, '2024-09-22 21:30:57', NULL, NULL),
(834, 1, 59, '2024-09-22 21:31:01', NULL, NULL),
(835, 1, 59, '2024-09-22 21:31:39', NULL, NULL),
(836, 1, 59, '2024-09-22 21:31:42', NULL, NULL),
(837, 1, 59, '2024-09-22 21:31:53', NULL, NULL),
(838, 1, 59, '2024-09-22 21:33:58', NULL, NULL),
(839, 1, 59, '2024-09-22 21:34:15', NULL, NULL),
(840, 1, 59, '2024-09-22 21:34:20', NULL, NULL),
(841, 1, 59, '2024-09-22 21:34:29', NULL, NULL),
(842, 1, 59, '2024-09-22 21:34:43', NULL, NULL),
(843, 1, 59, '2024-09-22 21:35:24', NULL, NULL),
(844, 1, 26, '2024-09-22 21:35:34', NULL, NULL),
(845, 1, 61, '2024-09-22 21:35:40', NULL, NULL),
(846, 1, 26, '2024-09-22 21:36:14', NULL, NULL),
(847, 1, 66, '2024-09-22 21:36:22', NULL, NULL),
(848, 1, 61, '2024-09-22 21:36:23', NULL, NULL),
(849, 1, 9, '2024-09-22 21:40:39', NULL, NULL),
(850, 1, 26, '2024-09-22 21:40:42', NULL, NULL),
(851, 1, 61, '2024-09-22 21:40:47', NULL, NULL),
(852, 1, 61, '2024-09-22 21:45:01', NULL, NULL),
(853, 1, 26, '2024-09-22 21:46:01', NULL, NULL),
(854, 1, 26, '2024-09-22 21:46:16', NULL, NULL),
(855, 1, 63, '2024-09-22 21:50:22', NULL, NULL),
(856, 1, 67, '2024-09-22 21:50:31', NULL, NULL),
(857, 1, 26, '2024-09-22 21:50:43', NULL, NULL),
(858, 1, 26, '2024-09-22 21:51:47', NULL, NULL),
(859, 1, 66, '2024-09-22 21:52:18', NULL, NULL),
(860, 1, 68, '2024-09-22 21:52:26', NULL, NULL),
(861, 1, 56, '2024-09-22 21:52:32', NULL, NULL),
(862, 1, 26, '2024-09-22 21:52:48', NULL, NULL),
(863, 1, 56, '2024-09-22 21:52:59', NULL, NULL),
(864, 1, 63, '2024-09-22 21:53:02', NULL, NULL),
(865, 1, 59, '2024-09-22 21:53:08', NULL, NULL),
(866, 1, 15, '2024-09-22 21:55:43', NULL, NULL),
(867, 1, 64, '2024-09-22 21:55:46', NULL, NULL),
(868, 1, 69, '2024-09-22 22:02:21', NULL, NULL),
(869, 1, 69, '2024-09-22 22:02:23', NULL, NULL),
(870, 1, 56, '2024-09-22 22:04:28', NULL, NULL),
(871, 1, 59, '2024-09-22 22:04:32', NULL, NULL),
(872, 1, 13, '2024-09-22 22:04:43', NULL, NULL),
(873, 1, 70, '2024-09-22 22:04:48', NULL, NULL),
(874, 1, 69, '2024-09-22 22:05:01', NULL, NULL),
(875, 1, 69, '2024-09-22 22:06:14', NULL, NULL),
(876, 1, 67, '2024-09-22 22:08:03', NULL, NULL),
(877, 1, 69, '2024-09-22 22:09:45', NULL, NULL),
(878, 1, 69, '2024-09-22 22:11:10', NULL, NULL),
(879, 1, 69, '2024-09-22 22:12:03', NULL, NULL),
(880, 1, 69, '2024-09-22 22:12:17', NULL, NULL),
(881, 1, 69, '2024-09-22 22:12:37', NULL, NULL),
(882, 1, 26, '2024-09-22 22:52:41', NULL, NULL),
(883, 1, 66, '2024-09-22 22:52:45', NULL, NULL),
(884, 1, 14, '2024-09-22 22:52:48', NULL, NULL),
(885, NULL, 20, '2024-09-23 08:23:35', NULL, NULL),
(886, NULL, 20, '2024-09-23 08:25:39', NULL, NULL),
(887, NULL, 37, '2024-09-23 08:25:40', NULL, NULL),
(888, NULL, 8, '2024-09-23 08:25:42', NULL, NULL),
(889, NULL, 8, '2024-09-23 08:26:13', NULL, NULL),
(890, 1, 9, '2024-09-23 08:26:15', NULL, NULL),
(891, NULL, 71, '2024-09-23 10:46:34', NULL, NULL),
(892, NULL, 71, '2024-09-23 10:46:35', NULL, NULL),
(893, NULL, 71, '2024-09-23 10:46:37', NULL, NULL),
(894, NULL, 71, '2024-09-23 10:47:28', NULL, NULL),
(895, NULL, 20, '2024-09-23 10:47:30', NULL, NULL),
(896, NULL, 37, '2024-09-23 10:47:32', NULL, NULL),
(897, 1, 9, '2024-09-23 10:47:34', NULL, NULL),
(898, 1, 13, '2024-09-23 10:47:37', NULL, NULL),
(899, 1, 56, '2024-09-23 10:47:40', NULL, NULL),
(900, 1, 63, '2024-09-23 10:47:54', NULL, NULL),
(901, 1, 67, '2024-09-23 10:47:59', NULL, NULL),
(902, 1, 15, '2024-09-23 10:48:05', NULL, NULL),
(903, 1, 64, '2024-09-23 10:48:06', NULL, NULL),
(904, 1, 31, '2024-09-23 10:48:08', NULL, NULL),
(905, 1, 72, '2024-09-23 10:48:13', NULL, NULL),
(906, 1, 50, '2024-09-23 10:49:05', NULL, NULL),
(907, 1, 15, '2024-09-23 10:49:25', NULL, NULL),
(908, 1, 64, '2024-09-23 10:49:26', NULL, NULL),
(909, 1, 31, '2024-09-23 10:49:27', NULL, NULL),
(910, 1, 73, '2024-09-23 10:49:45', NULL, NULL),
(911, 1, 31, '2024-09-23 10:49:53', NULL, NULL),
(912, 1, 73, '2024-09-23 10:49:55', NULL, NULL),
(913, 1, 73, '2024-09-23 10:50:01', NULL, NULL),
(914, 1, 31, '2024-09-23 10:50:04', NULL, NULL),
(915, 1, 15, '2024-09-23 11:42:50', NULL, NULL),
(916, 1, 64, '2024-09-23 11:42:52', NULL, NULL),
(917, 1, 69, '2024-09-23 12:19:09', NULL, NULL),
(918, 1, 17, '2024-09-23 12:19:21', NULL, NULL),
(919, 1, 17, '2024-09-23 12:19:25', NULL, NULL),
(920, 1, 19, '2024-09-23 12:19:38', NULL, NULL),
(921, 1, 74, '2024-09-23 12:19:49', NULL, NULL),
(922, 1, 75, '2024-09-23 12:19:56', NULL, NULL),
(923, 1, 56, '2024-09-23 12:20:00', NULL, NULL),
(924, 1, 59, '2024-09-23 12:20:06', NULL, NULL),
(925, NULL, 59, '2024-09-23 15:00:41', NULL, NULL),
(926, NULL, 59, '2024-09-23 15:01:51', NULL, NULL),
(927, NULL, 71, '2024-09-23 15:03:19', NULL, NULL),
(928, NULL, 71, '2024-09-23 15:03:22', NULL, NULL),
(929, NULL, 71, '2024-09-23 15:03:24', NULL, NULL),
(930, NULL, 71, '2024-09-23 15:03:45', NULL, NULL),
(931, NULL, 20, '2024-09-23 16:42:22', NULL, NULL),
(932, NULL, 37, '2024-09-23 16:42:23', NULL, NULL),
(933, 1, 9, '2024-09-23 16:42:25', NULL, NULL),
(934, 1, 56, '2024-09-23 16:42:27', NULL, NULL),
(935, 1, 59, '2024-09-23 16:42:32', NULL, NULL),
(936, 1, 59, '2024-09-23 16:45:03', NULL, NULL),
(937, 1, 59, '2024-09-23 16:46:10', NULL, NULL),
(938, 1, 59, '2024-09-23 16:46:15', NULL, NULL),
(939, 1, 59, '2024-09-23 16:47:16', NULL, NULL),
(940, 1, 59, '2024-09-23 16:50:48', NULL, NULL),
(941, 1, 59, '2024-09-23 16:50:56', NULL, NULL),
(942, 1, 59, '2024-09-23 16:54:45', NULL, NULL),
(943, 1, 59, '2024-09-23 16:54:52', NULL, NULL),
(944, 1, 59, '2024-09-23 16:55:13', NULL, NULL),
(945, 1, 59, '2024-09-23 16:55:21', NULL, NULL),
(946, 1, 59, '2024-09-23 16:56:08', NULL, NULL),
(947, 1, 59, '2024-09-23 16:56:13', NULL, NULL),
(948, 1, 59, '2024-09-23 18:23:55', NULL, NULL),
(949, 1, 56, '2024-09-23 18:23:59', NULL, NULL),
(950, 1, 59, '2024-09-23 18:24:08', NULL, NULL),
(951, 1, 59, '2024-09-23 18:24:24', NULL, NULL),
(952, 1, 63, '2024-09-23 18:24:37', NULL, NULL),
(953, 1, 56, '2024-09-23 18:24:45', NULL, NULL),
(954, 1, 63, '2024-09-23 18:24:50', NULL, NULL),
(955, 1, 63, '2024-09-23 18:24:56', NULL, NULL),
(956, 1, 56, '2024-09-23 18:24:59', NULL, NULL),
(957, 1, 63, '2024-09-23 18:45:07', NULL, NULL),
(958, 1, 59, '2024-09-23 18:45:12', NULL, NULL),
(959, 1, 59, '2024-09-23 20:33:42', NULL, NULL),
(960, 1, 13, '2024-09-23 20:33:47', NULL, NULL),
(961, 1, 13, '2024-09-23 20:34:32', NULL, NULL),
(962, 1, 26, '2024-09-23 20:34:35', NULL, NULL),
(963, 1, 13, '2024-09-23 20:34:39', NULL, NULL),
(964, 1, 9, '2024-09-23 21:23:30', NULL, NULL),
(965, NULL, 71, '2024-09-24 07:01:54', NULL, NULL),
(966, NULL, 71, '2024-09-24 07:01:57', NULL, NULL),
(967, NULL, 71, '2024-09-24 07:03:19', NULL, NULL),
(968, NULL, 71, '2024-09-24 07:03:27', NULL, NULL),
(969, NULL, 71, '2024-09-24 07:03:33', NULL, NULL),
(970, NULL, 71, '2024-09-24 07:03:41', NULL, NULL),
(971, NULL, 71, '2024-09-24 07:03:45', NULL, NULL),
(972, NULL, 71, '2024-09-24 07:03:46', NULL, NULL),
(973, NULL, 71, '2024-09-24 07:03:58', NULL, NULL),
(974, NULL, 71, '2024-09-24 07:04:00', NULL, NULL),
(975, NULL, 21, '2024-09-24 07:04:02', NULL, NULL),
(976, NULL, 37, '2024-09-24 07:04:39', NULL, NULL),
(977, 1, 9, '2024-09-24 07:04:43', NULL, NULL),
(978, 1, 15, '2024-09-24 07:04:46', NULL, NULL),
(979, 1, 64, '2024-09-24 07:04:47', NULL, NULL),
(980, 1, 15, '2024-09-24 07:05:30', NULL, NULL),
(981, 1, 64, '2024-09-24 07:05:32', NULL, NULL),
(982, 1, 15, '2024-09-24 07:05:51', NULL, NULL),
(983, 1, 15, '2024-09-24 07:05:52', NULL, NULL),
(984, 1, 64, '2024-09-24 07:05:53', NULL, NULL),
(985, 1, 15, '2024-09-24 07:05:53', NULL, NULL),
(986, 1, 64, '2024-09-24 07:05:55', NULL, NULL),
(987, 1, 64, '2024-09-24 07:05:56', NULL, NULL),
(988, 1, 15, '2024-09-24 07:06:00', NULL, NULL),
(989, 1, 64, '2024-09-24 07:06:01', NULL, NULL),
(990, 1, 15, '2024-09-24 07:06:14', NULL, NULL),
(991, 1, 64, '2024-09-24 07:06:16', NULL, NULL),
(992, 1, 69, '2024-09-24 07:06:20', NULL, NULL),
(993, 1, 15, '2024-09-24 07:06:32', NULL, NULL),
(994, 1, 64, '2024-09-24 07:06:34', NULL, NULL),
(995, 1, 69, '2024-09-24 07:06:35', NULL, NULL),
(996, 1, 69, '2024-09-24 07:06:41', NULL, NULL),
(997, 1, 15, '2024-09-24 07:06:54', NULL, NULL),
(998, 1, 64, '2024-09-24 07:06:56', NULL, NULL),
(999, 1, 69, '2024-09-24 07:07:01', NULL, NULL),
(1000, 1, 15, '2024-09-24 07:07:46', NULL, NULL),
(1001, 1, 64, '2024-09-24 07:07:48', NULL, NULL),
(1002, 1, 15, '2024-09-24 07:14:38', NULL, NULL),
(1003, 1, 15, '2024-09-24 07:16:15', NULL, NULL),
(1004, 1, 56, '2024-09-24 07:16:19', NULL, NULL),
(1005, 1, 63, '2024-09-24 07:16:24', NULL, NULL),
(1006, 1, 63, '2024-09-24 07:28:14', NULL, NULL),
(1007, 1, 63, '2024-09-24 07:28:16', NULL, NULL),
(1008, 1, 63, '2024-09-24 07:30:01', NULL, NULL),
(1009, 1, 63, '2024-09-24 07:30:02', NULL, NULL),
(1010, 1, 63, '2024-09-24 07:30:12', NULL, NULL),
(1011, 1, 65, '2024-09-24 07:30:25', NULL, NULL),
(1012, 1, 63, '2024-09-24 07:31:07', NULL, NULL),
(1013, 1, 63, '2024-09-24 07:31:08', NULL, NULL),
(1014, 1, 65, '2024-09-24 07:31:19', NULL, NULL),
(1015, 1, 63, '2024-09-24 07:32:23', NULL, NULL),
(1016, 1, 65, '2024-09-24 07:32:25', NULL, NULL),
(1017, 1, 63, '2024-09-24 07:32:26', NULL, NULL),
(1018, 1, 65, '2024-09-24 07:32:28', NULL, NULL),
(1019, 1, 65, '2024-09-24 07:32:39', NULL, NULL),
(1020, 1, 76, '2024-09-24 07:33:37', NULL, NULL),
(1021, 1, 77, '2024-09-24 07:33:38', NULL, NULL),
(1022, 1, 65, '2024-09-24 07:33:40', NULL, NULL),
(1023, 1, 78, '2024-09-24 07:34:01', NULL, NULL),
(1024, 1, 65, '2024-09-24 07:34:03', NULL, NULL),
(1025, 1, 78, '2024-09-24 07:34:09', NULL, NULL),
(1026, 1, 79, '2024-09-24 07:34:25', NULL, NULL),
(1027, 1, 79, '2024-09-24 08:00:07', NULL, NULL),
(1028, 1, 80, '2024-09-24 08:09:04', NULL, NULL),
(1029, 1, 29, '2024-09-24 08:09:10', NULL, NULL),
(1030, 1, 81, '2024-09-24 08:09:13', NULL, NULL),
(1031, 1, 65, '2024-09-24 08:09:43', NULL, NULL),
(1032, 1, 29, '2024-09-24 08:40:48', NULL, NULL),
(1033, 1, 65, '2024-09-24 08:40:51', NULL, NULL),
(1034, 1, 56, '2024-09-24 08:41:47', NULL, NULL),
(1035, 1, 65, '2024-09-24 08:41:49', NULL, NULL),
(1036, 1, 26, '2024-09-24 08:41:54', NULL, NULL),
(1037, 1, 65, '2024-09-24 08:41:58', NULL, NULL),
(1038, 1, 65, '2024-09-24 08:42:05', NULL, NULL),
(1039, 1, 29, '2024-09-24 08:42:13', NULL, NULL),
(1040, 1, 65, '2024-09-24 08:42:16', NULL, NULL),
(1041, 1, 29, '2024-09-24 08:44:27', NULL, NULL),
(1042, 1, 65, '2024-09-24 08:44:29', NULL, NULL),
(1043, 1, 29, '2024-09-24 08:44:51', NULL, NULL),
(1044, 1, 65, '2024-09-24 08:44:53', NULL, NULL),
(1045, 1, 29, '2024-09-24 08:54:28', NULL, NULL),
(1046, 1, 65, '2024-09-24 08:54:30', NULL, NULL),
(1047, 1, 29, '2024-09-24 08:54:34', NULL, NULL),
(1048, 1, 65, '2024-09-24 08:54:36', NULL, NULL),
(1049, 1, 29, '2024-09-24 08:55:19', NULL, NULL),
(1050, 1, 65, '2024-09-24 08:55:23', NULL, NULL),
(1051, 1, 29, '2024-09-24 08:55:57', NULL, NULL),
(1052, 1, 65, '2024-09-24 08:56:00', NULL, NULL),
(1053, 1, 29, '2024-09-24 09:00:03', NULL, NULL),
(1054, 1, 65, '2024-09-24 09:00:06', NULL, NULL),
(1055, 1, 29, '2024-09-24 09:02:40', NULL, NULL),
(1056, 1, 65, '2024-09-24 09:02:43', NULL, NULL),
(1057, 1, 56, '2024-09-24 09:04:01', NULL, NULL),
(1058, 1, 29, '2024-09-24 09:04:02', NULL, NULL);
INSERT INTO `ot_clicks` (`id`, `user_id`, `page_id`, `created_at`, `deleted_at`, `updated_by`) VALUES
(1059, 1, 65, '2024-09-24 09:04:05', NULL, NULL),
(1060, 1, 29, '2024-09-24 09:04:06', NULL, NULL),
(1061, 1, 65, '2024-09-24 09:04:08', NULL, NULL),
(1062, 1, 65, '2024-09-24 09:44:49', NULL, NULL),
(1063, 1, 29, '2024-09-24 09:45:22', NULL, NULL),
(1064, 1, 29, '2024-09-24 09:46:40', NULL, NULL),
(1065, 1, 82, '2024-09-24 09:46:54', NULL, NULL),
(1066, 1, 56, '2024-09-24 09:46:58', NULL, NULL),
(1067, 1, 59, '2024-09-24 09:47:02', NULL, NULL),
(1068, 1, 83, '2024-09-24 09:49:25', NULL, NULL),
(1069, 1, 9, '2024-09-24 09:49:49', NULL, NULL),
(1070, 1, 62, '2024-09-24 09:50:52', NULL, NULL),
(1071, 1, 26, '2024-09-24 09:50:57', NULL, NULL),
(1072, 1, 62, '2024-09-24 09:51:02', NULL, NULL),
(1073, 1, 15, '2024-09-24 09:51:44', NULL, NULL),
(1074, 1, 12, '2024-09-24 09:51:46', NULL, NULL),
(1075, 1, 56, '2024-09-24 09:51:54', NULL, NULL),
(1076, 1, 56, '2024-09-24 09:55:05', NULL, NULL),
(1077, 1, 56, '2024-09-24 09:55:09', NULL, NULL),
(1078, 1, 13, '2024-09-24 09:55:18', NULL, NULL),
(1079, 1, 26, '2024-09-24 09:55:27', NULL, NULL),
(1080, 1, 15, '2024-09-24 09:59:27', NULL, NULL),
(1081, 1, 19, '2024-09-24 09:59:32', NULL, NULL),
(1082, 1, 84, '2024-09-24 10:00:21', NULL, NULL),
(1083, 1, 84, '2024-09-24 10:01:01', NULL, NULL),
(1084, 1, 84, '2024-09-24 10:01:52', NULL, NULL),
(1085, 1, 15, '2024-09-24 10:03:18', NULL, NULL),
(1086, 1, 19, '2024-09-24 10:03:23', NULL, NULL),
(1087, 1, 17, '2024-09-24 10:03:27', NULL, NULL),
(1088, 1, 78, '2024-09-24 10:15:12', NULL, NULL),
(1089, 1, 56, '2024-09-24 10:22:11', NULL, NULL),
(1090, 1, 56, '2024-09-24 10:23:12', NULL, NULL),
(1091, 1, 34, '2024-09-24 10:23:18', NULL, NULL),
(1092, 1, 15, '2024-09-24 10:23:19', NULL, NULL),
(1093, 1, 12, '2024-09-24 10:23:21', NULL, NULL),
(1094, 1, 12, '2024-09-24 10:23:43', NULL, NULL),
(1095, 1, 58, '2024-09-24 10:24:31', NULL, NULL),
(1096, NULL, 71, '2024-09-24 14:10:44', NULL, NULL),
(1097, NULL, 21, '2024-09-24 14:10:46', NULL, NULL),
(1098, NULL, 37, '2024-09-24 14:10:47', NULL, NULL),
(1099, 1, 9, '2024-09-24 14:10:49', NULL, NULL),
(1100, 1, 15, '2024-09-24 14:10:53', NULL, NULL),
(1101, 1, 69, '2024-09-24 14:10:55', NULL, NULL),
(1102, 1, 69, '2024-09-24 14:11:54', NULL, NULL),
(1103, 1, 56, '2024-09-24 14:12:02', NULL, NULL),
(1104, 1, 63, '2024-09-24 14:12:07', NULL, NULL),
(1105, 1, 67, '2024-09-24 14:12:14', NULL, NULL),
(1106, 1, 67, '2024-09-24 14:13:06', NULL, NULL),
(1107, 1, 56, '2024-09-24 14:13:10', NULL, NULL),
(1108, 1, 56, '2024-09-24 14:13:14', NULL, NULL),
(1109, 1, 67, '2024-09-24 14:13:17', NULL, NULL),
(1110, 1, 85, '2024-09-24 14:14:20', NULL, NULL),
(1111, 1, 67, '2024-09-24 14:22:31', NULL, NULL),
(1112, NULL, 20, '2024-09-24 20:18:33', NULL, NULL),
(1113, NULL, 20, '2024-09-25 11:42:45', NULL, NULL),
(1114, NULL, 37, '2024-09-25 11:42:46', NULL, NULL),
(1115, 1, 9, '2024-09-25 11:42:49', NULL, NULL),
(1116, 1, 39, '2024-09-25 11:43:08', NULL, NULL),
(1117, 1, 15, '2024-09-25 11:43:12', NULL, NULL),
(1118, 1, 17, '2024-09-25 11:43:20', NULL, NULL),
(1119, 1, 19, '2024-09-25 11:43:36', NULL, NULL),
(1120, 1, 15, '2024-09-25 11:44:03', NULL, NULL),
(1121, 1, 69, '2024-09-25 11:44:21', NULL, NULL),
(1122, 1, 15, '2024-09-25 11:44:41', NULL, NULL),
(1123, 1, 17, '2024-09-25 11:45:18', NULL, NULL),
(1124, NULL, 21, '2024-09-25 11:46:04', NULL, NULL),
(1125, NULL, 37, '2024-09-25 11:46:05', NULL, NULL),
(1126, 2, 9, '2024-09-25 11:46:13', NULL, NULL),
(1127, NULL, 21, '2024-09-25 11:46:18', NULL, NULL),
(1128, NULL, 37, '2024-09-25 11:46:18', NULL, NULL),
(1129, 1, 9, '2024-09-25 11:46:23', NULL, NULL),
(1130, 1, 15, '2024-09-25 11:46:25', NULL, NULL),
(1131, 1, 17, '2024-09-25 11:46:28', NULL, NULL),
(1132, NULL, 20, '2024-09-26 17:48:16', NULL, NULL),
(1133, NULL, 20, '2024-09-26 17:56:08', NULL, NULL),
(1134, NULL, 37, '2024-09-26 17:56:11', NULL, NULL),
(1135, 1, 9, '2024-09-26 17:56:13', NULL, NULL),
(1136, 1, 37, '2024-09-26 17:56:15', NULL, NULL),
(1137, 1, 9, '2024-09-26 17:56:24', NULL, NULL),
(1138, 1, 9, '2024-09-26 17:56:26', NULL, NULL),
(1139, 1, 13, '2024-09-26 17:56:28', NULL, NULL),
(1140, 1, 86, '2024-09-26 17:56:54', NULL, NULL),
(1141, 1, 87, '2024-09-26 17:56:56', NULL, NULL),
(1142, 1, 88, '2024-09-26 17:57:32', NULL, NULL),
(1143, 1, 89, '2024-09-26 17:57:37', NULL, NULL),
(1144, NULL, 87, '2024-09-26 17:57:39', NULL, NULL),
(1145, NULL, 90, '2024-09-26 18:05:34', NULL, NULL),
(1146, NULL, 91, '2024-09-26 18:05:35', NULL, NULL),
(1147, 1, 88, '2024-09-26 18:05:36', NULL, NULL),
(1148, 1, 92, '2024-09-26 18:05:37', NULL, NULL),
(1149, 1, 93, '2024-09-26 18:05:37', NULL, NULL),
(1150, 1, 91, '2024-09-26 18:05:37', NULL, NULL),
(1151, 1, 94, '2024-09-26 18:05:37', NULL, NULL),
(1152, 1, 88, '2024-09-26 18:05:39', NULL, NULL),
(1153, 1, 92, '2024-09-26 18:05:39', NULL, NULL),
(1154, 1, 91, '2024-09-26 18:05:40', NULL, NULL),
(1155, 1, 94, '2024-09-26 18:05:40', NULL, NULL),
(1156, 1, 93, '2024-09-26 18:05:40', NULL, NULL),
(1157, 1, 94, '2024-09-26 18:05:40', NULL, NULL),
(1158, 1, 88, '2024-09-26 18:05:55', NULL, NULL),
(1159, 1, 93, '2024-09-26 18:05:55', NULL, NULL),
(1160, 1, 94, '2024-09-26 18:05:55', NULL, NULL),
(1161, 1, 88, '2024-09-26 18:05:56', NULL, NULL),
(1162, 1, 95, '2024-09-26 18:06:00', NULL, NULL),
(1163, 1, 95, '2024-09-26 18:06:44', NULL, NULL),
(1164, 1, 95, '2024-09-26 18:06:45', NULL, NULL),
(1165, 1, 95, '2024-09-26 18:06:46', NULL, NULL),
(1166, 1, 95, '2024-09-26 18:06:47', NULL, NULL),
(1167, 1, 95, '2024-09-26 18:07:04', NULL, NULL),
(1168, NULL, 96, '2024-09-26 21:15:44', NULL, NULL),
(1169, NULL, 97, '2024-09-26 21:15:46', NULL, NULL),
(1170, NULL, 98, '2024-09-26 21:15:48', NULL, NULL),
(1171, 1, 99, '2024-09-26 21:15:49', NULL, NULL),
(1172, 1, 100, '2024-09-26 21:15:53', NULL, NULL),
(1173, 1, 100, '2024-09-26 21:57:14', NULL, NULL),
(1174, 1, 100, '2024-09-26 22:08:35', NULL, NULL),
(1175, 1, 101, '2024-09-26 22:13:16', NULL, NULL),
(1176, 1, 100, '2024-09-26 22:13:19', NULL, NULL),
(1177, 1, 102, '2024-09-26 22:13:21', NULL, NULL),
(1178, 1, 102, '2024-09-26 22:14:14', NULL, NULL),
(1179, 1, 102, '2024-09-26 22:14:16', NULL, NULL),
(1180, 1, 102, '2024-09-26 22:14:18', NULL, NULL),
(1181, 1, 103, '2024-09-26 22:16:55', NULL, NULL),
(1182, 1, 104, '2024-09-26 22:16:59', NULL, NULL),
(1183, 1, 100, '2024-09-26 22:20:53', NULL, NULL),
(1184, 1, 100, '2024-09-26 22:22:46', NULL, NULL),
(1185, 1, 102, '2024-09-26 22:22:47', NULL, NULL),
(1186, 1, 102, '2024-09-26 22:23:28', NULL, NULL),
(1187, 1, 100, '2024-09-26 22:27:23', NULL, NULL),
(1188, 1, 102, '2024-09-26 22:27:54', NULL, NULL),
(1189, 1, 102, '2024-09-26 22:28:52', NULL, NULL),
(1190, 1, 102, '2024-09-26 22:30:10', NULL, NULL),
(1191, 1, 102, '2024-09-26 22:30:11', NULL, NULL),
(1192, 1, 102, '2024-09-26 22:30:51', NULL, NULL),
(1193, 1, 102, '2024-09-26 22:30:52', NULL, NULL),
(1194, 1, 102, '2024-09-26 22:31:55', NULL, NULL),
(1195, 1, 102, '2024-09-26 22:35:22', NULL, NULL),
(1196, 1, 105, '2024-09-26 22:35:28', NULL, NULL),
(1197, 1, 105, '2024-09-26 22:37:01', NULL, NULL),
(1198, 1, 100, '2024-09-26 22:37:05', NULL, NULL),
(1199, 1, 102, '2024-09-26 22:37:07', NULL, NULL),
(1200, 1, 106, '2024-09-26 22:37:12', NULL, NULL),
(1201, 1, 100, '2024-09-26 22:46:42', NULL, NULL),
(1202, 1, 107, '2024-09-26 22:46:43', NULL, NULL),
(1203, 1, 107, '2024-09-26 22:47:04', NULL, NULL),
(1204, 1, 100, '2024-09-26 22:49:32', NULL, NULL),
(1205, 1, 100, '2024-09-26 22:49:33', NULL, NULL),
(1206, 1, 102, '2024-09-26 22:49:39', NULL, NULL),
(1207, 1, 102, '2024-09-26 22:56:08', NULL, NULL),
(1208, 1, 102, '2024-09-26 22:57:58', NULL, NULL),
(1209, 1, 107, '2024-09-26 22:57:59', NULL, NULL),
(1210, 1, 107, '2024-09-26 22:59:48', NULL, NULL),
(1211, 1, 107, '2024-09-26 22:59:49', NULL, NULL),
(1212, 1, 102, '2024-09-26 23:03:06', NULL, NULL),
(1213, 1, 107, '2024-09-26 23:03:07', NULL, NULL),
(1214, 1, 103, '2024-09-26 23:03:13', NULL, NULL),
(1215, 1, 108, '2024-09-26 23:03:16', NULL, NULL),
(1216, 1, 108, '2024-09-26 23:04:13', NULL, NULL),
(1217, 1, 103, '2024-09-26 23:29:59', NULL, NULL),
(1218, 1, 104, '2024-09-26 23:30:01', NULL, NULL),
(1219, 1, 104, '2024-09-26 23:30:02', NULL, NULL),
(1220, 1, 104, '2024-09-26 23:30:07', NULL, NULL),
(1221, 1, 104, '2024-09-26 23:31:39', NULL, NULL),
(1222, 1, 104, '2024-09-26 23:31:41', NULL, NULL),
(1223, 1, 104, '2024-09-26 23:33:14', NULL, NULL),
(1224, 1, 104, '2024-09-26 23:33:16', NULL, NULL),
(1225, 1, 104, '2024-09-26 23:33:23', NULL, NULL),
(1226, 1, 104, '2024-09-26 23:33:25', NULL, NULL),
(1227, 1, 99, '2024-09-26 23:33:26', NULL, NULL),
(1228, 1, 103, '2024-09-26 23:33:30', NULL, NULL),
(1229, 1, 103, '2024-09-26 23:33:35', NULL, NULL),
(1230, 1, 103, '2024-09-26 23:36:25', NULL, NULL),
(1231, 1, 103, '2024-09-26 23:36:28', NULL, NULL),
(1232, 1, 108, '2024-09-26 23:36:30', NULL, NULL),
(1233, NULL, 109, '2024-09-27 07:12:15', NULL, NULL),
(1234, NULL, 98, '2024-09-27 07:12:20', NULL, NULL),
(1235, 1, 99, '2024-09-27 07:12:23', NULL, NULL),
(1236, 1, 99, '2024-09-27 07:13:30', NULL, NULL),
(1237, 1, 99, '2024-09-27 07:13:31', NULL, NULL),
(1238, 1, 99, '2024-09-27 07:13:32', NULL, NULL),
(1239, 1, 99, '2024-09-27 07:14:25', NULL, NULL),
(1240, 1, 110, '2024-09-27 07:16:27', NULL, NULL),
(1241, 1, 111, '2024-09-27 07:16:30', NULL, NULL),
(1242, 1, 112, '2024-09-27 07:16:53', NULL, NULL),
(1243, 1, 112, '2024-09-27 07:17:25', NULL, NULL),
(1244, 1, 103, '2024-09-27 07:18:00', NULL, NULL),
(1245, NULL, 109, '2024-09-27 23:29:23', NULL, NULL),
(1246, NULL, 113, '2024-09-27 23:29:28', NULL, NULL),
(1247, NULL, 98, '2024-09-27 23:29:35', NULL, NULL),
(1248, NULL, 114, '2024-09-27 23:29:37', NULL, NULL),
(1249, NULL, 114, '2024-09-27 23:31:28', NULL, NULL),
(1250, NULL, 114, '2024-09-27 23:34:00', NULL, NULL),
(1251, NULL, 114, '2024-09-27 23:34:03', NULL, NULL),
(1252, NULL, 114, '2024-09-27 23:40:25', NULL, NULL),
(1253, NULL, 109, '2024-09-28 08:32:37', NULL, NULL),
(1254, NULL, 98, '2024-09-28 08:34:38', NULL, NULL),
(1255, NULL, 114, '2024-09-28 08:34:41', NULL, NULL),
(1256, NULL, 114, '2024-09-28 08:35:21', NULL, NULL),
(1257, NULL, 114, '2024-09-28 08:35:22', NULL, NULL),
(1258, NULL, 114, '2024-09-28 08:38:33', NULL, NULL),
(1259, NULL, 114, '2024-09-28 08:39:02', NULL, NULL),
(1260, NULL, 114, '2024-09-28 08:43:17', NULL, NULL),
(1261, 1, 99, '2024-09-28 08:49:24', NULL, NULL),
(1262, 1, 100, '2024-09-28 08:49:39', NULL, NULL),
(1263, 1, 105, '2024-09-28 08:49:42', NULL, NULL),
(1264, 1, 115, '2024-09-28 08:50:06', NULL, NULL),
(1265, 1, 115, '2024-09-28 08:53:56', NULL, NULL),
(1266, 1, 115, '2024-09-28 08:53:57', NULL, NULL),
(1267, 1, 116, '2024-09-28 08:54:00', NULL, NULL),
(1268, 1, 115, '2024-09-28 08:54:01', NULL, NULL),
(1269, 1, 103, '2024-09-28 08:54:52', NULL, NULL),
(1270, 1, 103, '2024-09-28 08:55:24', NULL, NULL),
(1271, 1, 103, '2024-09-28 08:55:25', NULL, NULL),
(1272, 1, 103, '2024-09-28 08:55:34', NULL, NULL),
(1273, 1, 103, '2024-09-28 08:55:35', NULL, NULL),
(1274, 1, 103, '2024-09-28 08:56:14', NULL, NULL),
(1275, 1, 117, '2024-09-28 08:56:51', NULL, NULL),
(1276, 1, 103, '2024-09-28 09:00:20', NULL, NULL),
(1277, 1, 117, '2024-09-28 09:00:21', NULL, NULL),
(1278, 1, 103, '2024-09-28 09:00:24', NULL, NULL),
(1279, 1, 103, '2024-09-28 09:00:36', NULL, NULL),
(1280, 1, 103, '2024-09-28 09:00:36', NULL, NULL),
(1281, 1, 117, '2024-09-28 09:00:45', NULL, NULL),
(1282, 1, 103, '2024-09-28 09:01:18', NULL, NULL),
(1283, 1, 103, '2024-09-28 09:01:19', NULL, NULL),
(1284, 1, 118, '2024-09-28 09:01:24', NULL, NULL),
(1285, 1, 103, '2024-09-28 09:05:26', NULL, NULL),
(1286, 1, 103, '2024-09-28 09:36:03', NULL, NULL),
(1287, 1, 101, '2024-09-28 09:36:06', NULL, NULL),
(1288, 1, 100, '2024-09-28 11:24:25', NULL, NULL),
(1289, 1, 102, '2024-09-28 11:25:07', NULL, NULL),
(1290, 1, 102, '2024-09-28 11:26:13', NULL, NULL),
(1291, 1, 103, '2024-09-28 11:26:15', NULL, NULL),
(1292, 1, 108, '2024-09-28 11:26:19', NULL, NULL),
(1293, 1, 108, '2024-09-28 11:27:00', NULL, NULL),
(1294, 1, 100, '2024-09-28 11:27:39', NULL, NULL),
(1295, 1, 102, '2024-09-28 11:27:48', NULL, NULL),
(1296, NULL, 96, '2024-09-28 13:28:06', NULL, NULL),
(1297, NULL, 97, '2024-09-28 13:28:08', NULL, NULL),
(1298, NULL, 98, '2024-09-28 13:28:10', NULL, NULL),
(1299, 1, 99, '2024-09-28 13:28:12', NULL, NULL),
(1300, 1, 119, '2024-09-28 13:28:19', NULL, NULL),
(1301, NULL, 109, '2024-10-08 11:50:53', NULL, NULL),
(1302, NULL, 98, '2024-10-08 11:50:56', NULL, NULL),
(1303, 1, 99, '2024-10-08 11:50:57', NULL, NULL),
(1304, 1, 100, '2024-10-08 11:51:01', NULL, NULL),
(1305, 1, 100, '2024-10-08 11:55:28', NULL, NULL),
(1306, 1, 100, '2024-10-08 11:55:30', NULL, NULL),
(1307, NULL, 97, '2024-10-08 11:55:48', NULL, NULL),
(1308, NULL, 98, '2024-10-08 11:55:49', NULL, NULL),
(1309, 1, 99, '2024-10-08 11:55:51', NULL, NULL),
(1310, 1, 99, '2024-10-08 12:56:52', NULL, NULL),
(1311, NULL, 97, '2024-10-08 13:04:40', NULL, NULL),
(1312, NULL, 98, '2024-10-08 13:04:41', NULL, NULL),
(1313, 1, 99, '2024-10-08 13:04:43', NULL, NULL),
(1314, 1, 99, '2024-10-08 13:09:51', NULL, NULL),
(1315, NULL, 97, '2024-10-08 13:10:06', NULL, NULL),
(1316, NULL, 98, '2024-10-08 13:10:07', NULL, NULL),
(1317, 1, 99, '2024-10-08 13:10:08', NULL, NULL),
(1318, 1, 99, '2024-10-08 13:10:16', NULL, NULL),
(1319, 1, 99, '2024-10-08 13:11:39', NULL, NULL),
(1320, 1, 120, '2024-10-08 13:12:01', NULL, NULL),
(1321, 1, 99, '2024-10-08 13:12:04', NULL, NULL),
(1322, 1, 99, '2024-10-08 13:19:54', NULL, NULL),
(1323, NULL, 109, '2024-10-09 10:37:44', NULL, NULL),
(1324, NULL, 109, '2024-10-09 10:59:12', NULL, NULL),
(1325, NULL, 98, '2024-10-09 10:59:14', NULL, NULL),
(1326, NULL, 96, '2024-10-09 15:25:39', NULL, NULL),
(1327, NULL, 97, '2024-10-09 15:25:42', NULL, NULL),
(1328, NULL, 98, '2024-10-09 15:25:44', NULL, NULL),
(1329, 1, 99, '2024-10-09 15:25:46', NULL, NULL),
(1330, 1, 121, '2024-10-09 15:25:48', NULL, NULL),
(1331, 1, 122, '2024-10-09 15:25:49', NULL, NULL),
(1332, 1, 110, '2024-10-09 15:26:01', NULL, NULL),
(1333, 1, 121, '2024-10-09 16:21:20', NULL, NULL),
(1334, 1, 121, '2024-10-09 16:23:56', NULL, NULL),
(1335, 1, 121, '2024-10-09 16:25:06', NULL, NULL),
(1336, 1, 121, '2024-10-09 16:25:42', NULL, NULL),
(1337, 1, 123, '2024-10-09 16:25:44', NULL, NULL),
(1338, 1, 121, '2024-10-09 16:26:44', NULL, NULL),
(1339, 1, 121, '2024-10-09 16:28:07', NULL, NULL),
(1340, 1, 121, '2024-10-09 16:28:09', NULL, NULL),
(1341, 1, 121, '2024-10-09 16:31:02', NULL, NULL),
(1342, 1, 121, '2024-10-09 16:31:13', NULL, NULL),
(1343, 1, 121, '2024-10-09 16:31:23', NULL, NULL),
(1344, 1, 121, '2024-10-09 16:31:25', NULL, NULL),
(1345, 1, 117, '2024-10-09 16:31:30', NULL, NULL),
(1346, 1, 124, '2024-10-09 16:32:08', NULL, NULL),
(1347, 1, 125, '2024-10-09 16:32:10', NULL, NULL),
(1348, 1, 121, '2024-10-09 16:32:23', NULL, NULL),
(1349, 1, 121, '2024-10-09 16:33:57', NULL, NULL),
(1350, 1, 121, '2024-10-09 16:34:11', NULL, NULL),
(1351, 1, 121, '2024-10-09 16:34:21', NULL, NULL),
(1352, 1, 117, '2024-10-09 16:34:29', NULL, NULL),
(1353, 1, 121, '2024-10-09 16:38:21', NULL, NULL),
(1354, 1, 123, '2024-10-09 16:38:22', NULL, NULL),
(1355, 1, 126, '2024-10-09 16:39:34', NULL, NULL),
(1356, 1, 126, '2024-10-09 16:40:30', NULL, NULL),
(1357, 1, 121, '2024-10-09 16:40:33', NULL, NULL),
(1358, 1, 127, '2024-10-09 16:41:46', NULL, NULL),
(1359, 1, 128, '2024-10-09 16:41:53', NULL, NULL),
(1360, 1, 129, '2024-10-09 16:41:57', NULL, NULL),
(1361, 1, 121, '2024-10-09 16:42:04', NULL, NULL),
(1362, 1, 130, '2024-10-09 16:42:09', NULL, NULL),
(1363, 1, 131, '2024-10-09 16:42:12', NULL, NULL),
(1364, 1, 131, '2024-10-09 17:01:14', NULL, NULL),
(1365, 1, 121, '2024-10-09 17:03:20', NULL, NULL),
(1366, 1, 124, '2024-10-09 17:03:27', NULL, NULL),
(1367, 1, 125, '2024-10-09 17:03:28', NULL, NULL),
(1368, 1, 130, '2024-10-09 17:03:32', NULL, NULL),
(1369, 1, 130, '2024-10-09 17:05:10', NULL, NULL),
(1370, 1, 130, '2024-10-09 17:05:12', NULL, NULL),
(1371, 1, 130, '2024-10-09 17:06:49', NULL, NULL),
(1372, 1, 130, '2024-10-09 17:10:14', NULL, NULL),
(1373, 1, 130, '2024-10-09 17:11:06', NULL, NULL),
(1374, 1, 130, '2024-10-09 17:11:07', NULL, NULL),
(1375, 1, 132, '2024-10-09 17:11:10', NULL, NULL),
(1376, 1, 131, '2024-10-09 17:11:11', NULL, NULL),
(1377, 1, 131, '2024-10-09 17:11:15', NULL, NULL),
(1378, 1, 131, '2024-10-09 17:16:17', NULL, NULL),
(1379, 1, 131, '2024-10-09 17:16:18', NULL, NULL),
(1380, 1, 131, '2024-10-09 17:16:24', NULL, NULL),
(1381, 1, 131, '2024-10-09 17:19:18', NULL, NULL),
(1382, 1, 131, '2024-10-09 17:19:35', NULL, NULL),
(1383, 1, 131, '2024-10-09 17:21:12', NULL, NULL),
(1384, 1, 131, '2024-10-09 17:21:17', NULL, NULL),
(1385, 1, 131, '2024-10-09 17:21:18', NULL, NULL),
(1386, 1, 131, '2024-10-09 17:21:28', NULL, NULL),
(1387, 1, 131, '2024-10-09 17:21:46', NULL, NULL),
(1388, 1, 131, '2024-10-09 17:22:17', NULL, NULL),
(1389, 1, 131, '2024-10-09 17:23:32', NULL, NULL),
(1390, 1, 131, '2024-10-09 17:23:36', NULL, NULL),
(1391, 1, 131, '2024-10-09 17:24:21', NULL, NULL),
(1392, 1, 131, '2024-10-09 17:25:53', NULL, NULL),
(1393, 1, 131, '2024-10-09 17:26:26', NULL, NULL),
(1394, 1, 131, '2024-10-09 17:28:00', NULL, NULL),
(1395, 1, 131, '2024-10-09 17:28:33', NULL, NULL),
(1396, 1, 131, '2024-10-09 17:29:14', NULL, NULL),
(1397, 1, 131, '2024-10-09 17:29:40', NULL, NULL),
(1398, 1, 131, '2024-10-09 17:30:05', NULL, NULL),
(1399, 1, 131, '2024-10-09 17:30:45', NULL, NULL),
(1400, 1, 131, '2024-10-09 17:31:23', NULL, NULL),
(1401, 1, 131, '2024-10-09 17:31:41', NULL, NULL),
(1402, 1, 131, '2024-10-09 17:31:44', NULL, NULL),
(1403, 1, 131, '2024-10-09 17:32:03', NULL, NULL),
(1404, 1, 131, '2024-10-09 17:32:16', NULL, NULL),
(1405, 1, 121, '2024-10-09 17:33:56', NULL, NULL),
(1406, 1, 133, '2024-10-09 17:34:18', NULL, NULL),
(1407, 1, 134, '2024-10-09 17:34:22', NULL, NULL),
(1408, 1, 121, '2024-10-09 17:34:25', NULL, NULL),
(1409, 1, 130, '2024-10-09 17:34:28', NULL, NULL),
(1410, 1, 130, '2024-10-09 17:34:47', NULL, NULL),
(1411, 1, 121, '2024-10-09 17:35:00', NULL, NULL),
(1412, 1, 134, '2024-10-09 17:35:04', NULL, NULL),
(1413, 1, 135, '2024-10-09 17:38:23', NULL, NULL),
(1414, 1, 135, '2024-10-09 17:39:53', NULL, NULL),
(1415, 1, 99, '2024-10-09 17:40:34', NULL, NULL),
(1416, 1, 124, '2024-10-09 17:49:44', NULL, NULL),
(1417, 1, 124, '2024-10-09 17:49:45', NULL, NULL),
(1418, 1, 124, '2024-10-09 17:49:54', NULL, NULL),
(1419, 1, 125, '2024-10-09 17:49:55', NULL, NULL),
(1420, 1, 124, '2024-10-09 17:49:59', NULL, NULL),
(1421, 1, 124, '2024-10-09 17:50:00', NULL, NULL),
(1422, 1, 125, '2024-10-09 17:50:00', NULL, NULL),
(1423, 1, 125, '2024-10-09 17:50:01', NULL, NULL),
(1424, 1, 124, '2024-10-09 17:50:02', NULL, NULL),
(1425, 1, 125, '2024-10-09 17:50:02', NULL, NULL),
(1426, 1, 123, '2024-10-09 17:50:09', NULL, NULL),
(1427, 1, 134, '2024-10-09 17:50:31', NULL, NULL),
(1428, 1, 124, '2024-10-09 17:50:34', NULL, NULL),
(1429, 1, 125, '2024-10-09 17:50:35', NULL, NULL),
(1430, 1, 134, '2024-10-09 17:50:36', NULL, NULL),
(1431, 1, 134, '2024-10-09 17:51:23', NULL, NULL),
(1432, 1, 124, '2024-10-09 17:51:26', NULL, NULL),
(1433, 1, 125, '2024-10-09 17:51:27', NULL, NULL),
(1434, 1, 134, '2024-10-09 17:51:27', NULL, NULL),
(1435, 1, 124, '2024-10-09 17:51:29', NULL, NULL),
(1436, 1, 125, '2024-10-09 17:51:29', NULL, NULL),
(1437, 1, 124, '2024-10-09 17:52:19', NULL, NULL),
(1438, 1, 125, '2024-10-09 17:52:20', NULL, NULL),
(1439, 1, 124, '2024-10-09 17:53:01', NULL, NULL),
(1440, 1, 125, '2024-10-09 17:53:02', NULL, NULL),
(1441, 1, 125, '2024-10-09 17:53:05', NULL, NULL),
(1442, 1, 124, '2024-10-09 17:53:25', NULL, NULL),
(1443, 1, 125, '2024-10-09 17:53:27', NULL, NULL),
(1444, 1, 125, '2024-10-09 17:53:27', NULL, NULL),
(1445, 1, 125, '2024-10-09 17:53:28', NULL, NULL),
(1446, 1, 124, '2024-10-09 17:53:37', NULL, NULL),
(1447, 1, 124, '2024-10-09 17:53:38', NULL, NULL),
(1448, 1, 125, '2024-10-09 17:53:38', NULL, NULL),
(1449, 1, 125, '2024-10-09 17:53:40', NULL, NULL),
(1450, 1, 124, '2024-10-09 17:54:12', NULL, NULL),
(1451, 1, 136, '2024-10-09 18:08:06', NULL, NULL),
(1452, 1, 136, '2024-10-09 18:08:49', NULL, NULL),
(1453, 1, 136, '2024-10-09 18:08:51', NULL, NULL),
(1454, 1, 136, '2024-10-09 18:09:07', NULL, NULL),
(1455, 1, 136, '2024-10-09 18:09:32', NULL, NULL),
(1456, 1, 136, '2024-10-09 18:09:36', NULL, NULL),
(1457, 1, 136, '2024-10-09 18:10:32', NULL, NULL),
(1458, 1, 136, '2024-10-09 18:10:34', NULL, NULL),
(1459, 1, 136, '2024-10-09 18:10:41', NULL, NULL),
(1460, 1, 136, '2024-10-09 18:10:41', NULL, NULL),
(1461, 1, 136, '2024-10-09 18:11:26', NULL, NULL),
(1462, 1, 136, '2024-10-09 18:11:31', NULL, NULL),
(1463, 1, 136, '2024-10-09 18:11:33', NULL, NULL),
(1464, 1, 136, '2024-10-09 18:11:36', NULL, NULL),
(1465, 1, 136, '2024-10-09 18:11:37', NULL, NULL),
(1466, 1, 136, '2024-10-09 18:11:37', NULL, NULL),
(1467, 1, 136, '2024-10-09 18:14:56', NULL, NULL),
(1468, 1, 136, '2024-10-09 18:15:23', NULL, NULL),
(1469, 1, 121, '2024-10-09 18:15:26', NULL, NULL),
(1470, 1, 130, '2024-10-09 18:15:28', NULL, NULL),
(1471, 1, 121, '2024-10-09 18:16:28', NULL, NULL),
(1472, 1, 137, '2024-10-09 18:16:33', NULL, NULL),
(1473, 1, 137, '2024-10-09 18:16:35', NULL, NULL),
(1474, 1, 137, '2024-10-09 18:17:24', NULL, NULL),
(1475, 1, 137, '2024-10-09 18:17:29', NULL, NULL),
(1476, 1, 121, '2024-10-09 18:19:07', NULL, NULL),
(1477, 1, 121, '2024-10-09 18:22:04', NULL, NULL),
(1478, 1, 121, '2024-10-09 18:22:22', NULL, NULL),
(1479, 1, 121, '2024-10-09 18:22:23', NULL, NULL),
(1480, 1, 121, '2024-10-09 18:23:42', NULL, NULL),
(1481, 1, 135, '2024-10-09 18:23:46', NULL, NULL),
(1482, 1, 121, '2024-10-09 18:23:50', NULL, NULL),
(1483, 1, 121, '2024-10-09 18:23:59', NULL, NULL),
(1484, 1, 130, '2024-10-09 18:24:05', NULL, NULL),
(1485, 1, 99, '2024-10-09 18:24:31', NULL, NULL),
(1486, 1, 99, '2024-10-09 18:25:04', NULL, NULL),
(1487, 1, 99, '2024-10-09 18:25:05', NULL, NULL),
(1488, 1, 99, '2024-10-09 18:25:24', NULL, NULL),
(1489, 1, 99, '2024-10-09 18:25:25', NULL, NULL),
(1490, 1, 99, '2024-10-09 18:25:26', NULL, NULL),
(1491, 1, 138, '2024-10-09 18:26:05', NULL, NULL),
(1492, 1, 138, '2024-10-09 18:26:38', NULL, NULL),
(1493, 1, 138, '2024-10-09 18:27:16', NULL, NULL),
(1494, 1, 138, '2024-10-09 18:27:18', NULL, NULL),
(1495, 1, 138, '2024-10-09 18:28:16', NULL, NULL),
(1496, 1, 138, '2024-10-09 18:28:30', NULL, NULL),
(1497, 1, 138, '2024-10-09 18:30:34', NULL, NULL),
(1498, 1, 138, '2024-10-09 18:30:42', NULL, NULL),
(1499, 1, 138, '2024-10-09 18:30:45', NULL, NULL),
(1500, 1, 112, '2024-10-09 18:31:20', NULL, NULL),
(1501, 1, 112, '2024-10-09 18:31:30', NULL, NULL),
(1502, 1, 112, '2024-10-09 18:31:31', NULL, NULL),
(1503, 1, 112, '2024-10-09 18:31:32', NULL, NULL),
(1504, 1, 112, '2024-10-09 18:31:43', NULL, NULL),
(1505, 1, 112, '2024-10-09 18:31:45', NULL, NULL),
(1506, 1, 112, '2024-10-09 18:32:38', NULL, NULL),
(1507, 1, 112, '2024-10-09 18:32:39', NULL, NULL),
(1508, 1, 112, '2024-10-09 18:32:42', NULL, NULL),
(1509, 1, 112, '2024-10-09 18:32:43', NULL, NULL),
(1510, 1, 112, '2024-10-09 18:32:47', NULL, NULL),
(1511, 1, 112, '2024-10-09 18:32:48', NULL, NULL),
(1512, 1, 112, '2024-10-09 18:32:49', NULL, NULL),
(1513, 1, 112, '2024-10-09 18:32:49', NULL, NULL),
(1514, 1, 112, '2024-10-09 18:32:49', NULL, NULL),
(1515, 1, 112, '2024-10-09 18:32:49', NULL, NULL),
(1516, 1, 112, '2024-10-09 18:33:09', NULL, NULL),
(1517, 1, 112, '2024-10-09 18:33:10', NULL, NULL),
(1518, 1, 112, '2024-10-09 18:33:11', NULL, NULL),
(1519, 1, 112, '2024-10-09 18:33:16', NULL, NULL),
(1520, 1, 112, '2024-10-09 18:33:22', NULL, NULL),
(1521, 1, 112, '2024-10-09 18:33:23', NULL, NULL),
(1522, 1, 112, '2024-10-09 18:33:28', NULL, NULL),
(1523, 1, 112, '2024-10-09 18:33:29', NULL, NULL),
(1524, 1, 112, '2024-10-09 18:33:30', NULL, NULL),
(1525, 1, 112, '2024-10-09 18:33:30', NULL, NULL),
(1526, 1, 112, '2024-10-09 18:33:34', NULL, NULL),
(1527, 1, 112, '2024-10-09 18:33:35', NULL, NULL),
(1528, 1, 112, '2024-10-09 18:34:12', NULL, NULL),
(1529, 1, 138, '2024-10-09 18:34:16', NULL, NULL),
(1530, 1, 121, '2024-10-09 18:34:26', NULL, NULL),
(1531, 1, 130, '2024-10-09 18:34:29', NULL, NULL),
(1532, 1, 128, '2024-10-09 18:34:32', NULL, NULL),
(1533, 1, 130, '2024-10-09 18:34:40', NULL, NULL),
(1534, 1, 130, '2024-10-09 18:34:42', NULL, NULL),
(1535, 1, 128, '2024-10-09 18:34:43', NULL, NULL),
(1536, 1, 128, '2024-10-09 18:34:44', NULL, NULL),
(1537, 1, 121, '2024-10-09 18:35:19', NULL, NULL),
(1538, 1, 123, '2024-10-09 18:35:21', NULL, NULL),
(1539, 1, 121, '2024-10-09 18:35:32', NULL, NULL),
(1540, 1, 123, '2024-10-09 18:36:17', NULL, NULL),
(1541, 1, 123, '2024-10-09 18:36:18', NULL, NULL),
(1542, 1, 123, '2024-10-09 18:36:42', NULL, NULL),
(1543, 1, 123, '2024-10-09 18:36:43', NULL, NULL),
(1544, 1, 130, '2024-10-09 18:37:05', NULL, NULL),
(1545, 1, 130, '2024-10-09 18:37:08', NULL, NULL),
(1546, 1, 130, '2024-10-09 18:37:09', NULL, NULL),
(1547, 1, 130, '2024-10-09 18:37:14', NULL, NULL),
(1548, 1, 130, '2024-10-09 18:37:15', NULL, NULL),
(1549, 1, 121, '2024-10-09 18:37:19', NULL, NULL),
(1550, 1, 123, '2024-10-09 18:38:22', NULL, NULL),
(1551, 1, 123, '2024-10-09 18:38:24', NULL, NULL),
(1552, 1, 123, '2024-10-09 18:38:31', NULL, NULL),
(1553, 1, 123, '2024-10-09 18:38:32', NULL, NULL),
(1554, 1, 123, '2024-10-09 18:38:33', NULL, NULL),
(1555, 1, 123, '2024-10-09 18:38:42', NULL, NULL),
(1556, 1, 123, '2024-10-09 18:38:43', NULL, NULL),
(1557, 1, 123, '2024-10-09 18:38:45', NULL, NULL),
(1558, 1, 123, '2024-10-09 18:38:45', NULL, NULL),
(1559, 1, 123, '2024-10-09 18:38:45', NULL, NULL),
(1560, 1, 123, '2024-10-09 18:39:03', NULL, NULL),
(1561, 1, 123, '2024-10-09 18:39:04', NULL, NULL),
(1562, 1, 123, '2024-10-09 18:39:08', NULL, NULL),
(1563, 1, 123, '2024-10-09 18:39:08', NULL, NULL),
(1564, 1, 101, '2024-10-09 18:39:22', NULL, NULL),
(1565, 1, 101, '2024-10-09 18:40:31', NULL, NULL),
(1566, 1, 101, '2024-10-09 18:40:36', NULL, NULL),
(1567, 1, 101, '2024-10-09 18:40:49', NULL, NULL),
(1568, 1, 101, '2024-10-09 18:40:51', NULL, NULL),
(1569, 1, 101, '2024-10-09 18:41:16', NULL, NULL),
(1570, 1, 101, '2024-10-09 18:41:16', NULL, NULL),
(1571, 1, 101, '2024-10-09 18:42:57', NULL, NULL),
(1572, 1, 121, '2024-10-09 18:43:10', NULL, NULL),
(1573, 1, 130, '2024-10-09 18:43:13', NULL, NULL),
(1574, 1, 130, '2024-10-09 18:43:58', NULL, NULL),
(1575, 1, 130, '2024-10-09 18:43:59', NULL, NULL),
(1576, 1, 130, '2024-10-09 18:44:28', NULL, NULL),
(1577, 1, 130, '2024-10-09 18:44:47', NULL, NULL),
(1578, 1, 130, '2024-10-09 18:44:48', NULL, NULL),
(1579, 1, 130, '2024-10-09 18:47:59', NULL, NULL),
(1580, 1, 130, '2024-10-09 18:48:51', NULL, NULL),
(1581, 1, 130, '2024-10-09 18:48:52', NULL, NULL),
(1582, 1, 130, '2024-10-09 18:48:53', NULL, NULL),
(1583, 1, 130, '2024-10-09 18:49:04', NULL, NULL),
(1584, 1, 130, '2024-10-09 18:49:05', NULL, NULL),
(1585, 1, 130, '2024-10-09 18:49:25', NULL, NULL),
(1586, 1, 121, '2024-10-09 18:51:12', NULL, NULL),
(1587, 1, 121, '2024-10-09 18:52:01', NULL, NULL),
(1588, 1, 121, '2024-10-09 18:54:04', NULL, NULL),
(1589, 1, 121, '2024-10-09 18:54:05', NULL, NULL),
(1590, 1, 121, '2024-10-09 18:54:06', NULL, NULL),
(1591, 1, 121, '2024-10-09 18:54:22', NULL, NULL),
(1592, 1, 121, '2024-10-09 18:54:23', NULL, NULL),
(1593, 1, 121, '2024-10-09 18:55:35', NULL, NULL),
(1594, 1, 121, '2024-10-09 18:55:36', NULL, NULL),
(1595, 1, 121, '2024-10-09 18:55:37', NULL, NULL),
(1596, 1, 121, '2024-10-09 18:55:37', NULL, NULL),
(1597, 1, 121, '2024-10-09 18:55:42', NULL, NULL),
(1598, 1, 121, '2024-10-09 18:55:52', NULL, NULL),
(1599, 1, 121, '2024-10-09 18:55:53', NULL, NULL),
(1600, 1, 121, '2024-10-09 18:55:58', NULL, NULL),
(1601, 1, 121, '2024-10-09 18:55:59', NULL, NULL),
(1602, 1, 121, '2024-10-09 18:56:05', NULL, NULL),
(1603, 1, 121, '2024-10-09 18:56:06', NULL, NULL),
(1604, 1, 121, '2024-10-09 18:56:06', NULL, NULL),
(1605, 1, 121, '2024-10-09 18:56:12', NULL, NULL),
(1606, 1, 121, '2024-10-09 18:56:12', NULL, NULL),
(1607, 1, 121, '2024-10-09 18:56:13', NULL, NULL),
(1608, 1, 121, '2024-10-09 18:56:16', NULL, NULL),
(1609, 1, 121, '2024-10-09 18:56:16', NULL, NULL),
(1610, 1, 126, '2024-10-09 18:56:36', NULL, NULL),
(1611, 1, 135, '2024-10-09 18:59:26', NULL, NULL),
(1612, 1, 123, '2024-10-09 19:13:49', NULL, NULL),
(1613, 1, 130, '2024-10-09 19:13:55', NULL, NULL),
(1614, 1, 139, '2024-10-09 19:13:59', NULL, NULL),
(1615, 1, 130, '2024-10-09 19:14:51', NULL, NULL),
(1616, 1, 130, '2024-10-09 19:15:02', NULL, NULL),
(1617, 1, 130, '2024-10-09 19:15:03', NULL, NULL),
(1618, 1, 128, '2024-10-09 19:16:22', NULL, NULL),
(1619, 1, 99, '2024-10-09 19:18:06', NULL, NULL),
(1620, 1, 99, '2024-10-09 19:18:54', NULL, NULL),
(1621, 1, 99, '2024-10-09 19:19:31', NULL, NULL),
(1622, 1, 99, '2024-10-09 19:19:32', NULL, NULL),
(1623, 1, 99, '2024-10-09 19:19:42', NULL, NULL),
(1624, 1, 99, '2024-10-09 19:20:13', NULL, NULL),
(1625, 1, 99, '2024-10-09 19:20:15', NULL, NULL),
(1626, 1, 99, '2024-10-09 19:20:16', NULL, NULL),
(1627, 1, 99, '2024-10-09 19:20:51', NULL, NULL),
(1628, NULL, 97, '2024-10-09 19:20:58', NULL, NULL),
(1629, NULL, 97, '2024-10-09 19:21:26', NULL, NULL),
(1630, NULL, 97, '2024-10-09 19:21:37', NULL, NULL),
(1631, NULL, 97, '2024-10-09 19:21:38', NULL, NULL),
(1632, NULL, 97, '2024-10-09 19:21:39', NULL, NULL),
(1633, NULL, 140, '2024-10-09 19:22:04', NULL, NULL),
(1634, NULL, 140, '2024-10-09 19:22:20', NULL, NULL),
(1635, NULL, 140, '2024-10-09 19:22:20', NULL, NULL),
(1636, NULL, 140, '2024-10-09 19:22:23', NULL, NULL),
(1637, NULL, 140, '2024-10-09 19:22:37', NULL, NULL),
(1638, NULL, 140, '2024-10-09 19:22:38', NULL, NULL),
(1639, NULL, 140, '2024-10-09 19:22:48', NULL, NULL),
(1640, NULL, 140, '2024-10-09 19:22:49', NULL, NULL),
(1641, NULL, 140, '2024-10-09 19:22:53', NULL, NULL),
(1642, NULL, 140, '2024-10-09 19:23:10', NULL, NULL),
(1643, NULL, 140, '2024-10-09 19:23:13', NULL, NULL),
(1644, NULL, 140, '2024-10-09 19:23:16', NULL, NULL),
(1645, NULL, 140, '2024-10-09 19:23:51', NULL, NULL),
(1646, NULL, 140, '2024-10-09 19:23:53', NULL, NULL),
(1647, NULL, 140, '2024-10-09 19:23:57', NULL, NULL),
(1648, NULL, 140, '2024-10-09 19:23:58', NULL, NULL),
(1649, NULL, 140, '2024-10-09 19:24:06', NULL, NULL),
(1650, NULL, 140, '2024-10-09 19:24:08', NULL, NULL),
(1651, NULL, 140, '2024-10-09 19:24:31', NULL, NULL),
(1652, NULL, 140, '2024-10-09 19:24:32', NULL, NULL),
(1653, NULL, 140, '2024-10-09 19:24:42', NULL, NULL),
(1654, NULL, 140, '2024-10-09 19:24:43', NULL, NULL),
(1655, NULL, 140, '2024-10-09 19:24:54', NULL, NULL),
(1656, NULL, 141, '2024-10-09 19:25:10', NULL, NULL),
(1657, NULL, 109, '2024-10-10 08:28:51', NULL, NULL),
(1658, NULL, 141, '2024-10-10 08:28:59', NULL, NULL),
(1659, NULL, 141, '2024-10-10 08:30:20', NULL, NULL),
(1660, NULL, 141, '2024-10-10 08:30:25', NULL, NULL),
(1661, NULL, 141, '2024-10-10 08:30:38', NULL, NULL),
(1662, NULL, 141, '2024-10-10 08:30:55', NULL, NULL),
(1663, NULL, 141, '2024-10-10 08:31:43', NULL, NULL),
(1664, NULL, 141, '2024-10-10 08:31:54', NULL, NULL),
(1665, NULL, 141, '2024-10-10 08:33:33', NULL, NULL),
(1666, NULL, 142, '2024-10-10 08:33:39', NULL, NULL),
(1667, NULL, 143, '2024-10-10 08:33:40', NULL, NULL),
(1668, NULL, 142, '2024-10-10 08:35:00', NULL, NULL),
(1669, NULL, 142, '2024-10-10 08:35:11', NULL, NULL),
(1670, NULL, 143, '2024-10-10 08:35:11', NULL, NULL),
(1671, NULL, 142, '2024-10-10 08:35:46', NULL, NULL),
(1672, NULL, 143, '2024-10-10 08:35:47', NULL, NULL),
(1673, NULL, 142, '2024-10-10 08:35:47', NULL, NULL),
(1674, NULL, 143, '2024-10-10 08:35:48', NULL, NULL),
(1675, NULL, 142, '2024-10-10 08:56:58', NULL, NULL),
(1676, NULL, 143, '2024-10-10 08:56:59', NULL, NULL),
(1677, NULL, 144, '2024-10-10 12:51:53', NULL, NULL),
(1678, NULL, 98, '2024-10-10 12:52:26', NULL, NULL),
(1679, NULL, 145, '2024-10-10 12:52:34', NULL, NULL),
(1680, NULL, 145, '2024-10-10 12:53:19', NULL, NULL),
(1681, NULL, 145, '2024-10-10 12:53:21', NULL, NULL),
(1682, NULL, 114, '2024-10-10 12:53:22', NULL, NULL),
(1683, NULL, 114, '2024-10-10 12:53:37', NULL, NULL),
(1684, NULL, 145, '2024-10-10 12:53:48', NULL, NULL),
(1685, NULL, 145, '2024-10-10 12:53:56', NULL, NULL),
(1686, NULL, 145, '2024-10-10 12:53:56', NULL, NULL),
(1687, NULL, 145, '2024-10-10 12:53:57', NULL, NULL),
(1688, NULL, 114, '2024-10-10 12:57:44', NULL, NULL),
(1689, NULL, 145, '2024-10-10 12:57:47', NULL, NULL),
(1690, NULL, 114, '2024-10-10 12:57:57', NULL, NULL),
(1691, NULL, 114, '2024-10-10 12:58:09', NULL, NULL),
(1692, NULL, 114, '2024-10-10 12:58:10', NULL, NULL),
(1693, NULL, 145, '2024-10-10 12:58:11', NULL, NULL),
(1694, NULL, 114, '2024-10-10 12:58:14', NULL, NULL),
(1695, NULL, 114, '2024-10-10 12:58:16', NULL, NULL),
(1696, NULL, 114, '2024-10-10 12:58:50', NULL, NULL),
(1697, NULL, 114, '2024-10-10 12:58:51', NULL, NULL),
(1698, NULL, 145, '2024-10-10 12:59:11', NULL, NULL),
(1699, NULL, 114, '2024-10-10 12:59:14', NULL, NULL),
(1700, 1, 99, '2024-10-10 12:59:16', NULL, NULL),
(1701, 1, 99, '2024-10-10 12:59:43', NULL, NULL),
(1702, 1, 99, '2024-10-10 12:59:43', NULL, NULL),
(1703, 1, 133, '2024-10-10 12:59:59', NULL, NULL),
(1704, 1, 121, '2024-10-10 13:01:25', NULL, NULL),
(1705, 1, 121, '2024-10-10 13:02:26', NULL, NULL),
(1706, 1, 121, '2024-10-10 13:02:27', NULL, NULL),
(1707, 1, 135, '2024-10-10 13:02:43', NULL, NULL),
(1708, 1, 135, '2024-10-10 13:04:05', NULL, NULL),
(1709, 1, 121, '2024-10-10 13:04:07', NULL, NULL),
(1710, 1, 121, '2024-10-10 13:04:09', NULL, NULL),
(1711, 1, 121, '2024-10-10 13:06:18', NULL, NULL),
(1712, 1, 121, '2024-10-10 13:06:40', NULL, NULL),
(1713, 1, 121, '2024-10-10 13:06:42', NULL, NULL),
(1714, 1, 121, '2024-10-10 13:06:48', NULL, NULL),
(1715, 1, 121, '2024-10-10 13:06:49', NULL, NULL),
(1716, 1, 121, '2024-10-10 13:06:58', NULL, NULL),
(1717, 1, 121, '2024-10-10 13:12:20', NULL, NULL),
(1718, 1, 121, '2024-10-10 13:13:00', NULL, NULL),
(1719, 1, 121, '2024-10-10 13:13:08', NULL, NULL),
(1720, 1, 121, '2024-10-10 13:13:12', NULL, NULL),
(1721, 1, 130, '2024-10-10 13:13:40', NULL, NULL),
(1722, 1, 130, '2024-10-10 13:14:32', NULL, NULL),
(1723, 1, 130, '2024-10-10 13:14:45', NULL, NULL),
(1724, 1, 130, '2024-10-10 13:14:48', NULL, NULL),
(1725, 1, 121, '2024-10-10 13:15:08', NULL, NULL),
(1726, 1, 124, '2024-10-10 13:15:13', NULL, NULL),
(1727, 1, 146, '2024-10-10 13:17:46', NULL, NULL),
(1728, 1, 146, '2024-10-10 13:19:15', NULL, NULL),
(1729, 1, 146, '2024-10-10 13:19:16', NULL, NULL),
(1730, 1, 146, '2024-10-10 13:19:28', NULL, NULL),
(1731, 1, 146, '2024-10-10 13:19:29', NULL, NULL),
(1732, 1, 146, '2024-10-10 13:19:30', NULL, NULL),
(1733, 1, 146, '2024-10-10 13:19:40', NULL, NULL),
(1734, 1, 146, '2024-10-10 13:19:53', NULL, NULL),
(1735, 1, 146, '2024-10-10 13:19:54', NULL, NULL),
(1736, 1, 146, '2024-10-10 13:20:00', NULL, NULL),
(1737, 1, 146, '2024-10-10 13:20:18', NULL, NULL),
(1738, 1, 146, '2024-10-10 13:20:19', NULL, NULL),
(1739, 1, 146, '2024-10-10 13:20:20', NULL, NULL),
(1740, 1, 146, '2024-10-10 13:20:25', NULL, NULL),
(1741, 1, 146, '2024-10-10 13:20:26', NULL, NULL),
(1742, 1, 146, '2024-10-10 13:20:26', NULL, NULL),
(1743, 1, 146, '2024-10-10 13:20:35', NULL, NULL),
(1744, 1, 146, '2024-10-10 13:20:36', NULL, NULL),
(1745, 1, 146, '2024-10-10 13:20:50', NULL, NULL),
(1746, 1, 121, '2024-10-10 13:21:11', NULL, NULL),
(1747, 1, 123, '2024-10-10 13:21:13', NULL, NULL),
(1748, 1, 147, '2024-10-10 13:21:44', NULL, NULL),
(1749, 1, 121, '2024-10-10 13:43:00', NULL, NULL),
(1750, 1, 121, '2024-10-10 13:43:19', NULL, NULL),
(1751, 1, 121, '2024-10-10 13:43:40', NULL, NULL),
(1752, 1, 133, '2024-10-10 14:02:15', NULL, NULL),
(1753, 1, 148, '2024-10-10 14:02:31', NULL, NULL),
(1754, 1, 99, '2024-10-10 14:04:17', NULL, NULL),
(1755, 1, 133, '2024-10-10 14:04:22', NULL, NULL),
(1756, 1, 149, '2024-10-10 14:04:32', NULL, NULL),
(1757, NULL, 150, '2024-10-10 16:11:20', NULL, NULL),
(1758, NULL, 150, '2024-10-10 16:13:50', NULL, NULL),
(1759, NULL, 151, '2024-10-10 16:13:52', NULL, NULL),
(1760, NULL, 152, '2024-10-10 16:15:04', NULL, NULL),
(1761, NULL, 152, '2024-10-10 16:15:06', NULL, NULL),
(1762, NULL, 150, '2024-10-10 16:15:42', NULL, NULL),
(1763, NULL, 153, '2024-10-10 16:15:45', NULL, NULL),
(1764, NULL, 151, '2024-10-10 16:15:46', NULL, NULL),
(1765, NULL, 153, '2024-10-10 16:20:07', NULL, NULL),
(1766, NULL, 153, '2024-10-10 16:20:08', NULL, NULL),
(1767, NULL, 154, '2024-10-10 16:20:10', NULL, NULL),
(1768, NULL, 154, '2024-10-10 16:21:13', NULL, NULL),
(1769, NULL, 154, '2024-10-10 16:21:16', NULL, NULL),
(1770, NULL, 151, '2024-10-10 16:21:20', NULL, NULL),
(1771, NULL, 150, '2024-10-10 16:41:45', NULL, NULL),
(1772, NULL, 150, '2024-10-10 16:41:55', NULL, NULL),
(1773, NULL, 150, '2024-10-10 16:41:58', NULL, NULL),
(1774, NULL, 150, '2024-10-10 16:41:58', NULL, NULL),
(1775, NULL, 155, '2024-10-10 16:42:04', NULL, NULL),
(1776, NULL, 155, '2024-10-10 16:42:04', NULL, NULL),
(1777, NULL, 150, '2024-10-10 16:44:56', NULL, NULL),
(1778, NULL, 151, '2024-10-10 16:44:57', NULL, NULL),
(1779, NULL, 150, '2024-10-10 16:45:40', NULL, NULL),
(1780, NULL, 156, '2024-10-10 16:47:50', NULL, NULL),
(1781, NULL, 155, '2024-10-10 16:50:13', NULL, NULL),
(1782, NULL, 150, '2024-10-13 19:43:08', NULL, NULL),
(1783, NULL, 151, '2024-10-13 19:43:10', NULL, NULL),
(1784, NULL, 150, '2024-10-17 20:03:05', NULL, NULL),
(1785, NULL, 150, '2024-10-17 20:03:13', NULL, NULL),
(1786, NULL, 150, '2024-10-17 20:03:42', NULL, NULL),
(1787, NULL, 151, '2024-10-17 20:03:54', NULL, NULL),
(1788, NULL, 157, '2024-10-17 20:04:26', NULL, NULL),
(1789, NULL, 155, '2024-10-17 20:05:06', NULL, NULL),
(1790, 3200010, 156, '2024-10-17 20:05:23', NULL, NULL),
(1791, 3200010, 154, '2024-10-17 20:05:39', NULL, NULL),
(1792, 3200010, 153, '2024-10-17 20:05:46', NULL, NULL),
(1793, NULL, 158, '2026-04-10 13:06:00', NULL, NULL),
(1794, NULL, 159, '2026-04-10 13:06:29', NULL, NULL),
(1795, NULL, 158, '2026-04-10 13:06:54', NULL, NULL),
(1796, NULL, 158, '2026-04-10 13:07:16', NULL, NULL),
(1797, NULL, 159, '2026-04-10 13:07:19', NULL, NULL),
(1798, 1, 160, '2026-04-10 13:07:24', NULL, NULL),
(1799, NULL, 159, '2026-04-10 13:58:40', NULL, NULL),
(1800, 1, 160, '2026-04-10 14:35:05', NULL, NULL),
(1801, NULL, 161, '2026-04-10 17:15:40', NULL, NULL),
(1802, NULL, 162, '2026-04-10 17:15:45', NULL, NULL),
(1803, NULL, 159, '2026-04-10 17:15:49', NULL, NULL),
(1804, 1, 160, '2026-04-10 17:15:54', NULL, NULL),
(1805, 1, 163, '2026-04-10 17:15:59', NULL, NULL),
(1806, 1, 164, '2026-04-10 17:16:44', NULL, NULL),
(1807, 1, 165, '2026-04-10 17:24:37', NULL, NULL),
(1808, 1, 166, '2026-04-10 17:24:50', NULL, NULL),
(1809, 1, 167, '2026-04-10 17:24:54', NULL, NULL),
(1810, NULL, 161, '2026-04-10 19:29:53', NULL, NULL),
(1811, NULL, 162, '2026-04-10 19:30:05', NULL, NULL),
(1812, NULL, 162, '2026-04-11 08:15:02', NULL, NULL),
(1813, NULL, 162, '2026-04-11 08:15:03', NULL, NULL),
(1814, NULL, 162, '2026-04-11 08:15:12', NULL, NULL),
(1815, NULL, 159, '2026-04-11 08:15:13', NULL, NULL),
(1816, 1, 160, '2026-04-11 08:15:18', NULL, NULL),
(1817, 1, 160, '2026-04-11 08:19:10', NULL, NULL),
(1818, 1, 160, '2026-04-12 20:11:12', NULL, NULL),
(1819, 1, 163, '2026-04-12 20:11:15', NULL, NULL),
(1820, 1, 165, '2026-04-12 20:11:17', NULL, NULL),
(1821, 1, 167, '2026-04-12 20:11:23', NULL, NULL),
(1822, 1, 166, '2026-04-12 20:11:26', NULL, NULL),
(1823, 1, 168, '2026-04-12 20:11:28', NULL, NULL),
(1824, 1, 169, '2026-04-12 20:11:29', NULL, NULL),
(1825, 1, 170, '2026-04-12 20:11:32', NULL, NULL),
(1826, 1, 171, '2026-04-12 20:11:47', NULL, NULL),
(1827, 1, 166, '2026-04-12 20:11:56', NULL, NULL),
(1828, 1, 166, '2026-04-12 20:11:59', NULL, NULL),
(1829, 1, 169, '2026-04-12 20:12:00', NULL, NULL),
(1830, 1, 160, '2026-04-12 20:12:29', NULL, NULL),
(1831, NULL, 172, '2026-04-12 20:15:12', NULL, NULL),
(1832, NULL, 158, '2026-04-12 20:15:38', NULL, NULL),
(1833, NULL, 159, '2026-04-12 20:15:48', NULL, NULL),
(1834, NULL, 173, '2026-04-12 20:16:16', NULL, NULL),
(1835, NULL, 172, '2026-04-12 20:16:28', NULL, NULL),
(1836, NULL, 173, '2026-04-12 20:16:41', NULL, NULL),
(1837, NULL, 173, '2026-04-12 20:16:52', NULL, NULL),
(1838, NULL, 158, '2026-04-12 20:17:03', NULL, NULL),
(1839, NULL, 174, '2026-04-12 20:17:28', NULL, NULL),
(1840, NULL, 162, '2026-04-12 20:17:31', NULL, NULL),
(1841, NULL, 159, '2026-04-12 20:17:32', NULL, NULL),
(1842, 1, 160, '2026-04-12 20:17:38', NULL, NULL),
(1843, 1, 172, '2026-04-12 20:17:40', NULL, NULL),
(1844, 1, 172, '2026-04-12 20:17:50', NULL, NULL),
(1845, 1, 160, '2026-04-12 20:18:14', NULL, NULL),
(1846, 1, 160, '2026-04-12 20:18:25', NULL, NULL),
(1847, 1, 173, '2026-04-12 20:18:34', NULL, NULL),
(1848, 1, 172, '2026-04-12 20:19:06', NULL, NULL),
(1849, 1, 172, '2026-04-12 20:19:17', NULL, NULL),
(1850, 1, 173, '2026-04-12 20:19:57', NULL, NULL),
(1851, 1, 160, '2026-04-12 20:20:08', NULL, NULL),
(1852, 1, 160, '2026-04-12 20:37:45', NULL, NULL),
(1853, 1, 175, '2026-04-12 20:37:49', NULL, NULL),
(1854, 1, 176, '2026-04-12 20:37:54', NULL, NULL),
(1855, 1, 177, '2026-04-12 20:37:57', NULL, NULL),
(1856, 1, 172, '2026-04-12 22:29:00', NULL, NULL),
(1857, 1, 178, '2026-04-12 22:29:12', NULL, NULL),
(1858, 1, 179, '2026-04-12 22:29:50', NULL, NULL),
(1859, 1, 172, '2026-04-12 22:30:46', NULL, NULL),
(1860, 1, 178, '2026-04-12 22:30:58', NULL, NULL),
(1861, 1, 172, '2026-04-12 22:32:10', NULL, NULL),
(1862, 1, 179, '2026-04-12 22:32:44', NULL, NULL),
(1863, 1, 178, '2026-04-12 22:34:30', NULL, NULL),
(1864, 1, 179, '2026-04-12 22:35:28', NULL, NULL),
(1865, 1, 178, '2026-04-12 22:37:24', NULL, NULL),
(1866, NULL, 158, '2026-04-15 20:11:11', NULL, NULL),
(1867, NULL, 158, '2026-04-15 20:11:54', NULL, NULL),
(1868, NULL, 158, '2026-04-15 20:12:08', NULL, NULL),
(1869, NULL, 159, '2026-04-15 20:12:12', NULL, NULL),
(1870, 1, 160, '2026-04-15 20:13:10', NULL, NULL),
(1871, 1, 180, '2026-04-15 20:13:38', NULL, NULL),
(1872, 1, 180, '2026-04-15 20:14:36', NULL, NULL),
(1873, 1, 180, '2026-04-15 20:15:24', NULL, NULL),
(1874, 1, 180, '2026-04-15 20:16:19', NULL, NULL),
(1875, 1, 181, '2026-04-15 20:16:22', NULL, NULL),
(1876, 1, 182, '2026-04-15 20:16:28', NULL, NULL),
(1877, 1, 183, '2026-04-15 20:16:30', NULL, NULL),
(1878, 1, 184, '2026-04-15 21:05:04', NULL, NULL),
(1879, 1, 169, '2026-04-15 21:05:10', NULL, NULL),
(1880, 1, 184, '2026-04-15 21:05:13', NULL, NULL),
(1881, 1, 184, '2026-04-15 21:06:11', NULL, NULL),
(1882, 1, 184, '2026-04-15 21:06:17', NULL, NULL),
(1883, 1, 185, '2026-04-15 21:06:19', NULL, NULL),
(1884, 1, 186, '2026-04-15 21:06:23', NULL, NULL),
(1885, 1, 187, '2026-04-15 21:06:26', NULL, NULL),
(1886, 1, 187, '2026-04-15 21:22:31', NULL, NULL),
(1887, 1, 186, '2026-04-15 21:22:34', NULL, NULL),
(1888, 1, 188, '2026-04-15 21:22:45', NULL, NULL),
(1889, 1, 188, '2026-04-15 21:22:52', NULL, NULL),
(1890, 1, 188, '2026-04-15 21:25:36', NULL, NULL),
(1891, 1, 189, '2026-04-15 21:25:42', NULL, NULL),
(1892, 1, 189, '2026-04-15 21:26:11', NULL, NULL),
(1893, 1, 189, '2026-04-15 21:26:12', NULL, NULL),
(1894, 1, 189, '2026-04-15 21:26:19', NULL, NULL),
(1895, 1, 189, '2026-04-15 21:26:29', NULL, NULL),
(1896, 1, 189, '2026-04-15 21:26:32', NULL, NULL),
(1897, 1, 189, '2026-04-15 21:26:37', NULL, NULL),
(1898, 1, 189, '2026-04-15 21:26:50', NULL, NULL),
(1899, 1, 189, '2026-04-15 21:26:51', NULL, NULL),
(1900, 1, 190, '2026-04-15 21:26:56', NULL, NULL),
(1901, 1, 190, '2026-04-15 21:27:36', NULL, NULL),
(1902, 1, 190, '2026-04-15 21:28:22', NULL, NULL),
(1903, 1, 189, '2026-04-15 21:28:38', NULL, NULL),
(1904, 1, 189, '2026-04-15 21:28:50', NULL, NULL),
(1905, 1, 186, '2026-04-15 21:28:59', NULL, NULL),
(1906, 1, 186, '2026-04-15 21:31:27', NULL, NULL),
(1907, 1, 186, '2026-04-15 21:31:30', NULL, NULL),
(1908, 1, 186, '2026-04-15 21:32:52', NULL, NULL),
(1909, 1, 186, '2026-04-15 21:33:06', NULL, NULL),
(1910, 1, 189, '2026-04-15 21:33:22', NULL, NULL),
(1911, 1, 191, '2026-04-15 21:39:08', NULL, NULL),
(1912, 1, 160, '2026-04-15 21:39:14', NULL, NULL),
(1913, 1, 160, '2026-04-15 21:40:12', NULL, NULL),
(1914, 1, 160, '2026-04-15 21:40:13', NULL, NULL),
(1915, 1, 160, '2026-04-15 21:40:37', NULL, NULL),
(1916, 1, 184, '2026-04-15 21:40:49', NULL, NULL),
(1917, 1, 184, '2026-04-15 21:41:11', NULL, NULL),
(1918, 1, 163, '2026-04-15 21:41:19', NULL, NULL),
(1919, 1, 184, '2026-04-15 21:41:21', NULL, NULL),
(1920, NULL, 162, '2026-04-15 21:49:51', NULL, NULL),
(1921, NULL, 159, '2026-04-15 21:50:18', NULL, NULL),
(1922, NULL, 159, '2026-04-15 21:50:18', NULL, NULL),
(1923, 1, 160, '2026-04-15 21:50:26', NULL, NULL),
(1924, 1, 192, '2026-04-15 21:50:35', NULL, NULL),
(1925, 1, 184, '2026-04-15 21:50:44', NULL, NULL),
(1926, 1, 189, '2026-04-15 21:50:50', NULL, NULL),
(1927, 1, 185, '2026-04-15 21:50:56', NULL, NULL),
(1928, 1, 188, '2026-04-15 21:51:02', NULL, NULL),
(1929, 1, 187, '2026-04-15 21:51:10', NULL, NULL),
(1930, 1, 187, '2026-04-15 21:51:17', NULL, NULL),
(1931, 1, 186, '2026-04-15 21:51:57', NULL, NULL),
(1932, 1, 187, '2026-04-15 21:52:05', NULL, NULL),
(1933, 1, 186, '2026-04-15 21:53:03', NULL, NULL),
(1934, 1, 184, '2026-04-15 21:53:18', NULL, NULL),
(1935, NULL, 183, '2026-04-16 08:47:47', NULL, NULL),
(1936, NULL, 158, '2026-04-16 16:46:05', NULL, NULL),
(1937, NULL, 159, '2026-04-16 16:46:18', NULL, NULL),
(1938, 1, 160, '2026-04-16 16:46:33', NULL, NULL),
(1939, 1, 163, '2026-04-16 16:47:33', NULL, NULL),
(1940, 1, 193, '2026-04-16 16:47:49', NULL, NULL),
(1941, NULL, 158, '2026-04-18 09:30:57', NULL, NULL),
(1942, NULL, 158, '2026-04-18 09:31:02', NULL, NULL),
(1943, NULL, 159, '2026-04-18 09:31:15', NULL, NULL),
(1944, 1, 160, '2026-04-18 09:31:20', NULL, NULL),
(1945, 1, 163, '2026-04-18 09:33:02', NULL, NULL),
(1946, 1, 193, '2026-04-18 09:33:04', NULL, NULL),
(1947, 1, 163, '2026-04-18 09:34:47', NULL, NULL),
(1948, 1, 194, '2026-04-18 09:34:52', NULL, NULL),
(1949, 1, 194, '2026-04-18 09:38:01', NULL, NULL),
(1950, 1, 195, '2026-04-18 09:38:02', NULL, NULL),
(1951, 1, 194, '2026-04-18 09:38:44', NULL, NULL),
(1952, 1, 195, '2026-04-18 09:38:45', NULL, NULL),
(1953, 1, 196, '2026-04-18 09:38:45', NULL, NULL),
(1954, 1, 194, '2026-04-18 09:39:06', NULL, NULL),
(1955, 1, 195, '2026-04-18 09:39:07', NULL, NULL),
(1956, 1, 196, '2026-04-18 09:39:07', NULL, NULL),
(1957, 1, 197, '2026-04-18 09:39:07', NULL, NULL),
(1958, 1, 194, '2026-04-18 09:39:23', NULL, NULL),
(1959, 1, 198, '2026-04-18 09:39:24', NULL, NULL),
(1960, 1, 196, '2026-04-18 09:39:24', NULL, NULL),
(1961, 1, 197, '2026-04-18 09:39:24', NULL, NULL),
(1962, 1, 160, '2026-04-18 09:39:30', NULL, NULL),
(1963, 1, 163, '2026-04-18 09:39:34', NULL, NULL),
(1964, 1, 163, '2026-04-18 09:39:44', NULL, NULL),
(1965, 1, 198, '2026-04-18 09:39:45', NULL, NULL),
(1966, 1, 196, '2026-04-18 09:39:45', NULL, NULL),
(1967, 1, 197, '2026-04-18 09:39:45', NULL, NULL),
(1968, 1, 163, '2026-04-18 09:40:39', NULL, NULL),
(1969, 1, 196, '2026-04-18 09:40:40', NULL, NULL),
(1970, 1, 197, '2026-04-18 09:40:40', NULL, NULL),
(1971, 1, 198, '2026-04-18 09:40:41', NULL, NULL),
(1972, 1, 196, '2026-04-18 09:40:48', NULL, NULL),
(1973, 1, 163, '2026-04-18 09:40:54', NULL, NULL),
(1974, 1, 197, '2026-04-18 09:40:54', NULL, NULL),
(1975, 1, 196, '2026-04-18 09:40:54', NULL, NULL),
(1976, 1, 198, '2026-04-18 09:40:55', NULL, NULL),
(1977, 1, 196, '2026-04-18 09:40:56', NULL, NULL),
(1978, 1, 163, '2026-04-18 09:41:05', NULL, NULL),
(1979, 1, 197, '2026-04-18 09:41:06', NULL, NULL),
(1980, 1, 196, '2026-04-18 09:41:06', NULL, NULL),
(1981, 1, 198, '2026-04-18 09:41:06', NULL, NULL),
(1982, 1, 194, '2026-04-18 09:41:13', NULL, NULL),
(1983, 1, 196, '2026-04-18 09:41:14', NULL, NULL),
(1984, 1, 197, '2026-04-18 09:41:14', NULL, NULL),
(1985, 1, 198, '2026-04-18 09:41:14', NULL, NULL),
(1986, 1, 194, '2026-04-18 09:42:49', NULL, NULL),
(1987, 1, 196, '2026-04-18 09:42:50', NULL, NULL),
(1988, 1, 197, '2026-04-18 09:42:50', NULL, NULL),
(1989, 1, 198, '2026-04-18 09:42:50', NULL, NULL),
(1990, 1, 196, '2026-04-18 09:42:53', NULL, NULL),
(1991, 1, 194, '2026-04-18 09:42:58', NULL, NULL),
(1992, 1, 196, '2026-04-18 09:42:59', NULL, NULL),
(1993, 1, 197, '2026-04-18 09:42:59', NULL, NULL),
(1994, 1, 198, '2026-04-18 09:42:59', NULL, NULL),
(1995, 1, 194, '2026-04-18 09:43:35', NULL, NULL),
(1996, 1, 196, '2026-04-18 09:43:36', NULL, NULL),
(1997, 1, 197, '2026-04-18 09:43:36', NULL, NULL),
(1998, 1, 198, '2026-04-18 09:43:36', NULL, NULL),
(1999, 1, 196, '2026-04-18 09:43:39', NULL, NULL),
(2000, 1, 194, '2026-04-18 09:43:57', NULL, NULL),
(2001, 1, 199, '2026-04-18 09:43:58', NULL, NULL),
(2002, 1, 197, '2026-04-18 09:43:58', NULL, NULL),
(2003, 1, 198, '2026-04-18 09:43:58', NULL, NULL),
(2004, 1, 200, '2026-04-18 09:44:05', NULL, NULL),
(2005, 1, 194, '2026-04-18 09:44:07', NULL, NULL),
(2006, 1, 199, '2026-04-18 09:44:08', NULL, NULL),
(2007, 1, 197, '2026-04-18 09:44:08', NULL, NULL),
(2008, 1, 198, '2026-04-18 09:44:08', NULL, NULL),
(2009, 1, 200, '2026-04-18 09:44:40', NULL, NULL),
(2010, 1, 194, '2026-04-18 09:49:23', NULL, NULL),
(2011, 1, 199, '2026-04-18 09:49:24', NULL, NULL),
(2012, 1, 197, '2026-04-18 09:49:24', NULL, NULL),
(2013, 1, 198, '2026-04-18 09:49:24', NULL, NULL),
(2014, 1, 200, '2026-04-18 09:49:29', NULL, NULL),
(2015, 1, 194, '2026-04-18 09:49:40', NULL, NULL),
(2016, 1, 199, '2026-04-18 09:49:41', NULL, NULL),
(2017, 1, 197, '2026-04-18 09:49:41', NULL, NULL),
(2018, 1, 198, '2026-04-18 09:49:41', NULL, NULL),
(2019, 1, 194, '2026-04-18 09:49:56', NULL, NULL),
(2020, 1, 199, '2026-04-18 09:49:57', NULL, NULL),
(2021, 1, 198, '2026-04-18 09:49:57', NULL, NULL),
(2022, 1, 197, '2026-04-18 09:49:57', NULL, NULL),
(2023, 1, 200, '2026-04-18 09:49:58', NULL, NULL),
(2024, 1, 194, '2026-04-18 09:50:05', NULL, NULL),
(2025, 1, 197, '2026-04-18 09:50:06', NULL, NULL),
(2026, 1, 199, '2026-04-18 09:50:06', NULL, NULL),
(2027, 1, 198, '2026-04-18 09:50:06', NULL, NULL),
(2028, 1, 200, '2026-04-18 09:50:09', NULL, NULL),
(2029, 1, 194, '2026-04-18 09:50:19', NULL, NULL),
(2030, 1, 199, '2026-04-18 09:50:20', NULL, NULL),
(2031, 1, 197, '2026-04-18 09:50:20', NULL, NULL),
(2032, 1, 198, '2026-04-18 09:50:20', NULL, NULL),
(2033, 1, 194, '2026-04-18 09:50:25', NULL, NULL),
(2034, 1, 199, '2026-04-18 09:50:26', NULL, NULL),
(2035, 1, 197, '2026-04-18 09:50:26', NULL, NULL),
(2036, 1, 198, '2026-04-18 09:50:26', NULL, NULL),
(2037, 1, 194, '2026-04-18 09:50:43', NULL, NULL),
(2038, 1, 199, '2026-04-18 09:50:44', NULL, NULL),
(2039, 1, 198, '2026-04-18 09:50:44', NULL, NULL),
(2040, 1, 197, '2026-04-18 09:50:44', NULL, NULL),
(2041, 1, 194, '2026-04-18 09:51:18', NULL, NULL),
(2042, 1, 199, '2026-04-18 09:51:19', NULL, NULL),
(2043, 1, 197, '2026-04-18 09:51:19', NULL, NULL),
(2044, 1, 198, '2026-04-18 09:51:19', NULL, NULL),
(2045, 1, 194, '2026-04-18 09:51:21', NULL, NULL),
(2046, 1, 197, '2026-04-18 09:51:21', NULL, NULL),
(2047, 1, 198, '2026-04-18 09:51:21', NULL, NULL),
(2048, 1, 199, '2026-04-18 09:51:22', NULL, NULL),
(2049, 1, 194, '2026-04-18 09:51:40', NULL, NULL),
(2050, 1, 198, '2026-04-18 09:51:41', NULL, NULL),
(2051, 1, 197, '2026-04-18 09:51:41', NULL, NULL),
(2052, 1, 199, '2026-04-18 09:51:41', NULL, NULL),
(2053, 1, 194, '2026-04-18 09:53:10', NULL, NULL),
(2054, 1, 194, '2026-04-18 09:53:11', NULL, NULL),
(2055, 1, 194, '2026-04-18 09:53:13', NULL, NULL),
(2056, 1, 200, '2026-04-18 09:53:14', NULL, NULL),
(2057, 1, 200, '2026-04-18 09:54:22', NULL, NULL),
(2058, 1, 194, '2026-04-18 09:54:23', NULL, NULL),
(2059, 1, 194, '2026-04-18 09:54:33', NULL, NULL),
(2060, 1, 160, '2026-04-18 09:54:37', NULL, NULL),
(2061, 1, 192, '2026-04-18 09:54:48', NULL, NULL),
(2062, 1, 163, '2026-04-18 09:54:52', NULL, NULL),
(2063, 1, 193, '2026-04-18 09:54:54', NULL, NULL),
(2064, 1, 193, '2026-04-18 09:57:09', NULL, NULL),
(2065, 1, 201, '2026-04-18 09:58:07', NULL, NULL),
(2066, 1, 187, '2026-04-18 10:11:25', NULL, NULL),
(2067, NULL, 161, '2026-04-18 12:10:27', NULL, NULL);
INSERT INTO `ot_clicks` (`id`, `user_id`, `page_id`, `created_at`, `deleted_at`, `updated_by`) VALUES
(2068, NULL, 162, '2026-04-18 12:10:33', NULL, NULL),
(2069, NULL, 173, '2026-04-18 12:10:39', NULL, NULL),
(2070, NULL, 161, '2026-04-18 12:10:59', NULL, NULL),
(2071, NULL, 173, '2026-04-18 12:11:12', NULL, NULL),
(2072, NULL, 173, '2026-04-18 12:11:28', NULL, NULL),
(2073, NULL, 162, '2026-04-18 12:11:35', NULL, NULL),
(2074, NULL, 202, '2026-04-18 12:11:44', NULL, NULL),
(2075, NULL, 203, '2026-04-18 12:11:53', NULL, NULL),
(2076, NULL, 173, '2026-04-18 12:12:16', NULL, NULL),
(2077, NULL, 204, '2026-04-18 12:12:23', NULL, NULL),
(2078, NULL, 205, '2026-04-18 12:13:16', NULL, NULL),
(2079, NULL, 173, '2026-04-18 12:18:24', NULL, NULL),
(2080, NULL, 173, '2026-04-18 12:18:53', NULL, NULL),
(2081, NULL, 173, '2026-04-18 12:21:51', NULL, NULL),
(2082, NULL, 173, '2026-04-18 12:22:14', NULL, NULL),
(2083, NULL, 158, '2026-04-18 12:22:33', NULL, NULL),
(2084, NULL, 159, '2026-04-18 12:22:35', NULL, NULL),
(2085, 1, 160, '2026-04-18 12:22:38', NULL, NULL),
(2086, NULL, 161, '2026-04-18 15:41:31', NULL, NULL),
(2087, NULL, 161, '2026-04-18 15:41:40', NULL, NULL),
(2088, NULL, 159, '2026-04-19 07:33:42', NULL, NULL),
(2089, 1, 160, '2026-04-19 07:33:48', NULL, NULL),
(2090, 1, 160, '2026-04-19 07:34:07', NULL, NULL),
(2091, 1, 160, '2026-04-19 07:34:08', NULL, NULL),
(2092, 1, 160, '2026-04-19 07:34:08', NULL, NULL),
(2093, 1, 160, '2026-04-19 07:34:08', NULL, NULL),
(2094, 1, 160, '2026-04-19 07:34:09', NULL, NULL),
(2095, NULL, 158, '2026-04-19 14:32:24', NULL, NULL),
(2096, NULL, 159, '2026-04-19 14:32:56', NULL, NULL),
(2097, 1, 160, '2026-04-19 14:33:02', NULL, NULL),
(2098, 1, 184, '2026-04-19 14:33:07', NULL, NULL),
(2099, 1, 184, '2026-04-19 14:45:23', NULL, NULL),
(2100, 1, 184, '2026-04-19 14:45:43', NULL, NULL),
(2101, 1, 184, '2026-04-19 15:01:01', NULL, NULL),
(2102, 1, 184, '2026-04-19 15:04:26', NULL, NULL),
(2103, 1, 184, '2026-04-19 15:04:50', NULL, NULL),
(2104, 1, 184, '2026-04-19 15:07:03', NULL, NULL),
(2105, 1, 206, '2026-04-19 15:11:08', NULL, NULL),
(2106, 1, 184, '2026-04-19 15:11:44', NULL, NULL),
(2107, NULL, 161, '2026-04-19 20:16:02', NULL, NULL),
(2108, NULL, 161, '2026-04-19 20:24:32', NULL, NULL),
(2109, NULL, 162, '2026-04-19 20:24:34', NULL, NULL),
(2110, NULL, 159, '2026-04-19 20:24:35', NULL, NULL),
(2111, 1, 160, '2026-04-19 20:24:41', NULL, NULL),
(2112, 1, 186, '2026-04-19 20:24:44', NULL, NULL),
(2113, 1, 186, '2026-04-19 20:25:08', NULL, NULL),
(2114, 1, 188, '2026-04-19 20:25:18', NULL, NULL),
(2115, 1, 188, '2026-04-19 20:25:27', NULL, NULL),
(2116, 1, 187, '2026-04-19 20:25:32', NULL, NULL),
(2117, 1, 187, '2026-04-19 20:28:16', NULL, NULL),
(2118, 1, 160, '2026-04-19 20:58:13', NULL, NULL),
(2119, 1, 186, '2026-04-19 20:58:17', NULL, NULL),
(2120, 1, 188, '2026-04-19 20:58:20', NULL, NULL),
(2121, 1, 187, '2026-04-19 20:58:27', NULL, NULL),
(2122, 1, 187, '2026-04-19 20:58:41', NULL, NULL),
(2123, 1, 187, '2026-04-19 21:02:21', NULL, NULL),
(2124, 1, 187, '2026-04-19 21:02:28', NULL, NULL),
(2125, 1, 187, '2026-04-19 21:02:52', NULL, NULL),
(2126, 1, 187, '2026-04-19 21:02:59', NULL, NULL),
(2127, 1, 186, '2026-04-19 21:03:18', NULL, NULL),
(2128, NULL, 161, '2026-04-20 07:52:06', NULL, NULL),
(2129, NULL, 161, '2026-04-20 07:52:09', NULL, NULL),
(2130, NULL, 162, '2026-04-20 07:52:11', NULL, NULL),
(2131, NULL, 162, '2026-04-20 19:23:00', NULL, NULL),
(2132, NULL, 159, '2026-04-20 19:23:03', NULL, NULL),
(2133, 1, 160, '2026-04-20 19:23:09', NULL, NULL),
(2134, 1, 207, '2026-04-20 19:23:12', NULL, NULL),
(2135, 1, 188, '2026-04-20 19:23:25', NULL, NULL),
(2136, NULL, 161, '2026-04-20 22:54:43', NULL, NULL),
(2137, NULL, 162, '2026-04-20 22:54:45', NULL, NULL),
(2138, NULL, 159, '2026-04-20 22:54:47', NULL, NULL),
(2139, 1, 160, '2026-04-20 22:54:52', NULL, NULL),
(2140, 1, 187, '2026-04-20 22:54:55', NULL, NULL),
(2141, 1, 186, '2026-04-20 22:55:21', NULL, NULL),
(2142, 1, 208, '2026-04-20 22:56:42', NULL, NULL),
(2143, 1, 186, '2026-04-20 22:59:31', NULL, NULL),
(2144, 1, 187, '2026-04-20 22:59:37', NULL, NULL),
(2145, 1, 187, '2026-04-20 22:59:47', NULL, NULL),
(2146, 1, 186, '2026-04-20 22:59:51', NULL, NULL),
(2147, 1, 201, '2026-04-20 23:00:09', NULL, NULL),
(2148, 1, 201, '2026-04-20 23:00:10', NULL, NULL),
(2149, 1, 186, '2026-04-20 23:00:12', NULL, NULL),
(2150, 1, 186, '2026-04-20 23:01:40', NULL, NULL),
(2151, 1, 186, '2026-04-20 23:01:45', NULL, NULL),
(2152, 1, 186, '2026-04-20 23:12:12', NULL, NULL),
(2153, 1, 209, '2026-04-20 23:12:25', NULL, NULL),
(2154, 1, 160, '2026-04-20 23:12:33', NULL, NULL),
(2155, 1, 186, '2026-04-20 23:12:36', NULL, NULL),
(2156, 1, 187, '2026-04-20 23:12:39', NULL, NULL),
(2157, 1, 186, '2026-04-20 23:13:05', NULL, NULL),
(2158, 1, 186, '2026-04-20 23:15:51', NULL, NULL),
(2159, 1, 210, '2026-04-20 23:15:56', NULL, NULL),
(2160, 1, 192, '2026-04-20 23:16:53', NULL, NULL),
(2161, 1, 192, '2026-04-20 23:17:01', NULL, NULL),
(2162, 1, 210, '2026-04-20 23:17:08', NULL, NULL),
(2163, 1, 160, '2026-04-20 23:18:32', NULL, NULL),
(2164, 1, 186, '2026-04-20 23:18:36', NULL, NULL),
(2165, 1, 211, '2026-04-20 23:18:42', NULL, NULL),
(2166, 1, 210, '2026-04-20 23:19:00', NULL, NULL),
(2167, 1, 210, '2026-04-20 23:25:12', NULL, NULL),
(2168, 1, 160, '2026-04-20 23:25:13', NULL, NULL),
(2169, 1, 186, '2026-04-20 23:25:17', NULL, NULL),
(2170, 1, 210, '2026-04-20 23:25:24', NULL, NULL),
(2171, 1, 210, '2026-04-20 23:25:33', NULL, NULL),
(2172, 1, 186, '2026-04-20 23:27:23', NULL, NULL),
(2173, NULL, 161, '2026-04-21 07:54:15', NULL, NULL),
(2174, NULL, 161, '2026-04-21 07:54:20', NULL, NULL),
(2175, NULL, 161, '2026-04-21 07:54:32', NULL, NULL),
(2176, NULL, 162, '2026-04-21 07:54:35', NULL, NULL),
(2177, NULL, 159, '2026-04-21 07:54:36', NULL, NULL),
(2178, 1, 160, '2026-04-21 07:54:41', NULL, NULL),
(2179, 1, 184, '2026-04-21 07:55:31', NULL, NULL),
(2180, 1, 163, '2026-04-21 07:55:35', NULL, NULL),
(2181, 1, 193, '2026-04-21 07:55:37', NULL, NULL),
(2182, 1, 193, '2026-04-21 07:56:51', NULL, NULL),
(2183, 1, 212, '2026-04-21 07:56:53', NULL, NULL),
(2184, 1, 184, '2026-04-21 07:56:54', NULL, NULL),
(2185, 1, 184, '2026-04-21 07:57:03', NULL, NULL),
(2186, 1, 163, '2026-04-21 07:57:07', NULL, NULL),
(2187, 1, 193, '2026-04-21 07:57:09', NULL, NULL),
(2188, 1, 212, '2026-04-21 07:57:11', NULL, NULL),
(2189, 1, 193, '2026-04-21 07:57:24', NULL, NULL),
(2190, 1, 212, '2026-04-21 07:57:27', NULL, NULL),
(2191, 1, 184, '2026-04-21 07:57:27', NULL, NULL),
(2192, 1, 184, '2026-04-21 07:58:06', NULL, NULL),
(2193, 1, 189, '2026-04-21 07:58:10', NULL, NULL),
(2194, 1, 163, '2026-04-21 07:58:16', NULL, NULL),
(2195, 1, 193, '2026-04-21 07:58:17', NULL, NULL),
(2196, 1, 193, '2026-04-21 08:00:13', NULL, NULL),
(2197, 1, 213, '2026-04-21 08:00:15', NULL, NULL),
(2198, 1, 189, '2026-04-21 08:00:33', NULL, NULL),
(2199, 1, 185, '2026-04-21 08:00:36', NULL, NULL),
(2200, 1, 163, '2026-04-21 08:00:41', NULL, NULL),
(2201, 1, 193, '2026-04-21 08:00:42', NULL, NULL),
(2202, 1, 193, '2026-04-21 08:01:12', NULL, NULL),
(2203, 1, 214, '2026-04-21 08:01:15', NULL, NULL),
(2204, 1, 193, '2026-04-21 08:01:46', NULL, NULL),
(2205, 1, 193, '2026-04-21 08:02:02', NULL, NULL),
(2206, 1, 215, '2026-04-21 08:02:04', NULL, NULL),
(2207, 1, 193, '2026-04-21 08:04:44', NULL, NULL),
(2208, 1, 193, '2026-04-21 08:05:02', NULL, NULL),
(2209, 1, 216, '2026-04-21 08:05:05', NULL, NULL),
(2210, 1, 193, '2026-04-21 08:05:52', NULL, NULL),
(2211, 1, 217, '2026-04-21 08:05:55', NULL, NULL),
(2212, 1, 187, '2026-04-21 08:06:11', NULL, NULL),
(2213, 1, 186, '2026-04-21 08:06:13', NULL, NULL),
(2214, NULL, 162, '2026-04-21 08:08:06', NULL, NULL),
(2215, NULL, 159, '2026-04-21 08:08:44', NULL, NULL),
(2216, 1, 160, '2026-04-21 08:08:49', NULL, NULL),
(2217, 1, 184, '2026-04-21 08:08:54', NULL, NULL),
(2218, 1, 206, '2026-04-21 08:08:59', NULL, NULL),
(2219, 1, 218, '2026-04-21 08:09:12', NULL, NULL),
(2220, 1, 189, '2026-04-21 08:09:24', NULL, NULL),
(2221, 1, 185, '2026-04-21 08:09:28', NULL, NULL),
(2222, 1, 188, '2026-04-21 08:09:32', NULL, NULL),
(2223, 1, 187, '2026-04-21 08:09:38', NULL, NULL),
(2224, 1, 187, '2026-04-21 08:09:48', NULL, NULL),
(2225, 1, 186, '2026-04-21 08:09:52', NULL, NULL),
(2226, 1, 186, '2026-04-21 08:10:07', NULL, NULL),
(2227, 1, 187, '2026-04-21 08:11:11', NULL, NULL),
(2228, 1, 186, '2026-04-21 08:11:32', NULL, NULL),
(2229, NULL, 158, '2026-04-21 08:25:31', NULL, NULL),
(2230, NULL, 219, '2026-04-21 08:27:00', NULL, NULL),
(2231, NULL, 219, '2026-04-21 08:27:24', NULL, NULL),
(2232, NULL, 220, '2026-04-21 08:27:25', NULL, NULL),
(2233, NULL, 219, '2026-04-21 08:27:40', NULL, NULL),
(2234, NULL, 221, '2026-04-21 08:27:46', NULL, NULL),
(2235, NULL, 219, '2026-04-21 08:29:26', NULL, NULL),
(2236, NULL, 219, '2026-04-21 08:29:54', NULL, NULL),
(2237, NULL, 219, '2026-04-21 08:30:37', NULL, NULL),
(2238, NULL, 219, '2026-04-21 08:31:09', NULL, NULL),
(2239, NULL, 220, '2026-04-21 08:31:10', NULL, NULL),
(2240, NULL, 222, '2026-04-21 08:31:42', NULL, NULL),
(2241, NULL, 223, '2026-04-21 08:31:45', NULL, NULL),
(2242, NULL, 224, '2026-04-21 08:31:53', NULL, NULL),
(2243, NULL, 224, '2026-04-21 08:32:08', NULL, NULL),
(2244, 1, 225, '2026-04-21 08:32:19', NULL, NULL),
(2245, 1, 225, '2026-04-21 08:32:21', NULL, NULL),
(2246, 1, 226, '2026-04-21 08:32:27', NULL, NULL),
(2247, 1, 227, '2026-04-21 08:32:36', NULL, NULL),
(2248, 1, 228, '2026-04-21 08:32:51', NULL, NULL),
(2249, 1, 229, '2026-04-21 08:32:53', NULL, NULL),
(2250, 1, 226, '2026-04-21 08:32:57', NULL, NULL),
(2251, 1, 226, '2026-04-21 08:33:04', NULL, NULL),
(2252, NULL, 224, '2026-04-21 08:33:18', NULL, NULL),
(2253, 1, 225, '2026-04-21 08:33:57', NULL, NULL),
(2254, 1, 228, '2026-04-21 08:34:06', NULL, NULL),
(2255, 1, 226, '2026-04-21 08:34:10', NULL, NULL),
(2256, 1, 228, '2026-04-21 08:36:17', NULL, NULL),
(2257, 1, 228, '2026-04-21 08:46:23', NULL, NULL),
(2258, 1, 228, '2026-04-21 08:46:30', NULL, NULL),
(2259, 1, 230, '2026-04-21 08:46:38', NULL, NULL),
(2260, 1, 230, '2026-04-21 08:55:59', NULL, NULL),
(2261, 1, 230, '2026-04-21 08:56:01', NULL, NULL),
(2262, 1, 230, '2026-04-21 08:56:02', NULL, NULL),
(2263, 1, 230, '2026-04-21 09:04:25', NULL, NULL),
(2264, 1, 230, '2026-04-21 09:05:13', NULL, NULL),
(2265, 1, 228, '2026-04-21 09:07:52', NULL, NULL),
(2266, 1, 231, '2026-04-21 09:08:00', NULL, NULL),
(2267, 1, 230, '2026-04-21 09:08:03', NULL, NULL),
(2268, 1, 228, '2026-04-21 09:08:29', NULL, NULL),
(2269, 1, 226, '2026-04-21 09:08:32', NULL, NULL),
(2270, 1, 226, '2026-04-21 09:09:20', NULL, NULL),
(2271, 1, 227, '2026-04-21 09:09:51', NULL, NULL),
(2272, 1, 225, '2026-04-21 09:10:28', NULL, NULL),
(2273, 1, 225, '2026-04-21 09:13:09', NULL, NULL),
(2274, 1, 225, '2026-04-21 09:13:54', NULL, NULL),
(2275, 1, 230, '2026-04-21 09:14:01', NULL, NULL),
(2276, 1, 231, '2026-04-21 09:14:07', NULL, NULL),
(2277, 1, 231, '2026-04-21 09:14:42', NULL, NULL),
(2278, 1, 225, '2026-04-21 09:17:15', NULL, NULL),
(2279, 1, 232, '2026-04-21 09:17:25', NULL, NULL),
(2280, 1, 225, '2026-04-21 09:17:27', NULL, NULL),
(2281, 1, 225, '2026-04-21 09:18:00', NULL, NULL),
(2282, 1, 225, '2026-04-21 09:19:37', NULL, NULL),
(2283, 1, 226, '2026-04-21 09:19:43', NULL, NULL),
(2284, 1, 232, '2026-04-21 09:20:27', NULL, NULL),
(2285, 1, 233, '2026-04-21 09:20:31', NULL, NULL),
(2286, 1, 234, '2026-04-21 09:20:56', NULL, NULL),
(2287, 1, 235, '2026-04-21 09:21:01', NULL, NULL),
(2288, 1, 236, '2026-04-21 09:21:04', NULL, NULL),
(2289, 1, 237, '2026-04-21 09:21:13', NULL, NULL),
(2290, NULL, 219, '2026-04-21 09:47:38', NULL, NULL),
(2291, NULL, 224, '2026-04-21 09:47:54', NULL, NULL),
(2292, NULL, 224, '2026-04-21 09:48:51', NULL, NULL),
(2293, 1, 225, '2026-04-21 09:49:23', NULL, NULL),
(2294, 1, 238, '2026-04-21 09:49:59', NULL, NULL),
(2295, NULL, 219, '2026-04-21 09:58:34', NULL, NULL),
(2296, NULL, 219, '2026-04-21 20:58:56', NULL, NULL),
(2297, NULL, 219, '2026-04-21 21:08:00', NULL, NULL),
(2298, NULL, 224, '2026-04-21 21:08:22', NULL, NULL),
(2299, 1, 225, '2026-04-21 21:08:52', NULL, NULL),
(2300, 1, 239, '2026-04-21 21:09:03', NULL, NULL),
(2301, 1, 239, '2026-04-21 21:13:19', NULL, NULL),
(2302, 1, 239, '2026-04-21 21:13:25', NULL, NULL),
(2303, 1, 239, '2026-04-21 21:13:28', NULL, NULL),
(2304, 1, 225, '2026-04-21 21:14:05', NULL, NULL),
(2305, 1, 230, '2026-04-21 21:14:27', NULL, NULL),
(2306, 1, 225, '2026-04-21 21:15:37', NULL, NULL),
(2307, 1, 230, '2026-04-21 21:15:42', NULL, NULL),
(2308, 1, 240, '2026-04-21 21:15:54', NULL, NULL),
(2309, 1, 241, '2026-04-21 21:16:10', NULL, NULL),
(2310, 1, 225, '2026-04-21 21:16:32', NULL, NULL),
(2311, 1, 242, '2026-04-21 21:16:56', NULL, NULL),
(2312, 1, 243, '2026-04-21 21:17:22', NULL, NULL),
(2313, 1, 225, '2026-04-21 21:17:35', NULL, NULL),
(2314, 1, 232, '2026-04-21 21:18:01', NULL, NULL),
(2315, 1, 225, '2026-04-21 21:18:07', NULL, NULL),
(2316, 1, 228, '2026-04-21 21:18:25', NULL, NULL),
(2317, 1, 225, '2026-04-21 21:18:30', NULL, NULL),
(2318, 1, 226, '2026-04-21 21:18:35', NULL, NULL),
(2319, NULL, 224, '2026-04-21 21:18:38', NULL, NULL),
(2320, 1, 225, '2026-04-21 21:19:23', NULL, NULL),
(2321, 1, 233, '2026-04-21 21:19:32', NULL, NULL),
(2322, 1, 244, '2026-04-21 21:19:44', NULL, NULL),
(2323, 1, 233, '2026-04-21 21:20:26', NULL, NULL),
(2324, 1, 245, '2026-04-21 21:20:30', NULL, NULL),
(2325, 1, 244, '2026-04-21 21:22:06', NULL, NULL),
(2326, 1, 245, '2026-04-21 21:22:23', NULL, NULL),
(2327, 1, 226, '2026-04-21 21:22:26', NULL, NULL),
(2328, 1, 226, '2026-04-21 21:23:09', NULL, NULL),
(2329, 1, 227, '2026-04-21 21:23:26', NULL, NULL),
(2330, 1, 244, '2026-04-21 21:23:53', NULL, NULL),
(2331, 1, 226, '2026-04-21 21:23:54', NULL, NULL),
(2332, 1, 225, '2026-04-21 21:24:49', NULL, NULL),
(2333, 1, 225, '2026-04-21 21:25:03', NULL, NULL),
(2334, 1, 244, '2026-04-21 21:27:04', NULL, NULL),
(2335, 1, 225, '2026-04-21 21:29:09', NULL, NULL),
(2336, 1, 246, '2026-04-21 21:44:38', NULL, NULL),
(2337, 1, 225, '2026-04-21 21:47:10', NULL, NULL),
(2338, 1, 225, '2026-04-21 21:47:13', NULL, NULL),
(2339, 1, 225, '2026-04-21 21:47:43', NULL, NULL),
(2340, 1, 225, '2026-04-21 21:48:38', NULL, NULL),
(2341, 1, 225, '2026-04-21 21:48:54', NULL, NULL),
(2342, 1, 225, '2026-04-21 21:55:23', NULL, NULL),
(2343, NULL, 247, '2026-04-22 14:05:14', NULL, NULL),
(2344, NULL, 248, '2026-04-22 14:05:52', NULL, NULL),
(2345, NULL, 224, '2026-04-22 14:08:27', NULL, NULL),
(2346, 1, 225, '2026-04-22 14:09:32', NULL, NULL),
(2347, 1, 228, '2026-04-22 14:09:39', NULL, NULL),
(2348, 1, 231, '2026-04-22 14:13:31', NULL, NULL),
(2349, 1, 231, '2026-04-22 14:13:50', NULL, NULL),
(2350, 1, 227, '2026-04-22 14:14:20', NULL, NULL),
(2351, 1, 227, '2026-04-22 14:15:59', NULL, NULL),
(2352, 1, 231, '2026-04-22 14:17:26', NULL, NULL),
(2353, NULL, 219, '2026-04-22 14:18:48', NULL, NULL),
(2354, 1, 228, '2026-04-22 14:27:46', NULL, NULL),
(2355, 1, 225, '2026-04-22 14:29:21', NULL, NULL),
(2356, 1, 225, '2026-04-22 14:29:51', NULL, NULL),
(2357, NULL, 219, '2026-04-22 14:30:28', NULL, NULL),
(2358, NULL, 248, '2026-04-22 14:31:17', NULL, NULL),
(2359, NULL, 224, '2026-04-22 14:31:36', NULL, NULL),
(2360, 1, 225, '2026-04-22 14:31:54', NULL, NULL),
(2361, NULL, 248, '2026-04-22 14:38:38', NULL, NULL),
(2362, NULL, 224, '2026-04-22 14:40:28', NULL, NULL),
(2363, 1, 225, '2026-04-22 14:40:43', NULL, NULL),
(2364, 1, 232, '2026-04-22 14:40:56', NULL, NULL),
(2365, 1, 225, '2026-04-22 14:41:21', NULL, NULL),
(2366, 1, 225, '2026-04-22 14:58:41', NULL, NULL),
(2367, NULL, 224, '2026-04-22 15:02:51', NULL, NULL),
(2368, 1, 232, '2026-04-22 15:03:03', NULL, NULL),
(2369, 1, 232, '2026-04-22 15:03:04', NULL, NULL),
(2370, 1, 232, '2026-04-22 15:04:39', NULL, NULL),
(2371, NULL, 158, '2026-04-22 15:30:36', NULL, NULL),
(2372, NULL, 159, '2026-04-22 15:30:41', NULL, NULL),
(2373, 1, 160, '2026-04-22 15:47:11', NULL, NULL),
(2374, 1, 184, '2026-04-22 15:47:14', NULL, NULL),
(2375, 1, 184, '2026-04-22 15:47:24', NULL, NULL),
(2376, 1, 184, '2026-04-22 15:47:32', NULL, NULL),
(2377, 1, 184, '2026-04-22 15:47:40', NULL, NULL),
(2378, 1, 184, '2026-04-22 15:47:48', NULL, NULL),
(2379, 1, 184, '2026-04-22 15:47:52', NULL, NULL),
(2380, 1, 184, '2026-04-22 15:48:24', NULL, NULL),
(2381, 1, 189, '2026-04-22 15:48:33', NULL, NULL),
(2382, 1, 189, '2026-04-22 15:53:33', NULL, NULL),
(2383, 1, 186, '2026-04-22 15:54:17', NULL, NULL),
(2384, 1, 186, '2026-04-22 15:54:34', NULL, NULL),
(2385, 1, 186, '2026-04-22 15:54:41', NULL, NULL),
(2386, 1, 189, '2026-04-22 16:06:37', NULL, NULL),
(2387, 1, 189, '2026-04-22 16:06:52', NULL, NULL),
(2388, 1, 189, '2026-04-22 16:07:14', NULL, NULL),
(2389, 1, 189, '2026-04-22 17:29:34', NULL, NULL),
(2390, 1, 189, '2026-04-22 17:31:58', NULL, NULL),
(2391, NULL, 173, '2026-04-22 17:32:00', NULL, NULL),
(2392, NULL, 173, '2026-04-22 17:32:12', NULL, NULL),
(2393, NULL, 204, '2026-04-22 17:32:24', NULL, NULL),
(2394, NULL, 204, '2026-04-22 17:33:02', NULL, NULL),
(2395, NULL, 173, '2026-04-22 17:33:04', NULL, NULL),
(2396, NULL, 173, '2026-04-22 17:33:19', NULL, NULL),
(2397, 1, 160, '2026-04-22 17:33:34', NULL, NULL),
(2398, NULL, 173, '2026-04-22 17:41:34', NULL, NULL),
(2399, NULL, 161, '2026-04-22 17:41:35', NULL, NULL),
(2400, NULL, 173, '2026-04-22 17:41:41', NULL, NULL),
(2401, 1, 160, '2026-04-22 17:42:14', NULL, NULL),
(2402, 1, 160, '2026-04-22 17:42:14', NULL, NULL),
(2403, 1, 160, '2026-04-22 17:57:51', NULL, NULL),
(2404, 1, 160, '2026-04-22 17:58:04', NULL, NULL),
(2405, 1, 160, '2026-04-22 17:58:47', NULL, NULL),
(2406, 1, 160, '2026-04-22 18:24:05', NULL, NULL),
(2407, 1, 160, '2026-04-22 18:26:07', NULL, NULL),
(2408, 1, 160, '2026-04-22 18:28:48', NULL, NULL),
(2409, 1, 160, '2026-04-22 18:29:33', NULL, NULL),
(2410, 1, 160, '2026-04-22 18:29:42', NULL, NULL),
(2411, 1, 160, '2026-04-22 18:30:09', NULL, NULL),
(2412, 1, 160, '2026-04-22 18:30:58', NULL, NULL),
(2413, 1, 160, '2026-04-22 18:31:09', NULL, NULL),
(2414, 1, 160, '2026-04-22 18:31:11', NULL, NULL),
(2415, 1, 160, '2026-04-22 18:31:16', NULL, NULL),
(2416, 1, 160, '2026-04-22 18:31:17', NULL, NULL),
(2417, 1, 160, '2026-04-22 18:31:45', NULL, NULL),
(2418, 1, 160, '2026-04-22 18:32:01', NULL, NULL),
(2419, 1, 160, '2026-04-22 18:32:02', NULL, NULL),
(2420, 1, 160, '2026-04-22 18:32:12', NULL, NULL),
(2421, 1, 160, '2026-04-22 18:33:36', NULL, NULL),
(2422, 1, 160, '2026-04-22 18:33:44', NULL, NULL),
(2423, 1, 160, '2026-04-22 18:33:47', NULL, NULL),
(2424, 1, 160, '2026-04-22 18:33:48', NULL, NULL),
(2425, 1, 160, '2026-04-22 18:34:11', NULL, NULL),
(2426, 1, 160, '2026-04-22 18:34:11', NULL, NULL),
(2427, 1, 160, '2026-04-22 18:34:27', NULL, NULL),
(2428, 1, 160, '2026-04-22 18:34:33', NULL, NULL),
(2429, 1, 160, '2026-04-22 18:34:33', NULL, NULL),
(2430, 1, 160, '2026-04-22 18:35:35', NULL, NULL),
(2431, 1, 184, '2026-04-22 18:36:12', NULL, NULL),
(2432, 1, 160, '2026-04-22 18:36:13', NULL, NULL),
(2433, 1, 184, '2026-04-22 18:36:19', NULL, NULL),
(2434, 1, 160, '2026-04-22 18:36:46', NULL, NULL),
(2435, 1, 163, '2026-04-22 18:37:04', NULL, NULL),
(2436, 1, 160, '2026-04-22 18:37:06', NULL, NULL),
(2437, 1, 185, '2026-04-22 18:37:49', NULL, NULL),
(2438, 1, 185, '2026-04-22 18:38:06', NULL, NULL),
(2439, 1, 249, '2026-04-22 18:38:28', NULL, NULL),
(2440, 1, 184, '2026-04-22 18:39:07', NULL, NULL),
(2441, 1, 184, '2026-04-22 18:39:22', NULL, NULL),
(2442, 1, 184, '2026-04-22 18:39:24', NULL, NULL),
(2443, 1, 184, '2026-04-22 18:39:34', NULL, NULL),
(2444, 1, 184, '2026-04-22 18:39:35', NULL, NULL),
(2445, 1, 184, '2026-04-22 18:39:43', NULL, NULL),
(2446, 1, 189, '2026-04-22 18:39:47', NULL, NULL),
(2447, 1, 185, '2026-04-22 18:39:51', NULL, NULL),
(2448, 1, 188, '2026-04-22 18:39:55', NULL, NULL),
(2449, 1, 187, '2026-04-22 18:40:01', NULL, NULL),
(2450, 1, 186, '2026-04-22 18:40:04', NULL, NULL),
(2451, 1, 186, '2026-04-22 18:40:24', NULL, NULL),
(2452, 1, 186, '2026-04-22 18:40:25', NULL, NULL),
(2453, 1, 186, '2026-04-22 18:41:24', NULL, NULL),
(2454, 1, 186, '2026-04-22 18:42:31', NULL, NULL),
(2455, 1, 184, '2026-04-22 18:42:51', NULL, NULL),
(2456, 1, 160, '2026-04-22 18:42:58', NULL, NULL),
(2457, 1, 189, '2026-04-22 18:55:08', NULL, NULL),
(2458, 1, 185, '2026-04-22 18:55:12', NULL, NULL),
(2459, 1, 185, '2026-04-22 18:55:28', NULL, NULL),
(2460, 1, 185, '2026-04-22 18:55:36', NULL, NULL),
(2461, 1, 187, '2026-04-22 18:55:40', NULL, NULL),
(2462, 1, 188, '2026-04-22 18:55:43', NULL, NULL),
(2463, 1, 188, '2026-04-22 18:55:55', NULL, NULL),
(2464, 1, 188, '2026-04-22 18:57:33', NULL, NULL),
(2465, 1, 188, '2026-04-22 18:57:41', NULL, NULL),
(2466, 1, 188, '2026-04-22 18:57:49', NULL, NULL),
(2467, 1, 188, '2026-04-22 18:58:40', NULL, NULL),
(2468, 1, 188, '2026-04-22 18:58:44', NULL, NULL),
(2469, 1, 188, '2026-04-22 18:58:54', NULL, NULL),
(2470, 1, 188, '2026-04-22 18:59:09', NULL, NULL),
(2471, 1, 160, '2026-04-22 19:00:28', NULL, NULL),
(2472, 1, 189, '2026-04-22 19:01:34', NULL, NULL),
(2473, 1, 189, '2026-04-22 19:03:37', NULL, NULL),
(2474, 1, 187, '2026-04-22 19:04:00', NULL, NULL),
(2475, 1, 187, '2026-04-22 19:04:49', NULL, NULL),
(2476, 1, 187, '2026-04-22 19:05:26', NULL, NULL),
(2477, 1, 187, '2026-04-22 19:05:44', NULL, NULL),
(2478, 1, 187, '2026-04-22 19:05:50', NULL, NULL),
(2479, 1, 187, '2026-04-22 19:10:19', NULL, NULL),
(2480, 1, 187, '2026-04-22 19:10:31', NULL, NULL),
(2481, NULL, 173, '2026-04-22 19:12:36', NULL, NULL),
(2482, 1, 160, '2026-04-22 19:47:38', NULL, NULL),
(2483, 1, 187, '2026-04-22 19:47:42', NULL, NULL),
(2484, 1, 187, '2026-04-22 19:54:40', NULL, NULL),
(2485, 1, 187, '2026-04-22 19:56:36', NULL, NULL),
(2486, 1, 192, '2026-04-22 19:57:11', NULL, NULL),
(2487, 1, 192, '2026-04-22 19:57:22', NULL, NULL),
(2488, 1, 187, '2026-04-22 19:57:27', NULL, NULL),
(2489, 1, 187, '2026-04-22 19:58:36', NULL, NULL),
(2490, 1, 184, '2026-04-22 19:58:40', NULL, NULL),
(2491, 1, 184, '2026-04-22 19:58:42', NULL, NULL),
(2492, 1, 189, '2026-04-22 19:58:46', NULL, NULL),
(2493, 1, 185, '2026-04-22 19:58:50', NULL, NULL),
(2494, 1, 187, '2026-04-22 19:58:53', NULL, NULL),
(2495, 1, 192, '2026-04-22 19:59:03', NULL, NULL),
(2496, 1, 187, '2026-04-22 19:59:17', NULL, NULL),
(2497, 1, 192, '2026-04-22 19:59:30', NULL, NULL),
(2498, NULL, 173, '2026-04-22 20:01:29', NULL, NULL),
(2499, 1, 160, '2026-04-22 20:05:02', NULL, NULL),
(2500, 1, 184, '2026-04-22 20:05:33', NULL, NULL),
(2501, 1, 184, '2026-04-22 20:06:10', NULL, NULL),
(2502, 1, 184, '2026-04-22 20:06:28', NULL, NULL),
(2503, 1, 250, '2026-04-22 20:06:33', NULL, NULL),
(2504, 1, 184, '2026-04-22 20:06:47', NULL, NULL),
(2505, 1, 189, '2026-04-22 20:06:50', NULL, NULL),
(2506, 1, 190, '2026-04-22 20:07:30', NULL, NULL),
(2507, 1, 189, '2026-04-22 20:07:49', NULL, NULL),
(2508, 1, 185, '2026-04-22 20:08:43', NULL, NULL),
(2509, 1, 185, '2026-04-22 20:09:16', NULL, NULL),
(2510, 1, 185, '2026-04-22 20:09:31', NULL, NULL),
(2511, 1, 188, '2026-04-22 20:09:45', NULL, NULL),
(2512, 1, 188, '2026-04-22 20:10:11', NULL, NULL),
(2513, 1, 187, '2026-04-22 20:12:40', NULL, NULL),
(2514, 1, 192, '2026-04-22 20:13:02', NULL, NULL),
(2515, 1, 192, '2026-04-22 20:14:25', NULL, NULL),
(2516, 1, 192, '2026-04-22 20:14:33', NULL, NULL),
(2517, 1, 192, '2026-04-22 20:15:59', NULL, NULL),
(2518, 1, 192, '2026-04-22 20:16:06', NULL, NULL),
(2519, 1, 251, '2026-04-22 20:19:15', NULL, NULL),
(2520, 1, 187, '2026-04-22 20:21:03', NULL, NULL),
(2521, 1, 160, '2026-04-22 20:21:14', NULL, NULL),
(2522, 1, 187, '2026-04-22 20:21:37', NULL, NULL),
(2523, 1, 160, '2026-04-22 20:21:46', NULL, NULL),
(2524, 1, 184, '2026-04-22 20:21:55', NULL, NULL),
(2525, 1, 184, '2026-04-22 20:23:18', NULL, NULL),
(2526, 1, 186, '2026-04-22 20:24:35', NULL, NULL),
(2527, 1, 187, '2026-04-22 20:24:38', NULL, NULL),
(2528, 1, 186, '2026-04-22 20:24:50', NULL, NULL),
(2529, 1, 188, '2026-04-22 20:25:27', NULL, NULL),
(2530, 1, 184, '2026-04-22 20:25:30', NULL, NULL),
(2531, 1, 189, '2026-04-22 20:27:51', NULL, NULL),
(2532, 1, 188, '2026-04-22 20:28:41', NULL, NULL),
(2533, 1, 185, '2026-04-22 20:28:45', NULL, NULL),
(2534, 1, 185, '2026-04-22 20:31:03', NULL, NULL),
(2535, 1, 185, '2026-04-22 20:31:09', NULL, NULL),
(2536, 1, 185, '2026-04-22 20:31:18', NULL, NULL),
(2537, 1, 188, '2026-04-22 20:31:30', NULL, NULL),
(2538, 1, 250, '2026-04-22 20:55:20', NULL, NULL),
(2539, 1, 250, '2026-04-22 20:55:29', NULL, NULL),
(2540, 1, 184, '2026-04-22 20:55:32', NULL, NULL),
(2541, 1, 250, '2026-04-22 20:55:44', NULL, NULL),
(2542, 1, 250, '2026-04-22 20:55:51', NULL, NULL),
(2543, 1, 184, '2026-04-22 20:55:54', NULL, NULL),
(2544, 1, 163, '2026-04-22 20:56:18', NULL, NULL),
(2545, 1, 252, '2026-04-22 20:57:15', NULL, NULL),
(2546, 1, 163, '2026-04-22 20:57:20', NULL, NULL),
(2547, 1, 253, '2026-04-22 20:57:25', NULL, NULL),
(2548, NULL, 173, '2026-04-23 07:53:05', NULL, NULL),
(2549, 1, 160, '2026-04-23 07:53:11', NULL, NULL),
(2550, 1, 187, '2026-04-23 07:53:29', NULL, NULL),
(2551, 1, 192, '2026-04-23 07:53:53', NULL, NULL),
(2552, 1, 184, '2026-04-23 07:57:14', NULL, NULL),
(2553, 1, 184, '2026-04-23 07:58:54', NULL, NULL),
(2554, 1, 206, '2026-04-23 08:03:08', NULL, NULL),
(2555, NULL, 173, '2026-04-23 22:48:02', NULL, NULL),
(2556, 1, 160, '2026-04-23 22:48:14', NULL, NULL),
(2557, 1, 186, '2026-04-23 22:48:29', NULL, NULL),
(2558, NULL, 161, '2026-04-25 14:12:13', NULL, NULL),
(2559, NULL, 173, '2026-04-25 14:12:15', NULL, NULL),
(2560, 1, 160, '2026-04-25 14:12:22', NULL, NULL),
(2561, 1, 184, '2026-04-25 14:12:36', NULL, NULL),
(2562, 1, 189, '2026-04-25 14:12:39', NULL, NULL),
(2563, 1, 188, '2026-04-25 14:12:42', NULL, NULL),
(2564, 1, 187, '2026-04-25 14:12:45', NULL, NULL),
(2565, 1, 186, '2026-04-25 14:12:48', NULL, NULL),
(2566, NULL, 173, '2026-04-28 11:32:51', NULL, NULL),
(2567, 1, 160, '2026-04-28 11:32:57', NULL, NULL),
(2568, NULL, 173, '2026-05-01 21:31:43', NULL, NULL),
(2569, 1, 160, '2026-05-01 21:31:53', NULL, NULL),
(2570, 1, 187, '2026-05-01 21:32:00', NULL, NULL),
(2571, 1, 254, '2026-05-01 21:32:13', NULL, NULL),
(2572, 1, 254, '2026-05-01 21:35:35', NULL, NULL),
(2573, 1, 254, '2026-05-01 21:37:28', NULL, NULL),
(2574, 1, 254, '2026-05-01 21:37:29', NULL, NULL),
(2575, 1, 254, '2026-05-01 21:38:18', NULL, NULL),
(2576, 1, 254, '2026-05-01 21:40:24', NULL, NULL),
(2577, 1, 160, '2026-05-01 21:40:37', NULL, NULL),
(2578, 1, 187, '2026-05-01 21:41:09', NULL, NULL),
(2579, 1, 254, '2026-05-01 21:41:11', NULL, NULL),
(2580, 1, 254, '2026-05-01 21:41:44', NULL, NULL),
(2581, 1, 254, '2026-05-01 21:41:55', NULL, NULL),
(2582, 1, 254, '2026-05-01 21:42:02', NULL, NULL),
(2583, 1, 187, '2026-05-01 21:43:25', NULL, NULL),
(2584, 1, 187, '2026-05-01 21:43:27', NULL, NULL),
(2585, 1, 187, '2026-05-01 21:44:07', NULL, NULL),
(2586, 1, 186, '2026-05-01 21:44:16', NULL, NULL),
(2587, NULL, 161, '2026-05-02 14:21:41', NULL, NULL),
(2588, NULL, 173, '2026-05-02 14:21:43', NULL, NULL),
(2589, 1, 160, '2026-05-02 14:21:48', NULL, NULL),
(2590, 1, 187, '2026-05-02 14:21:51', NULL, NULL),
(2591, 1, 186, '2026-05-02 14:21:54', NULL, NULL),
(2592, NULL, 161, '2026-05-02 17:45:48', NULL, NULL),
(2593, NULL, 173, '2026-05-03 10:18:01', NULL, NULL),
(2594, 1, 160, '2026-05-03 10:21:07', NULL, NULL),
(2595, 1, 255, '2026-05-03 10:21:11', NULL, NULL),
(2596, 1, 255, '2026-05-03 10:21:16', NULL, NULL),
(2597, 1, 256, '2026-05-03 10:21:19', NULL, NULL),
(2598, 1, 186, '2026-05-03 10:21:23', NULL, NULL),
(2599, 1, 187, '2026-05-03 10:21:27', NULL, NULL),
(2600, NULL, 173, '2026-05-10 20:28:19', NULL, NULL),
(2601, 1, 160, '2026-05-10 20:45:15', NULL, NULL),
(2602, 1, 160, '2026-05-10 21:11:59', NULL, NULL),
(2603, NULL, 173, '2026-05-11 20:33:31', NULL, NULL),
(2604, 1, 160, '2026-05-11 20:33:41', NULL, NULL),
(2605, 1, 184, '2026-05-11 20:34:16', NULL, NULL),
(2606, 1, 184, '2026-05-11 20:34:46', NULL, NULL),
(2607, 1, 187, '2026-05-11 20:34:58', NULL, NULL),
(2608, 1, 254, '2026-05-11 20:35:02', NULL, NULL),
(2609, 1, 186, '2026-05-11 20:35:36', NULL, NULL),
(2610, 1, 187, '2026-05-11 20:35:43', NULL, NULL),
(2611, 1, 192, '2026-05-11 20:37:32', NULL, NULL),
(2612, 1, 186, '2026-05-11 20:37:38', NULL, NULL),
(2613, 1, 160, '2026-05-11 20:38:24', NULL, NULL),
(2614, 1, 160, '2026-05-11 20:41:06', NULL, NULL),
(2615, 1, 184, '2026-05-11 20:43:02', NULL, NULL),
(2616, 1, 184, '2026-05-11 20:44:05', NULL, NULL),
(2617, 1, 184, '2026-05-11 20:44:28', NULL, NULL),
(2618, 1, 184, '2026-05-11 20:45:08', NULL, NULL),
(2619, 1, 184, '2026-05-11 20:47:21', NULL, NULL),
(2620, 1, 184, '2026-05-11 20:48:01', NULL, NULL),
(2621, 1, 256, '2026-05-11 20:48:25', NULL, NULL),
(2622, 1, 256, '2026-05-11 21:01:24', NULL, NULL),
(2623, 1, 184, '2026-05-11 21:01:25', NULL, NULL),
(2624, 1, 184, '2026-05-11 21:01:27', NULL, NULL),
(2625, 1, 256, '2026-05-11 21:01:30', NULL, NULL),
(2626, NULL, 173, '2026-05-15 19:12:58', NULL, NULL),
(2627, 1, 160, '2026-05-15 19:15:14', NULL, NULL),
(2628, 1, 184, '2026-05-15 19:15:28', NULL, NULL),
(2629, 1, 256, '2026-05-15 19:18:10', NULL, NULL),
(2630, NULL, 173, '2026-05-15 21:20:17', NULL, NULL),
(2631, 1, 160, '2026-05-15 21:20:25', NULL, NULL),
(2632, 1, 256, '2026-05-15 21:20:29', NULL, NULL),
(2633, NULL, 161, '2026-05-16 00:10:29', NULL, NULL),
(2634, NULL, 173, '2026-05-16 00:10:31', NULL, NULL),
(2635, 1, 160, '2026-05-16 00:10:38', NULL, NULL),
(2636, 1, 184, '2026-05-16 00:10:41', NULL, NULL),
(2637, 1, 256, '2026-05-16 00:10:42', NULL, NULL),
(2638, 1, 308, '2026-05-30 15:17:17', NULL, NULL),
(2639, 1, 6, '2026-05-30 15:17:17', NULL, NULL),
(2640, 1, 5, '2026-05-30 15:17:17', NULL, NULL),
(2641, 1, 279, '2026-05-30 15:17:17', NULL, NULL),
(2642, 1, 6, '2026-05-30 15:17:18', NULL, NULL),
(2643, 1, 311, '2026-05-30 15:17:19', NULL, NULL),
(2644, 1, 6, '2026-05-30 15:17:19', NULL, NULL),
(2645, 1, 5, '2026-05-30 15:17:19', NULL, NULL),
(2646, 1, 295, '2026-05-30 15:17:20', NULL, NULL),
(2647, 1, 296, '2026-05-30 15:17:20', NULL, NULL),
(2648, 1, 316, '2026-05-30 15:17:22', NULL, NULL),
(2649, 1, 6, '2026-05-30 15:17:22', NULL, NULL),
(2650, 1, 5, '2026-05-30 15:17:22', NULL, NULL),
(2651, 1, 296, '2026-05-30 15:17:22', NULL, NULL),
(2652, 1, 311, '2026-05-30 15:17:24', NULL, NULL),
(2653, 1, 6, '2026-05-30 15:17:24', NULL, NULL),
(2654, 1, 5, '2026-05-30 15:17:24', NULL, NULL),
(2655, 1, 295, '2026-05-30 15:17:24', NULL, NULL),
(2656, 1, 296, '2026-05-30 15:17:24', NULL, NULL),
(2657, 1, 312, '2026-05-30 15:17:26', NULL, NULL),
(2658, 1, 6, '2026-05-30 15:17:26', NULL, NULL),
(2659, 1, 5, '2026-05-30 15:17:26', NULL, NULL),
(2660, 1, 296, '2026-05-30 15:17:26', NULL, NULL),
(2661, 1, 317, '2026-05-30 15:17:28', NULL, NULL),
(2662, 1, 6, '2026-05-30 15:17:29', NULL, NULL),
(2663, 1, 5, '2026-05-30 15:17:29', NULL, NULL),
(2664, 1, 299, '2026-05-30 15:17:29', NULL, NULL),
(2665, 1, 296, '2026-05-30 15:17:29', NULL, NULL),
(2666, 1, 318, '2026-05-30 15:17:30', NULL, NULL),
(2667, 1, 6, '2026-05-30 15:17:31', NULL, NULL),
(2668, 1, 5, '2026-05-30 15:17:31', NULL, NULL),
(2669, 1, 267, '2026-05-30 15:17:31', NULL, NULL),
(2670, 1, 296, '2026-05-30 15:17:31', NULL, NULL),
(2671, 1, 319, '2026-05-30 15:18:28', NULL, NULL),
(2672, 1, 6, '2026-05-30 15:18:28', NULL, NULL),
(2673, 1, 5, '2026-05-30 15:18:28', NULL, NULL),
(2674, 1, 272, '2026-05-30 15:18:28', NULL, NULL),
(2675, 1, 296, '2026-05-30 15:18:29', NULL, NULL),
(2676, 1, 5, '2026-05-30 15:18:29', NULL, NULL),
(2677, 1, 320, '2026-05-30 15:18:31', NULL, NULL),
(2678, 1, 6, '2026-05-30 15:18:31', NULL, NULL),
(2679, 1, 5, '2026-05-30 15:18:31', NULL, NULL),
(2680, 1, 270, '2026-05-30 15:18:32', NULL, NULL),
(2681, 1, 314, '2026-05-30 15:18:36', NULL, NULL),
(2682, 1, 308, '2026-05-30 15:18:37', NULL, NULL),
(2683, 1, 6, '2026-05-30 15:18:37', NULL, NULL),
(2684, 1, 5, '2026-05-30 15:18:37', NULL, NULL),
(2685, 1, 279, '2026-05-30 15:18:37', NULL, NULL),
(2686, 1, 312, '2026-05-30 15:22:41', NULL, NULL),
(2687, 1, 6, '2026-05-30 15:22:41', NULL, NULL),
(2688, 1, 5, '2026-05-30 15:22:41', NULL, NULL),
(2689, 1, 320, '2026-05-30 15:25:38', NULL, NULL),
(2690, 1, 6, '2026-05-30 15:25:39', NULL, NULL),
(2691, 1, 5, '2026-05-30 15:25:39', NULL, NULL),
(2692, 1, 270, '2026-05-30 15:25:39', NULL, NULL),
(2693, 1, 319, '2026-05-30 15:26:28', NULL, NULL),
(2694, 1, 6, '2026-05-30 15:26:29', NULL, NULL),
(2695, 1, 5, '2026-05-30 15:26:29', NULL, NULL),
(2696, 1, 272, '2026-05-30 15:26:29', NULL, NULL),
(2697, 1, 6, '2026-05-30 15:26:29', NULL, NULL),
(2698, 1, 320, '2026-05-30 15:26:43', NULL, NULL),
(2699, 1, 6, '2026-05-30 15:26:43', NULL, NULL),
(2700, 1, 5, '2026-05-30 15:26:43', NULL, NULL),
(2701, 1, 270, '2026-05-30 15:26:43', NULL, NULL),
(2702, 1, 321, '2026-05-30 15:26:46', NULL, NULL),
(2703, 1, 6, '2026-05-30 15:26:46', NULL, NULL),
(2704, 1, 5, '2026-05-30 15:26:46', NULL, NULL),
(2705, 1, 275, '2026-05-30 15:26:46', NULL, NULL),
(2706, 1, 301, '2026-05-30 15:26:46', NULL, NULL),
(2707, 1, 300, '2026-05-30 15:26:47', NULL, NULL),
(2708, 1, 299, '2026-05-30 15:26:47', NULL, NULL),
(2709, 1, 298, '2026-05-30 15:26:47', NULL, NULL),
(2710, 1, 297, '2026-05-30 15:26:47', NULL, NULL),
(2711, 1, 296, '2026-05-30 15:26:47', NULL, NULL),
(2712, 1, 295, '2026-05-30 15:26:47', NULL, NULL),
(2713, 1, 294, '2026-05-30 15:26:47', NULL, NULL),
(2714, 1, 291, '2026-05-30 15:26:47', NULL, NULL),
(2715, 1, 293, '2026-05-30 15:26:47', NULL, NULL),
(2716, 1, 290, '2026-05-30 15:26:48', NULL, NULL),
(2717, 1, 292, '2026-05-30 15:26:48', NULL, NULL),
(2718, 1, 286, '2026-05-30 15:26:48', NULL, NULL),
(2719, 1, 289, '2026-05-30 15:26:48', NULL, NULL),
(2720, 1, 288, '2026-05-30 15:26:48', NULL, NULL),
(2721, 1, 287, '2026-05-30 15:26:49', NULL, NULL),
(2722, 1, 285, '2026-05-30 15:26:49', NULL, NULL),
(2723, 1, 284, '2026-05-30 15:26:49', NULL, NULL),
(2724, 1, 283, '2026-05-30 15:26:50', NULL, NULL),
(2725, 1, 282, '2026-05-30 15:26:50', NULL, NULL),
(2726, 1, 281, '2026-05-30 15:26:50', NULL, NULL),
(2727, 1, 280, '2026-05-30 15:26:50', NULL, NULL),
(2728, 1, 279, '2026-05-30 15:26:51', NULL, NULL),
(2729, 1, 278, '2026-05-30 15:26:51', NULL, NULL),
(2730, 1, 277, '2026-05-30 15:26:51', NULL, NULL),
(2731, 1, 276, '2026-05-30 15:26:51', NULL, NULL),
(2732, 1, 274, '2026-05-30 15:26:51', NULL, NULL),
(2733, 1, 273, '2026-05-30 15:26:51', NULL, NULL),
(2734, 1, 272, '2026-05-30 15:26:51', NULL, NULL),
(2735, 1, 271, '2026-05-30 15:26:51', NULL, NULL),
(2736, 1, 270, '2026-05-30 15:26:51', NULL, NULL),
(2737, 1, 269, '2026-05-30 15:26:52', NULL, NULL),
(2738, 1, 268, '2026-05-30 15:26:52', NULL, NULL),
(2739, 1, 267, '2026-05-30 15:26:52', NULL, NULL),
(2740, 1, 266, '2026-05-30 15:26:52', NULL, NULL),
(2741, 1, 265, '2026-05-30 15:26:52', NULL, NULL),
(2742, 1, 264, '2026-05-30 15:26:52', NULL, NULL),
(2743, 1, 311, '2026-05-30 15:29:09', NULL, NULL),
(2744, 1, 6, '2026-05-30 15:29:09', NULL, NULL),
(2745, 1, 5, '2026-05-30 15:29:09', NULL, NULL),
(2746, 1, 295, '2026-05-30 15:29:09', NULL, NULL),
(2747, 1, 312, '2026-05-30 15:29:24', NULL, NULL),
(2748, 1, 6, '2026-05-30 15:29:24', NULL, NULL),
(2749, 1, 5, '2026-05-30 15:29:24', NULL, NULL),
(2750, 1, 320, '2026-05-30 15:30:32', NULL, NULL),
(2751, 1, 6, '2026-05-30 15:30:32', NULL, NULL),
(2752, 1, 5, '2026-05-30 15:30:32', NULL, NULL),
(2753, 1, 270, '2026-05-30 15:30:32', NULL, NULL),
(2754, 1, 321, '2026-05-30 15:30:34', NULL, NULL),
(2755, 1, 6, '2026-05-30 15:30:34', NULL, NULL),
(2756, 1, 5, '2026-05-30 15:30:34', NULL, NULL),
(2757, 1, 275, '2026-05-30 15:30:34', NULL, NULL),
(2758, 1, 301, '2026-05-30 15:30:34', NULL, NULL),
(2759, 1, 300, '2026-05-30 15:30:34', NULL, NULL),
(2760, 1, 299, '2026-05-30 15:30:34', NULL, NULL),
(2761, 1, 298, '2026-05-30 15:30:35', NULL, NULL),
(2762, 1, 297, '2026-05-30 15:30:35', NULL, NULL),
(2763, 1, 296, '2026-05-30 15:30:35', NULL, NULL),
(2764, 1, 295, '2026-05-30 15:30:35', NULL, NULL),
(2765, 1, 294, '2026-05-30 15:30:35', NULL, NULL),
(2766, 1, 293, '2026-05-30 15:30:35', NULL, NULL),
(2767, 1, 292, '2026-05-30 15:30:35', NULL, NULL),
(2768, 1, 291, '2026-05-30 15:30:35', NULL, NULL),
(2769, 1, 290, '2026-05-30 15:30:35', NULL, NULL),
(2770, 1, 289, '2026-05-30 15:30:36', NULL, NULL),
(2771, 1, 288, '2026-05-30 15:30:36', NULL, NULL),
(2772, 1, 287, '2026-05-30 15:30:36', NULL, NULL),
(2773, 1, 286, '2026-05-30 15:30:36', NULL, NULL),
(2774, 1, 285, '2026-05-30 15:30:36', NULL, NULL),
(2775, 1, 284, '2026-05-30 15:30:36', NULL, NULL),
(2776, 1, 283, '2026-05-30 15:30:36', NULL, NULL),
(2777, 1, 282, '2026-05-30 15:30:36', NULL, NULL),
(2778, 1, 281, '2026-05-30 15:30:36', NULL, NULL),
(2779, 1, 280, '2026-05-30 15:30:36', NULL, NULL),
(2780, 1, 279, '2026-05-30 15:30:36', NULL, NULL),
(2781, 1, 278, '2026-05-30 15:30:36', NULL, NULL),
(2782, 1, 277, '2026-05-30 15:30:36', NULL, NULL),
(2783, 1, 276, '2026-05-30 15:30:37', NULL, NULL),
(2784, 1, 274, '2026-05-30 15:30:37', NULL, NULL),
(2785, 1, 273, '2026-05-30 15:30:37', NULL, NULL),
(2786, 1, 272, '2026-05-30 15:30:37', NULL, NULL),
(2787, 1, 271, '2026-05-30 15:30:37', NULL, NULL),
(2788, 1, 270, '2026-05-30 15:30:37', NULL, NULL),
(2789, 1, 269, '2026-05-30 15:30:37', NULL, NULL),
(2790, 1, 268, '2026-05-30 15:30:37', NULL, NULL),
(2791, 1, 322, '2026-05-30 15:30:37', NULL, NULL),
(2792, 1, 267, '2026-05-30 15:30:37', NULL, NULL),
(2793, 1, 266, '2026-05-30 15:30:37', NULL, NULL),
(2794, 1, 265, '2026-05-30 15:30:37', NULL, NULL),
(2795, 1, 264, '2026-05-30 15:30:37', NULL, NULL),
(2796, 1, 6, '2026-05-30 15:30:38', NULL, NULL),
(2797, 1, 5, '2026-05-30 15:30:38', NULL, NULL),
(2798, 1, 275, '2026-05-30 15:30:38', NULL, NULL),
(2799, 1, 296, '2026-05-30 15:30:38', NULL, NULL),
(2800, 1, 323, '2026-05-30 15:30:40', NULL, NULL),
(2801, 1, 6, '2026-05-30 15:30:40', NULL, NULL),
(2802, 1, 5, '2026-05-30 15:30:40', NULL, NULL),
(2803, 1, 275, '2026-05-30 15:30:41', NULL, NULL),
(2804, 1, 301, '2026-05-30 15:30:41', NULL, NULL),
(2805, 1, 300, '2026-05-30 15:30:41', NULL, NULL),
(2806, 1, 299, '2026-05-30 15:30:41', NULL, NULL),
(2807, 1, 298, '2026-05-30 15:30:41', NULL, NULL),
(2808, 1, 297, '2026-05-30 15:30:41', NULL, NULL),
(2809, 1, 296, '2026-05-30 15:30:41', NULL, NULL),
(2810, 1, 295, '2026-05-30 15:30:41', NULL, NULL),
(2811, 1, 294, '2026-05-30 15:30:41', NULL, NULL),
(2812, 1, 293, '2026-05-30 15:30:42', NULL, NULL),
(2813, 1, 292, '2026-05-30 15:30:42', NULL, NULL),
(2814, 1, 291, '2026-05-30 15:30:42', NULL, NULL),
(2815, 1, 290, '2026-05-30 15:30:42', NULL, NULL),
(2816, 1, 289, '2026-05-30 15:30:42', NULL, NULL),
(2817, 1, 288, '2026-05-30 15:30:42', NULL, NULL),
(2818, 1, 287, '2026-05-30 15:30:42', NULL, NULL),
(2819, 1, 286, '2026-05-30 15:30:42', NULL, NULL),
(2820, 1, 285, '2026-05-30 15:30:42', NULL, NULL),
(2821, 1, 284, '2026-05-30 15:30:42', NULL, NULL),
(2822, 1, 283, '2026-05-30 15:30:42', NULL, NULL),
(2823, 1, 282, '2026-05-30 15:30:42', NULL, NULL),
(2824, 1, 281, '2026-05-30 15:30:43', NULL, NULL),
(2825, 1, 280, '2026-05-30 15:30:43', NULL, NULL),
(2826, 1, 279, '2026-05-30 15:30:43', NULL, NULL),
(2827, 1, 278, '2026-05-30 15:30:43', NULL, NULL),
(2828, 1, 277, '2026-05-30 15:30:43', NULL, NULL),
(2829, 1, 276, '2026-05-30 15:30:43', NULL, NULL),
(2830, 1, 274, '2026-05-30 15:30:43', NULL, NULL),
(2831, 1, 273, '2026-05-30 15:30:43', NULL, NULL),
(2832, 1, 272, '2026-05-30 15:30:44', NULL, NULL),
(2833, 1, 271, '2026-05-30 15:30:44', NULL, NULL),
(2834, 1, 270, '2026-05-30 15:30:44', NULL, NULL),
(2835, 1, 269, '2026-05-30 15:30:44', NULL, NULL),
(2836, 1, 268, '2026-05-30 15:30:44', NULL, NULL),
(2837, 1, 267, '2026-05-30 15:30:44', NULL, NULL),
(2838, 1, 266, '2026-05-30 15:30:44', NULL, NULL),
(2839, 1, 265, '2026-05-30 15:30:44', NULL, NULL),
(2840, 1, 264, '2026-05-30 15:30:44', NULL, NULL),
(2841, 1, 318, '2026-05-30 15:30:49', NULL, NULL),
(2842, 1, 6, '2026-05-30 15:30:49', NULL, NULL),
(2843, 1, 5, '2026-05-30 15:30:49', NULL, NULL),
(2844, 1, 267, '2026-05-30 15:30:49', NULL, NULL),
(2845, 1, 318, '2026-05-30 15:31:52', NULL, NULL),
(2846, 1, 6, '2026-05-30 15:31:52', NULL, NULL),
(2847, 1, 5, '2026-05-30 15:31:52', NULL, NULL),
(2848, 1, 267, '2026-05-30 15:31:52', NULL, NULL),
(2849, 1, 6, '2026-05-30 15:31:52', NULL, NULL),
(2850, 1, 312, '2026-05-30 15:31:59', NULL, NULL),
(2851, 1, 6, '2026-05-30 15:31:59', NULL, NULL),
(2852, 1, 5, '2026-05-30 15:31:59', NULL, NULL),
(2853, 1, 312, '2026-05-30 15:32:03', NULL, NULL),
(2854, 1, 6, '2026-05-30 15:32:03', NULL, NULL),
(2855, 1, 5, '2026-05-30 15:32:04', NULL, NULL),
(2856, 1, 306, '2026-06-01 13:14:32', NULL, NULL),
(2857, 1, 257, '2026-06-01 13:14:32', NULL, NULL),
(2858, 1, 306, '2026-06-01 13:14:37', NULL, NULL),
(2859, 1, 257, '2026-06-01 13:14:37', NULL, NULL),
(2860, 1, 309, '2026-06-01 13:14:59', NULL, NULL),
(2861, 1, 257, '2026-06-01 13:15:00', NULL, NULL),
(2862, 1, 306, '2026-06-01 13:15:03', NULL, NULL),
(2863, 1, 257, '2026-06-01 13:15:03', NULL, NULL),
(2864, 1, 306, '2026-06-01 13:15:37', NULL, NULL),
(2865, 1, 257, '2026-06-01 13:15:38', NULL, NULL),
(2866, 1, 6, '2026-06-01 13:15:38', NULL, NULL),
(2867, 1, 306, '2026-06-01 13:17:57', NULL, NULL),
(2868, 1, 257, '2026-06-01 13:17:57', NULL, NULL),
(2869, 1, 6, '2026-06-01 13:17:57', NULL, NULL),
(2870, 1, 306, '2026-06-01 13:18:05', NULL, NULL),
(2871, 1, 257, '2026-06-01 13:18:05', NULL, NULL),
(2872, 1, 306, '2026-06-01 13:19:17', NULL, NULL),
(2873, 1, 308, '2026-06-01 13:19:17', NULL, NULL),
(2874, 1, 6, '2026-06-01 13:19:18', NULL, NULL),
(2875, 1, 5, '2026-06-01 13:19:18', NULL, NULL),
(2876, 1, 279, '2026-06-01 13:19:18', NULL, NULL),
(2877, 1, 6, '2026-06-01 13:19:18', NULL, NULL),
(2878, 1, 311, '2026-06-01 13:19:20', NULL, NULL),
(2879, 1, 6, '2026-06-01 13:19:21', NULL, NULL),
(2880, 1, 5, '2026-06-01 13:19:21', NULL, NULL),
(2881, 1, 295, '2026-06-01 13:19:21', NULL, NULL),
(2882, 1, 312, '2026-06-01 13:19:22', NULL, NULL),
(2883, 1, 6, '2026-06-01 13:19:22', NULL, NULL),
(2884, 1, 5, '2026-06-01 13:19:22', NULL, NULL),
(2885, 1, 312, '2026-06-01 13:21:02', NULL, NULL),
(2886, 1, 6, '2026-06-01 13:21:02', NULL, NULL),
(2887, 1, 5, '2026-06-01 13:21:02', NULL, NULL),
(2888, 1, 6, '2026-06-01 13:21:03', NULL, NULL),
(2889, 1, 312, '2026-06-01 13:21:09', NULL, NULL),
(2890, 1, 6, '2026-06-01 13:21:10', NULL, NULL),
(2891, 1, 5, '2026-06-01 13:21:10', NULL, NULL),
(2892, 1, 6, '2026-06-01 13:21:10', NULL, NULL),
(2893, 1, 318, '2026-06-01 14:54:19', NULL, NULL),
(2894, 1, 6, '2026-06-01 14:54:20', NULL, NULL),
(2895, 1, 5, '2026-06-01 14:54:20', NULL, NULL),
(2896, 1, 267, '2026-06-01 14:54:20', NULL, NULL),
(2897, 1, 312, '2026-06-01 14:54:24', NULL, NULL),
(2898, 1, 6, '2026-06-01 14:54:24', NULL, NULL),
(2899, 1, 5, '2026-06-01 14:54:24', NULL, NULL),
(2900, 1, 324, '2026-06-01 14:54:27', NULL, NULL),
(2901, 1, 312, '2026-06-01 14:54:27', NULL, NULL),
(2902, 1, 6, '2026-06-01 14:54:28', NULL, NULL),
(2903, 1, 5, '2026-06-01 14:54:28', NULL, NULL),
(2904, 1, 325, '2026-06-01 14:54:35', NULL, NULL),
(2905, 1, 6, '2026-06-01 14:54:35', NULL, NULL),
(2906, 1, 5, '2026-06-01 14:54:35', NULL, NULL),
(2907, 1, 297, '2026-06-01 14:54:35', NULL, NULL),
(2908, 1, 326, '2026-06-01 14:54:54', NULL, NULL),
(2909, 1, 6, '2026-06-01 14:54:54', NULL, NULL),
(2910, 1, 5, '2026-06-01 14:54:54', NULL, NULL),
(2911, 1, 274, '2026-06-01 14:54:54', NULL, NULL),
(2912, 1, 306, '2026-06-02 21:50:34', NULL, NULL),
(2913, 1, 308, '2026-06-02 21:50:34', NULL, NULL),
(2914, 1, 6, '2026-06-02 21:50:34', NULL, NULL),
(2915, 1, 5, '2026-06-02 21:50:34', NULL, NULL),
(2916, 1, 279, '2026-06-02 21:50:35', NULL, NULL),
(2917, 1, 312, '2026-06-02 21:50:36', NULL, NULL),
(2918, 1, 6, '2026-06-02 21:50:36', NULL, NULL),
(2919, 1, 5, '2026-06-02 21:50:37', NULL, NULL),
(2920, 1, 306, '2026-06-03 19:40:50', NULL, NULL),
(2921, 1, 308, '2026-06-03 19:40:50', NULL, NULL),
(2922, 1, 6, '2026-06-03 19:40:51', NULL, NULL),
(2923, 1, 5, '2026-06-03 19:40:51', NULL, NULL),
(2924, 1, 279, '2026-06-03 19:40:51', NULL, NULL),
(2925, 1, 326, '2026-06-03 19:40:54', NULL, NULL),
(2926, 1, 6, '2026-06-03 19:40:54', NULL, NULL),
(2927, 1, 5, '2026-06-03 19:40:54', NULL, NULL),
(2928, 1, 274, '2026-06-03 19:40:54', NULL, NULL),
(2929, 1, 314, '2026-06-03 19:56:24', NULL, NULL),
(2930, 1, 257, '2026-06-03 19:56:24', NULL, NULL),
(2931, 1, 306, '2026-06-03 19:56:30', NULL, NULL),
(2932, 1, 308, '2026-06-03 19:56:30', NULL, NULL),
(2933, 1, 6, '2026-06-03 19:56:30', NULL, NULL),
(2934, 1, 5, '2026-06-03 19:56:30', NULL, NULL),
(2935, 1, 279, '2026-06-03 19:56:30', NULL, NULL),
(2936, 1, 306, '2026-06-03 20:01:55', NULL, NULL),
(2937, 1, 308, '2026-06-03 20:01:56', NULL, NULL),
(2938, 1, 6, '2026-06-03 20:01:56', NULL, NULL),
(2939, 1, 5, '2026-06-03 20:01:56', NULL, NULL),
(2940, 1, 279, '2026-06-03 20:01:56', NULL, NULL),
(2941, 1, 327, '2026-06-03 20:02:12', NULL, NULL),
(2942, 1, 257, '2026-06-03 20:02:12', NULL, NULL),
(2943, 1, 309, '2026-06-03 20:02:20', NULL, NULL),
(2944, 1, 257, '2026-06-03 20:02:20', NULL, NULL),
(2945, 1, 306, '2026-06-03 20:02:26', NULL, NULL),
(2946, 1, 308, '2026-06-03 20:02:26', NULL, NULL),
(2947, 1, 5, '2026-06-03 20:02:26', NULL, NULL),
(2948, 1, 6, '2026-06-03 20:02:26', NULL, NULL),
(2949, 1, 279, '2026-06-03 20:02:26', NULL, NULL),
(2950, 1, 328, '2026-06-03 20:05:43', NULL, NULL),
(2951, NULL, 1, '2026-06-04 12:28:29', NULL, NULL),
(2952, 1, 2, '2026-06-04 12:28:40', NULL, NULL),
(2953, 1, 329, '2026-06-04 12:28:46', NULL, NULL),
(2954, 1, 329, '2026-06-04 12:36:32', NULL, NULL),
(2955, 1, 329, '2026-06-04 12:38:27', NULL, NULL),
(2956, 1, 329, '2026-06-04 12:38:29', NULL, NULL),
(2957, 1, 329, '2026-06-04 13:58:47', NULL, NULL),
(2958, 1, 329, '2026-06-04 13:58:48', NULL, NULL),
(2959, 1, 329, '2026-06-04 13:59:00', NULL, NULL),
(2960, NULL, 1, '2026-06-04 18:41:52', NULL, NULL),
(2961, 1, 2, '2026-06-04 18:41:58', NULL, NULL),
(2962, 1, 330, '2026-06-04 18:42:02', NULL, NULL),
(2963, 1, 330, '2026-06-04 19:04:26', NULL, NULL),
(2964, 1, 330, '2026-06-04 19:04:27', NULL, NULL),
(2965, 1, 331, '2026-06-04 19:05:22', NULL, NULL),
(2966, NULL, 332, '2026-06-05 07:56:43', NULL, NULL),
(2967, NULL, 1, '2026-06-05 07:56:44', NULL, NULL),
(2968, 1, 2, '2026-06-05 07:56:50', NULL, NULL),
(2969, 1, 333, '2026-06-05 07:56:53', NULL, NULL),
(2970, 1, 334, '2026-06-05 07:56:58', NULL, NULL),
(2971, 1, 334, '2026-06-05 07:57:05', NULL, NULL),
(2972, 1, 335, '2026-06-05 07:57:10', NULL, NULL),
(2973, NULL, 1, '2026-06-05 18:44:18', NULL, NULL),
(2974, 1, 2, '2026-06-05 18:44:30', NULL, NULL),
(2975, 1, 336, '2026-06-05 18:44:34', NULL, NULL),
(2976, 1, 337, '2026-06-05 18:44:39', NULL, NULL),
(2977, 1, 338, '2026-06-05 18:44:54', NULL, NULL),
(2978, 1, 339, '2026-06-05 18:44:56', NULL, NULL),
(2979, 1, 339, '2026-06-05 18:58:29', NULL, NULL),
(2980, 1, 339, '2026-06-05 18:58:31', NULL, NULL),
(2981, 1, 339, '2026-06-05 18:58:33', NULL, NULL),
(2982, 1, 340, '2026-06-05 18:58:37', NULL, NULL),
(2983, 1, 341, '2026-06-05 18:58:41', NULL, NULL),
(2984, 1, 342, '2026-06-05 18:58:54', NULL, NULL),
(2985, 1, 330, '2026-06-05 18:58:57', NULL, NULL),
(2986, 1, 343, '2026-06-05 18:59:59', NULL, NULL),
(2987, 1, 343, '2026-06-05 19:07:03', NULL, NULL),
(2988, 1, 343, '2026-06-05 19:07:03', NULL, NULL),
(2989, 1, 343, '2026-06-05 19:07:04', NULL, NULL),
(2990, 1, 343, '2026-06-05 19:07:04', NULL, NULL),
(2991, 1, 343, '2026-06-05 19:07:05', NULL, NULL),
(2992, 1, 343, '2026-06-05 19:08:59', NULL, NULL),
(2993, 1, 343, '2026-06-05 19:08:59', NULL, NULL),
(2994, 1, 338, '2026-06-05 19:09:08', NULL, NULL),
(2995, 1, 339, '2026-06-05 19:09:10', NULL, NULL),
(2996, NULL, 339, '2026-06-05 19:12:41', NULL, NULL),
(2997, NULL, 339, '2026-06-05 19:12:52', NULL, NULL),
(2998, NULL, 344, '2026-06-05 19:13:45', NULL, NULL),
(2999, NULL, 339, '2026-06-05 19:14:03', NULL, NULL),
(3000, NULL, 344, '2026-06-05 19:15:41', NULL, NULL),
(3001, 1, 339, '2026-06-05 19:18:37', NULL, NULL),
(3002, 1, 339, '2026-06-05 19:18:38', NULL, NULL),
(3003, 1, 339, '2026-06-05 19:18:38', NULL, NULL),
(3004, 1, 339, '2026-06-05 19:18:38', NULL, NULL),
(3005, 1, 339, '2026-06-05 19:18:39', NULL, NULL),
(3006, 1, 339, '2026-06-05 19:18:39', NULL, NULL),
(3007, 1, 339, '2026-06-05 19:18:40', NULL, NULL),
(3008, 1, 339, '2026-06-05 19:18:40', NULL, NULL),
(3009, 1, 339, '2026-06-05 19:18:40', NULL, NULL),
(3010, 1, 339, '2026-06-05 19:20:21', NULL, NULL),
(3011, 1, 339, '2026-06-05 19:20:22', NULL, NULL),
(3012, 1, 339, '2026-06-05 19:20:22', NULL, NULL),
(3013, 1, 339, '2026-06-05 19:20:23', NULL, NULL),
(3014, 1, 339, '2026-06-05 19:20:23', NULL, NULL),
(3015, 1, 339, '2026-06-05 19:20:23', NULL, NULL),
(3016, 1, 339, '2026-06-05 19:20:23', NULL, NULL),
(3017, 1, 339, '2026-06-05 19:20:23', NULL, NULL),
(3018, 1, 339, '2026-06-05 19:20:28', NULL, NULL),
(3019, 1, 2, '2026-06-05 19:21:00', NULL, NULL),
(3020, 1, 330, '2026-06-05 19:21:02', NULL, NULL),
(3021, 1, 330, '2026-06-05 19:38:43', NULL, NULL),
(3022, 1, 330, '2026-06-05 19:38:48', NULL, NULL),
(3023, 1, 330, '2026-06-05 19:38:50', NULL, NULL),
(3024, 1, 330, '2026-06-05 19:38:52', NULL, NULL),
(3025, 1, 330, '2026-06-05 19:42:44', NULL, NULL),
(3026, 1, 330, '2026-06-05 19:42:54', NULL, NULL),
(3027, 1, 330, '2026-06-05 19:43:04', NULL, NULL),
(3028, 1, 330, '2026-06-05 19:52:53', NULL, NULL),
(3029, 1, 343, '2026-06-05 19:52:56', NULL, NULL),
(3030, 1, 343, '2026-06-05 19:52:57', NULL, NULL),
(3031, 1, 343, '2026-06-05 19:52:57', NULL, NULL),
(3032, 1, 343, '2026-06-05 19:52:57', NULL, NULL),
(3033, 1, 343, '2026-06-05 19:52:57', NULL, NULL),
(3034, 1, 343, '2026-06-05 19:52:57', NULL, NULL),
(3035, 1, 343, '2026-06-05 19:52:58', NULL, NULL),
(3036, 1, 343, '2026-06-05 19:52:58', NULL, NULL),
(3037, 1, 330, '2026-06-05 19:53:19', NULL, NULL),
(3038, 1, 338, '2026-06-05 19:53:22', NULL, NULL),
(3039, 1, 339, '2026-06-05 19:53:23', NULL, NULL),
(3040, 1, 339, '2026-06-05 19:53:24', NULL, NULL),
(3041, 1, 342, '2026-06-05 19:54:00', NULL, NULL),
(3042, 1, 342, '2026-06-05 19:54:21', NULL, NULL),
(3043, 1, 342, '2026-06-05 19:54:54', NULL, NULL),
(3044, 1, 342, '2026-06-05 19:54:55', NULL, NULL),
(3045, 1, 342, '2026-06-05 19:55:01', NULL, NULL),
(3046, 1, 342, '2026-06-05 19:55:03', NULL, NULL),
(3047, 1, 342, '2026-06-05 20:44:13', NULL, NULL),
(3048, 1, 331, '2026-06-05 20:44:18', NULL, NULL),
(3049, 1, 345, '2026-06-05 20:44:20', NULL, NULL),
(3050, 1, 338, '2026-06-05 20:44:25', NULL, NULL),
(3051, 1, 339, '2026-06-05 20:44:27', NULL, NULL),
(3052, 1, 339, '2026-06-05 20:45:02', NULL, NULL),
(3053, 1, 339, '2026-06-05 20:47:11', NULL, NULL),
(3054, 1, 2, '2026-06-05 20:47:16', NULL, NULL),
(3055, 1, 340, '2026-06-05 20:47:35', NULL, NULL),
(3056, 1, 340, '2026-06-05 20:47:40', NULL, NULL),
(3057, 1, 329, '2026-06-05 20:47:42', NULL, NULL),
(3058, 1, 340, '2026-06-05 20:47:44', NULL, NULL),
(3059, 1, 329, '2026-06-05 20:47:45', NULL, NULL),
(3060, 1, 342, '2026-06-05 20:47:57', NULL, NULL),
(3061, 1, 342, '2026-06-05 20:48:00', NULL, NULL),
(3062, 1, 342, '2026-06-05 20:48:03', NULL, NULL),
(3063, 1, 342, '2026-06-05 20:49:11', NULL, NULL),
(3064, 1, 342, '2026-06-05 20:49:13', NULL, NULL),
(3065, 1, 342, '2026-06-05 21:01:55', NULL, NULL),
(3066, 1, 342, '2026-06-05 21:02:08', NULL, NULL),
(3067, 1, 342, '2026-06-05 21:02:18', NULL, NULL),
(3068, 1, 342, '2026-06-05 21:02:21', NULL, NULL),
(3069, 1, 342, '2026-06-05 21:22:01', NULL, NULL),
(3070, 1, 342, '2026-06-05 21:22:13', NULL, NULL),
(3071, 1, 342, '2026-06-05 21:22:15', NULL, NULL),
(3072, 1, 342, '2026-06-05 21:23:38', NULL, NULL),
(3073, 1, 342, '2026-06-05 21:23:41', NULL, NULL),
(3074, 1, 329, '2026-06-05 21:23:47', NULL, NULL),
(3075, 1, 329, '2026-06-05 21:24:07', NULL, NULL),
(3076, 1, 329, '2026-06-05 21:24:08', NULL, NULL),
(3077, 1, 342, '2026-06-05 21:24:13', NULL, NULL),
(3078, 1, 342, '2026-06-05 21:33:20', NULL, NULL),
(3079, 1, 342, '2026-06-05 21:33:32', NULL, NULL),
(3080, 1, 342, '2026-06-05 21:37:36', NULL, NULL),
(3081, 1, 330, '2026-06-05 21:37:40', NULL, NULL),
(3082, 1, 342, '2026-06-05 21:37:41', NULL, NULL);
INSERT INTO `ot_clicks` (`id`, `user_id`, `page_id`, `created_at`, `deleted_at`, `updated_by`) VALUES
(3083, 1, 338, '2026-06-05 21:37:43', NULL, NULL),
(3084, 1, 339, '2026-06-05 21:37:45', NULL, NULL),
(3085, NULL, 1, '2026-06-15 20:17:27', NULL, NULL),
(3086, 1, 2, '2026-06-15 20:17:44', NULL, NULL),
(3087, 1, 340, '2026-06-15 20:18:11', NULL, NULL),
(3088, 1, 342, '2026-06-15 20:18:14', NULL, NULL),
(3089, 1, 342, '2026-06-15 20:18:19', NULL, NULL),
(3090, 1, 333, '2026-06-15 20:19:21', NULL, NULL),
(3091, 1, 334, '2026-06-15 20:19:44', NULL, NULL),
(3092, 1, 330, '2026-06-15 20:20:23', NULL, NULL),
(3093, 1, 336, '2026-06-15 20:20:25', NULL, NULL),
(3094, 1, 342, '2026-06-15 20:20:31', NULL, NULL),
(3095, 1, 331, '2026-06-15 20:20:36', NULL, NULL),
(3096, 1, 335, '2026-06-15 20:20:43', NULL, NULL),
(3097, 1, 346, '2026-06-15 20:20:56', NULL, NULL),
(3098, NULL, 1, '2026-06-16 15:29:51', NULL, NULL),
(3099, 1, 2, '2026-06-16 15:30:02', NULL, NULL),
(3100, 1, 336, '2026-06-16 15:30:06', NULL, NULL),
(3101, 1, 335, '2026-06-16 15:30:14', NULL, NULL),
(3102, 1, 333, '2026-06-16 15:30:25', NULL, NULL),
(3103, 1, 347, '2026-06-16 15:30:40', NULL, NULL),
(3104, 1, 347, '2026-06-16 15:33:19', NULL, NULL),
(3105, 1, 2, '2026-06-16 15:33:21', NULL, NULL),
(3106, 1, 333, '2026-06-16 15:33:28', NULL, NULL),
(3107, 1, 347, '2026-06-16 15:33:40', NULL, NULL),
(3108, 1, 2, '2026-06-16 15:33:41', NULL, NULL),
(3109, NULL, 1, '2026-06-17 20:37:02', NULL, NULL),
(3110, 1, 2, '2026-06-17 20:37:19', NULL, NULL),
(3111, 1, 335, '2026-06-17 20:37:23', NULL, NULL),
(3112, NULL, 1, '2026-06-18 20:09:23', NULL, NULL),
(3113, 1, 2, '2026-06-18 20:09:33', NULL, NULL),
(3114, NULL, 1, '2026-06-18 20:15:04', NULL, NULL),
(3115, NULL, 1, '2026-06-18 20:15:48', NULL, NULL),
(3116, 1, 2, '2026-06-18 20:16:13', NULL, NULL),
(3117, 1, 342, '2026-06-18 20:16:50', NULL, NULL),
(3118, 1, 329, '2026-06-18 20:16:54', NULL, NULL),
(3119, 1, 342, '2026-06-18 20:16:57', NULL, NULL),
(3120, 1, 2, '2026-06-18 20:16:57', NULL, NULL),
(3121, 1, 330, '2026-06-18 20:16:59', NULL, NULL),
(3122, 1, 333, '2026-06-18 20:17:13', NULL, NULL),
(3123, NULL, 1, '2026-06-21 21:17:41', NULL, NULL),
(3124, NULL, 1, '2026-06-21 21:18:28', NULL, NULL),
(3125, 1, 2, '2026-06-21 21:18:34', NULL, NULL),
(3126, 1, 340, '2026-06-21 21:18:38', NULL, NULL),
(3127, 1, 341, '2026-06-21 21:18:43', NULL, NULL),
(3128, 1, 348, '2026-06-21 22:23:56', NULL, NULL),
(3129, NULL, 1, '2026-06-22 21:06:32', NULL, NULL),
(3130, 1, 2, '2026-06-22 21:07:26', NULL, NULL),
(3131, 1, 340, '2026-06-22 21:07:40', NULL, NULL),
(3132, 1, 340, '2026-06-22 21:12:07', NULL, NULL),
(3133, 1, 329, '2026-06-22 21:16:02', NULL, NULL),
(3134, 1, 329, '2026-06-22 21:27:16', NULL, NULL),
(3135, 1, 336, '2026-06-22 21:27:19', NULL, NULL),
(3136, 1, 331, '2026-06-22 21:27:21', NULL, NULL),
(3137, 1, 329, '2026-06-22 21:27:25', NULL, NULL),
(3138, 1, 330, '2026-06-22 21:27:29', NULL, NULL),
(3139, 1, 336, '2026-06-22 21:27:33', NULL, NULL),
(3140, 1, 342, '2026-06-22 21:27:38', NULL, NULL),
(3141, 1, 340, '2026-06-22 21:27:42', NULL, NULL),
(3142, 1, 330, '2026-06-22 21:28:04', NULL, NULL),
(3143, 1, 333, '2026-06-22 21:28:12', NULL, NULL),
(3144, 1, 333, '2026-06-22 21:37:06', NULL, NULL),
(3145, 1, 334, '2026-06-22 21:37:15', NULL, NULL),
(3146, 1, 333, '2026-06-22 21:37:18', NULL, NULL),
(3147, 1, 333, '2026-06-22 21:39:31', NULL, NULL),
(3148, 1, 334, '2026-06-22 21:43:31', NULL, NULL),
(3149, 1, 334, '2026-06-22 21:56:23', NULL, NULL),
(3150, 1, 333, '2026-06-22 21:56:27', NULL, NULL),
(3151, 1, 334, '2026-06-22 21:56:35', NULL, NULL),
(3152, NULL, 1, '2026-06-23 12:32:08', NULL, NULL),
(3153, 1, 2, '2026-06-23 12:32:19', NULL, NULL),
(3154, 1, 333, '2026-06-23 12:43:07', NULL, NULL),
(3155, NULL, 1, '2026-06-23 15:12:07', NULL, NULL),
(3156, 1, 2, '2026-06-23 15:12:18', NULL, NULL),
(3157, 1, 335, '2026-06-23 15:12:26', NULL, NULL),
(3158, 1, 333, '2026-06-23 15:50:28', NULL, NULL),
(3159, NULL, 332, '2026-06-23 19:40:17', NULL, NULL),
(3160, NULL, 332, '2026-06-23 19:40:18', NULL, NULL),
(3161, NULL, 1, '2026-06-23 19:40:21', NULL, NULL),
(3162, 1, 2, '2026-06-23 19:40:31', NULL, NULL),
(3163, 1, 340, '2026-06-23 19:40:37', NULL, NULL),
(3164, 1, 333, '2026-06-23 19:40:50', NULL, NULL),
(3165, 1, 334, '2026-06-23 19:41:28', NULL, NULL),
(3166, 1, 334, '2026-06-23 19:45:28', NULL, NULL),
(3167, 1, 340, '2026-06-23 20:21:05', NULL, NULL),
(3168, 1, 329, '2026-06-23 20:38:58', NULL, NULL),
(3169, 1, 333, '2026-06-23 20:39:06', NULL, NULL),
(3170, 1, 334, '2026-06-23 21:11:51', NULL, NULL),
(3171, 1, 334, '2026-06-23 21:13:32', NULL, NULL),
(3172, 1, 334, '2026-06-23 21:28:38', NULL, NULL),
(3173, 1, 334, '2026-06-23 21:48:31', NULL, NULL),
(3174, 1, 333, '2026-06-23 21:48:35', NULL, NULL),
(3175, 1, 334, '2026-06-23 21:48:56', NULL, NULL),
(3176, 1, 306, '2026-06-23 21:49:58', NULL, NULL),
(3177, 1, 308, '2026-06-23 21:49:58', NULL, NULL),
(3178, 1, 6, '2026-06-23 21:49:59', NULL, NULL),
(3179, 1, 5, '2026-06-23 21:49:59', NULL, NULL),
(3180, 1, 279, '2026-06-23 21:49:59', NULL, NULL),
(3181, 1, 325, '2026-06-23 21:50:02', NULL, NULL),
(3182, 1, 6, '2026-06-23 21:50:02', NULL, NULL),
(3183, 1, 5, '2026-06-23 21:50:02', NULL, NULL),
(3184, 1, 297, '2026-06-23 21:50:02', NULL, NULL),
(3185, 1, 326, '2026-06-23 21:50:17', NULL, NULL),
(3186, 1, 6, '2026-06-23 21:50:17', NULL, NULL),
(3187, 1, 5, '2026-06-23 21:50:17', NULL, NULL),
(3188, 1, 274, '2026-06-23 21:50:17', NULL, NULL),
(3189, 1, 296, '2026-06-23 21:50:17', NULL, NULL),
(3190, 1, 2, '2026-06-23 21:50:50', NULL, NULL),
(3191, 1, 335, '2026-06-23 21:50:54', NULL, NULL),
(3192, 1, 333, '2026-06-23 21:51:02', NULL, NULL),
(3193, 1, 334, '2026-06-23 21:51:21', NULL, NULL),
(3194, 1, 349, '2026-06-23 21:51:25', NULL, NULL),
(3195, NULL, 1, '2026-06-24 20:09:15', NULL, NULL),
(3196, 1, 2, '2026-06-24 20:09:26', NULL, NULL),
(3197, 1, 342, '2026-06-24 20:10:22', NULL, NULL),
(3198, 1, 329, '2026-06-24 20:10:29', NULL, NULL),
(3199, 1, 342, '2026-06-24 20:10:34', NULL, NULL),
(3200, 1, 342, '2026-06-24 20:11:03', NULL, NULL),
(3201, 1, 2, '2026-06-24 20:11:12', NULL, NULL),
(3202, 1, 350, '2026-06-24 20:11:45', NULL, NULL),
(3203, 1, 351, '2026-06-24 20:11:45', NULL, NULL),
(3204, 1, 2, '2026-06-24 20:11:53', NULL, NULL),
(3205, 1, 342, '2026-06-24 20:36:20', NULL, NULL),
(3206, 1, 2, '2026-06-24 20:36:26', NULL, NULL),
(3207, 1, 330, '2026-06-24 20:36:28', NULL, NULL),
(3208, 1, 2, '2026-06-24 20:37:40', NULL, NULL),
(3209, 1, 336, '2026-06-24 20:37:42', NULL, NULL),
(3210, 1, 2, '2026-06-24 20:38:23', NULL, NULL),
(3211, 1, 331, '2026-06-24 20:38:25', NULL, NULL),
(3212, 1, 333, '2026-06-24 20:39:03', NULL, NULL),
(3213, 1, 335, '2026-06-24 20:42:42', NULL, NULL),
(3214, 1, 335, '2026-06-24 20:43:26', NULL, NULL),
(3215, NULL, 332, '2026-06-25 13:33:51', NULL, NULL),
(3216, NULL, 1, '2026-06-25 13:38:45', NULL, NULL),
(3217, 1, 1, '2026-06-25 13:38:55', NULL, NULL),
(3218, 1, 2, '2026-06-25 13:39:06', NULL, NULL),
(3219, 1, 336, '2026-06-25 13:41:25', NULL, NULL),
(3220, NULL, 332, '2026-06-25 19:57:44', NULL, NULL),
(3221, NULL, 1, '2026-06-25 19:57:47', NULL, NULL),
(3222, NULL, 352, '2026-06-26 01:35:15', NULL, NULL),
(3223, NULL, 352, '2026-06-26 01:35:21', NULL, NULL),
(3224, NULL, 352, '2026-06-26 01:35:32', NULL, NULL),
(3225, NULL, 352, '2026-06-26 01:35:43', NULL, NULL),
(3226, NULL, 1, '2026-06-27 17:41:10', NULL, NULL),
(3227, NULL, 1, '2026-06-27 17:41:48', NULL, NULL),
(3228, NULL, 1, '2026-07-01 18:28:37', NULL, NULL),
(3229, 1, 2, '2026-07-01 18:28:59', NULL, NULL),
(3230, 1, 2, '2026-07-01 18:39:20', NULL, NULL),
(3231, 1, 333, '2026-07-01 18:39:31', NULL, NULL),
(3232, NULL, 1, '2026-07-02 13:19:09', NULL, NULL),
(3233, 1, 2, '2026-07-02 13:21:02', NULL, NULL),
(3234, 1, 335, '2026-07-02 13:28:17', NULL, NULL),
(3235, 1, 335, '2026-07-02 13:33:52', NULL, NULL),
(3236, 1, 333, '2026-07-02 13:34:13', NULL, NULL),
(3237, 1, 333, '2026-07-02 13:41:29', NULL, NULL),
(3238, 1, 335, '2026-07-02 13:41:33', NULL, NULL),
(3239, 1, 335, '2026-07-02 13:41:36', NULL, NULL),
(3240, 1, 335, '2026-07-02 13:56:33', NULL, NULL),
(3241, 1, 333, '2026-07-02 13:56:39', NULL, NULL),
(3242, 1, 1, '2026-07-02 14:50:19', NULL, NULL),
(3243, 1, 1, '2026-07-02 14:50:45', NULL, NULL),
(3244, 1, 1, '2026-07-02 14:50:54', NULL, NULL),
(3245, 1, 2, '2026-07-02 14:51:32', NULL, NULL),
(3246, 1, 333, '2026-07-02 14:51:57', NULL, NULL),
(3247, 1, 334, '2026-07-02 14:52:21', NULL, NULL),
(3248, NULL, 1, '2026-07-02 17:32:41', NULL, NULL),
(3249, 1, 2, '2026-07-02 17:32:51', NULL, NULL),
(3250, 1, 333, '2026-07-02 17:32:54', NULL, NULL),
(3251, 1, 335, '2026-07-02 17:32:58', NULL, NULL),
(3252, 1, 333, '2026-07-02 17:33:02', NULL, NULL),
(3253, 1, 333, '2026-07-02 17:36:53', NULL, NULL),
(3254, 1, 333, '2026-07-02 17:39:51', NULL, NULL),
(3255, 1, 333, '2026-07-02 17:39:54', NULL, NULL),
(3256, 1, 333, '2026-07-02 17:40:47', NULL, NULL),
(3257, 1, 333, '2026-07-02 18:22:27', NULL, NULL),
(3258, 1, 2, '2026-07-02 18:23:25', NULL, NULL),
(3259, NULL, 1, '2026-07-02 19:27:14', NULL, NULL),
(3260, 1, 2, '2026-07-02 19:27:23', NULL, NULL),
(3261, 1, 340, '2026-07-02 19:27:32', NULL, NULL),
(3262, 1, 342, '2026-07-02 19:27:34', NULL, NULL),
(3263, 1, 330, '2026-07-02 19:27:37', NULL, NULL),
(3264, 1, 336, '2026-07-02 19:27:38', NULL, NULL),
(3265, 1, 331, '2026-07-02 19:27:40', NULL, NULL),
(3266, 1, 333, '2026-07-02 19:27:43', NULL, NULL),
(3267, 1, 333, '2026-07-02 19:34:54', NULL, NULL),
(3268, 1, 335, '2026-07-02 19:39:11', NULL, NULL),
(3269, 1, 353, '2026-07-02 19:39:14', NULL, NULL),
(3270, 1, 338, '2026-07-02 19:39:20', NULL, NULL),
(3271, 1, 340, '2026-07-02 19:39:23', NULL, NULL),
(3272, 1, 342, '2026-07-02 19:39:34', NULL, NULL),
(3273, 1, 354, '2026-07-02 19:39:41', NULL, NULL),
(3274, 1, 342, '2026-07-02 19:39:48', NULL, NULL),
(3275, 1, 342, '2026-07-02 19:39:56', NULL, NULL),
(3276, 1, 355, '2026-07-02 19:40:02', NULL, NULL),
(3277, 1, 356, '2026-07-02 19:40:02', NULL, NULL),
(3278, NULL, 1, '2026-07-02 19:59:13', NULL, NULL),
(3279, 1, 2, '2026-07-02 19:59:28', NULL, NULL),
(3280, 1, 340, '2026-07-02 19:59:47', NULL, NULL),
(3281, 1, 330, '2026-07-02 19:59:54', NULL, NULL),
(3282, 1, 342, '2026-07-02 20:00:06', NULL, NULL),
(3283, 1, 331, '2026-07-02 20:00:10', NULL, NULL),
(3284, 1, 333, '2026-07-02 20:00:13', NULL, NULL),
(3285, 1, 331, '2026-07-02 20:00:35', NULL, NULL),
(3286, 1, 329, '2026-07-02 20:00:39', NULL, NULL),
(3287, 1, 336, '2026-07-02 20:00:46', NULL, NULL),
(3288, 1, 340, '2026-07-02 20:00:55', NULL, NULL),
(3289, 1, 333, '2026-07-02 20:01:22', NULL, NULL),
(3290, 1, 335, '2026-07-02 20:01:25', NULL, NULL),
(3291, NULL, 1, '2026-07-02 20:02:30', NULL, NULL),
(3292, NULL, 1, '2026-07-02 20:02:35', NULL, NULL),
(3293, NULL, 1, '2026-07-07 21:48:24', NULL, NULL),
(3294, NULL, 1, '2026-07-08 20:29:02', NULL, NULL),
(3295, NULL, 1, '2026-07-09 19:54:39', NULL, NULL),
(3296, 1, 2, '2026-07-09 19:55:50', NULL, NULL),
(3297, NULL, 1, '2026-07-10 18:25:32', NULL, NULL),
(3298, 1, 2, '2026-07-10 18:25:43', NULL, NULL),
(3299, 1, 333, '2026-07-10 18:26:08', NULL, NULL),
(3300, 1, 333, '2026-07-10 18:29:33', NULL, NULL),
(3301, 1, 357, '2026-07-10 18:29:44', NULL, NULL),
(3302, 1, 333, '2026-07-10 18:38:54', NULL, NULL),
(3303, 1, 333, '2026-07-10 18:38:55', NULL, NULL),
(3304, 1, 333, '2026-07-10 18:38:56', NULL, NULL),
(3305, 1, 333, '2026-07-10 18:38:56', NULL, NULL),
(3306, 1, 333, '2026-07-10 18:38:57', NULL, NULL),
(3307, 1, 333, '2026-07-10 18:41:17', NULL, NULL),
(3308, 1, 333, '2026-07-10 18:43:47', NULL, NULL),
(3309, 1, 333, '2026-07-10 18:44:15', NULL, NULL),
(3310, 1, 333, '2026-07-10 18:44:15', NULL, NULL),
(3311, 1, 333, '2026-07-10 18:44:16', NULL, NULL),
(3312, 1, 333, '2026-07-10 18:44:16', NULL, NULL),
(3313, 1, 333, '2026-07-10 18:50:12', NULL, NULL),
(3314, 1, 333, '2026-07-10 18:50:12', NULL, NULL),
(3315, 1, 333, '2026-07-10 18:50:13', NULL, NULL),
(3316, 1, 333, '2026-07-10 18:50:13', NULL, NULL),
(3317, 1, 333, '2026-07-10 18:50:14', NULL, NULL),
(3318, 1, 333, '2026-07-10 18:50:14', NULL, NULL),
(3319, 1, 333, '2026-07-10 18:50:15', NULL, NULL),
(3320, 1, 333, '2026-07-10 18:50:24', NULL, NULL),
(3321, 1, 333, '2026-07-10 18:50:25', NULL, NULL),
(3322, 1, 333, '2026-07-10 18:50:25', NULL, NULL),
(3323, 1, 333, '2026-07-10 18:50:26', NULL, NULL),
(3324, 1, 333, '2026-07-10 18:50:26', NULL, NULL),
(3325, 1, 2, '2026-07-10 18:50:29', NULL, NULL),
(3326, 1, 333, '2026-07-10 18:50:30', NULL, NULL),
(3327, 1, 333, '2026-07-10 18:50:54', NULL, NULL),
(3328, 1, 333, '2026-07-10 18:50:59', NULL, NULL),
(3329, 1, 333, '2026-07-10 19:10:56', NULL, NULL),
(3330, 1, 2, '2026-07-10 19:22:32', NULL, NULL),
(3331, 1, 333, '2026-07-10 19:22:34', NULL, NULL),
(3332, 1, 2, '2026-07-10 19:22:37', NULL, NULL),
(3333, 1, 333, '2026-07-10 19:22:46', NULL, NULL),
(3334, 1, 2, '2026-07-10 19:23:13', NULL, NULL),
(3335, 1, 338, '2026-07-10 19:23:16', NULL, NULL),
(3336, 1, 333, '2026-07-10 19:23:18', NULL, NULL),
(3337, 1, 333, '2026-07-10 19:27:40', NULL, NULL),
(3338, 1, 333, '2026-07-10 19:32:19', NULL, NULL),
(3339, 1, 333, '2026-07-10 19:33:21', NULL, NULL),
(3340, 1, 333, '2026-07-10 19:34:20', NULL, NULL),
(3341, 1, 333, '2026-07-10 19:35:01', NULL, NULL),
(3342, 1, 330, '2026-07-10 19:35:19', NULL, NULL),
(3343, 1, 333, '2026-07-10 19:35:21', NULL, NULL),
(3344, NULL, 332, '2026-07-11 12:18:33', NULL, NULL),
(3345, NULL, 1, '2026-07-11 12:18:34', NULL, NULL),
(3346, 1, 2, '2026-07-11 12:18:54', NULL, NULL),
(3347, 1, 333, '2026-07-11 12:30:58', NULL, NULL),
(3348, NULL, 332, '2026-07-11 15:22:44', NULL, NULL),
(3349, NULL, 1, '2026-07-11 15:22:45', NULL, NULL),
(3350, 1, 2, '2026-07-11 15:22:55', NULL, NULL),
(3351, 1, 333, '2026-07-11 15:22:58', NULL, NULL),
(3352, NULL, 1, '2026-07-12 14:20:05', NULL, NULL),
(3353, 1, 2, '2026-07-12 14:21:19', NULL, NULL),
(3354, NULL, 332, '2026-07-12 16:29:08', NULL, NULL),
(3355, NULL, 1, '2026-07-12 16:29:10', NULL, NULL),
(3356, 1, 2, '2026-07-12 16:29:17', NULL, NULL),
(3357, 1, 335, '2026-07-12 16:29:22', NULL, NULL),
(3358, 1, 2, '2026-07-12 16:29:36', NULL, NULL),
(3359, 1, 333, '2026-07-12 16:29:45', NULL, NULL),
(3360, 1, 333, '2026-07-12 16:29:56', NULL, NULL),
(3361, 1, 2, '2026-07-12 16:30:00', NULL, NULL),
(3362, 1, 333, '2026-07-12 16:33:50', NULL, NULL),
(3363, 1, 2, '2026-07-12 16:33:52', NULL, NULL),
(3364, 1, 335, '2026-07-12 16:56:46', NULL, NULL),
(3365, 1, 2, '2026-07-12 16:56:49', NULL, NULL),
(3366, 1, 2, '2026-07-12 17:30:18', NULL, NULL),
(3367, 1, 2, '2026-07-12 17:30:23', NULL, NULL),
(3368, 1, 333, '2026-07-12 17:30:30', NULL, NULL),
(3369, 1, 2, '2026-07-12 17:30:32', NULL, NULL),
(3370, 1, 333, '2026-07-12 17:30:48', NULL, NULL),
(3371, 1, 2, '2026-07-12 17:32:12', NULL, NULL),
(3372, 1, 2, '2026-07-12 17:32:47', NULL, NULL),
(3373, 1, 2, '2026-07-12 17:33:05', NULL, NULL),
(3374, 1, 2, '2026-07-12 17:33:11', NULL, NULL),
(3375, 1, 333, '2026-07-12 17:33:17', NULL, NULL),
(3376, 1, 2, '2026-07-12 17:33:20', NULL, NULL),
(3377, 1, 333, '2026-07-12 17:33:26', NULL, NULL),
(3378, 1, 333, '2026-07-12 17:39:24', NULL, NULL),
(3379, 1, 333, '2026-07-12 17:39:26', NULL, NULL),
(3380, 1, 2, '2026-07-12 17:44:17', NULL, NULL),
(3381, 1, 2, '2026-07-12 17:49:51', NULL, NULL),
(3382, 1, 2, '2026-07-12 17:52:44', NULL, NULL),
(3383, 1, 2, '2026-07-12 17:54:36', NULL, NULL),
(3384, 1, 333, '2026-07-12 17:54:41', NULL, NULL),
(3385, 1, 2, '2026-07-12 17:54:49', NULL, NULL),
(3386, 1, 2, '2026-07-12 17:54:50', NULL, NULL),
(3387, 1, 2, '2026-07-12 17:54:52', NULL, NULL),
(3388, NULL, 1, '2026-07-12 20:21:21', NULL, NULL),
(3389, 1, 2, '2026-07-12 20:23:04', NULL, NULL),
(3390, 1, 340, '2026-07-12 20:23:56', NULL, NULL),
(3391, 1, 336, '2026-07-12 20:24:00', NULL, NULL),
(3392, 1, 329, '2026-07-12 20:24:10', NULL, NULL),
(3393, 1, 333, '2026-07-12 20:24:30', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `ot_clicks_history`
--

CREATE TABLE `ot_clicks_history` (
  `id_history` int UNSIGNED NOT NULL,
  `user_id` int DEFAULT NULL,
  `page_id` int NOT NULL,
  `created_at` datetime NOT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `updated_by` int DEFAULT NULL,
  `id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Table structure for table `ot_decoration`
--

CREATE TABLE `ot_decoration` (
  `id` int NOT NULL,
  `kode` varchar(35) NOT NULL,
  `kunci` varchar(35) NOT NULL,
  `img` varchar(255) NOT NULL,
  `icons` varchar(255) NOT NULL,
  `tipe` char(1) NOT NULL,
  `id_theme` int NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `updated_by` int DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `ot_decoration`
--

INSERT INTO `ot_decoration` (`id`, `kode`, `kunci`, `img`, `icons`, `tipe`, `id_theme`, `created_at`, `updated_at`, `updated_by`, `deleted_at`) VALUES
(1, 'faskamar', 'faskamar', 'faskamar.png', '<i class=\"fas fa-bath\"></i>', 'e', 6, NULL, '2024-10-09 17:11:15', 1, NULL),
(2, 'history', 'history', 'history.png', '<i class=\"fas fa-calendar-check\"></i>', 'e', 6, NULL, '2024-10-09 17:11:15', 1, NULL),
(3, 'fashotel', 'fashotel', 'fashotel.png', '<i class=\"fas fa-swimming-pool\"></i>', 'e', 6, NULL, '2024-10-09 17:11:15', 1, NULL),
(4, 'e9_lecturers', 'e9_lecturers', 'e9_lecturers.png', '<i class=\"fas fa-users\"></i>', 'c', 6, NULL, '2026-04-21 08:00:13', 1, NULL),
(5, 'kamar', 'kamar', 'kamar.png', '<i class=\"fas fa-bed\"></i>', 'e', 6, NULL, '2024-10-09 17:11:15', 1, NULL),
(6, 'tipe_kamar', 'tipe_kamar', 'tipe_kamar.png', '<i class=\"fas fa-door-open\"></i>', 'e', 6, NULL, '2024-10-09 17:11:15', 1, NULL),
(7, 'ot_website', 'ot_website', 'ot_website.png', '<i class=\"fas fa-cog\"></i>', 'a', 6, NULL, '2024-10-09 17:30:44', 1, NULL),
(8, 'pesanan', 'pesanan', 'pesanan.png', '<i class=\"fas fa-suitcase-rolling\"></i>', 'f', 6, NULL, '2024-10-09 17:11:15', 1, NULL),
(9, 'users', 'users', 'users.png', '<i class=\"fas fa-address-card\"></i>', 'c', 6, NULL, '2024-10-09 17:34:47', 1, NULL),
(10, 'transaksi', 'transaksi', 'transaksi.png', '<i class=\"far fa-credit-card\"></i>', 'f', 6, NULL, '2024-10-09 17:11:15', 1, NULL),
(11, 'e13_scheduled_classes', 'e13_scheduled_classes', 'e13_scheduled_classes.png', '<i class=\"fas fa-concierge-bell\"></i>', 'f', 6, NULL, '2026-04-21 08:05:52', 1, NULL),
(12, 'ot_decoration', 'ot_decoration', 'ot_decoration.png', '<i class=\"fas fa-snowman\"></i>', 'b', 6, NULL, '2024-10-09 17:28:00', 1, NULL),
(13, 'home', 'home', 'home.png', '<i class=\"fas fa-home\"></i>', 'o', 6, NULL, '2024-10-09 17:11:15', 1, NULL),
(14, 'login', 'login', 'login.png', '<i class=\"fas fa-sign-in-alt\"></i>', 'o', 6, NULL, '2024-10-09 17:11:15', 1, NULL),
(15, 'signup', 'signup', 'signup.png', '<i class=\"fas fa-user-plus\"></i>', 'o', 6, NULL, '2024-10-09 17:11:15', 1, NULL),
(16, 'dashboard', 'dashboard', 'dashboard.png', '<i class=\"fas fa-desktop\"></i>', 'o', 6, NULL, '2024-10-09 17:11:15', 1, NULL),
(17, 'no_level', 'no_level', 'no_level.png', '<i class=\"fas fa-user-slash\"></i>', 'o', 6, NULL, '2024-10-09 17:11:15', 1, NULL),
(19, 'ot_events', 'ot_events', 'ot_events.png', '<i class=\"fas fa-calendar-alt\"></i>', 'b', 6, NULL, '2024-10-09 17:32:16', 1, NULL),
(20, 'ot_licenses', 'ot_licenses', 'ot_licenses.png', '<i class=\"fas fa-check-square\"></i>', 'b', 6, NULL, '2024-10-09 17:31:22', 1, NULL),
(21, 'ot_sosmed', 'ot_sosmed', 'ot_sosmed.png', '<i class=\"fab fa-instagram-square\"></i>', 'b', 6, NULL, '2024-10-09 17:32:03', 1, NULL),
(22, 'template', 'template', 'template.png', '<i class=\"fas fa-dice-d6\"></i>', 'o', 6, NULL, '2024-10-09 17:11:15', 1, NULL),
(23, '404', '404', '404.png', '<i class=\"far fa-times-circle\"></i>', 'o', 6, NULL, '2024-10-09 17:11:15', 1, NULL),
(24, 'ot_themes', 'ot_themes', 'ot_themes.png', '<i class=\"fas fa-umbrella-beach\"></i>', 'b', 6, NULL, '2024-10-09 17:31:40', 1, NULL),
(25, 'migrations', 'migrations', 'migrations.png', '<i class=\"fas fa-database\"></i>', 'b', 6, NULL, '2024-10-09 17:11:15', 1, NULL),
(26, 'failed_jobs', 'failed_jobs', 'failed_jobs.png', '<i class=\"far fa-frown\"></i>', 'b', 6, NULL, '2024-10-09 17:11:15', 1, NULL),
(27, 'ot_notif_type', 'ot_notif_type', 'ot_notif_type.png', '<i class=\"fas fa-flag\"></i>', 'b', 6, NULL, '2024-10-09 17:30:05', 1, NULL),
(28, 'ot_notifications', 'ot_notifications', 'ot_notifications.png', '<i class=\"fas fa-bell\"></i>', 'b', 6, NULL, '2024-10-09 17:29:40', 1, NULL),
(29, 'personal_access_tokens', 'personal_access_tokens', 'personal_access_tokens.png', '<i class=\"fas fa-key\"></i>', 'd', 6, NULL, '2024-10-09 17:11:15', 1, NULL),
(30, 'password_resets', 'password_resets', 'password_resets.png', '<i class=\"fas fa-unlock-alt\"></i>', 'b', 6, NULL, '2024-10-09 17:11:15', 1, NULL),
(31, 'login_histories', 'login_histories', 'login_histories.png', '<i class=\"fas fa-laptop-house\"></i>', 'd', 6, NULL, '2024-10-09 17:11:15', 1, NULL),
(35, 'invalid', 'invalid', 'invalid.png', '<i class=\"fas fa-ban\"></i>', 'a', 6, NULL, '2024-10-09 17:11:15', 1, NULL),
(37, 'e8_semesters', 'e8_semesters', 'e8_semesters.png', '<i class=\"fas fa-chalkboard-teacher\"></i>', 'b', 6, NULL, '2026-04-21 07:57:24', 1, NULL),
(38, 'no_data', 'no_data', 'no_data.png', '<i class=\"far fa-folder-open\"></i>', 'o', 6, NULL, '2024-10-09 17:11:15', 1, NULL),
(39, 'e12_course_offerings', 'e12_course_offerings', 'e12_course_offerings.png', '<i class=\"fas fa-th-large\"></i>', 'e', 6, NULL, '2026-04-21 08:05:02', 1, NULL),
(40, 'e11_courses', 'e11_courses', 'e11_courses.png', '<i class=\"fas fa-grip-horizontal\"></i>', 'e', 6, NULL, '2026-04-21 08:02:01', 1, NULL),
(41, 'e10_rooms', 'e10_rooms', 'e10_rooms.png', '<i class=\"fas fa-th\"></i>', 'e', 6, NULL, '2026-04-21 08:01:12', 1, NULL),
(42, 'ot_pages', 'ot_pages', 'ot_pages.png', '<i class=\"fas fa-columns\"></i>', 'b', 6, '2024-09-17 18:47:44', '2024-10-09 17:29:13', 1, NULL),
(43, 'ot_clicks', 'ot_clicks', 'ot_clicks.png', '<i class=\"fas fa-hand-pointer\"></i>', 'd', 6, '2024-09-17 18:48:45', '2024-10-09 17:28:32', 1, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `ot_decoration_history`
--

CREATE TABLE `ot_decoration_history` (
  `id_history` int UNSIGNED NOT NULL,
  `kode` varchar(35) NOT NULL,
  `kunci` varchar(35) NOT NULL,
  `img` varchar(255) NOT NULL,
  `icons` varchar(255) NOT NULL,
  `tipe` char(1) NOT NULL,
  `id_theme` int NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `updated_by` int DEFAULT NULL,
  `id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `ot_decoration_history`
--

INSERT INTO `ot_decoration_history` (`id_history`, `kode`, `kunci`, `img`, `icons`, `tipe`, `id_theme`, `created_at`, `updated_at`, `deleted_at`, `updated_by`, `id`) VALUES
(1, 'faskamar', 'faskamar', 'faskamar.png', '<i class=\"fas fa-bath\"></i>', 'e', 6, NULL, '2024-10-09 17:01:14', NULL, 1, 1),
(2, 'history', 'history', 'history.png', '<i class=\"fas fa-calendar-check\"></i>', 'e', 6, NULL, '2024-10-09 17:01:14', NULL, 1, 2),
(3, 'fashotel', 'fashotel', 'fashotel.png', '<i class=\"fas fa-swimming-pool\"></i>', 'e', 6, NULL, '2024-10-09 17:01:14', NULL, 1, 3),
(4, 'petugas', 'petugas', 'petugas.png', '<i class=\"fas fa-users\"></i>', 'c', 6, NULL, '2024-10-09 17:01:14', NULL, 1, 4),
(5, 'kamar', 'kamar', 'kamar.png', '<i class=\"fas fa-bed\"></i>', 'e', 6, NULL, '2024-10-09 17:01:14', NULL, 1, 5),
(6, 'tipe_kamar', 'tipe_kamar', 'tipe_kamar.png', '<i class=\"fas fa-door-open\"></i>', 'e', 6, NULL, '2024-10-09 17:01:14', NULL, 1, 6),
(7, 'pengaturan', 'pengaturan', 'pengaturan.png', '<i class=\"fas fa-cog\"></i>', 'a', 6, NULL, '2024-10-09 17:01:14', NULL, 1, 7),
(8, 'pesanan', 'pesanan', 'pesanan.png', '<i class=\"fas fa-suitcase-rolling\"></i>', 'f', 6, NULL, '2024-10-09 17:01:14', NULL, 1, 8),
(9, 'user', 'user', 'user.png', '<i class=\"fas fa-address-card\"></i>', 'c', 6, NULL, '2024-10-09 17:01:14', NULL, 1, 9),
(10, 'transaksi', 'transaksi', 'transaksi.png', '<i class=\"far fa-credit-card\"></i>', 'f', 6, NULL, '2024-10-09 17:01:14', NULL, 1, 10),
(11, 'operations', 'operations', 'operations.png', '<i class=\"fas fa-concierge-bell\"></i>', 'f', 6, NULL, '2024-10-09 17:01:14', NULL, 1, 11),
(12, 'decoration', 'decoration', 'decoration.png', '<i class=\"fas fa-snowman\"></i>', 'b', 6, NULL, '2024-10-09 17:01:14', NULL, 1, 12),
(13, 'home', 'home', 'home.png', '<i class=\"fas fa-home\"></i>', 'o', 6, NULL, '2024-10-09 17:01:14', NULL, 1, 13),
(14, 'login', 'login', 'login.png', '<i class=\"fas fa-sign-in-alt\"></i>', 'o', 6, NULL, '2024-10-09 17:01:14', NULL, 1, 14),
(15, 'signup', 'signup', 'signup.png', '<i class=\"fas fa-user-plus\"></i>', 'o', 6, NULL, '2024-10-09 17:01:14', NULL, 1, 15),
(16, 'dashboard', 'dashboard', 'dashboard.png', '<i class=\"fas fa-desktop\"></i>', 'o', 6, NULL, '2024-10-09 17:01:14', NULL, 1, 16),
(17, 'no_level', 'no_level', 'no_level.png', '<i class=\"fas fa-user-slash\"></i>', 'o', 6, NULL, '2024-10-09 17:01:14', NULL, 1, 17),
(18, 'events', 'events', 'events.png', '<i class=\"fas fa-calendar-alt\"></i>', 'b', 6, NULL, '2024-10-09 17:01:14', NULL, 1, 19),
(19, 'website_licenses', 'website_licenses', 'website_licenses.png', '<i class=\"fas fa-check-square\"></i>', 'b', 6, NULL, '2024-10-09 17:01:14', NULL, 1, 20),
(20, 'website_sosmed', 'website_sosmed', 'website_sosmed.png', '<i class=\"fab fa-instagram-square\"></i>', 'b', 6, NULL, '2024-10-09 17:01:14', NULL, 1, 21),
(21, 'template', 'template', 'template.png', '<i class=\"fas fa-dice-d6\"></i>', 'o', 6, NULL, '2024-10-09 17:01:14', NULL, 1, 22),
(22, '404', '404', '404.png', '<i class=\"far fa-times-circle\"></i>', 'o', 6, NULL, '2024-10-09 17:01:14', NULL, 1, 23),
(23, 'website_themes', 'website_themes', 'website_themes.png', '<i class=\"fas fa-umbrella-beach\"></i>', 'b', 6, NULL, '2024-10-09 17:01:14', NULL, 1, 24),
(24, 'migrations', 'migrations', 'migrations.png', '<i class=\"fas fa-database\"></i>', 'b', 6, NULL, '2024-10-09 17:01:14', NULL, 1, 25),
(25, 'failed_jobs', 'failed_jobs', 'failed_jobs.png', '<i class=\"far fa-frown\"></i>', 'b', 6, NULL, '2024-10-09 17:01:14', NULL, 1, 26),
(26, 'website_notif_type', 'website_notif_type', 'website_notif_type.png', '<i class=\"fas fa-flag\"></i>', 'b', 6, NULL, '2024-10-09 17:01:14', NULL, 1, 27),
(27, 'website_notifications', 'website_notifications', 'website_notifications.png', '<i class=\"fas fa-bell\"></i>', 'b', 6, NULL, '2024-10-09 17:01:14', NULL, 1, 28),
(28, 'personal_access_tokens', 'personal_access_tokens', 'personal_access_tokens.png', '<i class=\"fas fa-key\"></i>', 'd', 6, NULL, '2024-10-09 17:01:14', NULL, 1, 29),
(29, 'password_resets', 'password_resets', 'password_resets.png', '<i class=\"fas fa-unlock-alt\"></i>', 'b', 6, NULL, '2024-10-09 17:01:14', NULL, 1, 30),
(30, 'login_histories', 'login_histories', 'login_histories.png', '<i class=\"fas fa-laptop-house\"></i>', 'd', 6, NULL, '2024-10-09 17:01:14', NULL, 1, 31),
(31, 'invalid', 'invalid', 'invalid.png', '<i class=\"fas fa-ban\"></i>', 'a', 6, NULL, '2024-10-09 17:01:14', NULL, 1, 35),
(32, 'kelas', 'kelas', 'kelas.png', '<i class=\"fas fa-chalkboard-teacher\"></i>', 'b', 6, NULL, '2024-10-09 17:01:14', NULL, 1, 37),
(33, 'no_data', 'no_data', 'no_data.png', '<i class=\"far fa-folder-open\"></i>', 'o', 6, NULL, '2024-10-09 17:01:14', NULL, 1, 38),
(34, 'departments', 'departments', 'departments.png', '<i class=\"fas fa-th-large\"></i>', 'e', 6, NULL, '2024-10-09 17:01:14', NULL, 1, 39),
(35, 'majors', 'majors', 'majors.png', '<i class=\"fas fa-grip-horizontal\"></i>', 'e', 6, NULL, '2024-10-09 17:01:14', NULL, 1, 40),
(36, 'courses', 'courses', 'courses.png', '<i class=\"fas fa-th\"></i>', 'e', 6, NULL, '2024-10-09 17:01:14', NULL, 1, 41),
(37, 'website_pages', 'website_pages', 'website_pages.png', '<i class=\"fas fa-columns\"></i>', 'b', 6, '2024-09-17 18:47:44', '2024-10-09 17:01:14', NULL, 1, 42),
(38, 'website_clicks', 'website_clicks', 'website_clicks.png', '<i class=\"fas fa-hand-pointer\"></i>', 'd', 6, '2024-09-17 18:48:45', '2024-10-09 17:01:14', NULL, 1, 43),
(39, 'decoration', 'decoration', 'decoration.png', '<i class=\"fas fa-snowman\"></i>', 'b', 6, NULL, '2024-10-09 17:11:15', NULL, 1, 12),
(40, 'website_clicks', 'website_clicks', 'website_clicks.png', '<i class=\"fas fa-hand-pointer\"></i>', 'd', 6, '2024-09-17 18:48:45', '2024-10-09 17:11:15', NULL, 1, 43),
(41, 'website_pages', 'website_pages', 'website_pages.png', '<i class=\"fas fa-columns\"></i>', 'b', 6, '2024-09-17 18:47:44', '2024-10-09 17:11:15', NULL, 1, 42),
(42, 'website_notifications', 'website_notifications', 'website_notifications.png', '<i class=\"fas fa-bell\"></i>', 'b', 6, NULL, '2024-10-09 17:11:15', NULL, 1, 28),
(43, 'website_notif_type', 'website_notif_type', 'website_notif_type.png', '<i class=\"fas fa-flag\"></i>', 'b', 6, NULL, '2024-10-09 17:11:15', NULL, 1, 27),
(44, 'pengaturan', 'pengaturan', 'pengaturan.png', '<i class=\"fas fa-cog\"></i>', 'a', 6, NULL, '2024-10-09 17:11:15', NULL, 1, 7),
(45, 'website_licenses', 'website_licenses', 'website_licenses.png', '<i class=\"fas fa-check-square\"></i>', 'b', 6, NULL, '2024-10-09 17:11:15', NULL, 1, 20),
(46, 'website_themes', 'website_themes', 'website_themes.png', '<i class=\"fas fa-umbrella-beach\"></i>', 'b', 6, NULL, '2024-10-09 17:11:15', NULL, 1, 24),
(47, 'website_sosmed', 'website_sosmed', 'website_sosmed.png', '<i class=\"fab fa-instagram-square\"></i>', 'b', 6, NULL, '2024-10-09 17:11:15', NULL, 1, 21),
(48, 'events', 'events', 'events.png', '<i class=\"fas fa-calendar-alt\"></i>', 'b', 6, NULL, '2024-10-09 17:11:15', NULL, 1, 19),
(49, 'user', 'user', 'user.png', '<i class=\"fas fa-address-card\"></i>', 'c', 6, NULL, '2024-10-09 17:11:15', NULL, 1, 9),
(50, 'kelas', 'kelas', 'kelas.png', '<i class=\"fas fa-chalkboard-teacher\"></i>', 'b', 6, NULL, '2024-10-09 17:11:15', NULL, 1, 37),
(51, 'e8_semesters', 'e8_semesters', 'e8_semesters.png', '<i class=\"fas fa-chalkboard-teacher\"></i>', 'b', 6, NULL, '2026-04-21 07:56:50', NULL, 1, 37),
(52, 'petugas', 'petugas', 'petugas.png', '<i class=\"fas fa-users\"></i>', 'c', 6, NULL, '2024-10-09 17:11:15', NULL, 1, 4),
(53, 'courses', 'courses', 'courses.png', '<i class=\"fas fa-th\"></i>', 'e', 6, NULL, '2024-10-09 17:11:15', NULL, 1, 41),
(54, 'majors', 'majors', 'majors.png', '<i class=\"fas fa-grip-horizontal\"></i>', 'e', 6, NULL, '2024-10-09 17:11:15', NULL, 1, 40),
(55, 'departments', 'departments', 'departments.png', '<i class=\"fas fa-th-large\"></i>', 'e', 6, NULL, '2024-10-09 17:11:15', NULL, 1, 39),
(56, 'operations', 'operations', 'operations.png', '<i class=\"fas fa-concierge-bell\"></i>', 'f', 6, NULL, '2024-10-09 17:11:15', NULL, 1, 11);

-- --------------------------------------------------------

--
-- Table structure for table `ot_events`
--

CREATE TABLE `ot_events` (
  `id` int NOT NULL,
  `nama` varchar(35) NOT NULL,
  `slogan` varchar(255) NOT NULL,
  `img` text NOT NULL,
  `keterangan` text NOT NULL,
  `status` varchar(25) NOT NULL,
  `id_theme` int NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `updated_by` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `ot_events`
--

INSERT INTO `ot_events` (`id`, `nama`, `slogan`, `img`, `keterangan`, `status`, `id_theme`, `created_at`, `updated_at`, `deleted_at`, `updated_by`) VALUES
(1, 'Birthday Party 2', 'Rayakan Ulang Tahun Anda dengan Kecemerlangan yang Menggetarkan!', 'Birthday_Party_2.jpg', '<p>Pulang hari, tersenyum di HOTEL HEBAT. Di sana, mimpi-mimpi dihargai, dan momen-momen dijadikan berharga. Di antara dekorasi kamar yang dipenuhi cinta dan kue ulang tahun yang menggoda, Anda merasa disambut dengan hangat oleh keluarga yang baru ditemukan. Saat Anda berendam dalam kebahagiaan, tak ada lagi ruang untuk kekhawatiran. Di HOTEL HEBAT, kami memahami arti sejati dari perayaan, dan dengan setiap sentuhan, kami berjanji untuk merangkul hati Anda.</p>\r\n', 'aktif', 1, NULL, NULL, NULL, NULL),
(2, 'Gerhana Matahari', 'Saksikan Keajaiban Langit dengan Gemerlap Kecemerlangan di HOTEL HEBAT!', 'Gerhana_Matahari.jpg', '<p>Saksikan keajaiban gerhana matahari di HOTEL HEBAT! Dengan lokasi yang sempurna untuk menikmati pemandangan langit yang memukau, kami siap memberikan pengalaman tak terlupakan saat Anda menyaksikan fenomena alam yang langka ini. Bergabunglah dengan kami untuk momen yang menggetarkan hati ini!</p>\r\n', 'aktif', 1, NULL, NULL, NULL, NULL),
(3, 'Anniversary 1 tahun', 'Selamat Anniversary', 'Anniversary_1_tahun.jpg', '<p>Selamat anniversary HOTEL HEBAT.</p>\r\n', 'nonaktif', 1, NULL, NULL, NULL, NULL),
(4, 'Launching Levato', 'Levato: Solusi Terdepan untuk Memulai Bisnis Anda!', 'Launching_Levato.png', '<p>Sambut peluncuran website baru Levato dengan antusias!</p>\r\n\r\n<p>Kami hadir dengan tampilan baru yang lebih segar dan fitur-fitur inovatif yang akan membantu Anda memulai bisnis Anda dengan mudah.</p>\r\n\r\n<p>Dapatkan akses langsung ke layanan pembuatan izin usaha yang praktis dan cepat, serta panduan lengkap untuk mengurus bisnis Anda dengan lancar.</p>\r\n\r\n<p>Bersama Levato, Anda tidak hanya memulai bisnis, tapi juga mengawali perjalanan menuju kesuksesan yang lebih besar! Jangan lewatkan peluncuran istimewa ini dan jadilah bagian dari revolusi bisnis!</p>\r\n', 'aktif', 3, NULL, NULL, NULL, NULL),
(5, 'Hari UMKM Nasional - 12 Agt', 'Selamat UMKM Nasional', 'Hari_UMKM_Nasional_-_12_Agt.jpg', '<p>Hari UMKM Nasional adalah momen istimewa di mana kita merayakan peran penting Usaha Mikro, Kecil, dan Menengah (UMKM) dalam perekonomian Indonesia. Sebagai tonggak yang menghargai kerja keras, inovasi, dan ketahanan ekonomi lokal, Hari UMKM Nasional adalah kesempatan bagi kita semua untuk mengapresiasi kontribusi UMKM dalam memajukan ekonomi negara dan meningkatkan kesejahteraan masyarakat.</p>\r\n', 'aktif', 3, NULL, NULL, NULL, NULL),
(6, 'Update Terbaru', 'Nikmati Update Terbaru, kini dengan banyak fitur!', 'Update_Terbaru.jpg', '<p>???? <strong>New Features:</strong></p>\r\n\r\n<ul>\r\n	<li><strong>Feature 1:</strong> We&#39;ve added [new feature] to enhance your experience. Now you can [describe what the feature does and how it benefits the user].</li>\r\n	<li><strong>Feature 2:</strong> Enjoy [another new feature] which allows you to [brief description of the feature and its advantages].</li>\r\n</ul>\r\n\r\n<p>???? <strong>Improvements:</strong></p>\r\n\r\n<ul>\r\n	<li><strong>Performance Boost:</strong> We&#39;ve optimized the app&#39;s performance for a smoother and faster experience.</li>\r\n	<li><strong>UI Enhancements:</strong> Enjoy a cleaner and more intuitive interface with our latest design updates.</li>\r\n	<li><strong>Better Notifications:</strong> Stay informed with our improved notification system, ensuring you never miss an important update.</li>\r\n</ul>\r\n\r\n<p>???? <strong>Bug Fixes:</strong></p>\r\n\r\n<ul>\r\n	<li>We&#39;ve squashed several bugs to improve overall stability and performance. Thank you for your feedback and patience!</li>\r\n</ul>\r\n\r\n<p>???? <strong>General Updates:</strong></p>\r\n\r\n<ul>\r\n	<li>Updated to support the latest version of [OS/Platform], ensuring compatibility and leveraging new system features.</li>\r\n	<li>Minor tweaks and adjustments for an even better user experience.</li>\r\n</ul>\r\n\r\n<p>Thank you for using [App Name]! We&#39;re committed to continuously improving your experience. If you have any feedback or suggestions, please don&#39;t hesitate to reach out to us at [support/contact information].</p>\r\n', 'aktif', 6, NULL, '2024-09-18 16:03:28', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `ot_events_history`
--

CREATE TABLE `ot_events_history` (
  `id_history` int UNSIGNED NOT NULL,
  `id` int NOT NULL,
  `nama` varchar(35) NOT NULL,
  `slogan` varchar(255) NOT NULL,
  `img` text NOT NULL,
  `keterangan` text NOT NULL,
  `status` varchar(25) NOT NULL,
  `id_theme` int NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `updated_by` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Table structure for table `ot_gallery`
--

CREATE TABLE `ot_gallery` (
  `id` int NOT NULL,
  `img` varchar(255) NOT NULL,
  `keterangan` text NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `updated_by` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `ot_gallery`
--

INSERT INTO `ot_gallery` (`id`, `img`, `keterangan`, `created_at`, `updated_at`, `deleted_at`, `updated_by`) VALUES
(1, 'Lomba_Game.png', 'Lomba Game', NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `ot_licenses`
--

CREATE TABLE `ot_licenses` (
  `id` int NOT NULL,
  `nama` varchar(50) NOT NULL,
  `konten` text NOT NULL,
  `img` text NOT NULL,
  `link` varchar(255) NOT NULL,
  `status` varchar(10) NOT NULL,
  `id_theme` int NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `updated_by` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `ot_licenses`
--

INSERT INTO `ot_licenses` (`id`, `nama`, `konten`, `img`, `link`, `status`, `id_theme`, `created_at`, `updated_at`, `deleted_at`, `updated_by`) VALUES
(8, 'CC BY 4.0', '<p>You are free to:<br />\r\n1.&nbsp;Share &mdash; copy and redistribute the material in any medium or format for any purpose, even commercially.<br />\r\n2.&nbsp;Adapt &mdash; remix, transform, and build upon the material for any purpose, even commercially. The licensor cannot revoke these freedoms as long as you follow the license terms.</p>\r\n\r\n<p>Under the following terms:<br />\r\n1.&nbsp;Attribution &mdash; You must give appropriate credit, provide a link to the license, and indicate if changes were made. You may do so in any reasonable manner, but not in any way that suggests the licensor endorses you or your use.<br />\r\n2.&nbsp;No additional restrictions &mdash; You may not apply legal terms or technological measures that legally restrict others from doing anything the license permits.</p>\r\n', 'by.png', 'https://creativecommons.org/licenses/by/4.0/', 'mati', 6, NULL, NULL, NULL, NULL),
(9, 'CC BY-SA 4.0', '<p>You are free to:<br />\r\n1.&nbsp;Share &mdash; copy and redistribute the material in any medium or format for any purpose, even commercially.<br />\r\n2. Adapt &mdash; remix, transform, and build upon the material for any purpose, even commercially. The licensor cannot revoke these freedoms as long as you follow the license terms.</p>\r\n\r\n<p>Under the following terms:<br />\r\n1. Attribution &mdash; You must give appropriate credit , provide a link to the license, and indicate if changes were made . You may do so in any reasonable manner, but not in any way that suggests the licensor endorses you or your use.<br />\r\n2.&nbsp;ShareAlike &mdash; If you remix, transform, or build upon the material, you must distribute your contributions under the same license as the original.<br />\r\n3.&nbsp;No additional restrictions &mdash; You may not apply legal terms or technological measures that legally restrict others from doing anything the license permits.</p>\r\n', 'by-sa.png', 'https://creativecommons.org/licenses/by-sa/4.0/', 'mati', 6, NULL, NULL, NULL, NULL),
(10, 'CC BY-NC 4.0', '<p>You are free to:<br />\r\n1. Share &mdash; copy and redistribute the material in any medium or format<br />\r\n2.&nbsp;Adapt &mdash; remix, transform, and build upon the material The licensor cannot revoke these freedoms as long as you follow the license terms.</p>\r\n\r\n<p>Under the following terms:<br />\r\n1.&nbsp;Attribution &mdash; You must give appropriate credit , provide a link to the license, and indicate if changes were made . You may do so in any reasonable manner, but not in any way that suggests the licensor endorses you or your use.<br />\r\n2.&nbsp;NonCommercial &mdash; You may not use the material for commercial purposes .<br />\r\n3.&nbsp;No additional restrictions &mdash; You may not apply legal terms or technological measures that legally restrict others from doing anything the license permits.</p>\r\n', 'by-nc.png', 'https://creativecommons.org/licenses/by-nc/4.0/', 'mati', 6, NULL, NULL, NULL, NULL),
(11, 'CC BY-NC-SA 4.0', '<p>You are free to:<br />\r\n1.&nbsp;Share &mdash; copy and redistribute the material in any medium or format<br />\r\n2.&nbsp;Adapt &mdash; remix, transform, and build upon the material The licensor cannot revoke these freedoms as long as you follow the license terms.</p>\r\n\r\n<p>Under the following terms:<br />\r\n1.&nbsp;Attribution &mdash; You must give appropriate credit , provide a link to the license, and indicate if changes were made . You may do so in any reasonable manner, but not in any way that suggests the licensor endorses you or your use.<br />\r\n2.&nbsp;NonCommercial &mdash; You may not use the material for commercial purposes .<br />\r\n3.&nbsp;ShareAlike &mdash; If you remix, transform, or build upon the material, you must distribute your contributions under the same license as the original.<br />\r\n4.&nbsp;No additional restrictions &mdash; You may not apply legal terms or technological measures that legally restrict others from doing anything the license permits.</p>\r\n', 'by-nc-sa.png', 'https://creativecommons.org/licenses/by-nc-sa/4.0/', 'aktif', 6, NULL, NULL, NULL, NULL),
(12, 'CC BY-ND 4.0', '<p>You are free to:<br />\r\n1.&nbsp;Share &mdash; copy and redistribute the material in any medium or format for any purpose, even commercially. The licensor cannot revoke these freedoms as long as you follow the license terms.</p>\r\n\r\n<p>Under the following terms:<br />\r\n1.&nbsp;Attribution &mdash; You must give appropriate credit , provide a link to the license, and indicate if changes were made . You may do so in any reasonable manner, but not in any way that suggests the licensor endorses you or your use.<br />\r\n2.&nbsp;NoDerivatives &mdash; If you remix, transform, or build upon the material, you may not distribute the modified material.<br />\r\n3.&nbsp;No additional restrictions &mdash; You may not apply legal terms or technological measures that legally restrict others from doing anything the license permits.</p>\r\n', 'by-nd.png', 'https://creativecommons.org/licenses/by-nd/4.0/', 'mati', 6, NULL, NULL, NULL, NULL),
(13, 'CC BY-NC-ND 4.0', '<p>You are free to:<br />\r\n1. Share &mdash; copy and redistribute the material in any medium or format The licensor cannot revoke these freedoms as long as you follow the license terms.</p>\r\n\r\n<p>Under the following terms:<br />\r\n1.&nbsp;Attribution &mdash; You must give appropriate credit , provide a link to the license, and indicate if changes were made . You may do so in any reasonable manner, but not in any way that suggests the licensor endorses you or your use.<br />\r\n2. NonCommercial &mdash; You may not use the material for commercial purposes.<br />\r\n3. NoDerivatives &mdash; If you remix, transform, or build upon the material, you may not distribute the modified material.<br />\r\n4.&nbsp;No additional restrictions &mdash; You may not apply legal terms or technological measures that legally restrict others from doing anything the license permits.</p>\r\n', 'by-nc-nd.png', 'https://creativecommons.org/licenses/by-nc-nd/4.0/', 'mati', 6, NULL, NULL, NULL, NULL),
(14, 'CC0 1.0', '<p>No Copyright The person who associated a work with this deed has dedicated the work to the public domain by waiving all of his or her rights to the work worldwide under copyright law, including all related and neighboring rights, to the extent allowed by law.</p>\r\n', 'cc-zero.png', 'https://creativecommons.org/publicdomain/zero/1.0/', 'mati', 6, NULL, NULL, NULL, 1);

-- --------------------------------------------------------

--
-- Table structure for table `ot_licenses_history`
--

CREATE TABLE `ot_licenses_history` (
  `id_history` int UNSIGNED NOT NULL,
  `nama` varchar(50) NOT NULL,
  `konten` text NOT NULL,
  `img` text NOT NULL,
  `link` varchar(255) NOT NULL,
  `status` varchar(10) NOT NULL,
  `id_theme` int NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `updated_by` int DEFAULT NULL,
  `id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `ot_licenses_history`
--

INSERT INTO `ot_licenses_history` (`id_history`, `nama`, `konten`, `img`, `link`, `status`, `id_theme`, `created_at`, `updated_at`, `deleted_at`, `updated_by`, `id`) VALUES
(1, 'CC0 1.0', '<p>No Copyright The person who associated a work with this deed has dedicated the work to the public domain by waiving all of his or her rights to the work worldwide under copyright law, including all related and neighboring rights, to the extent allowed by law.</p>\r\n', 'cc-zero.png', 'https://creativecommons.org/publicdomain/zero/1.0/', 'mati', 6, NULL, NULL, NULL, NULL, 0),
(2, 'CC0 1.0', '<p>No Copyright The person who associated a work with this deed has dedicated the work to the public domain by waiving all of his or her rights to the work worldwide under copyright law, including all related and neighboring rights, to the extent allowed by law.</p>\r\n', 'cc-zero.png', 'https://creativecommons.org/publicdomain/zero/1.0/', 'mati', 6, NULL, NULL, '2024-09-23 10:49:53', 1, 0);

-- --------------------------------------------------------

--
-- Table structure for table `ot_notifications`
--

CREATE TABLE `ot_notifications` (
  `id` int NOT NULL,
  `id_user` int NOT NULL,
  `notif_type` varchar(255) NOT NULL,
  `description` text,
  `created_at` datetime NOT NULL,
  `read_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `action_url` text NOT NULL,
  `updated_by` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `ot_notifications`
--

INSERT INTO `ot_notifications` (`id`, `id_user`, `notif_type`, `description`, `created_at`, `read_at`, `deleted_at`, `action_url`, `updated_by`) VALUES
(1, 1, 'action_completed_successfully', 'Data Tema Website berhasil diubah!', '2024-05-09 18:47:13', '2024-05-08 08:03:09', '2024-09-20 17:58:21', '', NULL),
(2, 1, 'action_completed_successfully', 'Data Tema Website berhasil diubah!', '2024-05-09 20:09:28', '2024-05-10 08:03:09', NULL, '', NULL),
(3, 1, 'action_completed_successfully', 'Data Foto berhasil diubah!', '2024-05-09 21:53:56', '2024-06-18 13:07:43', NULL, '', NULL),
(4, 1, 'action_completed_successfully', 'Data Foto berhasil diubah!', '2024-05-09 22:25:21', '2024-05-10 08:03:09', NULL, '', NULL),
(5, 1, 'action_completed_successfully', 'Data ID Event berhasil diubah!', '2024-05-09 23:19:07', '2024-05-10 08:03:09', NULL, '', NULL),
(6, 1, 'action_completed_successfully', 'Data ID Tema berhasil diubah!', '2024-05-09 23:19:52', '2024-05-10 08:03:09', NULL, '', NULL),
(7, 1, 'action_completed_successfully', 'Data ID Tema berhasil diubah!', '2024-05-09 23:21:06', '2024-05-10 08:03:09', NULL, '', NULL),
(8, 1, 'action_completed_successfully', 'Data ID Tema berhasil diubah!', '2024-05-09 23:22:54', '2024-05-10 08:03:09', NULL, '', NULL),
(9, 1, 'action_completed_successfully', 'Data ID Tema berhasil diubah!', '2024-05-09 23:23:46', '2024-05-10 08:03:09', NULL, '', NULL),
(10, 1, 'action_completed_successfully', 'Data ID Tema berhasil diubah!', '2024-05-09 23:26:25', '2024-05-10 08:03:09', NULL, '', NULL),
(11, 1, 'action_completed_successfully', 'Data ID Tema berhasil diubah!', '2024-05-09 23:27:58', '2024-05-10 08:03:09', NULL, '', NULL),
(12, 1, 'action_completed_successfully', 'Data ID Tema berhasil diubah!', '2024-05-09 23:33:01', '2024-05-10 08:03:09', NULL, '', NULL),
(13, 1, 'action_completed_successfully', 'Data ID Event berhasil diubah!', '2024-05-10 07:58:19', '2024-05-10 08:03:09', NULL, '', NULL),
(14, 1, 'action_completed_successfully', 'Data ID Tema berhasil diubah! (Notif ID) = 2', '2024-05-10 10:39:39', '2024-05-10 13:12:56', NULL, '', NULL),
(15, 1, 'action_completed_successfully', 'Data ID Tema berhasil diubah! (Notif ID) = 1', '2024-05-10 10:42:42', '2024-05-10 11:16:37', NULL, '', NULL),
(16, 1, 'action_completed_successfully', 'Data ID Fasilitas Kamar berhasil diubah!', '2024-05-10 11:11:08', '2024-05-10 13:12:49', NULL, '', NULL),
(17, 1, 'action_completed_successfully', 'Data ID Fasilitas Kamar berhasil dihapus! (Notif ID) = ', '2024-05-10 11:12:08', '2024-05-10 12:54:39', NULL, '', NULL),
(18, 1, 'action_completed_successfully', 'Data ID Fasilitas Hotel berhasil dihapus! (ID Fasilitas Hotel) = ', '2024-05-10 13:17:16', '2024-05-10 13:41:03', NULL, '', NULL),
(19, 1, 'action_completed_successfully', 'Data ID Fasilitas Hotel berhasil dihapus! (ID Fasilitas Hotel) = ', '2024-05-10 13:18:22', '2024-05-10 13:41:03', NULL, '', NULL),
(20, 1, 'action_completed_successfully', 'Data ID Fasilitas Hotel berhasil dihapus! (ID Fasilitas Hotel) = 12', '2024-05-10 13:26:56', '2024-05-10 13:41:03', NULL, '', NULL),
(21, 3, 'action_completed_successfully', 'Data Pesanan berhasil disimpan!', '2024-05-10 13:46:16', '2024-06-15 00:14:50', NULL, '', NULL),
(22, 3, 'action_completed_successfully', 'Data Transaksi berhasil disimpan!', '2024-05-10 13:48:15', '2024-06-15 00:14:56', NULL, '', NULL),
(23, 3, 'action_completed_successfully', 'Data Transaksi berhasil disimpan!', '2024-05-10 13:50:08', '2024-05-18 21:46:03', NULL, '', NULL),
(24, 3, 'action_completed_successfully', 'Data Pesanan berhasil diubah! (Pesanan) = 4', '2024-05-10 13:50:08', '2024-05-13 21:14:25', NULL, '', NULL),
(25, 1, 'action_completed_successfully', 'Data Tema Website berhasil disimpan!', '2024-05-10 16:27:40', '2024-05-10 19:55:39', NULL, '', NULL),
(26, 1, 'action_completed_successfully', 'Data Favicon berhasil diubah! (Favicon) = 3', '2024-05-10 16:28:56', '2024-05-10 19:55:39', NULL, '', NULL),
(27, 1, 'action_completed_successfully', 'Data Logo berhasil diubah! (Logo) = 3', '2024-05-10 16:36:41', '2024-05-10 19:55:39', NULL, '', NULL),
(28, 1, 'action_completed_successfully', 'Data Foto berhasil diubah! (ID Tema) = 3', '2024-05-10 16:43:59', '2024-05-10 19:55:39', NULL, '', NULL),
(29, 1, 'action_completed_successfully', 'Data Logo berhasil diubah! (ID Tema) = 3', '2024-05-10 16:44:53', '2024-05-10 19:55:39', NULL, '', NULL),
(30, 1, 'action_completed_successfully', 'Data Tema Website berhasil disimpan!', '2024-05-10 16:45:37', '2024-05-10 19:55:39', NULL, '', NULL),
(31, 1, 'action_completed_successfully', 'Data Favicon berhasil diubah! (ID Tema) = 4', '2024-05-10 16:47:31', '2024-05-10 19:55:39', NULL, '', NULL),
(32, 1, 'action_completed_successfully', 'Data Logo berhasil diubah! (ID Tema) = 4', '2024-05-10 16:47:51', '2024-05-10 19:55:39', NULL, '', NULL),
(33, 1, 'action_completed_successfully', 'Data Foto berhasil diubah! (ID Tema) = 4', '2024-05-10 16:48:04', '2024-05-10 19:55:39', NULL, '', NULL),
(34, 1, 'action_completed_successfully', 'Data Dekorasi Website berhasil diubah! (Dekorasi Website) = 31', '2024-05-10 18:07:07', '2024-05-10 19:55:39', NULL, '', NULL),
(35, 1, 'action_completed_successfully', 'Data Dekorasi Website berhasil diubah! (Dekorasi Website) = 7', '2024-05-10 18:08:35', '2024-05-10 19:55:39', NULL, '', NULL),
(36, 1, 'action_completed_successfully', 'Data Dekorasi Website berhasil diubah! (Dekorasi Website) = 12', '2024-05-10 18:09:10', '2024-05-10 19:55:39', NULL, '', NULL),
(37, 1, 'action_completed_successfully', 'Data Dekorasi Website berhasil diubah! (Dekorasi Website) = 19', '2024-05-10 18:09:35', '2024-05-10 19:55:39', NULL, '', NULL),
(38, 1, 'action_completed_successfully', 'Data Dekorasi Website berhasil diubah! (Dekorasi Website) = 25', '2024-05-10 18:09:52', '2024-05-10 19:55:39', NULL, '', NULL),
(39, 1, 'action_completed_successfully', 'Data Dekorasi Website berhasil diubah! (Dekorasi Website) = 26', '2024-05-10 18:10:40', '2024-05-10 19:55:39', NULL, '', NULL),
(40, 1, 'action_completed_successfully', 'Data Dekorasi Website berhasil diubah! (Dekorasi Website) = 26', '2024-05-10 18:10:59', '2024-05-10 19:55:39', NULL, '', NULL),
(41, 1, 'action_completed_successfully', 'Data Dekorasi Website berhasil diubah! (Dekorasi Website) = 30', '2024-05-10 18:13:08', '2024-05-10 19:55:39', NULL, '', NULL),
(42, 1, 'action_completed_successfully', 'Data Dekorasi Website berhasil diubah! (Dekorasi Website) = 24', '2024-05-10 18:13:35', '2024-05-10 19:55:39', NULL, '', NULL),
(43, 1, 'action_completed_successfully', 'Data Dekorasi Website berhasil diubah! (Dekorasi Website) = 27', '2024-05-10 18:14:05', '2024-05-10 19:55:39', NULL, '', NULL),
(44, 1, 'action_completed_successfully', 'Data Dekorasi Website berhasil diubah! (Dekorasi Website) = 28', '2024-05-10 18:14:23', '2024-05-10 19:55:39', NULL, '', NULL),
(45, 1, 'action_completed_successfully', 'Data Dekorasi Website berhasil diubah! (Dekorasi Website) = 4', '2024-05-10 18:14:55', '2024-05-10 19:55:39', NULL, '', NULL),
(46, 1, 'action_completed_successfully', 'Data Dekorasi Website berhasil diubah! (Dekorasi Website) = 9', '2024-05-10 18:15:23', '2024-05-10 19:55:39', NULL, '', NULL),
(47, 1, 'action_completed_successfully', 'Data Dekorasi Website berhasil diubah! (Dekorasi Website) = 29', '2024-05-10 18:15:43', '2024-05-10 19:55:39', NULL, '', NULL),
(48, 1, 'action_completed_successfully', 'Data Dekorasi Website berhasil diubah! (Dekorasi Website) = 20', '2024-05-10 18:17:17', '2024-05-10 19:55:39', NULL, '', NULL),
(49, 1, 'action_completed_successfully', 'Data Dekorasi Website berhasil diubah! (Dekorasi Website) = 21', '2024-05-10 18:17:39', '2024-05-10 19:55:39', NULL, '', NULL),
(50, 1, 'action_completed_successfully', 'Data Dekorasi Website berhasil diubah! (Dekorasi Website) = 11', '2024-05-10 18:18:14', '2024-05-10 19:55:39', NULL, '', NULL),
(51, 1, 'action_completed_successfully', 'Data Dekorasi Website berhasil diubah! (Dekorasi Website) = 1', '2024-05-10 18:18:48', '2024-05-10 19:55:39', NULL, '', NULL),
(52, 1, 'action_completed_successfully', 'Data Dekorasi Website berhasil diubah! (Dekorasi Website) = 3', '2024-05-10 18:19:10', '2024-05-10 19:55:39', NULL, '', NULL),
(53, 1, 'action_completed_successfully', 'Data Dekorasi Website berhasil diubah! (Dekorasi Website) = 5', '2024-05-10 18:19:35', '2024-05-10 19:55:39', NULL, '', NULL),
(54, 1, 'action_completed_successfully', 'Data Dekorasi Website berhasil diubah! (Dekorasi Website) = 2', '2024-05-10 18:19:54', '2024-05-10 19:55:39', NULL, '', NULL),
(55, 1, 'action_completed_successfully', 'Data Dekorasi Website berhasil diubah! (Dekorasi Website) = 8', '2024-05-10 18:20:19', '2024-05-10 19:55:39', NULL, '', NULL),
(56, 1, 'action_completed_successfully', 'Data Dekorasi Website berhasil diubah! (Dekorasi Website) = 6', '2024-05-10 18:20:51', '2024-05-10 19:55:39', NULL, '', NULL),
(57, 1, 'action_completed_successfully', 'Data Dekorasi Website berhasil diubah! (Dekorasi Website) = 10', '2024-05-10 18:21:31', '2024-05-10 19:55:39', NULL, '', NULL),
(58, 1, 'action_completed_successfully', 'Data Dekorasi Website berhasil diubah! (Dekorasi Website) = 24', '2024-05-10 18:35:49', '2024-05-10 19:55:39', NULL, '', NULL),
(59, 1, 'action_completed_successfully', 'Data Foto berhasil diubah! (ID Tema) = 4', '2024-05-10 18:38:35', '2024-05-10 19:55:39', NULL, '', NULL),
(60, 1, 'action_completed_successfully', 'Data Event Website berhasil disimpan!', '2024-05-10 19:54:02', '2024-05-10 19:55:39', NULL, '', NULL),
(61, 1, 'action_completed_successfully', 'Data Event Website berhasil diubah! (Event Website) = 4', '2024-05-10 19:54:12', '2024-05-10 19:55:39', NULL, '', NULL),
(62, 1, 'action_completed_successfully', 'Data Event Website berhasil disimpan!', '2024-05-10 19:55:12', '2024-05-10 19:55:39', NULL, '', NULL),
(63, 1, 'action_completed_successfully', 'Data Event Website berhasil diubah! (Event Website) = 4', '2024-05-10 19:55:30', '2024-05-10 19:55:39', NULL, '', NULL),
(64, 1, 'action_completed_successfully', 'Data Akun Sosial Media berhasil diubah! (Akun Sosial Media) = 4', '2024-05-11 13:01:18', '2024-05-11 16:15:23', NULL, '', NULL),
(65, 1, 'action_completed_successfully', 'Data Akun Sosial Media berhasil diubah! (Akun Sosial Media) = 4', '2024-05-11 13:02:04', '2024-05-11 16:15:23', NULL, '', NULL),
(66, 1, 'action_completed_successfully', 'Data Status berhasil diubah! (Status) = 4', '2024-05-11 13:04:11', '2024-05-11 16:15:23', NULL, '', NULL),
(67, 1, 'action_completed_successfully', 'Data Akun Sosial Media berhasil diubah! (Akun Sosial Media) = 4', '2024-05-11 13:11:28', '2024-05-11 16:15:23', NULL, '', NULL),
(68, 1, 'action_completed_successfully', 'Data Akun Sosial Media berhasil diubah! (Akun Sosial Media) = 3', '2024-05-11 13:11:43', '2024-05-11 16:15:23', NULL, '', NULL),
(69, 1, 'action_completed_successfully', 'Data Akun Sosial Media berhasil diubah! (Akun Sosial Media) = 4', '2024-05-11 13:11:56', '2024-05-11 16:15:23', NULL, '', NULL),
(70, 1, 'action_completed_successfully', 'Data Akun Sosial Media berhasil diubah! (Akun Sosial Media) = 4', '2024-05-11 13:13:03', '2024-05-11 16:15:23', NULL, '', NULL),
(71, 1, 'action_completed_successfully', 'Data Status Lisensi berhasil diubah! (Status Lisensi) = 14', '2024-05-11 13:17:40', '2024-05-11 16:15:23', NULL, '', NULL),
(72, 1, 'action_completed_successfully', 'Data Status Lisensi berhasil diubah! (Status Lisensi) = 14', '2024-05-11 13:23:40', '2024-05-11 16:15:23', NULL, '', NULL),
(73, 1, 'action_completed_successfully', 'Data License berhasil diubah! (License) = 14', '2024-05-11 13:25:59', '2024-05-11 16:15:23', NULL, '', NULL),
(74, 1, 'action_completed_successfully', 'Data Status Lisensi berhasil diubah! (Status Lisensi) = 11', '2024-05-11 13:29:41', '2024-05-11 16:15:23', NULL, '', NULL),
(75, 1, 'action_completed_successfully', 'Data License berhasil diubah! (License) = 11', '2024-05-11 13:29:51', '2024-05-11 16:15:23', NULL, '', NULL),
(76, 1, 'action_completed_successfully', 'Data Status berhasil diubah! (Status) = 3', '2024-05-11 16:11:05', '2024-05-11 16:15:23', NULL, '', NULL),
(77, 1, 'action_completed_successfully', 'Data ID Tema berhasil diubah! () = ', '2024-05-11 16:12:32', '2024-05-11 16:15:23', NULL, '', NULL),
(78, 1, 'action_completed_successfully', 'Data Status Lisensi berhasil diubah! (Status Lisensi) = 14', '2024-05-11 16:16:45', '2024-05-11 16:30:17', NULL, '', NULL),
(79, 1, 'action_completed_successfully', 'Data Akun Sosial Media berhasil disimpan!', '2024-05-11 16:20:28', '2024-05-11 16:30:17', NULL, '', NULL),
(80, 1, 'action_completed_successfully', 'Data Status berhasil diubah! (Status) = 5', '2024-05-11 16:22:33', '2024-05-11 16:30:17', NULL, '', NULL),
(81, 1, 'action_completed_successfully', 'Data Status berhasil diubah! (Status) = 5', '2024-05-11 16:22:35', '2024-05-11 16:30:17', NULL, '', NULL),
(82, 1, 'action_completed_successfully', 'Data Status berhasil diubah! (Status) = 5', '2024-05-11 16:26:27', '2024-05-11 16:30:17', NULL, '', NULL),
(83, 1, 'action_completed_successfully', 'Data Status berhasil diubah! (Status) = 5', '2024-05-11 16:26:30', '2024-05-11 16:30:17', NULL, '', NULL),
(84, 1, 'action_completed_successfully', 'Data Status berhasil diubah! (Status) = 5', '2024-05-11 16:29:41', '2024-05-11 16:30:17', NULL, '', NULL),
(85, 1, 'action_completed_successfully', 'Data Status berhasil diubah! (Status) = 5', '2024-05-11 16:29:44', '2024-05-11 16:30:17', NULL, '', NULL),
(86, 1, 'action_completed_successfully', 'Data Status berhasil diubah! (Status) = 5', '2024-05-11 16:29:46', '2024-05-11 16:30:17', NULL, '', NULL),
(87, 1, 'action_completed_successfully', 'Data Akun Sosial Media berhasil diubah! (Akun Sosial Media) = 5', '2024-05-11 16:30:14', '2024-05-11 16:30:17', NULL, '', NULL),
(88, 1, 'action_completed_successfully', 'Data Status berhasil diubah! (Status) = 5', '2024-05-13 13:55:19', '2024-05-13 18:20:02', NULL, '', NULL),
(89, 1, 'action_completed_successfully', 'Data Event Website berhasil diubah! (Event Website) = 5', '2024-05-13 14:28:31', '2024-05-13 18:20:02', NULL, '', NULL),
(90, 1, 'action_completed_successfully', 'Data Event Website berhasil diubah! (Event Website) = 3', '2024-05-13 14:29:14', '2024-05-13 18:20:02', NULL, '', NULL),
(91, 1, 'action_completed_successfully', 'Data Event Website berhasil diubah! (Event Website) = 5', '2024-05-13 14:30:30', '2024-05-13 18:20:02', NULL, '', NULL),
(92, 1, 'action_completed_successfully', 'Data Event Website berhasil diubah! (Event Website) = 4', '2024-05-13 14:30:39', '2024-05-13 18:20:02', NULL, '', NULL),
(93, 1, 'action_completed_successfully', 'Data ID Tema berhasil diubah! () = ', '2024-05-13 16:11:59', '2024-05-13 18:20:02', NULL, '', NULL),
(94, 1, 'action_completed_successfully', 'Data Dekorasi Website berhasil diubah! (Dekorasi Website) = 4', '2024-05-13 17:15:00', '2024-05-13 18:20:02', NULL, '', NULL),
(95, 1, 'action_completed_successfully', 'Data Dekorasi Website berhasil diubah! (Dekorasi Website) = 23', '2024-05-13 17:18:51', '2024-05-13 18:20:02', NULL, '', NULL),
(96, 1, 'action_completed_successfully', 'Data Dekorasi Website berhasil diubah! (Dekorasi Website) = 22', '2024-05-13 17:19:32', '2024-05-13 18:20:02', NULL, '', NULL),
(97, 1, 'action_completed_successfully', 'Data Dekorasi Website berhasil diubah! (Dekorasi Website) = 17', '2024-05-13 17:19:51', '2024-05-13 18:20:02', NULL, '', NULL),
(98, 1, 'action_completed_successfully', 'Data Dekorasi Website berhasil diubah! (Dekorasi Website) = 16', '2024-05-13 17:20:16', '2024-05-13 18:20:02', NULL, '', NULL),
(99, 1, 'action_completed_successfully', 'Data Dekorasi Website berhasil diubah! (Dekorasi Website) = 13', '2024-05-13 17:20:32', '2024-05-13 18:20:02', NULL, '', NULL),
(100, 1, 'action_completed_successfully', 'Data Dekorasi Website berhasil diubah! (Dekorasi Website) = 15', '2024-05-13 17:20:52', '2024-05-13 18:20:02', NULL, '', NULL),
(101, 1, 'action_completed_successfully', 'Data Dekorasi Website berhasil diubah! (Dekorasi Website) = 14', '2024-05-13 17:21:06', '2024-05-13 18:20:02', NULL, '', NULL),
(102, 1, 'action_completed_successfully', 'Data License berhasil diubah! (License) = ', '2024-05-13 18:30:22', '2024-05-13 21:30:31', NULL, '', NULL),
(103, 1, 'action_completed_successfully', 'Data License berhasil diubah! (License) = ', '2024-05-13 18:30:28', '2024-05-13 21:30:31', NULL, '', NULL),
(104, 1, 'action_completed_successfully', 'Data License berhasil diubah! (License) = ', '2024-05-13 18:30:48', '2024-05-13 21:30:31', NULL, '', NULL),
(105, 1, 'action_completed_successfully', 'Data License berhasil diubah! (License) = ', '2024-05-13 18:31:14', '2024-05-13 21:30:31', NULL, '', NULL),
(106, 1, 'action_completed_successfully', 'Data License berhasil diubah! (License) = ', '2024-05-13 18:31:24', '2024-05-13 21:30:31', NULL, '', NULL),
(113, 3, 'informational_note', 'Selamat datang tamu Bill!', '2024-05-13 21:03:58', '2024-06-19 20:06:32', NULL, '', NULL),
(114, 8, 'informational_note', 'Selamat datang tamu Duandi!', '2024-05-13 21:07:33', NULL, NULL, '', NULL),
(115, 1, 'informational_note', 'Selamat datang tabel_c2 Khen!', '2024-05-13 21:14:40', '2024-05-13 21:30:31', NULL, '', NULL),
(116, 1, 'informational_note', 'Selamat datang tabel_c2 Khen!', '2024-05-13 21:19:13', '2024-05-13 21:29:27', NULL, '', NULL),
(117, 1, 'action_completed_successfully', 'Data Event Website berhasil diubah! (Event Website) = ', '2024-05-14 21:00:18', '2024-05-15 15:40:12', NULL, '', NULL),
(118, 1, 'action_completed_successfully', 'Data Event Website berhasil diubah! (Event Website) = ', '2024-05-14 21:00:24', '2024-05-15 15:40:12', NULL, '', NULL),
(119, 1, 'action_completed_successfully', 'Data Status berhasil diubah! (Status) = ', '2024-05-15 06:53:13', '2024-05-15 15:40:12', NULL, '', NULL),
(120, 1, 'action_completed_successfully', 'Data Status berhasil diubah! (Status) = ', '2024-05-15 06:53:16', '2024-05-15 15:40:12', NULL, '', NULL),
(121, 1, 'action_completed_successfully', 'Data Status berhasil diubah! (Status) = ', '2024-05-15 13:45:59', '2024-05-15 15:40:12', NULL, '', NULL),
(122, 1, 'action_completed_successfully', 'Data Status berhasil diubah! (Status) = ', '2024-05-15 13:46:01', '2024-05-15 15:40:12', NULL, '', NULL),
(123, 1, 'action_completed_successfully', 'Data Status berhasil diubah! (Status) = ', '2024-05-15 13:50:31', '2024-05-15 15:40:12', NULL, '', NULL),
(124, 1, 'action_completed_successfully', 'Data Status berhasil diubah! (Status) = ', '2024-05-15 14:15:09', '2024-05-15 15:40:12', NULL, '', NULL),
(125, 1, 'action_completed_successfully', 'Data Dekorasi Website berhasil diubah! (Dekorasi Website) = ', '2024-05-18 05:56:29', '2024-05-22 14:55:03', NULL, '', NULL),
(126, 3, 'action_completed_successfully', 'Data Pesanan berhasil disimpan!', '2024-05-18 08:39:23', '2024-05-18 08:58:33', NULL, '', NULL),
(127, 1, 'action_completed_successfully', 'Data User berhasil diubah! (User) = ', '2024-05-22 14:52:21', '2024-05-22 14:55:03', NULL, '', NULL),
(128, 1, 'action_completed_successfully', 'Data ID User berhasil diubah! (ID User) = ', '2024-05-22 14:52:30', '2024-05-22 14:55:03', NULL, '', NULL),
(129, 1, 'action_completed_successfully', 'Data User berhasil diubah! (User) = 1', '2024-05-22 14:53:46', '2024-05-22 14:55:03', NULL, '', NULL),
(130, 1, 'action_completed_successfully', 'Data License Status berhasil diubah! (License Status) = id', '2024-05-25 07:08:56', '2024-06-09 20:55:37', NULL, '', NULL),
(131, 1, 'action_completed_successfully', 'Data License Status berhasil diubah! (License Status = id)', '2024-05-25 07:12:31', '2024-06-09 20:55:37', NULL, '', NULL),
(132, 1, 'action_completed_successfully', 'Data License Status berhasil diubah! (License Status = id)', '2024-05-25 07:16:03', '2024-06-09 20:55:37', NULL, '', NULL),
(133, 1, 'action_completed_successfully', 'Data License ID berhasil diubah! (License ID = id)', '2024-05-25 07:18:11', '2024-06-09 20:55:37', NULL, '', NULL),
(134, 1, 'action_completed_successfully', 'Data License Status berhasil diubah! (License Status = id)', '2024-05-25 07:26:09', '2024-06-09 20:55:37', NULL, '', NULL),
(135, 1, 'action_completed_successfully', 'Data Room Facility ID berhasil dihapus! (Room Facility ID = id)', '2024-05-25 07:27:45', '2024-06-09 20:55:37', NULL, '', NULL),
(136, 1, 'action_completed_successfully', 'Data License Status berhasil diubah! (License Status = id)', '2024-05-25 07:30:58', '2024-06-09 20:55:37', NULL, '', NULL),
(137, 1, 'action_completed_successfully', 'Data License Status berhasil diubah! (License Status = id)', '2024-05-25 07:31:01', '2024-06-09 20:55:37', NULL, '', NULL),
(138, 1, 'action_completed_successfully', 'Data License Status berhasil diubah! (License Status = 11)', '2024-05-25 09:02:05', '2024-06-09 20:55:37', NULL, '', NULL),
(139, 1, 'action_completed_successfully', 'Data License Status berhasil diubah! (License Status = 11)', '2024-05-25 09:02:34', '2024-06-09 07:54:21', NULL, '', NULL),
(140, 1, 'action_completed_successfully', 'Data License Status berhasil diubah! (License Status = 10)', '2024-05-25 09:02:37', '2024-05-31 14:50:32', NULL, '', NULL),
(141, 1, 'action_completed_successfully', 'Data License Status berhasil diubah! (License Status = 10)', '2024-05-25 09:02:39', '2024-05-31 14:34:46', NULL, '', NULL),
(142, 1, 'action_completed_successfully', 'Data Theme ID berhasil diubah! ( = 1)', '2024-05-31 09:50:44', '2024-05-31 14:33:13', NULL, '', NULL),
(143, 1, 'action_completed_successfully', 'Data Theme ID berhasil diubah! ( = 1)', '2024-05-31 09:52:35', '2024-05-31 14:33:10', NULL, '', NULL),
(144, 1, 'action_completed_successfully', 'Data Website Themes berhasil disimpan!', '2024-05-31 09:59:55', '2024-05-31 14:34:33', NULL, '', NULL),
(145, 1, 'action_completed_successfully', 'Data Website Themes berhasil diubah! (Website Themes = 5)', '2024-05-31 10:00:08', '2024-05-31 14:24:06', NULL, '', NULL),
(146, 1, 'action_completed_successfully', 'Data Favicon berhasil diubah! (Theme ID = tabel_b7_field1)', '2024-05-31 10:00:17', '2024-05-31 14:33:08', NULL, '', NULL),
(147, 1, 'action_completed_successfully', 'Data Logo berhasil diubah! (Theme ID = tabel_b7_field1)', '2024-05-31 10:00:25', '2024-05-31 14:11:34', NULL, '', NULL),
(148, 1, 'action_completed_successfully', 'Data Photo berhasil diubah! (Theme ID = tabel_b7_field1)', '2024-05-31 10:00:38', '2024-05-31 14:11:27', NULL, '', NULL),
(149, 1, 'action_completed_successfully', 'Hotel Facilities successfully updated! (ID = 1)', '2024-06-09 09:12:53', '2024-06-09 20:55:37', NULL, '', NULL),
(150, 1, 'action_completed_successfully', 'Website Decoration successfully updated! (ID = 3)', '2024-06-09 17:15:43', '2024-06-09 20:55:37', NULL, '', NULL),
(151, 1, 'action_completed_successfully', 'Website Decoration successfully updated! (ID = 1)', '2024-06-09 17:16:32', '2024-06-09 20:55:37', NULL, '', NULL),
(152, 1, 'action_completed_successfully', 'License Status successfully updated! (ID = 10)', '2024-06-09 21:23:10', '2024-06-12 19:04:18', NULL, '', NULL),
(153, 1, 'action_completed_successfully', 'Event Website successfully saved!', '2024-06-12 18:18:38', '2024-06-12 19:04:18', NULL, '', NULL),
(154, 1, 'action_completed_successfully', 'Event Website successfully saved!', '2024-06-12 20:52:10', '2024-06-12 21:14:17', NULL, '', NULL),
(155, 1, 'action_completed_successfully', 'Status successfully updated! (ID = 7)', '2024-06-12 21:14:04', '2024-06-12 21:14:17', NULL, '', NULL),
(156, 1, 'action_completed_successfully', 'Status successfully updated! (ID = 7)', '2024-06-12 21:14:07', '2024-06-12 21:14:17', NULL, '', NULL),
(157, 1, 'action_completed_successfully', 'Event Website successfully updated! (ID = 7)', '2024-06-12 21:16:26', '2024-06-13 18:04:27', NULL, '', NULL),
(158, 1, 'action_completed_successfully', 'Event Website successfully saved!', '2024-06-12 21:21:13', '2024-06-13 18:04:27', NULL, '', NULL),
(159, 1, 'action_completed_successfully', 'Event Website successfully updated! (ID = 8)', '2024-06-12 23:19:43', '2024-06-13 18:04:27', NULL, '', NULL),
(160, 1, 'action_completed_successfully', 'Event Website successfully updated! (ID = 8)', '2024-06-12 23:20:22', '2024-06-13 18:04:27', NULL, '', NULL),
(161, 1, 'action_completed_successfully', 'Event Website successfully updated! (ID = 8)', '2024-06-12 23:20:47', '2024-06-13 18:04:27', NULL, '', NULL),
(162, 1, 'action_completed_successfully', 'Event Website successfully updated! (ID = 8)', '2024-06-12 23:20:56', '2024-06-13 18:04:27', NULL, '', NULL),
(163, 1, 'action_completed_successfully', 'Event Website successfully updated! (ID = 8)', '2024-06-12 23:21:35', '2024-06-13 18:04:27', NULL, '', NULL),
(164, 1, 'action_completed_successfully', 'Event Website successfully updated! (ID = 8)', '2024-06-12 23:21:51', '2024-06-13 18:04:27', NULL, '', NULL),
(165, 1, 'action_completed_successfully', 'Event Website successfully updated! (ID = 8)', '2024-06-12 23:22:05', '2024-06-13 18:04:27', NULL, '', NULL),
(166, 1, 'action_completed_successfully', 'User successfully updated! (ID = 8)', '2024-06-12 23:57:13', '2024-06-13 18:04:27', NULL, '', NULL),
(167, 1, 'action_completed_successfully', 'User successfully updated! (ID = 8)', '2024-06-12 23:58:14', '2024-06-13 18:04:27', NULL, '', NULL),
(168, 1, 'action_completed_successfully', 'User successfully updated! (ID = 8)', '2024-06-12 23:58:39', '2024-06-13 18:04:27', NULL, '', NULL),
(169, 1, 'action_completed_successfully', 'Officer successfully updated! (ID = 1)', '2024-06-13 08:22:10', '2024-06-13 18:04:27', NULL, '', NULL),
(170, 1, 'action_completed_successfully', 'Officer successfully updated! (ID = 3)', '2024-06-13 09:05:52', '2024-06-13 18:04:27', NULL, '', NULL),
(171, 1, 'action_completed_successfully', 'Event Website successfully updated! (ID = 8)', '2024-06-13 12:27:47', '2024-06-13 18:04:27', NULL, '', NULL),
(172, 1, 'action_completed_successfully', 'Event Website successfully updated! (ID = 8)', '2024-06-13 12:29:05', '2024-06-13 18:04:27', NULL, '', NULL),
(173, 1, 'action_completed_successfully', 'Event Website successfully updated! (ID = 7)', '2024-06-13 12:29:28', '2024-06-13 18:04:27', NULL, '', NULL),
(174, 1, 'action_completed_successfully', 'Event Website successfully updated! (ID = 8)', '2024-06-13 12:30:09', '2024-06-13 18:04:27', NULL, '', NULL),
(175, 1, 'action_completed_successfully', 'Event Website successfully updated! (ID = 7)', '2024-06-13 12:30:16', '2024-06-13 18:04:27', NULL, '', NULL),
(176, 1, 'action_completed_successfully', 'Officer successfully updated! (ID = 4)', '2024-06-13 15:02:12', '2024-06-13 18:04:27', NULL, '', NULL),
(177, 1, 'action_completed_successfully', 'Event Website successfully updated! (ID = 8)', '2024-06-13 15:02:34', '2024-06-13 18:04:27', NULL, '', NULL),
(178, 1, 'action_completed_successfully', 'Event Website successfully updated! (ID = 8)', '2024-06-13 15:03:04', '2024-06-13 18:04:27', NULL, '', NULL),
(179, 1, 'action_completed_successfully', 'Event Website successfully updated! (ID = 8)', '2024-06-13 15:12:10', '2024-06-13 18:04:27', NULL, '', NULL),
(180, 1, 'action_completed_successfully', 'Event Website successfully updated! (ID = 8)', '2024-06-13 15:12:46', '2024-06-13 18:04:27', NULL, '', NULL),
(181, 1, 'action_completed_successfully', 'Event Website successfully updated! (ID = 8)', '2024-06-13 15:15:54', '2024-06-13 18:04:27', NULL, '', NULL),
(182, 1, 'action_completed_successfully', 'Event Website successfully updated! (ID = 8)', '2024-06-13 15:18:21', '2024-06-13 18:04:27', NULL, '', NULL),
(183, 1, 'action_completed_successfully', 'Event Website successfully updated! (ID = 8)', '2024-06-13 15:18:29', '2024-06-13 18:04:27', NULL, '', NULL),
(184, 1, 'action_completed_successfully', 'Event Website successfully updated! (ID = 8)', '2024-06-13 15:20:48', '2024-06-13 18:04:27', NULL, '', NULL),
(185, 1, 'action_completed_successfully', 'Event Website successfully updated! (ID = 8)', '2024-06-13 15:21:31', '2024-06-13 18:04:27', NULL, '', NULL),
(186, 1, 'action_completed_successfully', 'Event Website successfully updated! (ID = 8)', '2024-06-13 15:22:02', '2024-06-13 18:04:27', NULL, '', NULL),
(187, 1, 'action_completed_successfully', 'Event Website successfully updated! (ID = 8)', '2024-06-13 15:22:31', '2024-06-13 18:04:27', NULL, '', NULL),
(188, 1, 'action_completed_successfully', 'Event Website successfully deleted! (ID = 8)', '2024-06-13 16:16:22', '2024-06-13 18:04:27', NULL, '', NULL),
(189, 1, 'action_completed_successfully', 'Event Website successfully deleted! (ID = 7)', '2024-06-13 16:17:59', '2024-06-13 18:04:27', NULL, '', NULL),
(190, 1, 'action_completed_successfully', 'Officer successfully updated! (ID = 3)', '2024-06-13 16:34:15', '2024-06-13 18:04:27', NULL, '', NULL),
(191, 1, 'action_completed_successfully', 'Officer successfully updated! (ID = 3)', '2024-06-13 16:37:10', '2024-06-13 18:04:27', NULL, '', NULL),
(192, 1, 'action_completed_successfully', 'Officer successfully updated! (ID = 3)', '2024-06-13 16:41:01', '2024-06-13 18:04:27', NULL, '', NULL),
(193, 1, 'action_completed_successfully', 'Officer successfully updated! (ID = 4)', '2024-06-13 16:41:43', '2024-06-13 18:04:27', NULL, '', NULL),
(194, 1, 'action_completed_successfully', 'Officer successfully updated! (ID = 4)', '2024-06-13 16:41:52', '2024-06-13 18:04:27', NULL, '', NULL),
(195, 1, 'action_completed_successfully', 'Officer successfully updated! (ID = 4)', '2024-06-13 16:46:53', '2024-06-13 18:04:27', NULL, '', NULL),
(196, 1, 'action_completed_successfully', 'Officer successfully updated! (ID = 3)', '2024-06-13 16:50:01', '2024-06-13 18:04:27', NULL, '', NULL),
(197, 1, 'action_completed_successfully', 'Officer ID successfully deleted! (ID = 4)', '2024-06-13 18:01:17', '2024-06-13 18:04:27', NULL, '', NULL),
(198, 1, 'action_completed_successfully', 'Officer successfully deleted! (ID = 3)', '2024-06-13 18:04:10', '2024-06-13 18:04:27', NULL, '', NULL),
(199, 1, 'action_completed_successfully', 'Officer successfully updated! (ID = 1)', '2024-06-13 18:04:19', '2024-06-13 18:04:27', NULL, '', NULL),
(200, 1, 'action_completed_successfully', 'Officer successfully updated! (ID = 2)', '2024-06-13 23:36:08', '2024-06-14 20:17:02', NULL, '', NULL),
(201, 1, 'action_completed_successfully', 'Officer successfully updated! (ID = 2)', '2024-06-13 23:36:43', '2024-06-14 20:17:02', NULL, '', NULL),
(202, 1, 'action_completed_successfully', 'Officer successfully updated! (ID = 2)', '2024-06-13 23:36:58', '2024-06-14 20:17:02', NULL, '', NULL),
(203, 1, 'action_completed_successfully', 'Officer successfully updated! (ID = 2)', '2024-06-13 23:37:10', '2024-06-14 20:17:02', NULL, '', NULL),
(204, 1, 'action_completed_successfully', 'Website Decoration successfully updated! (ID = 17)', '2024-06-13 23:41:15', '2024-06-14 20:17:02', NULL, '', NULL),
(205, 1, 'action_completed_successfully', 'Website Decoration successfully updated! (ID = 28)', '2024-06-13 23:48:00', '2024-06-14 20:17:02', NULL, '', NULL),
(206, 1, 'action_completed_successfully', 'Website Decoration successfully updated! (ID = 28)', '2024-06-13 23:48:22', '2024-06-14 20:17:02', NULL, '', NULL),
(207, 1, 'action_completed_successfully', 'Website Decoration successfully saved!', '2024-06-14 12:16:54', '2024-06-14 20:17:02', NULL, '', NULL),
(208, 1, 'action_completed_successfully', 'Website Decoration successfully deleted! (ID = 32)', '2024-06-14 12:18:14', '2024-06-14 20:17:02', NULL, '', NULL),
(209, 1, 'action_completed_successfully', 'Website Decoration successfully saved!', '2024-06-14 12:21:20', '2024-06-14 20:17:02', NULL, '', NULL),
(210, 1, 'action_completed_successfully', 'Website Decoration successfully deleted! (ID = 33)', '2024-06-14 12:21:43', '2024-06-14 20:17:02', NULL, '', NULL),
(211, 1, 'action_completed_successfully', 'Website Decoration successfully saved!', '2024-06-14 12:22:25', '2024-06-14 20:17:02', NULL, '', NULL),
(212, 1, 'action_completed_successfully', 'Website Decoration successfully deleted! (ID = 34)', '2024-06-14 12:22:50', '2024-06-14 20:17:02', NULL, '', NULL),
(213, 1, 'action_completed_successfully', 'Website Decoration successfully saved!', '2024-06-14 12:24:22', '2024-06-14 20:17:02', NULL, '', NULL),
(214, 1, 'action_completed_successfully', 'Event Website successfully updated! (ID = 1)', '2024-06-14 12:31:20', '2024-06-14 20:17:02', NULL, '', NULL),
(215, 1, 'action_completed_successfully', 'Event Website successfully updated! (ID = 1)', '2024-06-14 12:32:13', '2024-06-14 20:17:02', NULL, '', NULL),
(216, 1, 'action_completed_successfully', 'Event Website successfully updated! (ID = 1)', '2024-06-14 12:33:01', '2024-06-14 20:17:02', NULL, '', NULL),
(217, 1, 'action_completed_successfully', 'Event Website successfully updated! (ID = 2)', '2024-06-14 12:33:22', '2024-06-14 20:17:02', NULL, '', NULL),
(218, 1, 'action_completed_successfully', 'Event Website successfully updated! (ID = 2)', '2024-06-14 12:34:03', '2024-06-14 20:17:02', NULL, '', NULL),
(219, 1, 'action_completed_successfully', 'Event Website successfully updated! (ID = 2)', '2024-06-14 12:34:34', '2024-06-14 20:17:02', NULL, '', NULL),
(220, 1, 'action_completed_successfully', 'Event Website successfully updated! (ID = 2)', '2024-06-14 12:35:16', '2024-06-14 20:17:02', NULL, '', NULL),
(221, 1, 'action_completed_successfully', 'Event Website successfully updated! (ID = 2)', '2024-06-14 12:35:45', '2024-06-14 20:17:02', NULL, '', NULL),
(222, 1, 'action_completed_successfully', 'Event Website successfully updated! (ID = 2)', '2024-06-14 12:35:58', '2024-06-14 20:17:02', NULL, '', NULL),
(223, 1, 'action_completed_successfully', 'Event Website successfully updated! (ID = 2)', '2024-06-14 12:36:11', '2024-06-14 20:17:02', NULL, '', NULL),
(224, 1, 'action_completed_successfully', 'Website Themes successfully updated! (ID = 4)', '2024-06-14 15:16:20', '2024-06-14 20:17:02', NULL, '', NULL),
(225, 1, 'action_completed_successfully', 'Website Decoration successfully updated! (ID = 30)', '2024-06-14 15:50:44', '2024-06-14 20:17:02', NULL, '', NULL),
(226, 1, 'action_completed_successfully', 'Website Decoration successfully updated! (ID = 26)', '2024-06-14 15:51:24', '2024-06-14 20:17:02', NULL, '', NULL),
(227, 1, 'action_completed_successfully', 'Website Decoration successfully updated! (ID = 30)', '2024-06-14 15:52:21', '2024-06-14 20:17:02', NULL, '', NULL),
(228, 1, 'action_completed_successfully', 'Website Decoration successfully updated! (ID = 35)', '2024-06-14 18:10:25', '2024-06-14 20:17:02', NULL, '', NULL),
(229, 1, 'action_completed_successfully', 'Website Decoration successfully updated! (ID = 12)', '2024-06-14 18:12:44', '2024-06-14 20:17:02', NULL, '', NULL),
(230, 1, 'action_completed_successfully', 'Website Decoration successfully updated! (ID = 12)', '2024-06-14 18:18:39', '2024-06-14 20:17:02', NULL, '', NULL),
(231, 1, 'action_completed_successfully', 'Theme ID successfully updated! (ID = 1)', '2024-06-14 20:05:57', '2024-06-14 20:17:02', NULL, '', NULL),
(232, 1, 'action_completed_successfully', 'Theme ID successfully updated! (ID = 1)', '2024-06-14 20:15:42', '2024-06-14 20:17:02', NULL, '', NULL),
(233, 1, 'action_completed_successfully', 'Officer successfully updated! (ID = 2)', '2024-06-14 23:30:26', '2024-06-14 23:30:36', NULL, '', NULL),
(234, 1, 'action_completed_successfully', 'Website Settings successfully updated! (ID = 1)', '2024-06-15 15:30:00', '2024-06-15 15:30:45', NULL, '', NULL),
(235, 2, 'action_completed_successfully', 'Hotel Operations successfully saved!', '2024-06-16 20:53:54', '2024-06-16 20:57:18', NULL, '', NULL),
(236, 2, 'action_completed_successfully', 'Hotel Operations successfully saved!', '2024-06-17 10:39:50', '2024-06-17 10:45:44', NULL, '', NULL),
(237, 2, 'action_completed_successfully', 'Hotel Operations successfully saved!', '2024-06-17 10:41:00', '2024-06-17 10:45:44', NULL, '', NULL),
(238, 2, 'action_completed_successfully', 'Room successfully updated! (ID = 25)', '2024-06-17 10:44:32', '2024-06-17 10:45:44', NULL, '', NULL),
(239, 2, 'action_completed_successfully', 'Hotel Operations successfully saved!', '2024-06-17 10:44:40', '2024-06-17 10:45:44', NULL, '', NULL),
(240, 1, 'action_completed_successfully', 'Website Decoration successfully saved!', '2024-06-18 14:38:56', '2024-06-22 11:38:06', NULL, '', NULL),
(241, 1, 'action_completed_successfully', 'Website Decoration successfully updated! (ID = 36)', '2024-06-18 20:27:23', '2024-06-19 20:08:28', NULL, '', NULL),
(242, 1, 'action_completed_successfully', 'Website Decoration successfully updated! (ID = 36)', '2024-06-18 20:35:31', '2024-06-22 11:38:06', NULL, '', NULL),
(243, 1, 'action_completed_successfully', 'Website Decoration successfully saved!', '2024-06-19 16:06:02', '2024-06-22 11:38:06', NULL, '', NULL),
(244, 1, 'action_completed_successfully', 'Website Decoration successfully deleted! (ID = 37)', '2024-06-19 16:09:06', '2024-06-19 20:07:14', NULL, '', NULL),
(245, 3, 'action_completed_successfully', 'Orders successfully saved!', '2024-06-21 14:54:08', '2024-06-21 15:07:29', NULL, '', NULL),
(246, 3, 'action_completed_successfully', 'Orders successfully saved!', '2024-06-21 14:56:53', '2024-06-21 15:07:29', NULL, '', NULL),
(247, 3, 'action_completed_successfully', 'Orders successfully saved!', '2024-06-21 14:58:24', '2024-06-21 15:07:29', NULL, '', NULL),
(248, 3, 'action_completed_successfully', 'Orders successfully saved!', '2024-06-21 15:04:26', '2024-06-21 15:07:29', NULL, '', NULL),
(249, 9, 'new_message_received', 'Selamat datang tamu Yodi!', '2024-06-21 22:34:34', '2024-06-21 22:34:49', NULL, '', NULL),
(250, 9, 'action_completed_successfully', 'Orders successfully saved!', '2024-06-21 22:35:23', NULL, NULL, '', NULL),
(251, 2, 'action_completed_successfully', 'Orders successfully updated! (ID = 22)', '2024-06-21 22:37:29', '2024-06-23 10:41:56', NULL, '', NULL),
(252, 2, 'action_completed_successfully', 'Room successfully updated! (ID = 26)', '2024-06-21 22:41:00', '2024-06-23 10:41:56', NULL, '', NULL),
(253, 2, 'action_completed_successfully', 'Hotel Operations successfully saved!', '2024-06-21 22:41:21', '2024-06-23 10:41:56', NULL, '', NULL),
(254, 1, 'action_completed_successfully', 'Website Decorations successfully saved!', '2024-06-21 22:58:06', '2024-06-22 11:38:06', NULL, '', NULL),
(255, 1, 'action_completed_successfully', 'Website Decorations successfully saved!', '2024-06-24 08:27:17', '2024-06-24 11:55:58', NULL, '', NULL),
(256, 3, 'action_completed_successfully', 'Orders successfully saved!', '2024-06-26 15:05:47', NULL, NULL, '', NULL),
(257, 1, 'action_completed_successfully', 'Favicon successfully updated! (ID = 1)', '2024-08-19 17:35:51', '2024-08-29 15:33:05', NULL, '', NULL),
(258, 1, 'action_completed_successfully', 'Website Themes successfully updated! (ID = 1)', '2024-08-29 15:33:17', '2024-08-29 16:09:32', NULL, '', NULL),
(259, 1, 'action_completed_successfully', 'Website Themes successfully saved!', '2024-08-29 16:05:32', '2024-08-29 16:09:32', NULL, '', NULL),
(260, 1, 'action_completed_successfully', 'Favicon successfully updated! (ID = 6)', '2024-08-29 16:07:26', '2024-08-29 16:09:32', NULL, '', NULL),
(261, 1, 'action_completed_successfully', 'Photo successfully updated! (ID = 6)', '2024-08-29 16:07:38', '2024-08-29 16:09:32', NULL, '', NULL),
(262, 1, 'action_completed_successfully', 'Logo successfully updated! (ID = 6)', '2024-08-29 16:07:45', '2024-08-29 16:09:32', NULL, '', NULL),
(263, 1, 'action_completed_successfully', 'Website Themes successfully updated! (ID = 1)', '2024-08-29 16:07:51', '2024-08-29 16:09:32', NULL, '', NULL),
(264, 1, 'action_completed_successfully', 'Website Decoration successfully updated! (ID = 6)', '2024-08-29 16:08:58', '2024-08-29 16:09:32', NULL, '', NULL),
(265, 1, 'action_completed_successfully', 'License successfully updated! (ID = 6)', '2024-08-29 16:16:45', '2024-08-29 18:48:14', NULL, '', NULL),
(266, 1, 'action_completed_successfully', 'Status successfully updated! (ID = 5)', '2024-08-29 16:16:52', '2024-08-29 18:48:14', NULL, '', NULL),
(267, 1, 'action_completed_successfully', 'Status successfully updated! (ID = 5)', '2024-08-29 16:16:54', '2024-08-29 18:48:14', NULL, '', NULL),
(268, 1, 'action_completed_successfully', 'Status successfully updated! (ID = 6)', '2024-08-29 16:16:56', '2024-08-29 18:48:14', NULL, '', NULL),
(269, 1, 'action_completed_successfully', 'Status successfully updated! (ID = 6)', '2024-08-29 16:16:57', '2024-08-29 18:48:14', NULL, '', NULL),
(270, 1, 'action_completed_successfully', 'License Status successfully updated! (ID = 14)', '2024-08-29 16:17:08', '2024-08-29 18:48:14', NULL, '', NULL),
(271, 1, 'action_completed_successfully', 'License Status successfully updated! (ID = 14)', '2024-08-29 16:17:10', '2024-08-29 18:48:14', NULL, '', NULL),
(272, 1, 'action_completed_successfully', 'Status successfully updated! (ID = 5)', '2024-08-29 16:17:16', '2024-08-29 18:48:14', NULL, '', NULL),
(273, 1, 'action_completed_successfully', 'Departments successfully saved!', '2024-08-29 17:14:53', '2024-08-29 18:48:14', NULL, '', NULL),
(274, 1, 'action_completed_successfully', 'Departments successfully saved!', '2024-08-29 17:53:07', '2024-08-29 18:48:14', NULL, '', NULL),
(275, 1, 'action_completed_successfully', 'Faculty successfully saved!', '2024-08-29 18:21:40', '2024-08-29 18:48:14', NULL, '', NULL),
(276, 1, 'action_completed_successfully', 'Departments successfully updated! (ID = 400002)', '2024-08-29 18:40:58', '2024-08-29 18:48:14', NULL, '', NULL),
(277, 1, 'action_completed_successfully', 'Departments successfully updated! (ID = 400001)', '2024-08-29 18:41:04', '2024-08-29 18:48:14', NULL, '', NULL),
(278, 1, 'action_completed_successfully', 'Majors successfully saved!', '2024-08-29 18:45:42', '2024-08-29 18:48:14', NULL, '', NULL),
(279, 1, 'action_completed_successfully', 'Courses successfully saved!', '2024-08-29 18:50:18', '2024-08-29 19:04:41', NULL, '', NULL),
(280, 1, 'action_completed_successfully', 'Faculty successfully updated! (ID = 100001)', '2024-08-29 19:17:22', '2024-08-29 19:32:43', NULL, '', NULL),
(281, 1, 'action_completed_successfully', 'Courses successfully saved!', '2024-08-30 13:45:21', '2024-08-30 14:16:45', NULL, '', NULL),
(282, 1, 'action_completed_successfully', 'Courses successfully updated! (ID = 300002)', '2024-08-30 13:45:31', '2024-08-30 14:16:45', NULL, '', NULL),
(283, 1, 'action_completed_successfully', 'Courses successfully updated! (ID = 300002)', '2024-08-30 13:45:42', '2024-08-30 14:16:45', NULL, '', NULL),
(284, 1, 'action_completed_successfully', 'Courses successfully updated! (ID = 300002)', '2024-08-30 13:45:42', '2024-08-30 16:39:15', NULL, '', NULL),
(285, 1, 'action_completed_successfully', 'Event Website successfully updated! (ID = 5)', '2024-08-30 14:10:45', '2024-08-30 16:39:13', NULL, '', NULL),
(286, 1, 'action_completed_successfully', 'Event Website successfully updated! (ID = 5)', '2024-08-30 14:10:57', '2024-08-30 16:39:09', NULL, '', NULL),
(287, 1, 'action_completed_successfully', 'Students successfully saved!', '2024-08-30 17:08:16', '2024-09-02 17:34:28', NULL, '', NULL),
(288, 1, 'action_completed_successfully', 'Gallery successfully saved!', '2024-08-30 18:40:55', '2024-09-02 17:34:28', NULL, '', NULL),
(289, 1, 'action_completed_successfully', 'Tipe Project successfully saved!', '2024-08-31 10:31:03', '2024-09-02 17:34:28', NULL, '', NULL),
(290, 1, 'action_completed_successfully', 'Enrollments successfully saved!', '2024-08-31 12:03:18', '2024-09-02 17:34:28', NULL, '', NULL),
(291, 1, 'action_completed_successfully', 'Student Projects successfully saved!', '2024-08-31 12:53:52', '2024-09-02 17:34:28', NULL, '', NULL),
(292, 1, 'action_completed_successfully', 'Website Settings successfully updated! (ID = 1)', '2024-09-02 17:33:59', '2024-09-02 17:34:28', NULL, '', NULL),
(293, 1, 'action_completed_successfully', 'Projects successfully saved!', '2024-09-03 08:19:35', '2024-09-03 19:34:11', NULL, '', NULL),
(294, 1, 'action_completed_successfully', 'Departments successfully updated! (ID = 400002)', '2024-09-03 18:39:53', '2024-09-03 19:34:11', NULL, '', NULL),
(295, 1, 'action_completed_successfully', 'Departments successfully updated! (ID = 400002)', '2024-09-03 18:56:21', '2024-09-03 19:34:11', NULL, '', NULL),
(296, 1, 'action_completed_successfully', 'Departments successfully updated! (ID = 400002)', '2024-09-03 18:56:30', '2024-09-03 19:34:11', NULL, '', NULL),
(297, 1, 'action_completed_successfully', 'Departments successfully saved!', '2024-09-03 19:01:27', '2024-09-03 19:34:11', NULL, '', NULL),
(298, 1, 'action_completed_successfully', 'Website Decoration successfully saved!', '2024-09-03 19:16:14', '2024-09-03 19:34:11', NULL, '', NULL),
(299, 1, 'action_completed_successfully', 'Website Decoration successfully saved!', '2024-09-03 19:16:55', '2024-09-03 19:34:11', NULL, '', NULL),
(300, 1, 'action_completed_successfully', 'Website Decoration successfully saved!', '2024-09-03 19:17:37', '2024-09-03 19:34:11', NULL, '', NULL),
(301, 1, 'action_completed_successfully', 'Website Decoration successfully updated! (ID = 13)', '2024-09-03 19:57:32', '2024-09-11 15:25:24', NULL, '', NULL),
(302, 1, 'action_completed_successfully', 'Faculty Projects successfully updated! (ID = 500001)', '2024-09-04 08:07:29', '2024-09-11 15:25:24', NULL, '', NULL),
(303, 1, 'action_completed_successfully', 'Majors successfully updated! (ID = 200001)', '2024-09-05 11:48:41', '2024-09-11 15:25:24', NULL, '', NULL),
(304, 1, 'action_completed_successfully', 'Departments successfully saved!', '2024-09-10 22:00:34', '2024-09-11 15:25:24', NULL, '', NULL),
(305, 1, 'action_completed_successfully', 'Departments successfully saved!', '2024-09-10 22:05:35', '2024-09-11 15:25:24', NULL, '', NULL),
(306, 1, 'action_completed_successfully', 'Departments successfully updated! (ID = -O6RSzQTXOqNGO_wnPnN)', '2024-09-10 23:37:39', '2024-09-11 15:25:24', NULL, '', NULL),
(307, 1, 'action_completed_successfully', 'Departments successfully updated! (ID = -O6RSzQTXOqNGO_wnPnN)', '2024-09-11 08:03:03', '2024-09-11 15:25:24', NULL, '', NULL),
(308, 1, 'action_completed_successfully', 'Departments successfully saved!', '2024-09-11 08:55:57', '2024-09-11 15:25:24', NULL, '', NULL),
(309, 1, 'action_completed_successfully', 'Departments successfully saved!', '2024-09-11 10:17:53', '2024-09-11 15:25:24', NULL, '', NULL),
(310, 1, 'action_completed_successfully', 'Departments successfully saved!', '2024-09-14 23:30:35', '2024-09-18 11:26:02', NULL, '', NULL),
(311, 1, 'action_completed_successfully', 'Status successfully updated! (ID = 5)', '2024-09-16 19:31:45', '2024-09-16 19:40:16', NULL, '', NULL),
(312, 1, 'action_completed_successfully', 'Website Decoration successfully saved!', '2024-09-17 18:47:44', '2024-09-18 11:26:02', NULL, '', NULL),
(313, 1, 'action_completed_successfully', 'Website Decoration successfully saved!', '2024-09-17 18:48:45', '2024-09-18 11:26:02', NULL, '', NULL),
(314, 1, 'action_completed_successfully', 'Website Decoration successfully updated! (ID = 12)', '2024-09-18 08:17:46', '2024-09-18 11:26:02', NULL, '', NULL),
(315, 1, 'action_completed_successfully', 'Website Decoration successfully updated! (ID = 43)', '2024-09-18 08:20:28', '2024-09-18 11:26:02', NULL, '', NULL),
(316, 1, 'action_completed_successfully', 'Website Decoration successfully updated! (ID = 43)', '2024-09-18 08:24:13', '2024-09-18 11:26:02', NULL, '', NULL),
(317, 1, 'action_completed_successfully', 'Website Decoration successfully saved!', '2024-09-18 08:34:18', '2024-09-18 11:26:02', NULL, '', NULL),
(318, 1, 'action_completed_successfully', 'Website Decoration successfully saved!', '2024-09-18 08:36:34', '2024-09-18 11:26:02', NULL, '', NULL),
(319, 1, 'action_completed_successfully', 'Website Decoration successfully updated! (ID = 44)', '2024-09-18 08:37:16', '2024-09-18 11:26:02', NULL, '', NULL),
(320, 1, 'action_completed_successfully', 'Website Decoration successfully deleted! (ID = 45)', '2024-09-18 08:40:18', '2024-09-18 11:26:02', NULL, '', NULL),
(321, 1, 'action_completed_successfully', 'Website Decoration successfully deleted! (ID = 44)', '2024-09-18 08:40:21', '2024-09-18 11:26:02', NULL, '', NULL),
(322, 1, 'action_completed_successfully', 'Favicon successfully updated! (ID = 6)', '2024-09-18 10:18:54', '2024-09-18 11:26:02', NULL, '', NULL),
(323, 1, 'action_completed_successfully', 'Favicon successfully updated! (ID = 6)', '2024-09-18 10:27:32', '2024-09-18 11:26:02', NULL, '', NULL),
(324, 1, 'action_completed_successfully', 'Logo successfully updated! (ID = 6)', '2024-09-18 10:28:34', '2024-09-18 11:26:02', NULL, '', NULL),
(325, 1, 'action_completed_successfully', 'Logo successfully updated! (ID = 4)', '2024-09-18 10:40:13', '2024-09-18 11:26:02', NULL, '', NULL),
(326, 1, 'action_completed_successfully', 'Favicon successfully updated! (ID = 4)', '2024-09-18 10:40:23', '2024-09-18 11:26:02', NULL, '', NULL),
(327, 1, 'action_completed_successfully', 'Favicon successfully updated! (ID = 3)', '2024-09-18 11:17:45', '2024-09-18 11:26:02', NULL, '', NULL),
(328, 1, 'action_completed_successfully', 'Logo successfully updated! (ID = 6)', '2024-09-18 11:23:14', '2024-09-18 11:26:02', NULL, '', NULL),
(329, 1, 'action_completed_successfully', 'Status successfully updated! (ID = 6)', '2024-09-18 16:03:22', '2024-09-20 12:19:24', NULL, '', NULL),
(330, 1, 'action_completed_successfully', 'Event Website successfully updated! (ID = 6)', '2024-09-18 16:03:28', '2024-09-18 16:04:41', NULL, '', NULL),
(331, 1, 'action_completed_successfully', 'Website Themes successfully updated! (ID = 1)', '2024-09-18 16:06:22', '2024-09-20 14:26:16', '2024-09-20 14:26:16', '', NULL),
(332, 1, 'action_completed_successfully', 'Website Themes successfully updated! (ID = 1)', '2024-09-18 16:06:42', '2024-09-20 14:26:09', '2024-09-20 14:26:09', '', NULL),
(333, 1, 'action_completed_successfully', 'Website Themes successfully updated! (ID = 1)', '2024-09-18 16:06:48', '2024-09-20 17:37:57', NULL, '', NULL),
(334, 1, 'action_completed_successfully', 'Website Decoration successfully updated! (ID = 6)', '2024-09-19 22:12:08', '2024-09-20 15:21:23', NULL, '', NULL),
(335, 1, 'action_completed_successfully', 'Website Themes successfully updated! (ID = 1)', '2024-09-20 13:51:28', '2024-09-20 17:50:39', NULL, 'http://localhost/me/omnitags/en/pengaturan/update_id_tema', NULL),
(339, 1, 'action_completed_successfully', 'Website Themes successfully updated! (ID = 1)', '2024-09-20 15:14:02', '2024-09-20 17:46:15', NULL, 'http://localhost/me/omnitags/en/pengaturan/update_id_tema', NULL);
INSERT INTO `ot_notifications` (`id`, `id_user`, `notif_type`, `description`, `created_at`, `read_at`, `deleted_at`, `action_url`, `updated_by`) VALUES
(340, 1, 'action_completed_successfully', 'Courses successfully updated! (ID = 300002)', '2024-09-22 18:16:13', '2024-10-08 13:11:38', NULL, 'http://localhost/me/omnitags/en/courses/update', NULL),
(341, 1, 'action_completed_successfully', 'Courses successfully updated! (ID = 300002)', '2024-09-22 18:16:24', '2024-10-08 13:11:38', NULL, 'http://localhost/me/omnitags/en/courses/update', 1),
(342, 1, 'action_completed_successfully', 'Courses successfully updated! (ID = 300002)', '2024-09-22 19:57:19', '2024-10-08 13:11:38', NULL, 'http://localhost/me/omnitags/en/courses/update', 1),
(343, 1, 'action_completed_successfully', 'Courses successfully updated! (ID = 300002)', '2024-09-22 20:11:39', '2024-10-08 13:11:38', NULL, 'http://localhost/me/omnitags/en/courses/update', NULL),
(344, 1, 'action_completed_successfully', 'Courses successfully updated! (ID = 300002)', '2024-09-22 20:13:13', '2024-10-08 13:11:38', NULL, 'http://localhost/me/omnitags/en/courses/update', NULL),
(345, 1, 'action_completed_successfully', 'Departments successfully updated! (ID = 400001)', '2024-09-22 21:46:01', '2024-10-08 13:11:38', NULL, 'http://localhost/me/omnitags/en/departments/update', NULL),
(346, 1, 'action_completed_successfully', 'Departments successfully updated! (ID = 400001)', '2024-09-22 21:51:46', '2024-10-08 13:11:38', NULL, 'http://localhost/me/omnitags/en/departments/update', NULL),
(347, 1, 'action_completed_successfully', 'License successfully deleted! (ID = 14)', '2024-09-23 10:49:53', '2024-10-08 13:11:38', NULL, 'http://localhost/me/omnitags/en/website_licenses/14/soft_delete', NULL),
(348, 1, 'action_completed_successfully', 'License successfully deleted! (ID = 14)', '2024-09-23 10:50:01', '2024-10-08 13:11:38', NULL, 'http://localhost/me/omnitags/en/website_licenses/14/restore', NULL),
(349, 1, 'action_completed_successfully', 'Courses successfully deleted! (ID = 300001)', '2024-09-23 18:24:45', '2024-10-08 13:11:38', NULL, 'http://localhost/me/omnitags/en/courses/300001/soft_delete', NULL),
(350, 1, 'action_completed_successfully', 'Courses successfully deleted! (ID = 300001)', '2024-09-23 18:24:55', '2024-09-24 07:33:38', NULL, 'http://localhost/me/omnitags/en/courses/300001/restore', NULL),
(351, 1, 'action_completed_successfully', 'Website Settings successfully updated! (ID = 1)', '2024-09-24 07:06:32', '2024-10-08 13:11:38', NULL, 'http://localhost/me/omnitags/en/pengaturan/update', NULL),
(352, 1, 'action_completed_successfully', 'Website Settings successfully updated! (ID = 1)', '2024-09-24 07:06:40', '2024-10-08 13:11:38', NULL, 'http://localhost/me/omnitags/en/pengaturan/1/push', NULL),
(353, 1, 'action_completed_successfully', 'Courses successfully updated! (ID = 300001)', '2024-09-24 14:13:06', '2024-10-08 13:11:38', NULL, 'http://localhost/me/omnitags/en/courses/8/push', NULL),
(354, 1, 'action_completed_successfully', 'Courses successfully updated! (ID = 300001)', '2024-09-24 14:13:14', '2024-10-08 13:11:38', NULL, 'http://localhost/me/omnitags/en/courses/update', NULL),
(355, 1, 'new_message_received', 'Selamat datang administrator Khen!', '2024-09-28 08:49:24', '2024-10-08 13:11:38', NULL, '', NULL),
(356, 1, 'new_message_received', 'Selamat datang administrator Khen!', '2024-09-28 08:49:24', '2024-10-08 13:11:38', NULL, '', NULL),
(357, 1, 'new_message_received', 'Selamat datang administrator Khen!', '2024-09-28 13:28:11', '2024-10-08 13:11:38', NULL, '', NULL),
(358, 1, 'new_message_received', 'Selamat datang administrator Khen!', '2024-09-28 13:28:12', '2024-10-08 13:11:38', NULL, '', NULL),
(359, 1, 'new_message_received', 'Selamat datang administrator Khen!', '2024-10-08 11:50:57', '2024-10-08 13:11:38', NULL, '', NULL),
(360, 1, 'new_message_received', 'Selamat datang administrator Khen!', '2024-10-08 11:50:57', '2024-10-08 13:11:38', NULL, '', NULL),
(361, 1, 'new_message_received', 'Selamat datang administrator Khen!', '2024-10-08 11:55:50', '2024-10-08 13:11:38', NULL, '', NULL),
(362, 1, 'new_message_received', 'Selamat datang administrator Khen!', '2024-10-08 11:55:51', '2024-10-08 13:11:38', NULL, '', NULL),
(363, 1, 'new_message_received', 'Selamat datang administrator Khen!', '2024-10-08 12:56:52', '2024-10-08 13:11:38', NULL, '', NULL),
(364, 1, 'action_completed_successfully', 'Website Decoration successfully updated! (ID = 6)', '2024-10-09 17:01:14', NULL, NULL, 'http://localhost/project/omnitags/ot_decoration/6/sync_theme', NULL),
(365, 1, 'action_completed_successfully', 'Website Decoration successfully updated! (ID = 6)', '2024-10-09 17:11:15', NULL, NULL, 'http://localhost/project/omnitags/ot_decoration/6/sync_theme', NULL),
(366, 1, 'action_completed_successfully', 'Website Decoration successfully updated! (ID = 12)', '2024-10-09 17:28:00', NULL, NULL, 'http://localhost/project/omnitags/ot_decoration/update', NULL),
(367, 1, 'action_completed_successfully', 'Website Decoration successfully updated! (ID = 43)', '2024-10-09 17:28:32', NULL, NULL, 'http://localhost/project/omnitags/ot_decoration/update', NULL),
(368, 1, 'action_completed_successfully', 'Website Decoration successfully updated! (ID = 42)', '2024-10-09 17:29:13', NULL, NULL, 'http://localhost/project/omnitags/ot_decoration/update', NULL),
(369, 1, 'action_completed_successfully', 'Website Decoration successfully updated! (ID = 28)', '2024-10-09 17:29:40', NULL, NULL, 'http://localhost/project/omnitags/ot_decoration/update', NULL),
(370, 1, 'action_completed_successfully', 'Website Decoration successfully updated! (ID = 27)', '2024-10-09 17:30:05', NULL, NULL, 'http://localhost/project/omnitags/ot_decoration/update', NULL),
(371, 1, 'action_completed_successfully', 'Website Decoration successfully updated! (ID = 7)', '2024-10-09 17:30:44', NULL, NULL, 'http://localhost/project/omnitags/ot_decoration/update', NULL),
(372, 1, 'action_completed_successfully', 'Website Decoration successfully updated! (ID = 20)', '2024-10-09 17:31:22', NULL, NULL, 'http://localhost/project/omnitags/ot_decoration/update', NULL),
(373, 1, 'action_completed_successfully', 'Website Decoration successfully updated! (ID = 24)', '2024-10-09 17:31:40', NULL, NULL, 'http://localhost/project/omnitags/ot_decoration/update', NULL),
(374, 1, 'action_completed_successfully', 'Website Decoration successfully updated! (ID = 21)', '2024-10-09 17:32:03', NULL, NULL, 'http://localhost/project/omnitags/ot_decoration/update', NULL),
(375, 1, 'action_completed_successfully', 'Website Decoration successfully updated! (ID = 19)', '2024-10-09 17:32:16', NULL, NULL, 'http://localhost/project/omnitags/ot_decoration/update', NULL),
(376, 1, 'action_completed_successfully', 'Website Decoration successfully updated! (ID = 9)', '2024-10-09 17:34:47', '2024-10-09 18:16:34', NULL, 'http://localhost/project/omnitags/ot_decoration/update', NULL),
(377, 1, 'action_completed_successfully', 'Favicon successfully updated! (ID = 3)', '2024-10-09 17:53:01', NULL, NULL, 'http://localhost/project/omnitags/ot_themes/update_favicon', NULL),
(378, 1, 'action_completed_successfully', 'Favicon successfully updated! (ID = 3)', '2024-10-09 17:53:25', NULL, NULL, 'http://localhost/project/omnitags/ot_themes/update_favicon', NULL),
(379, 1, 'action_completed_successfully', 'Website Themes successfully updated! (ID = 1)', '2024-10-10 13:13:08', NULL, NULL, 'http://localhost/project/omnitags/ot_website/update_id_theme', NULL),
(380, 1, 'action_completed_successfully', 'Website Themes successfully updated! (ID = 1)', '2024-10-10 13:13:12', NULL, NULL, 'http://localhost/project/omnitags/ot_website/update_id_theme', NULL),
(381, 3200010, 'new_message_received', 'Selamat datang tamu Yuriko!', '2024-10-17 20:05:23', NULL, NULL, '', NULL),
(382, 1, 'action_completed_successfully', 'Website Themes successfully saved!', '2026-04-18 09:38:01', NULL, NULL, 'http://localhost/others/omnitags/codeigniter3-omnitags/ot_themes/tambah', NULL),
(383, 1, 'action_completed_successfully', 'Favicon successfully updated! (ID = 7)', '2026-04-18 09:38:44', NULL, NULL, 'http://localhost/others/omnitags/codeigniter3-omnitags/ot_themes/update_favicon', NULL),
(384, 1, 'action_completed_successfully', 'Logo successfully updated! (ID = 7)', '2026-04-18 09:39:06', NULL, NULL, 'http://localhost/others/omnitags/codeigniter3-omnitags/ot_themes/update_logo', NULL),
(385, 1, 'action_completed_successfully', 'Photo successfully updated! (ID = 7)', '2026-04-18 09:39:23', NULL, NULL, 'http://localhost/others/omnitags/codeigniter3-omnitags/ot_themes/update_foto', NULL),
(386, 1, 'action_completed_successfully', 'Website Themes successfully updated! (ID = 1)', '2026-04-18 09:39:44', NULL, NULL, 'http://localhost/others/omnitags/codeigniter3-omnitags/ot_website/update_id_theme', NULL),
(387, 1, 'action_completed_successfully', 'Favicon successfully updated! (ID = 7)', '2026-04-18 09:40:54', NULL, NULL, 'http://localhost/others/omnitags/codeigniter3-omnitags/ot_themes/update_favicon', NULL),
(388, 1, 'action_completed_successfully', 'Logo successfully updated! (ID = 7)', '2026-04-18 09:41:05', NULL, NULL, 'http://localhost/others/omnitags/codeigniter3-omnitags/ot_themes/update_logo', NULL),
(389, 1, 'action_completed_successfully', 'Favicon successfully updated! (ID = 7)', '2026-04-18 09:42:58', NULL, NULL, 'http://localhost/others/omnitags/codeigniter3-omnitags/ot_themes/update_favicon', NULL),
(390, 1, 'action_completed_successfully', 'Website Themes successfully updated! (ID = 7)', '2026-04-18 09:43:34', NULL, NULL, 'http://localhost/others/omnitags/codeigniter3-omnitags/ot_themes/update', NULL),
(391, 1, 'action_completed_successfully', 'Favicon successfully updated! (ID = 7)', '2026-04-18 09:43:57', NULL, NULL, 'http://localhost/others/omnitags/codeigniter3-omnitags/ot_themes/update_favicon', NULL),
(392, 1, 'action_completed_successfully', 'Website Themes successfully updated! (ID = 6)', '2026-04-18 09:54:33', NULL, NULL, 'http://localhost/others/omnitags/codeigniter3-omnitags/ot_themes/update', NULL),
(393, 1, 'action_completed_successfully', 'Semesters successfully updated! (ID = 1)', '2026-04-19 15:07:02', NULL, NULL, 'http://localhost/others/omnitags/codeigniter3-omnitags/e8_semesters/update', NULL),
(394, 1, 'action_completed_successfully', 'Website Decoration successfully updated! (ID = 37)', '2026-04-21 07:56:50', NULL, NULL, 'http://localhost/others/omnitags/codeigniter3-omnitags/ot_decoration/update', NULL),
(395, 1, 'action_completed_successfully', 'Website Decoration successfully updated! (ID = 37)', '2026-04-21 07:57:24', NULL, NULL, 'http://localhost/others/omnitags/codeigniter3-omnitags/ot_decoration/update', NULL),
(396, 1, 'action_completed_successfully', 'Website Decoration successfully updated! (ID = 4)', '2026-04-21 08:00:13', NULL, NULL, 'http://localhost/others/omnitags/codeigniter3-omnitags/ot_decoration/update', NULL),
(397, 1, 'action_completed_successfully', 'Website Decoration successfully updated! (ID = 41)', '2026-04-21 08:01:12', NULL, NULL, 'http://localhost/others/omnitags/codeigniter3-omnitags/ot_decoration/update', NULL),
(398, 1, 'action_completed_successfully', 'Website Decoration successfully updated! (ID = 40)', '2026-04-21 08:02:01', NULL, NULL, 'http://localhost/others/omnitags/codeigniter3-omnitags/ot_decoration/update', NULL),
(399, 1, 'action_completed_successfully', 'Website Decoration successfully updated! (ID = 39)', '2026-04-21 08:05:02', NULL, NULL, 'http://localhost/others/omnitags/codeigniter3-omnitags/ot_decoration/update', NULL),
(400, 1, 'action_completed_successfully', 'Website Decoration successfully updated! (ID = 11)', '2026-04-21 08:05:52', NULL, NULL, 'http://localhost/others/omnitags/codeigniter3-omnitags/ot_decoration/update', NULL),
(401, 1, 'action_completed_successfully', 'Scheduled Classes successfully updated! (ID = 8)', '2026-04-21 09:09:19', NULL, NULL, 'https://troublesomely-ductless-merna.ngrok-free.dev/others/omnitags/codeigniter3-omnitags/e13_scheduled_classes/update', NULL),
(402, 1, 'action_completed_successfully', 'Semesters successfully updated! (ID = 1)', '2026-04-22 15:47:24', NULL, NULL, 'http://localhost/others/omnitags/codeigniter3-omnitags/e8_semesters/update', NULL),
(403, 1, 'action_completed_successfully', 'Semesters successfully updated! (ID = 1)', '2026-04-22 15:47:31', NULL, NULL, 'http://localhost/others/omnitags/codeigniter3-omnitags/e8_semesters/update', NULL),
(404, 1, 'action_completed_successfully', 'Semesters successfully updated! (ID = 1)', '2026-04-22 15:47:47', NULL, NULL, 'http://localhost/others/omnitags/codeigniter3-omnitags/e8_semesters/update', NULL),
(405, 1, 'action_completed_successfully', 'Semesters successfully updated! (ID = 1)', '2026-04-22 15:48:23', NULL, NULL, 'http://localhost/others/omnitags/codeigniter3-omnitags/e8_semesters/update', NULL),
(406, 1, 'action_completed_successfully', 'Jadwal Kuliah successfully deleted! (ID = 10)', '2026-04-22 15:54:40', NULL, NULL, 'http://localhost/others/omnitags/codeigniter3-omnitags/e13_scheduled_classes/10/soft_delete', NULL),
(407, 1, 'action_completed_successfully', 'Dosen successfully saved!', '2026-04-22 16:06:51', NULL, NULL, 'http://localhost/others/omnitags/codeigniter3-omnitags/e9_lecturers/tambah', NULL),
(408, 1, 'action_completed_successfully', 'Dosen successfully updated! (ID = 400003)', '2026-04-22 16:07:13', NULL, NULL, 'http://localhost/others/omnitags/codeigniter3-omnitags/e9_lecturers/update', NULL),
(409, 1, 'action_completed_successfully', 'Ruangan successfully saved!', '2026-04-22 18:55:27', NULL, NULL, 'http://localhost/others/omnitags/codeigniter3-omnitags/e10_rooms/tambah', NULL),
(410, 1, 'action_completed_successfully', 'Ruangan successfully deleted! (ID = 400003)', '2026-04-22 18:55:36', NULL, NULL, 'http://localhost/others/omnitags/codeigniter3-omnitags/e10_rooms/400003/soft_delete', NULL),
(411, 1, 'action_completed_successfully', 'Mata Kuliah successfully saved!', '2026-04-22 18:57:32', NULL, NULL, 'http://localhost/others/omnitags/codeigniter3-omnitags/e11_courses/tambah', NULL),
(412, 1, 'action_completed_successfully', 'Mata Kuliah successfully updated! (ID = 400003)', '2026-04-22 18:57:40', NULL, NULL, 'http://localhost/others/omnitags/codeigniter3-omnitags/e11_courses/update', NULL),
(413, 1, 'action_completed_successfully', 'Mata Kuliah successfully deleted! (ID = 400003)', '2026-04-22 18:57:48', NULL, NULL, 'http://localhost/others/omnitags/codeigniter3-omnitags/e11_courses/400003/soft_delete', NULL),
(414, 1, 'action_completed_successfully', 'Dosen successfully deleted! (ID = 400003)', '2026-04-22 19:03:36', NULL, NULL, 'http://localhost/others/omnitags/codeigniter3-omnitags/e9_lecturers/400003/soft_delete', NULL),
(415, 1, 'action_completed_successfully', 'Rencana Kuliah successfully saved!', '2026-04-22 19:54:39', NULL, NULL, 'http://localhost/others/omnitags/codeigniter3-omnitags/e12_course_offerings/tambah', NULL),
(416, 1, 'action_completed_successfully', 'Rencana Kuliah successfully saved!', '2026-04-22 19:56:35', NULL, NULL, 'http://localhost/others/omnitags/codeigniter3-omnitags/e12_course_offerings/tambah', NULL),
(417, 1, 'action_completed_successfully', 'Semester successfully saved!', '2026-04-22 20:06:09', NULL, NULL, 'http://localhost/others/omnitags/codeigniter3-omnitags/e8_semesters/tambah', NULL),
(418, 1, 'action_completed_successfully', 'Semester successfully updated! (ID = 800003)', '2026-04-22 20:06:27', NULL, NULL, 'http://localhost/others/omnitags/codeigniter3-omnitags/e8_semesters/update', NULL),
(419, 1, 'action_completed_successfully', 'Dosen successfully saved!', '2026-04-22 20:07:48', NULL, NULL, 'http://localhost/others/omnitags/codeigniter3-omnitags/e9_lecturers/tambah', NULL),
(420, 1, 'action_completed_successfully', 'Ruangan successfully saved!', '2026-04-22 20:09:15', NULL, NULL, 'http://localhost/others/omnitags/codeigniter3-omnitags/e10_rooms/tambah', NULL),
(421, 1, 'action_completed_successfully', 'Ruangan successfully deleted! (ID = 400009)', '2026-04-22 20:09:30', NULL, NULL, 'http://localhost/others/omnitags/codeigniter3-omnitags/e10_rooms/400009/soft_delete', NULL),
(422, 1, 'action_completed_successfully', 'Mata Kuliah successfully saved!', '2026-04-22 20:10:10', NULL, NULL, 'http://localhost/others/omnitags/codeigniter3-omnitags/e11_courses/tambah', NULL),
(423, 1, 'action_completed_successfully', 'Semester successfully updated! (ID = 800003)', '2026-04-22 20:23:17', NULL, NULL, 'http://localhost/others/omnitags/codeigniter3-omnitags/e8_semesters/update', NULL),
(424, 1, 'action_completed_successfully', 'Ruangan successfully saved!', '2026-04-22 20:31:01', NULL, NULL, 'http://localhost/others/omnitags/codeigniter3-omnitags/e10_rooms/tambah', NULL),
(425, 1, 'action_completed_successfully', 'Ruangan successfully saved!', '2026-04-22 20:31:17', NULL, NULL, 'http://localhost/others/omnitags/codeigniter3-omnitags/e10_rooms/tambah', NULL),
(426, 1, 'action_completed_successfully', 'Semester successfully updated! (ID = 800003)', '2026-04-22 20:55:28', NULL, NULL, 'http://localhost/others/omnitags/codeigniter3-omnitags/e8_semesters/6/push', NULL),
(427, 1, 'action_completed_successfully', 'Semester successfully updated! (ID = 800003)', '2026-04-22 20:55:50', NULL, NULL, 'http://localhost/others/omnitags/codeigniter3-omnitags/e8_semesters/7/push', NULL),
(428, 1, 'action_completed_successfully', 'Semester successfully updated! (ID = 2)', '2026-05-11 20:45:07', NULL, NULL, 'http://localhost/others/omnitags/codeigniter3-omnitags/e8_semesters/update', NULL),
(429, 1, 'action_completed_successfully', 'Semester successfully saved!', '2026-05-11 20:47:20', '2026-06-24 20:11:45', NULL, 'http://localhost/others/omnitags/codeigniter3-omnitags/e8_semesters/tambah', NULL),
(430, 1, 'action_completed_successfully', 'Jurusan successfully updated! (ID = 1400001)', '2026-05-30 15:32:03', NULL, NULL, 'http://127.0.0.1:8000/e14_jurusan/tambah', NULL),
(431, 1, 'action_completed_successfully', 'Fakultas successfully updated! (ID = 1400003)', '2026-07-02 19:39:56', NULL, NULL, 'http://localhost:8888/others/omnitags/codeigniter3-omnitags/e14_jurusan/tambah', NULL);

--
-- Triggers `ot_notifications`
--
DELIMITER $$
CREATE TRIGGER `before_update_ot_notifications_history` BEFORE UPDATE ON `ot_notifications` FOR EACH ROW BEGIN
            INSERT INTO ot_notifications_history 
            SET 
                id_history = NULL,
                id = OLD.id, id_user = OLD.id_user, notif_type = OLD.notif_type, description = OLD.description, created_at = OLD.created_at, read_at = OLD.read_at, deleted_at = OLD.deleted_at, action_url = OLD.action_url, updated_by = OLD.updated_by;
        END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `ot_notifications_history`
--

CREATE TABLE `ot_notifications_history` (
  `id_history` int UNSIGNED NOT NULL,
  `id` int NOT NULL,
  `id_user` int NOT NULL,
  `notif_type` varchar(255) NOT NULL,
  `description` text,
  `created_at` datetime NOT NULL,
  `read_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `action_url` text NOT NULL,
  `updated_by` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `ot_notifications_history`
--

INSERT INTO `ot_notifications_history` (`id_history`, `id`, `id_user`, `notif_type`, `description`, `created_at`, `read_at`, `deleted_at`, `action_url`, `updated_by`) VALUES
(1, 342, 1, 'action_completed_successfully', 'Courses successfully updated! (ID = 300002)', '2024-09-22 19:57:19', NULL, NULL, 'http://localhost/me/omnitags/en/courses/update', NULL),
(2, 341, 1, 'action_completed_successfully', 'Courses successfully updated! (ID = 300002)', '2024-09-22 18:16:24', NULL, NULL, 'http://localhost/me/omnitags/en/courses/update', NULL),
(3, 342, 1, 'action_completed_successfully', 'Courses successfully updated! (ID = 300002)', '2024-09-22 19:57:19', NULL, '2024-09-22 20:10:22', 'http://localhost/me/omnitags/en/courses/update', 1),
(4, 341, 1, 'action_completed_successfully', 'Courses successfully updated! (ID = 300002)', '2024-09-22 18:16:24', NULL, '2024-09-22 20:10:27', 'http://localhost/me/omnitags/en/courses/update', 1),
(5, 350, 1, 'action_completed_successfully', 'Courses successfully deleted! (ID = 300001)', '2024-09-23 18:24:55', NULL, NULL, 'http://localhost/me/omnitags/en/courses/300001/restore', NULL),
(6, 350, 1, 'action_completed_successfully', 'Courses successfully deleted! (ID = 300001)', '2024-09-23 18:24:55', '2024-09-24 07:33:37', NULL, 'http://localhost/me/omnitags/en/courses/300001/restore', NULL),
(7, 340, 1, 'action_completed_successfully', 'Courses successfully updated! (ID = 300002)', '2024-09-22 18:16:13', NULL, NULL, 'http://localhost/me/omnitags/en/courses/update', NULL),
(8, 341, 1, 'action_completed_successfully', 'Courses successfully updated! (ID = 300002)', '2024-09-22 18:16:24', NULL, NULL, 'http://localhost/me/omnitags/en/courses/update', 1),
(9, 342, 1, 'action_completed_successfully', 'Courses successfully updated! (ID = 300002)', '2024-09-22 19:57:19', NULL, NULL, 'http://localhost/me/omnitags/en/courses/update', 1),
(10, 343, 1, 'action_completed_successfully', 'Courses successfully updated! (ID = 300002)', '2024-09-22 20:11:39', NULL, NULL, 'http://localhost/me/omnitags/en/courses/update', NULL),
(11, 344, 1, 'action_completed_successfully', 'Courses successfully updated! (ID = 300002)', '2024-09-22 20:13:13', NULL, NULL, 'http://localhost/me/omnitags/en/courses/update', NULL),
(12, 345, 1, 'action_completed_successfully', 'Departments successfully updated! (ID = 400001)', '2024-09-22 21:46:01', NULL, NULL, 'http://localhost/me/omnitags/en/departments/update', NULL),
(13, 346, 1, 'action_completed_successfully', 'Departments successfully updated! (ID = 400001)', '2024-09-22 21:51:46', NULL, NULL, 'http://localhost/me/omnitags/en/departments/update', NULL),
(14, 347, 1, 'action_completed_successfully', 'License successfully deleted! (ID = 14)', '2024-09-23 10:49:53', NULL, NULL, 'http://localhost/me/omnitags/en/website_licenses/14/soft_delete', NULL),
(15, 348, 1, 'action_completed_successfully', 'License successfully deleted! (ID = 14)', '2024-09-23 10:50:01', NULL, NULL, 'http://localhost/me/omnitags/en/website_licenses/14/restore', NULL),
(16, 349, 1, 'action_completed_successfully', 'Courses successfully deleted! (ID = 300001)', '2024-09-23 18:24:45', NULL, NULL, 'http://localhost/me/omnitags/en/courses/300001/soft_delete', NULL),
(17, 351, 1, 'action_completed_successfully', 'Website Settings successfully updated! (ID = 1)', '2024-09-24 07:06:32', NULL, NULL, 'http://localhost/me/omnitags/en/pengaturan/update', NULL),
(18, 352, 1, 'action_completed_successfully', 'Website Settings successfully updated! (ID = 1)', '2024-09-24 07:06:40', NULL, NULL, 'http://localhost/me/omnitags/en/pengaturan/1/push', NULL),
(19, 353, 1, 'action_completed_successfully', 'Courses successfully updated! (ID = 300001)', '2024-09-24 14:13:06', NULL, NULL, 'http://localhost/me/omnitags/en/courses/8/push', NULL),
(20, 354, 1, 'action_completed_successfully', 'Courses successfully updated! (ID = 300001)', '2024-09-24 14:13:14', NULL, NULL, 'http://localhost/me/omnitags/en/courses/update', NULL),
(21, 355, 1, 'new_message_received', 'Selamat datang administrator Khen!', '2024-09-28 08:49:24', NULL, NULL, '', NULL),
(22, 356, 1, 'new_message_received', 'Selamat datang administrator Khen!', '2024-09-28 08:49:24', NULL, NULL, '', NULL),
(23, 357, 1, 'new_message_received', 'Selamat datang administrator Khen!', '2024-09-28 13:28:11', NULL, NULL, '', NULL),
(24, 358, 1, 'new_message_received', 'Selamat datang administrator Khen!', '2024-09-28 13:28:12', NULL, NULL, '', NULL),
(25, 359, 1, 'new_message_received', 'Selamat datang administrator Khen!', '2024-10-08 11:50:57', NULL, NULL, '', NULL),
(26, 360, 1, 'new_message_received', 'Selamat datang administrator Khen!', '2024-10-08 11:50:57', NULL, NULL, '', NULL),
(27, 361, 1, 'new_message_received', 'Selamat datang administrator Khen!', '2024-10-08 11:55:50', NULL, NULL, '', NULL),
(28, 362, 1, 'new_message_received', 'Selamat datang administrator Khen!', '2024-10-08 11:55:51', NULL, NULL, '', NULL),
(29, 363, 1, 'new_message_received', 'Selamat datang administrator Khen!', '2024-10-08 12:56:52', NULL, NULL, '', NULL),
(30, 376, 1, 'action_completed_successfully', 'Website Decoration successfully updated! (ID = 9)', '2024-10-09 17:34:47', NULL, NULL, 'http://localhost/project/omnitags/ot_decoration/update', NULL),
(377, 429, 1, 'action_completed_successfully', 'Semester successfully saved!', '2026-05-11 20:47:20', '2026-06-24 20:11:45', NULL, 'http://localhost/others/omnitags/codeigniter3-omnitags/e8_semesters/tambah', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `ot_notif_type`
--

CREATE TABLE `ot_notif_type` (
  `id_notif_type` int NOT NULL,
  `notif_type` varchar(40) NOT NULL,
  `title` varchar(255) NOT NULL,
  `icon` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `ot_notif_type`
--

INSERT INTO `ot_notif_type` (`id_notif_type`, `notif_type`, `title`, `icon`) VALUES
(1, 'new_notification_available', 'Anda memiliki notifikasi baru', '<i class=\"fas fa-bell\"></i>'),
(2, 'new_message_received', 'Anda memiliki pesan baru.', '<i class=\"fas fa-envelope\"></i>'),
(4, 'important_message_warning', 'Peringatan: Pesan penting', '<i class=\"fas fa-exclamation-triangle\"></i>'),
(5, 'action_completed_successfully', 'Berhasil!', '<i class=\"fas fa-check-circle\"></i>'),
(6, 'informational_note', 'Informasi: Harap diperhatikan.', '<i class=\"fas fa-info-circle\"></i>'),
(8, 'action_failed_error', 'Kesalahan', '<i class=\"fas fa-times-circle\"></i>'),
(9, 'need_assistance_help', 'Butuh bantuan?', '<i class=\"fas fa-question-circle\"></i>'),
(11, 'positive_feedback_received', 'Menghargai masukan Anda.', '<i class=\"fas fa-thumbs-up\"></i>'),
(12, 'negative_feedback_received', 'Masukan Anda dicatat', '<i class=\"fas fa-thumbs-down\"></i>'),
(13, 'upcoming_event_reminder', 'Acara akan datang', '<i class=\"fas fa-calendar\"></i>');

-- --------------------------------------------------------

--
-- Table structure for table `ot_notif_type_history`
--

CREATE TABLE `ot_notif_type_history` (
  `id_history` int UNSIGNED NOT NULL,
  `id_notif_type` int NOT NULL,
  `notif_type` varchar(40) NOT NULL,
  `title` varchar(255) NOT NULL,
  `icon` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Table structure for table `ot_pages`
--

CREATE TABLE `ot_pages` (
  `id` int NOT NULL,
  `page_url` text NOT NULL,
  `page_name` varchar(255) NOT NULL,
  `created_at` datetime NOT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `updated_by` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `ot_pages`
--

INSERT INTO `ot_pages` (`id`, `page_url`, `page_name`, `created_at`, `deleted_at`, `updated_by`) VALUES
(1, 'http://localhost:8888/others/omnitags/codeigniter3-omnitags/login', 'login', '2026-05-22 21:53:02', NULL, NULL),
(2, 'http://localhost:8888/others/omnitags/codeigniter3-omnitags/dashboard', 'dashboard', '2026-05-22 21:54:25', NULL, NULL),
(3, 'http://127.0.0.1:8000', '/', '2026-05-29 19:57:11', NULL, NULL),
(4, 'http://localhost:8888/others/omnitags/laravel11/public', '/', '2026-05-29 20:00:29', NULL, NULL),
(5, 'http://127.0.0.1:8000/assets/img/ot_themes/college_logo.png', 'assets/img/ot_themes/college_logo.png', '2026-05-29 20:11:55', NULL, NULL),
(6, 'http://127.0.0.1:8000/assets/img/ot_themes/college_favicon.png', 'assets/img/ot_themes/college_favicon.png', '2026-05-29 20:11:56', NULL, NULL),
(7, 'http://localhost/me/omnitags/en/departments', 'en/departments', '2024-09-17 08:37:58', NULL, NULL),
(8, 'http://localhost/me/omnitags/en/login', 'en/login', '2024-09-17 10:12:07', NULL, NULL),
(9, 'http://localhost/me/omnitags/en/dashboard', 'en/dashboard', '2024-09-17 10:19:55', NULL, NULL),
(10, 'http://localhost/me/omnitags/en/departments/admin', 'en/departments/admin', '2024-09-17 10:19:59', NULL, NULL),
(11, 'http://localhost/me/omnitags/en/pengaturan/profil', 'en/pengaturan/profil', '2024-09-17 10:20:01', NULL, NULL),
(12, 'http://localhost/me/omnitags/en/decoration/admin', 'en/decoration/admin', '2024-09-17 10:20:05', NULL, NULL),
(13, 'http://localhost/me/omnitags/en/majors/admin/?source=nav', 'en/majors/admin', '2024-09-17 10:35:44', NULL, NULL),
(14, 'http://localhost/me/omnitags/en/website_notifications/daftar/?source=nav', 'en/website_notifications/daftar', '2024-09-17 10:54:43', NULL, NULL),
(15, 'http://localhost/me/omnitags/en/pengaturan/profil/?source=nav', 'en/pengaturan/profil', '2024-09-17 11:06:52', NULL, NULL),
(16, 'http://localhost/me/omnitags/en/user/profil/?source=nav', 'en/user/profil', '2024-09-17 11:06:54', NULL, NULL),
(17, 'http://localhost/me/omnitags/en/website_clicks/admin', 'en/website_clicks/admin', '2024-09-17 12:04:32', NULL, NULL),
(18, 'http://localhost/me/omnitags/en/website_clicks/laporan', 'en/website_clicks/laporan', '2024-09-17 12:07:01', NULL, NULL),
(19, 'http://localhost/me/omnitags/en/website_pages/admin', 'en/website_pages/admin', '2024-09-17 12:11:54', NULL, NULL),
(20, 'http://localhost/me/omnitags/en', 'en', '2024-09-17 17:56:18', NULL, NULL),
(21, 'http://localhost/me/omnitags/en/home', 'en/home', '2024-09-17 18:00:12', NULL, NULL),
(22, 'http://localhost/me/omnitags/en/departments/?source=nav', 'en/departments', '2024-09-17 18:00:16', NULL, NULL),
(23, 'http://localhost/me/omnitags/en/website_themes/admin', 'en/website_themes/admin', '2024-09-18 10:18:39', NULL, NULL),
(24, 'http://localhost/me/omnitags/en/events/admin', 'en/events/admin', '2024-09-18 13:29:33', NULL, NULL),
(25, 'http://localhost/me/omnitags/en/events/5', 'en/events/5', '2024-09-18 13:29:41', NULL, NULL),
(26, 'http://localhost/me/omnitags/en/departments/admin/?source=nav', 'en/departments/admin', '2024-09-18 16:04:22', NULL, NULL),
(27, 'http://localhost/me/omnitags/en/website_notifications/330/detail/?source=nav', 'en/website_notifications/330/detail', '2024-09-18 16:04:40', NULL, NULL),
(28, 'http://localhost/me/omnitags/en/website_notifications/330/detail/?refresh=true', 'en/website_notifications/330/detail', '2024-09-18 16:04:41', NULL, NULL),
(29, 'http://localhost/me/omnitags/en/user/admin/?source=nav', 'en/user/admin', '2024-09-18 16:04:58', NULL, NULL),
(30, 'http://localhost/me/omnitags/en/website_notif_type/admin', 'en/website_notif_type/admin', '2024-09-18 16:05:36', NULL, NULL),
(31, 'http://localhost/me/omnitags/en/website_licenses/admin', 'en/website_licenses/admin', '2024-09-18 16:05:53', NULL, NULL),
(32, 'http://localhost/me/omnitags/en/website_sosmed/admin', 'en/website_sosmed/admin', '2024-09-18 16:05:59', NULL, NULL),
(33, 'http://localhost/me/omnitags/en/majors/200001/detail', 'en/majors/200001/detail', '2024-09-18 21:27:22', NULL, NULL),
(34, 'http://localhost/me/omnitags/en/faculty_projects/admin/?source=nav', 'en/faculty_projects/admin', '2024-09-19 15:15:05', NULL, NULL),
(35, 'http://localhost/me/omnitags/en/decoration/admin/?txt_id_theme=7&search=', 'en/decoration/admin', '2024-09-19 22:10:51', NULL, NULL),
(36, 'http://localhost/me/omnitags/en/decoration/admin/?txt_id_theme=6&search=', 'en/decoration/admin', '2024-09-19 22:12:06', NULL, NULL),
(37, 'http://localhost/me/omnitags/en/login/?source=nav', 'en/login', '2024-09-20 09:19:58', NULL, NULL),
(38, 'http://localhost/me/omnitags/en/website_notifications/334/?source=nav', 'en/website_notifications/334', '2024-09-20 12:18:39', NULL, NULL),
(39, 'http://localhost/me/omnitags/en/faculty/admin/?source=nav', 'en/faculty/admin', '2024-09-20 13:56:07', NULL, NULL),
(40, 'http://localhost/me/omnitags/en/website_notifications/335/?source=nav', 'en/website_notifications/335', '2024-09-20 15:13:20', NULL, NULL),
(41, 'http://localhost/me/omnitags/en/website_notifications/daftar', 'en/website_notifications/daftar', '2024-09-20 15:13:22', NULL, NULL),
(42, 'http://localhost/me/omnitags/en/website_notifications/333/?source=nav', 'en/website_notifications/333', '2024-09-20 15:13:25', NULL, NULL),
(43, 'http://localhost/me/omnitags/en/website_notifications/339/detail/?source=nav', 'en/website_notifications/339/detail', '2024-09-20 15:16:26', NULL, NULL),
(44, 'http://localhost/me/omnitags/en/website_notifications/334/detail/?source=nav', 'en/website_notifications/334/detail', '2024-09-20 15:21:23', NULL, NULL),
(45, 'http://localhost/me/omnitags/en/website_notifications/339/?source=nav', 'en/website_notifications/339', '2024-09-20 15:37:07', NULL, NULL),
(46, 'http://localhost/me/omnitags/en/website_notifications/333/detail/?source=nav', 'en/website_notifications/333/detail', '2024-09-20 17:37:57', NULL, NULL),
(47, 'http://localhost/me/omnitags/en/website_notifications/339/detail/?refresh=true', 'en/website_notifications/339/detail', '2024-09-20 17:43:27', NULL, NULL),
(48, 'http://localhost/me/omnitags/en/website_notifications/335/detail/?source=nav', 'en/website_notifications/335/detail', '2024-09-20 17:46:17', NULL, NULL),
(49, 'http://localhost/me/omnitags/en/website_notifications/335/detail/?refresh=true', 'en/website_notifications/335/detail', '2024-09-20 17:46:18', NULL, NULL),
(50, 'http://localhost/me/omnitags/en/students/admin/?source=nav', 'en/students/admin', '2024-09-20 20:13:34', NULL, NULL),
(51, 'http://localhost/me/omnitags/en/?source=nav', 'en', '2024-09-20 20:14:08', NULL, NULL),
(52, 'http://localhost/me/omnitags/en/majors/archive', 'en/majors/archive', '2024-09-22 09:20:55', NULL, NULL),
(53, 'http://localhost/me/omnitags/en/decoration/archive', 'en/decoration/archive', '2024-09-22 09:29:06', NULL, NULL),
(54, 'http://localhost/me/omnitags/en/gallery/archive', 'en/gallery/archive', '2024-09-22 09:29:53', NULL, NULL),
(55, 'http://localhost/me/omnitags/en/website_notifications/archive', 'en/website_notifications/archive', '2024-09-22 09:35:26', NULL, NULL),
(56, 'http://localhost/me/omnitags/en/courses/admin/?source=nav', 'en/courses/admin', '2024-09-22 09:43:30', NULL, NULL),
(57, 'http://localhost/me/omnitags/en/faculty/archive', 'en/faculty/archive', '2024-09-22 11:18:42', NULL, NULL),
(58, 'http://localhost/me/omnitags/en/decoration/43/history', 'en/decoration/43/history', '2024-09-22 17:32:42', NULL, NULL),
(59, 'http://localhost/me/omnitags/en/courses/300002/history', 'en/courses/300002/history', '2024-09-22 18:11:13', NULL, NULL),
(60, 'http://localhost/me/omnitags/en/departments/400003/history', 'en/departments/400003/history', '2024-09-22 20:02:25', NULL, NULL),
(61, 'http://localhost/me/omnitags/assets/img/departments', 'assets/img/departments', '2024-09-22 20:02:25', NULL, NULL),
(62, 'http://localhost/me/omnitags/en/courses/admin', 'en/courses/admin', '2024-09-22 20:09:37', NULL, NULL),
(63, 'http://localhost/me/omnitags/en/courses/archive', 'en/courses/archive', '2024-09-22 20:10:09', NULL, NULL),
(64, 'http://localhost/me/omnitags/assets/img/tabel_b7/college_uvers_levato_favicon.jpg', 'assets/img/tabel_b7/college_uvers_levato_favicon.jpg', '2024-09-22 20:10:42', NULL, NULL),
(65, 'http://localhost/me/omnitags/assets/popper.min.js.map', 'assets/popper.min.js.map', '2024-09-22 21:30:17', NULL, NULL),
(66, 'http://localhost/me/omnitags/en/departments/archive', 'en/departments/archive', '2024-09-22 21:36:22', NULL, NULL),
(67, 'http://localhost/me/omnitags/en/courses/300001/history', 'en/courses/300001/history', '2024-09-22 21:50:31', NULL, NULL),
(68, 'http://localhost/me/omnitags/en/departments/400002/history', 'en/departments/400002/history', '2024-09-22 21:52:26', NULL, NULL),
(69, 'http://localhost/me/omnitags/en/pengaturan/1/history', 'en/pengaturan/1/history', '2024-09-22 22:02:21', NULL, NULL),
(70, 'http://localhost/me/omnitags/en/majors/200001/history', 'en/majors/200001/history', '2024-09-22 22:04:48', NULL, NULL),
(71, 'http://localhost/me/omnitags/en/invalid', 'en/invalid', '2024-09-23 10:46:34', NULL, NULL),
(72, 'http://localhost/me/omnitags/en/website_licenses/13/history', 'en/website_licenses/13/history', '2024-09-23 10:48:13', NULL, NULL),
(73, 'http://localhost/me/omnitags/en/website_licenses/archive', 'en/website_licenses/archive', '2024-09-23 10:49:45', NULL, NULL),
(74, 'http://localhost/me/omnitags/en/project_type/admin/?source=nav', 'en/project_type/admin', '2024-09-23 12:19:49', NULL, NULL),
(75, 'http://localhost/me/omnitags/en/project_type/700001/history', 'en/project_type/700001/history', '2024-09-23 12:19:56', NULL, NULL),
(76, 'http://localhost/me/omnitags/en/website_notifications/350/detail/?source=nav', 'en/website_notifications/350/detail', '2024-09-24 07:33:37', NULL, NULL),
(77, 'http://localhost/me/omnitags/en/website_notifications/350/detail/?refresh=true', 'en/website_notifications/350/detail', '2024-09-24 07:33:38', NULL, NULL),
(78, 'http://localhost/me/omnitags/en/enrollments/admin/?source=nav', 'en/enrollments/admin', '2024-09-24 07:34:01', NULL, NULL),
(79, 'http://localhost/me/omnitags/en/enrollments/800001/history', 'en/enrollments/800001/history', '2024-09-24 07:34:25', NULL, NULL),
(80, 'http://localhost/me/omnitags/en/enrollments/admin', 'en/enrollments/admin', '2024-09-24 08:09:04', NULL, NULL),
(81, 'http://localhost/me/omnitags/en/user/8/history', 'en/user/8/history', '2024-09-24 08:09:13', NULL, NULL),
(82, 'http://localhost/me/omnitags/en/user/7/history', 'en/user/7/history', '2024-09-24 09:46:54', NULL, NULL),
(83, 'http://localhost/me/omnitags/en/user/archive', 'en/user/archive', '2024-09-24 09:49:25', NULL, NULL),
(84, 'http://localhost/me/omnitags/en/website_pages/laporan', 'en/website_pages/laporan', '2024-09-24 10:00:21', NULL, NULL),
(85, 'http://localhost/me/omnitags/en/students_projects/admin/?source=nav', 'en/students_projects/admin', '2024-09-24 14:14:20', NULL, NULL),
(86, 'http://localhost/project/omnitags/en', 'en', '2024-09-26 17:56:54', NULL, NULL),
(87, 'http://localhost/project/omnitags/en/home', 'en/home', '2024-09-26 17:56:56', NULL, NULL),
(88, 'http://localhost/project/omnitags/en/dashboard', 'en/dashboard', '2024-09-26 17:57:32', NULL, NULL),
(89, 'http://localhost/project/omnitags/en/majors/admin/?source=nav', 'en/majors/admin', '2024-09-26 17:57:37', NULL, NULL),
(90, 'http://localhost/project/omnitags/en/login/?source=nav', 'en/login', '2024-09-26 18:05:34', NULL, NULL),
(91, 'http://localhost/project/omnitags/assets/img/website_themes/college_foto.jpg', 'assets/img/website_themes/college_foto.jpg', '2024-09-26 18:05:35', NULL, NULL),
(92, 'http://localhost/project/omnitags/assets/img/decoration/dashboard.png', 'assets/img/decoration/dashboard.png', '2024-09-26 18:05:37', NULL, NULL),
(93, 'http://localhost/project/omnitags/assets/img/website_themes/college_logo.png', 'assets/img/website_themes/college_logo.png', '2024-09-26 18:05:37', NULL, NULL),
(94, 'http://localhost/project/omnitags/assets/img/website_themes/college_favicon.png', 'assets/img/website_themes/college_favicon.png', '2024-09-26 18:05:37', NULL, NULL),
(95, 'http://localhost/project/omnitags/en/pengaturan/profil/?source=nav', 'en/pengaturan/profil', '2024-09-26 18:06:00', NULL, NULL),
(96, 'http://localhost/project/omnitags/invalid', 'invalid', '2024-09-26 21:15:44', NULL, NULL),
(97, 'http://localhost/project/omnitags/home', 'home', '2024-09-26 21:15:46', NULL, NULL),
(98, 'http://localhost/project/omnitags/login/?source=nav', 'login', '2024-09-26 21:15:48', NULL, NULL),
(99, 'http://localhost/project/omnitags/dashboard', 'dashboard', '2024-09-26 21:15:49', NULL, NULL),
(100, 'http://localhost/project/omnitags/pengaturan/profil/?source=nav', 'pengaturan/profil', '2024-09-26 21:15:53', NULL, NULL),
(101, 'http://localhost/project/omnitags/faculty_projects/admin/?source=nav', 'faculty_projects/admin', '2024-09-26 22:13:16', NULL, NULL),
(102, 'http://localhost/project/omnitags/pengaturan/profil', 'pengaturan/profil', '2024-09-26 22:13:21', NULL, NULL),
(103, 'http://localhost/project/omnitags/courses/admin/?source=nav', 'courses/admin', '2024-09-26 22:16:55', NULL, NULL),
(104, 'http://localhost/project/omnitags/courses/admin', 'courses/admin', '2024-09-26 22:16:59', NULL, NULL),
(105, 'http://localhost/project/omnitags/website_clicks/admin', 'website_clicks/admin', '2024-09-26 22:35:28', NULL, NULL),
(106, 'http://localhost/project/omnitags/website_pages/admin', 'website_pages/admin', '2024-09-26 22:37:12', NULL, NULL),
(107, 'http://localhost/project/omnitags/pengaturan/1/history', 'pengaturan/1/history', '2024-09-26 22:46:43', NULL, NULL),
(108, 'http://localhost/project/omnitags/courses/300002/history', 'courses/300002/history', '2024-09-26 23:03:16', NULL, NULL),
(109, 'http://localhost/project/omnitags/', '', '2024-09-27 07:12:15', NULL, NULL),
(110, 'http://localhost/project/omnitags/departments/admin/?source=nav', 'departments/admin', '2024-09-27 07:16:27', NULL, NULL),
(111, 'http://localhost/project/omnitags/departments/400002/history', 'departments/400002/history', '2024-09-27 07:16:30', NULL, NULL),
(112, 'http://localhost/project/omnitags/departments/archive', 'departments/archive', '2024-09-27 07:16:53', NULL, NULL),
(113, 'http://localhost/project/omnitags/website_licenses/11/detail/?source=footer', 'website_licenses/11/detail', '2024-09-27 23:29:28', NULL, NULL),
(114, 'http://localhost/project/omnitags/login', 'login', '2024-09-27 23:29:37', NULL, NULL),
(115, 'http://localhost/project/omnitags/enrollments/admin/?source=nav', 'enrollments/admin', '2024-09-28 08:50:06', NULL, NULL),
(116, 'http://localhost/project/omnitags/enrollments/laporan', 'enrollments/laporan', '2024-09-28 08:54:00', NULL, NULL),
(117, 'http://localhost/project/omnitags/assets/popper.min.js.map', 'assets/popper.min.js.map', '2024-09-28 08:56:51', NULL, NULL),
(118, 'http://localhost/project/omnitags/courses/laporan', 'courses/laporan', '2024-09-28 09:01:24', NULL, NULL),
(119, 'http://localhost/project/omnitags/students_projects/admin/?source=nav', 'students_projects/admin', '2024-09-28 13:28:19', NULL, NULL),
(120, 'http://localhost/project/omnitags/website_notifications/daftar/?source=nav', 'website_notifications/daftar', '2024-10-08 13:12:01', NULL, NULL),
(121, 'http://localhost/project/omnitags/ot_website/profil/?source=nav', 'ot_website/profil', '2024-10-09 15:25:48', NULL, NULL),
(122, 'http://localhost/project/omnitags/ot_pages/admin', 'ot_pages/admin', '2024-10-09 15:25:49', NULL, NULL),
(123, 'http://localhost/project/omnitags/ot_website/1/history', 'ot_website/1/history', '2024-10-09 16:25:44', NULL, NULL),
(124, 'http://localhost/project/omnitags/ot_themes/admin', 'ot_themes/admin', '2024-10-09 16:32:08', NULL, NULL),
(125, 'http://localhost/project/omnitags/assets/img/tabel_b7/college_uvers_levato_favicon.jpg', 'assets/img/tabel_b7/college_uvers_levato_favicon.jpg', '2024-10-09 16:32:10', NULL, NULL),
(126, 'http://localhost/project/omnitags/ot_events/admin', 'ot_events/admin', '2024-10-09 16:39:34', NULL, NULL),
(127, 'http://localhost/project/omnitags/faculty/archive', 'faculty/archive', '2024-10-09 16:41:46', NULL, NULL),
(128, 'http://localhost/project/omnitags/ot_decoration/archive', 'ot_decoration/archive', '2024-10-09 16:41:53', NULL, NULL),
(129, 'http://localhost/project/omnitags/users/archive', 'users/archive', '2024-10-09 16:41:57', NULL, NULL),
(130, 'http://localhost/project/omnitags/ot_decoration/admin', 'ot_decoration/admin', '2024-10-09 16:42:09', NULL, NULL),
(131, 'http://localhost/project/omnitags/ot_decoration/admin/?txt_id_theme=6&search=', 'ot_decoration/admin', '2024-10-09 16:42:12', NULL, NULL),
(132, 'http://localhost/project/omnitags/ot_decoration/admin/?txt_id_theme=5&search=', 'ot_decoration/admin', '2024-10-09 17:11:10', NULL, NULL),
(133, 'http://localhost/project/omnitags/majors/admin/?source=nav', 'majors/admin', '2024-10-09 17:34:18', NULL, NULL),
(134, 'http://localhost/project/omnitags/users/admin/?source=nav', 'users/admin', '2024-10-09 17:34:22', NULL, NULL),
(135, 'http://localhost/project/omnitags/users/profil/?source=nav', 'users/profil', '2024-10-09 17:38:23', NULL, NULL),
(136, 'http://localhost/project/omnitags/ot_notif_type/admin', 'ot_notif_type/admin', '2024-10-09 18:08:06', NULL, NULL),
(137, 'http://localhost/project/omnitags/ot_notifications/daftar/?source=nav', 'ot_notifications/daftar', '2024-10-09 18:16:33', NULL, NULL),
(138, 'http://localhost/project/omnitags/departments/admin', 'departments/admin', '2024-10-09 18:26:05', NULL, NULL),
(139, 'http://localhost/project/omnitags/ot_decoration/43/history', 'ot_decoration/43/history', '2024-10-09 19:13:59', NULL, NULL),
(140, 'http://localhost/project/omnitags/ot_licenses/11/detail/?source=footer', 'ot_licenses/11/detail', '2024-10-09 19:22:04', NULL, NULL),
(141, 'http://localhost/project/omnitags/departments/?source=nav', 'departments', '2024-10-09 19:25:10', NULL, NULL),
(142, 'http://localhost/project/omnitags/majors/200001/detail', 'majors/200001/detail', '2024-10-10 08:33:39', NULL, NULL),
(143, 'http://localhost/project/omnitags/assets/img/majors/%3Cp%3EPelajari%20Teknik%20Perangkat%20Lunak%20di%20sini%3C/p%3E', 'assets/img/majors/%3Cp%3EPelajari%20Teknik%20Perangkat%20Lunak%20di%20sini%3C/p%3E', '2024-10-10 08:33:40', NULL, NULL),
(144, 'http://localhost/project/omnitags//?source=nav', '', '2024-10-10 12:51:53', NULL, NULL),
(145, 'http://localhost/project/omnitags/signup', 'signup', '2024-10-10 12:52:34', NULL, NULL),
(146, 'http://localhost/project/omnitags/ot_themes/archive', 'ot_themes/archive', '2024-10-10 13:17:46', NULL, NULL),
(147, 'http://localhost/project/omnitags/project_type/admin/?source=nav', 'project_type/admin', '2024-10-10 13:21:44', NULL, NULL),
(148, 'http://localhost/project/omnitags/majors/archive', 'majors/archive', '2024-10-10 14:02:31', NULL, NULL),
(149, 'http://localhost/project/omnitags/majors/200001/history', 'majors/200001/history', '2024-10-10 14:04:32', NULL, NULL),
(150, 'http://hotelkhenjy.com/college/', '', '2024-10-10 16:11:20', NULL, NULL),
(151, 'http://hotelkhenjy.com/college/login/?source=nav', 'login', '2024-10-10 16:13:52', NULL, NULL),
(152, 'https://hotelkhenjy.com/college/', '', '2024-10-10 16:15:04', NULL, NULL),
(153, 'http://hotelkhenjy.com/college/departments/?source=nav', 'departments', '2024-10-10 16:15:45', NULL, NULL),
(154, 'http://hotelkhenjy.com/college//?source=nav', '', '2024-10-10 16:20:10', NULL, NULL),
(155, 'http://hotelkhenjy.com/college/login', 'login', '2024-10-10 16:42:04', NULL, NULL),
(156, 'http://hotelkhenjy.com/college/home', 'home', '2024-10-10 16:47:50', NULL, NULL),
(157, 'http://hotelkhenjy.com/college/signup', 'signup', '2024-10-17 20:04:26', NULL, NULL),
(158, 'http://localhost/others/omnitags/codeigniter3-omnitags/', '', '2026-04-10 13:06:00', NULL, NULL),
(159, 'http://localhost/others/omnitags/codeigniter3-omnitags/login/?source=nav', 'login', '2026-04-10 13:06:29', NULL, NULL),
(160, 'http://localhost/others/omnitags/codeigniter3-omnitags/dashboard', 'dashboard', '2026-04-10 13:07:24', NULL, NULL),
(161, 'http://localhost/others/omnitags/codeigniter3-omnitags/invalid', 'invalid', '2026-04-10 17:15:40', NULL, NULL),
(162, 'http://localhost/others/omnitags/codeigniter3-omnitags/home', 'home', '2026-04-10 17:15:45', NULL, NULL),
(163, 'http://localhost/others/omnitags/codeigniter3-omnitags/ot_website/profil/?source=nav', 'ot_website/profil', '2026-04-10 17:15:59', NULL, NULL),
(164, 'http://localhost/others/omnitags/codeigniter3-omnitags/courses/admin/?source=nav', 'courses/admin', '2026-04-10 17:16:44', NULL, NULL),
(165, 'http://localhost/others/omnitags/codeigniter3-omnitags/ot_website/1/history', 'ot_website/1/history', '2026-04-10 17:24:37', NULL, NULL),
(166, 'http://localhost/others/omnitags/codeigniter3-omnitags/faculty_projects/admin/?source=nav', 'faculty_projects/admin', '2026-04-10 17:24:50', NULL, NULL),
(167, 'http://localhost/others/omnitags/codeigniter3-omnitags/majors/admin/?source=nav', 'majors/admin', '2026-04-10 17:24:54', NULL, NULL),
(168, 'http://localhost/others/omnitags/codeigniter3-omnitags/students_projects/admin/?source=nav', 'students_projects/admin', '2026-04-12 20:11:28', NULL, NULL),
(169, 'http://localhost/others/omnitags/codeigniter3-omnitags/project_type/admin/?source=nav', 'project_type/admin', '2026-04-12 20:11:29', NULL, NULL),
(170, 'http://localhost/others/omnitags/codeigniter3-omnitags/enrollments/admin/?source=nav', 'enrollments/admin', '2026-04-12 20:11:32', NULL, NULL),
(171, 'http://localhost/others/omnitags/codeigniter3-omnitags/faculty/admin/?source=nav', 'faculty/admin', '2026-04-12 20:11:47', NULL, NULL),
(172, 'http://localhost/others/omnitags/codeigniter3-omnitags/scheduling', 'scheduling', '2026-04-12 20:15:12', NULL, NULL),
(173, 'http://localhost/others/omnitags/codeigniter3-omnitags/login', 'login', '2026-04-12 20:16:16', NULL, NULL),
(174, 'http://localhost/others/omnitags/codeigniter3-omnitags/tabel_g1', 'tabel_g1', '2026-04-12 20:17:28', NULL, NULL),
(175, 'http://localhost/others/omnitags/codeigniter3-omnitags/g6_scheduled_classes/admin/?source=nav', 'g6_scheduled_classes/admin', '2026-04-12 20:37:49', NULL, NULL),
(176, 'http://localhost/others/omnitags/codeigniter3-omnitags/g1_semesters/admin/?source=nav', 'g1_semesters/admin', '2026-04-12 20:37:54', NULL, NULL),
(177, 'http://localhost/others/omnitags/codeigniter3-omnitags/scheduling/?source=nav', 'scheduling', '2026-04-12 20:37:57', NULL, NULL),
(178, 'http://localhost/others/omnitags/codeigniter3-omnitags/e1_semesters/admin', 'e1_semesters/admin', '2026-04-12 22:29:12', NULL, NULL),
(179, 'http://localhost/others/omnitags/codeigniter3-omnitags/e2_lecturers/admin', 'e2_lecturers/admin', '2026-04-12 22:29:50', NULL, NULL),
(180, 'http://localhost/others/omnitags/codeigniter3-omnitags/e1_semesters/admin/?source=nav', 'e1_semesters/admin', '2026-04-15 20:13:38', NULL, NULL),
(181, 'http://localhost/others/omnitags/codeigniter3-omnitags/e4_courses/admin/?source=nav', 'e4_courses/admin', '2026-04-15 20:16:22', NULL, NULL),
(182, 'http://localhost/others/omnitags/codeigniter3-omnitags/e5_course_offerings/admin/?source=nav', 'e5_course_offerings/admin', '2026-04-15 20:16:28', NULL, NULL),
(183, 'http://localhost/others/omnitags/codeigniter3-omnitags/e5_course_offerings/archive', 'e5_course_offerings/archive', '2026-04-15 20:16:30', NULL, NULL),
(184, 'http://localhost/others/omnitags/codeigniter3-omnitags/e8_semesters/admin/?source=nav', 'e8_semesters/admin', '2026-04-15 21:05:04', NULL, NULL),
(185, 'http://localhost/others/omnitags/codeigniter3-omnitags/e10_rooms/admin/?source=nav', 'e10_rooms/admin', '2026-04-15 21:06:19', NULL, NULL),
(186, 'http://localhost/others/omnitags/codeigniter3-omnitags/e13_scheduled_classes/admin/?source=nav', 'e13_scheduled_classes/admin', '2026-04-15 21:06:23', NULL, NULL),
(187, 'http://localhost/others/omnitags/codeigniter3-omnitags/e12_course_offerings/admin/?source=nav', 'e12_course_offerings/admin', '2026-04-15 21:06:26', NULL, NULL),
(188, 'http://localhost/others/omnitags/codeigniter3-omnitags/e11_courses/admin/?source=nav', 'e11_courses/admin', '2026-04-15 21:22:45', NULL, NULL),
(189, 'http://localhost/others/omnitags/codeigniter3-omnitags/e9_lecturers/admin/?source=nav', 'e9_lecturers/admin', '2026-04-15 21:25:42', NULL, NULL),
(190, 'http://localhost/others/omnitags/codeigniter3-omnitags/e9_lecturers/laporan', 'e9_lecturers/laporan', '2026-04-15 21:26:56', NULL, NULL),
(191, 'http://localhost/others/omnitags/codeigniter3-omnitags/users/profil/?source=nav', 'users/profil', '2026-04-15 21:39:08', NULL, NULL),
(192, 'http://localhost/others/omnitags/codeigniter3-omnitags/e13_scheduled_classes/admin', 'e13_scheduled_classes/admin', '2026-04-15 21:50:35', NULL, NULL),
(193, 'http://localhost/others/omnitags/codeigniter3-omnitags/ot_decoration/admin', 'ot_decoration/admin', '2026-04-16 16:47:49', NULL, NULL),
(194, 'http://localhost/others/omnitags/codeigniter3-omnitags/ot_themes/admin', 'ot_themes/admin', '2026-04-18 09:34:52', NULL, NULL),
(195, 'http://localhost/others/omnitags/codeigniter3-omnitags/assets/img/ot_themes', 'assets/img/ot_themes', '2026-04-18 09:38:02', NULL, NULL),
(196, 'http://localhost/others/omnitags/codeigniter3-omnitags/assets/img/tabel_b7/me_college_8_scheduling_favicon', 'assets/img/tabel_b7/me_college_8_scheduling_favicon', '2026-04-18 09:38:45', NULL, NULL),
(197, 'http://localhost/others/omnitags/codeigniter3-omnitags/assets/img/tabel_b7/me_college_8_scheduling_logo', 'assets/img/tabel_b7/me_college_8_scheduling_logo', '2026-04-18 09:39:07', NULL, NULL),
(198, 'http://localhost/others/omnitags/codeigniter3-omnitags/assets/img/tabel_b7/me_college_8_scheduling_foto', 'assets/img/tabel_b7/me_college_8_scheduling_foto', '2026-04-18 09:39:24', NULL, NULL),
(199, 'http://localhost/others/omnitags/codeigniter3-omnitags/assets/img/tabel_b7/college_8_scheduling_favicon', 'assets/img/tabel_b7/college_8_scheduling_favicon', '2026-04-18 09:43:58', NULL, NULL),
(200, 'http://localhost/others/omnitags/codeigniter3-omnitags/ot_themes7/delete', 'ot_themes7/delete', '2026-04-18 09:44:05', NULL, NULL),
(201, 'http://localhost/others/omnitags/codeigniter3-omnitags/assets/popper.min.js.map', 'assets/popper.min.js.map', '2026-04-18 09:58:07', NULL, NULL),
(202, 'http://localhost/others/omnitags/codeigniter3-omnitags/departments/?source=nav', 'departments', '2026-04-18 12:11:44', NULL, NULL),
(203, 'http://localhost/others/omnitags/codeigniter3-omnitags/admin', 'admin', '2026-04-18 12:11:53', NULL, NULL),
(204, 'http://localhost/others/omnitags/codeigniter3-omnitags/signup', 'signup', '2026-04-18 12:12:23', NULL, NULL),
(205, 'http://localhost/others/omnitags/codeigniter3-omnitags/Tabel_e10Controller', 'Tabel_e10Controller', '2026-04-18 12:13:16', NULL, NULL),
(206, 'http://localhost/others/omnitags/codeigniter3-omnitags/e8_semesters/1/history', 'e8_semesters/1/history', '2026-04-19 15:11:08', NULL, NULL),
(207, 'http://localhost/others/omnitags/codeigniter3-omnitags/e8_semesters/admin', 'e8_semesters/admin', '2026-04-20 19:23:12', NULL, NULL),
(208, 'http://localhost/others/omnitags/codeigniter3-omnitags/SchedulingController', 'SchedulingController', '2026-04-20 22:56:42', NULL, NULL),
(209, 'http://localhost/others/omnitags/codeigniter3-omnitags/tabel_e13/move_slot', 'tabel_e13/move_slot', '2026-04-20 23:12:25', NULL, NULL),
(210, 'http://localhost/others/omnitags/codeigniter3-omnitags/e13_scheduled_classes/move_slot', 'e13_scheduled_classes/move_slot', '2026-04-20 23:15:56', NULL, NULL),
(211, 'http://localhost/others/omnitags/codeigniter3-omnitags/e13_scheduled_classes/move_sot', 'e13_scheduled_classes/move_sot', '2026-04-20 23:18:42', NULL, NULL),
(212, 'http://localhost/others/omnitags/codeigniter3-omnitags/assets/img/tabel_b1/e8_semesters.png', 'assets/img/tabel_b1/e8_semesters.png', '2026-04-21 07:56:53', NULL, NULL),
(213, 'http://localhost/others/omnitags/codeigniter3-omnitags/assets/img/tabel_b1/e9_lecturers.png', 'assets/img/tabel_b1/e9_lecturers.png', '2026-04-21 08:00:15', NULL, NULL),
(214, 'http://localhost/others/omnitags/codeigniter3-omnitags/assets/img/tabel_b1/e10_rooms.png', 'assets/img/tabel_b1/e10_rooms.png', '2026-04-21 08:01:15', NULL, NULL),
(215, 'http://localhost/others/omnitags/codeigniter3-omnitags/assets/img/tabel_b1/e11_courses.png', 'assets/img/tabel_b1/e11_courses.png', '2026-04-21 08:02:04', NULL, NULL),
(216, 'http://localhost/others/omnitags/codeigniter3-omnitags/assets/img/tabel_b1/e12_course_offerings.png', 'assets/img/tabel_b1/e12_course_offerings.png', '2026-04-21 08:05:05', NULL, NULL),
(217, 'http://localhost/others/omnitags/codeigniter3-omnitags/assets/img/tabel_b1/e13_scheduled_classes.png', 'assets/img/tabel_b1/e13_scheduled_classes.png', '2026-04-21 08:05:55', NULL, NULL),
(218, 'http://localhost/others/omnitags/codeigniter3-omnitags/e8_semesters/laporan', 'e8_semesters/laporan', '2026-04-21 08:09:12', NULL, NULL),
(219, 'https://troublesomely-ductless-merna.ngrok-free.dev/others/omnitags/codeigniter3-omnitags/', '', '2026-04-21 08:27:00', NULL, NULL),
(220, 'https://troublesomely-ductless-merna.ngrok-free.dev/others/omnitags/codeigniter3-omnitags/img/ot_themes/college_favicon.png', 'img/ot_themes/college_favicon.png', '2026-04-21 08:27:25', NULL, NULL),
(221, 'https://troublesomely-ductless-merna.ngrok-free.dev/others/omnitags/codeigniter3-omnitags/departments/?source=nav', 'departments', '2026-04-21 08:27:46', NULL, NULL),
(222, 'https://troublesomely-ductless-merna.ngrok-free.dev/others/omnitags/codeigniter3-omnitags//?source=nav', '', '2026-04-21 08:31:42', NULL, NULL),
(223, 'https://troublesomely-ductless-merna.ngrok-free.dev/others/omnitags/codeigniter3-omnitags/ot_events/6', 'ot_events/6', '2026-04-21 08:31:45', NULL, NULL),
(224, 'https://troublesomely-ductless-merna.ngrok-free.dev/others/omnitags/codeigniter3-omnitags/login/?source=nav', 'login', '2026-04-21 08:31:53', NULL, NULL),
(225, 'https://troublesomely-ductless-merna.ngrok-free.dev/others/omnitags/codeigniter3-omnitags/dashboard', 'dashboard', '2026-04-21 08:32:19', NULL, NULL),
(226, 'https://troublesomely-ductless-merna.ngrok-free.dev/others/omnitags/codeigniter3-omnitags/e13_scheduled_classes/admin/?source=nav', 'e13_scheduled_classes/admin', '2026-04-21 08:32:27', NULL, NULL),
(227, 'https://troublesomely-ductless-merna.ngrok-free.dev/others/omnitags/codeigniter3-omnitags/e13_scheduled_classes/laporan', 'e13_scheduled_classes/laporan', '2026-04-21 08:32:36', NULL, NULL),
(228, 'https://troublesomely-ductless-merna.ngrok-free.dev/others/omnitags/codeigniter3-omnitags/e12_course_offerings/admin/?source=nav', 'e12_course_offerings/admin', '2026-04-21 08:32:51', NULL, NULL),
(229, 'https://troublesomely-ductless-merna.ngrok-free.dev/others/omnitags/codeigniter3-omnitags/e9_lecturers/admin/?source=nav', 'e9_lecturers/admin', '2026-04-21 08:32:53', NULL, NULL),
(230, 'https://troublesomely-ductless-merna.ngrok-free.dev/others/omnitags/codeigniter3-omnitags/e12_course_offerings/admin', 'e12_course_offerings/admin', '2026-04-21 08:46:38', NULL, NULL),
(231, 'https://troublesomely-ductless-merna.ngrok-free.dev/others/omnitags/codeigniter3-omnitags/e13_scheduled_classes/admin', 'e13_scheduled_classes/admin', '2026-04-21 09:08:00', NULL, NULL),
(232, 'https://troublesomely-ductless-merna.ngrok-free.dev/others/omnitags/codeigniter3-omnitags/e8_semesters/admin/?source=nav', 'e8_semesters/admin', '2026-04-21 09:17:25', NULL, NULL),
(233, 'https://troublesomely-ductless-merna.ngrok-free.dev/others/omnitags/codeigniter3-omnitags/ot_website/profil/?source=nav', 'ot_website/profil', '2026-04-21 09:20:31', NULL, NULL),
(234, 'https://troublesomely-ductless-merna.ngrok-free.dev/others/omnitags/codeigniter3-omnitags/ot_decoration/admin', 'ot_decoration/admin', '2026-04-21 09:20:56', NULL, NULL),
(235, 'https://troublesomely-ductless-merna.ngrok-free.dev/others/omnitags/codeigniter3-omnitags/ot_notif_type/admin', 'ot_notif_type/admin', '2026-04-21 09:21:01', NULL, NULL),
(236, 'https://troublesomely-ductless-merna.ngrok-free.dev/others/omnitags/codeigniter3-omnitags/ot_licenses/admin', 'ot_licenses/admin', '2026-04-21 09:21:04', NULL, NULL),
(237, 'https://troublesomely-ductless-merna.ngrok-free.dev/others/omnitags/codeigniter3-omnitags/ot_notifications/daftar/?source=nav', 'ot_notifications/daftar', '2026-04-21 09:21:13', NULL, NULL),
(238, 'https://troublesomely-ductless-merna.ngrok-free.dev/others/omnitags/codeigniter3-omnitags/users/profil/?source=nav', 'users/profil', '2026-04-21 09:49:59', NULL, NULL),
(239, 'https://troublesomely-ductless-merna.ngrok-free.dev/others/omnitags/codeigniter3-omnitags/users/admin', 'users/admin', '2026-04-21 21:09:03', NULL, NULL),
(240, 'https://troublesomely-ductless-merna.ngrok-free.dev/others/omnitags/codeigniter3-omnitags/e11_courses/admin', 'e11_courses/admin', '2026-04-21 21:15:54', NULL, NULL),
(241, 'https://troublesomely-ductless-merna.ngrok-free.dev/others/omnitags/codeigniter3-omnitags/e10_rooms/admin', 'e10_rooms/admin', '2026-04-21 21:16:10', NULL, NULL),
(242, 'https://troublesomely-ductless-merna.ngrok-free.dev/others/omnitags/codeigniter3-omnitags/e9_lecturers/admin', 'e9_lecturers/admin', '2026-04-21 21:16:56', NULL, NULL),
(243, 'https://troublesomely-ductless-merna.ngrok-free.dev/others/omnitags/codeigniter3-omnitags/e9_lecturers/laporan', 'e9_lecturers/laporan', '2026-04-21 21:17:22', NULL, NULL),
(244, 'https://troublesomely-ductless-merna.ngrok-free.dev/others/omnitags/codeigniter3-omnitags/ot_clicks/admin', 'ot_clicks/admin', '2026-04-21 21:19:44', NULL, NULL),
(245, 'https://troublesomely-ductless-merna.ngrok-free.dev/others/omnitags/codeigniter3-omnitags/ot_pages/admin', 'ot_pages/admin', '2026-04-21 21:20:30', NULL, NULL),
(246, 'https://troublesomely-ductless-merna.ngrok-free.dev/others/omnitags/codeigniter3-omnitags/login_histories/admin', 'login_histories/admin', '2026-04-21 21:44:38', NULL, NULL),
(247, 'https://troublesomely-ductless-merna.ngrok-free.dev/others/omnitags/codeigniter3-omnitags/invalid', 'invalid', '2026-04-22 14:05:14', NULL, NULL),
(248, 'https://troublesomely-ductless-merna.ngrok-free.dev/others/omnitags/codeigniter3-omnitags/home', 'home', '2026-04-22 14:05:52', NULL, NULL),
(249, 'http://localhost/others/omnitags/codeigniter3-omnitags/e10_rooms/laporan', 'e10_rooms/laporan', '2026-04-22 18:38:28', NULL, NULL),
(250, 'http://localhost/others/omnitags/codeigniter3-omnitags/e8_semesters/800003/history', 'e8_semesters/800003/history', '2026-04-22 20:06:33', NULL, NULL),
(251, 'http://localhost/others/omnitags/codeigniter3-omnitags/e13_scheduled_classes/laporan', 'e13_scheduled_classes/laporan', '2026-04-22 20:19:15', NULL, NULL),
(252, 'http://localhost/others/omnitags/codeigniter3-omnitags/ot_clicks/admin', 'ot_clicks/admin', '2026-04-22 20:57:15', NULL, NULL),
(253, 'http://localhost/others/omnitags/codeigniter3-omnitags/ot_pages/admin', 'ot_pages/admin', '2026-04-22 20:57:25', NULL, NULL),
(254, 'http://localhost/others/omnitags/codeigniter3-omnitags/e12_course_offerings/laporan', 'e12_course_offerings/laporan', '2026-05-01 21:32:13', NULL, NULL),
(255, 'http://localhost/others/omnitags/codeigniter3-omnitags/e15_prodi/admin/?source=nav', 'e15_prodi/admin', '2026-05-03 10:21:11', NULL, NULL),
(256, 'http://localhost/others/omnitags/codeigniter3-omnitags/e14_jurusan/admin/?source=nav', 'e14_jurusan/admin', '2026-05-03 10:21:19', NULL, NULL),
(257, 'http://127.0.0.1:8000/assets/img/ot_themes/college_foto.jpg', 'assets/img/ot_themes/college_foto.jpg', '2026-05-30 13:41:43', NULL, NULL),
(258, 'http://127.0.0.1:8000/assets/img/ot_events/Birthday_Party_2.jpg', 'assets/img/ot_events/Birthday_Party_2.jpg', '2026-05-30 13:41:43', NULL, NULL),
(259, 'http://127.0.0.1:8000/assets/img/ot_events/Gerhana_Matahari.jpg', 'assets/img/ot_events/Gerhana_Matahari.jpg', '2026-05-30 13:41:44', NULL, NULL),
(260, 'http://127.0.0.1:8000/assets/img/ot_events/Anniversary_1_tahun.jpg', 'assets/img/ot_events/Anniversary_1_tahun.jpg', '2026-05-30 13:41:44', NULL, NULL),
(261, 'http://127.0.0.1:8000/assets/img/ot_events/Update_Terbaru.jpg', 'assets/img/ot_events/Update_Terbaru.jpg', '2026-05-30 13:41:44', NULL, NULL),
(262, 'http://127.0.0.1:8000/assets/img/ot_events/Launching_Levato.png', 'assets/img/ot_events/Launching_Levato.png', '2026-05-30 13:41:44', NULL, NULL),
(263, 'http://127.0.0.1:8000/assets/img/ot_events/Hari_UMKM_Nasional_-_12_Agt.jpg', 'assets/img/ot_events/Hari_UMKM_Nasional_-_12_Agt.jpg', '2026-05-30 13:41:44', NULL, NULL),
(264, 'http://127.0.0.1:8000/assets/img/ot_decoration/faskamar.png', 'assets/img/ot_decoration/faskamar.png', '2026-05-30 13:41:44', NULL, NULL),
(265, 'http://127.0.0.1:8000/assets/img/ot_decoration/history.png', 'assets/img/ot_decoration/history.png', '2026-05-30 13:41:44', NULL, NULL),
(266, 'http://127.0.0.1:8000/assets/img/ot_decoration/fashotel.png', 'assets/img/ot_decoration/fashotel.png', '2026-05-30 13:41:44', NULL, NULL),
(267, 'http://127.0.0.1:8000/assets/img/ot_decoration/e9_lecturers.png', 'assets/img/ot_decoration/e9_lecturers.png', '2026-05-30 13:41:45', NULL, NULL),
(268, 'http://127.0.0.1:8000/assets/img/ot_decoration/kamar.png', 'assets/img/ot_decoration/kamar.png', '2026-05-30 13:41:45', NULL, NULL),
(269, 'http://127.0.0.1:8000/assets/img/ot_decoration/tipe_kamar.png', 'assets/img/ot_decoration/tipe_kamar.png', '2026-05-30 13:41:45', NULL, NULL),
(270, 'http://127.0.0.1:8000/assets/img/ot_decoration/ot_website.png', 'assets/img/ot_decoration/ot_website.png', '2026-05-30 13:41:45', NULL, NULL),
(271, 'http://127.0.0.1:8000/assets/img/ot_decoration/pesanan.png', 'assets/img/ot_decoration/pesanan.png', '2026-05-30 13:41:45', NULL, NULL),
(272, 'http://127.0.0.1:8000/assets/img/ot_decoration/users.png', 'assets/img/ot_decoration/users.png', '2026-05-30 13:41:45', NULL, NULL),
(273, 'http://127.0.0.1:8000/assets/img/ot_decoration/transaksi.png', 'assets/img/ot_decoration/transaksi.png', '2026-05-30 13:41:45', NULL, NULL),
(274, 'http://127.0.0.1:8000/assets/img/ot_decoration/e13_scheduled_classes.png', 'assets/img/ot_decoration/e13_scheduled_classes.png', '2026-05-30 13:41:45', NULL, NULL),
(275, 'http://127.0.0.1:8000/assets/img/ot_decoration/ot_decoration.png', 'assets/img/ot_decoration/ot_decoration.png', '2026-05-30 13:41:45', NULL, NULL),
(276, 'http://127.0.0.1:8000/assets/img/ot_decoration/home.png', 'assets/img/ot_decoration/home.png', '2026-05-30 13:41:45', NULL, NULL),
(277, 'http://127.0.0.1:8000/assets/img/ot_decoration/login.png', 'assets/img/ot_decoration/login.png', '2026-05-30 13:41:45', NULL, NULL),
(278, 'http://127.0.0.1:8000/assets/img/ot_decoration/signup.png', 'assets/img/ot_decoration/signup.png', '2026-05-30 13:41:45', NULL, NULL),
(279, 'http://127.0.0.1:8000/assets/img/ot_decoration/dashboard.png', 'assets/img/ot_decoration/dashboard.png', '2026-05-30 13:41:46', NULL, NULL),
(280, 'http://127.0.0.1:8000/assets/img/ot_decoration/no_level.png', 'assets/img/ot_decoration/no_level.png', '2026-05-30 13:41:46', NULL, NULL),
(281, 'http://127.0.0.1:8000/assets/img/ot_decoration/ot_events.png', 'assets/img/ot_decoration/ot_events.png', '2026-05-30 13:41:46', NULL, NULL),
(282, 'http://127.0.0.1:8000/assets/img/ot_decoration/ot_licenses.png', 'assets/img/ot_decoration/ot_licenses.png', '2026-05-30 13:41:46', NULL, NULL),
(283, 'http://127.0.0.1:8000/assets/img/ot_decoration/ot_sosmed.png', 'assets/img/ot_decoration/ot_sosmed.png', '2026-05-30 13:41:46', NULL, NULL),
(284, 'http://127.0.0.1:8000/assets/img/ot_decoration/template.png', 'assets/img/ot_decoration/template.png', '2026-05-30 13:41:46', NULL, NULL),
(285, 'http://127.0.0.1:8000/assets/img/ot_decoration/404.png', 'assets/img/ot_decoration/404.png', '2026-05-30 13:41:47', NULL, NULL),
(286, 'http://127.0.0.1:8000/assets/img/ot_decoration/ot_themes.png', 'assets/img/ot_decoration/ot_themes.png', '2026-05-30 13:41:47', NULL, NULL),
(287, 'http://127.0.0.1:8000/assets/img/ot_decoration/migrations.png', 'assets/img/ot_decoration/migrations.png', '2026-05-30 13:41:47', NULL, NULL),
(288, 'http://127.0.0.1:8000/assets/img/ot_decoration/failed_jobs.png', 'assets/img/ot_decoration/failed_jobs.png', '2026-05-30 13:41:47', NULL, NULL),
(289, 'http://127.0.0.1:8000/assets/img/ot_decoration/ot_notif_type.png', 'assets/img/ot_decoration/ot_notif_type.png', '2026-05-30 13:41:47', NULL, NULL),
(290, 'http://127.0.0.1:8000/assets/img/ot_decoration/ot_notifications.png', 'assets/img/ot_decoration/ot_notifications.png', '2026-05-30 13:41:47', NULL, NULL),
(291, 'http://127.0.0.1:8000/assets/img/ot_decoration/personal_access_tokens.png', 'assets/img/ot_decoration/personal_access_tokens.png', '2026-05-30 13:41:47', NULL, NULL),
(292, 'http://127.0.0.1:8000/assets/img/ot_decoration/password_resets.png', 'assets/img/ot_decoration/password_resets.png', '2026-05-30 13:41:48', NULL, NULL),
(293, 'http://127.0.0.1:8000/assets/img/ot_decoration/login_histories.png', 'assets/img/ot_decoration/login_histories.png', '2026-05-30 13:41:48', NULL, NULL),
(294, 'http://127.0.0.1:8000/assets/img/ot_decoration/invalid.png', 'assets/img/ot_decoration/invalid.png', '2026-05-30 13:41:48', NULL, NULL),
(295, 'http://127.0.0.1:8000/assets/img/ot_decoration/e8_semesters.png', 'assets/img/ot_decoration/e8_semesters.png', '2026-05-30 13:41:48', NULL, NULL),
(296, 'http://127.0.0.1:8000/assets/img/ot_decoration/no_data.png', 'assets/img/ot_decoration/no_data.png', '2026-05-30 13:41:48', NULL, NULL),
(297, 'http://127.0.0.1:8000/assets/img/ot_decoration/e12_course_offerings.png', 'assets/img/ot_decoration/e12_course_offerings.png', '2026-05-30 13:41:48', NULL, NULL),
(298, 'http://127.0.0.1:8000/assets/img/ot_decoration/e11_courses.png', 'assets/img/ot_decoration/e11_courses.png', '2026-05-30 13:41:48', NULL, NULL),
(299, 'http://127.0.0.1:8000/assets/img/ot_decoration/e10_rooms.png', 'assets/img/ot_decoration/e10_rooms.png', '2026-05-30 13:41:49', NULL, NULL),
(300, 'http://127.0.0.1:8000/assets/img/ot_decoration/ot_pages.png', 'assets/img/ot_decoration/ot_pages.png', '2026-05-30 13:41:49', NULL, NULL),
(301, 'http://127.0.0.1:8000/assets/img/ot_decoration/ot_clicks.png', 'assets/img/ot_decoration/ot_clicks.png', '2026-05-30 13:41:49', NULL, NULL),
(302, 'http://127.0.0.1:8000/login?source=nav', 'login', '2026-05-30 13:42:24', NULL, NULL),
(303, 'http://localhost:8888/others/omnitags/laravel11/public/login?source=nav', 'login', '2026-05-30 13:55:29', NULL, NULL),
(304, 'http://localhost:8888/others/omnitags/laravel11/public/assets/img/ot_themes/college_foto.jpg', 'assets/img/ot_themes/college_foto.jpg', '2026-05-30 13:55:30', NULL, NULL),
(305, 'http://localhost:8888/others/omnitags/laravel11/public/assets/img/ot_themes/college_favicon.png', 'assets/img/ot_themes/college_favicon.png', '2026-05-30 13:55:30', NULL, NULL),
(306, 'http://127.0.0.1:8000/home', 'home', '2026-05-30 13:56:45', NULL, NULL),
(307, 'http://127.0.0.1:8000/test-redirect', 'test-redirect', '2026-05-30 13:57:15', NULL, NULL),
(308, 'http://127.0.0.1:8000/dashboard', 'dashboard', '2026-05-30 13:59:11', NULL, NULL),
(309, 'http://127.0.0.1:8000/login', 'login', '2026-05-30 14:53:13', NULL, NULL),
(310, 'http://127.0.0.1:8000/assets/img/ot_licenses/by-nc-sa.png', 'assets/img/ot_licenses/by-nc-sa.png', '2026-05-30 15:09:49', NULL, NULL),
(311, 'http://127.0.0.1:8000/e8_semesters/admin?source=nav', 'e8_semesters/admin', '2026-05-30 15:09:53', NULL, NULL),
(312, 'http://127.0.0.1:8000/e14_jurusan/admin?source=nav', 'e14_jurusan/admin', '2026-05-30 15:09:56', NULL, NULL),
(313, 'http://127.0.0.1:8000/users/profil?source=nav', 'users/profil', '2026-05-30 15:09:59', NULL, NULL),
(314, 'http://127.0.0.1:8000/?source=nav', '/', '2026-05-30 15:10:15', NULL, NULL),
(315, 'http://127.0.0.1:8000/e8_semesters/admin', 'e8_semesters/admin', '2026-05-30 15:14:58', NULL, NULL),
(316, 'http://127.0.0.1:8000/e15_prodi/admin?source=nav', 'e15_prodi/admin', '2026-05-30 15:17:22', NULL, NULL),
(317, 'http://127.0.0.1:8000/e10_rooms/admin?source=nav', 'e10_rooms/admin', '2026-05-30 15:17:28', NULL, NULL),
(318, 'http://127.0.0.1:8000/e9_lecturers/admin?source=nav', 'e9_lecturers/admin', '2026-05-30 15:17:30', NULL, NULL),
(319, 'http://127.0.0.1:8000/users/admin?source=nav', 'users/admin', '2026-05-30 15:18:28', NULL, NULL),
(320, 'http://127.0.0.1:8000/ot_website/profil?source=nav', 'ot_website/profil', '2026-05-30 15:18:31', NULL, NULL),
(321, 'http://127.0.0.1:8000/ot_decoration/admin', 'ot_decoration/admin', '2026-05-30 15:26:46', NULL, NULL),
(322, 'http://127.0.0.1:8000/ot_decoration/admin?search=&txt_id_theme=5', 'ot_decoration/admin', '2026-05-30 15:30:37', NULL, NULL),
(323, 'http://127.0.0.1:8000/ot_decoration/admin?search=&txt_id_theme=6', 'ot_decoration/admin', '2026-05-30 15:30:40', NULL, NULL),
(324, 'http://127.0.0.1:8000/e14_jurusan/1400001/soft_delete', 'e14_jurusan/1400001/soft_delete', '2026-06-01 14:54:27', NULL, NULL),
(325, 'http://127.0.0.1:8000/e12_course_offerings/admin?source=nav', 'e12_course_offerings/admin', '2026-06-01 14:54:35', NULL, NULL),
(326, 'http://127.0.0.1:8000/e13_scheduled_classes/admin?source=nav', 'e13_scheduled_classes/admin', '2026-06-01 14:54:54', NULL, NULL),
(327, 'http://127.0.0.1:8000/signup', 'signup', '2026-06-03 20:02:12', NULL, NULL),
(328, 'http://127.0.0.1:8000/users/logout?source=nav', 'users/logout', '2026-06-03 20:05:43', NULL, NULL),
(329, 'http://localhost:8888/others/omnitags/codeigniter3-omnitags/e15_prodi/admin/?source=nav', 'e15_prodi/admin', '2026-06-04 12:28:46', NULL, NULL),
(330, 'http://localhost:8888/others/omnitags/codeigniter3-omnitags/e9_lecturers/admin/?source=nav', 'e9_lecturers/admin', '2026-06-04 18:42:02', NULL, NULL),
(331, 'http://localhost:8888/others/omnitags/codeigniter3-omnitags/e11_courses/admin/?source=nav', 'e11_courses/admin', '2026-06-04 19:05:22', NULL, NULL),
(332, 'http://localhost:8888/others/omnitags/codeigniter3-omnitags/invalid', 'invalid', '2026-06-05 07:56:43', NULL, NULL),
(333, 'http://localhost:8888/others/omnitags/codeigniter3-omnitags/e12_course_offerings/admin/?source=nav', 'e12_course_offerings/admin', '2026-06-05 07:56:53', NULL, NULL),
(334, 'http://localhost:8888/others/omnitags/codeigniter3-omnitags/e13_scheduled_classes/admin', 'e13_scheduled_classes/admin', '2026-06-05 07:56:58', NULL, NULL),
(335, 'http://localhost:8888/others/omnitags/codeigniter3-omnitags/e13_scheduled_classes/admin/?source=nav', 'e13_scheduled_classes/admin', '2026-06-05 07:57:10', NULL, NULL),
(336, 'http://localhost:8888/others/omnitags/codeigniter3-omnitags/e10_rooms/admin/?source=nav', 'e10_rooms/admin', '2026-06-05 18:44:34', NULL, NULL),
(337, 'http://localhost:8888/others/omnitags/codeigniter3-omnitags/e10_rooms/17/history', 'e10_rooms/17/history', '2026-06-05 18:44:39', NULL, NULL),
(338, 'http://localhost:8888/others/omnitags/codeigniter3-omnitags/ot_website/profil/?source=nav', 'ot_website/profil', '2026-06-05 18:44:54', NULL, NULL),
(339, 'http://localhost:8888/others/omnitags/codeigniter3-omnitags/ot_website/1/history', 'ot_website/1/history', '2026-06-05 18:44:56', NULL, NULL),
(340, 'http://localhost:8888/others/omnitags/codeigniter3-omnitags/e8_semesters/admin/?source=nav', 'e8_semesters/admin', '2026-06-05 18:58:37', NULL, NULL),
(341, 'http://localhost:8888/others/omnitags/codeigniter3-omnitags/e8_semesters/800003/history', 'e8_semesters/800003/history', '2026-06-05 18:58:41', NULL, NULL),
(342, 'http://localhost:8888/others/omnitags/codeigniter3-omnitags/e14_jurusan/admin/?source=nav', 'e14_jurusan/admin', '2026-06-05 18:58:54', NULL, NULL),
(343, 'http://localhost:8888/others/omnitags/codeigniter3-omnitags/e9_lecturers/15/history', 'e9_lecturers/15/history', '2026-06-05 18:59:59', NULL, NULL),
(344, 'http://localhost:8888/others/omnitags/codeigniter3-omnitags/reset.php', 'reset.php', '2026-06-05 19:13:45', NULL, NULL),
(345, 'http://localhost:8888/others/omnitags/codeigniter3-omnitags/e11_courses/60/history', 'e11_courses/60/history', '2026-06-05 20:44:20', NULL, NULL),
(346, 'http://localhost:8888/others/omnitags/codeigniter3-omnitags/e13_scheduled_classes/laporan', 'e13_scheduled_classes/laporan', '2026-06-15 20:20:56', NULL, NULL),
(347, 'http://localhost:8888/others/omnitags/codeigniter3-omnitags/import/form_p3', 'import/form_p3', '2026-06-16 15:30:40', NULL, NULL),
(348, 'http://localhost:8888/others/omnitags/codeigniter3-omnitags/e8_semesters/laporan', 'e8_semesters/laporan', '2026-06-21 22:23:56', NULL, NULL),
(349, 'http://localhost:8888/others/omnitags/codeigniter3-omnitags/SchedulingController', 'SchedulingController', '2026-06-23 21:51:25', NULL, NULL),
(350, 'http://localhost:8888/others/omnitags/codeigniter3-omnitags/ot_notifications/429/detail/?source=nav', 'ot_notifications/429/detail', '2026-06-24 20:11:45', NULL, NULL),
(351, 'http://localhost:8888/others/omnitags/codeigniter3-omnitags/ot_notifications/429/detail/?refresh=true', 'ot_notifications/429/detail', '2026-06-24 20:11:45', NULL, NULL),
(352, 'http://localhost:8888/others/omnitags/codeigniter3-omnitags/e14_form_p3_raw/index', 'e14_form_p3_raw/index', '2026-06-26 01:35:15', NULL, NULL),
(353, 'http://localhost:8888/others/omnitags/codeigniter3-omnitags/users/admin/?source=nav', 'users/admin', '2026-07-02 19:39:14', NULL, NULL),
(354, 'http://localhost:8888/others/omnitags/codeigniter3-omnitags/users/profil/?source=nav', 'users/profil', '2026-07-02 19:39:41', NULL, NULL),
(355, 'http://localhost:8888/others/omnitags/codeigniter3-omnitags/e14_jurusan/laporan', 'e14_jurusan/laporan', '2026-07-02 19:40:02', NULL, NULL),
(356, 'http://localhost:8888/others/omnitags/codeigniter3-omnitags/assets/images/logo.png', 'assets/images/logo.png', '2026-07-02 19:40:02', NULL, NULL),
(357, 'http://localhost:8888/others/omnitags/codeigniter3-omnitags/assets/popper.min.js.map', 'assets/popper.min.js.map', '2026-07-10 18:29:44', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `ot_pages_history`
--

CREATE TABLE `ot_pages_history` (
  `id_history` int UNSIGNED NOT NULL,
  `page_url` text NOT NULL,
  `page_name` varchar(255) NOT NULL,
  `created_at` datetime NOT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `updated_by` int DEFAULT NULL,
  `id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Table structure for table `ot_sosmed`
--

CREATE TABLE `ot_sosmed` (
  `id` int NOT NULL,
  `platform` varchar(25) NOT NULL,
  `nama` varchar(25) NOT NULL,
  `link` varchar(255) NOT NULL,
  `icon` varchar(100) NOT NULL,
  `status` varchar(25) DEFAULT NULL,
  `id_theme` int NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `updated_by` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `ot_sosmed`
--

INSERT INTO `ot_sosmed` (`id`, `platform`, `nama`, `link`, `icon`, `status`, `id_theme`, `created_at`, `updated_at`, `deleted_at`, `updated_by`) VALUES
(3, 'Facebook', 'Hotel Hebat', 'https://facebook.com/hotelhebat', '<i class=\"fab fa-facebook\"></i>', 'aktif', 1, NULL, NULL, NULL, NULL),
(4, 'Instagram', 'HotelHebat', 'https://instagram.com/hotelhebat', '<i class=\"fab fa-instagram\"></i>', 'aktif', 1, NULL, NULL, NULL, NULL),
(5, 'Instagram', 'LEVATO', 'https://www.instagram.com/levato.grow', '<i class=\"fab fa-instagram\"></i>', 'tidak_aktif', 3, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `ot_themes`
--

CREATE TABLE `ot_themes` (
  `id` int NOT NULL,
  `nama` varchar(25) NOT NULL,
  `favicon` varchar(255) DEFAULT NULL,
  `logo` varchar(255) DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `deskripsi` text NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `updated_by` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `ot_themes`
--

INSERT INTO `ot_themes` (`id`, `nama`, `favicon`, `logo`, `foto`, `deskripsi`, `created_at`, `updated_at`, `deleted_at`, `updated_by`) VALUES
(1, 'school_ukk_hotel', 'school_ukk_hotel_favicon.jpg', 'utama_logo.jpg', 'utama_foto.jpg', '<p>Lepaskan diri Anda ke <strong>Hotel Hebat</strong>, dikelilingi oleh keindahan pegunungan yang indah, danau, dan sawah menghijau.</p>\r\n\r\n<p>Nikmati sore yang hangat dengan berenang di kolam renang dengan pemandangan matahari terbenam yang memukau; Kid&#39;s Club yang luas - menawarkan beragam fasilitas dan kegiatan anak-anak yang akan melengkapi kenyamanan keluarga.</p>\r\n\r\n<p>Convention Center kami, dilengkapi pelayanan lengkap dengan ruang konvensi terbesar di Bandung, mampu mengakomodasi hingga 3.000 delegasi. Manfaatkan ruang penyelenggaraan konvensi M.I.C.E ataupun mewujudkan acara pernikahan adat yang mewah.</p>\r\n', NULL, NULL, NULL, NULL),
(2, 'christmas', 'christmas_favicon.png', 'christmas_logo.png', 'school_ukk_hotel_foto.png', '<p>Rayakan Natal Bersama dengan Hotel HEBAT</p>\r\n', NULL, NULL, NULL, NULL),
(3, 'college_uvers_levato', 'college_uvers_levato_favicon.jpg', 'college_uvers_levato_logo.jpg', 'college_uvers_levato_foto.jpg', '&lt;p&gt;&amp;nbsp;&lt;/p&gt;\r\n\r\n&lt;p&gt;LEVATO adalah platform online yang menyediakan layanan jasa pembuatan izin usaha bagi para pelaku Usaha Mikro, Kecil, dan Menengah (UMKM) di Kota Batam. Dengan fokus pada&amp;nbsp;&lt;strong&gt;kemudahan&lt;/strong&gt;,&amp;nbsp;&lt;strong&gt;kecepatan&lt;/strong&gt;, dan&amp;nbsp;&lt;strong&gt;kepercayaan&lt;/strong&gt;, LEVATO memungkinkan pelaku UMKM untuk&amp;nbsp;mengurus izin usaha mereka secara mudah dan cepat melalui media sosial Instagram. Kami berkomitmen untuk memberikan informasi edukasi mengenai pentingnya memiliki izin usaha serta menyediakan layanan lengkap mulai dari konsultasi hingga pendampingan dalam proses perizinan&lt;/p&gt;\r\n', NULL, '2024-10-09 17:53:25', NULL, 1),
(4, 'college_uvers_levato_2', 'college_uvers_levato_2_favicon.png', 'college_uvers_levato_2_logo.png', 'college_uvers_levato_2_foto.jpg', '<p>LEVATO adalah platform online yang menyediakan layanan jasa pembuatan izin usaha bagi para pelaku Usaha Mikro, Kecil, dan Menengah (UMKM) di Kota Batam. Dengan fokus pada&nbsp;<strong>kemudahan</strong>,&nbsp;<strong>kecepatan</strong>, dan&nbsp;<strong>kepercayaan</strong>, LEVATO memungkinkan pelaku UMKM untuk&nbsp;mengurus izin usaha mereka secara mudah dan cepat melalui media sosial Instagram. Kami berkomitmen untuk memberikan informasi edukasi mengenai pentingnya memiliki izin usaha serta menyediakan layanan lengkap mulai dari konsultasi hingga pendampingan dalam proses perizinan</p>\r\n', NULL, '2024-09-18 10:40:23', NULL, NULL),
(5, 'college_uvers_skpl', 'college_uvers_skpl_favicon.jpg', 'college_uvers_skpl_logo.jpg', 'college_uvers_skpl_foto.jpg', '<p>Selamat datang di AcadeTop- platform terdepan untuk mahasiswa yang mencari laptop yang sesuai dengan kebutuhan akademis dan gaya hidup digital mereka. Kami mengerti bahwa laptop bukan hanya alat, tapi merupakan kawan setia dalam perjalanan pendidikan Anda. Event &quot;AcadeTop Expo&quot; adalah kesempatan eksklusif bagi mahasiswa untuk menjelajahi berbagai pilihan laptop, dari yang ringkas dan efisien hingga yang kuat dan inovatif. Acara ini merupakan kolaborasi dengan merek-merek terkemuka dalam industri, sehingga Anda bisa yakin mendapatkan penawaran terbaik.</p>\r\n', NULL, NULL, NULL, NULL),
(6, 'me_college_8_scheduling', 'college_favicon.png', 'college_logo.png', 'college_foto.jpg', '<p>Universitas Universal (UVERS) adalah sebuah universitas swasta di Kota Batam yang didirikan dengan Keputusan Menteri Pendidikan dan Kebudayaan Republik Indonesia No.601/E/O/2014. Universitas Universal (UVERS) berada di bawah naungan Yayasan Pancaran Maitri bersama dengan Sekolah Maitreyawira. Belasan tahun bergelut di dunia pendidikan dengan mendirikan Sekolah Maitreyawira dari tingkat TK, SD, SMP, hingga SMA dan SMK telah menginspirasi Yayasan Pancaran Maitri untuk menyediakan pendidikan yang lebih paripurna. Cita-cita tersebut diwujudkan dengan mendirikan Universitas Universal (UVERS).</p>\r\n', NULL, '2026-04-18 09:54:33', NULL, 1);

-- --------------------------------------------------------

--
-- Table structure for table `ot_themes_history`
--

CREATE TABLE `ot_themes_history` (
  `id_history` int UNSIGNED NOT NULL,
  `id` int NOT NULL,
  `nama` varchar(25) NOT NULL,
  `favicon` varchar(255) DEFAULT NULL,
  `logo` varchar(255) DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `deskripsi` text NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `updated_by` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `ot_themes_history`
--

INSERT INTO `ot_themes_history` (`id_history`, `id`, `nama`, `favicon`, `logo`, `foto`, `deskripsi`, `created_at`, `updated_at`, `deleted_at`, `updated_by`) VALUES
(1, 3, 'college_uvers_levato', 'college_uvers_levato_favicon.jpg', 'college_uvers_levato_logo.jpg', 'college_uvers_levato_foto.jpg', '&lt;p&gt;&amp;nbsp;&lt;/p&gt;\r\n\r\n&lt;p&gt;LEVATO adalah platform online yang menyediakan layanan jasa pembuatan izin usaha bagi para pelaku Usaha Mikro, Kecil, dan Menengah (UMKM) di Kota Batam. Dengan fokus pada&amp;nbsp;&lt;strong&gt;kemudahan&lt;/strong&gt;,&amp;nbsp;&lt;strong&gt;kecepatan&lt;/strong&gt;, dan&amp;nbsp;&lt;strong&gt;kepercayaan&lt;/strong&gt;, LEVATO memungkinkan pelaku UMKM untuk&amp;nbsp;mengurus izin usaha mereka secara mudah dan cepat melalui media sosial Instagram. Kami berkomitmen untuk memberikan informasi edukasi mengenai pentingnya memiliki izin usaha serta menyediakan layanan lengkap mulai dari konsultasi hingga pendampingan dalam proses perizinan&lt;/p&gt;\r\n', NULL, '2024-09-18 11:17:45', NULL, NULL),
(2, 3, 'college_uvers_levato', 'college_uvers_levato_favicon.jpg', 'college_uvers_levato_logo.jpg', 'college_uvers_levato_foto.jpg', '&lt;p&gt;&amp;nbsp;&lt;/p&gt;\r\n\r\n&lt;p&gt;LEVATO adalah platform online yang menyediakan layanan jasa pembuatan izin usaha bagi para pelaku Usaha Mikro, Kecil, dan Menengah (UMKM) di Kota Batam. Dengan fokus pada&amp;nbsp;&lt;strong&gt;kemudahan&lt;/strong&gt;,&amp;nbsp;&lt;strong&gt;kecepatan&lt;/strong&gt;, dan&amp;nbsp;&lt;strong&gt;kepercayaan&lt;/strong&gt;, LEVATO memungkinkan pelaku UMKM untuk&amp;nbsp;mengurus izin usaha mereka secara mudah dan cepat melalui media sosial Instagram. Kami berkomitmen untuk memberikan informasi edukasi mengenai pentingnya memiliki izin usaha serta menyediakan layanan lengkap mulai dari konsultasi hingga pendampingan dalam proses perizinan&lt;/p&gt;\r\n', NULL, '2024-10-09 17:53:01', NULL, 1),
(3, 7, 'me_college_8_scheduling', NULL, NULL, NULL, '&lt;p&gt;Lakukan cek scheduling sekarang.&lt;/p&gt;\r\n', '2026-04-18 09:38:01', '2026-04-18 09:38:01', NULL, 1),
(4, 7, 'me_college_8_scheduling', 'me_college_8_scheduling_favicon', NULL, NULL, '&lt;p&gt;Lakukan cek scheduling sekarang.&lt;/p&gt;\r\n', '2026-04-18 09:38:01', '2026-04-18 09:38:44', NULL, 1),
(5, 7, 'me_college_8_scheduling', 'me_college_8_scheduling_favicon', 'me_college_8_scheduling_logo', NULL, '&lt;p&gt;Lakukan cek scheduling sekarang.&lt;/p&gt;\r\n', '2026-04-18 09:38:01', '2026-04-18 09:38:44', NULL, 1),
(6, 7, 'me_college_8_scheduling', 'me_college_8_scheduling_favicon', 'me_college_8_scheduling_logo', 'me_college_8_scheduling_foto', '&lt;p&gt;Lakukan cek scheduling sekarang.&lt;/p&gt;\r\n', '2026-04-18 09:38:01', '2026-04-18 09:39:23', NULL, 1),
(7, 7, 'me_college_8_scheduling', 'me_college_8_scheduling_favicon', 'me_college_8_scheduling_logo', 'me_college_8_scheduling_foto', '&lt;p&gt;Lakukan cek scheduling sekarang.&lt;/p&gt;\r\n', '2026-04-18 09:38:01', '2026-04-18 09:40:54', NULL, 1),
(8, 7, 'me_college_8_scheduling', 'me_college_8_scheduling_favicon', 'me_college_8_scheduling_logo', 'me_college_8_scheduling_foto', '&lt;p&gt;Lakukan cek scheduling sekarang.&lt;/p&gt;\r\n', '2026-04-18 09:38:01', '2026-04-18 09:40:54', NULL, 1),
(9, 7, 'me_college_8_scheduling', 'me_college_8_scheduling_favicon', 'me_college_8_scheduling_logo', 'me_college_8_scheduling_foto', '&lt;p&gt;Lakukan cek scheduling sekarang.&lt;/p&gt;\r\n', '2026-04-18 09:38:01', '2026-04-18 09:42:58', NULL, 1),
(10, 7, 'college_8_scheduling', 'me_college_8_scheduling_favicon', 'me_college_8_scheduling_logo', 'me_college_8_scheduling_foto', '<p>Lakukan cek scheduling sekarang.</p>\r\n', '2026-04-18 09:38:01', '2026-04-18 09:43:34', NULL, 1),
(11, 6, 'college', 'college_favicon.png', 'college_logo.png', 'college_foto.jpg', '&lt;p&gt;Universitas Universal (UVERS) adalah sebuah universitas swasta di Kota Batam yang didirikan dengan Keputusan Menteri Pendidikan dan Kebudayaan Republik Indonesia No.601/E/O/2014. Universitas Universal (UVERS) berada di bawah naungan Yayasan Pancaran Maitri bersama dengan Sekolah Maitreyawira. Belasan tahun bergelut di dunia pendidikan dengan mendirikan Sekolah Maitreyawira dari tingkat TK, SD, SMP, hingga SMA dan SMK telah menginspirasi Yayasan Pancaran Maitri untuk menyediakan pendidikan yang lebih paripurna. Cita-cita tersebut diwujudkan dengan mendirikan Universitas Universal (UVERS).&lt;/p&gt;\r\n', NULL, '2024-09-18 10:27:32', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `ot_website`
--

CREATE TABLE `ot_website` (
  `id` int NOT NULL,
  `nama_website` varchar(50) NOT NULL,
  `alamat` text NOT NULL,
  `email` varchar(50) NOT NULL,
  `phone` varchar(13) NOT NULL,
  `id_theme` int NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `updated_by` int DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `ot_website`
--

INSERT INTO `ot_website` (`id`, `nama_website`, `alamat`, `email`, `phone`, `id_theme`, `created_at`, `updated_at`, `updated_by`, `deleted_at`) VALUES
(1, 'UVERS', 'Jl Peternakan Dlm III 36, Dki Jakarta', 'uvers@gmail.com', '0-21-541-3829', 6, NULL, '2026-04-18 09:39:44', 1, NULL);

--
-- Triggers `ot_website`
--
DELIMITER $$
CREATE TRIGGER `before_update_ot_website_history` BEFORE UPDATE ON `ot_website` FOR EACH ROW BEGIN
            INSERT INTO ot_website_history 
            SET 
                id_history = NULL,
                id = OLD.id, nama_website = OLD.nama_website, alamat = OLD.alamat, email = OLD.email, phone = OLD.phone, id_theme = OLD.id_theme, created_at = OLD.created_at, updated_at = OLD.updated_at, updated_by = OLD.updated_by, deleted_at = OLD.deleted_at;
        END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `ot_website_history`
--

CREATE TABLE `ot_website_history` (
  `id_history` int UNSIGNED NOT NULL,
  `id` int NOT NULL,
  `nama_website` varchar(50) NOT NULL,
  `alamat` text NOT NULL,
  `email` varchar(50) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `updated_by` int DEFAULT NULL,
  `phone` varchar(13) NOT NULL,
  `id_theme` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `ot_website_history`
--

INSERT INTO `ot_website_history` (`id_history`, `id`, `nama_website`, `alamat`, `email`, `created_at`, `updated_at`, `deleted_at`, `updated_by`, `phone`, `id_theme`) VALUES
(1, 1, 'UVERS', 'Jl Peternakan Dlm III 36, Dki Jakarta', 'uvers@gmail.com', NULL, '2024-09-20 15:14:02', NULL, NULL, '', 0),
(2, 1, 'UVERSku', 'Jl Peternakan Dlm III 36, Dki Jakarta', 'uvers@gmail.com', NULL, '2024-09-24 07:06:32', NULL, 1, '', 0),
(3, 1, 'UVERS', 'Jl Peternakan Dlm III 36, Dki Jakarta', 'uvers@gmail.com', NULL, '2024-09-24 07:06:40', NULL, 1, '0-21-541-3829', 6),
(4, 1, 'UVERS', 'Jl Peternakan Dlm III 36, Dki Jakarta', 'uvers@gmail.com', NULL, '2024-10-10 13:13:08', NULL, 1, '0-21-541-3829', 1),
(5, 1, 'UVERS', 'Jl Peternakan Dlm III 36, Dki Jakarta', 'uvers@gmail.com', NULL, '2024-10-10 13:13:12', NULL, 1, '0-21-541-3829', 6),
(6, 1, 'UVERS', 'Jl Peternakan Dlm III 36, Dki Jakarta', 'uvers@gmail.com', NULL, '2026-04-18 09:39:44', NULL, 1, '0-21-541-3829', 7);

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `updated_by` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `updated_by` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `created_at`, `updated_at`, `deleted_at`, `updated_by`) VALUES
(14, 'App\\Models\\User', 3, 'AuthToken', '0b1376526ff5b0122524524863f33dd0589f2313d6e748b3a8854181e05282f4', '[\"*\"]', '2024-04-03 02:31:47', '2024-04-03 02:29:07', '2024-04-03 09:31:47', NULL, NULL),
(15, 'App\\Models\\User', 3, 'AuthTokenRefresh', '23f54ec93cae16377180189fa718765897831afeb2715171c4c907c78efdde7f', '[\"*\"]', NULL, '2024-04-03 02:29:07', '2024-04-03 02:29:07', NULL, NULL),
(22, 'App\\Models\\User', 1, 'AuthToken', 'ac546868b7edfca4fb30fda0351d87d87b908c9766189c59d055a42a32f194d6', '[\"*\"]', '2024-04-03 02:55:19', '2024-04-03 08:38:10', '2024-04-03 09:55:19', NULL, NULL),
(23, 'App\\Models\\User', 1, 'AuthTokenRefresh', '034848e38d7781ade84bbf31f70c8f7dc23be7567e1a5217dd96e9a0623f0fec', '[\"*\"]', NULL, '2024-04-03 08:38:10', '2024-04-03 08:38:10', NULL, NULL),
(24, 'App\\Models\\User', 4, 'AuthToken', 'a72de5c22c948a0e8f60da0ba2f4c6e60b14723e4e840c721cbdfaed2bd348fa', '[\"*\"]', NULL, '2024-04-03 09:30:37', '2024-04-03 09:30:37', NULL, NULL),
(25, 'App\\Models\\User', 4, 'AuthTokenRefresh', '808d378e8b1c866296d2990c8623abbc163f8acaf9f9c56eef2db5d289393248', '[\"*\"]', NULL, '2024-04-03 09:30:37', '2024-04-03 09:30:37', NULL, NULL),
(26, 'App\\Models\\User', 2, 'AuthToken', '488eb219b4e23eb71503542a238365288210ec61d223faa581de05092b96be36', '[\"*\"]', '2024-04-03 03:06:51', '2024-04-03 09:58:53', '2024-04-03 10:06:51', NULL, NULL),
(27, 'App\\Models\\User', 2, 'AuthTokenRefresh', 'e2678e3d76ab798a27f8a0e2b88a3417975a0f1afba8ff01fdcd33a0e6575825', '[\"*\"]', NULL, '2024-04-03 09:58:53', '2024-04-03 09:58:53', NULL, NULL),
(28, 'App\\Models\\User', 3, 'AuthToken', '55ffba7c904b85e593cd7346d34044600bac36958e099cdcd6242f694220955f', '[\"*\"]', NULL, '2024-04-03 10:06:33', '2024-04-03 10:06:33', NULL, NULL),
(29, 'App\\Models\\User', 3, 'AuthTokenRefresh', '905b160fd1dc32eae95a3972f7c7cc26befe9660ad4a62f93026e075738ddb29', '[\"*\"]', NULL, '2024-04-03 10:06:33', '2024-04-03 10:06:33', NULL, NULL),
(30, 'App\\Models\\User', 1, 'authToken', '875c12bf91c3f8bd20223252bfca0b54b3e3681339332df8ce262a1269933829', '[\"*\"]', NULL, '2024-04-06 12:35:04', '2024-04-06 12:35:04', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` char(8) NOT NULL,
  `nama` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `password` text NOT NULL,
  `phone` varchar(13) NOT NULL,
  `active` tinyint(1) NOT NULL,
  `role` varchar(25) NOT NULL,
  `email_verified_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `remember_token` varchar(100) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `updated_by` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `nama`, `email`, `password`, `phone`, `active`, `role`, `email_verified_at`, `remember_token`, `created_at`, `updated_at`, `deleted_at`, `updated_by`) VALUES
('1', 'Khen', 'khen@gmail.com', '$2y$10$KjYrPzfHnNCjGfegn4rE8uB3vFIU0ETJi5B0upn.Sto/GL5geyq.6', '081234567890', 0, 'administrator', '0000-00-00 00:00:00', '', NULL, NULL, NULL, NULL),
('10', 'mine', 'mine@gmail.com', '$2y$10$Jjs0BkkQYGzdVlgRfJxnuudzrpyqXXKXVDUyMK0QHVqBrCAh37tD.', '082287394758', 0, 'tamu', '0000-00-00 00:00:00', '', NULL, NULL, NULL, NULL),
('11', 'test', 'test@gmail.com', '$2y$10$SARX26FWF8j5MN9/n8Uofe3DFA0CWD87QCSy7pDFOjBH80dXJqfea', '082287394758', 0, 'tamu', '0000-00-00 00:00:00', '', NULL, NULL, NULL, NULL),
('2', 'Eren', 'eren@gmail.com', '$2y$10$KjYrPzfHnNCjGfegn4rE8uB3vFIU0ETJi5B0upn.Sto/GL5geyq.6', '081234567890', 0, 'resepsionis', '0000-00-00 00:00:00', '', NULL, NULL, NULL, NULL),
('3', 'Bill', 'bill@gmail.com', '$2y$10$KjYrPzfHnNCjGfegn4rE8uB3vFIU0ETJi5B0upn.Sto/GL5geyq.6', '081234567890', 0, 'tamu', '0000-00-00 00:00:00', '', NULL, NULL, NULL, NULL),
('3200010', 'Yuriko', 'yurikoaishinselo123@uvers.ac.id', '$2y$10$lzJAgkQWcyhHNeAUtyT./Oj0EcUo9kkk/UvtJ4C68xE1I/2EMPBT6', '081348171683', 0, 'tamu', '0000-00-00 00:00:00', '', '2024-10-17 20:05:05', '2024-10-17 20:05:05', NULL, NULL),
('4', 'Alex', 'alex@gmail.com', '$2y$10$KjYrPzfHnNCjGfegn4rE8uB3vFIU0ETJi5B0upn.Sto/GL5geyq.6', '08123456789', 0, 'accounting', '0000-00-00 00:00:00', '', NULL, NULL, NULL, NULL),
('5', 'Alexia', 'alexia@gmail.com', '$2y$10$KjYrPzfHnNCjGfegn4rE8uB3vFIU0ETJi5B0upn.Sto/GL5geyq.6', '081234567890', 0, 'tamu', '0000-00-00 00:00:00', '', NULL, NULL, NULL, NULL),
('6', 'Johan', 'johan@gmail.com', '$2y$10$KjYrPzfHnNCjGfegn4rE8uB3vFIU0ETJi5B0upn.Sto/GL5geyq.6', '081234567890', 0, 'tamu', '0000-00-00 00:00:00', '', NULL, NULL, NULL, NULL),
('7', 'Vito', 'vito@gmail.com', '$2y$10$KjYrPzfHnNCjGfegn4rE8uB3vFIU0ETJi5B0upn.Sto/GL5geyq.6', '08123456789', 0, 'tamu', '0000-00-00 00:00:00', '', NULL, NULL, NULL, NULL),
('8', 'Duandi 2', 'duandi@gmail.com', '$2y$10$KjYrPzfHnNCjGfegn4rE8uB3vFIU0ETJi5B0upn.Sto/GL5geyq.6', '08123456789', 0, 'tamu', '0000-00-00 00:00:00', '', NULL, NULL, NULL, NULL),
('9', 'Yodi', 'yodi@gmail.com', '$2y$10$kIn7kcgl2tgLMyRRnb/o2Ohe/ZpooS2lz/.mvU7SqWYqDKZFZefoG', '082287394758', 0, 'tamu', '0000-00-00 00:00:00', '', NULL, NULL, NULL, NULL);

--
-- Triggers `users`
--
DELIMITER $$
CREATE TRIGGER `before_update_users_history` BEFORE UPDATE ON `users` FOR EACH ROW BEGIN
            INSERT INTO users_history 
            SET 
                id_history = NULL,
                id = OLD.id, nama = OLD.nama, email = OLD.email, password = OLD.password, phone = OLD.phone, active = OLD.active, role = OLD.role, email_verified_at = OLD.email_verified_at, remember_token = OLD.remember_token, created_at = OLD.created_at, updated_at = OLD.updated_at, deleted_at = OLD.deleted_at, updated_by = OLD.updated_by;
        END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `users_history`
--

CREATE TABLE `users_history` (
  `id_history` int UNSIGNED NOT NULL,
  `id` char(8) NOT NULL,
  `nama` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `password` text NOT NULL,
  `phone` varchar(13) NOT NULL,
  `active` tinyint(1) NOT NULL,
  `role` varchar(25) NOT NULL,
  `email_verified_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `remember_token` varchar(100) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `updated_by` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `e8_semesters`
--
ALTER TABLE `e8_semesters`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `e8_semesters_history`
--
ALTER TABLE `e8_semesters_history`
  ADD PRIMARY KEY (`id_history`);

--
-- Indexes for table `e9_lecturers`
--
ALTER TABLE `e9_lecturers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nidn` (`nidn`);

--
-- Indexes for table `e9_lecturers_history`
--
ALTER TABLE `e9_lecturers_history`
  ADD PRIMARY KEY (`id_history`);

--
-- Indexes for table `e10_rooms`
--
ALTER TABLE `e10_rooms`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Indexes for table `e10_rooms_history`
--
ALTER TABLE `e10_rooms_history`
  ADD PRIMARY KEY (`id_history`);

--
-- Indexes for table `e11_courses`
--
ALTER TABLE `e11_courses`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Indexes for table `e11_courses_history`
--
ALTER TABLE `e11_courses_history`
  ADD PRIMARY KEY (`id_history`);

--
-- Indexes for table `e12_course_offerings`
--
ALTER TABLE `e12_course_offerings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `e12_course_offerings_history`
--
ALTER TABLE `e12_course_offerings_history`
  ADD PRIMARY KEY (`id_history`);

--
-- Indexes for table `e13_scheduled_classes`
--
ALTER TABLE `e13_scheduled_classes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `id_course_offering` (`id_course_offering`);

--
-- Indexes for table `e13_scheduled_classes_history`
--
ALTER TABLE `e13_scheduled_classes_history`
  ADD PRIMARY KEY (`id_history`);

--
-- Indexes for table `e14_form_p3_raw`
--
ALTER TABLE `e14_form_p3_raw`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ix_e14_form_p3_raw_batch_id` (`batch_id`);

--
-- Indexes for table `e14_form_p3_raw_history`
--
ALTER TABLE `e14_form_p3_raw_history`
  ADD PRIMARY KEY (`id_history`);

--
-- Indexes for table `e14_jurusan`
--
ALTER TABLE `e14_jurusan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `e14_jurusan_history`
--
ALTER TABLE `e14_jurusan_history`
  ADD PRIMARY KEY (`id_history`);

--
-- Indexes for table `e15_prodi`
--
ALTER TABLE `e15_prodi`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `e15_prodi_history`
--
ALTER TABLE `e15_prodi_history`
  ADD PRIMARY KEY (`id_history`);

--
-- Indexes for table `enrollments`
--
ALTER TABLE `enrollments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `course_id_fk` (`course_id`),
  ADD KEY `student_id_fk` (`student_id`);

--
-- Indexes for table `enrollments_history`
--
ALTER TABLE `enrollments_history`
  ADD PRIMARY KEY (`id_history`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `gallery`
--
ALTER TABLE `gallery`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `login_histories`
--
ALTER TABLE `login_histories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `login_histories_user_id_foreign` (`id_user`);

--
-- Indexes for table `login_histories_history`
--
ALTER TABLE `login_histories_history`
  ADD PRIMARY KEY (`id_history`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `operations`
--
ALTER TABLE `operations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ops_id_petugas_fk` (`id_petugas`),
  ADD KEY `ops_id_user+fk` (`id_user`);

--
-- Indexes for table `ot_clicks`
--
ALTER TABLE `ot_clicks`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ot_clicks_history`
--
ALTER TABLE `ot_clicks_history`
  ADD PRIMARY KEY (`id_history`);

--
-- Indexes for table `ot_decoration`
--
ALTER TABLE `ot_decoration`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ot_decoration_history`
--
ALTER TABLE `ot_decoration_history`
  ADD PRIMARY KEY (`id_history`);

--
-- Indexes for table `ot_events`
--
ALTER TABLE `ot_events`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ot_events_history`
--
ALTER TABLE `ot_events_history`
  ADD PRIMARY KEY (`id_history`);

--
-- Indexes for table `ot_gallery`
--
ALTER TABLE `ot_gallery`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ot_licenses`
--
ALTER TABLE `ot_licenses`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ot_licenses_history`
--
ALTER TABLE `ot_licenses_history`
  ADD PRIMARY KEY (`id_history`);

--
-- Indexes for table `ot_notifications`
--
ALTER TABLE `ot_notifications`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ot_notifications_history`
--
ALTER TABLE `ot_notifications_history`
  ADD PRIMARY KEY (`id_history`);

--
-- Indexes for table `ot_notif_type`
--
ALTER TABLE `ot_notif_type`
  ADD PRIMARY KEY (`id_notif_type`);

--
-- Indexes for table `ot_notif_type_history`
--
ALTER TABLE `ot_notif_type_history`
  ADD PRIMARY KEY (`id_history`);

--
-- Indexes for table `ot_pages`
--
ALTER TABLE `ot_pages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ot_pages_history`
--
ALTER TABLE `ot_pages_history`
  ADD PRIMARY KEY (`id_history`);

--
-- Indexes for table `ot_sosmed`
--
ALTER TABLE `ot_sosmed`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ot_themes`
--
ALTER TABLE `ot_themes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ot_themes_history`
--
ALTER TABLE `ot_themes_history`
  ADD PRIMARY KEY (`id_history`);

--
-- Indexes for table `ot_website`
--
ALTER TABLE `ot_website`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ot_website_history`
--
ALTER TABLE `ot_website_history`
  ADD PRIMARY KEY (`id_history`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users_history`
--
ALTER TABLE `users_history`
  ADD PRIMARY KEY (`id_history`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `e8_semesters`
--
ALTER TABLE `e8_semesters`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=800004;

--
-- AUTO_INCREMENT for table `e8_semesters_history`
--
ALTER TABLE `e8_semesters_history`
  MODIFY `id_history` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=800005;

--
-- AUTO_INCREMENT for table `e9_lecturers`
--
ALTER TABLE `e9_lecturers`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9053;

--
-- AUTO_INCREMENT for table `e9_lecturers_history`
--
ALTER TABLE `e9_lecturers_history`
  MODIFY `id_history` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=400012;

--
-- AUTO_INCREMENT for table `e10_rooms`
--
ALTER TABLE `e10_rooms`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10050;

--
-- AUTO_INCREMENT for table `e10_rooms_history`
--
ALTER TABLE `e10_rooms_history`
  MODIFY `id_history` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=400012;

--
-- AUTO_INCREMENT for table `e11_courses`
--
ALTER TABLE `e11_courses`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11070;

--
-- AUTO_INCREMENT for table `e11_courses_history`
--
ALTER TABLE `e11_courses_history`
  MODIFY `id_history` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `e12_course_offerings`
--
ALTER TABLE `e12_course_offerings`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12094;

--
-- AUTO_INCREMENT for table `e12_course_offerings_history`
--
ALTER TABLE `e12_course_offerings_history`
  MODIFY `id_history` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `e13_scheduled_classes`
--
ALTER TABLE `e13_scheduled_classes`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1743;

--
-- AUTO_INCREMENT for table `e13_scheduled_classes_history`
--
ALTER TABLE `e13_scheduled_classes_history`
  MODIFY `id_history` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=47;

--
-- AUTO_INCREMENT for table `e14_form_p3_raw_history`
--
ALTER TABLE `e14_form_p3_raw_history`
  MODIFY `id_history` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `e14_jurusan_history`
--
ALTER TABLE `e14_jurusan_history`
  MODIFY `id_history` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `e15_prodi_history`
--
ALTER TABLE `e15_prodi_history`
  MODIFY `id_history` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `enrollments_history`
--
ALTER TABLE `enrollments_history`
  MODIFY `id_history` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `gallery`
--
ALTER TABLE `gallery`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `login_histories`
--
ALTER TABLE `login_histories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=412;

--
-- AUTO_INCREMENT for table `login_histories_history`
--
ALTER TABLE `login_histories_history`
  MODIFY `id_history` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `operations`
--
ALTER TABLE `operations`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `ot_clicks`
--
ALTER TABLE `ot_clicks`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3394;

--
-- AUTO_INCREMENT for table `ot_clicks_history`
--
ALTER TABLE `ot_clicks_history`
  MODIFY `id_history` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ot_decoration`
--
ALTER TABLE `ot_decoration`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT for table `ot_decoration_history`
--
ALTER TABLE `ot_decoration_history`
  MODIFY `id_history` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT for table `ot_events`
--
ALTER TABLE `ot_events`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `ot_events_history`
--
ALTER TABLE `ot_events_history`
  MODIFY `id_history` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ot_gallery`
--
ALTER TABLE `ot_gallery`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `ot_licenses`
--
ALTER TABLE `ot_licenses`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `ot_licenses_history`
--
ALTER TABLE `ot_licenses_history`
  MODIFY `id_history` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ot_notifications`
--
ALTER TABLE `ot_notifications`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=432;

--
-- AUTO_INCREMENT for table `ot_notifications_history`
--
ALTER TABLE `ot_notifications_history`
  MODIFY `id_history` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=378;

--
-- AUTO_INCREMENT for table `ot_notif_type`
--
ALTER TABLE `ot_notif_type`
  MODIFY `id_notif_type` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ot_notif_type_history`
--
ALTER TABLE `ot_notif_type_history`
  MODIFY `id_history` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ot_pages`
--
ALTER TABLE `ot_pages`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=358;

--
-- AUTO_INCREMENT for table `ot_pages_history`
--
ALTER TABLE `ot_pages_history`
  MODIFY `id_history` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ot_sosmed`
--
ALTER TABLE `ot_sosmed`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `ot_themes`
--
ALTER TABLE `ot_themes`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `ot_themes_history`
--
ALTER TABLE `ot_themes_history`
  MODIFY `id_history` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `ot_website`
--
ALTER TABLE `ot_website`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `ot_website_history`
--
ALTER TABLE `ot_website_history`
  MODIFY `id_history` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `users_history`
--
ALTER TABLE `users_history`
  MODIFY `id_history` int UNSIGNED NOT NULL AUTO_INCREMENT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
