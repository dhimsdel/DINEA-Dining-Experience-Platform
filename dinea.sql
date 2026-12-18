-- MySQL dump 10.13  Distrib 8.0.30, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: dinea
-- ------------------------------------------------------
-- Server version	8.0.30

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `admin_configuration_changes`
--

DROP TABLE IF EXISTS `admin_configuration_changes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admin_configuration_changes` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `config_key` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `current_value` json DEFAULT NULL,
  `proposed_value` json NOT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `users_id_requested_by` bigint unsigned DEFAULT NULL,
  `note` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `admin_configuration_changes_users_id_requested_by_foreign` (`users_id_requested_by`),
  KEY `idx_admin_config_pending` (`config_key`,`status`),
  CONSTRAINT `admin_configuration_changes_users_id_requested_by_foreign` FOREIGN KEY (`users_id_requested_by`) REFERENCES `users` (`users_id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin_configuration_changes`
--

LOCK TABLES `admin_configuration_changes` WRITE;
/*!40000 ALTER TABLE `admin_configuration_changes` DISABLE KEYS */;
/*!40000 ALTER TABLE `admin_configuration_changes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `app_settings`
--

DROP TABLE IF EXISTS `app_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `app_settings` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `key` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text COLLATE utf8mb4_unicode_ci,
  `users_id_updated_by` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `app_settings_key_unique` (`key`),
  KEY `app_settings_users_id_updated_by_index` (`users_id_updated_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `app_settings`
--

LOCK TABLES `app_settings` WRITE;
/*!40000 ALTER TABLE `app_settings` DISABLE KEYS */;
/*!40000 ALTER TABLE `app_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `areas`
--

DROP TABLE IF EXISTS `areas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `areas` (
  `areas_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `outlets_id` bigint unsigned NOT NULL,
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `smoking_type` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `floor_plan_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`areas_id`),
  KEY `areas_outlets_id_foreign` (`outlets_id`),
  CONSTRAINT `areas_outlets_id_foreign` FOREIGN KEY (`outlets_id`) REFERENCES `outlets` (`outlets_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `areas`
--

LOCK TABLES `areas` WRITE;
/*!40000 ALTER TABLE `areas` DISABLE KEYS */;
/*!40000 ALTER TABLE `areas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `audit_logs`
--

DROP TABLE IF EXISTS `audit_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `audit_logs` (
  `audit_logs_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `users_id` bigint unsigned DEFAULT NULL,
  `action` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `entity_type` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `entity_id` bigint unsigned NOT NULL,
  `old_values` json DEFAULT NULL,
  `new_values` json DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`audit_logs_id`),
  KEY `audit_logs_users_id_foreign` (`users_id`),
  KEY `audit_logs_entity_type_entity_id_index` (`entity_type`,`entity_id`),
  CONSTRAINT `audit_logs_users_id_foreign` FOREIGN KEY (`users_id`) REFERENCES `users` (`users_id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `audit_logs`
--

LOCK TABLES `audit_logs` WRITE;
/*!40000 ALTER TABLE `audit_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `audit_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache`
--

LOCK TABLES `cache` WRITE;
/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache_locks`
--

LOCK TABLES `cache_locks` WRITE;
/*!40000 ALTER TABLE `cache_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache_locks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cancellation_requests`
--

DROP TABLE IF EXISTS `cancellation_requests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cancellation_requests` (
  `cancellation_requests_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `reservations_id` bigint unsigned NOT NULL,
  `requested_by` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reason` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('pending','approved','rejected') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `users_id_reviewed_by` bigint unsigned DEFAULT NULL,
  `reviewed_at` timestamp NULL DEFAULT NULL,
  `decision_note` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`cancellation_requests_id`),
  KEY `cancellation_requests_reservations_id_foreign` (`reservations_id`),
  KEY `cancellation_requests_users_id_reviewed_by_foreign` (`users_id_reviewed_by`),
  CONSTRAINT `cancellation_requests_reservations_id_foreign` FOREIGN KEY (`reservations_id`) REFERENCES `reservations` (`reservations_id`) ON DELETE CASCADE,
  CONSTRAINT `cancellation_requests_users_id_reviewed_by_foreign` FOREIGN KEY (`users_id_reviewed_by`) REFERENCES `users` (`users_id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cancellation_requests`
--

LOCK TABLES `cancellation_requests` WRITE;
/*!40000 ALTER TABLE `cancellation_requests` DISABLE KEYS */;
/*!40000 ALTER TABLE `cancellation_requests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `check_ins`
--

DROP TABLE IF EXISTS `check_ins`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `check_ins` (
  `check_ins_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `reservations_id` bigint unsigned NOT NULL,
  `users_id_checked_in_by` bigint unsigned NOT NULL,
  `guest_count_arrived` int unsigned NOT NULL,
  `cumulative_guest_count` int unsigned NOT NULL,
  `checked_in_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `notes` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`check_ins_id`),
  KEY `check_ins_users_id_checked_in_by_foreign` (`users_id_checked_in_by`),
  KEY `idx_checkin_rsv` (`reservations_id`),
  CONSTRAINT `check_ins_reservations_id_foreign` FOREIGN KEY (`reservations_id`) REFERENCES `reservations` (`reservations_id`) ON DELETE CASCADE,
  CONSTRAINT `check_ins_users_id_checked_in_by_foreign` FOREIGN KEY (`users_id_checked_in_by`) REFERENCES `users` (`users_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `check_ins`
--

LOCK TABLES `check_ins` WRITE;
/*!40000 ALTER TABLE `check_ins` DISABLE KEYS */;
/*!40000 ALTER TABLE `check_ins` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_batches`
--

LOCK TABLES `job_batches` WRITE;
/*!40000 ALTER TABLE `job_batches` DISABLE KEYS */;
/*!40000 ALTER TABLE `job_batches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu_categories`
--

DROP TABLE IF EXISTS `menu_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menu_categories` (
  `menu_categories_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `outlets_id` bigint unsigned NOT NULL,
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`menu_categories_id`),
  KEY `menu_categories_outlets_id_foreign` (`outlets_id`),
  CONSTRAINT `menu_categories_outlets_id_foreign` FOREIGN KEY (`outlets_id`) REFERENCES `outlets` (`outlets_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu_categories`
--

LOCK TABLES `menu_categories` WRITE;
/*!40000 ALTER TABLE `menu_categories` DISABLE KEYS */;
/*!40000 ALTER TABLE `menu_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu_items`
--

DROP TABLE IF EXISTS `menu_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menu_items` (
  `menu_items_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `outlets_id` bigint unsigned NOT NULL,
  `menu_categories_id` bigint unsigned NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `price` decimal(12,2) NOT NULL,
  `image_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_available` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`menu_items_id`),
  KEY `menu_items_outlets_id_foreign` (`outlets_id`),
  KEY `menu_items_menu_categories_id_foreign` (`menu_categories_id`),
  CONSTRAINT `menu_items_menu_categories_id_foreign` FOREIGN KEY (`menu_categories_id`) REFERENCES `menu_categories` (`menu_categories_id`) ON DELETE CASCADE,
  CONSTRAINT `menu_items_outlets_id_foreign` FOREIGN KEY (`outlets_id`) REFERENCES `outlets` (`outlets_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu_items`
--

LOCK TABLES `menu_items` WRITE;
/*!40000 ALTER TABLE `menu_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `menu_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=38 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'0001_01_01_000001_create_cache_table',1),(2,'0001_01_01_000002_create_jobs_table',1),(3,'2026_11_04_000001_create_outlets_table',1),(4,'2026_11_04_000002_create_users_table',1),(5,'2026_11_04_000003_create_permission_tables',1),(6,'2026_11_04_000004_create_areas_table',1),(7,'2026_11_04_000005_create_tables_table',1),(8,'2026_11_04_000006_create_reservation_holds_table',1),(9,'2026_11_04_000007_create_reservation_hold_items_table',1),(10,'2026_11_04_000008_create_menu_categories_table',1),(11,'2026_11_04_000009_create_menu_items_table',1),(12,'2026_11_04_000010_create_reservations_table',1),(13,'2026_11_04_000011_create_reservation_tables_table',1),(14,'2026_11_04_000012_create_reservation_items_table',1),(15,'2026_11_04_000013_create_reservation_qr_tokens_table',1),(16,'2026_11_04_000014_create_payments_table',1),(17,'2026_11_04_000015_create_check_ins_table',1),(18,'2026_11_04_000016_create_cancellation_requests_table',1),(19,'2026_11_04_000017_create_tax_service_rates_table',1),(20,'2026_11_04_000018_create_audit_logs_table',1),(21,'2026_11_09_043150_add_floor_plan_path_to_areas_table',1),(22,'2026_11_13_000001_create_outlet_contents_table',1),(23,'2026_11_14_000001_create_admin_configuration_changes_table',1),(24,'2026_11_17_000001_add_event_flow_columns_to_outlet_contents_and_reservations',1),(25,'2026_11_17_000001_create_user_outlets_table',1),(26,'2026_11_17_000002_add_menu_items_id_to_outlet_contents_table',1),(27,'2026_11_20_000001_add_admin_reservations_permission',1),(28,'2026_11_20_000002_create_app_settings_table',1),(29,'2026_11_26_000001_add_smoking_type_to_areas_table',1),(30,'2026_11_26_000002_add_seat_booking_to_events_and_reservations',1),(31,'2026_11_27_000001_add_custom_layout_to_events_and_tables',1),(32,'2026_11_27_000002_add_visibility_and_booking_unit_to_tables',1),(33,'2026_11_30_000001_add_payment_due_at_to_reservations',1),(34,'2026_12_02_000001_add_avatar_path_to_users_table',1),(35,'2026_12_03_000001_manage_outlet_images_and_clear_legacy_content_images',1),(36,'2026_12_15_000001_add_soft_deletes_to_tables_table',1),(37,'2026_12_15_000002_add_soft_deletes_to_outlet_contents_table',1);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `model_has_permissions`
--

DROP TABLE IF EXISTS `model_has_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `model_has_permissions` (
  `permission_id` bigint unsigned NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`),
  CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `model_has_permissions`
--

LOCK TABLES `model_has_permissions` WRITE;
/*!40000 ALTER TABLE `model_has_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `model_has_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `model_has_roles`
--

DROP TABLE IF EXISTS `model_has_roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `model_has_roles` (
  `role_id` bigint unsigned NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`),
  CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `model_has_roles`
--

LOCK TABLES `model_has_roles` WRITE;
/*!40000 ALTER TABLE `model_has_roles` DISABLE KEYS */;
INSERT INTO `model_has_roles` VALUES (1,'App\\Models\\User',1);
/*!40000 ALTER TABLE `model_has_roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `outlet_contents`
--

DROP TABLE IF EXISTS `outlet_contents`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `outlet_contents` (
  `outlet_contents_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `outlets_id` bigint unsigned NOT NULL,
  `menu_items_id` bigint unsigned DEFAULT NULL,
  `users_id_created_by` bigint unsigned DEFAULT NULL,
  `content_type` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'promotion',
  `title` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `image_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `starts_on` date DEFAULT NULL,
  `ends_on` date DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `requires_table` tinyint(1) NOT NULL DEFAULT '1',
  `requires_menu` tinyint(1) NOT NULL DEFAULT '1',
  `price_per_pax` decimal(12,2) NOT NULL DEFAULT '0.00',
  `allows_seat_booking` tinyint(1) NOT NULL DEFAULT '0',
  `uses_custom_layout` tinyint(1) NOT NULL DEFAULT '0',
  `custom_floor_plan_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`outlet_contents_id`),
  KEY `outlet_contents_users_id_created_by_foreign` (`users_id_created_by`),
  KEY `idx_outlet_content_window` (`outlets_id`,`status`,`starts_on`,`ends_on`),
  KEY `outlet_contents_menu_items_id_foreign` (`menu_items_id`),
  CONSTRAINT `outlet_contents_menu_items_id_foreign` FOREIGN KEY (`menu_items_id`) REFERENCES `menu_items` (`menu_items_id`) ON DELETE SET NULL,
  CONSTRAINT `outlet_contents_outlets_id_foreign` FOREIGN KEY (`outlets_id`) REFERENCES `outlets` (`outlets_id`) ON DELETE CASCADE,
  CONSTRAINT `outlet_contents_users_id_created_by_foreign` FOREIGN KEY (`users_id_created_by`) REFERENCES `users` (`users_id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `outlet_contents`
--

LOCK TABLES `outlet_contents` WRITE;
/*!40000 ALTER TABLE `outlet_contents` DISABLE KEYS */;
/*!40000 ALTER TABLE `outlet_contents` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `outlets`
--

DROP TABLE IF EXISTS `outlets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `outlets` (
  `outlets_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` text COLLATE utf8mb4_unicode_ci,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `image_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`outlets_id`),
  UNIQUE KEY `outlets_code_unique` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `outlets`
--

LOCK TABLES `outlets` WRITE;
/*!40000 ALTER TABLE `outlets` DISABLE KEYS */;
/*!40000 ALTER TABLE `outlets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments` (
  `payments_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `reservations_id` bigint unsigned NOT NULL,
  `payment_method` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'bank_transfer',
  `bank_destination` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `payment_status` enum('unpaid','pending_verification','paid','rejected') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending_verification',
  `proof_file_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `proof_uploaded_at` timestamp NULL DEFAULT NULL,
  `users_id_verified_by` bigint unsigned DEFAULT NULL,
  `verified_at` timestamp NULL DEFAULT NULL,
  `rejection_reason` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`payments_id`),
  KEY `payments_reservations_id_foreign` (`reservations_id`),
  KEY `payments_users_id_verified_by_foreign` (`users_id_verified_by`),
  KEY `idx_payment_audit` (`payment_status`,`created_at`),
  CONSTRAINT `payments_reservations_id_foreign` FOREIGN KEY (`reservations_id`) REFERENCES `reservations` (`reservations_id`) ON DELETE CASCADE,
  CONSTRAINT `payments_users_id_verified_by_foreign` FOREIGN KEY (`users_id_verified_by`) REFERENCES `users` (`users_id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `permissions`
--

DROP TABLE IF EXISTS `permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `permissions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permissions`
--

LOCK TABLES `permissions` WRITE;
/*!40000 ALTER TABLE `permissions` DISABLE KEYS */;
INSERT INTO `permissions` VALUES (1,'admin.reservations.view','web','2026-12-18 05:30:11','2026-12-18 05:30:11'),(2,'admin.dashboard.view','web','2026-12-18 05:30:13','2026-12-18 05:30:13'),(3,'admin.reservations.manage','web','2026-12-18 05:30:13','2026-12-18 05:30:13'),(4,'admin.outlets.view','web','2026-12-18 05:30:13','2026-12-18 05:30:13'),(5,'admin.outlets.manage','web','2026-12-18 05:30:13','2026-12-18 05:30:13'),(6,'admin.tables.view','web','2026-12-18 05:30:14','2026-12-18 05:30:14'),(7,'admin.tables.manage','web','2026-12-18 05:30:14','2026-12-18 05:30:14'),(8,'admin.menu.view','web','2026-12-18 05:30:14','2026-12-18 05:30:14'),(9,'admin.menu.manage','web','2026-12-18 05:30:14','2026-12-18 05:30:14'),(10,'admin.users.view','web','2026-12-18 05:30:14','2026-12-18 05:30:14'),(11,'admin.users.manage','web','2026-12-18 05:30:14','2026-12-18 05:30:14'),(12,'admin.content.view','web','2026-12-18 05:30:14','2026-12-18 05:30:14'),(13,'admin.content.manage','web','2026-12-18 05:30:14','2026-12-18 05:30:14'),(14,'admin.configuration.view','web','2026-12-18 05:30:14','2026-12-18 05:30:14'),(15,'admin.configuration.propose','web','2026-12-18 05:30:14','2026-12-18 05:30:14'),(16,'admin.audit.view','web','2026-12-18 05:30:14','2026-12-18 05:30:14');
/*!40000 ALTER TABLE `permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reservation_hold_items`
--

DROP TABLE IF EXISTS `reservation_hold_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reservation_hold_items` (
  `reservation_hold_items_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `reservation_holds_id` bigint unsigned NOT NULL,
  `tables_id` bigint unsigned NOT NULL,
  `booked_seats` smallint unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`reservation_hold_items_id`),
  UNIQUE KEY `uq_hold_table` (`reservation_holds_id`,`tables_id`),
  KEY `reservation_hold_items_tables_id_foreign` (`tables_id`),
  CONSTRAINT `reservation_hold_items_reservation_holds_id_foreign` FOREIGN KEY (`reservation_holds_id`) REFERENCES `reservation_holds` (`reservation_holds_id`) ON DELETE CASCADE,
  CONSTRAINT `reservation_hold_items_tables_id_foreign` FOREIGN KEY (`tables_id`) REFERENCES `tables` (`tables_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reservation_hold_items`
--

LOCK TABLES `reservation_hold_items` WRITE;
/*!40000 ALTER TABLE `reservation_hold_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `reservation_hold_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reservation_holds`
--

DROP TABLE IF EXISTS `reservation_holds`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reservation_holds` (
  `reservation_holds_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `session_token_hash` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `outlets_id` bigint unsigned NOT NULL,
  `reservation_date` date NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `started_at` timestamp NOT NULL,
  `expires_at` timestamp NOT NULL,
  `status` enum('active','converted','expired','released') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`reservation_holds_id`),
  KEY `reservation_holds_outlets_id_foreign` (`outlets_id`),
  KEY `idx_hold_lookup` (`status`,`expires_at`,`reservation_date`),
  KEY `reservation_holds_session_token_hash_index` (`session_token_hash`),
  CONSTRAINT `reservation_holds_outlets_id_foreign` FOREIGN KEY (`outlets_id`) REFERENCES `outlets` (`outlets_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reservation_holds`
--

LOCK TABLES `reservation_holds` WRITE;
/*!40000 ALTER TABLE `reservation_holds` DISABLE KEYS */;
/*!40000 ALTER TABLE `reservation_holds` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reservation_items`
--

DROP TABLE IF EXISTS `reservation_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reservation_items` (
  `reservation_items_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `reservations_id` bigint unsigned NOT NULL,
  `menu_items_id` bigint unsigned NOT NULL,
  `item_name_snapshot` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `unit_price_snapshot` decimal(12,2) NOT NULL,
  `quantity` int unsigned NOT NULL,
  `line_total` decimal(12,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`reservation_items_id`),
  KEY `reservation_items_reservations_id_foreign` (`reservations_id`),
  KEY `reservation_items_menu_items_id_foreign` (`menu_items_id`),
  CONSTRAINT `reservation_items_menu_items_id_foreign` FOREIGN KEY (`menu_items_id`) REFERENCES `menu_items` (`menu_items_id`) ON DELETE CASCADE,
  CONSTRAINT `reservation_items_reservations_id_foreign` FOREIGN KEY (`reservations_id`) REFERENCES `reservations` (`reservations_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reservation_items`
--

LOCK TABLES `reservation_items` WRITE;
/*!40000 ALTER TABLE `reservation_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `reservation_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reservation_qr_tokens`
--

DROP TABLE IF EXISTS `reservation_qr_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reservation_qr_tokens` (
  `reservation_qr_tokens_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `reservations_id` bigint unsigned NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `valid_from` datetime NOT NULL,
  `valid_until` datetime NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`reservation_qr_tokens_id`),
  UNIQUE KEY `reservation_qr_tokens_reservations_id_unique` (`reservations_id`),
  UNIQUE KEY `reservation_qr_tokens_token_unique` (`token`),
  KEY `idx_qr_lookup` (`token`,`is_active`),
  CONSTRAINT `reservation_qr_tokens_reservations_id_foreign` FOREIGN KEY (`reservations_id`) REFERENCES `reservations` (`reservations_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reservation_qr_tokens`
--

LOCK TABLES `reservation_qr_tokens` WRITE;
/*!40000 ALTER TABLE `reservation_qr_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `reservation_qr_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reservation_tables`
--

DROP TABLE IF EXISTS `reservation_tables`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reservation_tables` (
  `reservation_tables_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `reservations_id` bigint unsigned NOT NULL,
  `tables_id` bigint unsigned NOT NULL,
  `booked_seats` smallint unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`reservation_tables_id`),
  UNIQUE KEY `uq_rsv_table` (`reservations_id`,`tables_id`),
  KEY `reservation_tables_tables_id_foreign` (`tables_id`),
  CONSTRAINT `reservation_tables_reservations_id_foreign` FOREIGN KEY (`reservations_id`) REFERENCES `reservations` (`reservations_id`) ON DELETE CASCADE,
  CONSTRAINT `reservation_tables_tables_id_foreign` FOREIGN KEY (`tables_id`) REFERENCES `tables` (`tables_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reservation_tables`
--

LOCK TABLES `reservation_tables` WRITE;
/*!40000 ALTER TABLE `reservation_tables` DISABLE KEYS */;
/*!40000 ALTER TABLE `reservation_tables` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reservations`
--

DROP TABLE IF EXISTS `reservations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reservations` (
  `reservations_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `reservation_code` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `outlets_id` bigint unsigned NOT NULL,
  `outlet_contents_id` bigint unsigned DEFAULT NULL,
  `users_id` bigint unsigned DEFAULT NULL,
  `customer_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `customer_phone` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `customer_email` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guest_count` int unsigned NOT NULL,
  `reservation_date` date NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `reservation_status` enum('draft','pending_payment','confirmed','partially_arrived','checked_in','completed','cancelled','expired','no_show') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending_payment',
  `payment_due_at` datetime DEFAULT NULL,
  `subtotal` decimal(12,2) NOT NULL DEFAULT '0.00',
  `service_rate_percent` decimal(5,2) NOT NULL DEFAULT '5.00',
  `service_amount` decimal(12,2) NOT NULL DEFAULT '0.00',
  `tax_rate_percent` decimal(5,2) NOT NULL DEFAULT '10.00',
  `tax_amount` decimal(12,2) NOT NULL DEFAULT '0.00',
  `grand_total` decimal(12,2) NOT NULL DEFAULT '0.00',
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`reservations_id`),
  UNIQUE KEY `reservations_reservation_code_unique` (`reservation_code`),
  KEY `reservations_users_id_foreign` (`users_id`),
  KEY `idx_rsv_schedule` (`outlets_id`,`reservation_date`,`start_time`,`end_time`,`reservation_status`),
  KEY `reservations_outlet_contents_id_foreign` (`outlet_contents_id`),
  KEY `idx_rsv_payment_due` (`reservation_status`,`payment_due_at`),
  CONSTRAINT `reservations_outlet_contents_id_foreign` FOREIGN KEY (`outlet_contents_id`) REFERENCES `outlet_contents` (`outlet_contents_id`) ON DELETE SET NULL,
  CONSTRAINT `reservations_outlets_id_foreign` FOREIGN KEY (`outlets_id`) REFERENCES `outlets` (`outlets_id`) ON DELETE CASCADE,
  CONSTRAINT `reservations_users_id_foreign` FOREIGN KEY (`users_id`) REFERENCES `users` (`users_id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reservations`
--

LOCK TABLES `reservations` WRITE;
/*!40000 ALTER TABLE `reservations` DISABLE KEYS */;
/*!40000 ALTER TABLE `reservations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role_has_permissions`
--

DROP TABLE IF EXISTS `role_has_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role_has_permissions` (
  `permission_id` bigint unsigned NOT NULL,
  `role_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`permission_id`,`role_id`),
  KEY `role_has_permissions_role_id_foreign` (`role_id`),
  CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role_has_permissions`
--

LOCK TABLES `role_has_permissions` WRITE;
/*!40000 ALTER TABLE `role_has_permissions` DISABLE KEYS */;
INSERT INTO `role_has_permissions` VALUES (1,1),(2,1),(3,1),(4,1),(5,1),(6,1),(7,1),(8,1),(9,1),(10,1),(11,1),(12,1),(13,1),(14,1),(15,1),(16,1);
/*!40000 ALTER TABLE `role_has_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'admin','web','2026-12-18 05:30:13','2026-12-18 05:30:13'),(2,'manager','web','2026-12-18 05:30:13','2026-12-18 05:30:13'),(3,'finance','web','2026-12-18 05:30:13','2026-12-18 05:30:13'),(4,'cashier','web','2026-12-18 05:30:13','2026-12-18 05:30:13');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tables`
--

DROP TABLE IF EXISTS `tables`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tables` (
  `tables_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `outlets_id` bigint unsigned NOT NULL,
  `areas_id` bigint unsigned DEFAULT NULL,
  `outlet_contents_id` bigint unsigned DEFAULT NULL,
  `visibility` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'public',
  `booking_unit` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'table',
  `table_code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `capacity` int unsigned NOT NULL,
  `min_capacity` int unsigned NOT NULL DEFAULT '1',
  `position_x` decimal(8,2) NOT NULL DEFAULT '0.00',
  `position_y` decimal(8,2) NOT NULL DEFAULT '0.00',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`tables_id`),
  UNIQUE KEY `uq_outlet_event_table_code` (`outlets_id`,`outlet_contents_id`,`table_code`),
  KEY `tables_areas_id_foreign` (`areas_id`),
  KEY `tables_outlet_contents_id_foreign` (`outlet_contents_id`),
  CONSTRAINT `tables_areas_id_foreign` FOREIGN KEY (`areas_id`) REFERENCES `areas` (`areas_id`) ON DELETE CASCADE,
  CONSTRAINT `tables_outlet_contents_id_foreign` FOREIGN KEY (`outlet_contents_id`) REFERENCES `outlet_contents` (`outlet_contents_id`) ON DELETE CASCADE,
  CONSTRAINT `tables_outlets_id_foreign` FOREIGN KEY (`outlets_id`) REFERENCES `outlets` (`outlets_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tables`
--

LOCK TABLES `tables` WRITE;
/*!40000 ALTER TABLE `tables` DISABLE KEYS */;
/*!40000 ALTER TABLE `tables` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tax_service_rates`
--

DROP TABLE IF EXISTS `tax_service_rates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tax_service_rates` (
  `tax_service_rates_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `outlets_id` bigint unsigned NOT NULL,
  `tax_rate` decimal(5,2) NOT NULL,
  `service_rate` decimal(5,2) NOT NULL,
  `effective_from` date NOT NULL,
  `effective_until` date DEFAULT NULL,
  `users_id_updated_by` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`tax_service_rates_id`),
  KEY `tax_service_rates_outlets_id_foreign` (`outlets_id`),
  KEY `tax_service_rates_users_id_updated_by_foreign` (`users_id_updated_by`),
  CONSTRAINT `tax_service_rates_outlets_id_foreign` FOREIGN KEY (`outlets_id`) REFERENCES `outlets` (`outlets_id`) ON DELETE CASCADE,
  CONSTRAINT `tax_service_rates_users_id_updated_by_foreign` FOREIGN KEY (`users_id_updated_by`) REFERENCES `users` (`users_id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tax_service_rates`
--

LOCK TABLES `tax_service_rates` WRITE;
/*!40000 ALTER TABLE `tax_service_rates` DISABLE KEYS */;
/*!40000 ALTER TABLE `tax_service_rates` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_outlets`
--

DROP TABLE IF EXISTS `user_outlets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_outlets` (
  `users_id` bigint unsigned NOT NULL,
  `outlets_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`users_id`,`outlets_id`),
  KEY `user_outlets_outlets_id_foreign` (`outlets_id`),
  CONSTRAINT `user_outlets_outlets_id_foreign` FOREIGN KEY (`outlets_id`) REFERENCES `outlets` (`outlets_id`) ON DELETE CASCADE,
  CONSTRAINT `user_outlets_users_id_foreign` FOREIGN KEY (`users_id`) REFERENCES `users` (`users_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_outlets`
--

LOCK TABLES `user_outlets` WRITE;
/*!40000 ALTER TABLE `user_outlets` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_outlets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `users_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `outlets_id` bigint unsigned DEFAULT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone_number` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `avatar_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`users_id`),
  UNIQUE KEY `users_email_unique` (`email`),
  KEY `users_outlets_id_foreign` (`outlets_id`),
  CONSTRAINT `users_outlets_id_foreign` FOREIGN KEY (`outlets_id`) REFERENCES `outlets` (`outlets_id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,NULL,'Admin DINEA','it.nobisyia@dinea',NULL,'$2y$12$Fe.GGepTwfyKG/u0VvjU8eJuxY7wsK4BLvnEJzsvbRcG81b8o10f.',NULL,NULL,1,NULL,'2026-12-18 05:30:15','2026-12-18 05:30:15');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'dinea'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-18 12:32:56
