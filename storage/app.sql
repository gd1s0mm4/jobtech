-- phpMyAdmin SQL Dump
-- version 5.2.1deb1ubuntu0.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Oct 03, 2023 at 05:53 AM
-- Server version: 10.11.2-MariaDB-1
-- PHP Version: 8.1.12-1ubuntu4.3

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `jobpilot`
--

-- --------------------------------------------------------

--
-- Table structure for table `abouts`
--

CREATE TABLE `abouts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `about_title` varchar(255) NOT NULL,
  `about_sub_title` varchar(255) NOT NULL,
  `about_description` text NOT NULL,
  `about_brand_logo` varchar(255) NOT NULL DEFAULT 'frontend/assets/images/all-img/brand-1.png',
  `about_brand_logo1` varchar(255) NOT NULL DEFAULT 'frontend/assets/images/all-img/brand-2.png',
  `about_brand_logo2` varchar(255) NOT NULL DEFAULT 'frontend/assets/images/all-img/brand-3.png',
  `about_brand_logo3` varchar(255) NOT NULL DEFAULT 'frontend/assets/images/all-img/brand-1.png',
  `about_brand_logo4` varchar(255) NOT NULL DEFAULT 'frontend/assets/images/all-img/brand-2.png',
  `about_brand_logo5` varchar(255) NOT NULL DEFAULT 'frontend/assets/images/all-img/brand-3.png',
  `about_banner_img` varchar(255) NOT NULL DEFAULT 'frontend/assets/images/banner/about-banner-1.jpg',
  `about_banner_img1` varchar(255) NOT NULL DEFAULT 'frontend/assets/images/banner/about-banner-1.jpg',
  `about_banner_img2` varchar(255) NOT NULL DEFAULT 'frontend/assets/images/banner/about-banner-1.jpg',
  `about_banner_img3` varchar(255) NOT NULL DEFAULT 'frontend/assets/images/banner/about-banner-1.jpg',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `image` varchar(255) NOT NULL DEFAULT 'backend/image/default.png',
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `name`, `email`, `email_verified_at`, `password`, `image`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 'admin@mail.com', '2023-10-02 23:52:30', '$2y$10$3lDtMFWlbnjwiiLH/f0i9eUgQX3zDTlhh6kTlDRMo5nL9AtGMzx72', 'backend/image/default.png', 'hdPmEsVGy2', '2023-10-02 23:52:30', '2023-10-02 23:52:30');

-- --------------------------------------------------------

--
-- Table structure for table `admin_searches`
--

CREATE TABLE `admin_searches` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `page_title` varchar(255) DEFAULT NULL,
  `url` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `application_groups`
--

CREATE TABLE `application_groups` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `order` smallint(6) NOT NULL DEFAULT 0,
  `is_deleteable` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `applied_jobs`
--

CREATE TABLE `applied_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `candidate_id` bigint(20) UNSIGNED NOT NULL,
  `job_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `candidate_resume_id` bigint(20) UNSIGNED NOT NULL,
  `cover_letter` longtext DEFAULT NULL,
  `application_group_id` bigint(20) UNSIGNED NOT NULL,
  `order` smallint(6) NOT NULL DEFAULT 0,
  `answers` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`answers`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `benefits`
--

CREATE TABLE `benefits` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `benefits`
--

INSERT INTO `benefits` (`id`, `company_id`, `created_at`, `updated_at`) VALUES
(1, NULL, '2023-10-02 23:52:38', '2023-10-02 23:52:38'),
(2, NULL, '2023-10-02 23:52:38', '2023-10-02 23:52:38'),
(3, NULL, '2023-10-02 23:52:38', '2023-10-02 23:52:38'),
(4, NULL, '2023-10-02 23:52:38', '2023-10-02 23:52:38'),
(5, NULL, '2023-10-02 23:52:38', '2023-10-02 23:52:38'),
(6, NULL, '2023-10-02 23:52:38', '2023-10-02 23:52:38'),
(7, NULL, '2023-10-02 23:52:38', '2023-10-02 23:52:38'),
(8, NULL, '2023-10-02 23:52:38', '2023-10-02 23:52:38'),
(9, NULL, '2023-10-02 23:52:38', '2023-10-02 23:52:38'),
(10, NULL, '2023-10-02 23:52:38', '2023-10-02 23:52:38'),
(11, NULL, '2023-10-02 23:52:38', '2023-10-02 23:52:38'),
(12, NULL, '2023-10-02 23:52:38', '2023-10-02 23:52:38'),
(13, NULL, '2023-10-02 23:52:38', '2023-10-02 23:52:38'),
(14, NULL, '2023-10-02 23:52:38', '2023-10-02 23:52:38'),
(15, NULL, '2023-10-02 23:52:38', '2023-10-02 23:52:38'),
(16, NULL, '2023-10-02 23:52:38', '2023-10-02 23:52:38');

-- --------------------------------------------------------

--
-- Table structure for table `benefit_translations`
--

CREATE TABLE `benefit_translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `benefit_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `locale` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `benefit_translations`
--

INSERT INTO `benefit_translations` (`id`, `benefit_id`, `name`, `locale`, `created_at`, `updated_at`) VALUES
(1, 1, '400k', 'en', '2023-10-02 23:52:38', '2023-10-02 23:52:38'),
(2, 2, 'Distribution team', 'en', '2023-10-02 23:52:38', '2023-10-02 23:52:38'),
(3, 3, 'Async', 'en', '2023-10-02 23:52:38', '2023-10-02 23:52:38'),
(4, 4, 'Vision insurance', 'en', '2023-10-02 23:52:38', '2023-10-02 23:52:38'),
(5, 5, 'Unlimited vacation', 'en', '2023-10-02 23:52:38', '2023-10-02 23:52:38'),
(6, 6, 'Paid time off', 'en', '2023-10-02 23:52:38', '2023-10-02 23:52:38'),
(7, 7, '4 day workweek', 'en', '2023-10-02 23:52:38', '2023-10-02 23:52:38'),
(8, 8, 'Company retreats', 'en', '2023-10-02 23:52:38', '2023-10-02 23:52:38'),
(9, 9, 'Coworking budget', 'en', '2023-10-02 23:52:38', '2023-10-02 23:52:38'),
(10, 10, 'Learning budget', 'en', '2023-10-02 23:52:38', '2023-10-02 23:52:38'),
(11, 11, 'Free gym membership', 'en', '2023-10-02 23:52:38', '2023-10-02 23:52:38'),
(12, 12, 'Home office budget', 'en', '2023-10-02 23:52:38', '2023-10-02 23:52:38'),
(13, 13, 'Pay in crypto', 'en', '2023-10-02 23:52:38', '2023-10-02 23:52:38'),
(14, 14, 'Profit sharing', 'en', '2023-10-02 23:52:38', '2023-10-02 23:52:38'),
(15, 15, 'No policies at work', 'en', '2023-10-02 23:52:38', '2023-10-02 23:52:38'),
(16, 16, 'Equity compensation', 'en', '2023-10-02 23:52:38', '2023-10-02 23:52:38');

-- --------------------------------------------------------

--
-- Table structure for table `bookmark_candidate_company`
--

CREATE TABLE `bookmark_candidate_company` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `candidate_id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `bookmark_candidate_job`
--

CREATE TABLE `bookmark_candidate_job` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `candidate_id` bigint(20) UNSIGNED NOT NULL,
  `job_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `bookmark_company`
--

CREATE TABLE `bookmark_company` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `candidate_id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `bookmark_company_category`
--

CREATE TABLE `bookmark_company_category` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `bookmark_id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `candidates`
--

CREATE TABLE `candidates` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED DEFAULT NULL,
  `profession_id` bigint(20) UNSIGNED DEFAULT NULL,
  `experience_id` bigint(20) UNSIGNED DEFAULT NULL,
  `education_id` bigint(20) UNSIGNED DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `first_name` varchar(255) DEFAULT NULL,
  `last_name` varchar(255) DEFAULT NULL,
  `gender` enum('male','female','other') DEFAULT NULL,
  `website` varchar(255) DEFAULT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `cv` varchar(255) DEFAULT NULL,
  `bio` text DEFAULT NULL,
  `marital_status` varchar(255) DEFAULT NULL,
  `birth_date` datetime DEFAULT NULL,
  `visibility` tinyint(1) NOT NULL DEFAULT 1,
  `cv_visibility` tinyint(1) NOT NULL DEFAULT 1,
  `received_job_alert` tinyint(1) NOT NULL DEFAULT 1,
  `profile_complete` int(11) NOT NULL DEFAULT 100,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `exact_location` varchar(255) DEFAULT NULL,
  `neighborhood` varchar(255) DEFAULT NULL,
  `locality` varchar(255) DEFAULT NULL,
  `place` varchar(255) DEFAULT NULL,
  `district` varchar(255) DEFAULT NULL,
  `postcode` varchar(255) DEFAULT NULL,
  `region` varchar(255) DEFAULT NULL,
  `country` varchar(255) DEFAULT NULL,
  `long` double DEFAULT NULL,
  `lat` double DEFAULT NULL,
  `status` enum('available','not_available','available_in') NOT NULL DEFAULT 'available',
  `available_in` date DEFAULT NULL,
  `whatsapp_number` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `candidate_cv_views`
--

CREATE TABLE `candidate_cv_views` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `candidate_id` bigint(20) UNSIGNED NOT NULL,
  `view_date` datetime NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `candidate_education`
--

CREATE TABLE `candidate_education` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `candidate_id` bigint(20) UNSIGNED NOT NULL,
  `level` varchar(255) NOT NULL,
  `degree` varchar(255) NOT NULL,
  `year` int(11) NOT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `candidate_experiences`
--

CREATE TABLE `candidate_experiences` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `candidate_id` bigint(20) UNSIGNED NOT NULL,
  `company` varchar(255) NOT NULL,
  `department` varchar(255) NOT NULL,
  `designation` varchar(255) NOT NULL,
  `start` date NOT NULL,
  `end` date DEFAULT NULL,
  `responsibilities` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `currently_working` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `candidate_job_alerts`
--

CREATE TABLE `candidate_job_alerts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `candidate_id` bigint(20) UNSIGNED NOT NULL,
  `job_role_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `candidate_language`
--

CREATE TABLE `candidate_language` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `candidate_id` bigint(20) UNSIGNED NOT NULL,
  `candidate_language_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `candidate_languages`
--

CREATE TABLE `candidate_languages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `candidate_languages`
--

INSERT INTO `candidate_languages` (`id`, `name`, `slug`, `created_at`, `updated_at`) VALUES
(1, 'Abkhaz', 'abkhaz', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(2, 'Afar', 'afar', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(3, 'Afrikaans', 'afrikaans', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(4, 'Akan', 'akan', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(5, 'Albanian', 'albanian', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(6, 'Amharic', 'amharic', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(7, 'Arabic', 'arabic', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(8, 'Aragonese', 'aragonese', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(9, 'Armenian', 'armenian', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(10, 'Assamese', 'assamese', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(11, 'Avaric', 'avaric', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(12, 'Avestan', 'avestan', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(13, 'Aymara', 'aymara', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(14, 'Azerbaijani', 'azerbaijani', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(15, 'Bambara', 'bambara', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(16, 'Bashkir', 'bashkir', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(17, 'Basque', 'basque', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(18, 'Belarusian', 'belarusian', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(19, 'Bengali', 'bengali', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(20, 'Bihari', 'bihari', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(21, 'Bislama', 'bislama', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(22, 'Bosnian', 'bosnian', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(23, 'Breton', 'breton', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(24, 'Bulgarian', 'bulgarian', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(25, 'Burmese', 'burmese', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(26, 'Catalan; Valencian', 'catalan-valencian', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(27, 'Chamorro', 'chamorro', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(28, 'Chechen', 'chechen', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(29, 'Chichewa; Chewa; Nyanja', 'chichewa-chewa-nyanja', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(30, 'Chinese', 'chinese', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(31, 'Chuvash', 'chuvash', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(32, 'Cornish', 'cornish', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(33, 'Corsican', 'corsican', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(34, 'Cree', 'cree', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(35, 'Croatian', 'croatian', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(36, 'Czech', 'czech', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(37, 'Danish', 'danish', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(38, 'Divehi; Dhivehi; Maldivian;', 'divehi-dhivehi-maldivian', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(39, 'Dutch', 'dutch', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(40, 'English', 'english', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(41, 'Esperanto', 'esperanto', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(42, 'Estonian', 'estonian', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(43, 'Ewe', 'ewe', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(44, 'Faroese', 'faroese', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(45, 'Fijian', 'fijian', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(46, 'Finnish', 'finnish', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(47, 'French', 'french', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(48, 'Fula; Fulah; Pulaar; Pular', 'fula-fulah-pulaar-pular', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(49, 'Galician', 'galician', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(50, 'Georgian', 'georgian', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(51, 'German', 'german', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(52, 'Greek, Modern', 'greek-modern', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(53, 'Guaraní', 'guarani', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(54, 'Gujarati', 'gujarati', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(55, 'Haitian; Haitian Creole', 'haitian-haitian-creole', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(56, 'Hausa', 'hausa', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(57, 'Hebrew', 'hebrew', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(58, 'Hebrew', 'hebrew', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(59, 'Herero', 'herero', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(60, 'Hindi', 'hindi', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(61, 'Hiri Motu', 'hiri-motu', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(62, 'Hungarian', 'hungarian', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(63, 'Interlingua', 'interlingua', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(64, 'Indonesian', 'indonesian', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(65, 'Interlingue', 'interlingue', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(66, 'Irish', 'irish', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(67, 'Igbo', 'igbo', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(68, 'Inupiaq', 'inupiaq', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(69, 'Ido', 'ido', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(70, 'Icelandic', 'icelandic', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(71, 'Italian', 'italian', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(72, 'Inuktitut', 'inuktitut', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(73, 'Japanese', 'japanese', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(74, 'Javanese', 'javanese', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(75, 'Kalaallisut, Greenlandic', 'kalaallisut-greenlandic', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(76, 'Kannada', 'kannada', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(77, 'Kanuri', 'kanuri', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(78, 'Kashmiri', 'kashmiri', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(79, 'Kazakh', 'kazakh', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(80, 'Khmer', 'khmer', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(81, 'Kikuyu, Gikuyu', 'kikuyu-gikuyu', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(82, 'Kinyarwanda', 'kinyarwanda', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(83, 'Kirghiz, Kyrgyz', 'kirghiz-kyrgyz', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(84, 'Komi', 'komi', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(85, 'Kongo', 'kongo', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(86, 'Korean', 'korean', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(87, 'Kurdish', 'kurdish', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(88, 'Kwanyama, Kuanyama', 'kwanyama-kuanyama', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(89, 'Latin', 'latin', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(90, 'Luxembourgish, Letzeburgesch', 'luxembourgish-letzeburgesch', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(91, 'Luganda', 'luganda', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(92, 'Limburgish, Limburgan, Limburger', 'limburgish-limburgan-limburger', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(93, 'Lingala', 'lingala', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(94, 'Lao', 'lao', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(95, 'Lithuanian', 'lithuanian', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(96, 'Luba-Katanga', 'luba-katanga', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(97, 'Latvian', 'latvian', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(98, 'Manx', 'manx', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(99, 'Macedonian', 'macedonian', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(100, 'Malagasy', 'malagasy', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(101, 'Malay', 'malay', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(102, 'Malayalam', 'malayalam', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(103, 'Maltese', 'maltese', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(104, 'Māori', 'maori', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(105, 'Marathi (Marāṭhī)', 'marathi-marathi', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(106, 'Marshallese', 'marshallese', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(107, 'Mongolian', 'mongolian', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(108, 'Nauru', 'nauru', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(109, 'Navajo, Navaho', 'navajo-navaho', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(110, 'Norwegian Bokmål', 'norwegian-bokmal', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(111, 'North Ndebele', 'north-ndebele', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(112, 'Nepali', 'nepali', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(113, 'Ndonga', 'ndonga', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(114, 'Norwegian Nynorsk', 'norwegian-nynorsk', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(115, 'Norwegian', 'norwegian', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(116, 'Nuosu', 'nuosu', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(117, 'South Ndebele', 'south-ndebele', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(118, 'Occitan', 'occitan', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(119, 'Ojibwe, Ojibwa', 'ojibwe-ojibwa', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(120, 'Old Church Slavonic, Church Slavic, Church Slavonic, Old Bulgarian, Old Slavonic', 'old-church-slavonic-church-slavic-church-slavonic-old-bulgarian-old-slavonic', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(121, 'Oromo', 'oromo', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(122, 'Oriya', 'oriya', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(123, 'Ossetian, Ossetic', 'ossetian-ossetic', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(124, 'Panjabi, Punjabi', 'panjabi-punjabi', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(125, 'Pāli', 'pali', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(126, 'Persian', 'persian', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(127, 'Polish', 'polish', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(128, 'Pashto, Pushto', 'pashto-pushto', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(129, 'Portuguese', 'portuguese', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(130, 'Quechua', 'quechua', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(131, 'Romansh', 'romansh', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(132, 'Kirundi', 'kirundi', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(133, 'Romanian, Moldavian, Moldovan', 'romanian-moldavian-moldovan', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(134, 'Russian', 'russian', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(135, 'Sanskrit (Saṁskṛta)', 'sanskrit-saskta', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(136, 'Sardinian', 'sardinian', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(137, 'Sindhi', 'sindhi', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(138, 'Northern Sami', 'northern-sami', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(139, 'Samoan', 'samoan', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(140, 'Sango', 'sango', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(141, 'Serbian', 'serbian', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(142, 'Scottish Gaelic; Gaelic', 'scottish-gaelic-gaelic', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(143, 'Shona', 'shona', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(144, 'Sinhala, Sinhalese', 'sinhala-sinhalese', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(145, 'Slovak', 'slovak', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(146, 'Slovene', 'slovene', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(147, 'Somali', 'somali', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(148, 'Southern Sotho', 'southern-sotho', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(149, 'Spanish; Castilian', 'spanish-castilian', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(150, 'Sundanese', 'sundanese', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(151, 'Swahili', 'swahili', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(152, 'Swati', 'swati', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(153, 'Swedish', 'swedish', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(154, 'Tamil', 'tamil', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(155, 'Telugu', 'telugu', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(156, 'Tajik', 'tajik', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(157, 'Thai', 'thai', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(158, 'Tigrinya', 'tigrinya', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(159, 'Tibetan Standard, Tibetan, Central', 'tibetan-standard-tibetan-central', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(160, 'Turkmen', 'turkmen', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(161, 'Tagalog', 'tagalog', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(162, 'Tswana', 'tswana', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(163, 'Tonga (Tonga Islands)', 'tonga-tonga-islands', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(164, 'Turkish', 'turkish', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(165, 'Tsonga', 'tsonga', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(166, 'Tatar', 'tatar', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(167, 'Twi', 'twi', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(168, 'Tahitian', 'tahitian', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(169, 'Uighur, Uyghur', 'uighur-uyghur', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(170, 'Ukrainian', 'ukrainian', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(171, 'Urdu', 'urdu', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(172, 'Uzbek', 'uzbek', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(173, 'Venda', 'venda', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(174, 'Vietnamese', 'vietnamese', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(175, 'Volapük', 'volapuk', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(176, 'Walloon', 'walloon', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(177, 'Welsh', 'welsh', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(178, 'Wolof', 'wolof', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(179, 'Western Frisian', 'western-frisian', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(180, 'Xhosa', 'xhosa', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(181, 'Yiddish', 'yiddish', '2023-10-02 23:52:37', '2023-10-02 23:52:37'),
(182, 'Yoruba', 'yoruba', '2023-10-02 23:52:38', '2023-10-02 23:52:38'),
(183, 'Zhuang, Chuang', 'zhuang-chuang', '2023-10-02 23:52:38', '2023-10-02 23:52:38');

-- --------------------------------------------------------

--
-- Table structure for table `candidate_resumes`
--

CREATE TABLE `candidate_resumes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `candidate_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `file` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `candidate_skill`
--

CREATE TABLE `candidate_skill` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `candidate_id` bigint(20) UNSIGNED NOT NULL,
  `skill_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cms`
--

CREATE TABLE `cms` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `about_brand_logo` varchar(255) DEFAULT NULL,
  `about_brand_logo1` varchar(255) DEFAULT NULL,
  `about_brand_logo2` varchar(255) DEFAULT NULL,
  `about_brand_logo3` varchar(255) DEFAULT NULL,
  `about_brand_logo4` varchar(255) DEFAULT NULL,
  `about_brand_logo5` varchar(255) DEFAULT NULL,
  `about_banner_img` varchar(255) DEFAULT NULL,
  `about_banner_img1` varchar(255) DEFAULT NULL,
  `about_banner_img2` varchar(255) DEFAULT NULL,
  `about_banner_img3` varchar(255) DEFAULT NULL,
  `mission_image` varchar(255) DEFAULT NULL,
  `candidate_image` varchar(255) DEFAULT NULL,
  `employers_image` varchar(255) DEFAULT NULL,
  `contact_map` text NOT NULL,
  `register_page_image` varchar(255) DEFAULT NULL,
  `login_page_image` varchar(255) DEFAULT NULL,
  `home_page_banner_image` varchar(255) DEFAULT NULL,
  `page403_image` varchar(255) DEFAULT NULL,
  `page404_image` varchar(255) DEFAULT NULL,
  `page500_image` varchar(255) DEFAULT NULL,
  `page503_image` varchar(255) DEFAULT NULL,
  `comingsoon_image` varchar(255) DEFAULT NULL,
  `footer_phone_no` varchar(255) DEFAULT NULL,
  `footer_facebook_link` varchar(255) DEFAULT NULL,
  `footer_instagram_link` varchar(255) DEFAULT NULL,
  `footer_twitter_link` varchar(255) DEFAULT NULL,
  `footer_youtube_link` varchar(255) DEFAULT NULL,
  `privary_page` longtext DEFAULT NULL,
  `terms_page` longtext DEFAULT NULL,
  `refund_page` longtext DEFAULT NULL,
  `maintenance_image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cms`
--

INSERT INTO `cms` (`id`, `about_brand_logo`, `about_brand_logo1`, `about_brand_logo2`, `about_brand_logo3`, `about_brand_logo4`, `about_brand_logo5`, `about_banner_img`, `about_banner_img1`, `about_banner_img2`, `about_banner_img3`, `mission_image`, `candidate_image`, `employers_image`, `contact_map`, `register_page_image`, `login_page_image`, `home_page_banner_image`, `page403_image`, `page404_image`, `page500_image`, `page503_image`, `comingsoon_image`, `footer_phone_no`, `footer_facebook_link`, `footer_instagram_link`, `footer_twitter_link`, `footer_youtube_link`, `privary_page`, `terms_page`, `refund_page`, `maintenance_image`, `created_at`, `updated_at`) VALUES
(1, 'frontend/assets/images/all-img/brand-1.png', 'frontend/assets/images/all-img/brand-2.png', 'frontend/assets/images/all-img/brand-1.png', 'frontend/assets/images/all-img/brand-2.png', 'frontend/assets/images/all-img/brand-1.png', 'frontend/assets/images/all-img/brand-2.png', 'frontend/assets/images/banner/about-banner-1.jpg', 'frontend/assets/images/banner/about-banner-2.jpg', 'frontend/assets/images/banner/about-banner-3.jpg', 'frontend/assets/images/banner/about-banner-4.jpg', 'frontend/assets/images/banner/about-banner-5.png', 'frontend/assets/images/all-img/cta-1.png', 'frontend/assets/images/all-img/cta-2.png', '<iframe src=\"https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3651.2278794778554!2d90.34898411536302!3d23.77489829375602!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3755c1e1938cc90b%3A0xbcfacb6b89117685!2sZakir%20Soft%20-%20Innovative%20Software%20%26%20Web%20Development%20Solutions!5e0!3m2!1sen!2sbd!4v1629355846404!5m2!1sen!2sbd\" width=\"100%\" height=\"536\" style=\"border:0;\" allowfullscreen=\"\" loading=\"lazy\"></iframe>', 'frontend/assets/images/all-img/auth-img.png', 'frontend/assets/images/all-img/auth-img.png', NULL, 'frontend/assets/images/banner/error-banner.png', 'frontend/assets/images/banner/error-banner.png', 'frontend/assets/images/banner/error-banner.png', 'frontend/assets/images/banner/error-banner.png', 'frontend/assets/images/all-img/coming-banner.png', '319-555-0115', 'https://www.facebook.com/zakirsoft', 'https://www.instagram.com/zakirsoft', 'https://www.twitter.com/zakirsoft', 'https://www.youtube.com/zakirsoft', '<h2>01. Privacy Policy</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue, mattis faucibus nisl vehicula nec. Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo. Vivamus nec neque a libero sodales aliquam a et dolor.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><h2>02. Limitations</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue.</li><li>mattis faucibus nisl vehicula nec, Mauris at scelerisque lorem.</li><li>Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et. Aenean vel metus leo.</li><li>Vivamus nec neque a libero sodales aliquam a et dolor.</li></ul><h2>03. Security</h2><p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur ex neque, elementum eu blandit in, ornare eu purus. Fusce eu rhoncus mi, quis ultrices lacus. Phasellus id pellentesque nulla. Cras erat nisi, mattis et efficitur et, iaculis a lacus. Fusce gravida augue quis leo facilisis.</p><h2>04. Privacy Policy</h2><p>Praesent non sem facilisis, hendrerit nisi vitae, volutpat quam. Aliquam metus mauris, semper eu eros vitae, blandit tristique metus. Vestibulum maximus nec justo sed maximus. Vivamus sit amet turpis sem. Integer vitae tortor ac ex scelerisque facilisis ac vitae urna. In hac habitasse platea dictumst. Maecenas imperdiet tortor arcu, nec tincidunt neque malesuada volutpat.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><p>Fusce rutrum mauris sit amet justo rutrum, ut sodales lorem ullamcorper. Aliquam vitae iaculis urna. Nulla vitae mi vel nisl viverra ullamcorper vel elementum est. Mauris vitae elit nec enim tincidunt aliquet. Donec ultrices nulla a enim pulvinar, quis pulvinar lacus consectetur. Donec dignissim, risus nec mollis efficitur, turpis erat blandit urna, eget elementum lacus lectus eget lorem.</p><p><br>&nbsp;</p>', '<h2>01. Terms &amp; Condition</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue, mattis faucibus nisl vehicula nec. Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo. Vivamus nec neque a libero sodales aliquam a et dolor.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><h2>02. Limitations</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue.</li><li>mattis faucibus nisl vehicula nec, Mauris at scelerisque lorem.</li><li>Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et. Aenean vel metus leo.</li><li>Vivamus nec neque a libero sodales aliquam a et dolor.</li></ul><h2>03. Security</h2><p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur ex neque, elementum eu blandit in, ornare eu purus. Fusce eu rhoncus mi, quis ultrices lacus. Phasellus id pellentesque nulla. Cras erat nisi, mattis et efficitur et, iaculis a lacus. Fusce gravida augue quis leo facilisis.</p><h2>04. Privacy Policy</h2><p>Praesent non sem facilisis, hendrerit nisi vitae, volutpat quam. Aliquam metus mauris, semper eu eros vitae, blandit tristique metus. Vestibulum maximus nec justo sed maximus. Vivamus sit amet turpis sem. Integer vitae tortor ac ex scelerisque facilisis ac vitae urna. In hac habitasse platea dictumst. Maecenas imperdiet tortor arcu, nec tincidunt neque malesuada volutpat.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><p>Fusce rutrum mauris sit amet justo rutrum, ut sodales lorem ullamcorper. Aliquam vitae iaculis urna. Nulla vitae mi vel nisl viverra ullamcorper vel elementum est. Mauris vitae elit nec enim tincidunt aliquet. Donec ultrices nulla a enim pulvinar, quis pulvinar lacus consectetur. Donec dignissim, risus nec mollis efficitur, turpis erat blandit urna, eget elementum lacus lectus eget lorem.</p><p><br>&nbsp;</p>', '<h2>01. Refund Policy</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue, mattis faucibus nisl vehicula nec. Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo. Vivamus nec neque a libero sodales aliquam a et dolor.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><h2>02. Limitations</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue.</li><li>mattis faucibus nisl vehicula nec, Mauris at scelerisque lorem.</li><li>Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et. Aenean vel metus leo.</li><li>Vivamus nec neque a libero sodales aliquam a et dolor.</li></ul><h2>03. Security</h2><p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur ex neque, elementum eu blandit in, ornare eu purus. Fusce eu rhoncus mi, quis ultrices lacus. Phasellus id pellentesque nulla. Cras erat nisi, mattis et efficitur et, iaculis a lacus. Fusce gravida augue quis leo facilisis.</p><h2>04. Privacy Policy</h2><p>Praesent non sem facilisis, hendrerit nisi vitae, volutpat quam. Aliquam metus mauris, semper eu eros vitae, blandit tristique metus. Vestibulum maximus nec justo sed maximus. Vivamus sit amet turpis sem. Integer vitae tortor ac ex scelerisque facilisis ac vitae urna. In hac habitasse platea dictumst. Maecenas imperdiet tortor arcu, nec tincidunt neque malesuada volutpat.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><p>Fusce rutrum mauris sit amet justo rutrum, ut sodales lorem ullamcorper. Aliquam vitae iaculis urna. Nulla vitae mi vel nisl viverra ullamcorper vel elementum est. Mauris vitae elit nec enim tincidunt aliquet. Donec ultrices nulla a enim pulvinar, quis pulvinar lacus consectetur. Donec dignissim, risus nec mollis efficitur, turpis erat blandit urna, eget elementum lacus lectus eget lorem.</p><p><br>&nbsp;</p>', 'frontend/assets/images/all-img/coming-banner.png', '2023-10-02 23:52:29', '2023-10-02 23:52:29');

-- --------------------------------------------------------

--
-- Table structure for table `cms_contents`
--

CREATE TABLE `cms_contents` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `page_slug` varchar(255) DEFAULT NULL,
  `translation_code` varchar(255) DEFAULT NULL,
  `text` longtext DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cms_contents`
--

INSERT INTO `cms_contents` (`id`, `page_slug`, `translation_code`, `text`, `created_at`, `updated_at`) VALUES
(1, 'terms_condition_page', 'en', '<h2>01. Terms &amp; Condition</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue, mattis faucibus nisl vehicula nec. Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo. Vivamus nec neque a libero sodales aliquam a et dolor.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><h2>02. Limitations</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue.</li><li>mattis faucibus nisl vehicula nec, Mauris at scelerisque lorem.</li><li>Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et. Aenean vel metus leo.</li><li>Vivamus nec neque a libero sodales aliquam a et dolor.</li></ul><h2>03. Security</h2><p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur ex neque, elementum eu blandit in, ornare eu purus. Fusce eu rhoncus mi, quis ultrices lacus. Phasellus id pellentesque nulla. Cras erat nisi, mattis et efficitur et, iaculis a lacus. Fusce gravida augue quis leo facilisis.</p><h2>04. Privacy Policy</h2><p>Praesent non sem facilisis, hendrerit nisi vitae, volutpat quam. Aliquam metus mauris, semper eu eros vitae, blandit tristique metus. Vestibulum maximus nec justo sed maximus. Vivamus sit amet turpis sem. Integer vitae tortor ac ex scelerisque facilisis ac vitae urna. In hac habitasse platea dictumst. Maecenas imperdiet tortor arcu, nec tincidunt neque malesuada volutpat.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><p>Fusce rutrum mauris sit amet justo rutrum, ut sodales lorem ullamcorper. Aliquam vitae iaculis urna. Nulla vitae mi vel nisl viverra ullamcorper vel elementum est. Mauris vitae elit nec enim tincidunt aliquet. Donec ultrices nulla a enim pulvinar, quis pulvinar lacus consectetur. Donec dignissim, risus nec mollis efficitur, turpis erat blandit urna, eget elementum lacus lectus eget lorem.</p><p><br>&nbsp;</p>', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(2, 'privacy_page', 'en', '<h2>01. Privacy Policy</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue, mattis faucibus nisl vehicula nec. Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo. Vivamus nec neque a libero sodales aliquam a et dolor.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><h2>02. Limitations</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue.</li><li>mattis faucibus nisl vehicula nec, Mauris at scelerisque lorem.</li><li>Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et. Aenean vel metus leo.</li><li>Vivamus nec neque a libero sodales aliquam a et dolor.</li></ul><h2>03. Security</h2><p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur ex neque, elementum eu blandit in, ornare eu purus. Fusce eu rhoncus mi, quis ultrices lacus. Phasellus id pellentesque nulla. Cras erat nisi, mattis et efficitur et, iaculis a lacus. Fusce gravida augue quis leo facilisis.</p><h2>04. Privacy Policy</h2><p>Praesent non sem facilisis, hendrerit nisi vitae, volutpat quam. Aliquam metus mauris, semper eu eros vitae, blandit tristique metus. Vestibulum maximus nec justo sed maximus. Vivamus sit amet turpis sem. Integer vitae tortor ac ex scelerisque facilisis ac vitae urna. In hac habitasse platea dictumst. Maecenas imperdiet tortor arcu, nec tincidunt neque malesuada volutpat.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><p>Fusce rutrum mauris sit amet justo rutrum, ut sodales lorem ullamcorper. Aliquam vitae iaculis urna. Nulla vitae mi vel nisl viverra ullamcorper vel elementum est. Mauris vitae elit nec enim tincidunt aliquet. Donec ultrices nulla a enim pulvinar, quis pulvinar lacus consectetur. Donec dignissim, risus nec mollis efficitur, turpis erat blandit urna, eget elementum lacus lectus eget lorem.</p><p><br>&nbsp;</p>', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(3, 'refund_page', 'en', '<h2>01. Refund Policy</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue, mattis faucibus nisl vehicula nec. Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo. Vivamus nec neque a libero sodales aliquam a et dolor.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><h2>02. Limitations</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue.</li><li>mattis faucibus nisl vehicula nec, Mauris at scelerisque lorem.</li><li>Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et. Aenean vel metus leo.</li><li>Vivamus nec neque a libero sodales aliquam a et dolor.</li></ul><h2>03. Security</h2><p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur ex neque, elementum eu blandit in, ornare eu purus. Fusce eu rhoncus mi, quis ultrices lacus. Phasellus id pellentesque nulla. Cras erat nisi, mattis et efficitur et, iaculis a lacus. Fusce gravida augue quis leo facilisis.</p><h2>04. Privacy Policy</h2><p>Praesent non sem facilisis, hendrerit nisi vitae, volutpat quam. Aliquam metus mauris, semper eu eros vitae, blandit tristique metus. Vestibulum maximus nec justo sed maximus. Vivamus sit amet turpis sem. Integer vitae tortor ac ex scelerisque facilisis ac vitae urna. In hac habitasse platea dictumst. Maecenas imperdiet tortor arcu, nec tincidunt neque malesuada volutpat.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><p>Fusce rutrum mauris sit amet justo rutrum, ut sodales lorem ullamcorper. Aliquam vitae iaculis urna. Nulla vitae mi vel nisl viverra ullamcorper vel elementum est. Mauris vitae elit nec enim tincidunt aliquet. Donec ultrices nulla a enim pulvinar, quis pulvinar lacus consectetur. Donec dignissim, risus nec mollis efficitur, turpis erat blandit urna, eget elementum lacus lectus eget lorem.</p><p><br>&nbsp;</p>', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(4, 'terms_condition_page', 'bn', '<h2>01. Terms &amp; Condition</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue, mattis faucibus nisl vehicula nec. Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo. Vivamus nec neque a libero sodales aliquam a et dolor.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><h2>02. Limitations</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue.</li><li>mattis faucibus nisl vehicula nec, Mauris at scelerisque lorem.</li><li>Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et. Aenean vel metus leo.</li><li>Vivamus nec neque a libero sodales aliquam a et dolor.</li></ul><h2>03. Security</h2><p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur ex neque, elementum eu blandit in, ornare eu purus. Fusce eu rhoncus mi, quis ultrices lacus. Phasellus id pellentesque nulla. Cras erat nisi, mattis et efficitur et, iaculis a lacus. Fusce gravida augue quis leo facilisis.</p><h2>04. Privacy Policy</h2><p>Praesent non sem facilisis, hendrerit nisi vitae, volutpat quam. Aliquam metus mauris, semper eu eros vitae, blandit tristique metus. Vestibulum maximus nec justo sed maximus. Vivamus sit amet turpis sem. Integer vitae tortor ac ex scelerisque facilisis ac vitae urna. In hac habitasse platea dictumst. Maecenas imperdiet tortor arcu, nec tincidunt neque malesuada volutpat.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><p>Fusce rutrum mauris sit amet justo rutrum, ut sodales lorem ullamcorper. Aliquam vitae iaculis urna. Nulla vitae mi vel nisl viverra ullamcorper vel elementum est. Mauris vitae elit nec enim tincidunt aliquet. Donec ultrices nulla a enim pulvinar, quis pulvinar lacus consectetur. Donec dignissim, risus nec mollis efficitur, turpis erat blandit urna, eget elementum lacus lectus eget lorem.</p><p><br>&nbsp;</p>', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(5, 'privacy_page', 'bn', '<h2>01. Privacy Policy</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue, mattis faucibus nisl vehicula nec. Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo. Vivamus nec neque a libero sodales aliquam a et dolor.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><h2>02. Limitations</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue.</li><li>mattis faucibus nisl vehicula nec, Mauris at scelerisque lorem.</li><li>Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et. Aenean vel metus leo.</li><li>Vivamus nec neque a libero sodales aliquam a et dolor.</li></ul><h2>03. Security</h2><p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur ex neque, elementum eu blandit in, ornare eu purus. Fusce eu rhoncus mi, quis ultrices lacus. Phasellus id pellentesque nulla. Cras erat nisi, mattis et efficitur et, iaculis a lacus. Fusce gravida augue quis leo facilisis.</p><h2>04. Privacy Policy</h2><p>Praesent non sem facilisis, hendrerit nisi vitae, volutpat quam. Aliquam metus mauris, semper eu eros vitae, blandit tristique metus. Vestibulum maximus nec justo sed maximus. Vivamus sit amet turpis sem. Integer vitae tortor ac ex scelerisque facilisis ac vitae urna. In hac habitasse platea dictumst. Maecenas imperdiet tortor arcu, nec tincidunt neque malesuada volutpat.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><p>Fusce rutrum mauris sit amet justo rutrum, ut sodales lorem ullamcorper. Aliquam vitae iaculis urna. Nulla vitae mi vel nisl viverra ullamcorper vel elementum est. Mauris vitae elit nec enim tincidunt aliquet. Donec ultrices nulla a enim pulvinar, quis pulvinar lacus consectetur. Donec dignissim, risus nec mollis efficitur, turpis erat blandit urna, eget elementum lacus lectus eget lorem.</p><p><br>&nbsp;</p>', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(6, 'refund_page', 'bn', '<h2>01. Refund Policy</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue, mattis faucibus nisl vehicula nec. Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo. Vivamus nec neque a libero sodales aliquam a et dolor.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><h2>02. Limitations</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue.</li><li>mattis faucibus nisl vehicula nec, Mauris at scelerisque lorem.</li><li>Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et. Aenean vel metus leo.</li><li>Vivamus nec neque a libero sodales aliquam a et dolor.</li></ul><h2>03. Security</h2><p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur ex neque, elementum eu blandit in, ornare eu purus. Fusce eu rhoncus mi, quis ultrices lacus. Phasellus id pellentesque nulla. Cras erat nisi, mattis et efficitur et, iaculis a lacus. Fusce gravida augue quis leo facilisis.</p><h2>04. Privacy Policy</h2><p>Praesent non sem facilisis, hendrerit nisi vitae, volutpat quam. Aliquam metus mauris, semper eu eros vitae, blandit tristique metus. Vestibulum maximus nec justo sed maximus. Vivamus sit amet turpis sem. Integer vitae tortor ac ex scelerisque facilisis ac vitae urna. In hac habitasse platea dictumst. Maecenas imperdiet tortor arcu, nec tincidunt neque malesuada volutpat.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><p>Fusce rutrum mauris sit amet justo rutrum, ut sodales lorem ullamcorper. Aliquam vitae iaculis urna. Nulla vitae mi vel nisl viverra ullamcorper vel elementum est. Mauris vitae elit nec enim tincidunt aliquet. Donec ultrices nulla a enim pulvinar, quis pulvinar lacus consectetur. Donec dignissim, risus nec mollis efficitur, turpis erat blandit urna, eget elementum lacus lectus eget lorem.</p><p><br>&nbsp;</p>', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(7, 'terms_condition_page', 'ar', '<h2>01. Terms &amp; Condition</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue, mattis faucibus nisl vehicula nec. Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo. Vivamus nec neque a libero sodales aliquam a et dolor.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><h2>02. Limitations</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue.</li><li>mattis faucibus nisl vehicula nec, Mauris at scelerisque lorem.</li><li>Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et. Aenean vel metus leo.</li><li>Vivamus nec neque a libero sodales aliquam a et dolor.</li></ul><h2>03. Security</h2><p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur ex neque, elementum eu blandit in, ornare eu purus. Fusce eu rhoncus mi, quis ultrices lacus. Phasellus id pellentesque nulla. Cras erat nisi, mattis et efficitur et, iaculis a lacus. Fusce gravida augue quis leo facilisis.</p><h2>04. Privacy Policy</h2><p>Praesent non sem facilisis, hendrerit nisi vitae, volutpat quam. Aliquam metus mauris, semper eu eros vitae, blandit tristique metus. Vestibulum maximus nec justo sed maximus. Vivamus sit amet turpis sem. Integer vitae tortor ac ex scelerisque facilisis ac vitae urna. In hac habitasse platea dictumst. Maecenas imperdiet tortor arcu, nec tincidunt neque malesuada volutpat.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><p>Fusce rutrum mauris sit amet justo rutrum, ut sodales lorem ullamcorper. Aliquam vitae iaculis urna. Nulla vitae mi vel nisl viverra ullamcorper vel elementum est. Mauris vitae elit nec enim tincidunt aliquet. Donec ultrices nulla a enim pulvinar, quis pulvinar lacus consectetur. Donec dignissim, risus nec mollis efficitur, turpis erat blandit urna, eget elementum lacus lectus eget lorem.</p><p><br>&nbsp;</p>', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(8, 'privacy_page', 'ar', '<h2>01. Privacy Policy</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue, mattis faucibus nisl vehicula nec. Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo. Vivamus nec neque a libero sodales aliquam a et dolor.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><h2>02. Limitations</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue.</li><li>mattis faucibus nisl vehicula nec, Mauris at scelerisque lorem.</li><li>Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et. Aenean vel metus leo.</li><li>Vivamus nec neque a libero sodales aliquam a et dolor.</li></ul><h2>03. Security</h2><p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur ex neque, elementum eu blandit in, ornare eu purus. Fusce eu rhoncus mi, quis ultrices lacus. Phasellus id pellentesque nulla. Cras erat nisi, mattis et efficitur et, iaculis a lacus. Fusce gravida augue quis leo facilisis.</p><h2>04. Privacy Policy</h2><p>Praesent non sem facilisis, hendrerit nisi vitae, volutpat quam. Aliquam metus mauris, semper eu eros vitae, blandit tristique metus. Vestibulum maximus nec justo sed maximus. Vivamus sit amet turpis sem. Integer vitae tortor ac ex scelerisque facilisis ac vitae urna. In hac habitasse platea dictumst. Maecenas imperdiet tortor arcu, nec tincidunt neque malesuada volutpat.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><p>Fusce rutrum mauris sit amet justo rutrum, ut sodales lorem ullamcorper. Aliquam vitae iaculis urna. Nulla vitae mi vel nisl viverra ullamcorper vel elementum est. Mauris vitae elit nec enim tincidunt aliquet. Donec ultrices nulla a enim pulvinar, quis pulvinar lacus consectetur. Donec dignissim, risus nec mollis efficitur, turpis erat blandit urna, eget elementum lacus lectus eget lorem.</p><p><br>&nbsp;</p>', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(9, 'refund_page', 'ar', '<h2>01. Refund Policy</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue, mattis faucibus nisl vehicula nec. Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo. Vivamus nec neque a libero sodales aliquam a et dolor.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><h2>02. Limitations</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue.</li><li>mattis faucibus nisl vehicula nec, Mauris at scelerisque lorem.</li><li>Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et. Aenean vel metus leo.</li><li>Vivamus nec neque a libero sodales aliquam a et dolor.</li></ul><h2>03. Security</h2><p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur ex neque, elementum eu blandit in, ornare eu purus. Fusce eu rhoncus mi, quis ultrices lacus. Phasellus id pellentesque nulla. Cras erat nisi, mattis et efficitur et, iaculis a lacus. Fusce gravida augue quis leo facilisis.</p><h2>04. Privacy Policy</h2><p>Praesent non sem facilisis, hendrerit nisi vitae, volutpat quam. Aliquam metus mauris, semper eu eros vitae, blandit tristique metus. Vestibulum maximus nec justo sed maximus. Vivamus sit amet turpis sem. Integer vitae tortor ac ex scelerisque facilisis ac vitae urna. In hac habitasse platea dictumst. Maecenas imperdiet tortor arcu, nec tincidunt neque malesuada volutpat.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><p>Fusce rutrum mauris sit amet justo rutrum, ut sodales lorem ullamcorper. Aliquam vitae iaculis urna. Nulla vitae mi vel nisl viverra ullamcorper vel elementum est. Mauris vitae elit nec enim tincidunt aliquet. Donec ultrices nulla a enim pulvinar, quis pulvinar lacus consectetur. Donec dignissim, risus nec mollis efficitur, turpis erat blandit urna, eget elementum lacus lectus eget lorem.</p><p><br>&nbsp;</p>', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(10, 'terms_condition_page', 'de', '<h2>01. Terms &amp; Condition</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue, mattis faucibus nisl vehicula nec. Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo. Vivamus nec neque a libero sodales aliquam a et dolor.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><h2>02. Limitations</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue.</li><li>mattis faucibus nisl vehicula nec, Mauris at scelerisque lorem.</li><li>Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et. Aenean vel metus leo.</li><li>Vivamus nec neque a libero sodales aliquam a et dolor.</li></ul><h2>03. Security</h2><p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur ex neque, elementum eu blandit in, ornare eu purus. Fusce eu rhoncus mi, quis ultrices lacus. Phasellus id pellentesque nulla. Cras erat nisi, mattis et efficitur et, iaculis a lacus. Fusce gravida augue quis leo facilisis.</p><h2>04. Privacy Policy</h2><p>Praesent non sem facilisis, hendrerit nisi vitae, volutpat quam. Aliquam metus mauris, semper eu eros vitae, blandit tristique metus. Vestibulum maximus nec justo sed maximus. Vivamus sit amet turpis sem. Integer vitae tortor ac ex scelerisque facilisis ac vitae urna. In hac habitasse platea dictumst. Maecenas imperdiet tortor arcu, nec tincidunt neque malesuada volutpat.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><p>Fusce rutrum mauris sit amet justo rutrum, ut sodales lorem ullamcorper. Aliquam vitae iaculis urna. Nulla vitae mi vel nisl viverra ullamcorper vel elementum est. Mauris vitae elit nec enim tincidunt aliquet. Donec ultrices nulla a enim pulvinar, quis pulvinar lacus consectetur. Donec dignissim, risus nec mollis efficitur, turpis erat blandit urna, eget elementum lacus lectus eget lorem.</p><p><br>&nbsp;</p>', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(11, 'privacy_page', 'de', '<h2>01. Privacy Policy</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue, mattis faucibus nisl vehicula nec. Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo. Vivamus nec neque a libero sodales aliquam a et dolor.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><h2>02. Limitations</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue.</li><li>mattis faucibus nisl vehicula nec, Mauris at scelerisque lorem.</li><li>Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et. Aenean vel metus leo.</li><li>Vivamus nec neque a libero sodales aliquam a et dolor.</li></ul><h2>03. Security</h2><p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur ex neque, elementum eu blandit in, ornare eu purus. Fusce eu rhoncus mi, quis ultrices lacus. Phasellus id pellentesque nulla. Cras erat nisi, mattis et efficitur et, iaculis a lacus. Fusce gravida augue quis leo facilisis.</p><h2>04. Privacy Policy</h2><p>Praesent non sem facilisis, hendrerit nisi vitae, volutpat quam. Aliquam metus mauris, semper eu eros vitae, blandit tristique metus. Vestibulum maximus nec justo sed maximus. Vivamus sit amet turpis sem. Integer vitae tortor ac ex scelerisque facilisis ac vitae urna. In hac habitasse platea dictumst. Maecenas imperdiet tortor arcu, nec tincidunt neque malesuada volutpat.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><p>Fusce rutrum mauris sit amet justo rutrum, ut sodales lorem ullamcorper. Aliquam vitae iaculis urna. Nulla vitae mi vel nisl viverra ullamcorper vel elementum est. Mauris vitae elit nec enim tincidunt aliquet. Donec ultrices nulla a enim pulvinar, quis pulvinar lacus consectetur. Donec dignissim, risus nec mollis efficitur, turpis erat blandit urna, eget elementum lacus lectus eget lorem.</p><p><br>&nbsp;</p>', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(12, 'refund_page', 'de', '<h2>01. Refund Policy</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue, mattis faucibus nisl vehicula nec. Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo. Vivamus nec neque a libero sodales aliquam a et dolor.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><h2>02. Limitations</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue.</li><li>mattis faucibus nisl vehicula nec, Mauris at scelerisque lorem.</li><li>Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et. Aenean vel metus leo.</li><li>Vivamus nec neque a libero sodales aliquam a et dolor.</li></ul><h2>03. Security</h2><p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur ex neque, elementum eu blandit in, ornare eu purus. Fusce eu rhoncus mi, quis ultrices lacus. Phasellus id pellentesque nulla. Cras erat nisi, mattis et efficitur et, iaculis a lacus. Fusce gravida augue quis leo facilisis.</p><h2>04. Privacy Policy</h2><p>Praesent non sem facilisis, hendrerit nisi vitae, volutpat quam. Aliquam metus mauris, semper eu eros vitae, blandit tristique metus. Vestibulum maximus nec justo sed maximus. Vivamus sit amet turpis sem. Integer vitae tortor ac ex scelerisque facilisis ac vitae urna. In hac habitasse platea dictumst. Maecenas imperdiet tortor arcu, nec tincidunt neque malesuada volutpat.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><p>Fusce rutrum mauris sit amet justo rutrum, ut sodales lorem ullamcorper. Aliquam vitae iaculis urna. Nulla vitae mi vel nisl viverra ullamcorper vel elementum est. Mauris vitae elit nec enim tincidunt aliquet. Donec ultrices nulla a enim pulvinar, quis pulvinar lacus consectetur. Donec dignissim, risus nec mollis efficitur, turpis erat blandit urna, eget elementum lacus lectus eget lorem.</p><p><br>&nbsp;</p>', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(13, 'terms_condition_page', 'hi', '<h2>01. Terms &amp; Condition</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue, mattis faucibus nisl vehicula nec. Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo. Vivamus nec neque a libero sodales aliquam a et dolor.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><h2>02. Limitations</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue.</li><li>mattis faucibus nisl vehicula nec, Mauris at scelerisque lorem.</li><li>Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et. Aenean vel metus leo.</li><li>Vivamus nec neque a libero sodales aliquam a et dolor.</li></ul><h2>03. Security</h2><p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur ex neque, elementum eu blandit in, ornare eu purus. Fusce eu rhoncus mi, quis ultrices lacus. Phasellus id pellentesque nulla. Cras erat nisi, mattis et efficitur et, iaculis a lacus. Fusce gravida augue quis leo facilisis.</p><h2>04. Privacy Policy</h2><p>Praesent non sem facilisis, hendrerit nisi vitae, volutpat quam. Aliquam metus mauris, semper eu eros vitae, blandit tristique metus. Vestibulum maximus nec justo sed maximus. Vivamus sit amet turpis sem. Integer vitae tortor ac ex scelerisque facilisis ac vitae urna. In hac habitasse platea dictumst. Maecenas imperdiet tortor arcu, nec tincidunt neque malesuada volutpat.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><p>Fusce rutrum mauris sit amet justo rutrum, ut sodales lorem ullamcorper. Aliquam vitae iaculis urna. Nulla vitae mi vel nisl viverra ullamcorper vel elementum est. Mauris vitae elit nec enim tincidunt aliquet. Donec ultrices nulla a enim pulvinar, quis pulvinar lacus consectetur. Donec dignissim, risus nec mollis efficitur, turpis erat blandit urna, eget elementum lacus lectus eget lorem.</p><p><br>&nbsp;</p>', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(14, 'privacy_page', 'hi', '<h2>01. Privacy Policy</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue, mattis faucibus nisl vehicula nec. Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo. Vivamus nec neque a libero sodales aliquam a et dolor.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><h2>02. Limitations</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue.</li><li>mattis faucibus nisl vehicula nec, Mauris at scelerisque lorem.</li><li>Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et. Aenean vel metus leo.</li><li>Vivamus nec neque a libero sodales aliquam a et dolor.</li></ul><h2>03. Security</h2><p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur ex neque, elementum eu blandit in, ornare eu purus. Fusce eu rhoncus mi, quis ultrices lacus. Phasellus id pellentesque nulla. Cras erat nisi, mattis et efficitur et, iaculis a lacus. Fusce gravida augue quis leo facilisis.</p><h2>04. Privacy Policy</h2><p>Praesent non sem facilisis, hendrerit nisi vitae, volutpat quam. Aliquam metus mauris, semper eu eros vitae, blandit tristique metus. Vestibulum maximus nec justo sed maximus. Vivamus sit amet turpis sem. Integer vitae tortor ac ex scelerisque facilisis ac vitae urna. In hac habitasse platea dictumst. Maecenas imperdiet tortor arcu, nec tincidunt neque malesuada volutpat.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><p>Fusce rutrum mauris sit amet justo rutrum, ut sodales lorem ullamcorper. Aliquam vitae iaculis urna. Nulla vitae mi vel nisl viverra ullamcorper vel elementum est. Mauris vitae elit nec enim tincidunt aliquet. Donec ultrices nulla a enim pulvinar, quis pulvinar lacus consectetur. Donec dignissim, risus nec mollis efficitur, turpis erat blandit urna, eget elementum lacus lectus eget lorem.</p><p><br>&nbsp;</p>', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(15, 'refund_page', 'hi', '<h2>01. Refund Policy</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue, mattis faucibus nisl vehicula nec. Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo. Vivamus nec neque a libero sodales aliquam a et dolor.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><h2>02. Limitations</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue.</li><li>mattis faucibus nisl vehicula nec, Mauris at scelerisque lorem.</li><li>Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et. Aenean vel metus leo.</li><li>Vivamus nec neque a libero sodales aliquam a et dolor.</li></ul><h2>03. Security</h2><p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur ex neque, elementum eu blandit in, ornare eu purus. Fusce eu rhoncus mi, quis ultrices lacus. Phasellus id pellentesque nulla. Cras erat nisi, mattis et efficitur et, iaculis a lacus. Fusce gravida augue quis leo facilisis.</p><h2>04. Privacy Policy</h2><p>Praesent non sem facilisis, hendrerit nisi vitae, volutpat quam. Aliquam metus mauris, semper eu eros vitae, blandit tristique metus. Vestibulum maximus nec justo sed maximus. Vivamus sit amet turpis sem. Integer vitae tortor ac ex scelerisque facilisis ac vitae urna. In hac habitasse platea dictumst. Maecenas imperdiet tortor arcu, nec tincidunt neque malesuada volutpat.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><p>Fusce rutrum mauris sit amet justo rutrum, ut sodales lorem ullamcorper. Aliquam vitae iaculis urna. Nulla vitae mi vel nisl viverra ullamcorper vel elementum est. Mauris vitae elit nec enim tincidunt aliquet. Donec ultrices nulla a enim pulvinar, quis pulvinar lacus consectetur. Donec dignissim, risus nec mollis efficitur, turpis erat blandit urna, eget elementum lacus lectus eget lorem.</p><p><br>&nbsp;</p>', '2023-10-02 23:52:30', '2023-10-02 23:52:30');
INSERT INTO `cms_contents` (`id`, `page_slug`, `translation_code`, `text`, `created_at`, `updated_at`) VALUES
(16, 'terms_condition_page', 'es', '<h2>01. Terms &amp; Condition</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue, mattis faucibus nisl vehicula nec. Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo. Vivamus nec neque a libero sodales aliquam a et dolor.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><h2>02. Limitations</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue.</li><li>mattis faucibus nisl vehicula nec, Mauris at scelerisque lorem.</li><li>Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et. Aenean vel metus leo.</li><li>Vivamus nec neque a libero sodales aliquam a et dolor.</li></ul><h2>03. Security</h2><p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur ex neque, elementum eu blandit in, ornare eu purus. Fusce eu rhoncus mi, quis ultrices lacus. Phasellus id pellentesque nulla. Cras erat nisi, mattis et efficitur et, iaculis a lacus. Fusce gravida augue quis leo facilisis.</p><h2>04. Privacy Policy</h2><p>Praesent non sem facilisis, hendrerit nisi vitae, volutpat quam. Aliquam metus mauris, semper eu eros vitae, blandit tristique metus. Vestibulum maximus nec justo sed maximus. Vivamus sit amet turpis sem. Integer vitae tortor ac ex scelerisque facilisis ac vitae urna. In hac habitasse platea dictumst. Maecenas imperdiet tortor arcu, nec tincidunt neque malesuada volutpat.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><p>Fusce rutrum mauris sit amet justo rutrum, ut sodales lorem ullamcorper. Aliquam vitae iaculis urna. Nulla vitae mi vel nisl viverra ullamcorper vel elementum est. Mauris vitae elit nec enim tincidunt aliquet. Donec ultrices nulla a enim pulvinar, quis pulvinar lacus consectetur. Donec dignissim, risus nec mollis efficitur, turpis erat blandit urna, eget elementum lacus lectus eget lorem.</p><p><br>&nbsp;</p>', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(17, 'privacy_page', 'es', '<h2>01. Privacy Policy</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue, mattis faucibus nisl vehicula nec. Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo. Vivamus nec neque a libero sodales aliquam a et dolor.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><h2>02. Limitations</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue.</li><li>mattis faucibus nisl vehicula nec, Mauris at scelerisque lorem.</li><li>Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et. Aenean vel metus leo.</li><li>Vivamus nec neque a libero sodales aliquam a et dolor.</li></ul><h2>03. Security</h2><p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur ex neque, elementum eu blandit in, ornare eu purus. Fusce eu rhoncus mi, quis ultrices lacus. Phasellus id pellentesque nulla. Cras erat nisi, mattis et efficitur et, iaculis a lacus. Fusce gravida augue quis leo facilisis.</p><h2>04. Privacy Policy</h2><p>Praesent non sem facilisis, hendrerit nisi vitae, volutpat quam. Aliquam metus mauris, semper eu eros vitae, blandit tristique metus. Vestibulum maximus nec justo sed maximus. Vivamus sit amet turpis sem. Integer vitae tortor ac ex scelerisque facilisis ac vitae urna. In hac habitasse platea dictumst. Maecenas imperdiet tortor arcu, nec tincidunt neque malesuada volutpat.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><p>Fusce rutrum mauris sit amet justo rutrum, ut sodales lorem ullamcorper. Aliquam vitae iaculis urna. Nulla vitae mi vel nisl viverra ullamcorper vel elementum est. Mauris vitae elit nec enim tincidunt aliquet. Donec ultrices nulla a enim pulvinar, quis pulvinar lacus consectetur. Donec dignissim, risus nec mollis efficitur, turpis erat blandit urna, eget elementum lacus lectus eget lorem.</p><p><br>&nbsp;</p>', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(18, 'refund_page', 'es', '<h2>01. Refund Policy</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue, mattis faucibus nisl vehicula nec. Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo. Vivamus nec neque a libero sodales aliquam a et dolor.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><h2>02. Limitations</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue.</li><li>mattis faucibus nisl vehicula nec, Mauris at scelerisque lorem.</li><li>Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et. Aenean vel metus leo.</li><li>Vivamus nec neque a libero sodales aliquam a et dolor.</li></ul><h2>03. Security</h2><p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur ex neque, elementum eu blandit in, ornare eu purus. Fusce eu rhoncus mi, quis ultrices lacus. Phasellus id pellentesque nulla. Cras erat nisi, mattis et efficitur et, iaculis a lacus. Fusce gravida augue quis leo facilisis.</p><h2>04. Privacy Policy</h2><p>Praesent non sem facilisis, hendrerit nisi vitae, volutpat quam. Aliquam metus mauris, semper eu eros vitae, blandit tristique metus. Vestibulum maximus nec justo sed maximus. Vivamus sit amet turpis sem. Integer vitae tortor ac ex scelerisque facilisis ac vitae urna. In hac habitasse platea dictumst. Maecenas imperdiet tortor arcu, nec tincidunt neque malesuada volutpat.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><p>Fusce rutrum mauris sit amet justo rutrum, ut sodales lorem ullamcorper. Aliquam vitae iaculis urna. Nulla vitae mi vel nisl viverra ullamcorper vel elementum est. Mauris vitae elit nec enim tincidunt aliquet. Donec ultrices nulla a enim pulvinar, quis pulvinar lacus consectetur. Donec dignissim, risus nec mollis efficitur, turpis erat blandit urna, eget elementum lacus lectus eget lorem.</p><p><br>&nbsp;</p>', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(19, 'terms_condition_page', 'fr', '<h2>01. Terms &amp; Condition</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue, mattis faucibus nisl vehicula nec. Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo. Vivamus nec neque a libero sodales aliquam a et dolor.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><h2>02. Limitations</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue.</li><li>mattis faucibus nisl vehicula nec, Mauris at scelerisque lorem.</li><li>Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et. Aenean vel metus leo.</li><li>Vivamus nec neque a libero sodales aliquam a et dolor.</li></ul><h2>03. Security</h2><p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur ex neque, elementum eu blandit in, ornare eu purus. Fusce eu rhoncus mi, quis ultrices lacus. Phasellus id pellentesque nulla. Cras erat nisi, mattis et efficitur et, iaculis a lacus. Fusce gravida augue quis leo facilisis.</p><h2>04. Privacy Policy</h2><p>Praesent non sem facilisis, hendrerit nisi vitae, volutpat quam. Aliquam metus mauris, semper eu eros vitae, blandit tristique metus. Vestibulum maximus nec justo sed maximus. Vivamus sit amet turpis sem. Integer vitae tortor ac ex scelerisque facilisis ac vitae urna. In hac habitasse platea dictumst. Maecenas imperdiet tortor arcu, nec tincidunt neque malesuada volutpat.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><p>Fusce rutrum mauris sit amet justo rutrum, ut sodales lorem ullamcorper. Aliquam vitae iaculis urna. Nulla vitae mi vel nisl viverra ullamcorper vel elementum est. Mauris vitae elit nec enim tincidunt aliquet. Donec ultrices nulla a enim pulvinar, quis pulvinar lacus consectetur. Donec dignissim, risus nec mollis efficitur, turpis erat blandit urna, eget elementum lacus lectus eget lorem.</p><p><br>&nbsp;</p>', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(20, 'privacy_page', 'fr', '<h2>01. Privacy Policy</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue, mattis faucibus nisl vehicula nec. Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo. Vivamus nec neque a libero sodales aliquam a et dolor.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><h2>02. Limitations</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue.</li><li>mattis faucibus nisl vehicula nec, Mauris at scelerisque lorem.</li><li>Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et. Aenean vel metus leo.</li><li>Vivamus nec neque a libero sodales aliquam a et dolor.</li></ul><h2>03. Security</h2><p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur ex neque, elementum eu blandit in, ornare eu purus. Fusce eu rhoncus mi, quis ultrices lacus. Phasellus id pellentesque nulla. Cras erat nisi, mattis et efficitur et, iaculis a lacus. Fusce gravida augue quis leo facilisis.</p><h2>04. Privacy Policy</h2><p>Praesent non sem facilisis, hendrerit nisi vitae, volutpat quam. Aliquam metus mauris, semper eu eros vitae, blandit tristique metus. Vestibulum maximus nec justo sed maximus. Vivamus sit amet turpis sem. Integer vitae tortor ac ex scelerisque facilisis ac vitae urna. In hac habitasse platea dictumst. Maecenas imperdiet tortor arcu, nec tincidunt neque malesuada volutpat.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><p>Fusce rutrum mauris sit amet justo rutrum, ut sodales lorem ullamcorper. Aliquam vitae iaculis urna. Nulla vitae mi vel nisl viverra ullamcorper vel elementum est. Mauris vitae elit nec enim tincidunt aliquet. Donec ultrices nulla a enim pulvinar, quis pulvinar lacus consectetur. Donec dignissim, risus nec mollis efficitur, turpis erat blandit urna, eget elementum lacus lectus eget lorem.</p><p><br>&nbsp;</p>', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(21, 'refund_page', 'fr', '<h2>01. Refund Policy</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue, mattis faucibus nisl vehicula nec. Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo. Vivamus nec neque a libero sodales aliquam a et dolor.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><h2>02. Limitations</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue.</li><li>mattis faucibus nisl vehicula nec, Mauris at scelerisque lorem.</li><li>Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et. Aenean vel metus leo.</li><li>Vivamus nec neque a libero sodales aliquam a et dolor.</li></ul><h2>03. Security</h2><p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur ex neque, elementum eu blandit in, ornare eu purus. Fusce eu rhoncus mi, quis ultrices lacus. Phasellus id pellentesque nulla. Cras erat nisi, mattis et efficitur et, iaculis a lacus. Fusce gravida augue quis leo facilisis.</p><h2>04. Privacy Policy</h2><p>Praesent non sem facilisis, hendrerit nisi vitae, volutpat quam. Aliquam metus mauris, semper eu eros vitae, blandit tristique metus. Vestibulum maximus nec justo sed maximus. Vivamus sit amet turpis sem. Integer vitae tortor ac ex scelerisque facilisis ac vitae urna. In hac habitasse platea dictumst. Maecenas imperdiet tortor arcu, nec tincidunt neque malesuada volutpat.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><p>Fusce rutrum mauris sit amet justo rutrum, ut sodales lorem ullamcorper. Aliquam vitae iaculis urna. Nulla vitae mi vel nisl viverra ullamcorper vel elementum est. Mauris vitae elit nec enim tincidunt aliquet. Donec ultrices nulla a enim pulvinar, quis pulvinar lacus consectetur. Donec dignissim, risus nec mollis efficitur, turpis erat blandit urna, eget elementum lacus lectus eget lorem.</p><p><br>&nbsp;</p>', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(22, 'terms_condition_page', 'id', '<h2>01. Terms &amp; Condition</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue, mattis faucibus nisl vehicula nec. Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo. Vivamus nec neque a libero sodales aliquam a et dolor.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><h2>02. Limitations</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue.</li><li>mattis faucibus nisl vehicula nec, Mauris at scelerisque lorem.</li><li>Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et. Aenean vel metus leo.</li><li>Vivamus nec neque a libero sodales aliquam a et dolor.</li></ul><h2>03. Security</h2><p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur ex neque, elementum eu blandit in, ornare eu purus. Fusce eu rhoncus mi, quis ultrices lacus. Phasellus id pellentesque nulla. Cras erat nisi, mattis et efficitur et, iaculis a lacus. Fusce gravida augue quis leo facilisis.</p><h2>04. Privacy Policy</h2><p>Praesent non sem facilisis, hendrerit nisi vitae, volutpat quam. Aliquam metus mauris, semper eu eros vitae, blandit tristique metus. Vestibulum maximus nec justo sed maximus. Vivamus sit amet turpis sem. Integer vitae tortor ac ex scelerisque facilisis ac vitae urna. In hac habitasse platea dictumst. Maecenas imperdiet tortor arcu, nec tincidunt neque malesuada volutpat.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><p>Fusce rutrum mauris sit amet justo rutrum, ut sodales lorem ullamcorper. Aliquam vitae iaculis urna. Nulla vitae mi vel nisl viverra ullamcorper vel elementum est. Mauris vitae elit nec enim tincidunt aliquet. Donec ultrices nulla a enim pulvinar, quis pulvinar lacus consectetur. Donec dignissim, risus nec mollis efficitur, turpis erat blandit urna, eget elementum lacus lectus eget lorem.</p><p><br>&nbsp;</p>', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(23, 'privacy_page', 'id', '<h2>01. Privacy Policy</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue, mattis faucibus nisl vehicula nec. Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo. Vivamus nec neque a libero sodales aliquam a et dolor.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><h2>02. Limitations</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue.</li><li>mattis faucibus nisl vehicula nec, Mauris at scelerisque lorem.</li><li>Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et. Aenean vel metus leo.</li><li>Vivamus nec neque a libero sodales aliquam a et dolor.</li></ul><h2>03. Security</h2><p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur ex neque, elementum eu blandit in, ornare eu purus. Fusce eu rhoncus mi, quis ultrices lacus. Phasellus id pellentesque nulla. Cras erat nisi, mattis et efficitur et, iaculis a lacus. Fusce gravida augue quis leo facilisis.</p><h2>04. Privacy Policy</h2><p>Praesent non sem facilisis, hendrerit nisi vitae, volutpat quam. Aliquam metus mauris, semper eu eros vitae, blandit tristique metus. Vestibulum maximus nec justo sed maximus. Vivamus sit amet turpis sem. Integer vitae tortor ac ex scelerisque facilisis ac vitae urna. In hac habitasse platea dictumst. Maecenas imperdiet tortor arcu, nec tincidunt neque malesuada volutpat.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><p>Fusce rutrum mauris sit amet justo rutrum, ut sodales lorem ullamcorper. Aliquam vitae iaculis urna. Nulla vitae mi vel nisl viverra ullamcorper vel elementum est. Mauris vitae elit nec enim tincidunt aliquet. Donec ultrices nulla a enim pulvinar, quis pulvinar lacus consectetur. Donec dignissim, risus nec mollis efficitur, turpis erat blandit urna, eget elementum lacus lectus eget lorem.</p><p><br>&nbsp;</p>', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(24, 'refund_page', 'id', '<h2>01. Refund Policy</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue, mattis faucibus nisl vehicula nec. Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo. Vivamus nec neque a libero sodales aliquam a et dolor.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><h2>02. Limitations</h2><p>Praesent placerat dictum elementum. Nam pulvinar urna vel lectus maximus, eget faucibus turpis hendrerit. Sed iaculis molestie arcu, et accumsan nisi. Quisque molestie velit vitae ligula luctus bibendum. Duis sit amet eros mollis, viverra ipsum sed, convallis sapien. Donec justo erat, pulvinar vitae dui ut, finibus euismod enim. Donec velit tortor, mollis eu tortor euismod, gravida lacinia arcu.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Curabitur luctus sapien augue.</li><li>mattis faucibus nisl vehicula nec, Mauris at scelerisque lorem.</li><li>Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et. Aenean vel metus leo.</li><li>Vivamus nec neque a libero sodales aliquam a et dolor.</li></ul><h2>03. Security</h2><p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur ex neque, elementum eu blandit in, ornare eu purus. Fusce eu rhoncus mi, quis ultrices lacus. Phasellus id pellentesque nulla. Cras erat nisi, mattis et efficitur et, iaculis a lacus. Fusce gravida augue quis leo facilisis.</p><h2>04. Privacy Policy</h2><p>Praesent non sem facilisis, hendrerit nisi vitae, volutpat quam. Aliquam metus mauris, semper eu eros vitae, blandit tristique metus. Vestibulum maximus nec justo sed maximus. Vivamus sit amet turpis sem. Integer vitae tortor ac ex scelerisque facilisis ac vitae urna. In hac habitasse platea dictumst. Maecenas imperdiet tortor arcu, nec tincidunt neque malesuada volutpat.</p><ul><li>In ac turpis mi. Donec quis semper neque. Nulla cursus gravida interdum.</li><li>Mauris at scelerisque lorem. Nullam tempus felis ipsum, sagittis malesuada nulla vulputate et.</li><li>Aenean vel metus leo.</li><li>Vestibulum rhoncus sagittis dolor vel finibus.</li><li>Integer feugiat lacus ut efficitur mattis. Sed quis molestie velit.</li></ul><p>Fusce rutrum mauris sit amet justo rutrum, ut sodales lorem ullamcorper. Aliquam vitae iaculis urna. Nulla vitae mi vel nisl viverra ullamcorper vel elementum est. Mauris vitae elit nec enim tincidunt aliquet. Donec ultrices nulla a enim pulvinar, quis pulvinar lacus consectetur. Donec dignissim, risus nec mollis efficitur, turpis erat blandit urna, eget elementum lacus lectus eget lorem.</p><p><br>&nbsp;</p>', '2023-10-02 23:52:30', '2023-10-02 23:52:30');

-- --------------------------------------------------------

--
-- Table structure for table `companies`
--

CREATE TABLE `companies` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `industry_type_id` bigint(20) UNSIGNED NOT NULL,
  `organization_type_id` bigint(20) UNSIGNED NOT NULL,
  `team_size_id` bigint(20) UNSIGNED DEFAULT NULL,
  `logo` varchar(255) DEFAULT NULL,
  `banner` varchar(255) DEFAULT NULL,
  `establishment_date` date DEFAULT NULL,
  `website` varchar(255) DEFAULT NULL,
  `visibility` tinyint(1) NOT NULL DEFAULT 1,
  `profile_completion` tinyint(1) NOT NULL DEFAULT 0,
  `bio` text DEFAULT NULL,
  `vision` text DEFAULT NULL,
  `total_views` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `exact_location` varchar(255) DEFAULT NULL,
  `neighborhood` varchar(255) DEFAULT NULL,
  `locality` varchar(255) DEFAULT NULL,
  `place` varchar(255) DEFAULT NULL,
  `district` varchar(255) DEFAULT NULL,
  `postcode` varchar(255) DEFAULT NULL,
  `region` varchar(255) DEFAULT NULL,
  `country` varchar(255) DEFAULT NULL,
  `long` double DEFAULT NULL,
  `lat` double DEFAULT NULL,
  `is_profile_verified` tinyint(1) NOT NULL DEFAULT 0,
  `document_verified_at` datetime DEFAULT NULL,
  `question_feature_enable` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `company_applied_job_rejected`
--

CREATE TABLE `company_applied_job_rejected` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `applied_job_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `company_applied_job_shortlist`
--

CREATE TABLE `company_applied_job_shortlist` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `applied_job_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `company_bookmark_categories`
--

CREATE TABLE `company_bookmark_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `company_questions`
--

CREATE TABLE `company_questions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `reuse` tinyint(1) NOT NULL DEFAULT 1,
  `title` varchar(255) NOT NULL,
  `required` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `company_question_job`
--

CREATE TABLE `company_question_job` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `job_id` bigint(20) UNSIGNED NOT NULL,
  `company_question_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `contacts`
--

CREATE TABLE `contacts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `message` longtext NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `contact_infos`
--

CREATE TABLE `contact_infos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `secondary_phone` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `secondary_email` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cookies`
--

CREATE TABLE `cookies` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `allow_cookies` tinyint(1) NOT NULL DEFAULT 1,
  `cookie_name` varchar(255) NOT NULL DEFAULT 'gdpr_cookie',
  `cookie_expiration` tinyint(4) NOT NULL DEFAULT 30,
  `force_consent` tinyint(1) NOT NULL DEFAULT 0,
  `darkmode` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cookies`
--

INSERT INTO `cookies` (`id`, `allow_cookies`, `cookie_name`, `cookie_expiration`, `force_consent`, `darkmode`, `created_at`, `updated_at`) VALUES
(1, 1, 'gdpr_cookie', 30, 0, 0, '2023-10-02 23:52:29', '2023-10-02 23:52:29');

-- --------------------------------------------------------

--
-- Table structure for table `countries`
--

CREATE TABLE `countries` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `icon` varchar(255) DEFAULT NULL,
  `sortname` varchar(255) DEFAULT NULL,
  `latitude` double DEFAULT NULL,
  `longitude` double DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `countries`
--

INSERT INTO `countries` (`id`, `name`, `image`, `slug`, `icon`, `sortname`, `latitude`, `longitude`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Aruba', 'backend/image/flags/flag-of-Aruba.jpg', 'aruba', 'flag-icon-aw', 'AW', 12.5, -69.96666666, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(2, 'Afghanistan', 'backend/image/flags/flag-of-Afghanistan.jpg', 'afghanistan', 'flag-icon-af', 'AF', 33, 65, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(3, 'Angola', 'backend/image/flags/flag-of-Angola.jpg', 'angola', 'flag-icon-ao', 'AO', -12.5, 18.5, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(4, 'Anguilla', 'backend/image/flags/flag-of-Anguilla.jpg', 'anguilla', 'flag-icon-ai', 'AI', 18.25, -63.16666666, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(5, 'Åland Islands', 'backend/image/flags/flag-of-Åland-Islands.jpg', 'aland-islands', 'flag-icon-ax', 'AX', 60.116667, 19.9, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(6, 'Albania', 'backend/image/flags/flag-of-Albania.jpg', 'albania', 'flag-icon-al', 'AL', 41, 20, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(7, 'Andorra', 'backend/image/flags/flag-of-Andorra.jpg', 'andorra', 'flag-icon-ad', 'AD', 42.5, 1.5, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(8, 'United Arab Emirates', 'backend/image/flags/flag-of-United-Arab-Emirates.jpg', 'united-arab-emirates', 'flag-icon-ae', 'AE', 24, 54, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(9, 'Argentina', 'backend/image/flags/flag-of-Argentina.jpg', 'argentina', 'flag-icon-ar', 'AR', -34, -64, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(10, 'Armenia', 'backend/image/flags/flag-of-Armenia.jpg', 'armenia', 'flag-icon-am', 'AM', 40, 45, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(11, 'American Samoa', 'backend/image/flags/flag-of-American-Samoa.jpg', 'american-samoa', 'flag-icon-as', 'AS', -14.33333333, -170, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(12, 'Antarctica', 'backend/image/flags/flag-of-Antarctica.jpg', 'antarctica', 'flag-icon-aq', 'AQ', -90, 0, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(13, 'French Southern and Antarctic Lands', 'backend/image/flags/flag-of-French-Southern-and-Antarctic-Lands.jpg', 'french-southern-and-antarctic-lands', 'flag-icon-tf', 'TF', -49.25, 69.167, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(14, 'Antigua and Barbuda', 'backend/image/flags/flag-of-Antigua-and-Barbuda.jpg', 'antigua-and-barbuda', 'flag-icon-ag', 'AG', 17.05, -61.8, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(15, 'Australia', 'backend/image/flags/flag-of-Australia.jpg', 'australia', 'flag-icon-au', 'AU', -27, 133, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(16, 'Austria', 'backend/image/flags/flag-of-Austria.jpg', 'austria', 'flag-icon-at', 'AT', 47.33333333, 13.33333333, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(17, 'Azerbaijan', 'backend/image/flags/flag-of-Azerbaijan.jpg', 'azerbaijan', 'flag-icon-az', 'AZ', 40.5, 47.5, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(18, 'Burundi', 'backend/image/flags/flag-of-Burundi.jpg', 'burundi', 'flag-icon-bi', 'BI', -3.5, 30, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(19, 'Belgium', 'backend/image/flags/flag-of-Belgium.jpg', 'belgium', 'flag-icon-be', 'BE', 50.83333333, 4, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(20, 'Benin', 'backend/image/flags/flag-of-Benin.jpg', 'benin', 'flag-icon-bj', 'BJ', 9.5, 2.25, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(21, 'Burkina Faso', 'backend/image/flags/flag-of-Burkina-Faso.jpg', 'burkina-faso', 'flag-icon-bf', 'BF', 13, -2, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(22, 'Bangladesh', 'backend/image/flags/flag-of-Bangladesh.jpg', 'bangladesh', 'flag-icon-bd', 'BD', 24, 90, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(23, 'Bulgaria', 'backend/image/flags/flag-of-Bulgaria.jpg', 'bulgaria', 'flag-icon-bg', 'BG', 43, 25, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(24, 'Bahrain', 'backend/image/flags/flag-of-Bahrain.jpg', 'bahrain', 'flag-icon-bh', 'BH', 26, 50.55, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(25, 'Bahamas', 'backend/image/flags/flag-of-Bahamas.jpg', 'bahamas', 'flag-icon-bs', 'BS', 24.25, -76, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(26, 'Bosnia and Herzegovina', 'backend/image/flags/flag-of-Bosnia-and-Herzegovina.jpg', 'bosnia-and-herzegovina', 'flag-icon-ba', 'BA', 44, 18, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(27, 'Saint Barthélemy', 'backend/image/flags/flag-of-Saint-Barthélemy.jpg', 'saint-barthelemy', 'flag-icon-bl', 'BL', 18.5, -63.41666666, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(28, 'Belarus', 'backend/image/flags/flag-of-Belarus.jpg', 'belarus', 'flag-icon-by', 'BY', 53, 28, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(29, 'Belize', 'backend/image/flags/flag-of-Belize.jpg', 'belize', 'flag-icon-bz', 'BZ', 17.25, -88.75, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(30, 'Bermuda', 'backend/image/flags/flag-of-Bermuda.jpg', 'bermuda', 'flag-icon-bm', 'BM', 32.33333333, -64.75, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(31, 'Bolivia', 'backend/image/flags/flag-of-Bolivia.jpg', 'bolivia', 'flag-icon-bo', 'BO', -17, -65, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(32, 'Brazil', 'backend/image/flags/flag-of-Brazil.jpg', 'brazil', 'flag-icon-br', 'BR', -10, -55, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(33, 'Barbados', 'backend/image/flags/flag-of-Barbados.jpg', 'barbados', 'flag-icon-bb', 'BB', 13.16666666, -59.53333333, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(34, 'Brunei', 'backend/image/flags/flag-of-Brunei.jpg', 'brunei', 'flag-icon-bn', 'BN', 4.5, 114.66666666, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(35, 'Bhutan', 'backend/image/flags/flag-of-Bhutan.jpg', 'bhutan', 'flag-icon-bt', 'BT', 27.5, 90.5, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(36, 'Bouvet Island', 'backend/image/flags/flag-of-Bouvet-Island.jpg', 'bouvet-island', 'flag-icon-bv', 'BV', -54.43333333, 3.4, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(37, 'Botswana', 'backend/image/flags/flag-of-Botswana.jpg', 'botswana', 'flag-icon-bw', 'BW', -22, 24, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(38, 'Central African Republic', 'backend/image/flags/flag-of-Central-African-Republic.jpg', 'central-african-republic', 'flag-icon-cf', 'CF', 7, 21, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(39, 'Canada', 'backend/image/flags/flag-of-Canada.jpg', 'canada', 'flag-icon-ca', 'CA', 60, -95, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(40, 'Cocos (Keeling) Islands', 'backend/image/flags/flag-of-Cocos-(Keeling)-Islands.jpg', 'cocos-keeling-islands', 'flag-icon-cc', 'CC', -12.5, 96.83333333, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(41, 'Switzerland', 'backend/image/flags/flag-of-Switzerland.jpg', 'switzerland', 'flag-icon-ch', 'CH', 47, 8, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(42, 'Chile', 'backend/image/flags/flag-of-Chile.jpg', 'chile', 'flag-icon-cl', 'CL', -30, -71, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(43, 'China', 'backend/image/flags/flag-of-China.jpg', 'china', 'flag-icon-cn', 'CN', 35, 105, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(44, 'Ivory Coast', 'backend/image/flags/flag-of-Ivory-Coast.jpg', 'ivory-coast', 'flag-icon-ci', 'CI', 8, -5, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(45, 'Cameroon', 'backend/image/flags/flag-of-Cameroon.jpg', 'cameroon', 'flag-icon-cm', 'CM', 6, 12, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(46, 'DR Congo', 'backend/image/flags/flag-of-DR-Congo.jpg', 'dr-congo', 'flag-icon-cd', 'CD', 0, 25, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(47, 'Republic of the Congo', 'backend/image/flags/flag-of-Republic-of-the-Congo.jpg', 'republic-of-the-congo', 'flag-icon-cg', 'CG', -1, 15, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(48, 'Cook Islands', 'backend/image/flags/flag-of-Cook-Islands.jpg', 'cook-islands', 'flag-icon-ck', 'CK', -21.23333333, -159.76666666, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(49, 'Colombia', 'backend/image/flags/flag-of-Colombia.jpg', 'colombia', 'flag-icon-co', 'CO', 4, -72, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(50, 'Comoros', 'backend/image/flags/flag-of-Comoros.jpg', 'comoros', 'flag-icon-km', 'KM', -12.16666666, 44.25, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(51, 'Cape Verde', 'backend/image/flags/flag-of-Cape-Verde.jpg', 'cape-verde', 'flag-icon-cv', 'CV', 16, -24, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(52, 'Costa Rica', 'backend/image/flags/flag-of-Costa-Rica.jpg', 'costa-rica', 'flag-icon-cr', 'CR', 10, -84, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(53, 'Cuba', 'backend/image/flags/flag-of-Cuba.jpg', 'cuba', 'flag-icon-cu', 'CU', 21.5, -80, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(54, 'Curaçao', 'backend/image/flags/flag-of-Curaçao.jpg', 'curacao', 'flag-icon-cw', 'CW', 12.116667, -68.933333, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(55, 'Christmas Island', 'backend/image/flags/flag-of-Christmas-Island.jpg', 'christmas-island', 'flag-icon-cx', 'CX', -10.5, 105.66666666, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(56, 'Cayman Islands', 'backend/image/flags/flag-of-Cayman-Islands.jpg', 'cayman-islands', 'flag-icon-ky', 'KY', 19.5, -80.5, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(57, 'Cyprus', 'backend/image/flags/flag-of-Cyprus.jpg', 'cyprus', 'flag-icon-cy', 'CY', 35, 33, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(58, 'Czech Republic', 'backend/image/flags/flag-of-Czech-Republic.jpg', 'czech-republic', 'flag-icon-cz', 'CZ', 49.75, 15.5, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(59, 'Germany', 'backend/image/flags/flag-of-Germany.jpg', 'germany', 'flag-icon-de', 'DE', 51, 9, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(60, 'Djibouti', 'backend/image/flags/flag-of-Djibouti.jpg', 'djibouti', 'flag-icon-dj', 'DJ', 11.5, 43, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(61, 'Dominica', 'backend/image/flags/flag-of-Dominica.jpg', 'dominica', 'flag-icon-dm', 'DM', 15.41666666, -61.33333333, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(62, 'Denmark', 'backend/image/flags/flag-of-Denmark.jpg', 'denmark', 'flag-icon-dk', 'DK', 56, 10, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(63, 'Dominican Republic', 'backend/image/flags/flag-of-Dominican-Republic.jpg', 'dominican-republic', 'flag-icon-do', 'DO', 19, -70.66666666, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(64, 'Algeria', 'backend/image/flags/flag-of-Algeria.jpg', 'algeria', 'flag-icon-dz', 'DZ', 28, 3, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(65, 'Ecuador', 'backend/image/flags/flag-of-Ecuador.jpg', 'ecuador', 'flag-icon-ec', 'EC', -2, -77.5, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(66, 'Egypt', 'backend/image/flags/flag-of-Egypt.jpg', 'egypt', 'flag-icon-eg', 'EG', 27, 30, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(67, 'Eritrea', 'backend/image/flags/flag-of-Eritrea.jpg', 'eritrea', 'flag-icon-er', 'ER', 15, 39, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(68, 'Western Sahara', 'backend/image/flags/flag-of-Western-Sahara.jpg', 'western-sahara', 'flag-icon-eh', 'EH', 24.5, -13, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(69, 'Spain', 'backend/image/flags/flag-of-Spain.jpg', 'spain', 'flag-icon-es', 'ES', 40, -4, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(70, 'Estonia', 'backend/image/flags/flag-of-Estonia.jpg', 'estonia', 'flag-icon-ee', 'EE', 59, 26, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(71, 'Ethiopia', 'backend/image/flags/flag-of-Ethiopia.jpg', 'ethiopia', 'flag-icon-et', 'ET', 8, 38, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(72, 'Finland', 'backend/image/flags/flag-of-Finland.jpg', 'finland', 'flag-icon-fi', 'FI', 64, 26, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(73, 'Fiji', 'backend/image/flags/flag-of-Fiji.jpg', 'fiji', 'flag-icon-fj', 'FJ', -18, 175, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(74, 'Falkland Islands', 'backend/image/flags/flag-of-Falkland-Islands.jpg', 'falkland-islands', 'flag-icon-fk', 'FK', -51.75, -59, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(75, 'France', 'backend/image/flags/flag-of-France.jpg', 'france', 'flag-icon-fr', 'FR', 46, 2, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(76, 'Faroe Islands', 'backend/image/flags/flag-of-Faroe-Islands.jpg', 'faroe-islands', 'flag-icon-fo', 'FO', 62, -7, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(77, 'Micronesia', 'backend/image/flags/flag-of-Micronesia.jpg', 'micronesia', 'flag-icon-fm', 'FM', 6.91666666, 158.25, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(78, 'Gabon', 'backend/image/flags/flag-of-Gabon.jpg', 'gabon', 'flag-icon-ga', 'GA', -1, 11.75, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(79, 'United Kingdom', 'backend/image/flags/flag-of-United-Kingdom.jpg', 'united-kingdom', 'flag-icon-gb', 'GB', 54, -2, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(80, 'Georgia', 'backend/image/flags/flag-of-Georgia.jpg', 'georgia', 'flag-icon-ge', 'GE', 42, 43.5, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(81, 'Guernsey', 'backend/image/flags/flag-of-Guernsey.jpg', 'guernsey', 'flag-icon-gg', 'GG', 49.46666666, -2.58333333, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(82, 'Ghana', 'backend/image/flags/flag-of-Ghana.jpg', 'ghana', 'flag-icon-gh', 'GH', 8, -2, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(83, 'Gibraltar', 'backend/image/flags/flag-of-Gibraltar.jpg', 'gibraltar', 'flag-icon-gi', 'GI', 36.13333333, -5.35, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(84, 'Guinea', 'backend/image/flags/flag-of-Guinea.jpg', 'guinea', 'flag-icon-gn', 'GN', 11, -10, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(85, 'Guadeloupe', 'backend/image/flags/flag-of-Guadeloupe.jpg', 'guadeloupe', 'flag-icon-gp', 'GP', 16.25, -61.583333, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(86, 'Gambia', 'backend/image/flags/flag-of-Gambia.jpg', 'gambia', 'flag-icon-gm', 'GM', 13.46666666, -16.56666666, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(87, 'Guinea-Bissau', 'backend/image/flags/flag-of-Guinea-Bissau.jpg', 'guinea-bissau', 'flag-icon-gw', 'GW', 12, -15, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(88, 'Equatorial Guinea', 'backend/image/flags/flag-of-Equatorial-Guinea.jpg', 'equatorial-guinea', 'flag-icon-gq', 'GQ', 2, 10, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(89, 'Greece', 'backend/image/flags/flag-of-Greece.jpg', 'greece', 'flag-icon-gr', 'GR', 39, 22, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(90, 'Grenada', 'backend/image/flags/flag-of-Grenada.jpg', 'grenada', 'flag-icon-gd', 'GD', 12.11666666, -61.66666666, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(91, 'Greenland', 'backend/image/flags/flag-of-Greenland.jpg', 'greenland', 'flag-icon-gl', 'GL', 72, -40, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(92, 'Guatemala', 'backend/image/flags/flag-of-Guatemala.jpg', 'guatemala', 'flag-icon-gt', 'GT', 15.5, -90.25, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(93, 'French Guiana', 'backend/image/flags/flag-of-French-Guiana.jpg', 'french-guiana', 'flag-icon-gf', 'GF', 4, -53, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(94, 'Guam', 'backend/image/flags/flag-of-Guam.jpg', 'guam', 'flag-icon-gu', 'GU', 13.46666666, 144.78333333, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(95, 'Guyana', 'backend/image/flags/flag-of-Guyana.jpg', 'guyana', 'flag-icon-gy', 'GY', 5, -59, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(96, 'Hong Kong', 'backend/image/flags/flag-of-Hong-Kong.jpg', 'hong-kong', 'flag-icon-hk', 'HK', 22.267, 114.188, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(97, 'Honduras', 'backend/image/flags/flag-of-Honduras.jpg', 'honduras', 'flag-icon-hn', 'HN', 15, -86.5, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(98, 'Croatia', 'backend/image/flags/flag-of-Croatia.jpg', 'croatia', 'flag-icon-hr', 'HR', 45.16666666, 15.5, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(99, 'Haiti', 'backend/image/flags/flag-of-Haiti.jpg', 'haiti', 'flag-icon-ht', 'HT', 19, -72.41666666, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(100, 'Hungary', 'backend/image/flags/flag-of-Hungary.jpg', 'hungary', 'flag-icon-hu', 'HU', 47, 20, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(101, 'Indonesia', 'backend/image/flags/flag-of-Indonesia.jpg', 'indonesia', 'flag-icon-id', 'ID', -5, 120, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(102, 'Isle of Man', 'backend/image/flags/flag-of-Isle-of-Man.jpg', 'isle-of-man', 'flag-icon-im', 'IM', 54.25, -4.5, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(103, 'India', 'backend/image/flags/flag-of-India.jpg', 'india', 'flag-icon-in', 'IN', 20, 77, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(104, 'British Indian Ocean Territory', 'backend/image/flags/flag-of-British-Indian-Ocean-Territory.jpg', 'british-indian-ocean-territory', 'flag-icon-io', 'IO', -6, 71.5, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(105, 'Ireland', 'backend/image/flags/flag-of-Ireland.jpg', 'ireland', 'flag-icon-ie', 'IE', 53, -8, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(106, 'Iran', 'backend/image/flags/flag-of-Iran.jpg', 'iran', 'flag-icon-ir', 'IR', 32, 53, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(107, 'Iraq', 'backend/image/flags/flag-of-Iraq.jpg', 'iraq', 'flag-icon-iq', 'IQ', 33, 44, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(108, 'Iceland', 'backend/image/flags/flag-of-Iceland.jpg', 'iceland', 'flag-icon-is', 'IS', 65, -18, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(109, 'Israel', 'backend/image/flags/flag-of-Israel.jpg', 'israel', 'flag-icon-il', 'IL', 31.47, 35.13, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(110, 'Italy', 'backend/image/flags/flag-of-Italy.jpg', 'italy', 'flag-icon-it', 'IT', 42.83333333, 12.83333333, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(111, 'Jamaica', 'backend/image/flags/flag-of-Jamaica.jpg', 'jamaica', 'flag-icon-jm', 'JM', 18.25, -77.5, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(112, 'Jersey', 'backend/image/flags/flag-of-Jersey.jpg', 'jersey', 'flag-icon-je', 'JE', 49.25, -2.16666666, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(113, 'Jordan', 'backend/image/flags/flag-of-Jordan.jpg', 'jordan', 'flag-icon-jo', 'JO', 31, 36, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(114, 'Japan', 'backend/image/flags/flag-of-Japan.jpg', 'japan', 'flag-icon-jp', 'JP', 36, 138, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(115, 'Kazakhstan', 'backend/image/flags/flag-of-Kazakhstan.jpg', 'kazakhstan', 'flag-icon-kz', 'KZ', 48, 68, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(116, 'Kenya', 'backend/image/flags/flag-of-Kenya.jpg', 'kenya', 'flag-icon-ke', 'KE', 1, 38, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(117, 'Kyrgyzstan', 'backend/image/flags/flag-of-Kyrgyzstan.jpg', 'kyrgyzstan', 'flag-icon-kg', 'KG', 41, 75, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(118, 'Cambodia', 'backend/image/flags/flag-of-Cambodia.jpg', 'cambodia', 'flag-icon-kh', 'KH', 13, 105, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(119, 'Kiribati', 'backend/image/flags/flag-of-Kiribati.jpg', 'kiribati', 'flag-icon-ki', 'KI', 1.41666666, 173, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(120, 'Saint Kitts and Nevis', 'backend/image/flags/flag-of-Saint-Kitts-and-Nevis.jpg', 'saint-kitts-and-nevis', 'flag-icon-kn', 'KN', 17.33333333, -62.75, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(121, 'South Korea', 'backend/image/flags/flag-of-South-Korea.jpg', 'south-korea', 'flag-icon-kr', 'KR', 37, 127.5, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(122, 'Kosovo', 'backend/image/flags/flag-of-Kosovo.jpg', 'kosovo', 'flag-icon-xk', 'XK', 42.666667, 21.166667, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(123, 'Kuwait', 'backend/image/flags/flag-of-Kuwait.jpg', 'kuwait', 'flag-icon-kw', 'KW', 29.5, 45.75, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(124, 'Laos', 'backend/image/flags/flag-of-Laos.jpg', 'laos', 'flag-icon-la', 'LA', 18, 105, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(125, 'Lebanon', 'backend/image/flags/flag-of-Lebanon.jpg', 'lebanon', 'flag-icon-lb', 'LB', 33.83333333, 35.83333333, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(126, 'Liberia', 'backend/image/flags/flag-of-Liberia.jpg', 'liberia', 'flag-icon-lr', 'LR', 6.5, -9.5, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(127, 'Libya', 'backend/image/flags/flag-of-Libya.jpg', 'libya', 'flag-icon-ly', 'LY', 25, 17, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(128, 'Saint Lucia', 'backend/image/flags/flag-of-Saint-Lucia.jpg', 'saint-lucia', 'flag-icon-lc', 'LC', 13.88333333, -60.96666666, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(129, 'Liechtenstein', 'backend/image/flags/flag-of-Liechtenstein.jpg', 'liechtenstein', 'flag-icon-li', 'LI', 47.26666666, 9.53333333, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(130, 'Sri Lanka', 'backend/image/flags/flag-of-Sri-Lanka.jpg', 'sri-lanka', 'flag-icon-lk', 'LK', 7, 81, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(131, 'Lesotho', 'backend/image/flags/flag-of-Lesotho.jpg', 'lesotho', 'flag-icon-ls', 'LS', -29.5, 28.5, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(132, 'Lithuania', 'backend/image/flags/flag-of-Lithuania.jpg', 'lithuania', 'flag-icon-lt', 'LT', 56, 24, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(133, 'Luxembourg', 'backend/image/flags/flag-of-Luxembourg.jpg', 'luxembourg', 'flag-icon-lu', 'LU', 49.75, 6.16666666, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(134, 'Latvia', 'backend/image/flags/flag-of-Latvia.jpg', 'latvia', 'flag-icon-lv', 'LV', 57, 25, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(135, 'Macau', 'backend/image/flags/flag-of-Macau.jpg', 'macau', 'flag-icon-mo', 'MO', 22.16666666, 113.55, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(136, 'Saint Martin', 'backend/image/flags/flag-of-Saint-Martin.jpg', 'saint-martin', 'flag-icon-mf', 'MF', 18.08333333, -63.95, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(137, 'Morocco', 'backend/image/flags/flag-of-Morocco.jpg', 'morocco', 'flag-icon-ma', 'MA', 32, -5, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(138, 'Monaco', 'backend/image/flags/flag-of-Monaco.jpg', 'monaco', 'flag-icon-mc', 'MC', 43.73333333, 7.4, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(139, 'Moldova', 'backend/image/flags/flag-of-Moldova.jpg', 'moldova', 'flag-icon-md', 'MD', 47, 29, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(140, 'Madagascar', 'backend/image/flags/flag-of-Madagascar.jpg', 'madagascar', 'flag-icon-mg', 'MG', -20, 47, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(141, 'Maldives', 'backend/image/flags/flag-of-Maldives.jpg', 'maldives', 'flag-icon-mv', 'MV', 3.25, 73, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(142, 'Mexico', 'backend/image/flags/flag-of-Mexico.jpg', 'mexico', 'flag-icon-mx', 'MX', 23, -102, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(143, 'Marshall Islands', 'backend/image/flags/flag-of-Marshall-Islands.jpg', 'marshall-islands', 'flag-icon-mh', 'MH', 9, 168, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(144, 'Macedonia', 'backend/image/flags/flag-of-Macedonia.jpg', 'macedonia', 'flag-icon-mk', 'MK', 41.83333333, 22, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(145, 'Mali', 'backend/image/flags/flag-of-Mali.jpg', 'mali', 'flag-icon-ml', 'ML', 17, -4, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(146, 'Malta', 'backend/image/flags/flag-of-Malta.jpg', 'malta', 'flag-icon-mt', 'MT', 35.83333333, 14.58333333, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(147, 'Myanmar', 'backend/image/flags/flag-of-Myanmar.jpg', 'myanmar', 'flag-icon-mm', 'MM', 22, 98, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(148, 'Montenegro', 'backend/image/flags/flag-of-Montenegro.jpg', 'montenegro', 'flag-icon-me', 'ME', 42.5, 19.3, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(149, 'Mongolia', 'backend/image/flags/flag-of-Mongolia.jpg', 'mongolia', 'flag-icon-mn', 'MN', 46, 105, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(150, 'Northern Mariana Islands', 'backend/image/flags/flag-of-Northern-Mariana-Islands.jpg', 'northern-mariana-islands', 'flag-icon-mp', 'MP', 15.2, 145.75, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(151, 'Mozambique', 'backend/image/flags/flag-of-Mozambique.jpg', 'mozambique', 'flag-icon-mz', 'MZ', -18.25, 35, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(152, 'Mauritania', 'backend/image/flags/flag-of-Mauritania.jpg', 'mauritania', 'flag-icon-mr', 'MR', 20, -12, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(153, 'Montserrat', 'backend/image/flags/flag-of-Montserrat.jpg', 'montserrat', 'flag-icon-ms', 'MS', 16.75, -62.2, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(154, 'Martinique', 'backend/image/flags/flag-of-Martinique.jpg', 'martinique', 'flag-icon-mq', 'MQ', 14.666667, -61, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(155, 'Mauritius', 'backend/image/flags/flag-of-Mauritius.jpg', 'mauritius', 'flag-icon-mu', 'MU', -20.28333333, 57.55, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(156, 'Malawi', 'backend/image/flags/flag-of-Malawi.jpg', 'malawi', 'flag-icon-mw', 'MW', -13.5, 34, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(157, 'Malaysia', 'backend/image/flags/flag-of-Malaysia.jpg', 'malaysia', 'flag-icon-my', 'MY', 2.5, 112.5, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(158, 'Mayotte', 'backend/image/flags/flag-of-Mayotte.jpg', 'mayotte', 'flag-icon-yt', 'YT', -12.83333333, 45.16666666, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(159, 'Namibia', 'backend/image/flags/flag-of-Namibia.jpg', 'namibia', 'flag-icon-na', 'NA', -22, 17, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(160, 'New Caledonia', 'backend/image/flags/flag-of-New-Caledonia.jpg', 'new-caledonia', 'flag-icon-nc', 'NC', -21.5, 165.5, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(161, 'Niger', 'backend/image/flags/flag-of-Niger.jpg', 'niger', 'flag-icon-ne', 'NE', 16, 8, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(162, 'Norfolk Island', 'backend/image/flags/flag-of-Norfolk-Island.jpg', 'norfolk-island', 'flag-icon-nf', 'NF', -29.03333333, 167.95, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(163, 'Nigeria', 'backend/image/flags/flag-of-Nigeria.jpg', 'nigeria', 'flag-icon-ng', 'NG', 10, 8, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(164, 'Nicaragua', 'backend/image/flags/flag-of-Nicaragua.jpg', 'nicaragua', 'flag-icon-ni', 'NI', 13, -85, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(165, 'Niue', 'backend/image/flags/flag-of-Niue.jpg', 'niue', 'flag-icon-nu', 'NU', -19.03333333, -169.86666666, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(166, 'Netherlands', 'backend/image/flags/flag-of-Netherlands.jpg', 'netherlands', 'flag-icon-nl', 'NL', 52.5, 5.75, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(167, 'Norway', 'backend/image/flags/flag-of-Norway.jpg', 'norway', 'flag-icon-no', 'NO', 62, 10, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(168, 'Nepal', 'backend/image/flags/flag-of-Nepal.jpg', 'nepal', 'flag-icon-np', 'NP', 28, 84, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(169, 'Nauru', 'backend/image/flags/flag-of-Nauru.jpg', 'nauru', 'flag-icon-nr', 'NR', -0.53333333, 166.91666666, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(170, 'New Zealand', 'backend/image/flags/flag-of-New-Zealand.jpg', 'new-zealand', 'flag-icon-nz', 'NZ', -41, 174, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(171, 'Oman', 'backend/image/flags/flag-of-Oman.jpg', 'oman', 'flag-icon-om', 'OM', 21, 57, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(172, 'Pakistan', 'backend/image/flags/flag-of-Pakistan.jpg', 'pakistan', 'flag-icon-pk', 'PK', 30, 70, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(173, 'Panama', 'backend/image/flags/flag-of-Panama.jpg', 'panama', 'flag-icon-pa', 'PA', 9, -80, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(174, 'Pitcairn Islands', 'backend/image/flags/flag-of-Pitcairn-Islands.jpg', 'pitcairn-islands', 'flag-icon-pn', 'PN', -25.06666666, -130.1, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(175, 'Peru', 'backend/image/flags/flag-of-Peru.jpg', 'peru', 'flag-icon-pe', 'PE', -10, -76, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(176, 'Philippines', 'backend/image/flags/flag-of-Philippines.jpg', 'philippines', 'flag-icon-ph', 'PH', 13, 122, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(177, 'Palau', 'backend/image/flags/flag-of-Palau.jpg', 'palau', 'flag-icon-pw', 'PW', 7.5, 134.5, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(178, 'Papua New Guinea', 'backend/image/flags/flag-of-Papua-New-Guinea.jpg', 'papua-new-guinea', 'flag-icon-pg', 'PG', -6, 147, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(179, 'Poland', 'backend/image/flags/flag-of-Poland.jpg', 'poland', 'flag-icon-pl', 'PL', 52, 20, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(180, 'Puerto Rico', 'backend/image/flags/flag-of-Puerto-Rico.jpg', 'puerto-rico', 'flag-icon-pr', 'PR', 18.25, -66.5, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(181, 'North Korea', 'backend/image/flags/flag-of-North-Korea.jpg', 'north-korea', 'flag-icon-kp', 'KP', 40, 127, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(182, 'Portugal', 'backend/image/flags/flag-of-Portugal.jpg', 'portugal', 'flag-icon-pt', 'PT', 39.5, -8, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(183, 'Paraguay', 'backend/image/flags/flag-of-Paraguay.jpg', 'paraguay', 'flag-icon-py', 'PY', -23, -58, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(184, 'Palestine', 'backend/image/flags/flag-of-Palestine.jpg', 'palestine', 'flag-icon-ps', 'PS', 31.9, 35.2, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(185, 'French Polynesia', 'backend/image/flags/flag-of-French-Polynesia.jpg', 'french-polynesia', 'flag-icon-pf', 'PF', -15, -140, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(186, 'Qatar', 'backend/image/flags/flag-of-Qatar.jpg', 'qatar', 'flag-icon-qa', 'QA', 25.5, 51.25, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(187, 'Réunion', 'backend/image/flags/flag-of-Réunion.jpg', 'reunion', 'flag-icon-re', 'RE', -21.15, 55.5, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(188, 'Romania', 'backend/image/flags/flag-of-Romania.jpg', 'romania', 'flag-icon-ro', 'RO', 46, 25, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(189, 'Russia', 'backend/image/flags/flag-of-Russia.jpg', 'russia', 'flag-icon-ru', 'RU', 60, 100, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(190, 'Rwanda', 'backend/image/flags/flag-of-Rwanda.jpg', 'rwanda', 'flag-icon-rw', 'RW', -2, 30, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(191, 'Saudi Arabia', 'backend/image/flags/flag-of-Saudi-Arabia.jpg', 'saudi-arabia', 'flag-icon-sa', 'SA', 25, 45, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(192, 'Sudan', 'backend/image/flags/flag-of-Sudan.jpg', 'sudan', 'flag-icon-sd', 'SD', 15, 30, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(193, 'Senegal', 'backend/image/flags/flag-of-Senegal.jpg', 'senegal', 'flag-icon-sn', 'SN', 14, -14, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(194, 'Singapore', 'backend/image/flags/flag-of-Singapore.jpg', 'singapore', 'flag-icon-sg', 'SG', 1.36666666, 103.8, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(195, 'South Georgia', 'backend/image/flags/flag-of-South-Georgia.jpg', 'south-georgia', 'flag-icon-gs', 'GS', -54.5, -37, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(196, 'Svalbard and Jan Mayen', 'backend/image/flags/flag-of-Svalbard-and-Jan-Mayen.jpg', 'svalbard-and-jan-mayen', 'flag-icon-sj', 'SJ', 78, 20, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(197, 'Solomon Islands', 'backend/image/flags/flag-of-Solomon-Islands.jpg', 'solomon-islands', 'flag-icon-sb', 'SB', -8, 159, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(198, 'Sierra Leone', 'backend/image/flags/flag-of-Sierra-Leone.jpg', 'sierra-leone', 'flag-icon-sl', 'SL', 8.5, -11.5, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(199, 'El Salvador', 'backend/image/flags/flag-of-El-Salvador.jpg', 'el-salvador', 'flag-icon-sv', 'SV', 13.83333333, -88.91666666, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(200, 'San Marino', 'backend/image/flags/flag-of-San-Marino.jpg', 'san-marino', 'flag-icon-sm', 'SM', 43.76666666, 12.41666666, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(201, 'Somalia', 'backend/image/flags/flag-of-Somalia.jpg', 'somalia', 'flag-icon-so', 'SO', 10, 49, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(202, 'Saint Pierre and Miquelon', 'backend/image/flags/flag-of-Saint-Pierre-and-Miquelon.jpg', 'saint-pierre-and-miquelon', 'flag-icon-pm', 'PM', 46.83333333, -56.33333333, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(203, 'Serbia', 'backend/image/flags/flag-of-Serbia.jpg', 'serbia', 'flag-icon-rs', 'RS', 44, 21, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(204, 'South Sudan', 'backend/image/flags/flag-of-South-Sudan.jpg', 'south-sudan', 'flag-icon-ss', 'SS', 7, 30, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(205, 'São Tomé and Príncipe', 'backend/image/flags/flag-of-São-Tomé-and-Príncipe.jpg', 'sao-tome-and-principe', 'flag-icon-st', 'ST', 1, 7, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(206, 'Suriname', 'backend/image/flags/flag-of-Suriname.jpg', 'suriname', 'flag-icon-sr', 'SR', 4, -56, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(207, 'Slovakia', 'backend/image/flags/flag-of-Slovakia.jpg', 'slovakia', 'flag-icon-sk', 'SK', 48.66666666, 19.5, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(208, 'Slovenia', 'backend/image/flags/flag-of-Slovenia.jpg', 'slovenia', 'flag-icon-si', 'SI', 46.11666666, 14.81666666, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(209, 'Sweden', 'backend/image/flags/flag-of-Sweden.jpg', 'sweden', 'flag-icon-se', 'SE', 62, 15, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(210, 'Swaziland', 'backend/image/flags/flag-of-Swaziland.jpg', 'swaziland', 'flag-icon-sz', 'SZ', -26.5, 31.5, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(211, 'Sint Maarten', 'backend/image/flags/flag-of-Sint-Maarten.jpg', 'sint-maarten', 'flag-icon-sx', 'SX', 18.033333, -63.05, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(212, 'Seychelles', 'backend/image/flags/flag-of-Seychelles.jpg', 'seychelles', 'flag-icon-sc', 'SC', -4.58333333, 55.66666666, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(213, 'Syria', 'backend/image/flags/flag-of-Syria.jpg', 'syria', 'flag-icon-sy', 'SY', 35, 38, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(214, 'Turks and Caicos Islands', 'backend/image/flags/flag-of-Turks-and-Caicos-Islands.jpg', 'turks-and-caicos-islands', 'flag-icon-tc', 'TC', 21.75, -71.58333333, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(215, 'Chad', 'backend/image/flags/flag-of-Chad.jpg', 'chad', 'flag-icon-td', 'TD', 15, 19, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(216, 'Togo', 'backend/image/flags/flag-of-Togo.jpg', 'togo', 'flag-icon-tg', 'TG', 8, 1.16666666, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(217, 'Thailand', 'backend/image/flags/flag-of-Thailand.jpg', 'thailand', 'flag-icon-th', 'TH', 15, 100, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(218, 'Tajikistan', 'backend/image/flags/flag-of-Tajikistan.jpg', 'tajikistan', 'flag-icon-tj', 'TJ', 39, 71, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(219, 'Tokelau', 'backend/image/flags/flag-of-Tokelau.jpg', 'tokelau', 'flag-icon-tk', 'TK', -9, -172, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(220, 'Turkmenistan', 'backend/image/flags/flag-of-Turkmenistan.jpg', 'turkmenistan', 'flag-icon-tm', 'TM', 40, 60, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(221, 'Timor-Leste', 'backend/image/flags/flag-of-Timor-Leste.jpg', 'timor-leste', 'flag-icon-tl', 'TL', -8.83333333, 125.91666666, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(222, 'Tonga', 'backend/image/flags/flag-of-Tonga.jpg', 'tonga', 'flag-icon-to', 'TO', -20, -175, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(223, 'Trinidad and Tobago', 'backend/image/flags/flag-of-Trinidad-and-Tobago.jpg', 'trinidad-and-tobago', 'flag-icon-tt', 'TT', 11, -61, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(224, 'Tunisia', 'backend/image/flags/flag-of-Tunisia.jpg', 'tunisia', 'flag-icon-tn', 'TN', 34, 9, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(225, 'Turkey', 'backend/image/flags/flag-of-Turkey.jpg', 'turkey', 'flag-icon-tr', 'TR', 39, 35, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(226, 'Tuvalu', 'backend/image/flags/flag-of-Tuvalu.jpg', 'tuvalu', 'flag-icon-tv', 'TV', -8, 178, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(227, 'Taiwan', 'backend/image/flags/flag-of-Taiwan.jpg', 'taiwan', 'flag-icon-tw', 'TW', 23.5, 121, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(228, 'Tanzania', 'backend/image/flags/flag-of-Tanzania.jpg', 'tanzania', 'flag-icon-tz', 'TZ', -6, 35, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(229, 'Uganda', 'backend/image/flags/flag-of-Uganda.jpg', 'uganda', 'flag-icon-ug', 'UG', 1, 32, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(230, 'Ukraine', 'backend/image/flags/flag-of-Ukraine.jpg', 'ukraine', 'flag-icon-ua', 'UA', 49, 32, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(231, 'United States Minor Outlying Islands', 'backend/image/flags/flag-of-United-States-Minor-Outlying-Islands.jpg', 'united-states-minor-outlying-islands', 'flag-icon-um', 'UM', 19.2911437, 166.618332, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(232, 'Uruguay', 'backend/image/flags/flag-of-Uruguay.jpg', 'uruguay', 'flag-icon-uy', 'UY', -33, -56, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(233, 'United States', 'backend/image/flags/flag-of-United-States.jpg', 'united-states', 'flag-icon-us', 'US', 38, -97, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(234, 'Uzbekistan', 'backend/image/flags/flag-of-Uzbekistan.jpg', 'uzbekistan', 'flag-icon-uz', 'UZ', 41, 64, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(235, 'Vatican City', 'backend/image/flags/flag-of-Vatican-City.jpg', 'vatican-city', 'flag-icon-va', 'VA', 41.9, 12.45, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(236, 'Saint Vincent and the Grenadines', 'backend/image/flags/flag-of-Saint-Vincent-and-the-Grenadines.jpg', 'saint-vincent-and-the-grenadines', 'flag-icon-vc', 'VC', 13.25, -61.2, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(237, 'Venezuela', 'backend/image/flags/flag-of-Venezuela.jpg', 'venezuela', 'flag-icon-ve', 'VE', 8, -66, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(238, 'British Virgin Islands', 'backend/image/flags/flag-of-British-Virgin-Islands.jpg', 'british-virgin-islands', 'flag-icon-vg', 'VG', 18.431383, -64.62305, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(239, 'United States Virgin Islands', 'backend/image/flags/flag-of-United-States-Virgin-Islands.jpg', 'united-states-virgin-islands', 'flag-icon-vi', 'VI', 18.35, -64.933333, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(240, 'Vietnam', 'backend/image/flags/flag-of-Vietnam.jpg', 'vietnam', 'flag-icon-vn', 'VN', 16.16666666, 107.83333333, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(241, 'Vanuatu', 'backend/image/flags/flag-of-Vanuatu.jpg', 'vanuatu', 'flag-icon-vu', 'VU', -16, 167, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(242, 'Wallis and Futuna', 'backend/image/flags/flag-of-Wallis-and-Futuna.jpg', 'wallis-and-futuna', 'flag-icon-wf', 'WF', -13.3, -176.2, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(243, 'Samoa', 'backend/image/flags/flag-of-Samoa.jpg', 'samoa', 'flag-icon-ws', 'WS', -13.58333333, -172.33333333, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(244, 'Yemen', 'backend/image/flags/flag-of-Yemen.jpg', 'yemen', 'flag-icon-ye', 'YE', 15, 48, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(245, 'South Africa', 'backend/image/flags/flag-of-South-Africa.jpg', 'south-africa', 'flag-icon-za', 'ZA', -29, 24, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(246, 'Zambia', 'backend/image/flags/flag-of-Zambia.jpg', 'zambia', 'flag-icon-zm', 'ZM', -15, 30, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(247, 'Zimbabwe', 'backend/image/flags/flag-of-Zimbabwe.jpg', 'zimbabwe', 'flag-icon-zw', 'ZW', -20, 30, 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29');

-- --------------------------------------------------------

--
-- Table structure for table `currencies`
--

CREATE TABLE `currencies` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `code` varchar(255) DEFAULT NULL,
  `rate` decimal(10,4) NOT NULL DEFAULT 1.0000,
  `symbol` varchar(255) DEFAULT NULL,
  `symbol_position` varchar(255) NOT NULL DEFAULT 'left',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `currencies`
--

INSERT INTO `currencies` (`id`, `name`, `code`, `rate`, `symbol`, `symbol_position`, `created_at`, `updated_at`) VALUES
(1, 'United State Dollar', 'USD', 1.0000, '$', 'left', '2023-10-02 23:52:30', '2023-10-02 23:52:30');

-- --------------------------------------------------------

--
-- Table structure for table `earnings`
--

CREATE TABLE `earnings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` varchar(255) NOT NULL,
  `payment_provider` enum('flutterwave','mollie','midtrans','paypal','paystack','razorpay','sslcommerz','stripe','instamojo','offline') NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `amount` varchar(255) DEFAULT NULL,
  `currency_symbol` varchar(255) DEFAULT NULL,
  `usd_amount` varchar(255) DEFAULT NULL,
  `payment_status` enum('paid','unpaid') NOT NULL DEFAULT 'unpaid',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `manual_payment_id` bigint(20) UNSIGNED DEFAULT NULL,
  `transaction_id` varchar(255) DEFAULT NULL,
  `plan_id` bigint(20) UNSIGNED DEFAULT NULL,
  `payment_type` enum('subscription_based','per_job_based') NOT NULL DEFAULT 'subscription_based'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `education`
--

CREATE TABLE `education` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `education`
--

INSERT INTO `education` (`id`, `name`, `slug`, `created_at`, `updated_at`) VALUES
(1, 'High School', 'high-school', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(2, 'Intermediate', 'intermediate', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(3, 'Bachelor Degree', 'bachelor-degree', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(4, 'Master Degree', 'master-degree', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(5, 'Graduated', 'graduated', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(6, 'PhD', 'phd', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(7, 'Any', 'any', '2023-10-02 23:52:31', '2023-10-02 23:52:31');

-- --------------------------------------------------------

--
-- Table structure for table `emails`
--

CREATE TABLE `emails` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `email` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `email_templates`
--

CREATE TABLE `email_templates` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `type` varchar(255) NOT NULL,
  `subject` varchar(255) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `email_templates`
--

INSERT INTO `email_templates` (`id`, `name`, `type`, `subject`, `message`, `created_at`, `updated_at`) VALUES
(1, 'New User', 'new_user', 'Welcome {user_name}', '<p>Hi {user_name},</p><p>Welcome to {company_name}. It\'s great to have you here!</p><p>Have a great time!</p><p>Regards,<br>{company_name} team</p>', '2023-10-02 23:51:58', '2023-10-02 23:51:58'),
(2, 'Edited Job', 'new_edited_job_available', 'New Edited Job Available For Approval!', '<p>Hello <strong>{admin_name}</strong>,<br>A new edited job available for approval!</p>', '2023-10-02 23:51:58', '2023-10-02 23:51:58'),
(3, 'New Job Available', 'new_job_available', 'New Job Available For Approval!', '<p>Hello {admin_name},<br>A new job available for approval!</p>', '2023-10-02 23:51:58', '2023-10-02 23:51:58'),
(4, 'New Plan Purchase', 'new_plan_purchase', '{user_name} Has Purchased The {plan_label} Plan!', '<p>{user_name} Has Purchased The {plan_label} Plan!</p>', '2023-10-02 23:51:58', '2023-10-02 23:51:58'),
(5, 'New User Registered', 'new_user_registered', 'New {user_role} Registered!', '<p>Hello {admin_name},<br>A {user_role} Registered Recently!</p>', '2023-10-02 23:51:58', '2023-10-02 23:51:58'),
(6, 'Plan Purchase', 'plan_purchase', 'Plan Purchased', '<p>Hello {user_name}!<br>You purchase of {plan_type} has been successfully completed!<br>Regards</p>', '2023-10-02 23:51:58', '2023-10-02 23:51:58'),
(7, 'New Pending Candidate', 'new_pending_candidate', 'Candidate Created', '<p>Hello {user_name},<br><br>Your candidate profile has been created and is waiting for admin approval.<br><br>Please login with your credentials below to check status -<br>Your Email : {user_email}<br>Your Password : {user_password}<br><br>Regards</p>', '2023-10-02 23:51:58', '2023-10-02 23:51:58'),
(8, 'New Candidate', 'new_candidate', 'Candidate Created', '<p>Hello {user_name},<br><br>Your candidate profile has been created.<br><br>Please login with your credentials below to check status -<br>Your Email : {user_email}<br>Your Password : {user_password}<br><br>Regards</p>', '2023-10-02 23:51:58', '2023-10-02 23:51:58'),
(9, 'New Company Pending', 'new_company_pending', 'Company created and waiting for admin approval', '<p>Hello {user_name},<br><br>Your company profile has been created and is waiting for admin approval.<br><br>Please check back your account with the login information below -<br>Your Email : {user_email}<br>Your Password : {user_password}<br><br>Regards</p>', '2023-10-02 23:51:58', '2023-10-02 23:51:58'),
(10, 'New Company', 'new_company', 'Company Created', '<p>Hello {user_name},<br><br>Your company profile has been created. Please login with below information.<br><br>Please check back your account with the login information below -<br>Your Email : {user_email}<br>Your Password : {user_password}<br><br>Regards</p>', '2023-10-02 23:51:58', '2023-10-02 23:51:58'),
(11, 'Update Company Password', 'update_company_pass', '{account_type} Updated', '<p>Hello {user_name},<br><br>Your {account_type} profile password updated.<br><br>Your Email : {user_email}<br>Your password : {password}<br><br>Regards</p>', '2023-10-02 23:51:58', '2023-10-02 23:51:58'),
(12, 'Verify Subscription Notification', 'verify_subscription_notification', 'Verify Your Subscription', '<p>Thanks for your interest in our newsletter!</p><p>You\'re one step away</p><h2>verify your email address</h2><p>to subscribe our newletter.</p><h3><a href=\'{verify_subscription}\'>Verify Now</a>&nbsp;</h3><p>Regards</p>', '2023-10-02 23:51:58', '2023-10-02 23:51:58');

-- --------------------------------------------------------

--
-- Table structure for table `experiences`
--

CREATE TABLE `experiences` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `experiences`
--

INSERT INTO `experiences` (`id`, `name`, `slug`, `created_at`, `updated_at`) VALUES
(1, 'Fresher', 'fresher', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(2, '1 Year', '1-year', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(3, '2 Years', '2-years', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(4, '3+ Years', '3-years', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(5, '5+ Years', '5-years', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(6, '8+ Years', '8-years', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(7, '10+ Years', '10-years', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(8, '15+ Years', '15-years', '2023-10-02 23:52:31', '2023-10-02 23:52:31');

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
-- Table structure for table `faqs`
--

CREATE TABLE `faqs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `faq_category_id` bigint(20) UNSIGNED NOT NULL,
  `question` text NOT NULL,
  `answer` longtext NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `code` varchar(255) NOT NULL DEFAULT 'en'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `faq_categories`
--

CREATE TABLE `faq_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `icon` varchar(255) NOT NULL,
  `order` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `faq_categories`
--

INSERT INTO `faq_categories` (`id`, `name`, `slug`, `icon`, `order`, `created_at`, `updated_at`) VALUES
(1, 'Job', 'job', 'fas fa-briefcase', 0, '2023-10-02 23:52:30', '2023-10-02 23:52:30');

-- --------------------------------------------------------

--
-- Table structure for table `industry_types`
--

CREATE TABLE `industry_types` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `industry_types`
--

INSERT INTO `industry_types` (`id`, `created_at`, `updated_at`) VALUES
(1, '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(2, '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(3, '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(4, '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(5, '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(6, '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(7, '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(8, '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(9, '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(10, '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(11, '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(12, '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(13, '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(14, '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(15, '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(16, '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(17, '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(18, '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(19, '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(20, '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(21, '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(22, '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(23, '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(24, '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(25, '2023-10-02 23:52:31', '2023-10-02 23:52:31');

-- --------------------------------------------------------

--
-- Table structure for table `industry_type_translations`
--

CREATE TABLE `industry_type_translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `industry_type_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `locale` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `industry_type_translations`
--

INSERT INTO `industry_type_translations` (`id`, `industry_type_id`, `name`, `locale`, `created_at`, `updated_at`) VALUES
(1, 1, 'Agro Based Industry', 'en', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(2, 2, 'Archi/Enggr/Construction', 'en', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(3, 3, 'Automobile/Industrial Machine', 'en', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(4, 4, 'Bank/Mon-Bank Fin. Institute', 'en', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(5, 5, 'Electronics/Consumer Durables', 'en', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(6, 6, 'Energy/Power/Fuel', 'en', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(7, 7, 'Garments/Textile', 'en', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(8, 8, 'Govt./Semi-Govt./Autonomous', 'en', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(9, 9, 'Pharmaceuticals', 'en', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(10, 10, 'Hospital/Diagnostic Center', 'en', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(11, 11, 'Airline/Travel/Tourism', 'en', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(12, 12, 'Manufacturing (Light Industry)', 'en', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(13, 13, 'Manufacturing (Heavy Industry)', 'en', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(14, 14, 'Hotel/Restaurant', 'en', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(15, 15, 'Information Technology', 'en', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(16, 16, 'Logistics/Transportation', 'en', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(17, 17, 'Entertainment/Recreation', 'en', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(18, 18, 'Media/Advertising/Event Mgt.', 'en', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(19, 19, 'NGO/Development', 'en', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(20, 20, 'Real Estate/Development', 'en', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(21, 21, 'Wholesale/Retail/Export-Import', 'en', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(22, 22, 'Telecommunication', 'en', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(23, 23, 'Food & Beverage Industry', 'en', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(24, 24, 'Security Service', 'en', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(25, 25, 'Fire, Safety & Protection', 'en', '2023-10-02 23:52:31', '2023-10-02 23:52:31');

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `experience_id` bigint(20) UNSIGNED NOT NULL,
  `education_id` bigint(20) UNSIGNED NOT NULL,
  `job_type_id` bigint(20) UNSIGNED NOT NULL,
  `salary_type_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `vacancies` varchar(255) NOT NULL,
  `min_salary` int(11) DEFAULT 0,
  `max_salary` int(11) DEFAULT 0,
  `deadline` date DEFAULT NULL,
  `description` longtext NOT NULL,
  `status` enum('pending','active','expired') NOT NULL DEFAULT 'pending',
  `apply_on` enum('app','email','custom_url') NOT NULL DEFAULT 'app',
  `apply_email` varchar(255) DEFAULT NULL,
  `apply_url` varchar(255) DEFAULT NULL,
  `featured` tinyint(1) NOT NULL DEFAULT 0,
  `featured_until` date DEFAULT NULL,
  `highlight` tinyint(1) NOT NULL DEFAULT 0,
  `highlight_until` date DEFAULT NULL,
  `is_remote` tinyint(1) NOT NULL DEFAULT 0,
  `total_views` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `exact_location` varchar(255) DEFAULT NULL,
  `neighborhood` varchar(255) DEFAULT NULL,
  `locality` varchar(255) DEFAULT NULL,
  `place` varchar(255) DEFAULT NULL,
  `district` varchar(255) DEFAULT NULL,
  `postcode` varchar(255) DEFAULT NULL,
  `region` varchar(255) DEFAULT NULL,
  `country` varchar(255) DEFAULT NULL,
  `long` double DEFAULT NULL,
  `lat` double DEFAULT NULL,
  `parent_job_id` bigint(20) UNSIGNED DEFAULT NULL,
  `waiting_for_edit_approval` tinyint(1) NOT NULL DEFAULT 0,
  `salary_mode` enum('range','custom') NOT NULL DEFAULT 'range',
  `custom_salary` varchar(255) DEFAULT NULL,
  `company_name` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_benefit`
--

CREATE TABLE `job_benefit` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `job_id` bigint(20) UNSIGNED NOT NULL,
  `benefit_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_categories`
--

CREATE TABLE `job_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `image` longtext DEFAULT NULL,
  `icon` longtext DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `slug` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `job_categories`
--

INSERT INTO `job_categories` (`id`, `image`, `icon`, `created_at`, `updated_at`, `slug`) VALUES
(1, 'backend/image/default.png', 'fas fa-hammer', '2023-10-02 23:52:30', '2023-10-02 23:52:31', 'engineerarchitects'),
(2, 'backend/image/default.png', 'fas fa-tshirt', '2023-10-02 23:52:30', '2023-10-02 23:52:31', 'garmentstextile'),
(3, 'backend/image/default.png', 'fas fa-pen', '2023-10-02 23:52:30', '2023-10-02 23:52:31', 'designcreative'),
(4, 'backend/image/default.png', 'fas fa-hospital', '2023-10-02 23:52:30', '2023-10-02 23:52:31', 'hospitality-travel-tourism'),
(5, 'backend/image/default.png', 'fas fa-desktop', '2023-10-02 23:52:30', '2023-10-02 23:52:31', 'it-telecommunication'),
(6, 'backend/image/default.png', 'fas fa-user-md', '2023-10-02 23:52:30', '2023-10-02 23:52:31', 'medicalpharma'),
(7, 'backend/image/default.png', 'fas fa-car', '2023-10-02 23:52:30', '2023-10-02 23:52:31', 'drivingmotor-technician'),
(8, 'backend/image/default.png', 'fas fa-gavel', '2023-10-02 23:52:31', '2023-10-02 23:52:31', 'lawlegal'),
(9, 'backend/image/default.png', 'fas fa-ellipsis-v', '2023-10-02 23:52:31', '2023-10-02 23:52:31', 'others');

-- --------------------------------------------------------

--
-- Table structure for table `job_category_translations`
--

CREATE TABLE `job_category_translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `job_category_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `locale` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `job_category_translations`
--

INSERT INTO `job_category_translations` (`id`, `job_category_id`, `name`, `locale`, `created_at`, `updated_at`) VALUES
(1, 1, 'Engineer/Architects', 'en', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(2, 2, 'Garments/Textile', 'en', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(3, 3, 'Design/Creative', 'en', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(4, 4, 'Hospitality/ Travel/ Tourism', 'en', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(5, 5, 'IT & Telecommunication', 'en', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(6, 6, 'Medical/Pharma', 'en', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(7, 7, 'Driving/Motor Technician', 'en', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(8, 8, 'Law/Legal', 'en', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(9, 9, 'Others', 'en', '2023-10-02 23:52:31', '2023-10-02 23:52:31');

-- --------------------------------------------------------

--
-- Table structure for table `job_roles`
--

CREATE TABLE `job_roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `job_roles`
--

INSERT INTO `job_roles` (`id`, `created_at`, `updated_at`) VALUES
(1, '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(2, '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(3, '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(4, '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(5, '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(6, '2023-10-02 23:52:31', '2023-10-02 23:52:31');

-- --------------------------------------------------------

--
-- Table structure for table `job_role_translations`
--

CREATE TABLE `job_role_translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `job_role_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `locale` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `job_role_translations`
--

INSERT INTO `job_role_translations` (`id`, `job_role_id`, `name`, `locale`, `created_at`, `updated_at`) VALUES
(1, 1, 'Team Leader', 'en', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(2, 2, 'Manager', 'en', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(3, 3, 'Assistant Manager', 'en', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(4, 4, 'Executive', 'en', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(5, 5, 'Director', 'en', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(6, 6, 'Administrator', 'en', '2023-10-02 23:52:31', '2023-10-02 23:52:31');

-- --------------------------------------------------------

--
-- Table structure for table `job_skills`
--

CREATE TABLE `job_skills` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `job_id` bigint(20) UNSIGNED NOT NULL,
  `skill_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_tag`
--

CREATE TABLE `job_tag` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `job_id` bigint(20) UNSIGNED NOT NULL,
  `tag_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_types`
--

CREATE TABLE `job_types` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `job_types`
--

INSERT INTO `job_types` (`id`, `name`, `slug`, `created_at`, `updated_at`) VALUES
(1, 'Full Time', 'full-time', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(2, 'Part Time', 'part-time', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(3, 'Contractual', 'contractual', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(4, 'Intern', 'intern', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(5, 'Freelance', 'freelance', '2023-10-02 23:52:30', '2023-10-02 23:52:30');

-- --------------------------------------------------------

--
-- Table structure for table `languages`
--

CREATE TABLE `languages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `code` varchar(255) NOT NULL,
  `icon` varchar(255) NOT NULL,
  `direction` varchar(3) NOT NULL DEFAULT 'ltr',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `languages`
--

INSERT INTO `languages` (`id`, `name`, `code`, `icon`, `direction`, `created_at`, `updated_at`) VALUES
(1, 'English', 'en', 'flag-icon-gb', 'ltr', '2023-10-02 23:52:30', '2023-10-02 23:52:30');

-- --------------------------------------------------------

--
-- Table structure for table `language_data`
--

CREATE TABLE `language_data` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(255) NOT NULL,
  `data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`data`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `language_data`
--

INSERT INTO `language_data` (`id`, `code`, `data`, `created_at`, `updated_at`) VALUES
(1, 'en', '{\"welcome\":\"Welcome\",\"hello\":\"Hello\"}', '2023-10-02 23:52:26', '2023-10-02 23:52:26'),
(2, 'bn', '{\"welcome\":\"Welcome\",\"hello\":\"Hello\"}', '2023-10-02 23:52:26', '2023-10-02 23:52:26'),
(3, 'hi', '{\"welcome\":\"Welcome\",\"hello\":\"Hello\"}', '2023-10-02 23:52:26', '2023-10-02 23:52:26'),
(4, 'fr', '{\"welcome\":\"Welcome\",\"hello\":\"Hello\"}', '2023-10-02 23:52:26', '2023-10-02 23:52:26'),
(5, 'es', '{\"welcome\":\"Welcome\",\"hello\":\"Hello\"}', '2023-10-02 23:52:26', '2023-10-02 23:52:26'),
(6, 'id', '{\"welcome\":\"Welcome\",\"hello\":\"Hello\"}', '2023-10-02 23:52:26', '2023-10-02 23:52:26'),
(7, 'de', '{\"welcome\":\"Welcome\",\"hello\":\"Hello\"}', '2023-10-02 23:52:26', '2023-10-02 23:52:26'),
(8, 'ar', '{\"welcome\":\"Welcome\",\"hello\":\"Hello\"}', '2023-10-02 23:52:26', '2023-10-02 23:52:26');

-- --------------------------------------------------------

--
-- Table structure for table `manual_payments`
--

CREATE TABLE `manual_payments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `type` enum('bank_payment','cash_payment','check_payment','custom_payment') NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `media`
--

CREATE TABLE `media` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL,
  `uuid` char(36) DEFAULT NULL,
  `collection_name` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `file_name` varchar(255) NOT NULL,
  `mime_type` varchar(255) DEFAULT NULL,
  `disk` varchar(255) NOT NULL,
  `conversions_disk` varchar(255) DEFAULT NULL,
  `size` bigint(20) UNSIGNED NOT NULL,
  `manipulations` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`manipulations`)),
  `custom_properties` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`custom_properties`)),
  `generated_conversions` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`generated_conversions`)),
  `responsive_images` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`responsive_images`)),
  `order_column` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `menu_settings`
--

CREATE TABLE `menu_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `url` varchar(255) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `default` tinyint(1) NOT NULL DEFAULT 0,
  `for` text DEFAULT NULL,
  `order` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `menu_settings`
--

INSERT INTO `menu_settings` (`id`, `url`, `status`, `default`, `for`, `order`, `created_at`, `updated_at`) VALUES
(1, '/', 1, 1, '[\"public\",\"employee\",\"candidate\"]', 0, '2023-10-02 23:52:01', '2023-10-02 23:52:01'),
(2, '/jobs', 1, 1, '[\"public\",\"candidate\"]', 1, '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(3, '/candidates', 1, 1, '[\"public\",\"employee\"]', 2, '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(4, '/employers', 1, 1, '[\"public\",\"candidate\"]', 3, '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(5, '/posts', 1, 1, '[\"public\"]', 4, '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(6, '/plans', 1, 1, '[\"public\",\"employee\"]', 5, '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(7, '/company/dashboard', 1, 1, '[\"employee\"]', 6, '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(8, '/company/my-jobs', 1, 1, '[\"employee\"]', 7, '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(9, '/candidate/dashboard', 1, 1, '[\"candidate\"]', 8, '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(10, '/candidate/job/alerts', 1, 1, '[\"candidate\"]', 9, '2023-10-02 23:52:02', '2023-10-02 23:52:02');

-- --------------------------------------------------------

--
-- Table structure for table `menu_settings_translations`
--

CREATE TABLE `menu_settings_translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `menu_settings_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `locale` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `menu_settings_translations`
--

INSERT INTO `menu_settings_translations` (`id`, `menu_settings_id`, `title`, `locale`, `created_at`, `updated_at`) VALUES
(1, 1, 'Home', 'en', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(2, 1, 'হোম', 'bn', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(3, 1, 'घर', 'hi', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(4, 1, 'Maison', 'fr', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(5, 1, 'Hogar', 'es', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(6, 1, 'Rumah', 'id', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(7, 1, 'Heim', 'de', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(8, 1, 'بيت', 'ar', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(9, 2, 'Find Job', 'en', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(10, 2, 'চাকরী খোজা', 'bn', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(11, 2, 'नौकरी ढूंढो', 'hi', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(12, 2, 'Trouver Un Emploi', 'fr', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(13, 2, 'Encuentra Trabajo', 'es', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(14, 2, 'Mencari Pekerjaan', 'id', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(15, 2, 'Job Finden', 'de', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(16, 2, 'ابحث عن وظيفة', 'ar', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(17, 3, 'Candidates', 'en', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(18, 3, 'প্রার্থী', 'bn', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(19, 3, 'उम्मीदवार', 'hi', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(20, 3, 'Candidates', 'fr', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(21, 3, 'Candidates', 'es', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(22, 3, 'Kandidat', 'id', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(23, 3, 'Kandidatinnen', 'de', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(24, 3, 'مرشحين', 'ar', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(25, 4, 'Companies', 'en', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(26, 4, 'কোম্পানিগুলো', 'bn', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(27, 4, 'कंपनियों', 'hi', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(28, 4, 'Entreprises', 'fr', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(29, 4, 'Compañías', 'es', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(30, 4, 'Perusahaan', 'id', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(31, 4, 'Firmen', 'de', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(32, 4, 'شركات', 'ar', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(33, 5, 'Blog', 'en', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(34, 5, 'ব্লগ', 'bn', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(35, 5, 'ब्लॉग', 'hi', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(36, 5, 'Blog', 'fr', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(37, 5, 'Blog', 'es', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(38, 5, 'Blog', 'id', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(39, 5, 'Blog', 'de', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(40, 5, 'مدونة', 'ar', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(41, 6, 'Pricing', 'en', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(42, 6, 'মূল্য নির্ধারণ', 'bn', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(43, 6, 'मूल्य निर्धारण', 'hi', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(44, 6, 'Tarifs', 'fr', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(45, 6, 'Precios', 'es', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(46, 6, 'Harga', 'id', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(47, 6, 'Preisgestaltung', 'de', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(48, 6, 'التسعير', 'ar', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(49, 7, 'Dashboard', 'en', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(50, 7, 'ড্যাশবোর্ড', 'bn', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(51, 7, 'डैशबोर्ड', 'hi', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(52, 7, 'Tableau De Bord', 'fr', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(53, 7, 'Panel', 'es', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(54, 7, 'Dasbor', 'id', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(55, 7, 'Armaturenbrett', 'de', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(56, 7, 'لوحة القيادة', 'ar', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(57, 8, 'My Job', 'en', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(58, 8, 'আমার কাজ', 'bn', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(59, 8, 'मेरी नौकरी', 'hi', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(60, 8, 'Mon Boulot', 'fr', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(61, 8, 'Mi Trabajo', 'es', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(62, 8, 'Pekerjaan saya', 'id', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(63, 8, 'Mein Job', 'de', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(64, 8, 'عملي', 'ar', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(65, 9, 'Dashboard', 'en', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(66, 9, 'ড্যাশবোর্ড', 'bn', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(67, 9, 'डैशबोर्ड', 'hi', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(68, 9, 'Tableau De Bord', 'fr', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(69, 9, 'Panel', 'es', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(70, 9, 'Dasbor', 'id', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(71, 9, 'Armaturenbrett', 'de', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(72, 9, 'لوحة القيادة', 'ar', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(73, 10, 'Job Alert', 'en', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(74, 10, 'চাকরির সতর্কীকরণ', 'bn', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(75, 10, 'जॉब अलर्ट', 'hi', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(76, 10, 'Alerte D\'emploi', 'fr', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(77, 10, 'Alerta De Trabajo', 'es', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(78, 10, 'Pemberitahuan Pekerjaan', 'id', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(79, 10, 'Jobalarm', 'de', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(80, 10, 'حالة تأهب وظيفة', 'ar', '2023-10-02 23:52:02', '2023-10-02 23:52:02');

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
(1, '2014_10_12_100000_create_password_resets_table', 1),
(2, '2016_06_01_000001_create_oauth_auth_codes_table', 1),
(3, '2016_06_01_000002_create_oauth_access_tokens_table', 1),
(4, '2016_06_01_000003_create_oauth_refresh_tokens_table', 1),
(5, '2016_06_01_000004_create_oauth_clients_table', 1),
(6, '2016_06_01_000005_create_oauth_personal_access_clients_table', 1),
(7, '2019_08_19_000000_create_failed_jobs_table', 1),
(8, '2020_11_12_184107_create_permission_tables', 1),
(9, '2020_12_23_122556_create_contacts_table', 1),
(10, '2021_02_18_112239_create_admins_table', 1),
(11, '2021_07_14_154223_create_users_table', 1),
(12, '2021_08_23_115402_create_settings_table', 1),
(13, '2021_08_25_061331_create_languages_table', 1),
(14, '2021_12_14_142236_create_emails_table', 1),
(15, '2021_12_17_110211_create_testimonials_table', 1),
(16, '2021_12_19_152529_create_faq_categories_table', 1),
(17, '2021_12_21_105713_create_faqs_table', 1),
(18, '2022_01_25_131111_add_fields_to_settings_table', 1),
(19, '2022_01_26_091457_add_social_login_fields_to_users_table', 1),
(20, '2022_01_27_044638_create_experiences_table', 1),
(21, '2022_01_27_044649_create_education_table', 1),
(22, '2022_01_27_055733_create_job_types_table', 1),
(23, '2022_01_27_060057_create_salary_types_table', 1),
(24, '2022_01_27_081546_create_organization_types_table', 1),
(25, '2022_01_27_095019_create_team_sizes_table', 1),
(26, '2022_01_27_101204_create_nationalities_table', 1),
(27, '2022_01_27_121442_create_countries_table', 1),
(28, '2022_01_28_030131_create_industry_types_table', 1),
(29, '2022_01_28_030802_create_professions_table', 1),
(30, '2022_01_28_033627_create_job_roles_table', 1),
(31, '2022_01_29_110746_create_companies_table', 1),
(32, '2022_01_29_120010_create_job_categories_table', 1),
(33, '2022_01_29_120020_create_candidates_table', 1),
(34, '2022_01_29_133751_create_jobs_table', 1),
(35, '2022_01_30_051177_create_post_categories_table', 1),
(36, '2022_01_30_051199_create_posts_table', 1),
(37, '2022_02_09_154506_create_company_bookmark_categories_table', 1),
(38, '2022_02_10_154506_create_bookmark_company_table', 1),
(39, '2022_02_10_160813_create_bookmark_candidate_job_table', 1),
(40, '2022_02_10_160821_create_bookmark_candidate_company_table', 1),
(41, '2022_02_10_161917_create_social_links_table', 1),
(42, '2022_02_10_162218_create_contact_infos_table', 1),
(43, '2022_02_19_141812_create_plans_table', 1),
(44, '2022_02_22_114329_create_post_comments_table', 1),
(45, '2022_02_22_183128_create_application_groups_table', 1),
(46, '2022_02_22_183129_create_applied_jobs_table', 1),
(47, '2022_03_01_213343_create_website_settings_table', 1),
(48, '2022_03_05_125615_create_currencies_table', 1),
(49, '2022_03_05_145248_create_abouts_table', 1),
(50, '2022_03_05_181737_create_our_missions_table', 1),
(51, '2022_03_08_110106_create_notifications_table', 1),
(52, '2022_03_10_110704_create_cms_table', 1),
(53, '2022_03_13_143318_create_payment_settings_table', 1),
(54, '2022_03_13_162626_create_user_plans_table', 1),
(55, '2022_03_13_193937_create_orders_table', 1),
(56, '2022_03_13_204812_create_earnings_table', 1),
(57, '2022_03_15_100012_create_terms_categories_table', 1),
(58, '2022_03_24_045305_create_seos_table', 1),
(59, '2022_03_26_130136_create_queue_jobs_table', 1),
(60, '2022_03_28_093629_add_socialite_column_to_users_table', 1),
(61, '2022_03_28_123603_create_theme_settings_table', 1),
(62, '2022_03_29_100616_create_timezones_table', 1),
(63, '2022_03_29_121851_create_admin_searches_table', 1),
(64, '2022_03_30_082959_create_cookies_table', 1),
(65, '2022_04_25_132657_create_setup_guides_table', 1),
(66, '2022_04_27_090501_create_bookmark_company_category_table', 1),
(67, '2022_04_30_041155_create_company_applied_job_rejected_table', 1),
(68, '2022_04_30_043011_create_company_applied_job_shortlist_table', 1),
(69, '2022_06_18_031525_add_full_address_to_candidates_table', 1),
(70, '2022_06_18_031525_add_full_address_to_companies_table', 1),
(71, '2022_06_18_031525_add_full_address_to_jobs_table', 1),
(72, '2022_06_27_050337_add_map_to_settings_table', 1),
(73, '2022_07_19_062856_create_manual_payments_table', 1),
(74, '2022_07_20_033046_add_manual_payment_id_to_earnings_table', 1),
(75, '2022_07_23_044852_add_transaction_id_to_earnings_table', 1),
(76, '2022_08_02_103529_create_candidate_resumes_table', 1),
(77, '2022_08_03_061932_add_fields_to_applied_jobs_table', 1),
(78, '2022_08_29_035902_add_employer_activation_field_to_settings_table', 1),
(79, '2022_08_29_063449_remove_some_columns_from_cms_table', 1),
(80, '2022_08_29_090125_create_cms_contents_table', 1),
(81, '2022_08_30_115827_remove_add_settings_table', 1),
(82, '2022_09_06_052408_create_skills_table', 1),
(83, '2022_09_06_052409_create_candidate_languages_table', 1),
(84, '2022_09_06_053034_create_candidate_skill_table', 1),
(85, '2022_09_06_053045_create_candidate_language_table', 1),
(86, '2022_10_16_063305_add_language_field_to_faqs_tables', 1),
(87, '2022_10_16_063328_add_language_field_to_testimonials_tables', 1),
(88, '2022_10_16_071227_add_available_status_fields_to_candidates_table', 1),
(89, '2022_10_16_100636_add_payperjob_field_to_settings_table', 1),
(90, '2022_10_17_024137_add_plan_id_field_to_earnings_table', 1),
(91, '2022_11_07_091932_add_candidate_account_auto_activation_to_settings_table', 1),
(92, '2022_11_09_040558_create_seo_page_contents_table', 1),
(93, '2022_11_11_085423_add_leaflet_map_field_to_settings_table', 1),
(94, '2022_11_12_060938_create_candidate_experiences_table', 1),
(95, '2022_11_12_091250_create_candidate_education_table', 1),
(96, '2022_11_15_095541_add_profile_limitaion_field_to_plans_table', 1),
(97, '2022_11_15_102325_add_profile_limitaion_field_to_user_plans_table', 1),
(98, '2022_11_17_083919_add_job_auto_approve_columns_to_settings', 1),
(99, '2022_11_17_090506_add_job_edited_columns_to_jobs', 1),
(100, '2022_11_18_032938_create_benefits_table', 1),
(101, '2022_11_18_032939_create_tags_table', 1),
(102, '2022_11_18_032940_create_job_benefit_table', 1),
(103, '2022_11_18_032941_create_job_tag_table', 1),
(104, '2022_11_23_104905_add_delete_columns_to_seos_table', 1),
(105, '2022_12_20_094532_change_salary_column_to_jobs_table', 1),
(106, '2022_12_20_102724_add_currency_switcher_field_to_settings_table', 1),
(107, '2022_12_23_104503_create_candidate_language_permission_table', 1),
(108, '2022_12_25_062232_add_highlight_features_job_duration_to_settings_table', 1),
(109, '2022_12_25_062645_add_highlight_featured_job_duration_field_to_jobs_table', 1),
(110, '2022_12_25_110928_create_benefit_permission_seeder_table', 1),
(111, '2022_12_26_082221_create_candidate_cv_views_table', 1),
(112, '2023_02_03_103051_add_currently_working_field_to_candidate_experiences_table', 1),
(113, '2023_02_06_112504_create_industry_type_translations_table', 1),
(114, '2023_02_07_034518_create_benefit_translations_table', 1),
(115, '2023_02_07_034909_create_profession_translations_table', 1),
(116, '2023_02_07_035108_create_skill_translations_table', 1),
(117, '2023_02_07_040101_create_job_role_translations_table', 1),
(118, '2023_02_07_095642_create_job_category_translations_table', 1),
(119, '2023_02_10_043825_add_fields_to_jobs_table', 1),
(120, '2023_02_10_053823_add_refund_page_column_to_cms_table', 1),
(121, '2023_02_13_093723_create_email_templates_table', 1),
(122, '2023_02_15_052022_remove_nationality_field_from_companies_table', 1),
(123, '2023_02_15_052100_remove_nationality_field_from_candidates_table', 1),
(124, '2023_02_16_085939_add_deadline_expiration_limit_to_settings_table', 1),
(125, '2023_02_17_022353_create_tags_crud_permission_table', 1),
(126, '2023_02_20_045609_create_tag_translations_table', 1),
(127, '2023_02_20_082840_add_show_popular_list_column_into_tags_table', 1),
(128, '2023_03_27_040314_create_verification_codes_table', 1),
(129, '2023_05_08_103421_add_field_to_candidates_table', 1),
(130, '2023_05_08_103951_add_fields_to_candidates_table', 1),
(131, '2023_05_10_045052_create_candidate_job_alerts_table', 1),
(132, '2023_05_12_012531_add_locale_field_to_posts_table', 1),
(133, '2023_05_12_083513_add_company_id_field_to_benefits_table', 1),
(134, '2023_05_24_012856_create_organization_type_translations_table', 1),
(135, '2023_05_24_064631_add_exact_location_field_to_jobs_table', 1),
(136, '2023_05_24_111237_add_exact_location_field_to_companies_table', 1),
(137, '2023_05_24_111306_add_exact_location_field_to_candidates_table', 1),
(138, '2023_07_12_054618_create_menu_settings_table', 1),
(139, '2023_07_12_061924_store_menu_settings_permission_table', 1),
(140, '2023_07_17_061226_create_menu_settings_translations_table', 1),
(141, '2023_07_17_123311_update__add_map_to_settings_table', 1),
(142, '2023_07_18_071238_remove_fields_from_cookies_table', 1),
(143, '2023_07_19_035849_remove_map_box_from_enum_list_for_settings_table', 1),
(144, '2023_07_19_063150_store_menu_settings_data_table', 1),
(145, '2023_07_23_061220_create_plan_descriptions_table', 1),
(146, '2023_07_24_090807_remove_field_from_cms_table', 1),
(147, '2023_07_27_014537_create_job_skills_table', 1),
(148, '2023_08_01_101505_add_company_id_nullable_in_jobs_table', 1),
(149, '2023_08_01_112923_add_slug_to_job_categories_table', 1),
(150, '2023_08_02_030340_add_is_verified_column_in_companies_table', 1),
(151, '2023_08_07_054149_create_media_table', 1),
(152, '2023_08_10_032122_seed_job_categories_data_table', 1),
(153, '2023_08_11_021109_create_company_questions_table', 1),
(154, '2023_08_11_090656_create_company_question_job_table', 1),
(155, '2023_08_14_063056_add_answers_column_to_applied_jobs', 1),
(156, '2023_08_18_031419_add_profile_verify_column_in_plans_table', 1),
(157, '2023_08_22_093708_add_question_feature_enable_to_companies_table', 1),
(158, '2023_08_31_094716_add_additional_skills', 1),
(159, '2023_09_01_035037_create_language_data_table', 1),
(160, '2023_10_02_041618_add_rate_to_currencies_table', 1);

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
(1, 'App\\Models\\Admin', 1);

-- --------------------------------------------------------

--
-- Table structure for table `nationalities`
--

CREATE TABLE `nationalities` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` char(36) NOT NULL,
  `type` varchar(255) NOT NULL,
  `notifiable_type` varchar(255) NOT NULL,
  `notifiable_id` bigint(20) UNSIGNED NOT NULL,
  `data` text NOT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `oauth_access_tokens`
--

CREATE TABLE `oauth_access_tokens` (
  `id` varchar(100) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `client_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `scopes` text DEFAULT NULL,
  `revoked` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `expires_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `oauth_auth_codes`
--

CREATE TABLE `oauth_auth_codes` (
  `id` varchar(100) NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `client_id` bigint(20) UNSIGNED NOT NULL,
  `scopes` text DEFAULT NULL,
  `revoked` tinyint(1) NOT NULL,
  `expires_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `oauth_clients`
--

CREATE TABLE `oauth_clients` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `secret` varchar(100) DEFAULT NULL,
  `provider` varchar(255) DEFAULT NULL,
  `redirect` text NOT NULL,
  `personal_access_client` tinyint(1) NOT NULL,
  `password_client` tinyint(1) NOT NULL,
  `revoked` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `oauth_personal_access_clients`
--

CREATE TABLE `oauth_personal_access_clients` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `client_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `oauth_refresh_tokens`
--

CREATE TABLE `oauth_refresh_tokens` (
  `id` varchar(100) NOT NULL,
  `access_token_id` varchar(100) NOT NULL,
  `revoked` tinyint(1) NOT NULL,
  `expires_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(255) NOT NULL,
  `amount` double(8,2) NOT NULL,
  `address` text NOT NULL,
  `status` varchar(255) NOT NULL,
  `transaction_id` varchar(255) NOT NULL,
  `plan_id` int(11) NOT NULL,
  `currency` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `organization_types`
--

CREATE TABLE `organization_types` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `organization_types`
--

INSERT INTO `organization_types` (`id`, `created_at`, `updated_at`) VALUES
(1, '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(2, '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(3, '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(4, '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(5, '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(6, '2023-10-02 23:52:31', '2023-10-02 23:52:31');

-- --------------------------------------------------------

--
-- Table structure for table `organization_type_translations`
--

CREATE TABLE `organization_type_translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `organization_type_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `locale` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `organization_type_translations`
--

INSERT INTO `organization_type_translations` (`id`, `organization_type_id`, `name`, `locale`, `created_at`, `updated_at`) VALUES
(1, 1, 'Government', 'en', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(2, 2, 'Semi Government', 'en', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(3, 3, 'Public', 'en', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(4, 4, 'Private', 'en', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(5, 5, 'NGO', 'en', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(6, 6, 'International Agencies', 'en', '2023-10-02 23:52:31', '2023-10-02 23:52:31');

-- --------------------------------------------------------

--
-- Table structure for table `our_missions`
--

CREATE TABLE `our_missions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `mission_image` varchar(255) NOT NULL DEFAULT 'frontend/assets/images/banner/about-banner-5.png',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payment_settings`
--

CREATE TABLE `payment_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `paypal` tinyint(1) NOT NULL DEFAULT 1,
  `paypal_live_mode` tinyint(1) NOT NULL DEFAULT 0,
  `stripe` tinyint(1) NOT NULL DEFAULT 1,
  `razorpay` tinyint(1) NOT NULL DEFAULT 1,
  `paystack` tinyint(1) NOT NULL DEFAULT 1,
  `ssl_commerz` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payment_settings`
--

INSERT INTO `payment_settings` (`id`, `paypal`, `paypal_live_mode`, `stripe`, `razorpay`, `paystack`, `ssl_commerz`, `created_at`, `updated_at`) VALUES
(1, 1, 0, 1, 1, 1, 1, '2023-10-02 23:52:26', '2023-10-02 23:52:26');

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `group_name` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `guard_name`, `group_name`, `created_at`, `updated_at`) VALUES
(1, 'admin.create', 'admin', 'admin', '2023-10-02 23:51:54', '2023-10-02 23:51:54'),
(2, 'admin.view', 'admin', 'admin', '2023-10-02 23:51:54', '2023-10-02 23:51:54'),
(3, 'admin.edit', 'admin', 'admin', '2023-10-02 23:51:54', '2023-10-02 23:51:54'),
(4, 'admin.delete', 'admin', 'admin', '2023-10-02 23:51:54', '2023-10-02 23:51:54'),
(5, 'order.view', 'admin', 'order', '2023-10-02 23:51:54', '2023-10-02 23:51:54'),
(6, 'order.download', 'admin', 'order', '2023-10-02 23:51:54', '2023-10-02 23:51:54'),
(7, 'company.create', 'admin', 'company', '2023-10-02 23:51:54', '2023-10-02 23:51:54'),
(8, 'company.view', 'admin', 'company', '2023-10-02 23:51:54', '2023-10-02 23:51:54'),
(9, 'company.update', 'admin', 'company', '2023-10-02 23:51:54', '2023-10-02 23:51:54'),
(10, 'company.delete', 'admin', 'company', '2023-10-02 23:51:54', '2023-10-02 23:51:54'),
(11, 'map.create', 'admin', 'map', '2023-10-02 23:51:54', '2023-10-02 23:51:54'),
(12, 'map.view', 'admin', 'map', '2023-10-02 23:51:54', '2023-10-02 23:51:54'),
(13, 'map.update', 'admin', 'map', '2023-10-02 23:51:54', '2023-10-02 23:51:54'),
(14, 'map.delete', 'admin', 'map', '2023-10-02 23:51:54', '2023-10-02 23:51:54'),
(15, 'candidate.create', 'admin', 'candidate', '2023-10-02 23:51:55', '2023-10-02 23:51:55'),
(16, 'candidate.view', 'admin', 'candidate', '2023-10-02 23:51:55', '2023-10-02 23:51:55'),
(17, 'candidate.update', 'admin', 'candidate', '2023-10-02 23:51:55', '2023-10-02 23:51:55'),
(18, 'candidate.delete', 'admin', 'candidate', '2023-10-02 23:51:55', '2023-10-02 23:51:55'),
(19, 'job.create', 'admin', 'job', '2023-10-02 23:51:55', '2023-10-02 23:51:55'),
(20, 'job.view', 'admin', 'job', '2023-10-02 23:51:55', '2023-10-02 23:51:55'),
(21, 'job.update', 'admin', 'job', '2023-10-02 23:51:55', '2023-10-02 23:51:55'),
(22, 'job.delete', 'admin', 'job', '2023-10-02 23:51:55', '2023-10-02 23:51:55'),
(23, 'job_category.create', 'admin', 'job_category', '2023-10-02 23:51:55', '2023-10-02 23:51:55'),
(24, 'job_category.view', 'admin', 'job_category', '2023-10-02 23:51:55', '2023-10-02 23:51:55'),
(25, 'job_category.update', 'admin', 'job_category', '2023-10-02 23:51:55', '2023-10-02 23:51:55'),
(26, 'job_category.delete', 'admin', 'job_category', '2023-10-02 23:51:55', '2023-10-02 23:51:55'),
(27, 'job_role.view', 'admin', 'job_role', '2023-10-02 23:51:55', '2023-10-02 23:51:55'),
(28, 'job_role.create', 'admin', 'job_role', '2023-10-02 23:51:55', '2023-10-02 23:51:55'),
(29, 'job_role.update', 'admin', 'job_role', '2023-10-02 23:51:55', '2023-10-02 23:51:55'),
(30, 'job_role.delete', 'admin', 'job_role', '2023-10-02 23:51:55', '2023-10-02 23:51:55'),
(31, 'plan.create', 'admin', 'price_plan', '2023-10-02 23:51:55', '2023-10-02 23:51:55'),
(32, 'plan.view', 'admin', 'price_plan', '2023-10-02 23:51:55', '2023-10-02 23:51:55'),
(33, 'plan.update', 'admin', 'price_plan', '2023-10-02 23:51:55', '2023-10-02 23:51:55'),
(34, 'plan.delete', 'admin', 'price_plan', '2023-10-02 23:51:55', '2023-10-02 23:51:55'),
(35, 'industry_types.create', 'admin', 'attributes', '2023-10-02 23:51:55', '2023-10-02 23:51:55'),
(36, 'industry_types.view', 'admin', 'attributes', '2023-10-02 23:51:55', '2023-10-02 23:51:55'),
(37, 'industry_types.update', 'admin', 'attributes', '2023-10-02 23:51:55', '2023-10-02 23:51:55'),
(38, 'industry_types.delete', 'admin', 'attributes', '2023-10-02 23:51:55', '2023-10-02 23:51:55'),
(39, 'professions.create', 'admin', 'attributes', '2023-10-02 23:51:55', '2023-10-02 23:51:55'),
(40, 'professions.view', 'admin', 'attributes', '2023-10-02 23:51:55', '2023-10-02 23:51:55'),
(41, 'professions.update', 'admin', 'attributes', '2023-10-02 23:51:55', '2023-10-02 23:51:55'),
(42, 'professions.delete', 'admin', 'attributes', '2023-10-02 23:51:55', '2023-10-02 23:51:55'),
(43, 'skills.create', 'admin', 'attributes', '2023-10-02 23:51:55', '2023-10-02 23:51:55'),
(44, 'skills.view', 'admin', 'attributes', '2023-10-02 23:51:55', '2023-10-02 23:51:55'),
(45, 'skills.update', 'admin', 'attributes', '2023-10-02 23:51:55', '2023-10-02 23:51:55'),
(46, 'skills.delete', 'admin', 'attributes', '2023-10-02 23:51:55', '2023-10-02 23:51:55'),
(47, 'post.create', 'admin', 'blog', '2023-10-02 23:51:55', '2023-10-02 23:51:55'),
(48, 'post.view', 'admin', 'blog', '2023-10-02 23:51:55', '2023-10-02 23:51:55'),
(49, 'post.update', 'admin', 'blog', '2023-10-02 23:51:55', '2023-10-02 23:51:55'),
(50, 'post.delete', 'admin', 'blog', '2023-10-02 23:51:55', '2023-10-02 23:51:55'),
(51, 'country.create', 'admin', 'location', '2023-10-02 23:51:55', '2023-10-02 23:51:55'),
(52, 'country.view', 'admin', 'location', '2023-10-02 23:51:55', '2023-10-02 23:51:55'),
(53, 'country.update', 'admin', 'location', '2023-10-02 23:51:55', '2023-10-02 23:51:55'),
(54, 'country.delete', 'admin', 'location', '2023-10-02 23:51:55', '2023-10-02 23:51:55'),
(55, 'state.create', 'admin', 'location', '2023-10-02 23:51:55', '2023-10-02 23:51:55'),
(56, 'state.view', 'admin', 'location', '2023-10-02 23:51:55', '2023-10-02 23:51:55'),
(57, 'state.update', 'admin', 'location', '2023-10-02 23:51:55', '2023-10-02 23:51:55'),
(58, 'state.delete', 'admin', 'location', '2023-10-02 23:51:55', '2023-10-02 23:51:55'),
(59, 'city.create', 'admin', 'location', '2023-10-02 23:51:56', '2023-10-02 23:51:56'),
(60, 'city.view', 'admin', 'location', '2023-10-02 23:51:56', '2023-10-02 23:51:56'),
(61, 'city.update', 'admin', 'location', '2023-10-02 23:51:56', '2023-10-02 23:51:56'),
(62, 'city.delete', 'admin', 'location', '2023-10-02 23:51:56', '2023-10-02 23:51:56'),
(63, 'newsletter.view', 'admin', 'newsletter', '2023-10-02 23:51:56', '2023-10-02 23:51:56'),
(64, 'newsletter.sendmail', 'admin', 'newsletter', '2023-10-02 23:51:56', '2023-10-02 23:51:56'),
(65, 'newsletter.delete', 'admin', 'newsletter', '2023-10-02 23:51:56', '2023-10-02 23:51:56'),
(66, 'contact.view', 'admin', 'contact', '2023-10-02 23:51:56', '2023-10-02 23:51:56'),
(67, 'contact.delete', 'admin', 'contact', '2023-10-02 23:51:56', '2023-10-02 23:51:56'),
(68, 'testimonial.create', 'admin', 'testimonial', '2023-10-02 23:51:56', '2023-10-02 23:51:56'),
(69, 'testimonial.view', 'admin', 'testimonial', '2023-10-02 23:51:56', '2023-10-02 23:51:56'),
(70, 'testimonial.update', 'admin', 'testimonial', '2023-10-02 23:51:56', '2023-10-02 23:51:56'),
(71, 'testimonial.delete', 'admin', 'testimonial', '2023-10-02 23:51:56', '2023-10-02 23:51:56'),
(72, 'faq.create', 'admin', 'faq', '2023-10-02 23:51:56', '2023-10-02 23:51:56'),
(73, 'faq.view', 'admin', 'faq', '2023-10-02 23:51:56', '2023-10-02 23:51:56'),
(74, 'faq.update', 'admin', 'faq', '2023-10-02 23:51:56', '2023-10-02 23:51:56'),
(75, 'faq.delete', 'admin', 'faq', '2023-10-02 23:51:56', '2023-10-02 23:51:56'),
(76, 'role.create', 'admin', 'role', '2023-10-02 23:51:56', '2023-10-02 23:51:56'),
(77, 'role.view', 'admin', 'role', '2023-10-02 23:51:56', '2023-10-02 23:51:56'),
(78, 'role.edit', 'admin', 'role', '2023-10-02 23:51:56', '2023-10-02 23:51:56'),
(79, 'role.delete', 'admin', 'role', '2023-10-02 23:51:56', '2023-10-02 23:51:56'),
(80, 'setting.view', 'admin', 'settings', '2023-10-02 23:51:56', '2023-10-02 23:51:56'),
(81, 'setting.update', 'admin', 'settings', '2023-10-02 23:51:56', '2023-10-02 23:51:56'),
(82, 'candidate-language.create', 'admin', 'candidate-language', '2023-10-02 23:51:56', '2023-10-02 23:51:56'),
(83, 'candidate-language.view', 'admin', 'candidate-language', '2023-10-02 23:51:56', '2023-10-02 23:51:56'),
(84, 'candidate-language.update', 'admin', 'candidate-language', '2023-10-02 23:51:56', '2023-10-02 23:51:56'),
(85, 'candidate-language.delete', 'admin', 'candidate-language', '2023-10-02 23:51:56', '2023-10-02 23:51:56'),
(86, 'benefits.create', 'admin', 'attributes', '2023-10-02 23:51:56', '2023-10-02 23:51:56'),
(87, 'benefits.view', 'admin', 'attributes', '2023-10-02 23:51:56', '2023-10-02 23:51:56'),
(88, 'benefits.update', 'admin', 'attributes', '2023-10-02 23:51:57', '2023-10-02 23:51:57'),
(89, 'benefits.delete', 'admin', 'attributes', '2023-10-02 23:51:57', '2023-10-02 23:51:57'),
(90, 'tags.create', 'admin', 'attributes', '2023-10-02 23:51:59', '2023-10-02 23:51:59'),
(91, 'tags.view', 'admin', 'attributes', '2023-10-02 23:51:59', '2023-10-02 23:51:59'),
(92, 'tags.update', 'admin', 'attributes', '2023-10-02 23:51:59', '2023-10-02 23:51:59'),
(93, 'tags.delete', 'admin', 'attributes', '2023-10-02 23:51:59', '2023-10-02 23:51:59'),
(94, 'menu-setting.index', 'admin', 'menu-setting', '2023-10-02 23:52:01', '2023-10-02 23:52:01'),
(95, 'menu-setting.create', 'admin', 'menu-setting', '2023-10-02 23:52:01', '2023-10-02 23:52:01'),
(96, 'menu-setting.update', 'admin', 'menu-setting', '2023-10-02 23:52:01', '2023-10-02 23:52:01'),
(97, 'menu-setting.delete', 'admin', 'menu-setting', '2023-10-02 23:52:01', '2023-10-02 23:52:01');

-- --------------------------------------------------------

--
-- Table structure for table `plans`
--

CREATE TABLE `plans` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `label` varchar(255) NOT NULL,
  `price` double(8,2) NOT NULL,
  `job_limit` int(11) NOT NULL,
  `featured_job_limit` int(11) NOT NULL,
  `highlight_job_limit` int(11) NOT NULL,
  `candidate_cv_view_limit` int(11) NOT NULL DEFAULT 0,
  `recommended` tinyint(1) NOT NULL DEFAULT 0,
  `frontend_show` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `candidate_cv_view_limitation` enum('unlimited','limited') NOT NULL DEFAULT 'limited',
  `profile_verify` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `plans`
--

INSERT INTO `plans` (`id`, `label`, `price`, `job_limit`, `featured_job_limit`, `highlight_job_limit`, `candidate_cv_view_limit`, `recommended`, `frontend_show`, `created_at`, `updated_at`, `candidate_cv_view_limitation`, `profile_verify`) VALUES
(1, 'Free Plan', 0.00, 1, 1, 1, 3, 0, 1, '2023-10-02 23:52:02', '2023-10-02 23:52:02', 'limited', 0),
(2, 'Basic Plan', 20.00, 5, 3, 2, 10, 0, 1, '2023-10-02 23:52:02', '2023-10-02 23:52:02', 'limited', 0),
(3, 'Standard Plan', 50.00, 20, 8, 4, 20, 1, 1, '2023-10-02 23:52:02', '2023-10-02 23:52:02', 'limited', 0),
(4, 'Trial', 0.00, 1, 1, 1, 5, 0, 0, '2023-10-02 23:52:29', '2023-10-02 23:52:29', 'limited', 0);

-- --------------------------------------------------------

--
-- Table structure for table `plan_descriptions`
--

CREATE TABLE `plan_descriptions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `plan_id` bigint(20) UNSIGNED NOT NULL,
  `locale` varchar(4) NOT NULL,
  `description` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `plan_descriptions`
--

INSERT INTO `plan_descriptions` (`id`, `plan_id`, `locale`, `description`, `created_at`, `updated_at`) VALUES
(1, 1, 'en', 'Company Essentials at No Cost: Boost Your Business', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(2, 2, 'en', 'Foundational Solutions: Propel Your Company Forward', '2023-10-02 23:52:02', '2023-10-02 23:52:02'),
(3, 3, 'en', 'Premium Growth Tools: Accelerate Your Business Success', '2023-10-02 23:52:02', '2023-10-02 23:52:02');

-- --------------------------------------------------------

--
-- Table structure for table `posts`
--

CREATE TABLE `posts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `author_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `locale` varchar(255) NOT NULL DEFAULT 'en',
  `image` varchar(255) DEFAULT NULL,
  `short_description` text NOT NULL,
  `description` longtext NOT NULL,
  `status` enum('draft','published') NOT NULL DEFAULT 'published',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `post_categories`
--

CREATE TABLE `post_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `post_comments`
--

CREATE TABLE `post_comments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `author_id` bigint(20) UNSIGNED NOT NULL,
  `post_id` bigint(20) UNSIGNED NOT NULL,
  `parent_id` int(10) UNSIGNED DEFAULT NULL,
  `body` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `professions`
--

CREATE TABLE `professions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `professions`
--

INSERT INTO `professions` (`id`, `created_at`, `updated_at`) VALUES
(1, '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(2, '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(3, '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(4, '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(5, '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(6, '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(7, '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(8, '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(9, '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(10, '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(11, '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(12, '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(13, '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(14, '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(15, '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(16, '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(17, '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(18, '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(19, '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(20, '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(21, '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(22, '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(23, '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(24, '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(25, '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(26, '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(27, '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(28, '2023-10-02 23:52:30', '2023-10-02 23:52:30');

-- --------------------------------------------------------

--
-- Table structure for table `profession_translations`
--

CREATE TABLE `profession_translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `profession_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `locale` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `profession_translations`
--

INSERT INTO `profession_translations` (`id`, `profession_id`, `name`, `locale`, `created_at`, `updated_at`) VALUES
(1, 1, 'Physician', 'en', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(2, 2, 'Engineer', 'en', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(3, 3, 'Chef', 'en', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(4, 4, 'Lawyer', 'en', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(5, 5, 'Designer', 'en', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(6, 6, 'Labourer', 'en', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(7, 7, 'Dentist', 'en', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(8, 8, 'Accountant', 'en', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(9, 9, 'Dental Hygienist', 'en', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(10, 10, 'Actor', 'en', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(11, 11, 'Electrician', 'en', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(12, 12, 'Software Developer', 'en', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(13, 13, 'Pharmacist', 'en', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(14, 14, 'Technician', 'en', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(15, 15, 'Artist', 'en', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(16, 16, 'Teacher', 'en', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(17, 17, 'Journalist', 'en', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(18, 18, 'Cashier', 'en', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(19, 19, 'Secretary', 'en', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(20, 20, 'Scientist', 'en', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(21, 21, 'Soldier', 'en', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(22, 22, 'Gardener', 'en', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(23, 23, 'Farmer', 'en', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(24, 24, 'Librarian', 'en', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(25, 25, 'Driver', 'en', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(26, 26, 'Fishermen', 'en', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(27, 27, 'Police Officer ', 'en', '2023-10-02 23:52:30', '2023-10-02 23:52:30'),
(28, 28, 'Tailor', 'en', '2023-10-02 23:52:30', '2023-10-02 23:52:30');

-- --------------------------------------------------------

--
-- Table structure for table `queue_jobs`
--

CREATE TABLE `queue_jobs` (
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
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'superadmin', 'admin', '2023-10-02 23:51:54', '2023-10-02 23:51:54');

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
(97, 1);

-- --------------------------------------------------------

--
-- Table structure for table `salary_types`
--

CREATE TABLE `salary_types` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `salary_types`
--

INSERT INTO `salary_types` (`id`, `name`, `slug`, `created_at`, `updated_at`) VALUES
(1, 'Monthly', 'monthly', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(2, 'Project Basis', 'project-basis', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(3, 'Hourly', 'hourly', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(4, 'Yearly', 'yearly', '2023-10-02 23:52:31', '2023-10-02 23:52:31');

-- --------------------------------------------------------

--
-- Table structure for table `seos`
--

CREATE TABLE `seos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `page_slug` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `seos`
--

INSERT INTO `seos` (`id`, `page_slug`, `created_at`, `updated_at`) VALUES
(1, 'home', '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(2, 'jobs', '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(3, 'job-details', '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(4, 'candidates', '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(5, 'candidate-details', '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(6, 'company', '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(7, 'company-details', '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(8, 'blog', '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(9, 'post-details', '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(10, 'pricing', '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(11, 'login', '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(12, 'register', '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(13, 'about', '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(14, 'contact', '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(15, 'faq', '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(16, 'terms-condition', '2023-10-02 23:52:29', '2023-10-02 23:52:29');

-- --------------------------------------------------------

--
-- Table structure for table `seo_page_contents`
--

CREATE TABLE `seo_page_contents` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `page_id` bigint(20) UNSIGNED NOT NULL,
  `language_code` varchar(255) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `seo_page_contents`
--

INSERT INTO `seo_page_contents` (`id`, `page_id`, `language_code`, `title`, `description`, `image`, `created_at`, `updated_at`) VALUES
(1, 1, 'en', 'Welcome To Jobpilot', 'Jobpilot is job portal laravel script designed to create, manage and publish jobs posts. Companies can create their profile and publish jobs posts. Candidate can apply job posts.', 'frontend/assets/images/jobpilot.png', '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(2, 2, 'en', 'Jobs', 'Jobpilot is job portal laravel script designed to create, manage and publish jobs posts. Companies can create their profile and publish jobs posts. Candidate can apply job posts.', 'frontend/assets/images/jobpilot.png', '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(3, 3, 'en', 'Job Details', 'Jobpilot is job portal laravel script designed to create, manage and publish jobs posts. Companies can create their profile and publish jobs posts. Candidate can apply job posts.', 'frontend/assets/images/jobpilot.png', '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(4, 4, 'en', 'Candidates', 'Jobpilot is job portal laravel script designed to create, manage and publish jobs posts. Companies can create their profile and publish jobs posts. Candidate can apply job posts.', 'frontend/assets/images/jobpilot.png', '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(5, 5, 'en', 'Candidate Details', 'Jobpilot is job portal laravel script designed to create, manage and publish jobs posts. Companies can create their profile and publish jobs posts. Candidate can apply job posts.', 'frontend/assets/images/jobpilot.png', '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(6, 6, 'en', 'Company', 'Jobpilot is job portal laravel script designed to create, manage and publish jobs posts. Companies can create their profile and publish jobs posts. Candidate can apply job posts.', 'frontend/assets/images/jobpilot.png', '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(7, 7, 'en', 'Company Details', 'Jobpilot is job portal laravel script designed to create, manage and publish jobs posts. Companies can create their profile and publish jobs posts. Candidate can apply job posts.', 'frontend/assets/images/jobpilot.png', '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(8, 8, 'en', 'Blog', 'Jobpilot is job portal laravel script designed to create, manage and publish jobs posts. Companies can create their profile and publish jobs posts. Candidate can apply job posts.', 'frontend/assets/images/jobpilot.png', '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(9, 9, 'en', 'Post Details', 'Jobpilot is job portal laravel script designed to create, manage and publish jobs posts. Companies can create their profile and publish jobs posts. Candidate can apply job posts.', 'frontend/assets/images/jobpilot.png', '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(10, 10, 'en', 'Pricing', 'Jobpilot is job portal laravel script designed to create, manage and publish jobs posts. Companies can create their profile and publish jobs posts. Candidate can apply job posts.', 'frontend/assets/images/jobpilot.png', '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(11, 11, 'en', 'Login', 'Jobpilot is job portal laravel script designed to create, manage and publish jobs posts. Companies can create their profile and publish jobs posts. Candidate can apply job posts.', 'frontend/assets/images/jobpilot.png', '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(12, 12, 'en', 'Register', 'Jobpilot is job portal laravel script designed to create, manage and publish jobs posts. Companies can create their profile and publish jobs posts. Candidate can apply job posts.', 'frontend/assets/images/jobpilot.png', '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(13, 13, 'en', 'About', 'Jobpilot is job portal laravel script designed to create, manage and publish jobs posts. Companies can create their profile and publish jobs posts. Candidate can apply job posts.', 'frontend/assets/images/jobpilot.png', '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(14, 14, 'en', 'Contact', 'Jobpilot is job portal laravel script designed to create, manage and publish jobs posts. Companies can create their profile and publish jobs posts. Candidate can apply job posts.', 'frontend/assets/images/jobpilot.png', '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(15, 15, 'en', 'FAQ', 'Jobpilot is job portal laravel script designed to create, manage and publish jobs posts. Companies can create their profile and publish jobs posts. Candidate can apply job posts.', 'frontend/assets/images/jobpilot.png', '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(16, 16, 'en', 'Terms Condition', 'Jobpilot is job portal laravel script designed to create, manage and publish jobs posts. Companies can create their profile and publish jobs posts. Candidate can apply job posts.', 'frontend/assets/images/jobpilot.png', '2023-10-02 23:52:29', '2023-10-02 23:52:29');

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `dark_logo` varchar(255) DEFAULT NULL,
  `light_logo` varchar(255) DEFAULT NULL,
  `favicon_image` varchar(255) DEFAULT NULL,
  `header_css` text DEFAULT NULL,
  `header_script` text DEFAULT NULL,
  `body_script` text DEFAULT NULL,
  `sidebar_color` varchar(255) DEFAULT NULL,
  `nav_color` varchar(255) DEFAULT NULL,
  `sidebar_txt_color` varchar(255) DEFAULT NULL,
  `nav_txt_color` varchar(255) DEFAULT NULL,
  `main_color` varchar(255) DEFAULT NULL,
  `accent_color` varchar(255) DEFAULT NULL,
  `frontend_primary_color` varchar(255) DEFAULT NULL,
  `frontend_secondary_color` varchar(255) DEFAULT NULL,
  `working_process_step1_title` varchar(255) DEFAULT NULL,
  `working_process_step1_description` text DEFAULT NULL,
  `working_process_step2_title` varchar(255) DEFAULT NULL,
  `working_process_step2_description` text DEFAULT NULL,
  `working_process_step3_title` varchar(255) DEFAULT NULL,
  `working_process_step3_description` text DEFAULT NULL,
  `working_process_step4_title` varchar(255) DEFAULT NULL,
  `working_process_step4_description` text DEFAULT NULL,
  `dark_mode` tinyint(1) NOT NULL DEFAULT 0,
  `google_analytics` tinyint(1) NOT NULL DEFAULT 0,
  `search_engine_indexing` tinyint(1) NOT NULL DEFAULT 1,
  `default_layout` tinyint(1) NOT NULL DEFAULT 1,
  `default_plan` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `job_limit` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `featured_job_limit` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `highlight_job_limit` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `timezone` varchar(255) NOT NULL DEFAULT 'UTC',
  `language_changing` tinyint(1) NOT NULL DEFAULT 1,
  `email_verification` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `default_map` enum('google-map','leaflet') NOT NULL DEFAULT 'leaflet',
  `google_map_key` varchar(255) DEFAULT NULL,
  `default_long` double DEFAULT NULL,
  `default_lat` double DEFAULT NULL,
  `app_country_type` enum('single_base','multiple_base') NOT NULL DEFAULT 'multiple_base',
  `app_country` bigint(20) UNSIGNED DEFAULT NULL,
  `employer_auto_activation` tinyint(1) NOT NULL DEFAULT 1,
  `per_job_active` tinyint(1) NOT NULL DEFAULT 1,
  `per_job_price` double(8,2) DEFAULT 100.00,
  `highlight_job_price` double(8,2) DEFAULT 50.00,
  `featured_job_price` double(8,2) DEFAULT 50.00,
  `candidate_account_auto_activation` tinyint(1) NOT NULL DEFAULT 1,
  `job_auto_approved` tinyint(1) NOT NULL DEFAULT 0,
  `edited_job_auto_approved` tinyint(1) NOT NULL DEFAULT 1,
  `currency_switcher` tinyint(1) NOT NULL DEFAULT 1,
  `highlight_job_days` int(11) DEFAULT 0,
  `featured_job_days` int(11) DEFAULT 0,
  `job_deadline_expiration_limit` int(11) NOT NULL DEFAULT 30
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `email`, `dark_logo`, `light_logo`, `favicon_image`, `header_css`, `header_script`, `body_script`, `sidebar_color`, `nav_color`, `sidebar_txt_color`, `nav_txt_color`, `main_color`, `accent_color`, `frontend_primary_color`, `frontend_secondary_color`, `working_process_step1_title`, `working_process_step1_description`, `working_process_step2_title`, `working_process_step2_description`, `working_process_step3_title`, `working_process_step3_description`, `working_process_step4_title`, `working_process_step4_description`, `dark_mode`, `google_analytics`, `search_engine_indexing`, `default_layout`, `default_plan`, `job_limit`, `featured_job_limit`, `highlight_job_limit`, `timezone`, `language_changing`, `email_verification`, `created_at`, `updated_at`, `default_map`, `google_map_key`, `default_long`, `default_lat`, `app_country_type`, `app_country`, `employer_auto_activation`, `per_job_active`, `per_job_price`, `highlight_job_price`, `featured_job_price`, `candidate_account_auto_activation`, `job_auto_approved`, `edited_job_auto_approved`, `currency_switcher`, `highlight_job_days`, `featured_job_days`, `job_deadline_expiration_limit`) VALUES
(1, 'jobpilot@zakirsoft.com', NULL, NULL, 'frontend/assets/images/logo/fav.png', NULL, NULL, NULL, '#092433', '#0A243E', '#C1D6F0', '#C1D6F0', '#0A65CC', '#487CB8', '#0A65CC', '#487CB8', 'Create Account', 'Aliquam facilisis egestas sapien, nec tempor leo tristique at.', 'Upload Cv Resume', 'Curabitur sit amet maximus ligula. Nam a nulla ante. Nam sodales', 'Find Suitable Job', 'Curabitur sit amet maximus ligula. Nam a nulla ante. Nam sodales', 'Apply Job', 'Curabitur sit amet maximus ligula. Nam a nulla ante. Nam sodales', 0, 0, 1, 1, 1, 1, 1, 1, 'UTC', 1, 0, '2023-10-02 23:52:26', '2023-10-02 23:52:26', 'leaflet', NULL, 90.411270491741, 23.757853442383, 'multiple_base', NULL, 1, 1, 100.00, 50.00, 50.00, 1, 0, 1, 1, 0, 0, 30);

-- --------------------------------------------------------

--
-- Table structure for table `setup_guides`
--

CREATE TABLE `setup_guides` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `task_name` varchar(255) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` varchar(255) NOT NULL,
  `action_route` varchar(255) NOT NULL,
  `action_label` varchar(255) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `setup_guides`
--

INSERT INTO `setup_guides` (`id`, `task_name`, `title`, `description`, `action_route`, `action_label`, `status`, `created_at`, `updated_at`) VALUES
(1, 'app_setting', 'App Information ', 'Add your app logo, name, description, owner and other information.', 'settings.general', 'Add App Information', 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(2, 'smtp_setting', 'SMTP Configuration', 'Add your app logo, name, description, owner and other information.', 'settings.email', 'Add Mail Configuration', 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(3, 'payment_setting', 'Enable Payment Method', 'Enable to payment methods to receive payments from your customer.', 'settings.payment', 'Add Payment', 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29'),
(4, 'theme_setting', 'Customize Theme', 'Customize your theme to make your app look more attractive.', 'settings.theme', 'Customize Your App Now', 1, '2023-10-02 23:52:29', '2023-10-02 23:52:29');

-- --------------------------------------------------------

--
-- Table structure for table `skills`
--

CREATE TABLE `skills` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `skills`
--

INSERT INTO `skills` (`id`, `created_at`, `updated_at`) VALUES
(1, '2023-10-02 23:52:04', '2023-10-02 23:52:04'),
(2, '2023-10-02 23:52:04', '2023-10-02 23:52:04'),
(3, '2023-10-02 23:52:04', '2023-10-02 23:52:04'),
(4, '2023-10-02 23:52:04', '2023-10-02 23:52:04'),
(5, '2023-10-02 23:52:04', '2023-10-02 23:52:04'),
(6, '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(7, '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(8, '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(9, '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(10, '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(11, '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(12, '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(13, '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(14, '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(15, '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(16, '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(17, '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(18, '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(19, '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(20, '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(21, '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(22, '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(23, '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(24, '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(25, '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(26, '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(27, '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(28, '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(29, '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(30, '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(31, '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(32, '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(33, '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(34, '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(35, '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(36, '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(37, '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(38, '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(39, '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(40, '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(41, '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(42, '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(43, '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(44, '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(45, '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(46, '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(47, '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(48, '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(49, '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(50, '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(51, '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(52, '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(53, '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(54, '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(55, '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(56, '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(57, '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(58, '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(59, '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(60, '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(61, '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(62, '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(63, '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(64, '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(65, '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(66, '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(67, '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(68, '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(69, '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(70, '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(71, '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(72, '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(73, '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(74, '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(75, '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(76, '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(77, '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(78, '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(79, '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(80, '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(81, '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(82, '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(83, '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(84, '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(85, '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(86, '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(87, '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(88, '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(89, '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(90, '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(91, '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(92, '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(93, '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(94, '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(95, '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(96, '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(97, '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(98, '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(99, '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(100, '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(101, '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(102, '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(103, '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(104, '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(105, '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(106, '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(107, '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(108, '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(109, '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(110, '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(111, '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(112, '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(113, '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(114, '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(115, '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(116, '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(117, '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(118, '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(119, '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(120, '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(121, '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(122, '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(123, '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(124, '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(125, '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(126, '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(127, '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(128, '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(129, '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(130, '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(131, '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(132, '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(133, '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(134, '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(135, '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(136, '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(137, '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(138, '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(139, '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(140, '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(141, '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(142, '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(143, '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(144, '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(145, '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(146, '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(147, '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(148, '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(149, '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(150, '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(151, '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(152, '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(153, '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(154, '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(155, '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(156, '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(157, '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(158, '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(159, '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(160, '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(161, '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(162, '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(163, '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(164, '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(165, '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(166, '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(167, '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(168, '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(169, '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(170, '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(171, '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(172, '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(173, '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(174, '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(175, '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(176, '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(177, '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(178, '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(179, '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(180, '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(181, '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(182, '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(183, '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(184, '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(185, '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(186, '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(187, '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(188, '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(189, '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(190, '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(191, '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(192, '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(193, '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(194, '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(195, '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(196, '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(197, '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(198, '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(199, '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(200, '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(201, '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(202, '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(203, '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(204, '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(205, '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(206, '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(207, '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(208, '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(209, '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(210, '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(211, '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(212, '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(213, '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(214, '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(215, '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(216, '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(217, '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(218, '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(219, '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(220, '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(221, '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(222, '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(223, '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(224, '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(225, '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(226, '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(227, '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(228, '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(229, '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(230, '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(231, '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(232, '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(233, '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(234, '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(235, '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(236, '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(237, '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(238, '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(239, '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(240, '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(241, '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(242, '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(243, '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(244, '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(245, '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(246, '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(247, '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(248, '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(249, '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(250, '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(251, '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(252, '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(253, '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(254, '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(255, '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(256, '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(257, '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(258, '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(259, '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(260, '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(261, '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(262, '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(263, '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(264, '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(265, '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(266, '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(267, '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(268, '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(269, '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(270, '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(271, '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(272, '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(273, '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(274, '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(275, '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(276, '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(277, '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(278, '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(279, '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(280, '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(281, '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(282, '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(283, '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(284, '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(285, '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(286, '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(287, '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(288, '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(289, '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(290, '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(291, '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(292, '2023-10-02 23:52:26', '2023-10-02 23:52:26'),
(293, '2023-10-02 23:52:26', '2023-10-02 23:52:26'),
(294, '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(295, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(296, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(297, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(298, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(299, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(300, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(301, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(302, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(303, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(304, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(305, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(306, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(307, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(308, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(309, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(310, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(311, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(312, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(313, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(314, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(315, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(316, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(317, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(318, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(319, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(320, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(321, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(322, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(323, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(324, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(325, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(326, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(327, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(328, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(329, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(330, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(331, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(332, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(333, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(334, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(335, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(336, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(337, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(338, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(339, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(340, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(341, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(342, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(343, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(344, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(345, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(346, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(347, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(348, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(349, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(350, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(351, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(352, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(353, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(354, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(355, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(356, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(357, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(358, '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(359, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(360, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(361, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(362, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(363, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(364, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(365, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(366, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(367, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(368, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(369, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(370, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(371, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(372, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(373, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(374, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(375, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(376, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(377, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(378, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(379, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(380, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(381, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(382, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(383, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(384, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(385, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(386, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(387, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(388, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(389, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(390, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(391, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(392, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(393, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(394, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(395, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(396, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(397, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(398, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(399, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(400, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(401, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(402, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(403, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(404, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(405, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(406, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(407, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(408, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(409, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(410, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(411, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(412, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(413, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(414, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(415, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(416, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(417, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(418, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(419, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(420, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(421, '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(422, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(423, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(424, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(425, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(426, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(427, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(428, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(429, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(430, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(431, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(432, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(433, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(434, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(435, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(436, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(437, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(438, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(439, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(440, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(441, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(442, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(443, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(444, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(445, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(446, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(447, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(448, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(449, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(450, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(451, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(452, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(453, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(454, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(455, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(456, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(457, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(458, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(459, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(460, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(461, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(462, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(463, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(464, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(465, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(466, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(467, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(468, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(469, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(470, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(471, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(472, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(473, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(474, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(475, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(476, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(477, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(478, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(479, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(480, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(481, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(482, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(483, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(484, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(485, '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(486, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(487, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(488, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(489, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(490, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(491, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(492, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(493, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(494, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(495, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(496, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(497, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(498, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(499, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(500, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(501, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(502, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(503, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(504, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(505, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(506, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(507, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(508, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(509, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(510, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(511, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(512, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(513, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(514, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(515, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(516, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(517, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(518, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(519, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(520, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(521, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(522, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(523, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(524, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(525, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(526, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(527, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(528, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(529, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(530, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(531, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(532, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(533, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(534, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(535, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(536, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(537, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(538, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(539, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(540, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(541, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(542, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(543, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(544, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(545, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(546, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(547, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(548, '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(549, '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(550, '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(551, '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(552, '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(553, '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(554, '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(555, '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(556, '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(557, '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(558, '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(559, '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(560, '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(561, '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(562, '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(563, '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(564, '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(565, '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(566, '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(567, '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(568, '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(569, '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(570, '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(571, '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(572, '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(573, '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(574, '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(575, '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(576, '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(577, '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(578, '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(579, '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(580, '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(581, '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(582, '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(583, '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(584, '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(585, '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(586, '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(587, '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(588, '2023-10-02 23:52:36', '2023-10-02 23:52:36');

-- --------------------------------------------------------

--
-- Table structure for table `skill_translations`
--

CREATE TABLE `skill_translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `skill_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `locale` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `skill_translations`
--

INSERT INTO `skill_translations` (`id`, `skill_id`, `name`, `locale`, `created_at`, `updated_at`) VALUES
(1, 1, 'html', 'en', '2023-10-02 23:52:04', '2023-10-02 23:52:04'),
(2, 1, 'html', 'bn', '2023-10-02 23:52:04', '2023-10-02 23:52:04'),
(3, 1, 'html', 'hi', '2023-10-02 23:52:04', '2023-10-02 23:52:04'),
(4, 1, 'html', 'fr', '2023-10-02 23:52:04', '2023-10-02 23:52:04'),
(5, 1, 'html', 'es', '2023-10-02 23:52:04', '2023-10-02 23:52:04'),
(6, 1, 'html', 'id', '2023-10-02 23:52:04', '2023-10-02 23:52:04'),
(7, 1, 'html', 'de', '2023-10-02 23:52:04', '2023-10-02 23:52:04'),
(8, 1, 'html', 'ar', '2023-10-02 23:52:04', '2023-10-02 23:52:04'),
(9, 2, 'css', 'en', '2023-10-02 23:52:04', '2023-10-02 23:52:04'),
(10, 2, 'css', 'bn', '2023-10-02 23:52:04', '2023-10-02 23:52:04'),
(11, 2, 'css', 'hi', '2023-10-02 23:52:04', '2023-10-02 23:52:04'),
(12, 2, 'css', 'fr', '2023-10-02 23:52:04', '2023-10-02 23:52:04'),
(13, 2, 'css', 'es', '2023-10-02 23:52:04', '2023-10-02 23:52:04'),
(14, 2, 'css', 'id', '2023-10-02 23:52:04', '2023-10-02 23:52:04'),
(15, 2, 'css', 'de', '2023-10-02 23:52:04', '2023-10-02 23:52:04'),
(16, 2, 'css', 'ar', '2023-10-02 23:52:04', '2023-10-02 23:52:04'),
(17, 3, 'js', 'en', '2023-10-02 23:52:04', '2023-10-02 23:52:04'),
(18, 3, 'js', 'bn', '2023-10-02 23:52:04', '2023-10-02 23:52:04'),
(19, 3, 'js', 'hi', '2023-10-02 23:52:04', '2023-10-02 23:52:04'),
(20, 3, 'js', 'fr', '2023-10-02 23:52:04', '2023-10-02 23:52:04'),
(21, 3, 'js', 'es', '2023-10-02 23:52:04', '2023-10-02 23:52:04'),
(22, 3, 'js', 'id', '2023-10-02 23:52:04', '2023-10-02 23:52:04'),
(23, 3, 'js', 'de', '2023-10-02 23:52:04', '2023-10-02 23:52:04'),
(24, 3, 'js', 'ar', '2023-10-02 23:52:04', '2023-10-02 23:52:04'),
(25, 4, 'php', 'en', '2023-10-02 23:52:04', '2023-10-02 23:52:04'),
(26, 4, 'php', 'bn', '2023-10-02 23:52:04', '2023-10-02 23:52:04'),
(27, 4, 'php', 'hi', '2023-10-02 23:52:04', '2023-10-02 23:52:04'),
(28, 4, 'php', 'fr', '2023-10-02 23:52:04', '2023-10-02 23:52:04'),
(29, 4, 'php', 'es', '2023-10-02 23:52:04', '2023-10-02 23:52:04'),
(30, 4, 'php', 'id', '2023-10-02 23:52:04', '2023-10-02 23:52:04'),
(31, 4, 'php', 'de', '2023-10-02 23:52:04', '2023-10-02 23:52:04'),
(32, 4, 'php', 'ar', '2023-10-02 23:52:04', '2023-10-02 23:52:04'),
(33, 5, 'laravel', 'en', '2023-10-02 23:52:04', '2023-10-02 23:52:04'),
(34, 5, 'laravel', 'bn', '2023-10-02 23:52:04', '2023-10-02 23:52:04'),
(35, 5, 'laravel', 'hi', '2023-10-02 23:52:04', '2023-10-02 23:52:04'),
(36, 5, 'laravel', 'fr', '2023-10-02 23:52:04', '2023-10-02 23:52:04'),
(37, 5, 'laravel', 'es', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(38, 5, 'laravel', 'id', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(39, 5, 'laravel', 'de', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(40, 5, 'laravel', 'ar', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(41, 6, 'mysql', 'en', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(42, 6, 'mysql', 'bn', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(43, 6, 'mysql', 'hi', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(44, 6, 'mysql', 'fr', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(45, 6, 'mysql', 'es', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(46, 6, 'mysql', 'id', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(47, 6, 'mysql', 'de', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(48, 6, 'mysql', 'ar', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(49, 7, 'vuejs', 'en', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(50, 7, 'vuejs', 'bn', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(51, 7, 'vuejs', 'hi', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(52, 7, 'vuejs', 'fr', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(53, 7, 'vuejs', 'es', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(54, 7, 'vuejs', 'id', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(55, 7, 'vuejs', 'de', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(56, 7, 'vuejs', 'ar', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(57, 8, 'reactjs', 'en', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(58, 8, 'reactjs', 'bn', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(59, 8, 'reactjs', 'hi', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(60, 8, 'reactjs', 'fr', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(61, 8, 'reactjs', 'es', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(62, 8, 'reactjs', 'id', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(63, 8, 'reactjs', 'de', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(64, 8, 'reactjs', 'ar', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(65, 9, 'nodejs', 'en', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(66, 9, 'nodejs', 'bn', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(67, 9, 'nodejs', 'hi', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(68, 9, 'nodejs', 'fr', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(69, 9, 'nodejs', 'es', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(70, 9, 'nodejs', 'id', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(71, 9, 'nodejs', 'de', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(72, 9, 'nodejs', 'ar', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(73, 10, 'expressjs', 'en', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(74, 10, 'expressjs', 'bn', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(75, 10, 'expressjs', 'hi', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(76, 10, 'expressjs', 'fr', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(77, 10, 'expressjs', 'es', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(78, 10, 'expressjs', 'id', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(79, 10, 'expressjs', 'de', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(80, 10, 'expressjs', 'ar', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(81, 11, 'python', 'en', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(82, 11, 'python', 'bn', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(83, 11, 'python', 'hi', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(84, 11, 'python', 'fr', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(85, 11, 'python', 'es', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(86, 11, 'python', 'id', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(87, 11, 'python', 'de', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(88, 11, 'python', 'ar', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(89, 12, 'django', 'en', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(90, 12, 'django', 'bn', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(91, 12, 'django', 'hi', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(92, 12, 'django', 'fr', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(93, 12, 'django', 'es', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(94, 12, 'django', 'id', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(95, 12, 'django', 'de', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(96, 12, 'django', 'ar', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(97, 13, 'C++', 'en', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(98, 13, 'C++', 'bn', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(99, 13, 'C++', 'hi', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(100, 13, 'C++', 'fr', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(101, 13, 'C++', 'es', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(102, 13, 'C++', 'id', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(103, 13, 'C++', 'de', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(104, 13, 'C++', 'ar', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(105, 14, 'C#', 'en', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(106, 14, 'C#', 'bn', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(107, 14, 'C#', 'hi', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(108, 14, 'C#', 'fr', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(109, 14, 'C#', 'es', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(110, 14, 'C#', 'id', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(111, 14, 'C#', 'de', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(112, 14, 'C#', 'ar', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(113, 15, 'Customer Service', 'en', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(114, 15, 'Customer Service', 'bn', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(115, 15, 'Customer Service', 'hi', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(116, 15, 'Customer Service', 'fr', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(117, 15, 'Customer Service', 'es', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(118, 15, 'Customer Service', 'id', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(119, 15, 'Customer Service', 'de', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(120, 15, 'Customer Service', 'ar', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(121, 16, 'C (Programming Language)', 'en', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(122, 16, 'C (Programming Language)', 'bn', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(123, 16, 'C (Programming Language)', 'hi', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(124, 16, 'C (Programming Language)', 'fr', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(125, 16, 'C (Programming Language)', 'es', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(126, 16, 'C (Programming Language)', 'id', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(127, 16, 'C (Programming Language)', 'de', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(128, 16, 'C (Programming Language)', 'ar', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(129, 17, 'Change Management', 'en', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(130, 17, 'Change Management', 'bn', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(131, 17, 'Change Management', 'hi', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(132, 17, 'Change Management', 'fr', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(133, 17, 'Change Management', 'es', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(134, 17, 'Change Management', 'id', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(135, 17, 'Change Management', 'de', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(136, 17, 'Change Management', 'ar', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(137, 18, 'Communication', 'en', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(138, 18, 'Communication', 'bn', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(139, 18, 'Communication', 'hi', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(140, 18, 'Communication', 'fr', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(141, 18, 'Communication', 'es', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(142, 18, 'Communication', 'id', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(143, 18, 'Communication', 'de', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(144, 18, 'Communication', 'ar', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(145, 19, 'Coaching', 'en', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(146, 19, 'Coaching', 'bn', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(147, 19, 'Coaching', 'hi', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(148, 19, 'Coaching', 'fr', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(149, 19, 'Coaching', 'es', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(150, 19, 'Coaching', 'id', '2023-10-02 23:52:05', '2023-10-02 23:52:05'),
(151, 19, 'Coaching', 'de', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(152, 19, 'Coaching', 'ar', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(153, 20, 'Customer Relationship Management (CRM)', 'en', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(154, 20, 'Customer Relationship Management (CRM)', 'bn', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(155, 20, 'Customer Relationship Management (CRM)', 'hi', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(156, 20, 'Customer Relationship Management (CRM)', 'fr', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(157, 20, 'Customer Relationship Management (CRM)', 'es', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(158, 20, 'Customer Relationship Management (CRM)', 'id', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(159, 20, 'Customer Relationship Management (CRM)', 'de', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(160, 20, 'Customer Relationship Management (CRM)', 'ar', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(161, 21, 'Contract Negotiation', 'en', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(162, 21, 'Contract Negotiation', 'bn', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(163, 21, 'Contract Negotiation', 'hi', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(164, 21, 'Contract Negotiation', 'fr', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(165, 21, 'Contract Negotiation', 'es', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(166, 21, 'Contract Negotiation', 'id', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(167, 21, 'Contract Negotiation', 'de', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(168, 21, 'Contract Negotiation', 'ar', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(169, 22, 'Construction', 'en', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(170, 22, 'Construction', 'bn', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(171, 22, 'Construction', 'hi', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(172, 22, 'Construction', 'fr', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(173, 22, 'Construction', 'es', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(174, 22, 'Construction', 'id', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(175, 22, 'Construction', 'de', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(176, 22, 'Construction', 'ar', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(177, 23, 'Customer Satisfaction', 'en', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(178, 23, 'Customer Satisfaction', 'bn', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(179, 23, 'Customer Satisfaction', 'hi', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(180, 23, 'Customer Satisfaction', 'fr', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(181, 23, 'Customer Satisfaction', 'es', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(182, 23, 'Customer Satisfaction', 'id', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(183, 23, 'Customer Satisfaction', 'de', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(184, 23, 'Customer Satisfaction', 'ar', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(185, 24, 'Continuous Improvement', 'en', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(186, 24, 'Continuous Improvement', 'bn', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(187, 24, 'Continuous Improvement', 'hi', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(188, 24, 'Continuous Improvement', 'fr', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(189, 24, 'Continuous Improvement', 'es', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(190, 24, 'Continuous Improvement', 'id', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(191, 24, 'Continuous Improvement', 'de', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(192, 24, 'Continuous Improvement', 'ar', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(193, 25, 'Cascading Style Sheets (CSS)', 'en', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(194, 25, 'Cascading Style Sheets (CSS)', 'bn', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(195, 25, 'Cascading Style Sheets (CSS)', 'hi', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(196, 25, 'Cascading Style Sheets (CSS)', 'fr', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(197, 25, 'Cascading Style Sheets (CSS)', 'es', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(198, 25, 'Cascading Style Sheets (CSS)', 'id', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(199, 25, 'Cascading Style Sheets (CSS)', 'de', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(200, 25, 'Cascading Style Sheets (CSS)', 'ar', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(201, 26, 'Community Outreach', 'en', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(202, 26, 'Community Outreach', 'bn', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(203, 26, 'Community Outreach', 'hi', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(204, 26, 'Community Outreach', 'fr', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(205, 26, 'Community Outreach', 'es', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(206, 26, 'Community Outreach', 'id', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(207, 26, 'Community Outreach', 'de', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(208, 26, 'Community Outreach', 'ar', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(209, 27, 'Supply Chain Management', 'en', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(210, 27, 'Supply Chain Management', 'bn', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(211, 27, 'Supply Chain Management', 'hi', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(212, 27, 'Supply Chain Management', 'fr', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(213, 27, 'Supply Chain Management', 'es', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(214, 27, 'Supply Chain Management', 'id', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(215, 27, 'Supply Chain Management', 'de', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(216, 27, 'Supply Chain Management', 'ar', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(217, 28, 'Cross-functional Team Leadership', 'en', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(218, 28, 'Cross-functional Team Leadership', 'bn', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(219, 28, 'Cross-functional Team Leadership', 'hi', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(220, 28, 'Cross-functional Team Leadership', 'fr', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(221, 28, 'Cross-functional Team Leadership', 'es', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(222, 28, 'Cross-functional Team Leadership', 'id', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(223, 28, 'Cross-functional Team Leadership', 'de', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(224, 28, 'Cross-functional Team Leadership', 'ar', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(225, 29, 'Contract Management', 'en', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(226, 29, 'Contract Management', 'bn', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(227, 29, 'Contract Management', 'hi', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(228, 29, 'Contract Management', 'fr', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(229, 29, 'Contract Management', 'es', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(230, 29, 'Contract Management', 'id', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(231, 29, 'Contract Management', 'de', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(232, 29, 'Contract Management', 'ar', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(233, 30, 'Management Consulting', 'en', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(234, 30, 'Management Consulting', 'bn', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(235, 30, 'Management Consulting', 'hi', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(236, 30, 'Management Consulting', 'fr', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(237, 30, 'Management Consulting', 'es', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(238, 30, 'Management Consulting', 'id', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(239, 30, 'Management Consulting', 'de', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(240, 30, 'Management Consulting', 'ar', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(241, 31, 'Construction Management', 'en', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(242, 31, 'Construction Management', 'bn', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(243, 31, 'Construction Management', 'hi', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(244, 31, 'Construction Management', 'fr', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(245, 31, 'Construction Management', 'es', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(246, 31, 'Construction Management', 'id', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(247, 31, 'Construction Management', 'de', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(248, 31, 'Construction Management', 'ar', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(249, 32, 'Adobe Creative Suite', 'en', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(250, 32, 'Adobe Creative Suite', 'bn', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(251, 32, 'Adobe Creative Suite', 'hi', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(252, 32, 'Adobe Creative Suite', 'fr', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(253, 32, 'Adobe Creative Suite', 'es', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(254, 32, 'Adobe Creative Suite', 'id', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(255, 32, 'Adobe Creative Suite', 'de', '2023-10-02 23:52:06', '2023-10-02 23:52:06'),
(256, 32, 'Adobe Creative Suite', 'ar', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(257, 33, 'Business Development', 'en', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(258, 33, 'Business Development', 'bn', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(259, 33, 'Business Development', 'hi', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(260, 33, 'Business Development', 'fr', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(261, 33, 'Business Development', 'es', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(262, 33, 'Business Development', 'id', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(263, 33, 'Business Development', 'de', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(264, 33, 'Business Development', 'ar', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(265, 34, 'New Business Development', 'en', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(266, 34, 'New Business Development', 'bn', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(267, 34, 'New Business Development', 'hi', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(268, 34, 'New Business Development', 'fr', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(269, 34, 'New Business Development', 'es', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(270, 34, 'New Business Development', 'id', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(271, 34, 'New Business Development', 'de', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(272, 34, 'New Business Development', 'ar', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(273, 35, 'Data Analysis', 'en', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(274, 35, 'Data Analysis', 'bn', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(275, 35, 'Data Analysis', 'hi', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(276, 35, 'Data Analysis', 'fr', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(277, 35, 'Data Analysis', 'es', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(278, 35, 'Data Analysis', 'id', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(279, 35, 'Data Analysis', 'de', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(280, 35, 'Data Analysis', 'ar', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(281, 36, 'Product Development', 'en', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(282, 36, 'Product Development', 'bn', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(283, 36, 'Product Development', 'hi', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(284, 36, 'Product Development', 'fr', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(285, 36, 'Product Development', 'es', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(286, 36, 'Product Development', 'id', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(287, 36, 'Product Development', 'de', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(288, 36, 'Product Development', 'ar', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(289, 37, 'Software Development', 'en', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(290, 37, 'Software Development', 'bn', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(291, 37, 'Software Development', 'hi', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(292, 37, 'Software Development', 'fr', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(293, 37, 'Software Development', 'es', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(294, 37, 'Software Development', 'id', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(295, 37, 'Software Development', 'de', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(296, 37, 'Software Development', 'ar', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(297, 38, 'Graphic Design', 'en', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(298, 38, 'Graphic Design', 'bn', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(299, 38, 'Graphic Design', 'hi', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(300, 38, 'Graphic Design', 'fr', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(301, 38, 'Graphic Design', 'es', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(302, 38, 'Graphic Design', 'id', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(303, 38, 'Graphic Design', 'de', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(304, 38, 'Graphic Design', 'ar', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(305, 39, 'Digital Marketing', 'en', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(306, 39, 'Digital Marketing', 'bn', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(307, 39, 'Digital Marketing', 'hi', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(308, 39, 'Digital Marketing', 'fr', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(309, 39, 'Digital Marketing', 'es', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(310, 39, 'Digital Marketing', 'id', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(311, 39, 'Digital Marketing', 'de', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(312, 39, 'Digital Marketing', 'ar', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(313, 40, 'Leadership Development', 'en', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(314, 40, 'Leadership Development', 'bn', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(315, 40, 'Leadership Development', 'hi', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(316, 40, 'Leadership Development', 'fr', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(317, 40, 'Leadership Development', 'es', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(318, 40, 'Leadership Development', 'id', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(319, 40, 'Leadership Development', 'de', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(320, 40, 'Leadership Development', 'ar', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(321, 41, 'Research and Development (R&D)', 'en', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(322, 41, 'Research and Development (R&D)', 'bn', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(323, 41, 'Research and Development (R&D)', 'hi', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(324, 41, 'Research and Development (R&D)', 'fr', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(325, 41, 'Research and Development (R&D)', 'es', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(326, 41, 'Research and Development (R&D)', 'id', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(327, 41, 'Research and Development (R&D)', 'de', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(328, 41, 'Research and Development (R&D)', 'ar', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(329, 42, 'Data Entry', 'en', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(330, 42, 'Data Entry', 'bn', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(331, 42, 'Data Entry', 'hi', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(332, 42, 'Data Entry', 'fr', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(333, 42, 'Data Entry', 'es', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(334, 42, 'Data Entry', 'id', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(335, 42, 'Data Entry', 'de', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(336, 42, 'Data Entry', 'ar', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(337, 43, 'Organizational Development', 'en', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(338, 43, 'Organizational Development', 'bn', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(339, 43, 'Organizational Development', 'hi', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(340, 43, 'Organizational Development', 'fr', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(341, 43, 'Organizational Development', 'es', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(342, 43, 'Organizational Development', 'id', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(343, 43, 'Organizational Development', 'de', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(344, 43, 'Organizational Development', 'ar', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(345, 44, 'Web Development', 'en', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(346, 44, 'Web Development', 'bn', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(347, 44, 'Web Development', 'hi', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(348, 44, 'Web Development', 'fr', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(349, 44, 'Web Development', 'es', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(350, 44, 'Web Development', 'id', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(351, 44, 'Web Development', 'de', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(352, 44, 'Web Development', 'ar', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(353, 45, 'Databases', 'en', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(354, 45, 'Databases', 'bn', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(355, 45, 'Databases', 'hi', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(356, 45, 'Databases', 'fr', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(357, 45, 'Databases', 'es', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(358, 45, 'Databases', 'id', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(359, 45, 'Databases', 'de', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(360, 45, 'Databases', 'ar', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(361, 46, 'Web Design', 'en', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(362, 46, 'Web Design', 'bn', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(363, 46, 'Web Design', 'hi', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(364, 46, 'Web Design', 'fr', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(365, 46, 'Web Design', 'es', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(366, 46, 'Web Design', 'id', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(367, 46, 'Web Design', 'de', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(368, 46, 'Web Design', 'ar', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(369, 47, 'Curriculum Development', 'en', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(370, 47, 'Curriculum Development', 'bn', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(371, 47, 'Curriculum Development', 'hi', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(372, 47, 'Curriculum Development', 'fr', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(373, 47, 'Curriculum Development', 'es', '2023-10-02 23:52:07', '2023-10-02 23:52:07'),
(374, 47, 'Curriculum Development', 'id', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(375, 47, 'Curriculum Development', 'de', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(376, 47, 'Curriculum Development', 'ar', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(377, 48, 'Software Development Life Cycle (SDLC)', 'en', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(378, 48, 'Software Development Life Cycle (SDLC)', 'bn', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(379, 48, 'Software Development Life Cycle (SDLC)', 'hi', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(380, 48, 'Software Development Life Cycle (SDLC)', 'fr', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(381, 48, 'Software Development Life Cycle (SDLC)', 'es', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(382, 48, 'Software Development Life Cycle (SDLC)', 'id', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(383, 48, 'Software Development Life Cycle (SDLC)', 'de', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(384, 48, 'Software Development Life Cycle (SDLC)', 'ar', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(385, 49, 'Staff Development', 'en', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(386, 49, 'Staff Development', 'bn', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(387, 49, 'Staff Development', 'hi', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(388, 49, 'Staff Development', 'fr', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(389, 49, 'Staff Development', 'es', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(390, 49, 'Staff Development', 'id', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(391, 49, 'Staff Development', 'de', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(392, 49, 'Staff Development', 'ar', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(393, 50, 'Oracle Database', 'en', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(394, 50, 'Oracle Database', 'bn', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(395, 50, 'Oracle Database', 'hi', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(396, 50, 'Oracle Database', 'fr', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(397, 50, 'Oracle Database', 'es', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(398, 50, 'Oracle Database', 'id', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(399, 50, 'Oracle Database', 'de', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(400, 50, 'Oracle Database', 'ar', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(401, 51, 'Digital Media', 'en', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(402, 51, 'Digital Media', 'bn', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(403, 51, 'Digital Media', 'hi', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(404, 51, 'Digital Media', 'fr', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(405, 51, 'Digital Media', 'es', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(406, 51, 'Digital Media', 'id', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(407, 51, 'Digital Media', 'de', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(408, 51, 'Digital Media', 'ar', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(409, 52, 'Program Development', 'en', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(410, 52, 'Program Development', 'bn', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(411, 52, 'Program Development', 'hi', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(412, 52, 'Program Development', 'fr', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(413, 52, 'Program Development', 'es', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(414, 52, 'Program Development', 'id', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(415, 52, 'Program Development', 'de', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(416, 52, 'Program Development', 'ar', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(417, 53, 'Microsoft Excel', 'en', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(418, 53, 'Microsoft Excel', 'bn', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(419, 53, 'Microsoft Excel', 'hi', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(420, 53, 'Microsoft Excel', 'fr', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(421, 53, 'Microsoft Excel', 'es', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(422, 53, 'Microsoft Excel', 'id', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(423, 53, 'Microsoft Excel', 'de', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(424, 53, 'Microsoft Excel', 'ar', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(425, 54, 'English', 'en', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(426, 54, 'English', 'bn', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(427, 54, 'English', 'hi', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(428, 54, 'English', 'fr', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(429, 54, 'English', 'es', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(430, 54, 'English', 'id', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(431, 54, 'English', 'de', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(432, 54, 'English', 'ar', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(433, 55, 'Event Planning', 'en', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(434, 55, 'Event Planning', 'bn', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(435, 55, 'Event Planning', 'hi', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(436, 55, 'Event Planning', 'fr', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(437, 55, 'Event Planning', 'es', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(438, 55, 'Event Planning', 'id', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(439, 55, 'Event Planning', 'de', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(440, 55, 'Event Planning', 'ar', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(441, 56, 'Engineering', 'en', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(442, 56, 'Engineering', 'bn', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(443, 56, 'Engineering', 'hi', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(444, 56, 'Engineering', 'fr', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(445, 56, 'Engineering', 'es', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(446, 56, 'Engineering', 'id', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(447, 56, 'Engineering', 'de', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(448, 56, 'Engineering', 'ar', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(449, 57, 'Event Management', 'en', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(450, 57, 'Event Management', 'bn', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(451, 57, 'Event Management', 'hi', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(452, 57, 'Event Management', 'fr', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(453, 57, 'Event Management', 'es', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(454, 57, 'Event Management', 'id', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(455, 57, 'Event Management', 'de', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(456, 57, 'Event Management', 'ar', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(457, 58, 'Editing', 'en', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(458, 58, 'Editing', 'bn', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(459, 58, 'Editing', 'hi', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(460, 58, 'Editing', 'fr', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(461, 58, 'Editing', 'es', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(462, 58, 'Editing', 'id', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(463, 58, 'Editing', 'de', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(464, 58, 'Editing', 'ar', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(465, 59, 'E-Commerce', 'en', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(466, 59, 'E-Commerce', 'bn', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(467, 59, 'E-Commerce', 'hi', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(468, 59, 'E-Commerce', 'fr', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(469, 59, 'E-Commerce', 'es', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(470, 59, 'E-Commerce', 'id', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(471, 59, 'E-Commerce', 'de', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(472, 59, 'E-Commerce', 'ar', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(473, 60, 'Entrepreneurship', 'en', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(474, 60, 'Entrepreneurship', 'bn', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(475, 60, 'Entrepreneurship', 'hi', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(476, 60, 'Entrepreneurship', 'fr', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(477, 60, 'Entrepreneurship', 'es', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(478, 60, 'Entrepreneurship', 'id', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(479, 60, 'Entrepreneurship', 'de', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(480, 60, 'Entrepreneurship', 'ar', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(481, 61, 'Higher Education', 'en', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(482, 61, 'Higher Education', 'bn', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(483, 61, 'Higher Education', 'hi', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(484, 61, 'Higher Education', 'fr', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(485, 61, 'Higher Education', 'es', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(486, 61, 'Higher Education', 'id', '2023-10-02 23:52:08', '2023-10-02 23:52:08'),
(487, 61, 'Higher Education', 'de', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(488, 61, 'Higher Education', 'ar', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(489, 62, 'E-Learning', 'en', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(490, 62, 'E-Learning', 'bn', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(491, 62, 'E-Learning', 'hi', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(492, 62, 'E-Learning', 'fr', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(493, 62, 'E-Learning', 'es', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(494, 62, 'E-Learning', 'id', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(495, 62, 'E-Learning', 'de', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(496, 62, 'E-Learning', 'ar', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(497, 63, 'Employee Relations', 'en', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(498, 63, 'Employee Relations', 'bn', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(499, 63, 'Employee Relations', 'hi', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(500, 63, 'Employee Relations', 'fr', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(501, 63, 'Employee Relations', 'es', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(502, 63, 'Employee Relations', 'id', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(503, 63, 'Employee Relations', 'de', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(504, 63, 'Employee Relations', 'ar', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(505, 64, 'Real Estate', 'en', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(506, 64, 'Real Estate', 'bn', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(507, 64, 'Real Estate', 'hi', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(508, 64, 'Real Estate', 'fr', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(509, 64, 'Real Estate', 'es', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(510, 64, 'Real Estate', 'id', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(511, 64, 'Real Estate', 'de', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(512, 64, 'Real Estate', 'ar', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(513, 65, 'Microsoft Office', 'en', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(514, 65, 'Microsoft Office', 'bn', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(515, 65, 'Microsoft Office', 'hi', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(516, 65, 'Microsoft Office', 'fr', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(517, 65, 'Microsoft Office', 'es', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(518, 65, 'Microsoft Office', 'id', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(519, 65, 'Microsoft Office', 'de', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(520, 65, 'Microsoft Office', 'ar', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(521, 66, 'Project Engineering', 'en', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(522, 66, 'Project Engineering', 'bn', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(523, 66, 'Project Engineering', 'hi', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(524, 66, 'Project Engineering', 'fr', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(525, 66, 'Project Engineering', 'es', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(526, 66, 'Project Engineering', 'id', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(527, 66, 'Project Engineering', 'de', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(528, 66, 'Project Engineering', 'ar', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(529, 67, 'Energy', 'en', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(530, 67, 'Energy', 'bn', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(531, 67, 'Energy', 'hi', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(532, 67, 'Energy', 'fr', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(533, 67, 'Energy', 'es', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(534, 67, 'Energy', 'id', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(535, 67, 'Energy', 'de', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(536, 67, 'Energy', 'ar', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(537, 68, 'Search Engine Optimization (SEO)', 'en', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(538, 68, 'Search Engine Optimization (SEO)', 'bn', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(539, 68, 'Search Engine Optimization (SEO)', 'hi', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(540, 68, 'Search Engine Optimization (SEO)', 'fr', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(541, 68, 'Search Engine Optimization (SEO)', 'es', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(542, 68, 'Search Engine Optimization (SEO)', 'id', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(543, 68, 'Search Engine Optimization (SEO)', 'de', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(544, 68, 'Search Engine Optimization (SEO)', 'ar', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(545, 69, 'Employee Training', 'en', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(546, 69, 'Employee Training', 'bn', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(547, 69, 'Employee Training', 'hi', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(548, 69, 'Employee Training', 'fr', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(549, 69, 'Employee Training', 'es', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(550, 69, 'Employee Training', 'id', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(551, 69, 'Employee Training', 'de', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(552, 69, 'Employee Training', 'ar', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(553, 70, 'Email Marketing', 'en', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(554, 70, 'Email Marketing', 'bn', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(555, 70, 'Email Marketing', 'hi', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(556, 70, 'Email Marketing', 'fr', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(557, 70, 'Email Marketing', 'es', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(558, 70, 'Email Marketing', 'id', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(559, 70, 'Email Marketing', 'de', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(560, 70, 'Email Marketing', 'ar', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(561, 71, 'Enterprise Resource Planning (ERP)', 'en', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(562, 71, 'Enterprise Resource Planning (ERP)', 'bn', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(563, 71, 'Enterprise Resource Planning (ERP)', 'hi', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(564, 71, 'Enterprise Resource Planning (ERP)', 'fr', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(565, 71, 'Enterprise Resource Planning (ERP)', 'es', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(566, 71, 'Enterprise Resource Planning (ERP)', 'id', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(567, 71, 'Enterprise Resource Planning (ERP)', 'de', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(568, 71, 'Enterprise Resource Planning (ERP)', 'ar', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(569, 72, 'Project Management', 'en', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(570, 72, 'Project Management', 'bn', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(571, 72, 'Project Management', 'hi', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(572, 72, 'Project Management', 'fr', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(573, 72, 'Project Management', 'es', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(574, 72, 'Project Management', 'id', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(575, 72, 'Project Management', 'de', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(576, 72, 'Project Management', 'ar', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(577, 73, 'Microsoft PowerPoint', 'en', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(578, 73, 'Microsoft PowerPoint', 'bn', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(579, 73, 'Microsoft PowerPoint', 'hi', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(580, 73, 'Microsoft PowerPoint', 'fr', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(581, 73, 'Microsoft PowerPoint', 'es', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(582, 73, 'Microsoft PowerPoint', 'id', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(583, 73, 'Microsoft PowerPoint', 'de', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(584, 73, 'Microsoft PowerPoint', 'ar', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(585, 74, 'Strategic Planning', 'en', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(586, 74, 'Strategic Planning', 'bn', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(587, 74, 'Strategic Planning', 'hi', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(588, 74, 'Strategic Planning', 'fr', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(589, 74, 'Strategic Planning', 'es', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(590, 74, 'Strategic Planning', 'id', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(591, 74, 'Strategic Planning', 'de', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(592, 74, 'Strategic Planning', 'ar', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(593, 75, 'Public Speaking', 'en', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(594, 75, 'Public Speaking', 'bn', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(595, 75, 'Public Speaking', 'hi', '2023-10-02 23:52:09', '2023-10-02 23:52:09'),
(596, 75, 'Public Speaking', 'fr', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(597, 75, 'Public Speaking', 'es', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(598, 75, 'Public Speaking', 'id', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(599, 75, 'Public Speaking', 'de', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(600, 75, 'Public Speaking', 'ar', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(601, 76, 'Adobe Photoshop', 'en', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(602, 76, 'Adobe Photoshop', 'bn', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(603, 76, 'Adobe Photoshop', 'hi', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(604, 76, 'Adobe Photoshop', 'fr', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(605, 76, 'Adobe Photoshop', 'es', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(606, 76, 'Adobe Photoshop', 'id', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(607, 76, 'Adobe Photoshop', 'de', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(608, 76, 'Adobe Photoshop', 'ar', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(609, 77, 'Project Planning', 'en', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(610, 77, 'Project Planning', 'bn', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(611, 77, 'Project Planning', 'hi', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(612, 77, 'Project Planning', 'fr', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(613, 77, 'Project Planning', 'es', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(614, 77, 'Project Planning', 'id', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(615, 77, 'Project Planning', 'de', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(616, 77, 'Project Planning', 'ar', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(617, 78, 'Public Relations', 'en', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(618, 78, 'Public Relations', 'bn', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(619, 78, 'Public Relations', 'hi', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(620, 78, 'Public Relations', 'fr', '2023-10-02 23:52:10', '2023-10-02 23:52:10');
INSERT INTO `skill_translations` (`id`, `skill_id`, `name`, `locale`, `created_at`, `updated_at`) VALUES
(621, 78, 'Public Relations', 'es', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(622, 78, 'Public Relations', 'id', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(623, 78, 'Public Relations', 'de', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(624, 78, 'Public Relations', 'ar', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(625, 79, 'Program Management', 'en', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(626, 79, 'Program Management', 'bn', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(627, 79, 'Program Management', 'hi', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(628, 79, 'Program Management', 'fr', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(629, 79, 'Program Management', 'es', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(630, 79, 'Program Management', 'id', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(631, 79, 'Program Management', 'de', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(632, 79, 'Program Management', 'ar', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(633, 80, 'Manufacturing Process Improvement', 'en', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(634, 80, 'Manufacturing Process Improvement', 'bn', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(635, 80, 'Manufacturing Process Improvement', 'hi', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(636, 80, 'Manufacturing Process Improvement', 'fr', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(637, 80, 'Manufacturing Process Improvement', 'es', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(638, 80, 'Manufacturing Process Improvement', 'id', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(639, 80, 'Manufacturing Process Improvement', 'de', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(640, 80, 'Manufacturing Process Improvement', 'ar', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(641, 81, 'Business Planning', 'en', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(642, 81, 'Business Planning', 'bn', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(643, 81, 'Business Planning', 'hi', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(644, 81, 'Business Planning', 'fr', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(645, 81, 'Business Planning', 'es', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(646, 81, 'Business Planning', 'id', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(647, 81, 'Business Planning', 'de', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(648, 81, 'Business Planning', 'ar', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(649, 82, 'Business Process Improvement', 'en', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(650, 82, 'Business Process Improvement', 'bn', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(651, 82, 'Business Process Improvement', 'hi', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(652, 82, 'Business Process Improvement', 'fr', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(653, 82, 'Business Process Improvement', 'es', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(654, 82, 'Business Process Improvement', 'id', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(655, 82, 'Business Process Improvement', 'de', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(656, 82, 'Business Process Improvement', 'ar', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(657, 83, 'Problem Solving', 'en', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(658, 83, 'Problem Solving', 'bn', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(659, 83, 'Problem Solving', 'hi', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(660, 83, 'Problem Solving', 'fr', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(661, 83, 'Problem Solving', 'es', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(662, 83, 'Problem Solving', 'id', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(663, 83, 'Problem Solving', 'de', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(664, 83, 'Problem Solving', 'ar', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(665, 84, 'Photography', 'en', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(666, 84, 'Photography', 'bn', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(667, 84, 'Photography', 'hi', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(668, 84, 'Photography', 'fr', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(669, 84, 'Photography', 'es', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(670, 84, 'Photography', 'id', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(671, 84, 'Photography', 'de', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(672, 84, 'Photography', 'ar', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(673, 85, 'SAP Products', 'en', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(674, 85, 'SAP Products', 'bn', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(675, 85, 'SAP Products', 'hi', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(676, 85, 'SAP Products', 'fr', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(677, 85, 'SAP Products', 'es', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(678, 85, 'SAP Products', 'id', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(679, 85, 'SAP Products', 'de', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(680, 85, 'SAP Products', 'ar', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(681, 86, 'Python (Programming Language)', 'en', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(682, 86, 'Python (Programming Language)', 'bn', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(683, 86, 'Python (Programming Language)', 'hi', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(684, 86, 'Python (Programming Language)', 'fr', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(685, 86, 'Python (Programming Language)', 'es', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(686, 86, 'Python (Programming Language)', 'id', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(687, 86, 'Python (Programming Language)', 'de', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(688, 86, 'Python (Programming Language)', 'ar', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(689, 87, 'Product Management', 'en', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(690, 87, 'Product Management', 'bn', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(691, 87, 'Product Management', 'hi', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(692, 87, 'Product Management', 'fr', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(693, 87, 'Product Management', 'es', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(694, 87, 'Product Management', 'id', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(695, 87, 'Product Management', 'de', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(696, 87, 'Product Management', 'ar', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(697, 88, 'Public Policy', 'en', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(698, 88, 'Public Policy', 'bn', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(699, 88, 'Public Policy', 'hi', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(700, 88, 'Public Policy', 'fr', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(701, 88, 'Public Policy', 'es', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(702, 88, 'Public Policy', 'id', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(703, 88, 'Public Policy', 'de', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(704, 88, 'Public Policy', 'ar', '2023-10-02 23:52:10', '2023-10-02 23:52:10'),
(705, 89, 'F#', 'en', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(706, 89, 'F#', 'bn', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(707, 89, 'F#', 'hi', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(708, 89, 'F#', 'fr', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(709, 89, 'F#', 'es', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(710, 89, 'F#', 'id', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(711, 89, 'F#', 'de', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(712, 89, 'F#', 'ar', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(713, 90, 'Financial Analysis', 'en', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(714, 90, 'Financial Analysis', 'bn', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(715, 90, 'Financial Analysis', 'hi', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(716, 90, 'Financial Analysis', 'fr', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(717, 90, 'Financial Analysis', 'es', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(718, 90, 'Financial Analysis', 'id', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(719, 90, 'Financial Analysis', 'de', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(720, 90, 'Financial Analysis', 'ar', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(721, 91, 'Finance', 'en', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(722, 91, 'Finance', 'bn', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(723, 91, 'Finance', 'hi', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(724, 91, 'Finance', 'fr', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(725, 91, 'Finance', 'es', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(726, 91, 'Finance', 'id', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(727, 91, 'Finance', 'de', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(728, 91, 'Finance', 'ar', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(729, 92, 'Financial Reporting', 'en', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(730, 92, 'Financial Reporting', 'bn', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(731, 92, 'Financial Reporting', 'hi', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(732, 92, 'Financial Reporting', 'fr', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(733, 92, 'Financial Reporting', 'es', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(734, 92, 'Financial Reporting', 'id', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(735, 92, 'Financial Reporting', 'de', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(736, 92, 'Financial Reporting', 'ar', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(737, 93, 'Fundraising', 'en', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(738, 93, 'Fundraising', 'bn', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(739, 93, 'Fundraising', 'hi', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(740, 93, 'Fundraising', 'fr', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(741, 93, 'Fundraising', 'es', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(742, 93, 'Fundraising', 'id', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(743, 93, 'Fundraising', 'de', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(744, 93, 'Fundraising', 'ar', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(745, 94, 'Forecasting', 'en', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(746, 94, 'Forecasting', 'bn', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(747, 94, 'Forecasting', 'hi', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(748, 94, 'Forecasting', 'fr', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(749, 94, 'Forecasting', 'es', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(750, 94, 'Forecasting', 'id', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(751, 94, 'Forecasting', 'de', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(752, 94, 'Forecasting', 'ar', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(753, 95, 'Financial Accounting', 'en', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(754, 95, 'Financial Accounting', 'bn', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(755, 95, 'Financial Accounting', 'hi', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(756, 95, 'Financial Accounting', 'fr', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(757, 95, 'Financial Accounting', 'es', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(758, 95, 'Financial Accounting', 'id', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(759, 95, 'Financial Accounting', 'de', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(760, 95, 'Financial Accounting', 'ar', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(761, 96, 'Food and Beverage Operations', 'en', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(762, 96, 'Food and Beverage Operations', 'bn', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(763, 96, 'Food and Beverage Operations', 'hi', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(764, 96, 'Food and Beverage Operations', 'fr', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(765, 96, 'Food and Beverage Operations', 'es', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(766, 96, 'Food and Beverage Operations', 'id', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(767, 96, 'Food and Beverage Operations', 'de', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(768, 96, 'Food and Beverage Operations', 'ar', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(769, 97, 'Facebook', 'en', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(770, 97, 'Facebook', 'bn', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(771, 97, 'Facebook', 'hi', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(772, 97, 'Facebook', 'fr', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(773, 97, 'Facebook', 'es', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(774, 97, 'Facebook', 'id', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(775, 97, 'Facebook', 'de', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(776, 97, 'Facebook', 'ar', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(777, 98, 'French', 'en', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(778, 98, 'French', 'bn', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(779, 98, 'French', 'hi', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(780, 98, 'French', 'fr', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(781, 98, 'French', 'es', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(782, 98, 'French', 'id', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(783, 98, 'French', 'de', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(784, 98, 'French', 'ar', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(785, 99, 'Corporate Finance', 'en', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(786, 99, 'Corporate Finance', 'bn', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(787, 99, 'Corporate Finance', 'hi', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(788, 99, 'Corporate Finance', 'fr', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(789, 99, 'Corporate Finance', 'es', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(790, 99, 'Corporate Finance', 'id', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(791, 99, 'Corporate Finance', 'de', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(792, 99, 'Corporate Finance', 'ar', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(793, 100, 'Financial Modeling', 'en', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(794, 100, 'Financial Modeling', 'bn', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(795, 100, 'Financial Modeling', 'hi', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(796, 100, 'Financial Modeling', 'fr', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(797, 100, 'Financial Modeling', 'es', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(798, 100, 'Financial Modeling', 'id', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(799, 100, 'Financial Modeling', 'de', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(800, 100, 'Financial Modeling', 'ar', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(801, 101, 'Fashion', 'en', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(802, 101, 'Fashion', 'bn', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(803, 101, 'Fashion', 'hi', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(804, 101, 'Fashion', 'fr', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(805, 101, 'Fashion', 'es', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(806, 101, 'Fashion', 'id', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(807, 101, 'Fashion', 'de', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(808, 101, 'Fashion', 'ar', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(809, 102, 'Financial Services', 'en', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(810, 102, 'Financial Services', 'bn', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(811, 102, 'Financial Services', 'hi', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(812, 102, 'Financial Services', 'fr', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(813, 102, 'Financial Services', 'es', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(814, 102, 'Financial Services', 'id', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(815, 102, 'Financial Services', 'de', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(816, 102, 'Financial Services', 'ar', '2023-10-02 23:52:11', '2023-10-02 23:52:11'),
(817, 103, '.NET Framework', 'en', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(818, 103, '.NET Framework', 'bn', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(819, 103, '.NET Framework', 'hi', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(820, 103, '.NET Framework', 'fr', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(821, 103, '.NET Framework', 'es', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(822, 103, '.NET Framework', 'id', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(823, 103, '.NET Framework', 'de', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(824, 103, '.NET Framework', 'ar', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(825, 104, 'Leadership', 'en', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(826, 104, 'Leadership', 'bn', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(827, 104, 'Leadership', 'hi', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(828, 104, 'Leadership', 'fr', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(829, 104, 'Leadership', 'es', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(830, 104, 'Leadership', 'id', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(831, 104, 'Leadership', 'de', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(832, 104, 'Leadership', 'ar', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(833, 105, 'G++', 'en', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(834, 105, 'G++', 'bn', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(835, 105, 'G++', 'hi', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(836, 105, 'G++', 'fr', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(837, 105, 'G++', 'es', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(838, 105, 'G++', 'id', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(839, 105, 'G++', 'de', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(840, 105, 'G++', 'ar', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(841, 106, 'Government', 'en', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(842, 106, 'Government', 'bn', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(843, 106, 'Government', 'hi', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(844, 106, 'Government', 'fr', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(845, 106, 'Government', 'es', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(846, 106, 'Government', 'id', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(847, 106, 'Government', 'de', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(848, 106, 'Government', 'ar', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(849, 107, 'Oil and Gas', 'en', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(850, 107, 'Oil and Gas', 'bn', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(851, 107, 'Oil and Gas', 'hi', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(852, 107, 'Oil and Gas', 'fr', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(853, 107, 'Oil and Gas', 'es', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(854, 107, 'Oil and Gas', 'id', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(855, 107, 'Oil and Gas', 'de', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(856, 107, 'Oil and Gas', 'ar', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(857, 108, 'Git', 'en', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(858, 108, 'Git', 'bn', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(859, 108, 'Git', 'hi', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(860, 108, 'Git', 'fr', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(861, 108, 'Git', 'es', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(862, 108, 'Git', 'id', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(863, 108, 'Git', 'de', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(864, 108, 'Git', 'ar', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(865, 109, 'Gas', 'en', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(866, 109, 'Gas', 'bn', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(867, 109, 'Gas', 'hi', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(868, 109, 'Gas', 'fr', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(869, 109, 'Gas', 'es', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(870, 109, 'Gas', 'id', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(871, 109, 'Gas', 'de', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(872, 109, 'Gas', 'ar', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(873, 110, 'Grant Writing', 'en', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(874, 110, 'Grant Writing', 'bn', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(875, 110, 'Grant Writing', 'hi', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(876, 110, 'Grant Writing', 'fr', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(877, 110, 'Grant Writing', 'es', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(878, 110, 'Grant Writing', 'id', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(879, 110, 'Grant Writing', 'de', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(880, 110, 'Grant Writing', 'ar', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(881, 111, 'Lead Generation', 'en', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(882, 111, 'Lead Generation', 'bn', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(883, 111, 'Lead Generation', 'hi', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(884, 111, 'Lead Generation', 'fr', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(885, 111, 'Lead Generation', 'es', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(886, 111, 'Lead Generation', 'id', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(887, 111, 'Lead Generation', 'de', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(888, 111, 'Lead Generation', 'ar', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(889, 112, 'Google Analytics', 'en', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(890, 112, 'Google Analytics', 'bn', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(891, 112, 'Google Analytics', 'hi', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(892, 112, 'Google Analytics', 'fr', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(893, 112, 'Google Analytics', 'es', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(894, 112, 'Google Analytics', 'id', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(895, 112, 'Google Analytics', 'de', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(896, 112, 'Google Analytics', 'ar', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(897, 113, 'Fast-Moving Consumer Goods (FMCG)', 'en', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(898, 113, 'Fast-Moving Consumer Goods (FMCG)', 'bn', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(899, 113, 'Fast-Moving Consumer Goods (FMCG)', 'hi', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(900, 113, 'Fast-Moving Consumer Goods (FMCG)', 'fr', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(901, 113, 'Fast-Moving Consumer Goods (FMCG)', 'es', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(902, 113, 'Fast-Moving Consumer Goods (FMCG)', 'id', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(903, 113, 'Fast-Moving Consumer Goods (FMCG)', 'de', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(904, 113, 'Fast-Moving Consumer Goods (FMCG)', 'ar', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(905, 114, 'Corporate Governance', 'en', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(906, 114, 'Corporate Governance', 'bn', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(907, 114, 'Corporate Governance', 'hi', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(908, 114, 'Corporate Governance', 'fr', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(909, 114, 'Corporate Governance', 'es', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(910, 114, 'Corporate Governance', 'id', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(911, 114, 'Corporate Governance', 'de', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(912, 114, 'Corporate Governance', 'ar', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(913, 115, 'General Ledgers', 'en', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(914, 115, 'General Ledgers', 'bn', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(915, 115, 'General Ledgers', 'hi', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(916, 115, 'General Ledgers', 'fr', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(917, 115, 'General Ledgers', 'es', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(918, 115, 'General Ledgers', 'id', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(919, 115, 'General Ledgers', 'de', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(920, 115, 'General Ledgers', 'ar', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(921, 116, 'Sales', 'en', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(922, 116, 'Sales', 'bn', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(923, 116, 'Sales', 'hi', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(924, 116, 'Sales', 'fr', '2023-10-02 23:52:12', '2023-10-02 23:52:12'),
(925, 116, 'Sales', 'es', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(926, 116, 'Sales', 'id', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(927, 116, 'Sales', 'de', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(928, 116, 'Sales', 'ar', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(929, 117, 'Graphics', 'en', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(930, 117, 'Graphics', 'bn', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(931, 117, 'Graphics', 'hi', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(932, 117, 'Graphics', 'fr', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(933, 117, 'Graphics', 'es', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(934, 117, 'Graphics', 'id', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(935, 117, 'Graphics', 'de', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(936, 117, 'Graphics', 'ar', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(937, 118, 'Research Skills', 'en', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(938, 118, 'Research Skills', 'bn', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(939, 118, 'Research Skills', 'hi', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(940, 118, 'Research Skills', 'fr', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(941, 118, 'Research Skills', 'es', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(942, 118, 'Research Skills', 'id', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(943, 118, 'Research Skills', 'de', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(944, 118, 'Research Skills', 'ar', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(945, 119, 'Requirements Gathering', 'en', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(946, 119, 'Requirements Gathering', 'bn', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(947, 119, 'Requirements Gathering', 'hi', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(948, 119, 'Requirements Gathering', 'fr', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(949, 119, 'Requirements Gathering', 'es', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(950, 119, 'Requirements Gathering', 'id', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(951, 119, 'Requirements Gathering', 'de', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(952, 119, 'Requirements Gathering', 'ar', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(953, 120, 'Good Manufacturing Practice (GMP)', 'en', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(954, 120, 'Good Manufacturing Practice (GMP)', 'bn', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(955, 120, 'Good Manufacturing Practice (GMP)', 'hi', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(956, 120, 'Good Manufacturing Practice (GMP)', 'fr', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(957, 120, 'Good Manufacturing Practice (GMP)', 'es', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(958, 120, 'Good Manufacturing Practice (GMP)', 'id', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(959, 120, 'Good Manufacturing Practice (GMP)', 'de', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(960, 120, 'Good Manufacturing Practice (GMP)', 'ar', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(961, 121, 'German', 'en', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(962, 121, 'German', 'bn', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(963, 121, 'German', 'hi', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(964, 121, 'German', 'fr', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(965, 121, 'German', 'es', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(966, 121, 'German', 'id', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(967, 121, 'German', 'de', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(968, 121, 'German', 'ar', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(969, 122, 'Healthcare', 'en', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(970, 122, 'Healthcare', 'bn', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(971, 122, 'Healthcare', 'hi', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(972, 122, 'Healthcare', 'fr', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(973, 122, 'Healthcare', 'es', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(974, 122, 'Healthcare', 'id', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(975, 122, 'Healthcare', 'de', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(976, 122, 'Healthcare', 'ar', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(977, 123, 'Human Resources (HR)', 'en', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(978, 123, 'Human Resources (HR)', 'bn', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(979, 123, 'Human Resources (HR)', 'hi', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(980, 123, 'Human Resources (HR)', 'fr', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(981, 123, 'Human Resources (HR)', 'es', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(982, 123, 'Human Resources (HR)', 'id', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(983, 123, 'Human Resources (HR)', 'de', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(984, 123, 'Human Resources (HR)', 'ar', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(985, 124, 'Hospitals', 'en', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(986, 124, 'Hospitals', 'bn', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(987, 124, 'Hospitals', 'hi', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(988, 124, 'Hospitals', 'fr', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(989, 124, 'Hospitals', 'es', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(990, 124, 'Hospitals', 'id', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(991, 124, 'Hospitals', 'de', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(992, 124, 'Hospitals', 'ar', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(993, 125, 'Healthcare Management', 'en', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(994, 125, 'Healthcare Management', 'bn', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(995, 125, 'Healthcare Management', 'hi', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(996, 125, 'Healthcare Management', 'fr', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(997, 125, 'Healthcare Management', 'es', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(998, 125, 'Healthcare Management', 'id', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(999, 125, 'Healthcare Management', 'de', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(1000, 125, 'Healthcare Management', 'ar', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(1001, 126, 'Hospitality Industry', 'en', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(1002, 126, 'Hospitality Industry', 'bn', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(1003, 126, 'Hospitality Industry', 'hi', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(1004, 126, 'Hospitality Industry', 'fr', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(1005, 126, 'Hospitality Industry', 'es', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(1006, 126, 'Hospitality Industry', 'id', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(1007, 126, 'Hospitality Industry', 'de', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(1008, 126, 'Hospitality Industry', 'ar', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(1009, 127, 'HTML5', 'en', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(1010, 127, 'HTML5', 'bn', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(1011, 127, 'HTML5', 'hi', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(1012, 127, 'HTML5', 'fr', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(1013, 127, 'HTML5', 'es', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(1014, 127, 'HTML5', 'id', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(1015, 127, 'HTML5', 'de', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(1016, 127, 'HTML5', 'ar', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(1017, 128, 'Hotel Management', 'en', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(1018, 128, 'Hotel Management', 'bn', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(1019, 128, 'Hotel Management', 'hi', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(1020, 128, 'Hotel Management', 'fr', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(1021, 128, 'Hotel Management', 'es', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(1022, 128, 'Hotel Management', 'id', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(1023, 128, 'Hotel Management', 'de', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(1024, 128, 'Hotel Management', 'ar', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(1025, 129, 'Hospitality Management', 'en', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(1026, 129, 'Hospitality Management', 'bn', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(1027, 129, 'Hospitality Management', 'hi', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(1028, 129, 'Hospitality Management', 'fr', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(1029, 129, 'Hospitality Management', 'es', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(1030, 129, 'Hospitality Management', 'id', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(1031, 129, 'Hospitality Management', 'de', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(1032, 129, 'Hospitality Management', 'ar', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(1033, 130, 'Computer Hardware', 'en', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(1034, 130, 'Computer Hardware', 'bn', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(1035, 130, 'Computer Hardware', 'hi', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(1036, 130, 'Computer Hardware', 'fr', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(1037, 130, 'Computer Hardware', 'es', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(1038, 130, 'Computer Hardware', 'id', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(1039, 130, 'Computer Hardware', 'de', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(1040, 130, 'Computer Hardware', 'ar', '2023-10-02 23:52:13', '2023-10-02 23:52:13'),
(1041, 131, 'Healthcare Information Technology (HIT)', 'en', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1042, 131, 'Healthcare Information Technology (HIT)', 'bn', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1043, 131, 'Healthcare Information Technology (HIT)', 'hi', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1044, 131, 'Healthcare Information Technology (HIT)', 'fr', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1045, 131, 'Healthcare Information Technology (HIT)', 'es', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1046, 131, 'Healthcare Information Technology (HIT)', 'id', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1047, 131, 'Healthcare Information Technology (HIT)', 'de', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1048, 131, 'Healthcare Information Technology (HIT)', 'ar', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1049, 132, 'Mental Health', 'en', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1050, 132, 'Mental Health', 'bn', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1051, 132, 'Mental Health', 'hi', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1052, 132, 'Mental Health', 'fr', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1053, 132, 'Mental Health', 'es', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1054, 132, 'Mental Health', 'id', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1055, 132, 'Mental Health', 'de', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1056, 132, 'Mental Health', 'ar', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1057, 133, 'Public Health', 'en', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1058, 133, 'Public Health', 'bn', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1059, 133, 'Public Health', 'hi', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1060, 133, 'Public Health', 'fr', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1061, 133, 'Public Health', 'es', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1062, 133, 'Public Health', 'id', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1063, 133, 'Public Health', 'de', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1064, 133, 'Public Health', 'ar', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1065, 134, 'U.S. Health Insurance Portability and Accountability Act (HIPAA)', 'en', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1066, 134, 'U.S. Health Insurance Portability and Accountability Act (HIPAA)', 'bn', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1067, 134, 'U.S. Health Insurance Portability and Accountability Act (HIPAA)', 'hi', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1068, 134, 'U.S. Health Insurance Portability and Accountability Act (HIPAA)', 'fr', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1069, 134, 'U.S. Health Insurance Portability and Accountability Act (HIPAA)', 'es', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1070, 134, 'U.S. Health Insurance Portability and Accountability Act (HIPAA)', 'id', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1071, 134, 'U.S. Health Insurance Portability and Accountability Act (HIPAA)', 'de', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1072, 134, 'U.S. Health Insurance Portability and Accountability Act (HIPAA)', 'ar', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1073, 135, 'HR Consulting', 'en', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1074, 135, 'HR Consulting', 'bn', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1075, 135, 'HR Consulting', 'hi', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1076, 135, 'HR Consulting', 'fr', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1077, 135, 'HR Consulting', 'es', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1078, 135, 'HR Consulting', 'id', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1079, 135, 'HR Consulting', 'de', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1080, 135, 'HR Consulting', 'ar', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1081, 136, 'Inventory Management', 'en', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1082, 136, 'Inventory Management', 'bn', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1083, 136, 'Inventory Management', 'hi', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1084, 136, 'Inventory Management', 'fr', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1085, 136, 'Inventory Management', 'es', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1086, 136, 'Inventory Management', 'id', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1087, 136, 'Inventory Management', 'de', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1088, 136, 'Inventory Management', 'ar', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1089, 137, 'Adobe Illustrator', 'en', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1090, 137, 'Adobe Illustrator', 'bn', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1091, 137, 'Adobe Illustrator', 'hi', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1092, 137, 'Adobe Illustrator', 'fr', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1093, 137, 'Adobe Illustrator', 'es', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1094, 137, 'Adobe Illustrator', 'id', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1095, 137, 'Adobe Illustrator', 'de', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1096, 137, 'Adobe Illustrator', 'ar', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1097, 138, 'IT Integration', 'en', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1098, 138, 'IT Integration', 'bn', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1099, 138, 'IT Integration', 'hi', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1100, 138, 'IT Integration', 'fr', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1101, 138, 'IT Integration', 'es', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1102, 138, 'IT Integration', 'id', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1103, 138, 'IT Integration', 'de', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1104, 138, 'IT Integration', 'ar', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1105, 139, 'Business Intelligence (BI)', 'en', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1106, 139, 'Business Intelligence (BI)', 'bn', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1107, 139, 'Business Intelligence (BI)', 'hi', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1108, 139, 'Business Intelligence (BI)', 'fr', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1109, 139, 'Business Intelligence (BI)', 'es', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1110, 139, 'Business Intelligence (BI)', 'id', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1111, 139, 'Business Intelligence (BI)', 'de', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1112, 139, 'Business Intelligence (BI)', 'ar', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1113, 140, 'Adobe InDesign', 'en', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1114, 140, 'Adobe InDesign', 'bn', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1115, 140, 'Adobe InDesign', 'hi', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1116, 140, 'Adobe InDesign', 'fr', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1117, 140, 'Adobe InDesign', 'es', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1118, 140, 'Adobe InDesign', 'id', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1119, 140, 'Adobe InDesign', 'de', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1120, 140, 'Adobe InDesign', 'ar', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1121, 141, 'Insurance', 'en', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1122, 141, 'Insurance', 'bn', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1123, 141, 'Insurance', 'hi', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1124, 141, 'Insurance', 'fr', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1125, 141, 'Insurance', 'es', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1126, 141, 'Insurance', 'id', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1127, 141, 'Insurance', 'de', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1128, 141, 'Insurance', 'ar', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1129, 142, 'ITIL', 'en', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1130, 142, 'ITIL', 'bn', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1131, 142, 'ITIL', 'hi', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1132, 142, 'ITIL', 'fr', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1133, 142, 'ITIL', 'es', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1134, 142, 'ITIL', 'id', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1135, 142, 'ITIL', 'de', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1136, 142, 'ITIL', 'ar', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1137, 143, 'Investments', 'en', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1138, 143, 'Investments', 'bn', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1139, 143, 'Investments', 'hi', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1140, 143, 'Investments', 'fr', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1141, 143, 'Investments', 'es', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1142, 143, 'Investments', 'id', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1143, 143, 'Investments', 'de', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1144, 143, 'Investments', 'ar', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1145, 144, 'Interviewing', 'en', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1146, 144, 'Interviewing', 'bn', '2023-10-02 23:52:14', '2023-10-02 23:52:14'),
(1147, 144, 'Interviewing', 'hi', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1148, 144, 'Interviewing', 'fr', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1149, 144, 'Interviewing', 'es', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1150, 144, 'Interviewing', 'id', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1151, 144, 'Interviewing', 'de', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1152, 144, 'Interviewing', 'ar', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1153, 145, 'Information Technology', 'en', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1154, 145, 'Information Technology', 'bn', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1155, 145, 'Information Technology', 'hi', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1156, 145, 'Information Technology', 'fr', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1157, 145, 'Information Technology', 'es', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1158, 145, 'Information Technology', 'id', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1159, 145, 'Information Technology', 'de', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1160, 145, 'Information Technology', 'ar', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1161, 146, 'Internal Controls', 'en', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1162, 146, 'Internal Controls', 'bn', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1163, 146, 'Internal Controls', 'hi', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1164, 146, 'Internal Controls', 'fr', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1165, 146, 'Internal Controls', 'es', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1166, 146, 'Internal Controls', 'id', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1167, 146, 'Internal Controls', 'de', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1168, 146, 'Internal Controls', 'ar', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1169, 147, 'Interpersonal Skills', 'en', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1170, 147, 'Interpersonal Skills', 'bn', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1171, 147, 'Interpersonal Skills', 'hi', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1172, 147, 'Interpersonal Skills', 'fr', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1173, 147, 'Interpersonal Skills', 'es', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1174, 147, 'Interpersonal Skills', 'id', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1175, 147, 'Interpersonal Skills', 'de', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1176, 147, 'Interpersonal Skills', 'ar', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1177, 148, 'IT Service Management', 'en', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1178, 148, 'IT Service Management', 'bn', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1179, 148, 'IT Service Management', 'hi', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1180, 148, 'IT Service Management', 'fr', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1181, 148, 'IT Service Management', 'es', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1182, 148, 'IT Service Management', 'id', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1183, 148, 'IT Service Management', 'de', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1184, 148, 'IT Service Management', 'ar', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1185, 149, 'Java', 'en', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1186, 149, 'Java', 'bn', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1187, 149, 'Java', 'hi', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1188, 149, 'Java', 'fr', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1189, 149, 'Java', 'es', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1190, 149, 'Java', 'id', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1191, 149, 'Java', 'de', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1192, 149, 'Java', 'ar', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1193, 150, 'JavaScript', 'en', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1194, 150, 'JavaScript', 'bn', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1195, 150, 'JavaScript', 'hi', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1196, 150, 'JavaScript', 'fr', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1197, 150, 'JavaScript', 'es', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1198, 150, 'JavaScript', 'id', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1199, 150, 'JavaScript', 'de', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1200, 150, 'JavaScript', 'ar', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1201, 151, 'jQuery', 'en', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1202, 151, 'jQuery', 'bn', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1203, 151, 'jQuery', 'hi', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1204, 151, 'jQuery', 'fr', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1205, 151, 'jQuery', 'es', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1206, 151, 'jQuery', 'id', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1207, 151, 'jQuery', 'de', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1208, 151, 'jQuery', 'ar', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1209, 152, 'J#', 'en', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1210, 152, 'J#', 'bn', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1211, 152, 'J#', 'hi', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1212, 152, 'J#', 'fr', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1213, 152, 'J#', 'es', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1214, 152, 'J#', 'id', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1215, 152, 'J#', 'de', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1216, 152, 'J#', 'ar', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1217, 153, 'Journalism', 'en', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1218, 153, 'Journalism', 'bn', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1219, 153, 'Journalism', 'hi', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1220, 153, 'Journalism', 'fr', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1221, 153, 'Journalism', 'es', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1222, 153, 'Journalism', 'id', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1223, 153, 'Journalism', 'de', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1224, 153, 'Journalism', 'ar', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1225, 154, 'Jakarta EE', 'en', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1226, 154, 'Jakarta EE', 'bn', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1227, 154, 'Jakarta EE', 'hi', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1228, 154, 'Jakarta EE', 'fr', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1229, 154, 'Jakarta EE', 'es', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1230, 154, 'Jakarta EE', 'id', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1231, 154, 'Jakarta EE', 'de', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1232, 154, 'Jakarta EE', 'ar', '2023-10-02 23:52:15', '2023-10-02 23:52:15');
INSERT INTO `skill_translations` (`id`, `skill_id`, `name`, `locale`, `created_at`, `updated_at`) VALUES
(1233, 155, 'Jira', 'en', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1234, 155, 'Jira', 'bn', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1235, 155, 'Jira', 'hi', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1236, 155, 'Jira', 'fr', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1237, 155, 'Jira', 'es', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1238, 155, 'Jira', 'id', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1239, 155, 'Jira', 'de', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1240, 155, 'Jira', 'ar', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1241, 156, 'Node.js', 'en', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1242, 156, 'Node.js', 'bn', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1243, 156, 'Node.js', 'hi', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1244, 156, 'Node.js', 'fr', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1245, 156, 'Node.js', 'es', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1246, 156, 'Node.js', 'id', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1247, 156, 'Node.js', 'de', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1248, 156, 'Node.js', 'ar', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1249, 157, 'Core Java', 'en', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1250, 157, 'Core Java', 'bn', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1251, 157, 'Core Java', 'hi', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1252, 157, 'Core Java', 'fr', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1253, 157, 'Core Java', 'es', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1254, 157, 'Core Java', 'id', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1255, 157, 'Core Java', 'de', '2023-10-02 23:52:15', '2023-10-02 23:52:15'),
(1256, 157, 'Core Java', 'ar', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1257, 158, 'JSON', 'en', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1258, 158, 'JSON', 'bn', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1259, 158, 'JSON', 'hi', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1260, 158, 'JSON', 'fr', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1261, 158, 'JSON', 'es', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1262, 158, 'JSON', 'id', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1263, 158, 'JSON', 'de', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1264, 158, 'JSON', 'ar', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1265, 159, 'React.js', 'en', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1266, 159, 'React.js', 'bn', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1267, 159, 'React.js', 'hi', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1268, 159, 'React.js', 'fr', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1269, 159, 'React.js', 'es', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1270, 159, 'React.js', 'id', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1271, 159, 'React.js', 'de', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1272, 159, 'React.js', 'ar', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1273, 160, 'JavaServer Pages (JSP)', 'en', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1274, 160, 'JavaServer Pages (JSP)', 'bn', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1275, 160, 'JavaServer Pages (JSP)', 'hi', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1276, 160, 'JavaServer Pages (JSP)', 'fr', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1277, 160, 'JavaServer Pages (JSP)', 'es', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1278, 160, 'JavaServer Pages (JSP)', 'id', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1279, 160, 'JavaServer Pages (JSP)', 'de', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1280, 160, 'JavaServer Pages (JSP)', 'ar', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1281, 161, 'Criminal Justice', 'en', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1282, 161, 'Criminal Justice', 'bn', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1283, 161, 'Criminal Justice', 'hi', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1284, 161, 'Criminal Justice', 'fr', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1285, 161, 'Criminal Justice', 'es', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1286, 161, 'Criminal Justice', 'id', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1287, 161, 'Criminal Justice', 'de', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1288, 161, 'Criminal Justice', 'ar', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1289, 162, 'Online Journalism', 'en', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1290, 162, 'Online Journalism', 'bn', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1291, 162, 'Online Journalism', 'hi', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1292, 162, 'Online Journalism', 'fr', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1293, 162, 'Online Journalism', 'es', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1294, 162, 'Online Journalism', 'id', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1295, 162, 'Online Journalism', 'de', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1296, 162, 'Online Journalism', 'ar', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1297, 163, 'Jenkins', 'en', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1298, 163, 'Jenkins', 'bn', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1299, 163, 'Jenkins', 'hi', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1300, 163, 'Jenkins', 'fr', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1301, 163, 'Jenkins', 'es', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1302, 163, 'Jenkins', 'id', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1303, 163, 'Jenkins', 'de', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1304, 163, 'Jenkins', 'ar', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1305, 164, 'Journal Entries (Accounting)', 'en', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1306, 164, 'Journal Entries (Accounting)', 'bn', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1307, 164, 'Journal Entries (Accounting)', 'hi', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1308, 164, 'Journal Entries (Accounting)', 'fr', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1309, 164, 'Journal Entries (Accounting)', 'es', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1310, 164, 'Journal Entries (Accounting)', 'id', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1311, 164, 'Journal Entries (Accounting)', 'de', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1312, 164, 'Journal Entries (Accounting)', 'ar', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1313, 165, 'Joint Ventures', 'en', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1314, 165, 'Joint Ventures', 'bn', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1315, 165, 'Joint Ventures', 'hi', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1316, 165, 'Joint Ventures', 'fr', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1317, 165, 'Joint Ventures', 'es', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1318, 165, 'Joint Ventures', 'id', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1319, 165, 'Joint Ventures', 'de', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1320, 165, 'Joint Ventures', 'ar', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1321, 166, 'Joomla!', 'en', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1322, 166, 'Joomla!', 'bn', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1323, 166, 'Joomla!', 'hi', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1324, 166, 'Joomla!', 'fr', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1325, 166, 'Joomla!', 'es', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1326, 166, 'Joomla!', 'id', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1327, 166, 'Joomla!', 'de', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1328, 166, 'Joomla!', 'ar', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1329, 167, 'Kaizen', 'en', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1330, 167, 'Kaizen', 'bn', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1331, 167, 'Kaizen', 'hi', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1332, 167, 'Kaizen', 'fr', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1333, 167, 'Kaizen', 'es', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1334, 167, 'Kaizen', 'id', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1335, 167, 'Kaizen', 'de', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1336, 167, 'Kaizen', 'ar', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1337, 168, 'K-12 Education', 'en', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1338, 168, 'K-12 Education', 'bn', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1339, 168, 'K-12 Education', 'hi', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1340, 168, 'K-12 Education', 'fr', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1341, 168, 'K-12 Education', 'es', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1342, 168, 'K-12 Education', 'id', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1343, 168, 'K-12 Education', 'de', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1344, 168, 'K-12 Education', 'ar', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1345, 169, 'Key Account Development', 'en', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1346, 169, 'Key Account Development', 'bn', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1347, 169, 'Key Account Development', 'hi', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1348, 169, 'Key Account Development', 'fr', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1349, 169, 'Key Account Development', 'es', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1350, 169, 'Key Account Development', 'id', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1351, 169, 'Key Account Development', 'de', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1352, 169, 'Key Account Development', 'ar', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1353, 170, 'Kanban', 'en', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1354, 170, 'Kanban', 'bn', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1355, 170, 'Kanban', 'hi', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1356, 170, 'Kanban', 'fr', '2023-10-02 23:52:16', '2023-10-02 23:52:16'),
(1357, 170, 'Kanban', 'es', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1358, 170, 'Kanban', 'id', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1359, 170, 'Kanban', 'de', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1360, 170, 'Kanban', 'ar', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1361, 171, 'Key Performance Indicators', 'en', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1362, 171, 'Key Performance Indicators', 'bn', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1363, 171, 'Key Performance Indicators', 'hi', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1364, 171, 'Key Performance Indicators', 'fr', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1365, 171, 'Key Performance Indicators', 'es', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1366, 171, 'Key Performance Indicators', 'id', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1367, 171, 'Key Performance Indicators', 'de', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1368, 171, 'Key Performance Indicators', 'ar', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1369, 172, '401(k) Retirement Savings Plans', 'en', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1370, 172, '401(k) Retirement Savings Plans', 'bn', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1371, 172, '401(k) Retirement Savings Plans', 'hi', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1372, 172, '401(k) Retirement Savings Plans', 'fr', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1373, 172, '401(k) Retirement Savings Plans', 'es', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1374, 172, '401(k) Retirement Savings Plans', 'id', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1375, 172, '401(k) Retirement Savings Plans', 'de', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1376, 172, '401(k) Retirement Savings Plans', 'ar', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1377, 173, 'Accounting', 'en', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1378, 173, 'Accounting', 'bn', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1379, 173, 'Accounting', 'hi', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1380, 173, 'Accounting', 'fr', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1381, 173, 'Accounting', 'es', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1382, 173, 'Accounting', 'id', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1383, 173, 'Accounting', 'de', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1384, 173, 'Accounting', 'ar', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1385, 174, 'Knowledge Management', 'en', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1386, 174, 'Knowledge Management', 'bn', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1387, 174, 'Knowledge Management', 'hi', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1388, 174, 'Knowledge Management', 'fr', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1389, 174, 'Knowledge Management', 'es', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1390, 174, 'Knowledge Management', 'id', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1391, 174, 'Knowledge Management', 'de', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1392, 174, 'Knowledge Management', 'ar', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1393, 175, 'Project Management Body of Knowledge (PMBOK)', 'en', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1394, 175, 'Project Management Body of Knowledge (PMBOK)', 'bn', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1395, 175, 'Project Management Body of Knowledge (PMBOK)', 'hi', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1396, 175, 'Project Management Body of Knowledge (PMBOK)', 'fr', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1397, 175, 'Project Management Body of Knowledge (PMBOK)', 'es', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1398, 175, 'Project Management Body of Knowledge (PMBOK)', 'id', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1399, 175, 'Project Management Body of Knowledge (PMBOK)', 'de', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1400, 175, 'Project Management Body of Knowledge (PMBOK)', 'ar', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1401, 176, '10-Key Typing', 'en', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1402, 176, '10-Key Typing', 'bn', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1403, 176, '10-Key Typing', 'hi', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1404, 176, '10-Key Typing', 'fr', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1405, 176, '10-Key Typing', 'es', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1406, 176, '10-Key Typing', 'id', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1407, 176, '10-Key Typing', 'de', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1408, 176, '10-Key Typing', 'ar', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1409, 177, 'Product Knowledge', 'en', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1410, 177, 'Product Knowledge', 'bn', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1411, 177, 'Product Knowledge', 'hi', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1412, 177, 'Product Knowledge', 'fr', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1413, 177, 'Product Knowledge', 'es', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1414, 177, 'Product Knowledge', 'id', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1415, 177, 'Product Knowledge', 'de', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1416, 177, 'Product Knowledge', 'ar', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1417, 178, 'KPI Reporting', 'en', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1418, 178, 'KPI Reporting', 'bn', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1419, 178, 'KPI Reporting', 'hi', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1420, 178, 'KPI Reporting', 'fr', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1421, 178, 'KPI Reporting', 'es', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1422, 178, 'KPI Reporting', 'id', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1423, 178, 'KPI Reporting', 'de', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1424, 178, 'KPI Reporting', 'ar', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1425, 179, 'Kubernetes', 'en', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1426, 179, 'Kubernetes', 'bn', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1427, 179, 'Kubernetes', 'hi', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1428, 179, 'Kubernetes', 'fr', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1429, 179, 'Kubernetes', 'es', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1430, 179, 'Kubernetes', 'id', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1431, 179, 'Kubernetes', 'de', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1432, 179, 'Kubernetes', 'ar', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1433, 180, 'KYC Verification', 'en', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1434, 180, 'KYC Verification', 'bn', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1435, 180, 'KYC Verification', 'hi', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1436, 180, 'KYC Verification', 'fr', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1437, 180, 'KYC Verification', 'es', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1438, 180, 'KYC Verification', 'id', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1439, 180, 'KYC Verification', 'de', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1440, 180, 'KYC Verification', 'ar', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1441, 181, 'Keynote', 'en', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1442, 181, 'Keynote', 'bn', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1443, 181, 'Keynote', 'hi', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1444, 181, 'Keynote', 'fr', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1445, 181, 'Keynote', 'es', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1446, 181, 'Keynote', 'id', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1447, 181, 'Keynote', 'de', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1448, 181, 'Keynote', 'ar', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1449, 182, 'Keyword Research', 'en', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1450, 182, 'Keyword Research', 'bn', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1451, 182, 'Keyword Research', 'hi', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1452, 182, 'Keyword Research', 'fr', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1453, 182, 'Keyword Research', 'es', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1454, 182, 'Keyword Research', 'id', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1455, 182, 'Keyword Research', 'de', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1456, 182, 'Keyword Research', 'ar', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1457, 183, 'Knitwear', 'en', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1458, 183, 'Knitwear', 'bn', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1459, 183, 'Knitwear', 'hi', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1460, 183, 'Knitwear', 'fr', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1461, 183, 'Knitwear', 'es', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1462, 183, 'Knitwear', 'id', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1463, 183, 'Knitwear', 'de', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1464, 183, 'Knitwear', 'ar', '2023-10-02 23:52:17', '2023-10-02 23:52:17'),
(1465, 184, 'Team Leadership', 'en', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1466, 184, 'Team Leadership', 'bn', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1467, 184, 'Team Leadership', 'hi', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1468, 184, 'Team Leadership', 'fr', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1469, 184, 'Team Leadership', 'es', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1470, 184, 'Team Leadership', 'id', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1471, 184, 'Team Leadership', 'de', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1472, 184, 'Team Leadership', 'ar', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1473, 185, 'Logistics Management', 'en', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1474, 185, 'Logistics Management', 'bn', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1475, 185, 'Logistics Management', 'hi', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1476, 185, 'Logistics Management', 'fr', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1477, 185, 'Logistics Management', 'es', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1478, 185, 'Logistics Management', 'id', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1479, 185, 'Logistics Management', 'de', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1480, 185, 'Logistics Management', 'ar', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1481, 186, 'Linux', 'en', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1482, 186, 'Linux', 'bn', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1483, 186, 'Linux', 'hi', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1484, 186, 'Linux', 'fr', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1485, 186, 'Linux', 'es', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1486, 186, 'Linux', 'id', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1487, 186, 'Linux', 'de', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1488, 186, 'Linux', 'ar', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1489, 187, 'Lean Manufacturing', 'en', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1490, 187, 'Lean Manufacturing', 'bn', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1491, 187, 'Lean Manufacturing', 'hi', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1492, 187, 'Lean Manufacturing', 'fr', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1493, 187, 'Lean Manufacturing', 'es', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1494, 187, 'Lean Manufacturing', 'id', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1495, 187, 'Lean Manufacturing', 'de', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1496, 187, 'Lean Manufacturing', 'ar', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1497, 188, 'P&L Management', 'en', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1498, 188, 'P&L Management', 'bn', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1499, 188, 'P&L Management', 'hi', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1500, 188, 'P&L Management', 'fr', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1501, 188, 'P&L Management', 'es', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1502, 188, 'P&L Management', 'id', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1503, 188, 'P&L Management', 'de', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1504, 188, 'P&L Management', 'ar', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1505, 189, 'Legal Research', 'en', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1506, 189, 'Legal Research', 'bn', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1507, 189, 'Legal Research', 'hi', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1508, 189, 'Legal Research', 'fr', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1509, 189, 'Legal Research', 'es', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1510, 189, 'Legal Research', 'id', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1511, 189, 'Legal Research', 'de', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1512, 189, 'Legal Research', 'ar', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1513, 190, 'Management', 'en', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1514, 190, 'Management', 'bn', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1515, 190, 'Management', 'hi', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1516, 190, 'Management', 'fr', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1517, 190, 'Management', 'es', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1518, 190, 'Management', 'id', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1519, 190, 'Management', 'de', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1520, 190, 'Management', 'ar', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1521, 191, 'Legal Writing', 'en', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1522, 191, 'Legal Writing', 'bn', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1523, 191, 'Legal Writing', 'hi', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1524, 191, 'Legal Writing', 'fr', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1525, 191, 'Legal Writing', 'es', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1526, 191, 'Legal Writing', 'id', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1527, 191, 'Legal Writing', 'de', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1528, 191, 'Legal Writing', 'ar', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1529, 192, 'Litigation', 'en', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1530, 192, 'Litigation', 'bn', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1531, 192, 'Litigation', 'hi', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1532, 192, 'Litigation', 'fr', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1533, 192, 'Litigation', 'es', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1534, 192, 'Litigation', 'id', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1535, 192, 'Litigation', 'de', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1536, 192, 'Litigation', 'ar', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1537, 193, 'Educational Leadership', 'en', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1538, 193, 'Educational Leadership', 'bn', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1539, 193, 'Educational Leadership', 'hi', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1540, 193, 'Educational Leadership', 'fr', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1541, 193, 'Educational Leadership', 'es', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1542, 193, 'Educational Leadership', 'id', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1543, 193, 'Educational Leadership', 'de', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1544, 193, 'Educational Leadership', 'ar', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1545, 194, 'Logo Design', 'en', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1546, 194, 'Logo Design', 'bn', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1547, 194, 'Logo Design', 'hi', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1548, 194, 'Logo Design', 'fr', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1549, 194, 'Logo Design', 'es', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1550, 194, 'Logo Design', 'id', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1551, 194, 'Logo Design', 'de', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1552, 194, 'Logo Design', 'ar', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1553, 195, 'Corporate Law', 'en', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1554, 195, 'Corporate Law', 'bn', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1555, 195, 'Corporate Law', 'hi', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1556, 195, 'Corporate Law', 'fr', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1557, 195, 'Corporate Law', 'es', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1558, 195, 'Corporate Law', 'id', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1559, 195, 'Corporate Law', 'de', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1560, 195, 'Corporate Law', 'ar', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1561, 196, 'Loans', 'en', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1562, 196, 'Loans', 'bn', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1563, 196, 'Loans', 'hi', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1564, 196, 'Loans', 'fr', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1565, 196, 'Loans', 'es', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1566, 196, 'Loans', 'id', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1567, 196, 'Loans', 'de', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1568, 196, 'Loans', 'ar', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1569, 197, 'Microsoft Word', 'en', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1570, 197, 'Microsoft Word', 'bn', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1571, 197, 'Microsoft Word', 'hi', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1572, 197, 'Microsoft Word', 'fr', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1573, 197, 'Microsoft Word', 'es', '2023-10-02 23:52:18', '2023-10-02 23:52:18'),
(1574, 197, 'Microsoft Word', 'id', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1575, 197, 'Microsoft Word', 'de', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1576, 197, 'Microsoft Word', 'ar', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1577, 198, 'Social Media', 'en', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1578, 198, 'Social Media', 'bn', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1579, 198, 'Social Media', 'hi', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1580, 198, 'Social Media', 'fr', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1581, 198, 'Social Media', 'es', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1582, 198, 'Social Media', 'id', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1583, 198, 'Social Media', 'de', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1584, 198, 'Social Media', 'ar', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1585, 199, 'Marketing', 'en', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1586, 199, 'Marketing', 'bn', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1587, 199, 'Marketing', 'hi', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1588, 199, 'Marketing', 'fr', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1589, 199, 'Marketing', 'es', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1590, 199, 'Marketing', 'id', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1591, 199, 'Marketing', 'de', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1592, 199, 'Marketing', 'ar', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1593, 200, 'Marketing Strategy', 'en', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1594, 200, 'Marketing Strategy', 'bn', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1595, 200, 'Marketing Strategy', 'hi', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1596, 200, 'Marketing Strategy', 'fr', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1597, 200, 'Marketing Strategy', 'es', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1598, 200, 'Marketing Strategy', 'id', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1599, 200, 'Marketing Strategy', 'de', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1600, 200, 'Marketing Strategy', 'ar', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1601, 201, 'Sales Management', 'en', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1602, 201, 'Sales Management', 'bn', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1603, 201, 'Sales Management', 'hi', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1604, 201, 'Sales Management', 'fr', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1605, 201, 'Sales Management', 'es', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1606, 201, 'Sales Management', 'id', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1607, 201, 'Sales Management', 'de', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1608, 201, 'Sales Management', 'ar', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1609, 202, 'Time Management', 'en', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1610, 202, 'Time Management', 'bn', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1611, 202, 'Time Management', 'hi', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1612, 202, 'Time Management', 'fr', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1613, 202, 'Time Management', 'es', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1614, 202, 'Time Management', 'id', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1615, 202, 'Time Management', 'de', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1616, 202, 'Time Management', 'ar', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1617, 203, 'Team Management', 'en', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1618, 203, 'Team Management', 'bn', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1619, 203, 'Team Management', 'hi', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1620, 203, 'Team Management', 'fr', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1621, 203, 'Team Management', 'es', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1622, 203, 'Team Management', 'id', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1623, 203, 'Team Management', 'de', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1624, 203, 'Team Management', 'ar', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1625, 204, 'Account Management', 'en', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1626, 204, 'Account Management', 'bn', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1627, 204, 'Account Management', 'hi', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1628, 204, 'Account Management', 'fr', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1629, 204, 'Account Management', 'es', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1630, 204, 'Account Management', 'id', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1631, 204, 'Account Management', 'de', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1632, 204, 'Account Management', 'ar', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1633, 205, 'Social Media Marketing', 'en', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1634, 205, 'Social Media Marketing', 'bn', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1635, 205, 'Social Media Marketing', 'hi', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1636, 205, 'Social Media Marketing', 'fr', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1637, 205, 'Social Media Marketing', 'es', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1638, 205, 'Social Media Marketing', 'id', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1639, 205, 'Social Media Marketing', 'de', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1640, 205, 'Social Media Marketing', 'ar', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1641, 206, 'Operations Management', 'en', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1642, 206, 'Operations Management', 'bn', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1643, 206, 'Operations Management', 'hi', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1644, 206, 'Operations Management', 'fr', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1645, 206, 'Operations Management', 'es', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1646, 206, 'Operations Management', 'id', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1647, 206, 'Operations Management', 'de', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1648, 206, 'Operations Management', 'ar', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1649, 207, 'N+', 'en', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1650, 207, 'N+', 'bn', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1651, 207, 'N+', 'hi', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1652, 207, 'N+', 'fr', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1653, 207, 'N+', 'es', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1654, 207, 'N+', 'id', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1655, 207, 'N+', 'de', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1656, 207, 'N+', 'ar', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1657, 208, 'Negotiation', 'en', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1658, 208, 'Negotiation', 'bn', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1659, 208, 'Negotiation', 'hi', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1660, 208, 'Negotiation', 'fr', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1661, 208, 'Negotiation', 'es', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1662, 208, 'Negotiation', 'id', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1663, 208, 'Negotiation', 'de', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1664, 208, 'Negotiation', 'ar', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1665, 209, 'Nonprofit Organizations', 'en', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1666, 209, 'Nonprofit Organizations', 'bn', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1667, 209, 'Nonprofit Organizations', 'hi', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1668, 209, 'Nonprofit Organizations', 'fr', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1669, 209, 'Nonprofit Organizations', 'es', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1670, 209, 'Nonprofit Organizations', 'id', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1671, 209, 'Nonprofit Organizations', 'de', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1672, 209, 'Nonprofit Organizations', 'ar', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1673, 210, 'Networking', 'en', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1674, 210, 'Networking', 'bn', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1675, 210, 'Networking', 'hi', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1676, 210, 'Networking', 'fr', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1677, 210, 'Networking', 'es', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1678, 210, 'Networking', 'id', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1679, 210, 'Networking', 'de', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1680, 210, 'Networking', 'ar', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1681, 211, 'Nursing', 'en', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1682, 211, 'Nursing', 'bn', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1683, 211, 'Nursing', 'hi', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1684, 211, 'Nursing', 'fr', '2023-10-02 23:52:19', '2023-10-02 23:52:19'),
(1685, 211, 'Nursing', 'es', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1686, 211, 'Nursing', 'id', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1687, 211, 'Nursing', 'de', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1688, 211, 'Nursing', 'ar', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1689, 212, 'Network Administration', 'en', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1690, 212, 'Network Administration', 'bn', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1691, 212, 'Network Administration', 'hi', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1692, 212, 'Network Administration', 'fr', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1693, 212, 'Network Administration', 'es', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1694, 212, 'Network Administration', 'id', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1695, 212, 'Network Administration', 'de', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1696, 212, 'Network Administration', 'ar', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1697, 213, 'ASP.NET', 'en', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1698, 213, 'ASP.NET', 'bn', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1699, 213, 'ASP.NET', 'hi', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1700, 213, 'ASP.NET', 'fr', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1701, 213, 'ASP.NET', 'es', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1702, 213, 'ASP.NET', 'id', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1703, 213, 'ASP.NET', 'de', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1704, 213, 'ASP.NET', 'ar', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1705, 214, 'Network Security', 'en', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1706, 214, 'Network Security', 'bn', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1707, 214, 'Network Security', 'hi', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1708, 214, 'Network Security', 'fr', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1709, 214, 'Network Security', 'es', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1710, 214, 'Network Security', 'id', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1711, 214, 'Network Security', 'de', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1712, 214, 'Network Security', 'ar', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1713, 215, 'New Media', 'en', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1714, 215, 'New Media', 'bn', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1715, 215, 'New Media', 'hi', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1716, 215, 'New Media', 'fr', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1717, 215, 'New Media', 'es', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1718, 215, 'New Media', 'id', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1719, 215, 'New Media', 'de', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1720, 215, 'New Media', 'ar', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1721, 216, 'Newsletters', 'en', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1722, 216, 'Newsletters', 'bn', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1723, 216, 'Newsletters', 'hi', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1724, 216, 'Newsletters', 'fr', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1725, 216, 'Newsletters', 'es', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1726, 216, 'Newsletters', 'id', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1727, 216, 'Newsletters', 'de', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1728, 216, 'Newsletters', 'ar', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1729, 217, 'Nutrition', 'en', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1730, 217, 'Nutrition', 'bn', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1731, 217, 'Nutrition', 'hi', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1732, 217, 'Nutrition', 'fr', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1733, 217, 'Nutrition', 'es', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1734, 217, 'Nutrition', 'id', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1735, 217, 'Nutrition', 'de', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1736, 217, 'Nutrition', 'ar', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1737, 218, 'Critical Care Nursing', 'en', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1738, 218, 'Critical Care Nursing', 'bn', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1739, 218, 'Critical Care Nursing', 'hi', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1740, 218, 'Critical Care Nursing', 'fr', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1741, 218, 'Critical Care Nursing', 'es', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1742, 218, 'Critical Care Nursing', 'id', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1743, 218, 'Critical Care Nursing', 'de', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1744, 218, 'Critical Care Nursing', 'ar', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1745, 219, 'Network Design', 'en', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1746, 219, 'Network Design', 'bn', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1747, 219, 'Network Design', 'hi', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1748, 219, 'Network Design', 'fr', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1749, 219, 'Network Design', 'es', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1750, 219, 'Network Design', 'id', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1751, 219, 'Network Design', 'de', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1752, 219, 'Network Design', 'ar', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1753, 220, 'Microsoft Outlook', 'en', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1754, 220, 'Microsoft Outlook', 'bn', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1755, 220, 'Microsoft Outlook', 'hi', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1756, 220, 'Microsoft Outlook', 'fr', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1757, 220, 'Microsoft Outlook', 'es', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1758, 220, 'Microsoft Outlook', 'id', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1759, 220, 'Microsoft Outlook', 'de', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1760, 220, 'Microsoft Outlook', 'ar', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1761, 221, 'Sales Operations', 'en', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1762, 221, 'Sales Operations', 'bn', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1763, 221, 'Sales Operations', 'hi', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1764, 221, 'Sales Operations', 'fr', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1765, 221, 'Sales Operations', 'es', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1766, 221, 'Sales Operations', 'id', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1767, 221, 'Sales Operations', 'de', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1768, 221, 'Sales Operations', 'ar', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1769, 222, 'Online Marketing', 'en', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1770, 222, 'Online Marketing', 'bn', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1771, 222, 'Online Marketing', 'hi', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1772, 222, 'Online Marketing', 'fr', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1773, 222, 'Online Marketing', 'es', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1774, 222, 'Online Marketing', 'id', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1775, 222, 'Online Marketing', 'de', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1776, 222, 'Online Marketing', 'ar', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1777, 223, 'Online Advertising', 'en', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1778, 223, 'Online Advertising', 'bn', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1779, 223, 'Online Advertising', 'hi', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1780, 223, 'Online Advertising', 'fr', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1781, 223, 'Online Advertising', 'es', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1782, 223, 'Online Advertising', 'id', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1783, 223, 'Online Advertising', 'de', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1784, 223, 'Online Advertising', 'ar', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1785, 224, 'Office Administration', 'en', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1786, 224, 'Office Administration', 'bn', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1787, 224, 'Office Administration', 'hi', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1788, 224, 'Office Administration', 'fr', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1789, 224, 'Office Administration', 'es', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1790, 224, 'Office Administration', 'id', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1791, 224, 'Office Administration', 'de', '2023-10-02 23:52:20', '2023-10-02 23:52:20'),
(1792, 224, 'Office Administration', 'ar', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1793, 225, 'Organization Skills', 'en', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1794, 225, 'Organization Skills', 'bn', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1795, 225, 'Organization Skills', 'hi', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1796, 225, 'Organization Skills', 'fr', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1797, 225, 'Organization Skills', 'es', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1798, 225, 'Organization Skills', 'id', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1799, 225, 'Organization Skills', 'de', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1800, 225, 'Organization Skills', 'ar', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1801, 226, 'Operating Systems', 'en', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1802, 226, 'Operating Systems', 'bn', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1803, 226, 'Operating Systems', 'hi', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1804, 226, 'Operating Systems', 'fr', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1805, 226, 'Operating Systems', 'es', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1806, 226, 'Operating Systems', 'id', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1807, 226, 'Operating Systems', 'de', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1808, 226, 'Operating Systems', 'ar', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1809, 227, 'Quality Assurance', 'en', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1810, 227, 'Quality Assurance', 'bn', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1811, 227, 'Quality Assurance', 'hi', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1812, 227, 'Quality Assurance', 'fr', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1813, 227, 'Quality Assurance', 'es', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1814, 227, 'Quality Assurance', 'id', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1815, 227, 'Quality Assurance', 'de', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1816, 227, 'Quality Assurance', 'ar', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1817, 228, 'Quality Management', 'en', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1818, 228, 'Quality Management', 'bn', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1819, 228, 'Quality Management', 'hi', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1820, 228, 'Quality Management', 'fr', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1821, 228, 'Quality Management', 'es', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1822, 228, 'Quality Management', 'id', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1823, 228, 'Quality Management', 'de', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1824, 228, 'Quality Management', 'ar', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1825, 229, 'Qualitative Research', 'en', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1826, 229, 'Qualitative Research', 'bn', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1827, 229, 'Qualitative Research', 'hi', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1828, 229, 'Qualitative Research', 'fr', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1829, 229, 'Qualitative Research', 'es', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1830, 229, 'Qualitative Research', 'id', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1831, 229, 'Qualitative Research', 'de', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1832, 229, 'Qualitative Research', 'ar', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1833, 230, 'QuickBooks', 'en', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1834, 230, 'QuickBooks', 'bn', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1835, 230, 'QuickBooks', 'hi', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1836, 230, 'QuickBooks', 'fr', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1837, 230, 'QuickBooks', 'es', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1838, 230, 'QuickBooks', 'id', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1839, 230, 'QuickBooks', 'de', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1840, 230, 'QuickBooks', 'ar', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1841, 231, 'Quality Control', 'en', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1842, 231, 'Quality Control', 'bn', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1843, 231, 'Quality Control', 'hi', '2023-10-02 23:52:21', '2023-10-02 23:52:21');
INSERT INTO `skill_translations` (`id`, `skill_id`, `name`, `locale`, `created_at`, `updated_at`) VALUES
(1844, 231, 'Quality Control', 'fr', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1845, 231, 'Quality Control', 'es', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1846, 231, 'Quality Control', 'id', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1847, 231, 'Quality Control', 'de', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1848, 231, 'Quality Control', 'ar', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1849, 232, 'Quality System', 'en', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1850, 232, 'Quality System', 'bn', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1851, 232, 'Quality System', 'hi', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1852, 232, 'Quality System', 'fr', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1853, 232, 'Quality System', 'es', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1854, 232, 'Quality System', 'id', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1855, 232, 'Quality System', 'de', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1856, 232, 'Quality System', 'ar', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1857, 233, 'Quantitative Research', 'en', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1858, 233, 'Quantitative Research', 'bn', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1859, 233, 'Quantitative Research', 'hi', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1860, 233, 'Quantitative Research', 'fr', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1861, 233, 'Quantitative Research', 'es', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1862, 233, 'Quantitative Research', 'id', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1863, 233, 'Quantitative Research', 'de', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1864, 233, 'Quantitative Research', 'ar', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1865, 234, 'Quality Auditing', 'en', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1866, 234, 'Quality Auditing', 'bn', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1867, 234, 'Quality Auditing', 'hi', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1868, 234, 'Quality Auditing', 'fr', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1869, 234, 'Quality Auditing', 'es', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1870, 234, 'Quality Auditing', 'id', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1871, 234, 'Quality Auditing', 'de', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1872, 234, 'Quality Auditing', 'ar', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1873, 235, 'Micro Focus Quality Center', 'en', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1874, 235, 'Micro Focus Quality Center', 'bn', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1875, 235, 'Micro Focus Quality Center', 'hi', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1876, 235, 'Micro Focus Quality Center', 'fr', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1877, 235, 'Micro Focus Quality Center', 'es', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1878, 235, 'Micro Focus Quality Center', 'id', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1879, 235, 'Micro Focus Quality Center', 'de', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1880, 235, 'Micro Focus Quality Center', 'ar', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1881, 236, 'Software Quality Assurance', 'en', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1882, 236, 'Software Quality Assurance', 'bn', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1883, 236, 'Software Quality Assurance', 'hi', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1884, 236, 'Software Quality Assurance', 'fr', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1885, 236, 'Software Quality Assurance', 'es', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1886, 236, 'Software Quality Assurance', 'id', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1887, 236, 'Software Quality Assurance', 'de', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1888, 236, 'Software Quality Assurance', 'ar', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1889, 237, 'Q#', 'en', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1890, 237, 'Q#', 'bn', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1891, 237, 'Q#', 'hi', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1892, 237, 'Q#', 'fr', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1893, 237, 'Q#', 'es', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1894, 237, 'Q#', 'id', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1895, 237, 'Q#', 'de', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1896, 237, 'Q#', 'ar', '2023-10-02 23:52:21', '2023-10-02 23:52:21'),
(1897, 238, 'Analytical Skills', 'en', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1898, 238, 'Analytical Skills', 'bn', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1899, 238, 'Analytical Skills', 'hi', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1900, 238, 'Analytical Skills', 'fr', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1901, 238, 'Analytical Skills', 'es', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1902, 238, 'Analytical Skills', 'id', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1903, 238, 'Analytical Skills', 'de', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1904, 238, 'Analytical Skills', 'ar', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1905, 239, 'SQL', 'en', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1906, 239, 'SQL', 'bn', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1907, 239, 'SQL', 'hi', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1908, 239, 'SQL', 'fr', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1909, 239, 'SQL', 'es', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1910, 239, 'SQL', 'id', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1911, 239, 'SQL', 'de', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1912, 239, 'SQL', 'ar', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1913, 240, 'Advanced Product Quality Planning (APQP)', 'en', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1914, 240, 'Advanced Product Quality Planning (APQP)', 'bn', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1915, 240, 'Advanced Product Quality Planning (APQP)', 'hi', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1916, 240, 'Advanced Product Quality Planning (APQP)', 'fr', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1917, 240, 'Advanced Product Quality Planning (APQP)', 'es', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1918, 240, 'Advanced Product Quality Planning (APQP)', 'id', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1919, 240, 'Advanced Product Quality Planning (APQP)', 'de', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1920, 240, 'Advanced Product Quality Planning (APQP)', 'ar', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1921, 241, 'Quantity Surveying', 'en', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1922, 241, 'Quantity Surveying', 'bn', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1923, 241, 'Quantity Surveying', 'hi', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1924, 241, 'Quantity Surveying', 'fr', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1925, 241, 'Quantity Surveying', 'es', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1926, 241, 'Quantity Surveying', 'id', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1927, 241, 'Quantity Surveying', 'de', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1928, 241, 'Quantity Surveying', 'ar', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1929, 242, 'Language Integrated Query (LINQ)', 'en', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1930, 242, 'Language Integrated Query (LINQ)', 'bn', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1931, 242, 'Language Integrated Query (LINQ)', 'hi', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1932, 242, 'Language Integrated Query (LINQ)', 'fr', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1933, 242, 'Language Integrated Query (LINQ)', 'es', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1934, 242, 'Language Integrated Query (LINQ)', 'id', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1935, 242, 'Language Integrated Query (LINQ)', 'de', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1936, 242, 'Language Integrated Query (LINQ)', 'ar', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1937, 243, 'R&R', 'en', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1938, 243, 'R&R', 'bn', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1939, 243, 'R&R', 'hi', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1940, 243, 'R&R', 'fr', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1941, 243, 'R&R', 'es', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1942, 243, 'R&R', 'id', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1943, 243, 'R&R', 'de', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1944, 243, 'R&R', 'ar', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1945, 244, 'Retail', 'en', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1946, 244, 'Retail', 'bn', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1947, 244, 'Retail', 'hi', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1948, 244, 'Retail', 'fr', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1949, 244, 'Retail', 'es', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1950, 244, 'Retail', 'id', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1951, 244, 'Retail', 'de', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1952, 244, 'Retail', 'ar', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1953, 245, 'Recruiting', 'en', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1954, 245, 'Recruiting', 'bn', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1955, 245, 'Recruiting', 'hi', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1956, 245, 'Recruiting', 'fr', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1957, 245, 'Recruiting', 'es', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1958, 245, 'Recruiting', 'id', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1959, 245, 'Recruiting', 'de', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1960, 245, 'Recruiting', 'ar', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1961, 246, 'Risk Management', 'en', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1962, 246, 'Risk Management', 'bn', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1963, 246, 'Risk Management', 'hi', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1964, 246, 'Risk Management', 'fr', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1965, 246, 'Risk Management', 'es', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1966, 246, 'Risk Management', 'id', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1967, 246, 'Risk Management', 'de', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1968, 246, 'Risk Management', 'ar', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1969, 247, 'Market Research', 'en', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1970, 247, 'Market Research', 'bn', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1971, 247, 'Market Research', 'hi', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1972, 247, 'Market Research', 'fr', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1973, 247, 'Market Research', 'es', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1974, 247, 'Market Research', 'id', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1975, 247, 'Market Research', 'de', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1976, 247, 'Market Research', 'ar', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1977, 248, 'Requirements Analysis', 'en', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1978, 248, 'Requirements Analysis', 'bn', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1979, 248, 'Requirements Analysis', 'hi', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1980, 248, 'Requirements Analysis', 'fr', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1981, 248, 'Requirements Analysis', 'es', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1982, 248, 'Requirements Analysis', 'id', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1983, 248, 'Requirements Analysis', 'de', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1984, 248, 'Requirements Analysis', 'ar', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1985, 249, 'R (Programming Language)', 'en', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1986, 249, 'R (Programming Language)', 'bn', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1987, 249, 'R (Programming Language)', 'hi', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1988, 249, 'R (Programming Language)', 'fr', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1989, 249, 'R (Programming Language)', 'es', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1990, 249, 'R (Programming Language)', 'id', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1991, 249, 'R (Programming Language)', 'de', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1992, 249, 'R (Programming Language)', 'ar', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1993, 250, 'Clinical Research', 'en', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1994, 250, 'Clinical Research', 'bn', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1995, 250, 'Clinical Research', 'hi', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1996, 250, 'Clinical Research', 'fr', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1997, 250, 'Clinical Research', 'es', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1998, 250, 'Clinical Research', 'id', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(1999, 250, 'Clinical Research', 'de', '2023-10-02 23:52:22', '2023-10-02 23:52:22'),
(2000, 250, 'Clinical Research', 'ar', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2001, 251, 'A++', 'en', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2002, 251, 'A++', 'bn', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2003, 251, 'A++', 'hi', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2004, 251, 'A++', 'fr', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2005, 251, 'A++', 'es', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2006, 251, 'A++', 'id', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2007, 251, 'A++', 'de', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2008, 251, 'A++', 'ar', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2009, 252, 'AutoCAD', 'en', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2010, 252, 'AutoCAD', 'bn', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2011, 252, 'AutoCAD', 'hi', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2012, 252, 'AutoCAD', 'fr', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2013, 252, 'AutoCAD', 'es', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2014, 252, 'AutoCAD', 'id', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2015, 252, 'AutoCAD', 'de', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2016, 252, 'AutoCAD', 'ar', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2017, 253, 'Business Analysis', 'en', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2018, 253, 'Business Analysis', 'bn', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2019, 253, 'Business Analysis', 'hi', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2020, 253, 'Business Analysis', 'fr', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2021, 253, 'Business Analysis', 'es', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2022, 253, 'Business Analysis', 'id', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2023, 253, 'Business Analysis', 'de', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2024, 253, 'Business Analysis', 'ar', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2025, 254, 'Advertising', 'en', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2026, 254, 'Advertising', 'bn', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2027, 254, 'Advertising', 'hi', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2028, 254, 'Advertising', 'fr', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2029, 254, 'Advertising', 'es', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2030, 254, 'Advertising', 'id', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2031, 254, 'Advertising', 'de', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2032, 254, 'Advertising', 'ar', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2033, 255, 'Mergers & Acquisitions (M&A)', 'en', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2034, 255, 'Mergers & Acquisitions (M&A)', 'bn', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2035, 255, 'Mergers & Acquisitions (M&A)', 'hi', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2036, 255, 'Mergers & Acquisitions (M&A)', 'fr', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2037, 255, 'Mergers & Acquisitions (M&A)', 'es', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2038, 255, 'Mergers & Acquisitions (M&A)', 'id', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2039, 255, 'Mergers & Acquisitions (M&A)', 'de', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2040, 255, 'Mergers & Acquisitions (M&A)', 'ar', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2041, 256, 'Software as a Service (SaaS)', 'en', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2042, 256, 'Software as a Service (SaaS)', 'bn', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2043, 256, 'Software as a Service (SaaS)', 'hi', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2044, 256, 'Software as a Service (SaaS)', 'fr', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2045, 256, 'Software as a Service (SaaS)', 'es', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2046, 256, 'Software as a Service (SaaS)', 'id', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2047, 256, 'Software as a Service (SaaS)', 'de', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2048, 256, 'Software as a Service (SaaS)', 'ar', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2049, 257, 'Agile Methodologies', 'en', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2050, 257, 'Agile Methodologies', 'bn', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2051, 257, 'Agile Methodologies', 'hi', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2052, 257, 'Agile Methodologies', 'fr', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2053, 257, 'Agile Methodologies', 'es', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2054, 257, 'Agile Methodologies', 'id', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2055, 257, 'Agile Methodologies', 'de', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2056, 257, 'Agile Methodologies', 'ar', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2057, 258, 'Auditing', 'en', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2058, 258, 'Auditing', 'bn', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2059, 258, 'Auditing', 'hi', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2060, 258, 'Auditing', 'fr', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2061, 258, 'Auditing', 'es', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2062, 258, 'Auditing', 'id', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2063, 258, 'Auditing', 'de', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2064, 258, 'Auditing', 'ar', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2065, 259, 'Business Strategy', 'en', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2066, 259, 'Business Strategy', 'bn', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2067, 259, 'Business Strategy', 'hi', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2068, 259, 'Business Strategy', 'fr', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2069, 259, 'Business Strategy', 'es', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2070, 259, 'Business Strategy', 'id', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2071, 259, 'Business Strategy', 'de', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2072, 259, 'Business Strategy', 'ar', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2073, 260, 'Team Building', 'en', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2074, 260, 'Team Building', 'bn', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2075, 260, 'Team Building', 'hi', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2076, 260, 'Team Building', 'fr', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2077, 260, 'Team Building', 'es', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2078, 260, 'Team Building', 'id', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2079, 260, 'Team Building', 'de', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2080, 260, 'Team Building', 'ar', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2081, 261, 'Budgeting', 'en', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2082, 261, 'Budgeting', 'bn', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2083, 261, 'Budgeting', 'hi', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2084, 261, 'Budgeting', 'fr', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2085, 261, 'Budgeting', 'es', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2086, 261, 'Budgeting', 'id', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2087, 261, 'Budgeting', 'de', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2088, 261, 'Budgeting', 'ar', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2089, 262, 'Banking', 'en', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2090, 262, 'Banking', 'bn', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2091, 262, 'Banking', 'hi', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2092, 262, 'Banking', 'fr', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2093, 262, 'Banking', 'es', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2094, 262, 'Banking', 'id', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2095, 262, 'Banking', 'de', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2096, 262, 'Banking', 'ar', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2097, 263, 'Business-to-Business (B2B)', 'en', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2098, 263, 'Business-to-Business (B2B)', 'bn', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2099, 263, 'Business-to-Business (B2B)', 'hi', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2100, 263, 'Business-to-Business (B2B)', 'fr', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2101, 263, 'Business-to-Business (B2B)', 'es', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2102, 263, 'Business-to-Business (B2B)', 'id', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2103, 263, 'Business-to-Business (B2B)', 'de', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2104, 263, 'Business-to-Business (B2B)', 'ar', '2023-10-02 23:52:23', '2023-10-02 23:52:23'),
(2105, 264, 'Blogging', 'en', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2106, 264, 'Blogging', 'bn', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2107, 264, 'Blogging', 'hi', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2108, 264, 'Blogging', 'fr', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2109, 264, 'Blogging', 'es', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2110, 264, 'Blogging', 'id', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2111, 264, 'Blogging', 'de', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2112, 264, 'Blogging', 'ar', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2113, 265, 'Business Process', 'en', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2114, 265, 'Business Process', 'bn', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2115, 265, 'Business Process', 'hi', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2116, 265, 'Business Process', 'fr', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2117, 265, 'Business Process', 'es', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2118, 265, 'Business Process', 'id', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2119, 265, 'Business Process', 'de', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2120, 265, 'Business Process', 'ar', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2121, 266, 'Brand Development', 'en', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2122, 266, 'Brand Development', 'bn', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2123, 266, 'Brand Development', 'hi', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2124, 266, 'Brand Development', 'fr', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2125, 266, 'Brand Development', 'es', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2126, 266, 'Brand Development', 'id', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2127, 266, 'Brand Development', 'de', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2128, 266, 'Brand Development', 'ar', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2129, 267, 'Small Business', 'en', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2130, 267, 'Small Business', 'bn', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2131, 267, 'Small Business', 'hi', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2132, 267, 'Small Business', 'fr', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2133, 267, 'Small Business', 'es', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2134, 267, 'Small Business', 'id', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2135, 267, 'Small Business', 'de', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2136, 267, 'Small Business', 'ar', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2137, 268, 'Brand Management', 'en', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2138, 268, 'Brand Management', 'bn', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2139, 268, 'Brand Management', 'hi', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2140, 268, 'Brand Management', 'fr', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2141, 268, 'Brand Management', 'es', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2142, 268, 'Brand Management', 'id', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2143, 268, 'Brand Management', 'de', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2144, 268, 'Brand Management', 'ar', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2145, 269, 'Alpine JS', 'en', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2146, 269, 'Alpine JS', 'bn', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2147, 269, 'Alpine JS', 'hi', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2148, 269, 'Alpine JS', 'fr', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2149, 269, 'Alpine JS', 'es', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2150, 269, 'Alpine JS', 'id', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2151, 269, 'Alpine JS', 'de', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2152, 269, 'Alpine JS', 'ar', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2153, 270, 'Livewire', 'en', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2154, 270, 'Livewire', 'bn', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2155, 270, 'Livewire', 'hi', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2156, 270, 'Livewire', 'fr', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2157, 270, 'Livewire', 'es', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2158, 270, 'Livewire', 'id', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2159, 270, 'Livewire', 'de', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2160, 270, 'Livewire', 'ar', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2161, 271, 'Tailwind css', 'en', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2162, 271, 'Tailwind css', 'bn', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2163, 271, 'Tailwind css', 'hi', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2164, 271, 'Tailwind css', 'fr', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2165, 271, 'Tailwind css', 'es', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2166, 271, 'Tailwind css', 'id', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2167, 271, 'Tailwind css', 'de', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2168, 271, 'Tailwind css', 'ar', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2169, 272, 'Inertia JS', 'en', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2170, 272, 'Inertia JS', 'bn', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2171, 272, 'Inertia JS', 'hi', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2172, 272, 'Inertia JS', 'fr', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2173, 272, 'Inertia JS', 'es', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2174, 272, 'Inertia JS', 'id', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2175, 272, 'Inertia JS', 'de', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2176, 272, 'Inertia JS', 'ar', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2177, 273, 'TDD', 'en', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2178, 273, 'TDD', 'bn', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2179, 273, 'TDD', 'hi', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2180, 273, 'TDD', 'fr', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2181, 273, 'TDD', 'es', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2182, 273, 'TDD', 'id', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2183, 273, 'TDD', 'de', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2184, 273, 'TDD', 'ar', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2185, 274, 'PEST PHP', 'en', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2186, 274, 'PEST PHP', 'bn', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2187, 274, 'PEST PHP', 'hi', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2188, 274, 'PEST PHP', 'fr', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2189, 274, 'PEST PHP', 'es', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2190, 274, 'PEST PHP', 'id', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2191, 274, 'PEST PHP', 'de', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2192, 274, 'PEST PHP', 'ar', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2193, 275, 'Wordpress', 'en', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2194, 275, 'Wordpress', 'bn', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2195, 275, 'Wordpress', 'hi', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2196, 275, 'Wordpress', 'fr', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2197, 275, 'Wordpress', 'es', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2198, 275, 'Wordpress', 'id', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2199, 275, 'Wordpress', 'de', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2200, 275, 'Wordpress', 'ar', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2201, 276, 'Drupal', 'en', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2202, 276, 'Drupal', 'bn', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2203, 276, 'Drupal', 'hi', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2204, 276, 'Drupal', 'fr', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2205, 276, 'Drupal', 'es', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2206, 276, 'Drupal', 'id', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2207, 276, 'Drupal', 'de', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2208, 276, 'Drupal', 'ar', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2209, 277, 'Symfony', 'en', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2210, 277, 'Symfony', 'bn', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2211, 277, 'Symfony', 'hi', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2212, 277, 'Symfony', 'fr', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2213, 277, 'Symfony', 'es', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2214, 277, 'Symfony', 'id', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2215, 277, 'Symfony', 'de', '2023-10-02 23:52:24', '2023-10-02 23:52:24'),
(2216, 277, 'Symfony', 'ar', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2217, 278, 'Codignator', 'en', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2218, 278, 'Codignator', 'bn', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2219, 278, 'Codignator', 'hi', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2220, 278, 'Codignator', 'fr', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2221, 278, 'Codignator', 'es', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2222, 278, 'Codignator', 'id', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2223, 278, 'Codignator', 'de', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2224, 278, 'Codignator', 'ar', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2225, 279, 'Flask', 'en', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2226, 279, 'Flask', 'bn', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2227, 279, 'Flask', 'hi', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2228, 279, 'Flask', 'fr', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2229, 279, 'Flask', 'es', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2230, 279, 'Flask', 'id', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2231, 279, 'Flask', 'de', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2232, 279, 'Flask', 'ar', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2233, 280, 'Pinia', 'en', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2234, 280, 'Pinia', 'bn', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2235, 280, 'Pinia', 'hi', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2236, 280, 'Pinia', 'fr', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2237, 280, 'Pinia', 'es', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2238, 280, 'Pinia', 'id', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2239, 280, 'Pinia', 'de', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2240, 280, 'Pinia', 'ar', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2241, 281, 'JEST', 'en', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2242, 281, 'JEST', 'bn', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2243, 281, 'JEST', 'hi', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2244, 281, 'JEST', 'fr', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2245, 281, 'JEST', 'es', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2246, 281, 'JEST', 'id', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2247, 281, 'JEST', 'de', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2248, 281, 'JEST', 'ar', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2249, 282, 'Oracal', 'en', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2250, 282, 'Oracal', 'bn', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2251, 282, 'Oracal', 'hi', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2252, 282, 'Oracal', 'fr', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2253, 282, 'Oracal', 'es', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2254, 282, 'Oracal', 'id', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2255, 282, 'Oracal', 'de', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2256, 282, 'Oracal', 'ar', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2257, 283, 'MS Sql', 'en', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2258, 283, 'MS Sql', 'bn', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2259, 283, 'MS Sql', 'hi', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2260, 283, 'MS Sql', 'fr', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2261, 283, 'MS Sql', 'es', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2262, 283, 'MS Sql', 'id', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2263, 283, 'MS Sql', 'de', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2264, 283, 'MS Sql', 'ar', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2265, 284, 'Node', 'en', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2266, 284, 'Node', 'bn', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2267, 284, 'Node', 'hi', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2268, 284, 'Node', 'fr', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2269, 284, 'Node', 'es', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2270, 284, 'Node', 'id', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2271, 284, 'Node', 'de', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2272, 284, 'Node', 'ar', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2273, 285, 'Angular JS', 'en', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2274, 285, 'Angular JS', 'bn', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2275, 285, 'Angular JS', 'hi', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2276, 285, 'Angular JS', 'fr', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2277, 285, 'Angular JS', 'es', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2278, 285, 'Angular JS', 'id', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2279, 285, 'Angular JS', 'de', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2280, 285, 'Angular JS', 'ar', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2281, 286, 'Ruby On Rails', 'en', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2282, 286, 'Ruby On Rails', 'bn', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2283, 286, 'Ruby On Rails', 'hi', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2284, 286, 'Ruby On Rails', 'fr', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2285, 286, 'Ruby On Rails', 'es', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2286, 286, 'Ruby On Rails', 'id', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2287, 286, 'Ruby On Rails', 'de', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2288, 286, 'Ruby On Rails', 'ar', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2289, 287, 'Bootstrap', 'en', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2290, 287, 'Bootstrap', 'bn', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2291, 287, 'Bootstrap', 'hi', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2292, 287, 'Bootstrap', 'fr', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2293, 287, 'Bootstrap', 'es', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2294, 287, 'Bootstrap', 'id', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2295, 287, 'Bootstrap', 'de', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2296, 287, 'Bootstrap', 'ar', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2297, 288, 'PHPmyadmin', 'en', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2298, 288, 'PHPmyadmin', 'bn', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2299, 288, 'PHPmyadmin', 'hi', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2300, 288, 'PHPmyadmin', 'fr', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2301, 288, 'PHPmyadmin', 'es', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2302, 288, 'PHPmyadmin', 'id', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2303, 288, 'PHPmyadmin', 'de', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2304, 288, 'PHPmyadmin', 'ar', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2305, 289, 'Cloud Computing', 'en', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2306, 289, 'Cloud Computing', 'bn', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2307, 289, 'Cloud Computing', 'hi', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2308, 289, 'Cloud Computing', 'fr', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2309, 289, 'Cloud Computing', 'es', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2310, 289, 'Cloud Computing', 'id', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2311, 289, 'Cloud Computing', 'de', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2312, 289, 'Cloud Computing', 'ar', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2313, 290, 'AWS', 'en', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2314, 290, 'AWS', 'bn', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2315, 290, 'AWS', 'hi', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2316, 290, 'AWS', 'fr', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2317, 290, 'AWS', 'es', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2318, 290, 'AWS', 'id', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2319, 290, 'AWS', 'de', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2320, 290, 'AWS', 'ar', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2321, 291, 'Valet', 'en', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2322, 291, 'Valet', 'bn', '2023-10-02 23:52:25', '2023-10-02 23:52:25'),
(2323, 291, 'Valet', 'hi', '2023-10-02 23:52:26', '2023-10-02 23:52:26'),
(2324, 291, 'Valet', 'fr', '2023-10-02 23:52:26', '2023-10-02 23:52:26'),
(2325, 291, 'Valet', 'es', '2023-10-02 23:52:26', '2023-10-02 23:52:26'),
(2326, 291, 'Valet', 'id', '2023-10-02 23:52:26', '2023-10-02 23:52:26'),
(2327, 291, 'Valet', 'de', '2023-10-02 23:52:26', '2023-10-02 23:52:26'),
(2328, 291, 'Valet', 'ar', '2023-10-02 23:52:26', '2023-10-02 23:52:26'),
(2329, 292, 'REST API', 'en', '2023-10-02 23:52:26', '2023-10-02 23:52:26'),
(2330, 292, 'REST API', 'bn', '2023-10-02 23:52:26', '2023-10-02 23:52:26'),
(2331, 292, 'REST API', 'hi', '2023-10-02 23:52:26', '2023-10-02 23:52:26'),
(2332, 292, 'REST API', 'fr', '2023-10-02 23:52:26', '2023-10-02 23:52:26'),
(2333, 292, 'REST API', 'es', '2023-10-02 23:52:26', '2023-10-02 23:52:26'),
(2334, 292, 'REST API', 'id', '2023-10-02 23:52:26', '2023-10-02 23:52:26'),
(2335, 292, 'REST API', 'de', '2023-10-02 23:52:26', '2023-10-02 23:52:26'),
(2336, 292, 'REST API', 'ar', '2023-10-02 23:52:26', '2023-10-02 23:52:26'),
(2337, 293, 'GraphQL', 'en', '2023-10-02 23:52:26', '2023-10-02 23:52:26'),
(2338, 293, 'GraphQL', 'bn', '2023-10-02 23:52:26', '2023-10-02 23:52:26'),
(2339, 293, 'GraphQL', 'hi', '2023-10-02 23:52:26', '2023-10-02 23:52:26'),
(2340, 293, 'GraphQL', 'fr', '2023-10-02 23:52:26', '2023-10-02 23:52:26'),
(2341, 293, 'GraphQL', 'es', '2023-10-02 23:52:26', '2023-10-02 23:52:26'),
(2342, 293, 'GraphQL', 'id', '2023-10-02 23:52:26', '2023-10-02 23:52:26'),
(2343, 293, 'GraphQL', 'de', '2023-10-02 23:52:26', '2023-10-02 23:52:26'),
(2344, 293, 'GraphQL', 'ar', '2023-10-02 23:52:26', '2023-10-02 23:52:26'),
(2345, 294, 'html', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2346, 295, 'css', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2347, 296, 'js', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2348, 297, 'php', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2349, 298, 'laravel', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2350, 299, 'mysql', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2351, 300, 'vuejs', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2352, 301, 'reactjs', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2353, 302, 'nodejs', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2354, 303, 'expressjs', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2355, 304, 'python', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2356, 305, 'django', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2357, 306, 'C++', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2358, 307, 'C#', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2359, 308, 'Customer Service', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2360, 309, 'C (Programming Language)', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2361, 310, 'Change Management', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2362, 311, 'Communication', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2363, 312, 'Coaching', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2364, 313, 'Customer Relationship Management (CRM)', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2365, 314, 'Contract Negotiation', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2366, 315, 'Construction', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2367, 316, 'Customer Satisfaction', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2368, 317, 'Continuous Improvement', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2369, 318, 'Cascading Style Sheets (CSS)', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2370, 319, 'Community Outreach', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2371, 320, 'Supply Chain Management', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2372, 321, 'Cross-functional Team Leadership', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2373, 322, 'Contract Management', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2374, 323, 'Management Consulting', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2375, 324, 'Construction Management', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2376, 325, 'Adobe Creative Suite', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2377, 326, 'Business Development', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2378, 327, 'New Business Development', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2379, 328, 'Data Analysis', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2380, 329, 'Product Development', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2381, 330, 'Software Development', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2382, 331, 'Graphic Design', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2383, 332, 'Digital Marketing', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2384, 333, 'Leadership Development', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2385, 334, 'Research and Development (R&D)', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2386, 335, 'Data Entry', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2387, 336, 'Organizational Development', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2388, 337, 'Web Development', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2389, 338, 'Databases', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2390, 339, 'Web Design', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2391, 340, 'Curriculum Development', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2392, 341, 'Software Development Life Cycle (SDLC)', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2393, 342, 'Staff Development', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2394, 343, 'Oracle Database', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2395, 344, 'Digital Media', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2396, 345, 'Program Development', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2397, 346, 'Microsoft Excel', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2398, 347, 'English', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2399, 348, 'Event Planning', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2400, 349, 'Engineering', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2401, 350, 'Event Management', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2402, 351, 'Editing', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2403, 352, 'E-Commerce', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2404, 353, 'Entrepreneurship', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2405, 354, 'Higher Education', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2406, 355, 'E-Learning', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2407, 356, 'Employee Relations', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2408, 357, 'Real Estate', 'en', '2023-10-02 23:52:32', '2023-10-02 23:52:32'),
(2409, 358, 'Microsoft Office', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2410, 359, 'Project Engineering', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2411, 360, 'Energy', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2412, 361, 'Search Engine Optimization (SEO)', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2413, 362, 'Employee Training', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2414, 363, 'Email Marketing', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2415, 364, 'Enterprise Resource Planning (ERP)', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2416, 365, 'Project Management', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2417, 366, 'Microsoft PowerPoint', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2418, 367, 'Strategic Planning', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2419, 368, 'Public Speaking', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2420, 369, 'Adobe Photoshop', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2421, 370, 'Project Planning', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2422, 371, 'Public Relations', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2423, 372, 'Program Management', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2424, 373, 'Manufacturing Process Improvement', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2425, 374, 'Business Planning', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2426, 375, 'Business Process Improvement', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2427, 376, 'Problem Solving', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2428, 377, 'Photography', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2429, 378, 'SAP Products', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2430, 379, 'Python (Programming Language)', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2431, 380, 'Product Management', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2432, 381, 'Public Policy', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2433, 382, 'F#', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2434, 383, 'Financial Analysis', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2435, 384, 'Finance', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2436, 385, 'Financial Reporting', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2437, 386, 'Fundraising', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2438, 387, 'Forecasting', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2439, 388, 'Financial Accounting', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2440, 389, 'Food and Beverage Operations', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2441, 390, 'Facebook', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2442, 391, 'French', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2443, 392, 'Corporate Finance', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2444, 393, 'Financial Modeling', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2445, 394, 'Fashion', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2446, 395, 'Financial Services', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2447, 396, '.NET Framework', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2448, 397, 'Leadership', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2449, 398, 'G++', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2450, 399, 'Government', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2451, 400, 'Oil and Gas', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2452, 401, 'Git', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2453, 402, 'Gas', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2454, 403, 'Grant Writing', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2455, 404, 'Lead Generation', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2456, 405, 'Google Analytics', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2457, 406, 'Fast-Moving Consumer Goods (FMCG)', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2458, 407, 'Corporate Governance', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2459, 408, 'General Ledgers', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2460, 409, 'Sales', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2461, 410, 'Graphics', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2462, 411, 'Research Skills', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2463, 412, 'Requirements Gathering', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2464, 413, 'Good Manufacturing Practice (GMP)', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2465, 414, 'German', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33');
INSERT INTO `skill_translations` (`id`, `skill_id`, `name`, `locale`, `created_at`, `updated_at`) VALUES
(2466, 415, 'HTML', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2467, 416, 'Healthcare', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2468, 417, 'Human Resources (HR)', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2469, 418, 'Hospitals', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2470, 419, 'Healthcare Management', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2471, 420, 'Hospitality Industry', 'en', '2023-10-02 23:52:33', '2023-10-02 23:52:33'),
(2472, 421, 'HTML5', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2473, 422, 'Hotel Management', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2474, 423, 'Hospitality Management', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2475, 424, 'Computer Hardware', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2476, 425, 'Healthcare Information Technology (HIT)', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2477, 426, 'Mental Health', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2478, 427, 'Public Health', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2479, 428, 'U.S. Health Insurance Portability and Accountability Act (HIPAA)', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2480, 429, 'HR Consulting', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2481, 430, 'Inventory Management', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2482, 431, 'Adobe Illustrator', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2483, 432, 'IT Integration', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2484, 433, 'Business Intelligence (BI)', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2485, 434, 'Adobe InDesign', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2486, 435, 'Insurance', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2487, 436, 'ITIL', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2488, 437, 'Investments', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2489, 438, 'Interviewing', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2490, 439, 'Information Technology', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2491, 440, 'Internal Controls', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2492, 441, 'Interpersonal Skills', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2493, 442, 'IT Service Management', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2494, 443, 'Java', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2495, 444, 'JavaScript', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2496, 445, 'jQuery', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2497, 446, 'J#', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2498, 447, 'Journalism', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2499, 448, 'Jakarta EE', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2500, 449, 'Jira', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2501, 450, 'Node.js', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2502, 451, 'Core Java', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2503, 452, 'JSON', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2504, 453, 'React.js', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2505, 454, 'JavaServer Pages (JSP)', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2506, 455, 'Criminal Justice', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2507, 456, 'Online Journalism', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2508, 457, 'Jenkins', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2509, 458, 'Journal Entries (Accounting)', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2510, 459, 'Joint Ventures', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2511, 460, 'Joomla!', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2512, 461, 'Kaizen', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2513, 462, 'K-12 Education', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2514, 463, 'Key Account Development', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2515, 464, 'Kanban', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2516, 465, 'Key Performance Indicators', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2517, 466, '401(k) Retirement Savings Plans', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2518, 467, 'Accounting', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2519, 468, 'Knowledge Management', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2520, 469, 'Project Management Body of Knowledge (PMBOK)', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2521, 470, '10-Key Typing', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2522, 471, 'Product Knowledge', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2523, 472, 'KPI Reporting', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2524, 473, 'Kubernetes', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2525, 474, 'KYC Verification', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2526, 475, 'Keynote', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2527, 476, 'Keyword Research', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2528, 477, 'Knitwear', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2529, 478, 'Team Leadership', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2530, 479, 'Logistics Management', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2531, 480, 'Linux', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2532, 481, 'Lean Manufacturing', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2533, 482, 'P&L Management', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2534, 483, 'Legal Research', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2535, 484, 'Management', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2536, 485, 'Legal Writing', 'en', '2023-10-02 23:52:34', '2023-10-02 23:52:34'),
(2537, 486, 'Litigation', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2538, 487, 'Educational Leadership', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2539, 488, 'Logo Design', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2540, 489, 'Corporate Law', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2541, 490, 'Loans', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2542, 491, 'Microsoft Word', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2543, 492, 'Social Media', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2544, 493, 'Marketing', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2545, 494, 'Marketing Strategy', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2546, 495, 'Sales Management', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2547, 496, 'Time Management', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2548, 497, 'Team Management', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2549, 498, 'Account Management', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2550, 499, 'Social Media Marketing', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2551, 500, 'Operations Management', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2552, 501, 'N+', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2553, 502, 'Negotiation', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2554, 503, 'Nonprofit Organizations', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2555, 504, 'Networking', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2556, 505, 'Nursing', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2557, 506, 'Network Administration', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2558, 507, 'ASP.NET', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2559, 508, 'Network Security', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2560, 509, 'New Media', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2561, 510, 'Newsletters', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2562, 511, 'Nutrition', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2563, 512, 'Critical Care Nursing', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2564, 513, 'Network Design', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2565, 514, 'Microsoft Outlook', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2566, 515, 'Sales Operations', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2567, 516, 'Online Marketing', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2568, 517, 'Online Advertising', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2569, 518, 'Office Administration', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2570, 519, 'Organization Skills', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2571, 520, 'Operating Systems', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2572, 521, 'Quality Assurance', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2573, 522, 'Quality Management', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2574, 523, 'Qualitative Research', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2575, 524, 'QuickBooks', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2576, 525, 'Quality Control', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2577, 526, 'Quality System', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2578, 527, 'Quantitative Research', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2579, 528, 'Quality Auditing', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2580, 529, 'Micro Focus Quality Center', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2581, 530, 'Software Quality Assurance', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2582, 531, 'Q#', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2583, 532, 'Analytical Skills', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2584, 533, 'SQL', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2585, 534, 'Advanced Product Quality Planning (APQP)', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2586, 535, 'Quantity Surveying', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2587, 536, 'Language Integrated Query (LINQ)', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2588, 537, 'R&R', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2589, 538, 'Retail', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2590, 539, 'Recruiting', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2591, 540, 'Risk Management', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2592, 541, 'Market Research', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2593, 542, 'Requirements Analysis', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2594, 543, 'R (Programming Language)', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2595, 544, 'Clinical Research', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2596, 545, 'A++', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2597, 546, 'AutoCAD', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2598, 547, 'Business Analysis', 'en', '2023-10-02 23:52:35', '2023-10-02 23:52:35'),
(2599, 548, 'Advertising', 'en', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(2600, 549, 'Mergers & Acquisitions (M&A)', 'en', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(2601, 550, 'Software as a Service (SaaS)', 'en', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(2602, 551, 'Agile Methodologies', 'en', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(2603, 552, 'Auditing', 'en', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(2604, 553, 'Business Strategy', 'en', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(2605, 554, 'Team Building', 'en', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(2606, 555, 'Budgeting', 'en', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(2607, 556, 'Banking', 'en', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(2608, 557, 'Business-to-Business (B2B)', 'en', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(2609, 558, 'Blogging', 'en', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(2610, 559, 'Business Process', 'en', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(2611, 560, 'Brand Development', 'en', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(2612, 561, 'Small Business', 'en', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(2613, 562, 'Brand Management', 'en', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(2614, 563, 'Alpine JS', 'en', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(2615, 564, 'Livewire', 'en', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(2616, 565, 'Tailwind css', 'en', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(2617, 566, 'Inertia JS', 'en', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(2618, 567, 'TDD', 'en', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(2619, 568, 'PEST PHP', 'en', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(2620, 569, 'Wordpress', 'en', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(2621, 570, 'Drupal', 'en', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(2622, 571, 'Symfony', 'en', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(2623, 572, 'Codignator', 'en', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(2624, 573, 'Flask', 'en', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(2625, 574, 'Pinia', 'en', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(2626, 575, 'JEST', 'en', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(2627, 576, 'Mysql', 'en', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(2628, 577, 'Oracal', 'en', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(2629, 578, 'MS Sql', 'en', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(2630, 579, 'Node', 'en', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(2631, 580, 'Angular JS', 'en', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(2632, 581, 'Ruby On Rails', 'en', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(2633, 582, 'Bootstrap', 'en', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(2634, 583, 'PHPmyadmin', 'en', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(2635, 584, 'Cloud Computing', 'en', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(2636, 585, 'AWS', 'en', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(2637, 586, 'Valet', 'en', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(2638, 587, 'REST API', 'en', '2023-10-02 23:52:36', '2023-10-02 23:52:36'),
(2639, 588, 'GraphQL', 'en', '2023-10-02 23:52:36', '2023-10-02 23:52:36');

-- --------------------------------------------------------

--
-- Table structure for table `social_links`
--

CREATE TABLE `social_links` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `social_media` enum('facebook','twitter','instagram','youtube','linkedin','pinterest','reddit','github','other') NOT NULL,
  `url` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tags`
--

CREATE TABLE `tags` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `show_popular_list` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tags`
--

INSERT INTO `tags` (`id`, `created_at`, `updated_at`, `show_popular_list`) VALUES
(1, '2023-10-02 23:52:38', '2023-10-02 23:52:38', 1),
(2, '2023-10-02 23:52:38', '2023-10-02 23:52:38', 1),
(3, '2023-10-02 23:52:38', '2023-10-02 23:52:38', 0),
(4, '2023-10-02 23:52:38', '2023-10-02 23:52:38', 1),
(5, '2023-10-02 23:52:38', '2023-10-02 23:52:38', 1),
(6, '2023-10-02 23:52:38', '2023-10-02 23:52:38', 1),
(7, '2023-10-02 23:52:38', '2023-10-02 23:52:38', 0),
(8, '2023-10-02 23:52:38', '2023-10-02 23:52:38', 0),
(9, '2023-10-02 23:52:38', '2023-10-02 23:52:38', 0),
(10, '2023-10-02 23:52:38', '2023-10-02 23:52:38', 1),
(11, '2023-10-02 23:52:38', '2023-10-02 23:52:38', 0),
(12, '2023-10-02 23:52:38', '2023-10-02 23:52:38', 0),
(13, '2023-10-02 23:52:38', '2023-10-02 23:52:38', 0),
(14, '2023-10-02 23:52:38', '2023-10-02 23:52:38', 0),
(15, '2023-10-02 23:52:38', '2023-10-02 23:52:38', 1),
(16, '2023-10-02 23:52:38', '2023-10-02 23:52:38', 1),
(17, '2023-10-02 23:52:38', '2023-10-02 23:52:38', 0),
(18, '2023-10-02 23:52:38', '2023-10-02 23:52:38', 0);

-- --------------------------------------------------------

--
-- Table structure for table `tag_translations`
--

CREATE TABLE `tag_translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tag_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `locale` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tag_translations`
--

INSERT INTO `tag_translations` (`id`, `tag_id`, `name`, `locale`, `created_at`, `updated_at`) VALUES
(1, 1, 'php', 'en', '2023-10-02 23:52:38', '2023-10-02 23:52:38'),
(2, 2, 'laravel', 'en', '2023-10-02 23:52:38', '2023-10-02 23:52:38'),
(3, 3, 'mysql', 'en', '2023-10-02 23:52:38', '2023-10-02 23:52:38'),
(4, 4, 'job', 'en', '2023-10-02 23:52:38', '2023-10-02 23:52:38'),
(5, 5, 'frontend', 'en', '2023-10-02 23:52:38', '2023-10-02 23:52:38'),
(6, 6, 'backend', 'en', '2023-10-02 23:52:38', '2023-10-02 23:52:38'),
(7, 7, 'bootstrap', 'en', '2023-10-02 23:52:38', '2023-10-02 23:52:38'),
(8, 8, 'team', 'en', '2023-10-02 23:52:38', '2023-10-02 23:52:38'),
(9, 9, 'testing', 'en', '2023-10-02 23:52:38', '2023-10-02 23:52:38'),
(10, 10, 'database', 'en', '2023-10-02 23:52:38', '2023-10-02 23:52:38'),
(11, 11, 'jobs', 'en', '2023-10-02 23:52:38', '2023-10-02 23:52:38'),
(12, 12, 'remote', 'en', '2023-10-02 23:52:38', '2023-10-02 23:52:38'),
(13, 13, 'others', 'en', '2023-10-02 23:52:38', '2023-10-02 23:52:38'),
(14, 14, 'seeker', 'en', '2023-10-02 23:52:38', '2023-10-02 23:52:38'),
(15, 15, 'candidate', 'en', '2023-10-02 23:52:38', '2023-10-02 23:52:38'),
(16, 16, 'company', 'en', '2023-10-02 23:52:38', '2023-10-02 23:52:38'),
(17, 17, 'technology', 'en', '2023-10-02 23:52:38', '2023-10-02 23:52:38'),
(18, 18, 'work', 'en', '2023-10-02 23:52:38', '2023-10-02 23:52:38');

-- --------------------------------------------------------

--
-- Table structure for table `team_sizes`
--

CREATE TABLE `team_sizes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `team_sizes`
--

INSERT INTO `team_sizes` (`id`, `name`, `slug`, `created_at`, `updated_at`) VALUES
(1, 'Only Me', 'only-me', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(2, '10 Members', '10-members', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(3, '10-20 Members', '10-20-members', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(4, '20-50 Members', '20-50-members', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(5, '50-100 Members', '50-100-members', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(6, '100-200 Members', '100-200-members', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(7, '200-500 Members', '200-500-members', '2023-10-02 23:52:31', '2023-10-02 23:52:31'),
(8, '500+ Members', '500-members', '2023-10-02 23:52:31', '2023-10-02 23:52:31');

-- --------------------------------------------------------

--
-- Table structure for table `terms_categories`
--

CREATE TABLE `terms_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `testimonials`
--

CREATE TABLE `testimonials` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `position` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `stars` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `code` varchar(255) NOT NULL DEFAULT 'en'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `theme_settings`
--

CREATE TABLE `theme_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `timezones`
--

CREATE TABLE `timezones` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `value` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `timezones`
--

INSERT INTO `timezones` (`id`, `value`) VALUES
(1, 'Africa/Abidjan'),
(2, 'Africa/Accra'),
(3, 'Africa/Addis_Ababa'),
(4, 'Africa/Algiers'),
(5, 'Africa/Asmara'),
(6, 'Africa/Bamako'),
(7, 'Africa/Bangui'),
(8, 'Africa/Banjul'),
(9, 'Africa/Bissau'),
(10, 'Africa/Blantyre'),
(11, 'Africa/Brazzaville'),
(12, 'Africa/Bujumbura'),
(13, 'Africa/Cairo'),
(14, 'Africa/Casablanca'),
(15, 'Africa/Ceuta'),
(16, 'Africa/Conakry'),
(17, 'Africa/Dakar'),
(18, 'Africa/Dar_es_Salaam'),
(19, 'Africa/Djibouti'),
(20, 'Africa/Douala'),
(21, 'Africa/El_Aaiun'),
(22, 'Africa/Freetown'),
(23, 'Africa/Gaborone'),
(24, 'Africa/Harare'),
(25, 'Africa/Johannesburg'),
(26, 'Africa/Juba'),
(27, 'Africa/Kampala'),
(28, 'Africa/Khartoum'),
(29, 'Africa/Kigali'),
(30, 'Africa/Kinshasa'),
(31, 'Africa/Lagos'),
(32, 'Africa/Libreville'),
(33, 'Africa/Lome'),
(34, 'Africa/Luanda'),
(35, 'Africa/Lubumbashi'),
(36, 'Africa/Lusaka'),
(37, 'Africa/Malabo'),
(38, 'Africa/Maputo'),
(39, 'Africa/Maseru'),
(40, 'Africa/Mbabane'),
(41, 'Africa/Mogadishu'),
(42, 'Africa/Monrovia'),
(43, 'Africa/Nairobi'),
(44, 'Africa/Ndjamena'),
(45, 'Africa/Niamey'),
(46, 'Africa/Nouakchott'),
(47, 'Africa/Ouagadougou'),
(48, 'Africa/Porto-Novo'),
(49, 'Africa/Sao_Tome'),
(50, 'Africa/Tripoli'),
(51, 'Africa/Tunis'),
(52, 'Africa/Windhoek'),
(53, 'America/Adak'),
(54, 'America/Anchorage'),
(55, 'America/Anguilla'),
(56, 'America/Antigua'),
(57, 'America/Araguaina'),
(58, 'America/Argentina/Buenos_Aires'),
(59, 'America/Argentina/Catamarca'),
(60, 'America/Argentina/Cordoba'),
(61, 'America/Argentina/Jujuy'),
(62, 'America/Argentina/La_Rioja'),
(63, 'America/Argentina/Mendoza'),
(64, 'America/Argentina/Rio_Gallegos'),
(65, 'America/Argentina/Salta'),
(66, 'America/Argentina/San_Juan'),
(67, 'America/Argentina/San_Luis'),
(68, 'America/Argentina/Tucuman'),
(69, 'America/Argentina/Ushuaia'),
(70, 'America/Aruba'),
(71, 'America/Asuncion'),
(72, 'America/Atikokan'),
(73, 'America/Bahia'),
(74, 'America/Bahia_Banderas'),
(75, 'America/Barbados'),
(76, 'America/Belem'),
(77, 'America/Belize'),
(78, 'America/Blanc-Sablon'),
(79, 'America/Boa_Vista'),
(80, 'America/Bogota'),
(81, 'America/Boise'),
(82, 'America/Cambridge_Bay'),
(83, 'America/Campo_Grande'),
(84, 'America/Cancun'),
(85, 'America/Caracas'),
(86, 'America/Cayenne'),
(87, 'America/Cayman'),
(88, 'America/Chicago'),
(89, 'America/Chihuahua'),
(90, 'America/Ciudad_Juarez'),
(91, 'America/Costa_Rica'),
(92, 'America/Creston'),
(93, 'America/Cuiaba'),
(94, 'America/Curacao'),
(95, 'America/Danmarkshavn'),
(96, 'America/Dawson'),
(97, 'America/Dawson_Creek'),
(98, 'America/Denver'),
(99, 'America/Detroit'),
(100, 'America/Dominica'),
(101, 'America/Edmonton'),
(102, 'America/Eirunepe'),
(103, 'America/El_Salvador'),
(104, 'America/Fort_Nelson'),
(105, 'America/Fortaleza'),
(106, 'America/Glace_Bay'),
(107, 'America/Goose_Bay'),
(108, 'America/Grand_Turk'),
(109, 'America/Grenada'),
(110, 'America/Guadeloupe'),
(111, 'America/Guatemala'),
(112, 'America/Guayaquil'),
(113, 'America/Guyana'),
(114, 'America/Halifax'),
(115, 'America/Havana'),
(116, 'America/Hermosillo'),
(117, 'America/Indiana/Indianapolis'),
(118, 'America/Indiana/Knox'),
(119, 'America/Indiana/Marengo'),
(120, 'America/Indiana/Petersburg'),
(121, 'America/Indiana/Tell_City'),
(122, 'America/Indiana/Vevay'),
(123, 'America/Indiana/Vincennes'),
(124, 'America/Indiana/Winamac'),
(125, 'America/Inuvik'),
(126, 'America/Iqaluit'),
(127, 'America/Jamaica'),
(128, 'America/Juneau'),
(129, 'America/Kentucky/Louisville'),
(130, 'America/Kentucky/Monticello'),
(131, 'America/Kralendijk'),
(132, 'America/La_Paz'),
(133, 'America/Lima'),
(134, 'America/Los_Angeles'),
(135, 'America/Lower_Princes'),
(136, 'America/Maceio'),
(137, 'America/Managua'),
(138, 'America/Manaus'),
(139, 'America/Marigot'),
(140, 'America/Martinique'),
(141, 'America/Matamoros'),
(142, 'America/Mazatlan'),
(143, 'America/Menominee'),
(144, 'America/Merida'),
(145, 'America/Metlakatla'),
(146, 'America/Mexico_City'),
(147, 'America/Miquelon'),
(148, 'America/Moncton'),
(149, 'America/Monterrey'),
(150, 'America/Montevideo'),
(151, 'America/Montserrat'),
(152, 'America/Nassau'),
(153, 'America/New_York'),
(154, 'America/Nome'),
(155, 'America/Noronha'),
(156, 'America/North_Dakota/Beulah'),
(157, 'America/North_Dakota/Center'),
(158, 'America/North_Dakota/New_Salem'),
(159, 'America/Nuuk'),
(160, 'America/Ojinaga'),
(161, 'America/Panama'),
(162, 'America/Paramaribo'),
(163, 'America/Phoenix'),
(164, 'America/Port-au-Prince'),
(165, 'America/Port_of_Spain'),
(166, 'America/Porto_Velho'),
(167, 'America/Puerto_Rico'),
(168, 'America/Punta_Arenas'),
(169, 'America/Rankin_Inlet'),
(170, 'America/Recife'),
(171, 'America/Regina'),
(172, 'America/Resolute'),
(173, 'America/Rio_Branco'),
(174, 'America/Santarem'),
(175, 'America/Santiago'),
(176, 'America/Santo_Domingo'),
(177, 'America/Sao_Paulo'),
(178, 'America/Scoresbysund'),
(179, 'America/Sitka'),
(180, 'America/St_Barthelemy'),
(181, 'America/St_Johns'),
(182, 'America/St_Kitts'),
(183, 'America/St_Lucia'),
(184, 'America/St_Thomas'),
(185, 'America/St_Vincent'),
(186, 'America/Swift_Current'),
(187, 'America/Tegucigalpa'),
(188, 'America/Thule'),
(189, 'America/Tijuana'),
(190, 'America/Toronto'),
(191, 'America/Tortola'),
(192, 'America/Vancouver'),
(193, 'America/Whitehorse'),
(194, 'America/Winnipeg'),
(195, 'America/Yakutat'),
(196, 'Antarctica/Casey'),
(197, 'Antarctica/Davis'),
(198, 'Antarctica/DumontDUrville'),
(199, 'Antarctica/Macquarie'),
(200, 'Antarctica/Mawson'),
(201, 'Antarctica/McMurdo'),
(202, 'Antarctica/Palmer'),
(203, 'Antarctica/Rothera'),
(204, 'Antarctica/Syowa'),
(205, 'Antarctica/Troll'),
(206, 'Antarctica/Vostok'),
(207, 'Arctic/Longyearbyen'),
(208, 'Asia/Aden'),
(209, 'Asia/Almaty'),
(210, 'Asia/Amman'),
(211, 'Asia/Anadyr'),
(212, 'Asia/Aqtau'),
(213, 'Asia/Aqtobe'),
(214, 'Asia/Ashgabat'),
(215, 'Asia/Atyrau'),
(216, 'Asia/Baghdad'),
(217, 'Asia/Bahrain'),
(218, 'Asia/Baku'),
(219, 'Asia/Bangkok'),
(220, 'Asia/Barnaul'),
(221, 'Asia/Beirut'),
(222, 'Asia/Bishkek'),
(223, 'Asia/Brunei'),
(224, 'Asia/Chita'),
(225, 'Asia/Choibalsan'),
(226, 'Asia/Colombo'),
(227, 'Asia/Damascus'),
(228, 'Asia/Dhaka'),
(229, 'Asia/Dili'),
(230, 'Asia/Dubai'),
(231, 'Asia/Dushanbe'),
(232, 'Asia/Famagusta'),
(233, 'Asia/Gaza'),
(234, 'Asia/Hebron'),
(235, 'Asia/Ho_Chi_Minh'),
(236, 'Asia/Hong_Kong'),
(237, 'Asia/Hovd'),
(238, 'Asia/Irkutsk'),
(239, 'Asia/Jakarta'),
(240, 'Asia/Jayapura'),
(241, 'Asia/Jerusalem'),
(242, 'Asia/Kabul'),
(243, 'Asia/Kamchatka'),
(244, 'Asia/Karachi'),
(245, 'Asia/Kathmandu'),
(246, 'Asia/Khandyga'),
(247, 'Asia/Kolkata'),
(248, 'Asia/Krasnoyarsk'),
(249, 'Asia/Kuala_Lumpur'),
(250, 'Asia/Kuching'),
(251, 'Asia/Kuwait'),
(252, 'Asia/Macau'),
(253, 'Asia/Magadan'),
(254, 'Asia/Makassar'),
(255, 'Asia/Manila'),
(256, 'Asia/Muscat'),
(257, 'Asia/Nicosia'),
(258, 'Asia/Novokuznetsk'),
(259, 'Asia/Novosibirsk'),
(260, 'Asia/Omsk'),
(261, 'Asia/Oral'),
(262, 'Asia/Phnom_Penh'),
(263, 'Asia/Pontianak'),
(264, 'Asia/Pyongyang'),
(265, 'Asia/Qatar'),
(266, 'Asia/Qostanay'),
(267, 'Asia/Qyzylorda'),
(268, 'Asia/Riyadh'),
(269, 'Asia/Sakhalin'),
(270, 'Asia/Samarkand'),
(271, 'Asia/Seoul'),
(272, 'Asia/Shanghai'),
(273, 'Asia/Singapore'),
(274, 'Asia/Srednekolymsk'),
(275, 'Asia/Taipei'),
(276, 'Asia/Tashkent'),
(277, 'Asia/Tbilisi'),
(278, 'Asia/Tehran'),
(279, 'Asia/Thimphu'),
(280, 'Asia/Tokyo'),
(281, 'Asia/Tomsk'),
(282, 'Asia/Ulaanbaatar'),
(283, 'Asia/Urumqi'),
(284, 'Asia/Ust-Nera'),
(285, 'Asia/Vientiane'),
(286, 'Asia/Vladivostok'),
(287, 'Asia/Yakutsk'),
(288, 'Asia/Yangon'),
(289, 'Asia/Yekaterinburg'),
(290, 'Asia/Yerevan'),
(291, 'Atlantic/Azores'),
(292, 'Atlantic/Bermuda'),
(293, 'Atlantic/Canary'),
(294, 'Atlantic/Cape_Verde'),
(295, 'Atlantic/Faroe'),
(296, 'Atlantic/Madeira'),
(297, 'Atlantic/Reykjavik'),
(298, 'Atlantic/South_Georgia'),
(299, 'Atlantic/St_Helena'),
(300, 'Atlantic/Stanley'),
(301, 'Australia/Adelaide'),
(302, 'Australia/Brisbane'),
(303, 'Australia/Broken_Hill'),
(304, 'Australia/Darwin'),
(305, 'Australia/Eucla'),
(306, 'Australia/Hobart'),
(307, 'Australia/Lindeman'),
(308, 'Australia/Lord_Howe'),
(309, 'Australia/Melbourne'),
(310, 'Australia/Perth'),
(311, 'Australia/Sydney'),
(312, 'Europe/Amsterdam'),
(313, 'Europe/Andorra'),
(314, 'Europe/Astrakhan'),
(315, 'Europe/Athens'),
(316, 'Europe/Belgrade'),
(317, 'Europe/Berlin'),
(318, 'Europe/Bratislava'),
(319, 'Europe/Brussels'),
(320, 'Europe/Bucharest'),
(321, 'Europe/Budapest'),
(322, 'Europe/Busingen'),
(323, 'Europe/Chisinau'),
(324, 'Europe/Copenhagen'),
(325, 'Europe/Dublin'),
(326, 'Europe/Gibraltar'),
(327, 'Europe/Guernsey'),
(328, 'Europe/Helsinki'),
(329, 'Europe/Isle_of_Man'),
(330, 'Europe/Istanbul'),
(331, 'Europe/Jersey'),
(332, 'Europe/Kaliningrad'),
(333, 'Europe/Kirov'),
(334, 'Europe/Kyiv'),
(335, 'Europe/Lisbon'),
(336, 'Europe/Ljubljana'),
(337, 'Europe/London'),
(338, 'Europe/Luxembourg'),
(339, 'Europe/Madrid'),
(340, 'Europe/Malta'),
(341, 'Europe/Mariehamn'),
(342, 'Europe/Minsk'),
(343, 'Europe/Monaco'),
(344, 'Europe/Moscow'),
(345, 'Europe/Oslo'),
(346, 'Europe/Paris'),
(347, 'Europe/Podgorica'),
(348, 'Europe/Prague'),
(349, 'Europe/Riga'),
(350, 'Europe/Rome'),
(351, 'Europe/Samara'),
(352, 'Europe/San_Marino'),
(353, 'Europe/Sarajevo'),
(354, 'Europe/Saratov'),
(355, 'Europe/Simferopol'),
(356, 'Europe/Skopje'),
(357, 'Europe/Sofia'),
(358, 'Europe/Stockholm'),
(359, 'Europe/Tallinn'),
(360, 'Europe/Tirane'),
(361, 'Europe/Ulyanovsk'),
(362, 'Europe/Vaduz'),
(363, 'Europe/Vatican'),
(364, 'Europe/Vienna'),
(365, 'Europe/Vilnius'),
(366, 'Europe/Volgograd'),
(367, 'Europe/Warsaw'),
(368, 'Europe/Zagreb'),
(369, 'Europe/Zurich'),
(370, 'Indian/Antananarivo'),
(371, 'Indian/Chagos'),
(372, 'Indian/Christmas'),
(373, 'Indian/Cocos'),
(374, 'Indian/Comoro'),
(375, 'Indian/Kerguelen'),
(376, 'Indian/Mahe'),
(377, 'Indian/Maldives'),
(378, 'Indian/Mauritius'),
(379, 'Indian/Mayotte'),
(380, 'Indian/Reunion'),
(381, 'Pacific/Apia'),
(382, 'Pacific/Auckland'),
(383, 'Pacific/Bougainville'),
(384, 'Pacific/Chatham'),
(385, 'Pacific/Chuuk'),
(386, 'Pacific/Easter'),
(387, 'Pacific/Efate'),
(388, 'Pacific/Fakaofo'),
(389, 'Pacific/Fiji'),
(390, 'Pacific/Funafuti'),
(391, 'Pacific/Galapagos'),
(392, 'Pacific/Gambier'),
(393, 'Pacific/Guadalcanal'),
(394, 'Pacific/Guam'),
(395, 'Pacific/Honolulu'),
(396, 'Pacific/Kanton'),
(397, 'Pacific/Kiritimati'),
(398, 'Pacific/Kosrae'),
(399, 'Pacific/Kwajalein'),
(400, 'Pacific/Majuro'),
(401, 'Pacific/Marquesas'),
(402, 'Pacific/Midway'),
(403, 'Pacific/Nauru'),
(404, 'Pacific/Niue'),
(405, 'Pacific/Norfolk'),
(406, 'Pacific/Noumea'),
(407, 'Pacific/Pago_Pago'),
(408, 'Pacific/Palau'),
(409, 'Pacific/Pitcairn'),
(410, 'Pacific/Pohnpei'),
(411, 'Pacific/Port_Moresby'),
(412, 'Pacific/Rarotonga'),
(413, 'Pacific/Saipan'),
(414, 'Pacific/Tahiti'),
(415, 'Pacific/Tarawa'),
(416, 'Pacific/Tongatapu'),
(417, 'Pacific/Wake'),
(418, 'Pacific/Wallis'),
(419, 'UTC');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `username` varchar(255) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `image` varchar(255) NOT NULL DEFAULT 'backend/image/default.png',
  `role` enum('company','candidate') NOT NULL DEFAULT 'candidate',
  `recent_activities_alert` tinyint(1) NOT NULL DEFAULT 1,
  `job_expired_alert` tinyint(1) NOT NULL DEFAULT 1,
  `new_job_alert` tinyint(1) NOT NULL DEFAULT 1,
  `shortlisted_alert` tinyint(1) NOT NULL DEFAULT 1,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `is_demo_field` tinyint(1) NOT NULL DEFAULT 0,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `auth_type` varchar(255) NOT NULL DEFAULT 'email',
  `google_id` varchar(255) DEFAULT NULL,
  `facebook_id` varchar(255) DEFAULT NULL,
  `provider` varchar(255) DEFAULT NULL,
  `provider_id` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_plans`
--

CREATE TABLE `user_plans` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `plan_id` bigint(20) UNSIGNED NOT NULL,
  `job_limit` bigint(20) UNSIGNED NOT NULL DEFAULT 1,
  `featured_job_limit` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `highlight_job_limit` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `candidate_cv_view_limit` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `candidate_cv_view_limitation` enum('unlimited','limited') NOT NULL DEFAULT 'limited'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `verification_codes`
--

CREATE TABLE `verification_codes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(255) NOT NULL,
  `type` enum('reset_password','email_verify') NOT NULL,
  `expire_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `website_settings`
--

CREATE TABLE `website_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `phone` varchar(255) NOT NULL,
  `address` varchar(255) NOT NULL,
  `map_address` text NOT NULL,
  `facebook` varchar(255) NOT NULL,
  `instagram` varchar(255) NOT NULL,
  `twitter` varchar(255) NOT NULL,
  `youtube` varchar(255) NOT NULL,
  `title` varchar(255) NOT NULL,
  `sub_title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `live_job` text NOT NULL,
  `companies` text NOT NULL,
  `candidates` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `website_settings`
--

INSERT INTO `website_settings` (`id`, `phone`, `address`, `map_address`, `facebook`, `instagram`, `twitter`, `youtube`, `title`, `sub_title`, `description`, `live_job`, `companies`, `candidates`, `created_at`, `updated_at`) VALUES
(1, '(319) 555-0115', 'Discover tailored opportunities for job seekers and top talent for employers', 'Zakir Soft Map', 'https://www.facebook.com/zakirsoft', 'https://www.instagram.com/zakirsoft', 'https://www.twitter.com/zakirsoft', 'https://www.youtube.com/zakirsoft', 'Who we are', 'We’re highly skilled and professionals team.', 'Praesent non sem facilisis, hendrerit nisi vitae, volutpat quam. Aliquam metus mauris, semper eu eros vitae, blandit tristique metus. Vestibulum maximus nec justo sed maximus.', '175,324', '97,354', '3,847,154', '2023-10-02 23:52:29', '2023-10-02 23:52:29');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `abouts`
--
ALTER TABLE `abouts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `admins_email_unique` (`email`);

--
-- Indexes for table `admin_searches`
--
ALTER TABLE `admin_searches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `application_groups`
--
ALTER TABLE `application_groups`
  ADD PRIMARY KEY (`id`),
  ADD KEY `application_groups_company_id_foreign` (`company_id`);

--
-- Indexes for table `applied_jobs`
--
ALTER TABLE `applied_jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `applied_jobs_candidate_id_foreign` (`candidate_id`),
  ADD KEY `applied_jobs_job_id_foreign` (`job_id`),
  ADD KEY `applied_jobs_candidate_resume_id_foreign` (`candidate_resume_id`),
  ADD KEY `applied_jobs_application_group_id_foreign` (`application_group_id`);

--
-- Indexes for table `benefits`
--
ALTER TABLE `benefits`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `benefit_translations`
--
ALTER TABLE `benefit_translations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `benefit_translations_benefit_id_foreign` (`benefit_id`);

--
-- Indexes for table `bookmark_candidate_company`
--
ALTER TABLE `bookmark_candidate_company`
  ADD PRIMARY KEY (`id`),
  ADD KEY `bookmark_candidate_company_candidate_id_foreign` (`candidate_id`),
  ADD KEY `bookmark_candidate_company_company_id_foreign` (`company_id`);

--
-- Indexes for table `bookmark_candidate_job`
--
ALTER TABLE `bookmark_candidate_job`
  ADD PRIMARY KEY (`id`),
  ADD KEY `bookmark_candidate_job_candidate_id_foreign` (`candidate_id`),
  ADD KEY `bookmark_candidate_job_job_id_foreign` (`job_id`);

--
-- Indexes for table `bookmark_company`
--
ALTER TABLE `bookmark_company`
  ADD PRIMARY KEY (`id`),
  ADD KEY `bookmark_company_company_id_foreign` (`company_id`),
  ADD KEY `bookmark_company_candidate_id_foreign` (`candidate_id`),
  ADD KEY `bookmark_company_category_id_foreign` (`category_id`);

--
-- Indexes for table `bookmark_company_category`
--
ALTER TABLE `bookmark_company_category`
  ADD PRIMARY KEY (`id`),
  ADD KEY `bookmark_company_category_bookmark_id_foreign` (`bookmark_id`),
  ADD KEY `bookmark_company_category_category_id_foreign` (`category_id`);

--
-- Indexes for table `candidates`
--
ALTER TABLE `candidates`
  ADD PRIMARY KEY (`id`),
  ADD KEY `candidates_user_id_foreign` (`user_id`),
  ADD KEY `candidates_role_id_foreign` (`role_id`),
  ADD KEY `candidates_profession_id_foreign` (`profession_id`),
  ADD KEY `candidates_experience_id_foreign` (`experience_id`),
  ADD KEY `candidates_education_id_foreign` (`education_id`);

--
-- Indexes for table `candidate_cv_views`
--
ALTER TABLE `candidate_cv_views`
  ADD PRIMARY KEY (`id`),
  ADD KEY `candidate_cv_views_company_id_foreign` (`company_id`),
  ADD KEY `candidate_cv_views_candidate_id_foreign` (`candidate_id`);

--
-- Indexes for table `candidate_education`
--
ALTER TABLE `candidate_education`
  ADD PRIMARY KEY (`id`),
  ADD KEY `candidate_education_candidate_id_foreign` (`candidate_id`);

--
-- Indexes for table `candidate_experiences`
--
ALTER TABLE `candidate_experiences`
  ADD PRIMARY KEY (`id`),
  ADD KEY `candidate_experiences_candidate_id_foreign` (`candidate_id`);

--
-- Indexes for table `candidate_job_alerts`
--
ALTER TABLE `candidate_job_alerts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `candidate_job_alerts_candidate_id_foreign` (`candidate_id`),
  ADD KEY `candidate_job_alerts_job_role_id_foreign` (`job_role_id`);

--
-- Indexes for table `candidate_language`
--
ALTER TABLE `candidate_language`
  ADD PRIMARY KEY (`id`),
  ADD KEY `candidate_language_candidate_id_foreign` (`candidate_id`),
  ADD KEY `candidate_language_candidate_language_id_foreign` (`candidate_language_id`);

--
-- Indexes for table `candidate_languages`
--
ALTER TABLE `candidate_languages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `candidate_resumes`
--
ALTER TABLE `candidate_resumes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `candidate_resumes_candidate_id_foreign` (`candidate_id`);

--
-- Indexes for table `candidate_skill`
--
ALTER TABLE `candidate_skill`
  ADD PRIMARY KEY (`id`),
  ADD KEY `candidate_skill_candidate_id_foreign` (`candidate_id`),
  ADD KEY `candidate_skill_skill_id_foreign` (`skill_id`);

--
-- Indexes for table `cms`
--
ALTER TABLE `cms`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cms_contents`
--
ALTER TABLE `cms_contents`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `companies`
--
ALTER TABLE `companies`
  ADD PRIMARY KEY (`id`),
  ADD KEY `companies_user_id_foreign` (`user_id`),
  ADD KEY `companies_industry_type_id_foreign` (`industry_type_id`),
  ADD KEY `companies_organization_type_id_foreign` (`organization_type_id`),
  ADD KEY `companies_team_size_id_foreign` (`team_size_id`);

--
-- Indexes for table `company_applied_job_rejected`
--
ALTER TABLE `company_applied_job_rejected`
  ADD PRIMARY KEY (`id`),
  ADD KEY `company_applied_job_rejected_company_id_foreign` (`company_id`),
  ADD KEY `company_applied_job_rejected_applied_job_id_foreign` (`applied_job_id`);

--
-- Indexes for table `company_applied_job_shortlist`
--
ALTER TABLE `company_applied_job_shortlist`
  ADD PRIMARY KEY (`id`),
  ADD KEY `company_applied_job_shortlist_company_id_foreign` (`company_id`),
  ADD KEY `company_applied_job_shortlist_applied_job_id_foreign` (`applied_job_id`);

--
-- Indexes for table `company_bookmark_categories`
--
ALTER TABLE `company_bookmark_categories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `company_bookmark_categories_company_id_foreign` (`company_id`);

--
-- Indexes for table `company_questions`
--
ALTER TABLE `company_questions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `company_questions_company_id_foreign` (`company_id`);

--
-- Indexes for table `company_question_job`
--
ALTER TABLE `company_question_job`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contact_infos`
--
ALTER TABLE `contact_infos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `contact_infos_user_id_foreign` (`user_id`);

--
-- Indexes for table `cookies`
--
ALTER TABLE `cookies`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `countries`
--
ALTER TABLE `countries`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `currencies`
--
ALTER TABLE `currencies`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `earnings`
--
ALTER TABLE `earnings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `earnings_company_id_foreign` (`company_id`),
  ADD KEY `earnings_manual_payment_id_foreign` (`manual_payment_id`),
  ADD KEY `earnings_plan_id_foreign` (`plan_id`);

--
-- Indexes for table `education`
--
ALTER TABLE `education`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `emails`
--
ALTER TABLE `emails`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `emails_email_unique` (`email`);

--
-- Indexes for table `email_templates`
--
ALTER TABLE `email_templates`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `experiences`
--
ALTER TABLE `experiences`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `faqs`
--
ALTER TABLE `faqs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `faqs_faq_category_id_foreign` (`faq_category_id`);

--
-- Indexes for table `faq_categories`
--
ALTER TABLE `faq_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `faq_categories_name_unique` (`name`),
  ADD UNIQUE KEY `faq_categories_slug_unique` (`slug`);

--
-- Indexes for table `industry_types`
--
ALTER TABLE `industry_types`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `industry_type_translations`
--
ALTER TABLE `industry_type_translations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `industry_type_translations_industry_type_id_foreign` (`industry_type_id`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_company_id_foreign` (`company_id`),
  ADD KEY `jobs_category_id_foreign` (`category_id`),
  ADD KEY `jobs_role_id_foreign` (`role_id`),
  ADD KEY `jobs_experience_id_foreign` (`experience_id`),
  ADD KEY `jobs_education_id_foreign` (`education_id`),
  ADD KEY `jobs_job_type_id_foreign` (`job_type_id`),
  ADD KEY `jobs_salary_type_id_foreign` (`salary_type_id`);

--
-- Indexes for table `job_benefit`
--
ALTER TABLE `job_benefit`
  ADD PRIMARY KEY (`id`),
  ADD KEY `job_benefit_job_id_foreign` (`job_id`),
  ADD KEY `job_benefit_benefit_id_foreign` (`benefit_id`);

--
-- Indexes for table `job_categories`
--
ALTER TABLE `job_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `job_categories_slug_unique` (`slug`);

--
-- Indexes for table `job_category_translations`
--
ALTER TABLE `job_category_translations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `job_category_translations_job_category_id_foreign` (`job_category_id`);

--
-- Indexes for table `job_roles`
--
ALTER TABLE `job_roles`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `job_role_translations`
--
ALTER TABLE `job_role_translations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `job_role_translations_job_role_id_foreign` (`job_role_id`);

--
-- Indexes for table `job_skills`
--
ALTER TABLE `job_skills`
  ADD PRIMARY KEY (`id`),
  ADD KEY `job_skills_job_id_foreign` (`job_id`),
  ADD KEY `job_skills_skill_id_foreign` (`skill_id`);

--
-- Indexes for table `job_tag`
--
ALTER TABLE `job_tag`
  ADD PRIMARY KEY (`id`),
  ADD KEY `job_tag_job_id_foreign` (`job_id`),
  ADD KEY `job_tag_tag_id_foreign` (`tag_id`);

--
-- Indexes for table `job_types`
--
ALTER TABLE `job_types`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `languages`
--
ALTER TABLE `languages`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `languages_name_unique` (`name`),
  ADD UNIQUE KEY `languages_code_unique` (`code`),
  ADD UNIQUE KEY `languages_icon_unique` (`icon`);

--
-- Indexes for table `language_data`
--
ALTER TABLE `language_data`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `manual_payments`
--
ALTER TABLE `manual_payments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `media`
--
ALTER TABLE `media`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `media_uuid_unique` (`uuid`),
  ADD KEY `media_model_type_model_id_index` (`model_type`,`model_id`),
  ADD KEY `media_order_column_index` (`order_column`);

--
-- Indexes for table `menu_settings`
--
ALTER TABLE `menu_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `menu_settings_translations`
--
ALTER TABLE `menu_settings_translations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `menu_settings_translations_menu_settings_id_foreign` (`menu_settings_id`);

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
-- Indexes for table `nationalities`
--
ALTER TABLE `nationalities`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_notifiable_type_notifiable_id_index` (`notifiable_type`,`notifiable_id`);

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
  ADD PRIMARY KEY (`id`),
  ADD KEY `oauth_auth_codes_user_id_index` (`user_id`);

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
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `oauth_refresh_tokens`
--
ALTER TABLE `oauth_refresh_tokens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `oauth_refresh_tokens_access_token_id_index` (`access_token_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `organization_types`
--
ALTER TABLE `organization_types`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `organization_type_translations`
--
ALTER TABLE `organization_type_translations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `organization_type_translations_organization_type_id_foreign` (`organization_type_id`);

--
-- Indexes for table `our_missions`
--
ALTER TABLE `our_missions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Indexes for table `payment_settings`
--
ALTER TABLE `payment_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `plans`
--
ALTER TABLE `plans`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `plans_label_unique` (`label`);

--
-- Indexes for table `plan_descriptions`
--
ALTER TABLE `plan_descriptions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `plan_descriptions_plan_id_foreign` (`plan_id`);

--
-- Indexes for table `posts`
--
ALTER TABLE `posts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `posts_category_id_foreign` (`category_id`),
  ADD KEY `posts_author_id_foreign` (`author_id`);

--
-- Indexes for table `post_categories`
--
ALTER TABLE `post_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `post_comments`
--
ALTER TABLE `post_comments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `post_comments_author_id_foreign` (`author_id`),
  ADD KEY `post_comments_post_id_foreign` (`post_id`);

--
-- Indexes for table `professions`
--
ALTER TABLE `professions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `profession_translations`
--
ALTER TABLE `profession_translations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `profession_translations_profession_id_foreign` (`profession_id`);

--
-- Indexes for table `queue_jobs`
--
ALTER TABLE `queue_jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `queue_jobs_queue_index` (`queue`);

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
-- Indexes for table `salary_types`
--
ALTER TABLE `salary_types`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `seos`
--
ALTER TABLE `seos`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `seo_page_contents`
--
ALTER TABLE `seo_page_contents`
  ADD PRIMARY KEY (`id`),
  ADD KEY `seo_page_contents_page_id_foreign` (`page_id`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `settings_app_country_foreign` (`app_country`);

--
-- Indexes for table `setup_guides`
--
ALTER TABLE `setup_guides`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `skills`
--
ALTER TABLE `skills`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `skill_translations`
--
ALTER TABLE `skill_translations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `skill_translations_skill_id_foreign` (`skill_id`);

--
-- Indexes for table `social_links`
--
ALTER TABLE `social_links`
  ADD PRIMARY KEY (`id`),
  ADD KEY `social_links_user_id_foreign` (`user_id`);

--
-- Indexes for table `tags`
--
ALTER TABLE `tags`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tag_translations`
--
ALTER TABLE `tag_translations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `tag_translations_tag_id_foreign` (`tag_id`);

--
-- Indexes for table `team_sizes`
--
ALTER TABLE `team_sizes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `terms_categories`
--
ALTER TABLE `terms_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `testimonials`
--
ALTER TABLE `testimonials`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `theme_settings`
--
ALTER TABLE `theme_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `timezones`
--
ALTER TABLE `timezones`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `user_plans`
--
ALTER TABLE `user_plans`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_plans_company_id_foreign` (`company_id`),
  ADD KEY `user_plans_plan_id_foreign` (`plan_id`);

--
-- Indexes for table `verification_codes`
--
ALTER TABLE `verification_codes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `verification_codes_user_id_foreign` (`user_id`);

--
-- Indexes for table `website_settings`
--
ALTER TABLE `website_settings`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `abouts`
--
ALTER TABLE `abouts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `admin_searches`
--
ALTER TABLE `admin_searches`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `application_groups`
--
ALTER TABLE `application_groups`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `applied_jobs`
--
ALTER TABLE `applied_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `benefits`
--
ALTER TABLE `benefits`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `benefit_translations`
--
ALTER TABLE `benefit_translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `bookmark_candidate_company`
--
ALTER TABLE `bookmark_candidate_company`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `bookmark_candidate_job`
--
ALTER TABLE `bookmark_candidate_job`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `bookmark_company`
--
ALTER TABLE `bookmark_company`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `bookmark_company_category`
--
ALTER TABLE `bookmark_company_category`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `candidates`
--
ALTER TABLE `candidates`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `candidate_cv_views`
--
ALTER TABLE `candidate_cv_views`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `candidate_education`
--
ALTER TABLE `candidate_education`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `candidate_experiences`
--
ALTER TABLE `candidate_experiences`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `candidate_job_alerts`
--
ALTER TABLE `candidate_job_alerts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `candidate_language`
--
ALTER TABLE `candidate_language`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `candidate_languages`
--
ALTER TABLE `candidate_languages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=184;

--
-- AUTO_INCREMENT for table `candidate_resumes`
--
ALTER TABLE `candidate_resumes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `candidate_skill`
--
ALTER TABLE `candidate_skill`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `cms`
--
ALTER TABLE `cms`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `cms_contents`
--
ALTER TABLE `cms_contents`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `companies`
--
ALTER TABLE `companies`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `company_applied_job_rejected`
--
ALTER TABLE `company_applied_job_rejected`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `company_applied_job_shortlist`
--
ALTER TABLE `company_applied_job_shortlist`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `company_bookmark_categories`
--
ALTER TABLE `company_bookmark_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `company_questions`
--
ALTER TABLE `company_questions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `company_question_job`
--
ALTER TABLE `company_question_job`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `contacts`
--
ALTER TABLE `contacts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `contact_infos`
--
ALTER TABLE `contact_infos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `cookies`
--
ALTER TABLE `cookies`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `countries`
--
ALTER TABLE `countries`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=248;

--
-- AUTO_INCREMENT for table `currencies`
--
ALTER TABLE `currencies`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `earnings`
--
ALTER TABLE `earnings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `education`
--
ALTER TABLE `education`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `emails`
--
ALTER TABLE `emails`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `email_templates`
--
ALTER TABLE `email_templates`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `experiences`
--
ALTER TABLE `experiences`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `faqs`
--
ALTER TABLE `faqs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `faq_categories`
--
ALTER TABLE `faq_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `industry_types`
--
ALTER TABLE `industry_types`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `industry_type_translations`
--
ALTER TABLE `industry_type_translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `job_benefit`
--
ALTER TABLE `job_benefit`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `job_categories`
--
ALTER TABLE `job_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `job_category_translations`
--
ALTER TABLE `job_category_translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `job_roles`
--
ALTER TABLE `job_roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `job_role_translations`
--
ALTER TABLE `job_role_translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `job_skills`
--
ALTER TABLE `job_skills`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `job_tag`
--
ALTER TABLE `job_tag`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `job_types`
--
ALTER TABLE `job_types`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `languages`
--
ALTER TABLE `languages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `language_data`
--
ALTER TABLE `language_data`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `manual_payments`
--
ALTER TABLE `manual_payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `media`
--
ALTER TABLE `media`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `menu_settings`
--
ALTER TABLE `menu_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `menu_settings_translations`
--
ALTER TABLE `menu_settings_translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=81;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=161;

--
-- AUTO_INCREMENT for table `nationalities`
--
ALTER TABLE `nationalities`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `oauth_clients`
--
ALTER TABLE `oauth_clients`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `oauth_personal_access_clients`
--
ALTER TABLE `oauth_personal_access_clients`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `organization_types`
--
ALTER TABLE `organization_types`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `organization_type_translations`
--
ALTER TABLE `organization_type_translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `our_missions`
--
ALTER TABLE `our_missions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `payment_settings`
--
ALTER TABLE `payment_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=98;

--
-- AUTO_INCREMENT for table `plans`
--
ALTER TABLE `plans`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `plan_descriptions`
--
ALTER TABLE `plan_descriptions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `posts`
--
ALTER TABLE `posts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `post_categories`
--
ALTER TABLE `post_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `post_comments`
--
ALTER TABLE `post_comments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `professions`
--
ALTER TABLE `professions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `profession_translations`
--
ALTER TABLE `profession_translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `queue_jobs`
--
ALTER TABLE `queue_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `salary_types`
--
ALTER TABLE `salary_types`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `seos`
--
ALTER TABLE `seos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `seo_page_contents`
--
ALTER TABLE `seo_page_contents`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `setup_guides`
--
ALTER TABLE `setup_guides`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `skills`
--
ALTER TABLE `skills`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=589;

--
-- AUTO_INCREMENT for table `skill_translations`
--
ALTER TABLE `skill_translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2640;

--
-- AUTO_INCREMENT for table `social_links`
--
ALTER TABLE `social_links`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tags`
--
ALTER TABLE `tags`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `tag_translations`
--
ALTER TABLE `tag_translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `team_sizes`
--
ALTER TABLE `team_sizes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `terms_categories`
--
ALTER TABLE `terms_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `testimonials`
--
ALTER TABLE `testimonials`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `theme_settings`
--
ALTER TABLE `theme_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `timezones`
--
ALTER TABLE `timezones`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=420;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_plans`
--
ALTER TABLE `user_plans`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `verification_codes`
--
ALTER TABLE `verification_codes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `website_settings`
--
ALTER TABLE `website_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `application_groups`
--
ALTER TABLE `application_groups`
  ADD CONSTRAINT `application_groups_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `applied_jobs`
--
ALTER TABLE `applied_jobs`
  ADD CONSTRAINT `applied_jobs_application_group_id_foreign` FOREIGN KEY (`application_group_id`) REFERENCES `application_groups` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `applied_jobs_candidate_id_foreign` FOREIGN KEY (`candidate_id`) REFERENCES `candidates` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `applied_jobs_candidate_resume_id_foreign` FOREIGN KEY (`candidate_resume_id`) REFERENCES `candidate_resumes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `applied_jobs_job_id_foreign` FOREIGN KEY (`job_id`) REFERENCES `jobs` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `benefit_translations`
--
ALTER TABLE `benefit_translations`
  ADD CONSTRAINT `benefit_translations_benefit_id_foreign` FOREIGN KEY (`benefit_id`) REFERENCES `benefits` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `bookmark_candidate_company`
--
ALTER TABLE `bookmark_candidate_company`
  ADD CONSTRAINT `bookmark_candidate_company_candidate_id_foreign` FOREIGN KEY (`candidate_id`) REFERENCES `candidates` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `bookmark_candidate_company_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `bookmark_candidate_job`
--
ALTER TABLE `bookmark_candidate_job`
  ADD CONSTRAINT `bookmark_candidate_job_candidate_id_foreign` FOREIGN KEY (`candidate_id`) REFERENCES `candidates` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `bookmark_candidate_job_job_id_foreign` FOREIGN KEY (`job_id`) REFERENCES `jobs` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `bookmark_company`
--
ALTER TABLE `bookmark_company`
  ADD CONSTRAINT `bookmark_company_candidate_id_foreign` FOREIGN KEY (`candidate_id`) REFERENCES `candidates` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `bookmark_company_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `company_bookmark_categories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `bookmark_company_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `bookmark_company_category`
--
ALTER TABLE `bookmark_company_category`
  ADD CONSTRAINT `bookmark_company_category_bookmark_id_foreign` FOREIGN KEY (`bookmark_id`) REFERENCES `bookmark_company` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `bookmark_company_category_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `company_bookmark_categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `candidates`
--
ALTER TABLE `candidates`
  ADD CONSTRAINT `candidates_education_id_foreign` FOREIGN KEY (`education_id`) REFERENCES `education` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `candidates_experience_id_foreign` FOREIGN KEY (`experience_id`) REFERENCES `experiences` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `candidates_profession_id_foreign` FOREIGN KEY (`profession_id`) REFERENCES `professions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `candidates_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `job_roles` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `candidates_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `candidate_cv_views`
--
ALTER TABLE `candidate_cv_views`
  ADD CONSTRAINT `candidate_cv_views_candidate_id_foreign` FOREIGN KEY (`candidate_id`) REFERENCES `candidates` (`id`),
  ADD CONSTRAINT `candidate_cv_views_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`);

--
-- Constraints for table `candidate_education`
--
ALTER TABLE `candidate_education`
  ADD CONSTRAINT `candidate_education_candidate_id_foreign` FOREIGN KEY (`candidate_id`) REFERENCES `candidates` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `candidate_experiences`
--
ALTER TABLE `candidate_experiences`
  ADD CONSTRAINT `candidate_experiences_candidate_id_foreign` FOREIGN KEY (`candidate_id`) REFERENCES `candidates` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `candidate_job_alerts`
--
ALTER TABLE `candidate_job_alerts`
  ADD CONSTRAINT `candidate_job_alerts_candidate_id_foreign` FOREIGN KEY (`candidate_id`) REFERENCES `candidates` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `candidate_job_alerts_job_role_id_foreign` FOREIGN KEY (`job_role_id`) REFERENCES `job_roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `candidate_language`
--
ALTER TABLE `candidate_language`
  ADD CONSTRAINT `candidate_language_candidate_id_foreign` FOREIGN KEY (`candidate_id`) REFERENCES `candidates` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `candidate_language_candidate_language_id_foreign` FOREIGN KEY (`candidate_language_id`) REFERENCES `candidate_languages` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `candidate_resumes`
--
ALTER TABLE `candidate_resumes`
  ADD CONSTRAINT `candidate_resumes_candidate_id_foreign` FOREIGN KEY (`candidate_id`) REFERENCES `candidates` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `candidate_skill`
--
ALTER TABLE `candidate_skill`
  ADD CONSTRAINT `candidate_skill_candidate_id_foreign` FOREIGN KEY (`candidate_id`) REFERENCES `candidates` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `candidate_skill_skill_id_foreign` FOREIGN KEY (`skill_id`) REFERENCES `skills` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `companies`
--
ALTER TABLE `companies`
  ADD CONSTRAINT `companies_industry_type_id_foreign` FOREIGN KEY (`industry_type_id`) REFERENCES `industry_types` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `companies_organization_type_id_foreign` FOREIGN KEY (`organization_type_id`) REFERENCES `organization_types` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `companies_team_size_id_foreign` FOREIGN KEY (`team_size_id`) REFERENCES `team_sizes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `companies_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `company_applied_job_rejected`
--
ALTER TABLE `company_applied_job_rejected`
  ADD CONSTRAINT `company_applied_job_rejected_applied_job_id_foreign` FOREIGN KEY (`applied_job_id`) REFERENCES `applied_jobs` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `company_applied_job_rejected_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `company_applied_job_shortlist`
--
ALTER TABLE `company_applied_job_shortlist`
  ADD CONSTRAINT `company_applied_job_shortlist_applied_job_id_foreign` FOREIGN KEY (`applied_job_id`) REFERENCES `applied_jobs` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `company_applied_job_shortlist_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `company_bookmark_categories`
--
ALTER TABLE `company_bookmark_categories`
  ADD CONSTRAINT `company_bookmark_categories_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `company_questions`
--
ALTER TABLE `company_questions`
  ADD CONSTRAINT `company_questions_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`);

--
-- Constraints for table `contact_infos`
--
ALTER TABLE `contact_infos`
  ADD CONSTRAINT `contact_infos_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `earnings`
--
ALTER TABLE `earnings`
  ADD CONSTRAINT `earnings_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `earnings_manual_payment_id_foreign` FOREIGN KEY (`manual_payment_id`) REFERENCES `manual_payments` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `earnings_plan_id_foreign` FOREIGN KEY (`plan_id`) REFERENCES `plans` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `faqs`
--
ALTER TABLE `faqs`
  ADD CONSTRAINT `faqs_faq_category_id_foreign` FOREIGN KEY (`faq_category_id`) REFERENCES `faq_categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `industry_type_translations`
--
ALTER TABLE `industry_type_translations`
  ADD CONSTRAINT `industry_type_translations_industry_type_id_foreign` FOREIGN KEY (`industry_type_id`) REFERENCES `industry_types` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `jobs`
--
ALTER TABLE `jobs`
  ADD CONSTRAINT `jobs_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `job_categories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `jobs_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `jobs_education_id_foreign` FOREIGN KEY (`education_id`) REFERENCES `education` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `jobs_experience_id_foreign` FOREIGN KEY (`experience_id`) REFERENCES `experiences` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `jobs_job_type_id_foreign` FOREIGN KEY (`job_type_id`) REFERENCES `job_types` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `jobs_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `job_roles` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `jobs_salary_type_id_foreign` FOREIGN KEY (`salary_type_id`) REFERENCES `salary_types` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `job_benefit`
--
ALTER TABLE `job_benefit`
  ADD CONSTRAINT `job_benefit_benefit_id_foreign` FOREIGN KEY (`benefit_id`) REFERENCES `benefits` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `job_benefit_job_id_foreign` FOREIGN KEY (`job_id`) REFERENCES `jobs` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `job_category_translations`
--
ALTER TABLE `job_category_translations`
  ADD CONSTRAINT `job_category_translations_job_category_id_foreign` FOREIGN KEY (`job_category_id`) REFERENCES `job_categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `job_role_translations`
--
ALTER TABLE `job_role_translations`
  ADD CONSTRAINT `job_role_translations_job_role_id_foreign` FOREIGN KEY (`job_role_id`) REFERENCES `job_roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `job_skills`
--
ALTER TABLE `job_skills`
  ADD CONSTRAINT `job_skills_job_id_foreign` FOREIGN KEY (`job_id`) REFERENCES `jobs` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `job_skills_skill_id_foreign` FOREIGN KEY (`skill_id`) REFERENCES `skills` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `job_tag`
--
ALTER TABLE `job_tag`
  ADD CONSTRAINT `job_tag_job_id_foreign` FOREIGN KEY (`job_id`) REFERENCES `jobs` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `job_tag_tag_id_foreign` FOREIGN KEY (`tag_id`) REFERENCES `tags` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `menu_settings_translations`
--
ALTER TABLE `menu_settings_translations`
  ADD CONSTRAINT `menu_settings_translations_menu_settings_id_foreign` FOREIGN KEY (`menu_settings_id`) REFERENCES `menu_settings` (`id`) ON DELETE CASCADE;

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
-- Constraints for table `organization_type_translations`
--
ALTER TABLE `organization_type_translations`
  ADD CONSTRAINT `organization_type_translations_organization_type_id_foreign` FOREIGN KEY (`organization_type_id`) REFERENCES `organization_types` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `plan_descriptions`
--
ALTER TABLE `plan_descriptions`
  ADD CONSTRAINT `plan_descriptions_plan_id_foreign` FOREIGN KEY (`plan_id`) REFERENCES `plans` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `posts`
--
ALTER TABLE `posts`
  ADD CONSTRAINT `posts_author_id_foreign` FOREIGN KEY (`author_id`) REFERENCES `admins` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `posts_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `post_categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `post_comments`
--
ALTER TABLE `post_comments`
  ADD CONSTRAINT `post_comments_author_id_foreign` FOREIGN KEY (`author_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `post_comments_post_id_foreign` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `profession_translations`
--
ALTER TABLE `profession_translations`
  ADD CONSTRAINT `profession_translations_profession_id_foreign` FOREIGN KEY (`profession_id`) REFERENCES `professions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `seo_page_contents`
--
ALTER TABLE `seo_page_contents`
  ADD CONSTRAINT `seo_page_contents_page_id_foreign` FOREIGN KEY (`page_id`) REFERENCES `seos` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `settings`
--
ALTER TABLE `settings`
  ADD CONSTRAINT `settings_app_country_foreign` FOREIGN KEY (`app_country`) REFERENCES `countries` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `skill_translations`
--
ALTER TABLE `skill_translations`
  ADD CONSTRAINT `skill_translations_skill_id_foreign` FOREIGN KEY (`skill_id`) REFERENCES `skills` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `social_links`
--
ALTER TABLE `social_links`
  ADD CONSTRAINT `social_links_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `tag_translations`
--
ALTER TABLE `tag_translations`
  ADD CONSTRAINT `tag_translations_tag_id_foreign` FOREIGN KEY (`tag_id`) REFERENCES `tags` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_plans`
--
ALTER TABLE `user_plans`
  ADD CONSTRAINT `user_plans_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `user_plans_plan_id_foreign` FOREIGN KEY (`plan_id`) REFERENCES `plans` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `verification_codes`
--
ALTER TABLE `verification_codes`
  ADD CONSTRAINT `verification_codes_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
