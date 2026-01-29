-- MySQL dump 10.13  Distrib 8.0.40, for Linux (x86_64)
--
-- Host: soulvet.mysql.pythonanywhere-services.com    Database: soulvet$db_soulvet
-- ------------------------------------------------------
-- Server version	8.0.40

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
-- Table structure for table `analytics_useractionlog`
--

DROP TABLE IF EXISTS `analytics_useractionlog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `analytics_useractionlog` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `action` longtext NOT NULL,
  `page` varchar(100) DEFAULT NULL,
  `product_id` int DEFAULT NULL,
  `timestamp` datetime(6) NOT NULL,
  `user_id` int DEFAULT NULL,
  `user_name` varchar(150) DEFAULT NULL,
  `extra_data` json DEFAULT NULL,
  `section` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `analytics_useractionlog_user_id_734428f0_fk_auth_user_id` (`user_id`),
  CONSTRAINT `analytics_useractionlog_user_id_734428f0_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=89 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `analytics_useractionlog`
--

LOCK TABLES `analytics_useractionlog` WRITE;
/*!40000 ALTER TABLE `analytics_useractionlog` DISABLE KEYS */;
INSERT INTO `analytics_useractionlog` VALUES (1,'? Usuario inició sesión (admin)','login',NULL,'2026-01-20 15:02:48.639264',1,'admin','{\"method\": \"POST\"}','otros'),(2,'? Entró al carrito','cart/detail',NULL,'2026-01-22 13:40:37.609087',1,'admin','{\"total_cost\": 0, \"total_items\": 0}','carrito'),(3,'? Usuario inició sesión (admin)','login',NULL,'2026-01-22 13:48:26.003378',1,'admin','{\"method\": \"POST\"}','otros'),(4,'? Usuario inició sesión (admin)','login',NULL,'2026-01-22 14:02:41.767851',1,'admin','{\"method\": \"POST\"}','otros'),(5,'? Usuario inició sesión (admin)','login',NULL,'2026-01-22 17:38:11.515138',1,'admin','{\"method\": \"POST\"}','otros'),(6,'❌ ERROR GLOBAL: AttributeError - type object \'Profile\' has no attribute \'manzana\'','web',NULL,'2026-01-23 17:50:19.969071',1,'admin','{\"path\": \"/admin/vendor/profile/\"}','errores'),(7,'❌ ERROR GLOBAL: AttributeError - type object \'Profile\' has no attribute \'manzana\'','web',NULL,'2026-01-23 17:52:19.204049',1,'admin','{\"path\": \"/admin/vendor/profile/\"}','errores'),(8,'❌ ERROR GLOBAL: AttributeError - type object \'Profile\' has no attribute \'manzana\'','web',NULL,'2026-01-23 18:43:48.599195',1,'admin','{\"path\": \"/admin/vendor/profile/\"}','errores'),(9,'? Usuario inició sesión (admin)','login',NULL,'2026-01-25 15:11:07.870252',1,'admin','{\"method\": \"POST\"}','otros'),(10,'? Usuario inició sesión (admin)','login',NULL,'2026-01-25 15:11:09.530505',1,'admin','{\"method\": \"POST\"}','otros'),(11,'? Usuario inició sesión (admin)','login',NULL,'2026-01-25 16:32:11.583774',1,'admin','{\"method\": \"POST\"}','otros'),(12,'❌ ERROR GLOBAL: OperationalError - (1054, \"Unknown column \'vendor_profile.manzana\' in \'field list\'\")','web',NULL,'2026-01-25 16:32:47.339343',1,'admin','{\"path\": \"/admin/vendor/profile/\"}','errores'),(13,'❌ ERROR GLOBAL: OperationalError - (1054, \"Unknown column \'vendor_profile.manzana\' in \'field list\'\")','web',NULL,'2026-01-25 16:33:01.537737',1,'admin','{\"path\": \"/admin/vendor/profile/\"}','errores'),(14,'❌ ERROR GLOBAL: OperationalError - (1054, \"Unknown column \'vendor_profile.manzana\' in \'field list\'\")','web',NULL,'2026-01-25 16:33:32.222061',1,'admin','{\"path\": \"/\"}','errores'),(15,'❌ ERROR GLOBAL: OperationalError - (1054, \"Unknown column \'vendor_profile.manzana\' in \'field list\'\")','web',NULL,'2026-01-25 16:33:34.554468',1,'admin','{\"path\": \"/\"}','errores'),(16,'❌ ERROR GLOBAL: OperationalError - (1054, \"Unknown column \'vendor_profile.manzana\' in \'field list\'\")','web',NULL,'2026-01-25 16:33:38.237423',1,'admin','{\"path\": \"/\"}','errores'),(17,'❌ ERROR GLOBAL: OperationalError - (1054, \"Unknown column \'vendor_profile.manzana\' in \'field list\'\")','web',NULL,'2026-01-25 16:33:40.688772',1,'admin','{\"path\": \"/\"}','errores'),(18,'❌ ERROR GLOBAL: OperationalError - (1054, \"Unknown column \'vendor_profile.manzana\' in \'field list\'\")','web',NULL,'2026-01-25 16:33:42.193492',1,'admin','{\"path\": \"/\"}','errores'),(19,'❌ ERROR GLOBAL: OperationalError - (1054, \"Unknown column \'vendor_profile.manzana\' in \'field list\'\")','web',NULL,'2026-01-25 16:33:58.810156',1,'admin','{\"path\": \"/\"}','errores'),(20,'❌ ERROR GLOBAL: OperationalError - (1054, \"Unknown column \'vendor_profile.manzana\' in \'field list\'\")','web',NULL,'2026-01-25 16:34:55.018889',1,'admin','{\"path\": \"/\"}','errores'),(21,'❌ ERROR GLOBAL: OperationalError - (1054, \"Unknown column \'vendor_profile.manzana\' in \'field list\'\")','web',NULL,'2026-01-25 17:54:40.771780',1,'admin','{\"path\": \"/\"}','errores'),(22,'❌ ERROR GLOBAL: OperationalError - (1054, \"Unknown column \'vendor_profile.manzana\' in \'field list\'\")','web',NULL,'2026-01-25 17:54:47.116160',1,'admin','{\"path\": \"/\"}','errores'),(23,'❌ ERROR GLOBAL: OperationalError - (1054, \"Unknown column \'vendor_profile.manzana\' in \'field list\'\")','web',NULL,'2026-01-25 17:54:57.917752',1,'admin','{\"path\": \"/\"}','errores'),(24,'? Usuario inició sesión (admin)','login',NULL,'2026-01-25 18:04:52.657111',1,'admin','{\"method\": \"POST\"}','otros'),(25,'❌ ERROR GLOBAL: IntegrityError - (1062, \"Duplicate entry \'2\' for key \'vendor_profile.user_id\'\")','web',NULL,'2026-01-25 19:30:02.743691',NULL,'Sistema','{\"path\": \"/vendor/become-customer/\"}','errores'),(26,'❌ ERROR GLOBAL: IntegrityError - (1062, \"Duplicate entry \'3\' for key \'vendor_profile.user_id\'\")','web',NULL,'2026-01-25 19:30:08.056180',NULL,'Sistema','{\"path\": \"/vendor/become-customer/\"}','errores'),(27,'❌ ERROR GLOBAL: IntegrityError - (1062, \"Duplicate entry \'4\' for key \'vendor_profile.user_id\'\")','web',NULL,'2026-01-25 19:30:50.432361',NULL,'Sistema','{\"path\": \"/vendor/become-customer/\"}','errores'),(28,'❌ ERROR GLOBAL: IntegrityError - (1062, \"Duplicate entry \'5\' for key \'vendor_profile.user_id\'\")','web',NULL,'2026-01-25 19:35:24.300804',NULL,'Sistema','{\"path\": \"/vendor/become-vendor/\"}','errores'),(29,'❌ ERROR GLOBAL: IntegrityError - (1062, \"Duplicate entry \'6\' for key \'vendor_profile.user_id\'\")','web',NULL,'2026-01-25 19:53:22.971298',NULL,'Sistema','{\"path\": \"/vendor/become-customer/\"}','errores'),(30,'❌ ERROR GLOBAL: IntegrityError - (1062, \"Duplicate entry \'7\' for key \'vendor_profile.user_id\'\")','web',NULL,'2026-01-25 20:56:14.825367',NULL,'Sistema','{\"path\": \"/vendor/become-customer/\"}','errores'),(31,'? Usuario inició sesión (admin)','login',NULL,'2026-01-26 00:17:49.117362',1,'admin','{\"method\": \"POST\"}','otros'),(32,'? Usuario inició sesión (admin)','login',NULL,'2026-01-26 12:20:19.450238',1,'admin','{\"method\": \"POST\"}','otros'),(33,'? Usuario inició sesión (admin)','login',NULL,'2026-01-26 13:19:46.546513',1,'admin','{\"method\": \"POST\"}','otros'),(34,'? Usuario inició sesión (admin)','login',NULL,'2026-01-26 13:34:22.627684',1,'admin','{\"method\": \"POST\"}','otros'),(35,'❌ ERROR GLOBAL: TemplateDoesNotExist - core/register_vendor.html','web',NULL,'2026-01-26 14:11:37.289825',1,'admin','{\"path\": \"/vendor/become-vendor/\"}','errores'),(36,'❌ ERROR GLOBAL: TemplateDoesNotExist - core/register_vendor.html','web',NULL,'2026-01-26 14:11:44.871226',NULL,'Sistema','{\"path\": \"/vendor/become-vendor/\"}','errores'),(37,'❌ ERROR GLOBAL: TemplateDoesNotExist - core/register_vendor.html','web',NULL,'2026-01-26 14:13:06.528364',NULL,'Sistema','{\"path\": \"/vendor/become-vendor/\"}','errores'),(38,'? Usuario inició sesión (admin)','login',NULL,'2026-01-26 14:13:50.213043',1,'admin','{\"method\": \"POST\"}','otros'),(39,'? Usuario inició sesión (admin)','login',NULL,'2026-01-26 16:00:08.679592',1,'admin','{\"method\": \"POST\"}','otros'),(40,'? Usuario inició sesión (admin)','login',NULL,'2026-01-26 16:04:42.078680',1,'admin','{\"method\": \"POST\"}','otros'),(41,'? Usuario inició sesión (admin)','login',NULL,'2026-01-26 16:46:26.143007',1,'admin','{\"method\": \"POST\"}','otros'),(42,'? Usuario inició sesión (admin)','login',NULL,'2026-01-26 16:59:47.865996',1,'admin','{\"method\": \"POST\"}','otros'),(43,'? Usuario inició sesión (admin)','login',NULL,'2026-01-26 16:59:48.179480',1,'admin','{\"method\": \"POST\"}','otros'),(44,'❌ ERROR GLOBAL: IntegrityError - (1062, \"Duplicate entry \'vendedor\' for key \'auth_user.username\'\")','web',NULL,'2026-01-26 17:16:30.389794',NULL,'Sistema','{\"path\": \"/vendor/become-vendor/\"}','errores'),(45,'? Usuario inició sesión (admin)','login',NULL,'2026-01-26 17:19:21.465346',1,'admin','{\"method\": \"POST\"}','otros'),(46,'? Usuario inició sesión (admin)','login',NULL,'2026-01-26 20:19:01.738624',1,'admin','{\"method\": \"POST\"}','otros'),(47,'? Usuario inició sesión (admin)','login',NULL,'2026-01-26 20:21:19.732254',1,'admin','{\"method\": \"POST\"}','otros'),(48,'? Usuario inició sesión (admin)','login',NULL,'2026-01-26 20:21:20.494028',1,'admin','{\"method\": \"POST\"}','otros'),(49,'? Usuario inició sesión (admin)','login',NULL,'2026-01-26 20:21:22.839227',1,'admin','{\"method\": \"POST\"}','otros'),(50,'? Usuario inició sesión (admin)','login',NULL,'2026-01-26 21:17:23.970203',1,'admin','{\"method\": \"POST\"}','otros'),(51,'? Usuario inició sesión (admin)','login',NULL,'2026-01-26 21:49:46.437098',1,'admin','{\"method\": \"POST\"}','otros'),(52,'? Usuario inició sesión (admin)','login',NULL,'2026-01-26 23:55:36.590797',1,'admin','{\"method\": \"POST\"}','otros'),(53,'? Usuario inició sesión (admin)','login',NULL,'2026-01-27 00:24:11.996856',1,'admin','{\"method\": \"POST\"}','otros'),(54,'? Usuario inició sesión (admin)','login',NULL,'2026-01-27 00:51:10.770248',1,'admin','{\"method\": \"POST\"}','otros'),(55,'? Usuario inició sesión (admin)','login',NULL,'2026-01-27 11:35:01.460167',1,'admin','{\"method\": \"POST\"}','otros'),(56,'? Usuario inició sesión (admin)','login',NULL,'2026-01-27 11:35:02.543334',1,'admin','{\"method\": \"POST\"}','otros'),(57,'? Usuario inició sesión (admin)','login',NULL,'2026-01-27 13:18:12.255799',1,'admin','{\"method\": \"POST\"}','otros'),(58,'? Usuario inició sesión (admin)','login',NULL,'2026-01-27 13:28:35.771563',1,'admin','{\"method\": \"POST\"}','otros'),(59,'? Usuario inició sesión (admin)','login',NULL,'2026-01-27 15:06:23.535806',1,'admin','{\"method\": \"POST\"}','otros'),(60,'? Usuario inició sesión (admin)','login',NULL,'2026-01-27 15:56:38.498683',1,'admin','{\"method\": \"POST\"}','otros'),(61,'? Usuario inició sesión (admin)','login',NULL,'2026-01-27 16:09:13.321776',1,'admin','{\"method\": \"POST\"}','otros'),(62,'? Usuario inició sesión (admin)','login',NULL,'2026-01-28 14:15:09.485930',1,'admin','{\"method\": \"POST\"}','otros'),(63,'? Usuario inició sesión (admin)','login',NULL,'2026-01-28 14:19:27.435837',1,'admin','{\"method\": \"POST\"}','otros'),(64,'? Usuario inició sesión (admin)','login',NULL,'2026-01-28 14:42:10.331965',1,'admin','{\"method\": \"POST\"}','otros'),(65,'? Usuario inició sesión (admin)','login',NULL,'2026-01-28 14:52:58.360553',1,'admin','{\"method\": \"POST\"}','otros'),(66,'? Entró al carrito','cart/detail',NULL,'2026-01-28 14:55:20.223111',NULL,'g','{\"total_cost\": 0, \"total_items\": 0}','carrito'),(67,'? Usuario inició sesión (admin)','login',NULL,'2026-01-28 14:55:30.461558',1,'admin','{\"method\": \"POST\"}','otros'),(68,'? Usuario inició sesión (admin)','login',NULL,'2026-01-28 16:57:09.722004',1,'admin','{\"method\": \"POST\"}','otros'),(69,'? Usuario inició sesión (admin)','login',NULL,'2026-01-28 17:20:05.621177',1,'admin','{\"method\": \"POST\"}','otros'),(70,'? Usuario inició sesión (admin)','login',NULL,'2026-01-28 17:21:32.652265',1,'admin','{\"method\": \"POST\"}','otros'),(71,'? Usuario inició sesión (admin)','login',NULL,'2026-01-28 17:24:29.752843',1,'admin','{\"method\": \"POST\"}','otros'),(72,'? Usuario inició sesión (admin)','login',NULL,'2026-01-28 22:22:55.841553',1,'admin','{\"method\": \"POST\"}','otros'),(73,'? Usuario inició sesión (admin)','login',NULL,'2026-01-28 22:27:16.159667',1,'admin','{\"method\": \"POST\"}','otros'),(74,'? Usuario inició sesión (admin)','login',NULL,'2026-01-28 23:02:26.485634',1,'admin','{\"method\": \"POST\"}','otros'),(75,'? Usuario inició sesión (admin)','login',NULL,'2026-01-28 23:03:51.177013',1,'admin','{\"method\": \"POST\"}','otros'),(76,'? Usuario inició sesión (admin)','login',NULL,'2026-01-28 23:30:28.637485',1,'admin','{\"method\": \"POST\"}','otros'),(77,'? Usuario inició sesión (admin)','login',NULL,'2026-01-28 23:32:18.450980',1,'admin','{\"method\": \"POST\"}','otros'),(78,'? Usuario inició sesión (admin)','login',NULL,'2026-01-28 23:35:07.205237',1,'admin','{\"method\": \"POST\"}','otros'),(79,'? Usuario inició sesión (admin)','login',NULL,'2026-01-28 23:38:02.656571',1,'admin','{\"method\": \"POST\"}','otros'),(80,'? Usuario inició sesión (admin)','login',NULL,'2026-01-29 00:19:24.764465',1,'admin','{\"method\": \"POST\"}','otros'),(81,'? Usuario inició sesión (admin)','login',NULL,'2026-01-29 00:26:23.769879',1,'admin','{\"method\": \"POST\"}','otros'),(82,'? Usuario inició sesión (admin)','login',NULL,'2026-01-29 00:28:32.257291',1,'admin','{\"method\": \"POST\"}','otros'),(83,'? Usuario inició sesión (admin)','login',NULL,'2026-01-29 01:17:26.724017',1,'admin','{\"method\": \"POST\"}','otros'),(84,'? Usuario inició sesión (admin)','login',NULL,'2026-01-29 01:26:31.330786',1,'admin','{\"method\": \"POST\"}','otros'),(85,'? Usuario inició sesión (admin)','login',NULL,'2026-01-29 01:33:29.965855',1,'admin','{\"method\": \"POST\"}','otros'),(86,'? Usuario inició sesión (admin)','login',NULL,'2026-01-29 11:52:00.414943',1,'admin','{\"method\": \"POST\"}','otros'),(87,'❌ ERROR GLOBAL: AttributeError - Unable to lookup \'manzana_usuario\' on User or CustomUserAdmin','web',NULL,'2026-01-29 13:53:08.095479',1,'admin','{\"path\": \"/admin/auth/user/\"}','errores'),(88,'❌ ERROR GLOBAL: AttributeError - Unable to lookup \'manzana_usuario\' on User or CustomUserAdmin','web',NULL,'2026-01-29 13:53:12.558396',1,'admin','{\"path\": \"/admin/auth/user/\"}','errores');
/*!40000 ALTER TABLE `analytics_useractionlog` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `assistant_dailysummaryquestion`
--

DROP TABLE IF EXISTS `assistant_dailysummaryquestion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `assistant_dailysummaryquestion` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `date` date NOT NULL,
  `summary_question` longtext NOT NULL,
  `raw_data` longtext NOT NULL,
  `created_at` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `date` (`date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `assistant_dailysummaryquestion`
--

LOCK TABLES `assistant_dailysummaryquestion` WRITE;
/*!40000 ALTER TABLE `assistant_dailysummaryquestion` DISABLE KEYS */;
/*!40000 ALTER TABLE `assistant_dailysummaryquestion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `assistant_userquestion`
--

DROP TABLE IF EXISTS `assistant_userquestion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `assistant_userquestion` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `original_text` longtext NOT NULL,
  `summarized_question` longtext NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `assistant_userquestion_user_id_83c106f2_fk_auth_user_id` (`user_id`),
  CONSTRAINT `assistant_userquestion_user_id_83c106f2_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `assistant_userquestion`
--

LOCK TABLES `assistant_userquestion` WRITE;
/*!40000 ALTER TABLE `assistant_userquestion` DISABLE KEYS */;
/*!40000 ALTER TABLE `assistant_userquestion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_group`
--

DROP TABLE IF EXISTS `auth_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group`
--

LOCK TABLES `auth_group` WRITE;
/*!40000 ALTER TABLE `auth_group` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_group_permissions`
--

DROP TABLE IF EXISTS `auth_group_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group_permissions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `group_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group_permissions`
--

LOCK TABLES `auth_group_permissions` WRITE;
/*!40000 ALTER TABLE `auth_group_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_permission`
--

DROP TABLE IF EXISTS `auth_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_permission` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=129 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_permission`
--

LOCK TABLES `auth_permission` WRITE;
/*!40000 ALTER TABLE `auth_permission` DISABLE KEYS */;
INSERT INTO `auth_permission` VALUES (1,'Can add log entry',1,'add_logentry'),(2,'Can change log entry',1,'change_logentry'),(3,'Can delete log entry',1,'delete_logentry'),(4,'Can view log entry',1,'view_logentry'),(5,'Can add permission',2,'add_permission'),(6,'Can change permission',2,'change_permission'),(7,'Can delete permission',2,'delete_permission'),(8,'Can view permission',2,'view_permission'),(9,'Can add group',3,'add_group'),(10,'Can change group',3,'change_group'),(11,'Can delete group',3,'delete_group'),(12,'Can view group',3,'view_group'),(13,'Can add user',4,'add_user'),(14,'Can change user',4,'change_user'),(15,'Can delete user',4,'delete_user'),(16,'Can view user',4,'view_user'),(17,'Can add content type',5,'add_contenttype'),(18,'Can change content type',5,'change_contenttype'),(19,'Can delete content type',5,'delete_contenttype'),(20,'Can view content type',5,'view_contenttype'),(21,'Can add session',6,'add_session'),(22,'Can change session',6,'change_session'),(23,'Can delete session',6,'delete_session'),(24,'Can view session',6,'view_session'),(25,'Can add country',7,'add_country'),(26,'Can change country',7,'change_country'),(27,'Can delete country',7,'delete_country'),(28,'Can view country',7,'view_country'),(29,'Can add category',8,'add_category'),(30,'Can change category',8,'change_category'),(31,'Can delete category',8,'delete_category'),(32,'Can view category',8,'view_category'),(33,'Can add product',9,'add_product'),(34,'Can change product',9,'change_product'),(35,'Can delete product',9,'delete_product'),(36,'Can view product',9,'view_product'),(37,'Can add ingredient',10,'add_ingredient'),(38,'Can change ingredient',10,'change_ingredient'),(39,'Can delete ingredient',10,'delete_ingredient'),(40,'Can view ingredient',10,'view_ingredient'),(41,'Can add product ingredient',11,'add_productingredient'),(42,'Can change product ingredient',11,'change_productingredient'),(43,'Can delete product ingredient',11,'delete_productingredient'),(44,'Can view product ingredient',11,'view_productingredient'),(45,'Can add ingredient category',12,'add_ingredientcategory'),(46,'Can change ingredient category',12,'change_ingredientcategory'),(47,'Can delete ingredient category',12,'delete_ingredientcategory'),(48,'Can view ingredient category',12,'view_ingredientcategory'),(49,'Can add order',13,'add_order'),(50,'Can change order',13,'change_order'),(51,'Can delete order',13,'delete_order'),(52,'Can view order',13,'view_order'),(53,'Can add order item',14,'add_orderitem'),(54,'Can change order item',14,'change_orderitem'),(55,'Can delete order item',14,'delete_orderitem'),(56,'Can view order item',14,'view_orderitem'),(57,'Can add provincia',15,'add_provincia'),(58,'Can change provincia',15,'change_provincia'),(59,'Can delete provincia',15,'delete_provincia'),(60,'Can view provincia',15,'view_provincia'),(61,'Can add region',16,'add_region'),(62,'Can change region',16,'change_region'),(63,'Can delete region',16,'delete_region'),(64,'Can view region',16,'view_region'),(65,'Can add comuna',17,'add_comuna'),(66,'Can change comuna',17,'change_comuna'),(67,'Can delete comuna',17,'delete_comuna'),(68,'Can view comuna',17,'view_comuna'),(69,'Can add Carrito Temporal',18,'add_tempcart'),(70,'Can change Carrito Temporal',18,'change_tempcart'),(71,'Can delete Carrito Temporal',18,'delete_tempcart'),(72,'Can view Carrito Temporal',18,'view_tempcart'),(73,'Can add Item Temporal',19,'add_tempitem'),(74,'Can change Item Temporal',19,'change_tempitem'),(75,'Can delete Item Temporal',19,'delete_tempitem'),(76,'Can view Item Temporal',19,'view_tempitem'),(77,'Can add login token',20,'add_logintoken'),(78,'Can change login token',20,'change_logintoken'),(79,'Can delete login token',20,'delete_logintoken'),(80,'Can view login token',20,'view_logintoken'),(81,'Can add user action log',21,'add_useractionlog'),(82,'Can change user action log',21,'change_useractionlog'),(83,'Can delete user action log',21,'delete_useractionlog'),(84,'Can view user action log',21,'view_useractionlog'),(85,'Can add vendor',22,'add_vendor'),(86,'Can change vendor',22,'change_vendor'),(87,'Can delete vendor',22,'delete_vendor'),(88,'Can view vendor',22,'view_vendor'),(89,'Can add Perfil',23,'add_profile'),(90,'Can change Perfil',23,'change_profile'),(91,'Can delete Perfil',23,'delete_profile'),(92,'Can view Perfil',23,'view_profile'),(93,'Can add Preferencia',24,'add_preference'),(94,'Can change Preferencia',24,'change_preference'),(95,'Can delete Preferencia',24,'delete_preference'),(96,'Can view Preferencia',24,'view_preference'),(97,'Can add Preferencia del Usuario',25,'add_userpreference'),(98,'Can change Preferencia del Usuario',25,'change_userpreference'),(99,'Can delete Preferencia del Usuario',25,'delete_userpreference'),(100,'Can view Preferencia del Usuario',25,'view_userpreference'),(101,'Can add Alergia',26,'add_allergy'),(102,'Can change Alergia',26,'change_allergy'),(103,'Can delete Alergia',26,'delete_allergy'),(104,'Can view Alergia',26,'view_allergy'),(105,'Can add vendor weekly menu',27,'add_vendorweeklymenu'),(106,'Can change vendor weekly menu',27,'change_vendorweeklymenu'),(107,'Can delete vendor weekly menu',27,'delete_vendorweeklymenu'),(108,'Can view vendor weekly menu',27,'view_vendorweeklymenu'),(109,'Can add offer',28,'add_offer'),(110,'Can change offer',28,'change_offer'),(111,'Can delete offer',28,'delete_offer'),(112,'Can view offer',28,'view_offer'),(113,'Can add user question',29,'add_userquestion'),(114,'Can change user question',29,'change_userquestion'),(115,'Can delete user question',29,'delete_userquestion'),(116,'Can view user question',29,'view_userquestion'),(117,'Can add daily summary question',30,'add_dailysummaryquestion'),(118,'Can change daily summary question',30,'change_dailysummaryquestion'),(119,'Can delete daily summary question',30,'delete_dailysummaryquestion'),(120,'Can view daily summary question',30,'view_dailysummaryquestion'),(121,'Can add vendor api key',31,'add_vendorapikey'),(122,'Can change vendor api key',31,'change_vendorapikey'),(123,'Can delete vendor api key',31,'delete_vendorapikey'),(124,'Can view vendor api key',31,'view_vendorapikey'),(125,'Can add vendor message log',32,'add_vendormessagelog'),(126,'Can change vendor message log',32,'change_vendormessagelog'),(127,'Can delete vendor message log',32,'delete_vendormessagelog'),(128,'Can view vendor message log',32,'view_vendormessagelog');
/*!40000 ALTER TABLE `auth_permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user`
--

DROP TABLE IF EXISTS `auth_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=54 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user`
--

LOCK TABLES `auth_user` WRITE;
/*!40000 ALTER TABLE `auth_user` DISABLE KEYS */;
INSERT INTO `auth_user` VALUES (1,'pbkdf2_sha256$1000000$C8LJ8RuA5AbaqlV86kKgrU$9yNVVfheY03p2rfK4hSlI5n2oF6iuxnsJXB+sN/H5rk=','2026-01-29 11:52:00.338604',1,'admin','','','valeleivarojo@gmail.com',1,1,'2026-01-20 14:00:18.167862'),(34,'pbkdf2_sha256$1000000$sB0x37GqfWDVGQsbsXVhb6$D90eySuZmFY7zceO39TPgs0doaRsrG2GsBupfur73t8=','2026-01-28 14:19:14.081133',0,'aaaak','nicole','alejandra','aaaaas@gmail.com',0,1,'2026-01-28 14:19:00.449246'),(43,'pbkdf2_sha256$1000000$JUOGeP2fDuqLG2V6FE0opE$DjNHlNrqEjj0W8MqbyrsmSuCdnTlTPYXqH1Q2NXOkQ4=','2026-01-28 22:27:07.575186',0,'vendedormil','valeska','as','vendedormil@gmail.com',0,1,'2026-01-28 22:27:00.633845'),(45,'pbkdf2_sha256$1000000$dA7Djteu8qet1fcRMPiFpu$UVZwUD42fn5wSKQSVGy9tbZTo+7VwJet2Ap7ODt4XrY=','2026-01-28 23:03:34.384328',0,'vendedortest1','vendedortest1','vendedortest1','vendedortest1@gmia.com',0,1,'2026-01-28 23:03:28.669354'),(50,'pbkdf2_sha256$1000000$vxIbVcNmpdyY3Ww5NgDZ1z$lNvOz9OBpYK2Rj94IJd4unmve7yrH4PU8Xy53gD4FvE=','2026-01-29 00:26:11.167144',0,'cliente11','cliente11','cliente11','cliente11@gmail.com',0,1,'2026-01-29 00:26:04.816479'),(51,'pbkdf2_sha256$1000000$Fch5QgE9RLkEUev0edn60Z$L5pnncFw3DASHhCRrEIUiz7AKFKzO3TOmcbcMk64soI=','2026-01-29 00:28:16.837610',0,'vendedor11','vendedor11','vendedor11','vendedor11@gmail.com',0,1,'2026-01-29 00:28:10.125799'),(52,'pbkdf2_sha256$1000000$KU8XHMbaxB6qTFl49qf1y0$Ka4bpsDVMombgofyYQaze7+67fNqq+4rxIb4l3S7x6Y=','2026-01-29 01:26:11.549925',0,'vendedor12','vendedor12','vendedor12','vendedor12@gmail.com',0,1,'2026-01-29 01:26:06.179691'),(53,'pbkdf2_sha256$1000000$z4bzYPLuReA6zWxhvf9ZOX$uqVe8MnLPD3fpqsJ/buDxH40rozpsuNGFjLhxKXxQhk=','2026-01-29 01:33:19.288239',0,'cliente12','cliente12','cliente12','cliente12@gmail.com',0,1,'2026-01-29 01:33:14.420910');
/*!40000 ALTER TABLE `auth_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user_groups`
--

DROP TABLE IF EXISTS `auth_user_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_groups` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `group_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`),
  CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_groups`
--

LOCK TABLES `auth_user_groups` WRITE;
/*!40000 ALTER TABLE `auth_user_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user_user_permissions`
--

DROP TABLE IF EXISTS `auth_user_user_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_user_permissions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_user_permissions`
--

LOCK TABLES `auth_user_user_permissions` WRITE;
/*!40000 ALTER TABLE `auth_user_user_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user_user_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `botapi_logintoken`
--

DROP TABLE IF EXISTS `botapi_logintoken`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `botapi_logintoken` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `token` varchar(64) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `expires_at` datetime(6) NOT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `token` (`token`),
  KEY `botapi_logintoken_user_id_3d92e312_fk_auth_user_id` (`user_id`),
  CONSTRAINT `botapi_logintoken_user_id_3d92e312_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `botapi_logintoken`
--

LOCK TABLES `botapi_logintoken` WRITE;
/*!40000 ALTER TABLE `botapi_logintoken` DISABLE KEYS */;
/*!40000 ALTER TABLE `botapi_logintoken` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `botapi_tempcart`
--

DROP TABLE IF EXISTS `botapi_tempcart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `botapi_tempcart` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `token` varchar(100) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `phone` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `token` (`token`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `botapi_tempcart`
--

LOCK TABLES `botapi_tempcart` WRITE;
/*!40000 ALTER TABLE `botapi_tempcart` DISABLE KEYS */;
/*!40000 ALTER TABLE `botapi_tempcart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `botapi_tempitem`
--

DROP TABLE IF EXISTS `botapi_tempitem`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `botapi_tempitem` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `quantity` int unsigned NOT NULL,
  `cart_id` bigint NOT NULL,
  `product_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `botapi_tempitem_cart_id_60fce837_fk_botapi_tempcart_id` (`cart_id`),
  KEY `botapi_tempitem_product_id_c76fd63c_fk_product_product_id` (`product_id`),
  CONSTRAINT `botapi_tempitem_cart_id_60fce837_fk_botapi_tempcart_id` FOREIGN KEY (`cart_id`) REFERENCES `botapi_tempcart` (`id`),
  CONSTRAINT `botapi_tempitem_product_id_c76fd63c_fk_product_product_id` FOREIGN KEY (`product_id`) REFERENCES `product_product` (`id`),
  CONSTRAINT `botapi_tempitem_chk_1` CHECK ((`quantity` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `botapi_tempitem`
--

LOCK TABLES `botapi_tempitem` WRITE;
/*!40000 ALTER TABLE `botapi_tempitem` DISABLE KEYS */;
/*!40000 ALTER TABLE `botapi_tempitem` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `core_country`
--

DROP TABLE IF EXISTS `core_country`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `core_country` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `iso_code` varchar(5) NOT NULL,
  `phone_code` varchar(10) NOT NULL,
  `currency` varchar(10) DEFAULT NULL,
  `mobile_prefix` varchar(5) DEFAULT NULL,
  `currency_symbol` varchar(5) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`),
  UNIQUE KEY `iso_code` (`iso_code`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `core_country`
--

LOCK TABLES `core_country` WRITE;
/*!40000 ALTER TABLE `core_country` DISABLE KEYS */;
INSERT INTO `core_country` VALUES (1,'Chile','CL','+56','CLP','9','$');
/*!40000 ALTER TABLE `core_country` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_admin_log`
--

DROP TABLE IF EXISTS `django_admin_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_admin_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint unsigned NOT NULL,
  `change_message` longtext NOT NULL,
  `content_type_id` int DEFAULT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`),
  CONSTRAINT `django_admin_log_chk_1` CHECK ((`action_flag` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=89 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_admin_log`
--

LOCK TABLES `django_admin_log` WRITE;
/*!40000 ALTER TABLE `django_admin_log` DISABLE KEYS */;
INSERT INTO `django_admin_log` VALUES (1,'2026-01-20 15:04:33.982640','1','Chile (+56)',1,'[{\"added\": {}}]',7,1),(2,'2026-01-26 13:32:43.198379','16','vendedor_2',3,'',23,1),(3,'2026-01-26 16:01:02.628293','19','coni',3,'',23,1),(4,'2026-01-26 16:01:02.628360','17','usuario_2',3,'',23,1),(5,'2026-01-26 16:01:02.628387','18','usuario_3',3,'',23,1),(6,'2026-01-26 16:01:02.628410','14','vendedor_1',3,'',23,1),(7,'2026-01-26 16:01:24.435964','14','coni',3,'',4,1),(8,'2026-01-26 16:01:24.436042','12','usuario_2',3,'',4,1),(9,'2026-01-26 16:01:24.436066','13','usuario_3',3,'',4,1),(10,'2026-01-26 16:01:24.436089','9','vendedor_1',3,'',4,1),(11,'2026-01-26 16:01:24.436113','11','vendedor_2',3,'',4,1),(12,'2026-01-26 16:48:52.616428','20','usuario_2',3,'',23,1),(13,'2026-01-26 16:48:52.616490','21','vendedor_1',3,'',23,1),(14,'2026-01-26 16:58:00.165298','24','cliente1',3,'',23,1),(15,'2026-01-26 16:58:00.165358','13','usuario_1',3,'',23,1),(16,'2026-01-26 16:58:00.310678','24','cliente1',3,'',23,1),(17,'2026-01-26 16:58:00.310943','13','usuario_1',3,'',23,1),(18,'2026-01-27 11:35:43.451153','5','asdf',3,'',22,1),(19,'2026-01-27 11:35:49.638994','4','Pizzeria Don -juanasd',3,'',22,1),(20,'2026-01-27 11:35:49.639098','6','Pizzeria Don -juanasdss',3,'',22,1),(21,'2026-01-27 11:35:49.639122','3','Pizzeria Don -juass',3,'',22,1),(22,'2026-01-27 11:35:49.639179','7','wewerwrwrw',3,'',22,1),(23,'2026-01-27 11:36:05.307608','32','aaaa',3,'',23,1),(24,'2026-01-27 11:36:05.307659','33','admin',3,'',23,1),(25,'2026-01-27 11:36:05.307687','35','asdsad',3,'',23,1),(26,'2026-01-27 11:36:05.307715','25','coni',3,'',23,1),(27,'2026-01-27 11:36:05.307737','30','dasfasfasfa',3,'',23,1),(28,'2026-01-27 11:36:05.307759','34','mama',3,'',23,1),(29,'2026-01-27 11:36:05.307780','31','sdfasdfasdf',3,'',23,1),(30,'2026-01-27 11:36:05.307799','28','sdfdsfsaaaa',3,'',23,1),(31,'2026-01-27 11:36:05.307817','29','sdfsfsfsfs',3,'',23,1),(32,'2026-01-27 11:36:05.307837','15','soulvet',3,'',23,1),(33,'2026-01-27 11:36:05.307874','22','test_mz_01',3,'',23,1),(34,'2026-01-27 11:36:05.307897','27','usuario22',3,'',23,1),(35,'2026-01-27 11:36:05.307918','26','vendedor',3,'',23,1),(36,'2026-01-27 14:59:51.626509','36','admin',2,'[{\"changed\": {\"fields\": [\"Country\", \"Region\", \"Provincia\", \"Comuna\"]}}]',23,1),(37,'2026-01-27 14:59:53.548756','36','admin',2,'[{\"changed\": {\"fields\": [\"Country\", \"Region\", \"Provincia\", \"Comuna\"]}}]',23,1),(38,'2026-01-27 15:00:18.636203','36','admin',2,'[]',23,1),(39,'2026-01-27 15:00:32.961625','36','admin',2,'[{\"changed\": {\"fields\": [\"Manzana\"]}}]',23,1),(40,'2026-01-27 15:01:32.050679','36','admin',2,'[{\"changed\": {\"fields\": [\"Manzana\", \"Lat\", \"Lng\"]}}]',23,1),(41,'2026-01-28 14:15:28.729203','38','test',3,'',23,1),(42,'2026-01-28 14:15:28.729243','39','U1',3,'',23,1),(43,'2026-01-28 14:15:28.729260','40','ven1',3,'',23,1),(44,'2026-01-29 13:37:39.201444','47','as',3,'',23,1),(45,'2026-01-29 13:37:39.201512','42','asdadadasdada',3,'',23,1),(46,'2026-01-29 13:37:39.201540','54','cliente1millona',3,'',23,1),(47,'2026-01-29 13:37:39.201563','53','clientemil',3,'',23,1),(48,'2026-01-29 13:37:39.201586','56','clienteprueba',3,'',23,1),(49,'2026-01-29 13:37:39.201608','44','g',3,'',23,1),(50,'2026-01-29 13:37:39.201642','48','mar',3,'',23,1),(51,'2026-01-29 13:37:39.201665','45','ss',3,'',23,1),(52,'2026-01-29 13:37:39.201686','43','test1000',3,'',23,1),(53,'2026-01-29 13:37:39.201707','46','testmil',3,'',23,1),(54,'2026-01-29 13:37:39.201726','55','vasdad',3,'',23,1),(55,'2026-01-29 13:37:39.201822','37','vendedor_166',3,'',23,1),(56,'2026-01-29 14:06:43.978082','27','aaaa',3,'',4,1),(57,'2026-01-29 14:06:43.978149','40','as',3,'',4,1),(58,'2026-01-29 14:06:43.978176','35','asdadadasdada',3,'',4,1),(59,'2026-01-29 14:06:43.978198','29','asdsad',3,'',4,1),(60,'2026-01-29 14:06:43.978217','18','cliente1',3,'',4,1),(61,'2026-01-29 14:06:43.978236','47','cliente1millona',3,'',4,1),(62,'2026-01-29 14:06:43.978254','46','clientemil',3,'',4,1),(63,'2026-01-29 14:06:43.978278','49','clienteprueba',3,'',4,1),(64,'2026-01-29 14:06:43.978297','19','coni',3,'',4,1),(65,'2026-01-29 14:06:43.978317','25','dasfasfasfa',3,'',4,1),(66,'2026-01-29 14:06:43.978334','37','g',3,'',4,1),(67,'2026-01-29 14:06:43.978352','28','mama',3,'',4,1),(68,'2026-01-29 14:06:43.978370','41','mar',3,'',4,1),(69,'2026-01-29 14:06:43.978385','26','sdfasdfasdf',3,'',4,1),(70,'2026-01-29 14:06:43.978401','23','sdfdsfsaaaa',3,'',4,1),(71,'2026-01-29 14:06:43.978417','24','sdfsfsfsfs',3,'',4,1),(72,'2026-01-29 14:06:43.978434','10','soulvet',3,'',4,1),(73,'2026-01-29 14:06:43.978450','38','ss',3,'',4,1),(74,'2026-01-29 14:06:43.978466','31','test',3,'',4,1),(75,'2026-01-29 14:06:43.978483','36','test1000',3,'',4,1),(76,'2026-01-29 14:06:43.978500','42','test1millon',3,'',4,1),(77,'2026-01-29 14:06:43.978517','44','test2mil',3,'',4,1),(78,'2026-01-29 14:06:43.978534','39','testmil',3,'',4,1),(79,'2026-01-29 14:06:43.978552','17','test_mz_01',3,'',4,1),(80,'2026-01-29 14:06:43.978570','32','U1',3,'',4,1),(81,'2026-01-29 14:06:43.978588','22','usuario22',3,'',4,1),(82,'2026-01-29 14:06:43.978605','8','usuario_1',3,'',4,1),(83,'2026-01-29 14:06:43.978622','15','usuario_2',3,'',4,1),(84,'2026-01-29 14:06:43.978638','48','vasdad',3,'',4,1),(85,'2026-01-29 14:06:43.978654','33','ven1',3,'',4,1),(86,'2026-01-29 14:06:43.978669','20','vendedor',3,'',4,1),(87,'2026-01-29 14:06:43.978686','16','vendedor_1',3,'',4,1),(88,'2026-01-29 14:06:43.978703','30','vendedor_166',3,'',4,1);
/*!40000 ALTER TABLE `django_admin_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_content_type`
--

DROP TABLE IF EXISTS `django_content_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_content_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_content_type`
--

LOCK TABLES `django_content_type` WRITE;
/*!40000 ALTER TABLE `django_content_type` DISABLE KEYS */;
INSERT INTO `django_content_type` VALUES (1,'admin','logentry'),(21,'analytics','useractionlog'),(30,'assistant','dailysummaryquestion'),(29,'assistant','userquestion'),(3,'auth','group'),(2,'auth','permission'),(4,'auth','user'),(20,'botapi','logintoken'),(18,'botapi','tempcart'),(19,'botapi','tempitem'),(5,'contenttypes','contenttype'),(7,'core','country'),(17,'location','comuna'),(15,'location','provincia'),(16,'location','region'),(28,'offers','offer'),(13,'order','order'),(14,'order','orderitem'),(8,'product','category'),(10,'product','ingredient'),(12,'product','ingredientcategory'),(9,'product','product'),(11,'product','productingredient'),(6,'sessions','session'),(32,'superadmin_panel','vendormessagelog'),(26,'vendor','allergy'),(24,'vendor','preference'),(23,'vendor','profile'),(25,'vendor','userpreference'),(22,'vendor','vendor'),(27,'vendor','vendorweeklymenu'),(31,'vendorapi','vendorapikey');
/*!40000 ALTER TABLE `django_content_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_migrations`
--

DROP TABLE IF EXISTS `django_migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_migrations` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=63 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_migrations`
--

LOCK TABLES `django_migrations` WRITE;
/*!40000 ALTER TABLE `django_migrations` DISABLE KEYS */;
INSERT INTO `django_migrations` VALUES (1,'contenttypes','0001_initial','2026-01-20 13:58:17.304985'),(2,'auth','0001_initial','2026-01-20 13:58:17.975428'),(3,'admin','0001_initial','2026-01-20 13:58:18.131311'),(4,'admin','0002_logentry_remove_auto_add','2026-01-20 13:58:18.140319'),(5,'admin','0003_logentry_add_action_flag_choices','2026-01-20 13:58:18.149058'),(6,'analytics','0001_initial','2026-01-20 13:58:18.243423'),(7,'analytics','0002_useractionlog_user_name','2026-01-20 13:58:18.267751'),(8,'analytics','0003_useractionlog_extra_data','2026-01-20 13:58:18.291245'),(9,'analytics','0004_alter_useractionlog_options_and_more','2026-01-20 13:58:18.395709'),(10,'analytics','0005_alter_useractionlog_action','2026-01-20 13:58:18.461978'),(11,'assistant','0001_initial','2026-01-20 13:58:18.550117'),(12,'assistant','0002_dailysummaryquestion','2026-01-20 13:58:18.585578'),(13,'contenttypes','0002_remove_content_type_name','2026-01-20 13:58:18.681474'),(14,'auth','0002_alter_permission_name_max_length','2026-01-20 13:58:18.756911'),(15,'auth','0003_alter_user_email_max_length','2026-01-20 13:58:18.852751'),(16,'auth','0004_alter_user_username_opts','2026-01-20 13:58:18.863063'),(17,'auth','0005_alter_user_last_login_null','2026-01-20 13:58:18.944721'),(18,'auth','0006_require_contenttypes_0002','2026-01-20 13:58:18.947701'),(19,'auth','0007_alter_validators_add_error_messages','2026-01-20 13:58:18.957928'),(20,'auth','0008_alter_user_username_max_length','2026-01-20 13:58:19.028363'),(21,'auth','0009_alter_user_last_name_max_length','2026-01-20 13:58:19.098397'),(22,'auth','0010_alter_group_name_max_length','2026-01-20 13:58:19.169062'),(23,'auth','0011_update_proxy_permissions','2026-01-20 13:58:19.182309'),(24,'auth','0012_alter_user_first_name_max_length','2026-01-20 13:58:19.256440'),(25,'vendor','0001_initial','2026-01-20 13:58:19.342763'),(26,'product','0001_initial','2026-01-20 13:58:19.408486'),(27,'product','0002_product','2026-01-20 13:58:19.597387'),(28,'product','0003_alter_product_price','2026-01-20 13:58:19.729861'),(29,'botapi','0001_initial','2026-01-20 13:58:19.947186'),(30,'botapi','0002_logintoken','2026-01-20 13:58:20.074161'),(31,'botapi','0003_tempcart_phone','2026-01-20 13:58:20.106145'),(32,'core','0001_initial','2026-01-20 13:58:20.148407'),(33,'core','0002_country_mobile_prefix','2026-01-20 13:58:20.174242'),(34,'core','0003_country_currency_symbol','2026-01-20 13:58:20.206421'),(35,'location','0001_initial','2026-01-20 13:58:20.480329'),(36,'vendor','0002_profile','2026-01-20 13:58:20.605254'),(37,'vendor','0003_profile_country','2026-01-20 13:58:20.693022'),(38,'vendor','0004_vendor_country','2026-01-20 13:58:20.874809'),(39,'vendor','0005_alter_profile_options_profile_comuna_and_more','2026-01-20 13:58:21.223987'),(40,'vendor','0006_remove_profile_place','2026-01-20 13:58:21.254075'),(41,'vendor','0007_preference_profile_preferences','2026-01-20 13:58:21.503908'),(42,'product','0004_product_preferences','2026-01-20 13:58:21.716633'),(43,'product','0005_alter_product_slug','2026-01-20 13:58:21.803147'),(44,'offers','0001_initial','2026-01-20 13:58:21.949369'),(45,'order','0001_initial','2026-01-20 13:58:22.519689'),(46,'order','0002_auto_20251022_0900','2026-01-20 13:58:22.682536'),(47,'order','0003_order_paid_order_status_alter_order_paid_amount','2026-01-20 13:58:22.783440'),(48,'order','0004_orderitem_discount_percentage_and_more','2026-01-20 13:58:22.859067'),(49,'order','0005_alter_order_status','2026-01-20 13:58:22.871908'),(50,'product','0006_ingredient_productingredient','2026-01-20 13:58:23.128017'),(51,'product','0007_ingredientcategory_ingredient_category','2026-01-20 13:58:23.273233'),(52,'product','0008_product_ingredients','2026-01-20 13:58:23.296911'),(53,'sessions','0001_initial','2026-01-20 13:58:23.351977'),(54,'superadmin_panel','0001_initial','2026-01-20 13:58:23.480160'),(55,'vendor','0008_userpreferencehistory','2026-01-20 13:58:23.674570'),(56,'vendor','0009_userpreference_delete_userpreferencehistory','2026-01-20 13:58:23.889409'),(57,'vendor','0010_allergy_profile_allergies','2026-01-20 13:58:24.395675'),(58,'vendor','0011_vendorweeklymenu','2026-01-20 13:58:24.685664'),(59,'vendor','0012_profile_lat_profile_lng','2026-01-20 13:58:24.803385'),(60,'vendor','0013_alter_profile_address_alter_profile_zipcode','2026-01-20 13:58:24.853192'),(61,'vendorapi','0001_initial','2026-01-20 13:58:25.018758'),(62,'vendor','0014_profile_manzana','2026-01-25 17:58:48.607576');
/*!40000 ALTER TABLE `django_migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_session`
--

DROP TABLE IF EXISTS `django_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_session`
--

LOCK TABLES `django_session` WRITE;
/*!40000 ALTER TABLE `django_session` DISABLE KEYS */;
INSERT INTO `django_session` VALUES ('02ssur8l4weai050g6jmvxl32eh7dyx3','eyJjYXJ0Ijp7fX0:1vkkZI:5uLwvJZ0knziY00BLPOS2CdTE6UGbMh0kzhjQR7TAsM','2026-01-28 15:01:24.082070'),('0bfhppa7ngzd28h4mrq31gg07tygj736','eyJjYXJ0Ijp7fX0:1vkkZM:1-avvB2SCgz4V3dyD78Y96rVAXfIJxSDVA9Mu0Q2T5E','2026-01-28 15:01:28.389801'),('0joe1ke2mr2078nn8a4kvdlag1rl3brz','eyJjYXJ0Ijp7fX0:1vjoV5:fjdAzMP1MYWCAkoCD30sor2BcL2IPt3lWh8QMECb9yQ','2026-01-26 01:01:11.625788'),('0t2wq4qfhnohrt0oyy5beg0j0fdwgung','eyJjYXJ0Ijp7fX0:1vlDuZ:laiUcNW5nAuExIxLINW5wZdKoqKeD85tkCd105IFD-g','2026-01-29 22:21:19.303265'),('0y5kp4ahx1d66x7lj8794k7t9zlux9ra','eyJjYXJ0Ijp7fX0:1vijkw:FzTwmnmlaCpe7RteIx-23sHZmxciUFRY7TMrrjwbD2I','2026-01-23 01:45:06.549255'),('0z1pb0jemrmrwoxinkjf66bit6xa1wot','eyJjYXJ0Ijp7fX0:1vkTOI:j5VglC1cFtTgzYU74i04G24ldOX8XZfGwXHFFr-nTN0','2026-01-27 20:40:54.395706'),('12c9olbbzl6ln7pft42va7ykd711h6pc','eyJjYXJ0Ijp7fX0:1vl8w4:LDxseC6d7zLrRDn1w3PV6BkdhV0Q3RoVpin5WDQVuhI','2026-01-29 17:02:32.759056'),('18wu4dzu9oefd75va8ma795q8daq1d76','eyJjYXJ0Ijp7fX0:1vlSS9:4XSZF3UB4rX55hFpDXJirAcBpEkAdbObtM4ZgQcZVJ8','2026-01-30 13:52:57.838711'),('1kcbls9um88dbjch8sf7y7euijzws8f4','.eJxVjDsOgzAQBe-ydWTZYOw1ZXrOgNbedUwSgcSnQtw9QaKhfTPzdkg0r9DuxwN62tbSb4vM_cDQgoHbFil9ZDwBv2l8TSpN4zoPUZ2Kuuiiuonl-7zc20GhpfzrwMGid5XBbCznRIiRbc6NFiNRPLqaopWKrW6c5lAZ66MOjKmpXagRjh8tHjrZ:1vkPwJ:R5L5jN0SiB2AohzErspqsqigZ3YByJ1rW0yXrJpf3Uk','2026-01-27 16:59:47.876058'),('1pt2abmnkt4nt2nwct4bjr9gdbizhdtn','.eJxVjDsOgzAQBe-ydWTZYOw1ZXrOgNbedUwSgcSnQtw9QaKhfTPzdkg0r9DuxwN62tbSb4vM_cDQgoHbFil9ZDwBv2l8TSpN4zoPUZ2Kuuiiuonl-7zc20GhpfzrwMGid5XBbCznRIiRbc6NFiNRPLqaopWKrW6c5lAZ66MOjKmpXagRjh8tHjrZ:1vjMBm:1DLN3R7vH3iEwZelwi0IzQ2TA3e6KcyEzqTGGpJVwM4','2026-01-24 18:47:22.512235'),('1srzaki2prtflvx90x6ucznmg3ing5oc','eyJjYXJ0Ijp7fX0:1vkkWW:3bIXNjzvE-qDiis8MpJ_HEHKfpBIcHM1oESrOVLZNgg','2026-01-28 14:58:32.449515'),('1u9p10hkf3p0p67g4wyjddhytptgnsn3','eyJjYXJ0Ijp7fX0:1vk2s7:GzOrNU19_Id-QXWrDKy3GYD4i6tQRbjG2FYNiYqJEVg','2026-01-26 16:21:55.319747'),('1x7i49de1lv3fgb34nfat6nbt9f0gfu7','eyJjYXJ0Ijp7fX0:1vl5u8:gFeR9_Cp3uT1PacxJIK44azUM1HgDUG7571fbGLR6Ew','2026-01-29 13:48:20.762667'),('20ebo5zhlwldwe3yitbghen2w60pxcvn','eyJjYXJ0Ijp7fX0:1vkWBu:_SMqXFLNyHoFeb4PGC057uF5nAbTv_gqBuMwoo447RA','2026-01-27 23:40:18.327460'),('23rh2ej800s4fue6ucoiq07p8q74ewx0','eyJjYXJ0Ijp7fX0:1vkPu9:HK58gL09QPmYRbR3eNqSa3JAD3l_2V1y4IL6Zltiw-I','2026-01-27 16:57:33.740745'),('28wevpv808u0p3yya725ch55waztkvhi','eyJjYXJ0Ijp7fX0:1vkNIY:b3MyAmom2PcQOHYZruX-By6GvBKutArXUM39Y0PIQg8','2026-01-27 14:10:34.220842'),('2aptfil2i2yj52vwvad0mrosqeicack8','eyJjYXJ0Ijp7fX0:1vl5wF:eSyC6sQencPa4259IvC3LRzqP90BorPWfm7LhAuNC58','2026-01-29 13:50:31.523246'),('2bi3v04pdumqgzvylsnshab3go39eg3g','eyJjYXJ0Ijp7fX0:1vjLBj:l56PJHzVeVlyIeqjd3JocXSw7UpGqtb6_SksWmDE4f0','2026-01-24 17:43:15.580593'),('2ftgkr8ym3al8xweow8xnc7po02a9kg4','eyJjYXJ0Ijp7fX0:1vk2uF:fkXg7Mmn9eqU6dSTkOCN3rmfLK7uoaL1Td9IRRXUvzo','2026-01-26 16:24:07.299434'),('2xhgl38tosqqj2jl8q0o4eew1vatt9g0','eyJjYXJ0Ijp7fX0:1vl5wA:S_9TH7eR-wqALKE5e78qzHdSS6WcTtO6ha44L-j8RWM','2026-01-29 13:50:26.917216'),('37q14uhf2zwawcgi6s3jel1iswfanxwr','eyJjYXJ0Ijp7fX0:1vkTvT:-1wCulN8sgEg4rbiOQWsMxZ3i7idWlJFqOAYkGcJBF4','2026-01-27 21:15:11.004364'),('3mbw32pudjabzomlbb6vxuvwrtk5tjdn','eyJjYXJ0Ijp7fX0:1vl6jw:0CktrBJOS1AuiLk5tNEHHBje84KEKhoThhDGl5nSzMM','2026-01-29 14:41:52.203493'),('3oqsbt4fk9uuuu7y9mq5jja7u339lpkz','eyJjYXJ0Ijp7fX0:1vkNIm:czEf04hMXzTBjjWEkEZHqHWVgtsvD24NVkHfYIjfc0c','2026-01-27 14:10:48.975091'),('3s0gyacs0y3irf09seatyc8x0sqju32r','eyJjYXJ0Ijp7fSwic2VsZWN0ZWRfY291bnRyeSI6IjEifQ:1vivWT:6ILecSuxB62p3f55wyCGPEmhPGe5JL6nH0NTHXoE8yQ','2026-01-23 14:18:57.840114'),('3tf5aln468v58kadn2a0ohqchxyhh36m','eyJjYXJ0Ijp7fX0:1vlGsL:60BoWH7kQUsgvFdA2AHuYeQot6K7B0YopsgnIbrbfsc','2026-01-30 01:31:13.256372'),('3y7gwgbt0ntgxlepwl5ktmqz9gwvi566','eyJjYXJ0Ijp7fX0:1vkP05:Gg_NuQPWqaSNbuAYJbcabBmdTSvVyMVEscsWEjxvOmI','2026-01-27 15:59:37.274626'),('43er9b8g1i1irdr0rj6d9v25ashuqko7','eyJjYXJ0Ijp7fX0:1vikKl:0RCwGljnRUDfgxuAJEFwe7XtK4Jm2WGAU6scETdmdp4','2026-01-23 02:22:07.726309'),('4baqogbfc14ygfsnl1lgp1b96p29yoq7','eyJjYXJ0Ijp7fX0:1vkPST:OXm3gRXAFTVz-IMNwvvUdCzio-kYcA6Ik89m-8TRfVw','2026-01-27 16:28:57.176171'),('4inm4h0byaoc6p433ulzuog9lvpc4ubk','eyJjYXJ0Ijp7fX0:1vk4OX:Z1KUwvDrmM8B2ZrGMm8_dgfYoo1UB0-wofbGeFfFqng','2026-01-26 17:59:29.458624'),('4si5wj8ome0oduha370cui6kmccz9ikn','eyJjYXJ0Ijp7fX0:1vl6Hy:OIbpuwO26xRN-SFrKu71SAaAzbfr178YRTcJcLMR4tM','2026-01-29 14:12:58.612137'),('4tzwr28h491lp8k4s2hgfzuyfn66xa1j','eyJjYXJ0Ijp7fX0:1vikeG:HT8p6-sZiZiV-a2SyWSS8j131CiR8F7qC1mAdKiLdZg','2026-01-23 02:42:16.798425'),('4u0s7gs896vhuij5l8a68q4m9yb3pvhy','eyJjYXJ0Ijp7fX0:1vkTdd:WCVOpOjxvNXkyi2BtKNsg6SNto9JYEWY8kwZwmUVnrI','2026-01-27 20:56:45.931592'),('4xheym36e7w7ek8vd7j3cwc06qtdzcbm','eyJjYXJ0Ijp7fX0:1vk4He:EQmKaqLmvWuyAtpOFQA9xZLjNyySwsRrGVnXp4-ArqM','2026-01-26 17:52:22.139583'),('5cpe9ikj490zs5c842lbs9kcjdmbp81f','eyJjYXJ0Ijp7fX0:1vjLzE:lA4875lsEX66h5t9Ngi_6jU9SI1QUWMKBCID9PvyolA','2026-01-24 18:34:24.097619'),('6bscfmg7gspy0mgl6whbsaaibfq7u58t','.eJxVjDsOgzAQBe-ydWQZbC-YMj1nQN6PA0kEEp8KcfcEiYb2zczbgdO8QrMfD-jStvbdtujcDQINlBZuIyX-6HgSeafxNRmexnUeyJyKuehi2kn0-7zc20Gflv5f1xGrgA6dZoko7LUsbY5UEHplDSFa8Wg5V9YHVxM5X6AjJp-dYJHh-AFCbTsr:1vkQCU:wenrMUCOZHaA00gDXwF5EwdvA0R73UQed2H9At2FSLg','2026-01-27 17:16:30.385301'),('6pv8ptyjyvdcq3re8zko8vmq3lq6yje6','.eJxVjDsOgzAQRO-ydWT5i23K9DkD2vXaMUkEEp8KcfeARIOmm_dmNkg4LdBu-wM6XJfarXOeup6hBSvhVhKmbx5Owh8c3qNI47BMPYlTERedxWvk_Hte7u2g4lyPtXSFlG-iVtmrI40vjmKwbH3DhpRmqQ0HDt54Q9mhiVQoWdRFanQR9j8sCTrI:1vl9EN:2nmrFEVBezWcSL2BY-hsmRq-F2TSG5fTYQ3hTrvTq44','2026-01-29 17:21:27.342838'),('6tj6q7bnrzi4106po89xbp58e8idrid0','eyJjYXJ0Ijp7fX0:1vkYVv:E1kyEmrCGFl1dbXbGh4y-VieIt6yDxM8OOrrA4n0PMs','2026-01-28 02:09:07.101673'),('700q9atgsib8b134p5egx801tlwfen2q','eyJjYXJ0Ijp7fX0:1vl6Mv:SreLhLnyiAQe4EVhSaf1v2qfjBlyhcBPw9Z7vsGCah0','2026-01-29 14:18:05.132257'),('76kksvmsd0mc0wsie8tgeu7zo74jsraf','eyJjYXJ0Ijp7fX0:1vl9BY:cC4rHDdacyncj1qvUt4sYeLPcwuh7rPYSpROWV1yqrg','2026-01-29 17:18:32.959253'),('78jljcdbs3bvdyj36xk0hk8euozfiwy0','eyJjYXJ0Ijp7fX0:1vkibN:gNcdx5VeTD2DyD7XNqNw0LEB7iRZChvDcTHjZx0va0Y','2026-01-28 12:55:25.300823'),('7c6hgg1vykeq9hrj99bdfp4100qt2lr7','eyJjYXJ0Ijp7fX0:1vlEyp:R7TqsowsSMhdcWK9n3pMyrUhNzXSdxTrQrJMT1eQ8jY','2026-01-29 23:29:47.535430'),('7h02o7au6grv8cwm4fqeklqh26zq014r','.eJxVjDsOgzAQBe-ydWTZYOw1ZXrOgNbedUwSgcSnQtw9QaKhfTPzdkg0r9DuxwN62tbSb4vM_cDQgoHbFil9ZDwBv2l8TSpN4zoPUZ2Kuuiiuonl-7zc20GhpfzrwMGid5XBbCznRIiRbc6NFiNRPLqaopWKrW6c5lAZ66MOjKmpXagRjh8tHjrZ:1vkljJ:sZKWsFVYYrjI863vujCXEBSFbAgVs4FtCPl-V5fU2ms','2026-01-28 16:15:49.006331'),('7lepp46bbekc19xl6vr8dxfjcy4ew8b3','.eJxljMEOgyAQBf9lz4aAIoLH3v0GAuxSbY0kgofG-O_VxEvT65uZt0Nwa4F-PyrINFMohDakbSnrB3oQUIF1Wxntlmm1E_5v3oU3LRfAl1ueiYV0xpNnl8JumtmQkObH7f4cjC6PZ23QSN2pWugoJMbgtPYoY2w5CfLUadU4L6lGyVvF0dRCdp4b1KFtlGk0HF8jCEK0:1vkT5L:Fw9Io-8yyXXGBm3wWyqDBUntWeBWfdprhGZbnf_H-GU','2026-01-27 20:21:19.737693'),('7sv1m4pf285504jizsezx2rtjhjylgsn','eyJjYXJ0Ijp7fX0:1vl7jE:EvDzmCWeQKbT4lCg2SkGsMN401YBMHPbSzZysUoG1ak','2026-01-29 15:45:12.627096'),('7uvpuvtzonblgdwpfzci5k3tsx09yu7v','eyJjYXJ0Ijp7fX0:1vl5w7:YlmX-m4lXdWwd3IAblgqNotgZWJfPf3G2FOPbqnAZn8','2026-01-29 13:50:23.849957'),('7x3zhrbspwwev7x6zruo2afaxqvi6gdg','eyJjYXJ0Ijp7fX0:1vlGZA:y6H1wM5445uKIAUWXoq14vSISgq0DQLOupbICiBbXhQ','2026-01-30 01:11:24.270618'),('8e4eryyweigfxw2trry0xq0j7i0r9ng5','eyJjYXJ0Ijp7fX0:1vkC0b:tsQWgpT9sVMl5P5TPrBHQifECz4-p1pGArwlOWpFQag','2026-01-27 02:07:17.240410'),('8e8qp4o8dod6m9k5muhmpkzmjg03kiys','eyJjYXJ0Ijp7fX0:1vk4OB:P1oGjNsenH_EpniPJAfH_cOGGM2DUejyw_pnwHDXAnA','2026-01-26 17:59:07.379609'),('8qin04tnjhdypf9s4bvu38s379npvqe0','eyJjYXJ0Ijp7fX0:1vlEV5:D7u9hP_S7zSRDUPBQ6EfbFpZvDlIiFQihssYzI--F9A','2026-01-29 22:59:03.510071'),('8t6j3clkadk3b19p224jtrtxhmdfqi5j','eyJjYXJ0Ijp7fX0:1vl6Mz:GWere_2a3gTlU71gab31iQJOdSfETuy5DQVgmnrKKwY','2026-01-29 14:18:09.743555'),('91e0ycy305wczp3cypk6gllxq32poxln','eyJjYXJ0Ijp7fX0:1vl6wu:Q5gg8SzFAXQBw8jA3k2aP4IcM9v4DX5G86sihKSvxRg','2026-01-29 14:55:16.345254'),('92xymmq3shsvpyoej6ngardcpbodao1s','eyJjYXJ0Ijp7fX0:1vlF4r:p3hzigOgsSK0sIBlEPDXEnVdRO6aCGf9639Y1xEN9IA','2026-01-29 23:36:01.510509'),('94k95bgr37skn96wbjg0i6ga4zfsjrpv','eyJjYXJ0Ijp7fX0:1vikmW:wa60h4rAX_M3UDZcCYiRgVD8iT_fd0nv3-dD9MtuLSM','2026-01-23 02:50:48.690649'),('9fu68rvkun5w0mnq6xcv2rxy9blv8lxl','eyJjYXJ0Ijp7fX0:1vjKrY:N61W275KBHdKs2PrmJDE6iDjiIsBmphvmcGzeDa7jk0','2026-01-24 17:22:24.393254'),('9tquatqhjt8jug5o5uoly83fr4lo7nst','eyJjYXJ0Ijp7fX0:1vkPsO:cdgQp5tPLh9BXPWzCk6ru5resWyj1bRg53n6ryVA9V0','2026-01-27 16:55:44.283536'),('9vvke4rpw6kaxej4jpakxhoqdelkgu3e','eyJjYXJ0Ijp7fX0:1vkYCD:uoQ_xuIN42uu5qP6ncM1rinEr-1SYETNEB2psXV_bx0','2026-01-28 01:48:45.649269'),('9xjncwvaexdzkwysri9qet3ywpbi00uh','eyJjYXJ0Ijp7fX0:1vk5jL:lxHPAJ_apeF5U3ckGYhrPz9ERlbL7Smuhvz2aKL7yrk','2026-01-26 19:25:03.869596'),('a4m050p31pje9ra306zg66df46l4h3rm','eyJjYXJ0Ijp7fX0:1vkTEs:mvii1_dRYGV97kZ7xTi5u8D-HWYB8eyW3p7ActUAoFs','2026-01-27 20:31:10.412071'),('a6yf0e2d43ovbbyft0u5eunwcl531s7n','eyJjYXJ0Ijp7fX0:1vjLdB:0KqDrCAD5jSMu_I7k_h5Svn6571yYk3J2x6n1opiV60','2026-01-24 18:11:37.699624'),('aa6m9tf8121qsh57co6jv5zhyrcdj0zy','eyJjYXJ0Ijp7fX0:1vl6JA:OFhu9NwBvoKtQCFrmCkig4erIoJ_fqxhlvJZtaBQg7U','2026-01-29 14:14:12.862927'),('agoo5uaiewo80jv0je5909bkxvv21v0x','eyJjYXJ0Ijp7fX0:1vlFfx:_EcuZAUMhWHGwF1UXH-s3dCp0Ni18WBKT7yIP_Z20oY','2026-01-30 00:14:21.755185'),('am5d87x00wbsfm1kpf0igqh3qor68nt1','eyJjYXJ0Ijp7fX0:1vkT17:Dx2-yjniDYnQ_HcjlzrE6fUvL_wTpzTGHbWoy8BS54o','2026-01-27 20:16:57.842132'),('aw0bpfe412aaml60a2zlgji0zasf6qtu','eyJjYXJ0Ijp7fX0:1vkT1S:8z436zwZYjvilRS287wQasTjo_z8fwslif3EMz31X7Y','2026-01-27 20:17:18.722619'),('b0a5836w08yfir9kvu7zq1ryw6i4ig4b','eyJjYXJ0Ijp7fX0:1vlFjH:acPQdNEqG6rvqYPVY4ADQ9-AoeCvkWN0yWPjF25t65o','2026-01-30 00:17:47.458430'),('b0ddtd6qkzq3u67ljqa3rgudgtyamth7','eyJjYXJ0Ijp7fX0:1vkABU:N_u7ZcnuIl_XAG5ezQyQ2zHRJnfxBTS70CxFYbfGbKw','2026-01-27 00:10:24.517791'),('b3f1bb0ajrd8yv3lxj36s964menqq1z9','.eJxVjDsOgzAQBe-ydWTZYOw1ZXrOgNbedUwSgcSnQtw9QaKhfTPzdkg0r9DuxwN62tbSb4vM_cDQgoHbFil9ZDwBv2l8TSpN4zoPUZ2Kuuiiuonl-7zc20GhpfzrwMGid5XBbCznRIiRbc6NFiNRPLqaopWKrW6c5lAZ66MOjKmpXagRjh8tHjrZ:1vkhLZ:gqSQFtXp3X0fiTYDx6k8ng4AinHVVRu_5De01lKa8gw','2026-01-28 11:35:01.483423'),('bif1ju1te684klpk51nned1sk071j8q7','eyJjYXJ0Ijp7fX0:1vlSd4:iSJ1Etj0zbyXSQAJKIb0k9UP8CXFvaPimJUZtFUskzc','2026-01-30 14:04:14.805602'),('bopebnv973gzswpf3k85mqu9e1fy59j0','eyJjYXJ0Ijp7fX0:1vlDVQ:fL8H8_9pyO3KmQGFwM6U0ovIDFThZCNHxhybIKAHk9Q','2026-01-29 21:55:20.867494'),('brbisqks9kzzw34lcihbux0upsti06lq','.eJxVjDsOgzAQBe-ydWTZYOw1ZXrOgNbedUwSgcSnQtw9QaKhfTPzdkg0r9DuxwN62tbSb4vM_cDQgoHbFil9ZDwBv2l8TSpN4zoPUZ2Kuuiiuonl-7zc20GhpfzrwMGid5XBbCznRIiRbc6NFiNRPLqaopWKrW6c5lAZ66MOjKmpXagRjh8tHjrZ:1vkkR2:Ds5zdgYXI_TQi9zyCMRVEYVORid49n1ko5XJa5UXYno','2026-01-28 14:52:52.057301'),('buzf15khfmjp1g6rxh1itcncm3k2vcjv','eyJjYXJ0Ijp7fX0:1vjLfr:kQbMD0kK_Znd1yZnm3FP1-BSlYzUtpV9nxYa0ZeCkpg','2026-01-24 18:14:23.232341'),('bwahgdqtaxwfg9d8oipckbv4rbvbe0hz','.eJxVjDEOgzAMRe_iuYqU4DiYsXvPgJzEFNoKJAgT4u4UiYX1v_f-BknmAs22P6CVtfTtuujcDhkawApuY5T01fEk-SPjezJpGss8RHMq5qKLeU1Zf8_LvR30svT_uqqUMdc2IAXO0RErccjWByGr1FFQSsExehZl671PWGPHGLVjRw72Ay_iOnU:1vlE0B:xJgz4UxT49oMW9uV0qNW3-JyNTAF0fvmcUA58kqgE2E','2026-01-29 22:27:07.591633'),('cbx41byipmrkx6vwk9cer3z2kcnmfpxq','.eJxVjDsOgzAQBe-ydWTZYOw1ZXrOgNbedUwSgcSnQtw9QaKhfTPzdkg0r9DuxwN62tbSb4vM_cDQgoHbFil9ZDwBv2l8TSpN4zoPUZ2Kuuiiuonl-7zc20GhpfzrwMGid5XBbCznRIiRbc6NFiNRPLqaopWKrW6c5lAZ66MOjKmpXagRjh8tHjrZ:1vivNT:MOgTh_5B5c1iEFwMfDTHSFdWlYZLkBg5hO0adonN5Mc','2026-01-23 14:09:39.037240'),('ce9u2428yet2os8rwslz0nzgustu308r','eyJjYXJ0Ijp7fX0:1vklQM:cMW2z0NyW1o9EGcvLkqh40Xd03gOiFezjrrmnViqM24','2026-01-28 15:56:14.259484'),('d3sox6lj767idgtovi2kcsq42gbzyxsc','eyJjYXJ0Ijp7fX0:1vl9GF:tAFgqo7NuikTePhVtS5459oXcEMO8E9dKGH-bVU-p18','2026-01-29 17:23:23.495452'),('dkxdyiedgebmhhuhs2cgjubr39jydbro','.eJxVjDsOgzAQBe-ydWTZYOw1ZXrOgNbedUwSgcSnQtw9QaKhfTPzdkg0r9DuxwN62tbSb4vM_cDQgoHbFil9ZDwBv2l8TSpN4zoPUZ2Kuuiiuonl-7zc20GhpfzrwMGid5XBbCznRIiRbc6NFiNRPLqaopWKrW6c5lAZ66MOjKmpXagRjh8tHjrZ:1vivEX:KIb1APxEu-1l5n37j190mhWzwCCVzHGxHfqGBfMGVnY','2026-01-23 14:00:25.935434'),('dlpm8rjpbtii5s9w2bkm2qfimhw7am4b','eyJjYXJ0Ijp7fX0:1vkkOf:E2avCrWLBph0NaRdg8XW1m5ROtsst1nJ65nC-rqUkQU','2026-01-28 14:50:25.506732'),('e2aq2qcsmbq1kg28v1uw0sayjoo1b992','eyJjYXJ0Ijp7fX0:1vlDoK:RIbJdbfz22XhVNc7R8oe899ELaOGJxrEx9ggf0gKGKQ','2026-01-29 22:14:52.740721'),('e3ikz4c4w77zpd3wvml6n7r0hwyokz48','eyJjYXJ0Ijp7fX0:1vkj84:IQTj7GdnqVqapg-6H5XwsVHwImJEWjNHTdW415bCYec','2026-01-28 13:29:12.044472'),('ee6bmb3w0phz8ltajbbait82qruukq2o','eyJjYXJ0Ijp7fX0:1vl6uL:wZ5B0zUazEXj5d5GslzxZI8qGdIyUEs_vT0BwFp8CCc','2026-01-29 14:52:37.318838'),('ev3hn40iluqfc8lnb6hp2c2zzzynn7za','eyJjYXJ0Ijp7fX0:1vlGe1:_3n7KfLJQC3Ed3Vi0cgsZkAfqPmJOjh5QzfB_7EDdpc','2026-01-30 01:16:25.543613'),('ewc5t7ijwz8btv9pm20ndefaob4m176z','eyJjYXJ0Ijp7fX0:1vl6MZ:OL6GhdfiUCVK56s0JKv_vRIT2MCOXma1LBhc7_-Yhig','2026-01-29 14:17:43.825187'),('f5chw3ceyfh21x484oteil640y9sg22b','eyJjYXJ0Ijp7fX0:1vkTmB:f7lU-CJOwXXvy9pCXDGJWUBkhi3h0P24ZdiEtU8cUG4','2026-01-27 21:05:35.102262'),('fanq3tbvp4uusvxp4u78ficw5o6s7utl','eyJjYXJ0Ijp7fX0:1vikDS:SgIOVp8L7plZ5DiItiQHC7QxWmhhES7hqDdv3mxX8TU','2026-01-23 02:14:34.978237'),('fgxw2o5yzbqt4k7hnvfxaciwu6niyzdv','.eJxVjkEOgyAURO_CuiGgiOCy-56BfPifamskAVw0xrtXEzdu5828zMYC5MqGbX8wB2sd3VoouwnZwCS7ZR7Cl5YT4AeWd-IhLTVPnp8VftHCXwlpfl7dm2CEMh5ri1aZXjfSRKkwBjDGo4qxEyTJU290C15Rg0p0WqBtpOq9sGhC12rbmkNaaKZQCV1I6_Hhxwa5_wFSSkJw:1vlSfU:ozAV0B6XpqTAk_xrjZn6WyiqIL21qCTvAHSE5A4FaAM','2026-01-30 14:06:44.453478'),('fuq1cwlsbaz7epxv7p5dw4xvz0t9twp7','.eJxVjMsOgyAUBf_lrhuiUIJ12X2_gdwHFNsGEtCV8d-riRu3M3POCox1hnHdbuBxmZNfWqh-Ehih7-ACCfkb8mHkg_ldFJc814nUkajTNvUqEn7Ps70cJGxpX1sSzdoGCUKDOGFD5AZ2xMg7txK7GI30IXYDseb4iIaJHWrX3x1Z2P6rOD2F:1vkM7F:BYOMWJKLLyTnOh9xZNFeBmusCPzXUIa8yVj2oozVw9M','2026-01-27 12:54:49.240902'),('g01c2gxh3ulb9xyacujibmyml85hq0gg','eyJjYXJ0Ijp7fX0:1vl7jF:6epIKV3MO0208CVImZm2jCjEWSGbY9y0AnGzopbzV7g','2026-01-29 15:45:13.885730'),('gbyvtj2qdd1m9z7uxmwztpazbhddlgx1','eyJjYXJ0Ijp7fX0:1vkhJA:C3YtOthLKDo9EN75c8hjPlxpPpT-q7GOaeC_HihsQd4','2026-01-28 11:32:32.352661'),('gg23aq0lbqji2mujbg2w5vq9plu2zm20','eyJjYXJ0Ijp7fX0:1vjM87:kOYrDgbFwCHJbh3SSBxMO6MXtPZcRxxabFkRCE689s4','2026-01-24 18:43:35.773851'),('goh2rscyu8c9d43hjfsvwobw2qukmhq8','.eJxVjDsOgzAQBe-ydWTZYOw1ZXrOgNbedUwSgcSnQtw9QaKhfTPzdkg0r9DuxwN62tbSb4vM_cDQgoHbFil9ZDwBv2l8TSpN4zoPUZ2Kuuiiuonl-7zc20GhpfzrwMGid5XBbCznRIiRbc6NFiNRPLqaopWKrW6c5lAZ66MOjKmpXagRjh8tHjrZ:1vk1lb:0q_ugLPNrTjsaUN0TmvLCRsVNzmes7xjdzVwjeLDaP4','2026-01-26 15:11:07.917524'),('gqn8uo3752xoiub97rk17efx94ea4bue','eyJjYXJ0Ijp7fX0:1vikYT:vDpBiCGSkfM0uUBHUh2rMI3Vg1nL0_Rntz69Ogl_TY0','2026-01-23 02:36:17.125379'),('gwxbynxb8eopj5ek71v4geqsmij16ipr','eyJjYXJ0Ijp7fX0:1vk2Ca:-9UnCybGP2U07EELugIfLiRwtqljnN4IFwC9SqeG1Rs','2026-01-26 15:39:00.328570'),('h3f2tq32eq2754x8tn2e81xl277xrujv','eyJjYXJ0Ijp7fX0:1vl9BU:bf6MpOoj5iqY1F3m9FbfoXZgDOnFcz-huGvzU3oHBS4','2026-01-29 17:18:28.602791'),('h475ivh77c0suj15wag8vzsk8zz6schf','eyJjYXJ0Ijp7fX0:1vklcX:5Zsn9v7ZItab_9ATWsg8puY-T5NL4tL6q73BmCfe8mE','2026-01-28 16:08:49.742095'),('hjb1fh8bcqz9xrswv3zq7l458adeay7p','eyJjYXJ0Ijp7fX0:1vlGiL:02IBz8FqWCM5wGoLNCh5nno_eJy0dSwsP-hCbdWbD5U','2026-01-30 01:20:53.613494'),('hpd3ext6ms9hysvht7x7gpk50u2fgsed','eyJjYXJ0Ijp7fX0:1vkkYE:NkRi28IgUbqVol85nXsRL6rLB0KSsISJSE9PBfkEVgU','2026-01-28 15:00:18.603145'),('huo6lecjm8z3ahgv4w0flj1xry26hxw0','.eJxVjDsOgzAQBe-ydWTF9oJtyvScAa2965gkMhKfCnH3CImG9s3M2yHRvEK3Hw8YaFvLsC0yDyNDB2jgNkZKX6kn4Q_V96TSVNd5jOpU1EUX1U8sv9fl3g4KLeWsQ8LgtSA7Kw2STbllCRrJoG-ehpk0Zmud6IzZW92KsdFzNJGd0Q0cf1buO1M:1vlDvz:0_FiScN_fz0ReZvBsA8OshWIm0Edtr6nYFvTJtK32Dk','2026-01-29 22:22:47.144128'),('hvm65ediiebfju7r9uhqs9ioqdhc7cd6','eyJjYXJ0Ijp7fX0:1vl619:SvAaTmC5ATAqOzEBqbmcM684L0CGv6A_mhPzdp3LyRs','2026-01-29 13:55:35.463562'),('i31etvgvyf6zkkqagkqwinjyduxs9c4p','eyJjYXJ0Ijp7fX0:1vl6k0:8pHCILZEwVulqeFgYbtNV7GmmH5rxdR5YmSq_52DhSg','2026-01-29 14:41:56.480166'),('iblwtirws74dlvoyfkiyb7rrieeyvcsd','eyJjYXJ0Ijp7fX0:1vlGND:vUVW2avtu31pgff2CNvy9SqEhtOXHnAgsiSH216bKOE','2026-01-30 00:59:03.603838'),('ifg15d0decus790k0i3kfmbyxraopt7p','eyJjYXJ0Ijp7fX0:1viCQM:xbqbwFxD1IJ-QQkgvhrTCiLI-yJpBHjwiRw8vX6PI5g','2026-01-21 14:09:38.457558'),('ikdnn4fxj58a36uv4ticbttlprnjesgg','.eJxVjDsOgzAQBe-ydWTZYOw1ZXrOgNbedUwSgcSnQtw9QaKhfTPzdkg0r9DuxwN62tbSb4vM_cDQgoHbFil9ZDwBv2l8TSpN4zoPUZ2Kuuiiuonl-7zc20GhpfzrwMGid5XBbCznRIiRbc6NFiNRPLqaopWKrW6c5lAZ66MOjKmpXagRjh8tHjrZ:1vlGg9:Ze9RaIlIb6Oa0-iDCFBJ3uYEsgkj-Yoei65lUoPuQbI','2026-01-30 01:18:37.596202'),('j049drmol32mcldduts8ldsohoiq1408','eyJjYXJ0Ijp7fX0:1vkLkQ:oXaSt0ssM9WnVtT7vzDv7h8Te2Uhr_cre4iX6CffBok','2026-01-27 12:31:14.259928'),('jenk487floqp21mz8nn5kux9dx7nrcur','eyJjYXJ0Ijp7fX0:1vl6Nw:FXLHYrwOMGfRaWFcZY9HPcJ3Dwl8WFwMYbXvEIZRbX0','2026-01-29 14:19:08.641642'),('jthws8njogrb6jsgkw2rhnzb6c7my4h0','eyJjYXJ0Ijp7fX0:1vlF5B:zH1XmJZGkTQ6m-TbJk-iTeyTIKcrFHEStk29FsypWhc','2026-01-29 23:36:21.503199'),('jttd5xdovy2k42jhikg4i7ja48vzixgj','eyJjYXJ0Ijp7fX0:1vlSdO:UW2O1zpMzgQ1FQGxFaQq3AFHwm0sfXmMBxCvCok_98I','2026-01-30 14:04:34.884340'),('jwh4kqzi856mar6qmjshln1mlfxbruyu','eyJjYXJ0Ijp7fX0:1vklj6:APZYPEszHfl-m9psDLE4jkBlKr87BA0iocBugD314bI','2026-01-28 16:15:36.061437'),('jwp0a17tdo2dg30llutfxmwwjll73bwh','eyJjYXJ0Ijp7fX0:1vjLxC:H7frAX1H-tKEtYa1-Tlel0hKL7Jt0eo8tOz6EmCj17c','2026-01-24 18:32:18.995118'),('klotok7749b2xsrs98gacsl01wz5jgt7','eyJjYXJ0Ijp7fX0:1vklbO:5WVYsy-ivpX_qydo_rb4w4V0-sLxh137osrvhlLa0jk','2026-01-28 16:07:38.523325'),('knf166dx695rbu2kwlhrn1jxjllvjjlf','eyJjYXJ0Ijp7fX0:1vk4Jc:k6LVJqJu-u3MLHcTWp7g-3pdbVMjPi2oekYHAXJZD18','2026-01-26 17:54:24.699371'),('kvpmjq0ylr5oydpp45v7t8kuzhj1xpc1','eyJjYXJ0Ijp7fX0:1vjLq7:Z30EyLMx51spz7A1psDwwyuExNqQ2uY9o-TzbStG23c','2026-01-24 18:24:59.236659'),('kwtpa0poohhc32j1yqfr8va7ofdiecqd','eyJjYXJ0Ijp7fX0:1vl6wv:P-YKgBR4jsX87KHFb0M8Qu3piIOfXQKjTDFCyDEHXcI','2026-01-29 14:55:17.670046'),('l10fziljzc206ghesnl8e6f27kr02ilj','eyJjYXJ0Ijp7fX0:1vkMTB:WMNvzK9FJf2uOs76pVh6uK6ZtBzvmcvybzX4FZRJhfY','2026-01-27 13:17:29.518098'),('lhr8ufx450vo2c1311i7egpzpx6zuq97','eyJjYXJ0Ijp7fX0:1vk4HD:HFj8O40jVBPHjfO8ITIhCZU1PuMfsBPmYBxn15YT078','2026-01-26 17:51:55.526664'),('lmfiq4rknvpzj30sgdl7hju36p83ecd5','.eJxVjkEOgyAURO_CuiGgiOCy-56BfPifamskAVw0xrtXEzdu5828zMYC5MqGbX8wB2sd3VoouwnZwCS7ZR7Cl5YT4AeWd-IhLTVPnp8VftHCXwlpfl7dm2CEMh5ri1aZXjfSRKkwBjDGo4qxEyTJU290C15Rg0p0WqBtpOq9sGhC12rbmkNaaKZQCV1I6_Hhxwa5_wFSSkJw:1vlQZw:_S93wJXUby4LNAx-DS5ewg0GIdnBvY7NhOstjDCiqCM','2026-01-30 11:52:52.797169'),('m1dn9m2btmmjv5pst8whe6ft73j8xa0w','eyJjYXJ0Ijp7fX0:1vkWBc:iaDcBafxqBIWr_dgyC0tLGK3OgydSVlDyaLwQveA0jc','2026-01-27 23:40:00.875735'),('m8t63a84rz5nvu0mw3up81olcmqdc6lo','eyJjYXJ0Ijp7fX0:1vlFpG:c2kn4ABbLTIE1ZP2sD8WZr0G3luIU6kFs0A-9idwUHY','2026-01-30 00:23:58.339255'),('mlkwole8jbrs42eu9swosonyrge3urra','eyJjYXJ0Ijp7fX0:1vik6d:0aqa1fv04DM9Hxaheu6flLt4PsLlTPFabkPVTEKBqdA','2026-01-23 02:07:31.501597'),('n9z7upexmq0w0zbdko1abwrp27hb9ru0','eyJjYXJ0Ijp7fX0:1vl8oU:wGxwIv5FUMpktAgWJQptSzLTLrskqj9jxb7RFHZqa64','2026-01-29 16:54:42.844858'),('neh9rlnx9qvb85s2pj1evnjugdk1bdfk','.eJxVjDsOgzAQBe-ydWQZ_ImXMn3OgHbX60ASgcSnQtw9QaKhfTPzNhCaFmi2_QYtrUvXrrNObZ-hAYdwGZnko8NB8puG12hkHJapZ3Mo5qSzeY5Zv4_TvRx0NHf_umisa1v7nMsdQ3JBxaFETpyUMXuNNrrK25gLVpYQWYJl0qIpoFCB_QdcJzv-:1vl9CN:U7k2bSI8_PFHsrWY1VRICX5iEPM7sTTAVPKtDefWXmE','2026-01-29 17:19:23.739455'),('nj4vee95xqqkan69nbbari6jqeqgka3a','eyJjYXJ0Ijp7fX0:1vjLI8:fw8Wt74cOM1JE0qpgNUJxITOj4DbjpEqM6Q3TwED85I','2026-01-24 17:49:52.790796'),('nz7l93e4qvfhsn9vhzs1uof4pjdguxx0','eyJjYXJ0Ijp7fX0:1vjLr9:_BSh7X2VXUt2E_doiqxh_VBuCmTGiDG6lq0BrKH9HZA','2026-01-24 18:26:03.667410'),('ocw9epjz43jx4ja106nzb2cw3lkzg7jy','eyJjYXJ0Ijp7fX0:1vjLzc:c-c4Bsn7L8yNqlft57kz8xmqvQS3uz1LptfGwnzZsKc','2026-01-24 18:34:48.076822'),('odq3tsn3fth5ux6fg8r4czwsd735tvjy','eyJjYXJ0Ijp7fX0:1vkPTa:tmdevsAesSgiSMpe5P0xpIVfSMDcXtexRt0OG9XpiSs','2026-01-27 16:30:06.360430'),('ojwyqq8wavf4lwncvc6nm8ap6jynzxzx','eyJjYXJ0Ijp7fX0:1vk77q:9RUz1m4EIKJB2T77VgWpQVVb-320N-mFOgfVz0FaAOg','2026-01-26 20:54:26.089999'),('omhc2h74xezuynkl94fnkpmgp39vpfcw','eyJjYXJ0Ijp7fX0:1vl8ps:0D0zrn4duj3uXYe0x48Qv_aWaKsD9RWLBUiE37bpz7M','2026-01-29 16:56:08.045500'),('ov0n92kg97ea8lmbhx8jke9fqzzjrfia','eyJjYXJ0Ijp7fX0:1vkkNZ:2JiG7jW7EqWfvLZknHu6fZwqSx4DNkFSVkIwSZ_Ltwk','2026-01-28 14:49:17.967413'),('pkebc210hzfjjsp2iifpyqajmiggamsb','eyJjYXJ0Ijp7fX0:1vkXGC:wwegprTEkFaJZSJ6VtvgkV7JSNoloGesj3VBYBek0x4','2026-01-28 00:48:48.698596'),('q2vjseqifr2dipetmjhop4musz1wchgl','eyJjYXJ0Ijp7fX0:1vjPYH:iXww8Gx8yt5xUnD82zNpUUcNF2Uld876maNvr6160jY','2026-01-24 22:22:49.253438'),('q8126mi3wkmz8stkp34159c78614yqz6','eyJjYXJ0Ijp7fX0:1vkYVl:dfkL3st2GvhUNa6IhfZTIpbDepyxLHKsfGdFVxV14Cs','2026-01-28 02:08:57.123434'),('q8a56qxmbsdg10pvo9qn1tb8v52cusgk','.eJxVjMsOwiAQRf-FtSFAeQwu3fsNBJhBqgaS0q6M_65NutDtPefcFwtxW2vYBi1hRnZmkp1-txTzg9oO8B7brfPc27rMie8KP-jg1470vBzu30GNo35rj16Ds0pCkRpLjgAJdSlGkKREDuwUkyaFWhgr0CupXRIeIZvJ-gnY-wPlyzeN:1vkT5M:xK1Hm6hhpcDzkZo05B-fBavMEAJKdtgfJI6Q_iC61Sg','2026-01-27 20:21:20.499268'),('qqnm2howhjy9e9kj382hs7vkbg0179z8','eyJjYXJ0Ijp7fX0:1vlGVF:jawAmpA4EPp9d9IKHnFr9RQu3ObKTpM9HcPrreMJBuo','2026-01-30 01:07:21.627621'),('r74k96cz2p3y2y5umzddmzkiqw8gaxlo','eyJjYXJ0Ijp7fX0:1vl8vr:ldXkYKuO_e5CYj2eSZ18lv86-D-at4TaaBM5AUPKpH8','2026-01-29 17:02:19.547040'),('rblgze8u8xavekazic7pzuqw6enp2xkr','eyJjYXJ0Ijp7fX0:1vkWFE:jHvx20ZoEgkPKPYShQ6HeguX3jRL6DrSwNbuvqEHm74','2026-01-27 23:43:44.861120'),('sfkru9cn4xks8egp1ri6blqxfuic5bqm','eyJjYXJ0Ijp7fX0:1vl5x3:D4TnJ9xGEWS7uU_UrD_-VmPL9GaPi8gzmo03oFG34E8','2026-01-29 13:51:21.938945'),('sot3qnhay5uslnj80yz1fgfgy32hicl2','eyJjYXJ0Ijp7fX0:1vkkXn:n1JPtUlJgsIvZ2wU1cc5UbAVprbUYntMUxm7rmqD3R4','2026-01-28 14:59:51.602179'),('sq56hch5eb6ta7os2i2awlj1s2rvuk0i','eyJjYXJ0Ijp7fX0:1vlGUg:_pwmrb0Cim3tsvG7Qz1ywKmCKnuXdwq0bj82Tmw6KWA','2026-01-30 01:06:46.462338'),('syfocqdq25qdwv92j3srwdq5yj056lj4','eyJjYXJ0Ijp7fX0:1vkPcb:JWWSTyd8iDUFTJLhJe77bpa717cKABwhzg4LwBiCGvU','2026-01-27 16:39:25.538710'),('syrmjjfxapxmt54uiwyqd6a1vjbhp07u','eyJjYXJ0Ijp7fX0:1vjLem:shysiO0fpwDwTTMC4RZv_WdLtpAO_BUZLNI-K1dJyI0','2026-01-24 18:13:16.434896'),('syyiil69t5rqu4cuxnizjo16jixpf8xu','eyJjYXJ0Ijp7fX0:1vk2co:QcgItMor8KK3j0UMwBdJn0q_DkI5fDv8tiNiOfRKSBI','2026-01-26 16:06:06.392018'),('t1dfqhrleu30uia3tgzbwa08prpvo7a9','eyJjYXJ0Ijp7fX0:1vidG3:SM__L8pFbdO-pE7p6zJxFDiavrq5Iv0WLu-MdcFz_pA','2026-01-22 18:48:47.419983'),('t1kdp7mak95uyc2ss2ujs7ps8wu64dnc','.eJxljMEOgyAQBf9lz4aAIoLH3v0GAuxSbY0kgofG-O_VxEvT65uZt0Nwa4F-PyrINFMohDakbSnrB3oQUIF1Wxntlmm1E_5v3oU3LRfAl1ueiYV0xpNnl8JumtmQkObH7f4cjC6PZ23QSN2pWugoJMbgtPYoY2w5CfLUadU4L6lGyVvF0dRCdp4b1KFtlGk0HF8jCEK0:1viydU:w0DWLMKpgoNhA-5IiWMpxAwLWd1etkVLZ673cSDRjow','2026-01-23 17:38:24.179736'),('t287ixkohmww2hekjh301qven4ejaejk','eyJjYXJ0Ijp7fX0:1vkTmo:9j7dVZB38-91op2cBE5lL6KZid7mdb-OsWFP4_YANBk','2026-01-27 21:06:14.586146'),('t6064qjzzsstahtbcp9na4r9skn7kbjm','eyJjYXJ0Ijp7fX0:1vlEyT:vAabqd-x5iPG61ORlv1alx_ObDoWb7f3UJMRp7wVEGw','2026-01-29 23:29:25.699428'),('tdemvqor27yr2oc68z96tkk3z3errh7j','eyJjYXJ0Ijp7fX0:1vk5iz:xLa2yT498_DYNRzKV1kkwWth5qYXdrCaszDSCWS1tcQ','2026-01-26 19:24:41.253272'),('thxln2sp1u1yc5vpznvygmkoolcijxkp','eyJjYXJ0Ijp7fX0:1vkTWk:QD_9A6Qm6cR5KVpBT8K8KF7Jl7kbFcNIK_8yx-xW4qE','2026-01-27 20:49:38.013245'),('tobvyedzciosfslr4krsnswtljs6yig8','.eJxVjjEPgjAQRv-K6WxICwVaRndXJxNy7V2lCq0p1MX438XIoOv73r3ck_WQl6HPM6XeI-uYYPtfZsDeKHwGvEK4xMLGsCRvio9SbOtcHCPSeNjcv8AA87Bea9RStU0plBMSnQWlDErnak6CDLWqqcBIKlHyuuGoSyFbwzUqW1eNrtQatZAW1j1fe7bQdO9tnHKANX3y58y5E7Bbf9gdIbHNSHTxMbAu5HHc0D3Fhw_Ww5e-3hjRVR8:1vk1lp:O4fwvA3ZKNLp4KCmU-dmp8adTWjHBOdyrDTTawuqNyw','2026-01-26 15:11:21.796068'),('tu9biqniniq7xceww6tjaz5k6goxcj9s','eyJjYXJ0Ijp7fX0:1vlEVx:WpsVu2w0g_w7pqz9sOdfeE7AA-O0QDEKbFwmuQqz5yg','2026-01-29 22:59:57.970408'),('u0akkhxmkki2a6m146dyjzkgmvcf9jqz','eyJjYXJ0Ijp7fX0:1vkT23:jT21hIZ-nnZgY78ztI_90y2MH9BXWbcBvNZhs91bxfg','2026-01-27 20:17:55.809744'),('uad7wn4dhis9zfyg20y0cn6jwdxsp9vc','eyJjYXJ0Ijp7fX0:1vlGM3:dK0K_zbqR71G7t11jpJsGj9qNV7Juk7mz-xoaGMsewI','2026-01-30 00:57:51.096387'),('ujiwrjr3g90u3kro5hk8tu44dwwhzzo4','eyJjYXJ0Ijp7fX0:1vijEh:jQehugZTgVHsx0XtzJVY2vmj-GHgCZBPU4pkPLGGtjk','2026-01-23 01:11:47.800268'),('umkl0ss5rcvz01k73ztux5tgxjrgtf5p','eyJjYXJ0Ijp7fX0:1vlGgY:8D89DFy_BLCJj1-b-NZWdzh08aD9jFOBjYVgHRaWXXs','2026-01-30 01:19:02.599597'),('uo6uzqho98b7uo6ly8df0d39m1wknwik','eyJjYXJ0Ijp7fX0:1vkPto:okMWYOedfetGTOTH1kbzdqxlHoxjb8XuSBbPi7qIxFo','2026-01-27 16:57:12.386623'),('utxn81f5pm1ahwa07olgwq3i3qy1rvbx','eyJjYXJ0Ijp7fX0:1vl8gZ:Wa4_2E8XwTn8UZZmQnyiOeGuVjh3jNCMfLZj58E9jDw','2026-01-29 16:46:31.971427'),('v4ejfiai74z6nqppzl0hty125zw3ehsh','eyJjYXJ0Ijp7fX0:1vl8ou:OZvic6g4o5ClBr3bkj_TX2z_qK5sdI1HraEdGefjXj0','2026-01-29 16:55:08.519360'),('vfjgreuy79brqe7010xt4l3s4c6z8km2','eyJjYXJ0Ijp7fX0:1vijuR:WPE3djKJ0CJbDT8gN5_7YFIzYORS2swh0VrEib8--YA','2026-01-23 01:54:55.069204'),('vma3r6vb660ffwzr5kz427t9ka126bix','eyJjYXJ0Ijp7fX0:1vl5w4:Je44u7xcD0MZTqNUXZMA78BWFbo2rfgHQDdvhCLfFwY','2026-01-29 13:50:20.271503'),('vwxho0ljd8i17m5p5o8oczla7k6vu62i','eyJjYXJ0Ijp7fX0:1vkOzL:Q5eU8GzsTY0ZlkoYArwO13LJYIEgSmjNbqkbYC12HkY','2026-01-27 15:58:51.569302'),('wjuy7xj1jw1ztbawk9pm1wesqsed4ms0','eyJjYXJ0Ijp7fX0:1vk2cT:g_JGniO-rZDCnAok1dinoh3_p0dUZ6mTeRydfkaYtKo','2026-01-26 16:05:45.704166'),('wkhy3407h9zdfkkw769tmzw983q42gsv','eyJjYXJ0Ijp7fX0:1vkXzx:nXpDOAVut7dQ7U1u3Tgkv11CGv6Dj59bJpuJFFnm898','2026-01-28 01:36:05.638674'),('wr1k5n140tat70r1p91lrasyh4nu9reo','eyJjYXJ0Ijp7fX0:1vkWPA:mo4yBHYj92Id1At0JNRt-YczRvamAAhNZQf2KDRrSDI','2026-01-27 23:54:00.362949'),('wuuhf42ivzhjwop87cms8v32ftc55t3j','eyJjYXJ0Ijp7fX0:1vlGeW:kTNecrXE2B-1EZTD_N0ScE_qsRmnc2PbgttSatvTWRs','2026-01-30 01:16:56.986638'),('x9kmhidffudmrj3h4rgtucdx6qih6si9','eyJjYXJ0Ijp7fSwic2VsZWN0ZWRfY291bnRyeSI6IjEifQ:1vjd6S:L-qdBlGpSXHp0LbmSnoCHFkk_ILKSa_Oc8EIAmn4GfU','2026-01-25 12:51:00.519073'),('xbkd95umowx2rq4j28s336kv7miy4s60','eyJjYXJ0Ijp7fX0:1vl6iw:3qqevb7PLAVSHGW8eHnmLpJvDEyVcgTVILBs_BQUu1o','2026-01-29 14:40:50.911105'),('xkegrvr2fvlhxcdgytqxq9387j6t7q8x','.eJxljMEOgyAQBf9lz4aAIoLH3v0GAuxSbY0kgofG-O_VxEvT65uZt0Nwa4F-PyrINFMohDakbSnrB3oQUIF1Wxntlmm1E_5v3oU3LRfAl1ueiYV0xpNnl8JumtmQkObH7f4cjC6PZ23QSN2pWugoJMbgtPYoY2w5CfLUadU4L6lGyVvF0dRCdp4b1KFtlGk0HF8jCEK0:1viko4:L4EYWdefCKNHeI-dA8eA1u2_KDTUb0z_eIHV3rH1nbo','2026-01-23 02:52:24.474309'),('xm5v8yc9fxhb96jpdx904olvxz3g7gs7','eyJjYXJ0Ijp7fX0:1vkQXx:mbsQG9xggGdIzA9bRLwbhIaaGjD--2Otkhomst5IPiQ','2026-01-27 17:38:41.655917'),('xom5zee0hv3sxjlvvt8jaxfhumfm3084','eyJjYXJ0Ijp7fX0:1vkVDl:XzK97lXLHpPiUBMlqyD5exz6acydtZM8aKXkPtmF4KI','2026-01-27 22:38:09.428294'),('xt3wd4s0kpwaagqoltezy0pq2ch647ey','.eJxljMEOgyAQBf9lz4aAIoLH3v0GAuxSbY0kgofG-O_VxEvT65uZt0Nwa4F-PyrINFMohDakbSnrB3oQUIF1Wxntlmm1E_5v3oU3LRfAl1ueiYV0xpNnl8JumtmQkObH7f4cjC6PZ23QSN2pWugoJMbgtPYoY2w5CfLUadU4L6lGyVvF0dRCdp4b1KFtlGk0HF8jCEK0:1vkM7K:JmrmGogAbR4Ju4jHcEIgHm7az1WAR4XIScrNIReCtw0','2026-01-27 12:54:54.605853'),('y0z8gmxy8qn2osrcrv3i9y97jd1dze1b','eyJjYXJ0Ijp7fX0:1vkBEZ:UfAeJOCgq8y2s1TKWxjCn7P0bAh1KuzVlW5P7kTqHSY','2026-01-27 01:17:39.872361'),('y28q2zn32uxdn1lo5pjl5o5qcnc0ze4w','eyJjYXJ0Ijp7fX0:1vjLns:5_7PVsTuT-XkFMp3ZYoDHt9SRMxDJjmycQvjcmRnGIg','2026-01-24 18:22:40.389117'),('y60tav12lapxeg2j635w6afmn160vhzw','eyJjYXJ0Ijp7fX0:1vkkdb:2v9Ht3S1Sur5sQzXoKDNkr1pcDOcOJFaCVp_HiZ2pP8','2026-01-28 15:05:51.642244'),('ybj8mx4l5h9ri1lxwr1mworgyq83nzy6','eyJjYXJ0Ijp7fX0:1vkWpx:py3VKJcckO5Am9rU3RI7O2TUSrb72DMKvaIxDIijYe0','2026-01-28 00:21:41.517982'),('yearro8n26iyk5xyrx4bulhpmglltl43','eyJjYXJ0Ijp7fX0:1vlGVR:QGO3RvNjYZ_0zzPgefcvng1a-XxUQ2V4kO3h1NOzOR0','2026-01-30 01:07:33.897951'),('yrweddtdej2drqrsaq0d48nymc6ks9n5','eyJjYXJ0Ijp7fX0:1vk4Js:afF4naAkO9U5CIZnS6GZosiOrRgwlUFO4LSn4gftIlU','2026-01-26 17:54:40.502797'),('yy5q4v53kh2q4bpylsgdkf7t1f4uqu6k','eyJjYXJ0Ijp7fX0:1vkkXp:u9eU3OOTM4_qdOG5X0zAkF2RcB-tkfdaJv8IaxU4MWc','2026-01-28 14:59:53.531648'),('z0c0sy2wr4obsxvc2umic19g4pm41oi8','eyJjYXJ0Ijp7fX0:1vkURC:_xdQZycH_-hAkGaVHm5lasP0z33fiQ-Kr5-q344WT8k','2026-01-27 21:47:58.190499'),('zi25w3pi0jz5xhq5ejrab6g824nniz4o','eyJjYXJ0Ijp7fX0:1vkkWA:rbif4qwOwz2IALq7VVpV5UF0jrE8nneoME5bBbeu1-s','2026-01-28 14:58:10.076598'),('zmds487tihsixcbua1g2toyfvizpmugt','eyJjYXJ0Ijp7fX0:1vkUPO:MLTve2Sy3X5A-Uyh35B4sbFwCpTcVU_6_Oeuuz5tHts','2026-01-27 21:46:06.078756'),('zskzued9r1ktgxa69hdrku2yhu2c1erx','eyJjYXJ0Ijp7fX0:1vl5PJ:9hP1ZQhyJ5rjnxlm9S0ypfIy8RQ3Mr14bbRHT46NPbk','2026-01-29 13:16:29.323272'),('zt3f0i52u5u68p6gp12l95hujzt4wnem','eyJjYXJ0Ijp7fX0:1vlGi3:PsYAKmawsUcNqJVUVhWJO6mKLJsBWODGIrc3m4i9cZo','2026-01-30 01:20:35.525330');
/*!40000 ALTER TABLE `django_session` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `location_comuna`
--

DROP TABLE IF EXISTS `location_comuna`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `location_comuna` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `codigo` varchar(10) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `provincia_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`),
  KEY `location_comuna_provincia_id_09b8f6a2_fk_location_provincia_id` (`provincia_id`),
  CONSTRAINT `location_comuna_provincia_id_09b8f6a2_fk_location_provincia_id` FOREIGN KEY (`provincia_id`) REFERENCES `location_provincia` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=585 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `location_comuna`
--

LOCK TABLES `location_comuna` WRITE;
/*!40000 ALTER TABLE `location_comuna` DISABLE KEYS */;
INSERT INTO `location_comuna` VALUES (1,'13101','Santiago',1),(2,'13102','Cerrillos',1),(3,'13103','Cerro Navia',1),(4,'13104','Conchalí',1),(5,'13105','El Bosque',1),(6,'13106','Estación Central',1),(7,'13107','Huechuraba',1),(8,'13108','Independencia',1),(9,'13109','La Cisterna',1),(10,'13110','La Florida',1),(11,'13111','La Granja',1),(12,'13112','La Pintana',1),(13,'13113','La Reina',1),(14,'13114','Las Condes',1),(15,'13115','Lo Barnechea',1),(16,'13116','Lo Espejo',1),(17,'13117','Lo Prado',1),(18,'13118','Macul',1),(19,'13119','Maipú',1),(20,'13120','Ñuñoa',1),(21,'13121','Pedro Aguirre Cerda',1),(22,'13122','Peñalolén',1),(23,'13123','Providencia',1),(24,'13124','Pudahuel',1),(25,'13125','Quilicura',1),(26,'13126','Quinta Normal',1),(27,'13127','Recoleta',1),(28,'13128','Renca',1),(29,'13129','San Joaquín',1),(30,'13130','San Miguel',1),(31,'13131','San Ramón',1),(32,'13132','Vitacura',1),(33,'15101','Arica',7),(34,'15102','Camarones',7),(35,'15201','Putre',8),(36,'15202','General Lagos',8),(37,'01101','Iquique',9),(38,'01107','Alto Hospicio',9),(39,'01401','Pozo Almonte',10),(40,'01402','Camiña',10),(41,'01403','Colchane',10),(42,'01404','Huara',10),(43,'01405','Pica',10),(44,'02101','Antofagasta',11),(45,'02102','Mejillones',11),(46,'02103','Sierra Gorda',11),(47,'02104','Taltal',11),(48,'02201','Calama',12),(49,'02202','Ollagüe',12),(50,'02203','San Pedro de Atacama',12),(51,'02301','Tocopilla',13),(52,'02302','María Elena',13),(53,'03101','Copiapó',14),(54,'03102','Caldera',14),(55,'03103','Tierra Amarilla',14),(56,'03201','Chañaral',15),(57,'03202','Diego de Almagro',15),(58,'03301','Vallenar',16),(59,'03302','Alto del Carmen',16),(60,'03303','Freirina',16),(61,'03304','Huasco',16),(62,'04101','La Serena',17),(63,'04102','Coquimbo',17),(64,'04103','Andacollo',17),(65,'04104','La Higuera',17),(66,'04105','Paihuano',17),(67,'04106','Vicuña',17),(68,'04201','Illapel',18),(69,'04202','Canela',18),(70,'04203','Los Vilos',18),(71,'04204','Salamanca',18),(72,'04301','Ovalle',19),(73,'04302','Combarbalá',19),(74,'04303','Monte Patria',19),(75,'04304','Punitaqui',19),(76,'04305','Río Hurtado',19),(77,'05101','Valparaíso',20),(78,'05102','Casablanca',20),(79,'05103','Concón',20),(80,'05104','Juan Fernández',20),(81,'05105','Puchuncaví',20),(82,'05107','Quintero',20),(83,'05109','Viña del Mar',20),(84,'05201','Isla de Pascua',21),(85,'05301','Los Andes',22),(86,'05302','Calle Larga',22),(87,'05303','Rinconada',22),(88,'05304','San Esteban',22),(89,'05401','La Ligua',23),(90,'05402','Cabildo',23),(91,'05403','Papudo',23),(92,'05404','Petorca',23),(93,'05405','Zapallar',23),(94,'05501','Quillota',24),(95,'05502','Calera',24),(96,'05503','Hijuelas',24),(97,'05504','La Cruz',24),(98,'05506','Nogales',24),(99,'05601','San Antonio',25),(100,'05602','Algarrobo',25),(101,'05603','Cartagena',25),(102,'05604','El Quisco',25),(103,'05605','El Tabo',25),(104,'05606','Santo Domingo',25),(105,'05701','San Felipe',26),(106,'05702','Catemu',26),(107,'05703','Llaillay',26),(108,'05704','Panquehue',26),(109,'05705','Putaendo',26),(110,'05706','Santa María',26),(111,'05801','Quilpué',27),(112,'05802','Limache',27),(113,'05803','Olmué',27),(114,'05804','Villa Alemana',27),(115,'13201','Puente Alto',2),(116,'13202','Pirque',2),(117,'13203','San José de Maipo',2),(118,'13301','Colina',3),(119,'13302','Lampa',3),(120,'13303','Til Til',3),(121,'13401','San Bernardo',4),(122,'13402','Buin',4),(123,'13403','Calera de Tango',4),(124,'13404','Paine',4),(125,'13501','Talagante',5),(126,'13502','El Monte',5),(127,'13503','Isla de Maipo',5),(128,'13504','Padre Hurtado',5),(129,'13505','Peñaflor',5),(130,'13601','Melipilla',6),(131,'13602','Alhué',6),(132,'13603','Curacaví',6),(133,'13604','María Pinto',6),(134,'13605','San Pedro',6),(135,'06101','Rancagua',28),(136,'06102','Codegua',28),(137,'06103','Coinco',28),(138,'06104','Coltauco',28),(139,'06105','Doñihue',28),(140,'06106','Graneros',28),(141,'06107','Las Cabras',28),(142,'06108','Machalí',28),(143,'06109','Malloa',28),(144,'06110','Mostazal',28),(145,'06111','Olivar',28),(146,'06112','Peumo',28),(147,'06113','Pichidegua',28),(148,'06114','Quinta de Tilcoco',28),(149,'06115','Rengo',28),(150,'06116','Requínoa',28),(151,'06117','San Vicente',28),(152,'06201','Pichilemu',29),(153,'06202','La Estrella',29),(154,'06203','Litueche',29),(155,'06204','Marchihue',29),(156,'06205','Navidad',29),(157,'06206','Paredones',29),(158,'06301','San Fernando',30),(159,'06302','Chépica',30),(160,'06303','Chimbarongo',30),(161,'06304','Lolol',30),(162,'06305','Nancagua',30),(163,'06306','Palmilla',30),(164,'06307','Peralillo',30),(165,'06308','Placilla',30),(166,'06309','Pumanque',30),(167,'06310','Santa Cruz',30),(168,'07101','Talca',31),(169,'07102','Constitución',31),(170,'07103','Curepto',31),(171,'07104','Empedrado',31),(172,'07105','Maule',31),(173,'07106','Pelarco',31),(174,'07107','Pencahue',31),(175,'07108','Río Claro',31),(176,'07109','San Clemente',31),(177,'07110','San Rafael',31),(178,'07201','Cauquenes',32),(179,'07202','Chanco',32),(180,'07203','Pelluhue',32),(181,'07301','Curicó',33),(182,'07302','Hualañé',33),(183,'07303','Licantén',33),(184,'07304','Molina',33),(185,'07305','Rauco',33),(186,'07306','Romeral',33),(187,'07307','Sagrada Familia',33),(188,'07308','Teno',33),(189,'07309','Vichuquén',33),(190,'07401','Linares',34),(191,'07402','Colbún',34),(192,'07403','Longaví',34),(193,'07404','Parral',34),(194,'07405','Retiro',34),(195,'07406','San Javier',34),(196,'07407','Villa Alegre',34),(197,'07408','Yerbas Buenas',34),(198,'16101','Bulnes',35),(199,'16102','Chillán',35),(200,'16103','Chillán Viejo',35),(201,'16104','El Carmen',35),(202,'16105','Pemuco',35),(203,'16106','Pinto',35),(204,'16107','Quillón',35),(205,'16108','San Ignacio',35),(206,'16109','Yungay',35),(207,'16201','Cobquecura',36),(208,'16202','Coelemu',36),(209,'16203','Ninhue',36),(210,'16204','Portezuelo',36),(211,'16205','Quirihue',36),(212,'16206','Ránquil',36),(213,'16207','Treguaco',36),(214,'16301','San Carlos',37),(215,'16302','Coihueco',37),(216,'16303','Ñiquén',37),(217,'16304','San Fabián',37),(218,'16305','San Nicolás',37),(219,'08101','Concepción',38),(220,'08102','Coronel',38),(221,'08103','Chiguayante',38),(222,'08104','Florida',38),(223,'08105','Hualqui',38),(224,'08106','Lota',38),(225,'08107','Penco',38),(226,'08108','San Pedro de la Paz',38),(227,'08109','Santa Juana',38),(228,'08110','Talcahuano',38),(229,'08111','Tomé',38),(230,'08112','Hualpén',38),(231,'08201','Lebu',39),(232,'08202','Arauco',39),(233,'08203','Cañete',39),(234,'08204','Contulmo',39),(235,'08205','Curanilahue',39),(236,'08206','Los Álamos',39),(237,'08207','Tirúa',39),(238,'08301','Los Ángeles',40),(239,'08302','Antuco',40),(240,'08303','Cabrero',40),(241,'08304','Laja',40),(242,'08305','Mulchén',40),(243,'08306','Nacimiento',40),(244,'08307','Negrete',40),(245,'08308','Quilaco',40),(246,'08309','Quilleco',40),(247,'08310','San Rosendo',40),(248,'08311','Santa Bárbara',40),(249,'08312','Tucapel',40),(250,'08313','Yumbel',40),(251,'08314','Alto Biobío',40),(252,'09101','Temuco',41),(253,'09102','Carahue',41),(254,'09103','Cunco',41),(255,'09104','Curarrehue',41),(256,'09105','Freire',41),(257,'09106','Galvarino',41),(258,'09107','Gorbea',41),(259,'09108','Lautaro',41),(260,'09109','Loncoche',41),(261,'09110','Melipeuco',41),(262,'09111','Nueva Imperial',41),(263,'09112','Padre las Casas',41),(264,'09113','Perquenco',41),(265,'09114','Pitrufquén',41),(266,'09115','Pucón',41),(267,'09116','Saavedra',41),(268,'09117','Teodoro Schmidt',41),(269,'09118','Toltén',41),(270,'09119','Vilcún',41),(271,'09120','Villarrica',41),(272,'09121','Cholchol',41),(511,'09201','Angol',42),(512,'09202','Collipulli',42),(513,'09203','Curacautín',42),(514,'09204','Ercilla',42),(515,'09205','Lonquimay',42),(516,'09206','Los Sauces',42),(517,'09207','Lumaco',42),(518,'09208','Purén',42),(519,'09209','Renaico',42),(520,'09210','Traiguén',42),(521,'09211','Victoria',42),(522,'14101','Valdivia',43),(523,'14102','Corral',43),(524,'14103','Lanco',43),(525,'14104','Los Lagos',43),(526,'14105','Máfil',43),(527,'14106','Mariquina',43),(528,'14107','Paillaco',43),(529,'14108','Panguipulli',43),(530,'14201','La Unión',44),(531,'14202','Futrono',44),(532,'14203','Lago Ranco',44),(533,'14204','Río Bueno',44),(534,'10101','Puerto Montt',45),(535,'10102','Calbuco',45),(536,'10103','Cochamó',45),(537,'10104','Fresia',45),(538,'10105','Frutillar',45),(539,'10106','Los Muermos',45),(540,'10107','Llanquihue',45),(541,'10108','Maullín',45),(542,'10109','Puerto Varas',45),(543,'10201','Castro',46),(544,'10202','Ancud',46),(545,'10203','Chonchi',46),(546,'10204','Curaco de Vélez',46),(547,'10205','Dalcahue',46),(548,'10206','Puqueldón',46),(549,'10207','Queilén',46),(550,'10208','Quellón',46),(551,'10209','Quemchi',46),(552,'10210','Quinchao',46),(553,'10301','Osorno',47),(554,'10302','Puerto Octay',47),(555,'10303','Purranque',47),(556,'10304','Puyehue',47),(557,'10305','Río Negro',47),(558,'10306','San Juan de la Costa',47),(559,'10307','San Pablo',47),(560,'10401','Chaitén',48),(561,'10402','Futaleufú',48),(562,'10403','Hualaihué',48),(563,'10404','Palena',48),(564,'11101','Coihaique',49),(565,'11102','Lago Verde',49),(566,'11201','Aisén',50),(567,'11202','Cisnes',50),(568,'11203','Guaitecas',50),(569,'11301','Cochrane',51),(570,'11302','OHiggins',51),(571,'11303','Tortel',51),(572,'11401','Chile Chico',52),(573,'11402','Río Ibáñez',52),(574,'12101','Punta Arenas',53),(575,'12102','Laguna Blanca',53),(576,'12103','Río Verde',53),(577,'12104','San Gregorio',53),(578,'12201','Cabo de Hornos (Ex Navarino)',54),(579,'12202','Antártica',54),(580,'12301','Porvenir',55),(581,'12302','Primavera',55),(582,'12303','Timaukel',55),(583,'12401','Natales',56),(584,'12402','Torres del Paine',56);
/*!40000 ALTER TABLE `location_comuna` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `location_provincia`
--

DROP TABLE IF EXISTS `location_provincia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `location_provincia` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `codigo` varchar(10) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `region_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`),
  KEY `location_provincia_region_id_68edab51_fk_location_region_id` (`region_id`),
  CONSTRAINT `location_provincia_region_id_68edab51_fk_location_region_id` FOREIGN KEY (`region_id`) REFERENCES `location_region` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=57 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `location_provincia`
--

LOCK TABLES `location_provincia` WRITE;
/*!40000 ALTER TABLE `location_provincia` DISABLE KEYS */;
INSERT INTO `location_provincia` VALUES (1,'131','Santiago',7),(2,'132','Cordillera',7),(3,'133','Chacabuco',7),(4,'134','Maipo',7),(5,'135','Talagante',7),(6,'136','Melipilla',7),(7,'151','Arica',1),(8,'152','Parinacota',1),(9,'011','Iquique',2),(10,'014','Tamarugal',2),(11,'021','Antofagasta',3),(12,'022','El Loa',3),(13,'023','Tocopilla',3),(14,'031','Copiapó',4),(15,'032','Chañaral',4),(16,'033','Huasco',4),(17,'041','Elqui',5),(18,'042','Choapa',5),(19,'043','Limarí',5),(20,'051','Valparaíso',6),(21,'052','Isla de Pascua',6),(22,'053','Los Andes',6),(23,'054','Petorca',6),(24,'055','Quillota',6),(25,'056','San Antonio',6),(26,'057','San Felipe de Aconcagua',6),(27,'058','Marga Marga',6),(28,'061','Cachapoal',8),(29,'062','Cardenal Caro',8),(30,'063','Colchagua',8),(31,'071','Talca',9),(32,'072','Cauquenes',9),(33,'073','Curicó',9),(34,'074','Linares',9),(35,'161','Diguillín',10),(36,'162','Itata',10),(37,'163','Punilla',10),(38,'081','Concepción',11),(39,'082','Arauco',11),(40,'083','Biobío',11),(41,'091','Cautín',12),(42,'092','Malleco',12),(43,'141','Valdivia',13),(44,'142','Ranco',13),(45,'101','Llanquihue',14),(46,'102','Chiloé',14),(47,'103','Osorno',14),(48,'104','Palena',14),(49,'111','Coihaique',15),(50,'112','Aisén',15),(51,'113','Capitán Prat',15),(52,'114','General Carrera',15),(53,'121','Magallanes',16),(54,'122','Antártica Chilena',16),(55,'123','Tierra del Fuego',16),(56,'124','Última Esperanza',16);
/*!40000 ALTER TABLE `location_provincia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `location_region`
--

DROP TABLE IF EXISTS `location_region`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `location_region` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `codigo` varchar(10) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`)
) ENGINE=InnoDB AUTO_INCREMENT=49 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `location_region`
--

LOCK TABLES `location_region` WRITE;
/*!40000 ALTER TABLE `location_region` DISABLE KEYS */;
INSERT INTO `location_region` VALUES (1,'15','Arica y Parinacota'),(2,'01','Tarapacá'),(3,'02','Antofagasta'),(4,'03','Atacama'),(5,'04','Coquimbo'),(6,'05','Valparaíso'),(7,'13','Metropolitana de Santiago'),(8,'06','Libertador General Bernardo O’Higgins'),(9,'07','Maule'),(10,'16','Ñuble'),(11,'08','Biobío'),(12,'09','La Araucanía'),(13,'14','Los Ríos'),(14,'10','Los Lagos'),(15,'11','Aysén del General Carlos Ibáñez del Campo'),(16,'12','Magallanes y de la Antártica Chilena');
/*!40000 ALTER TABLE `location_region` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `offers_offer`
--

DROP TABLE IF EXISTS `offers_offer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `offers_offer` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `discount_percentage` int unsigned DEFAULT NULL,
  `discount_price` int unsigned DEFAULT NULL,
  `is_2x1` tinyint(1) NOT NULL,
  `start_date` datetime(6) NOT NULL,
  `end_date` datetime(6) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `product_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `product_id` (`product_id`),
  CONSTRAINT `offers_offer_product_id_579e5647_fk_product_product_id` FOREIGN KEY (`product_id`) REFERENCES `product_product` (`id`),
  CONSTRAINT `offers_offer_chk_1` CHECK ((`discount_percentage` >= 0)),
  CONSTRAINT `offers_offer_chk_2` CHECK ((`discount_price` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `offers_offer`
--

LOCK TABLES `offers_offer` WRITE;
/*!40000 ALTER TABLE `offers_offer` DISABLE KEYS */;
/*!40000 ALTER TABLE `offers_offer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_order`
--

DROP TABLE IF EXISTS `order_order`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_order` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `address` varchar(100) NOT NULL,
  `zipcode` varchar(100) NOT NULL,
  `place` varchar(100) NOT NULL,
  `phone` varchar(100) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `paid_amount` int NOT NULL,
  `paid` tinyint(1) NOT NULL,
  `status` varchar(20) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_order`
--

LOCK TABLES `order_order` WRITE;
/*!40000 ALTER TABLE `order_order` DISABLE KEYS */;
/*!40000 ALTER TABLE `order_order` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_order_vendors`
--

DROP TABLE IF EXISTS `order_order_vendors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_order_vendors` (
  `id` int NOT NULL AUTO_INCREMENT,
  `order_id` bigint NOT NULL,
  `vendor_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `order_order_vendors_order_id_vendor_id_564c53ed_uniq` (`order_id`,`vendor_id`),
  KEY `order_order_vendors_vendor_id_cafcedc5_fk_vendor_vendor_id` (`vendor_id`),
  CONSTRAINT `order_order_vendors_order_id_ca32c08e_fk_order_order_id` FOREIGN KEY (`order_id`) REFERENCES `order_order` (`id`),
  CONSTRAINT `order_order_vendors_vendor_id_cafcedc5_fk_vendor_vendor_id` FOREIGN KEY (`vendor_id`) REFERENCES `vendor_vendor` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_order_vendors`
--

LOCK TABLES `order_order_vendors` WRITE;
/*!40000 ALTER TABLE `order_order_vendors` DISABLE KEYS */;
/*!40000 ALTER TABLE `order_order_vendors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_orderitem`
--

DROP TABLE IF EXISTS `order_orderitem`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_orderitem` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `vendor_paid` tinyint(1) NOT NULL,
  `price` int NOT NULL,
  `quantity` int NOT NULL,
  `order_id` bigint NOT NULL,
  `product_id` bigint NOT NULL,
  `vendor_id` bigint NOT NULL,
  `discount_percentage` int NOT NULL,
  `original_price` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `order_orderitem_order_id_aba34f44_fk_order_order_id` (`order_id`),
  KEY `order_orderitem_product_id_c5c6b07a_fk_product_product_id` (`product_id`),
  KEY `order_orderitem_vendor_id_a78d37bb_fk_vendor_vendor_id` (`vendor_id`),
  CONSTRAINT `order_orderitem_order_id_aba34f44_fk_order_order_id` FOREIGN KEY (`order_id`) REFERENCES `order_order` (`id`),
  CONSTRAINT `order_orderitem_product_id_c5c6b07a_fk_product_product_id` FOREIGN KEY (`product_id`) REFERENCES `product_product` (`id`),
  CONSTRAINT `order_orderitem_vendor_id_a78d37bb_fk_vendor_vendor_id` FOREIGN KEY (`vendor_id`) REFERENCES `vendor_vendor` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_orderitem`
--

LOCK TABLES `order_orderitem` WRITE;
/*!40000 ALTER TABLE `order_orderitem` DISABLE KEYS */;
/*!40000 ALTER TABLE `order_orderitem` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_category`
--

DROP TABLE IF EXISTS `product_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_category` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `title` varchar(50) NOT NULL,
  `slug` varchar(55) NOT NULL,
  `ordering` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `product_category_slug_e1f8ccc4` (`slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_category`
--

LOCK TABLES `product_category` WRITE;
/*!40000 ALTER TABLE `product_category` DISABLE KEYS */;
/*!40000 ALTER TABLE `product_category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_ingredient`
--

DROP TABLE IF EXISTS `product_ingredient`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_ingredient` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `slug` varchar(110) NOT NULL,
  `category_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`),
  UNIQUE KEY `slug` (`slug`),
  KEY `product_ingredient_category_id_7196d818_fk_product_i` (`category_id`),
  CONSTRAINT `product_ingredient_category_id_7196d818_fk_product_i` FOREIGN KEY (`category_id`) REFERENCES `product_ingredientcategory` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_ingredient`
--

LOCK TABLES `product_ingredient` WRITE;
/*!40000 ALTER TABLE `product_ingredient` DISABLE KEYS */;
/*!40000 ALTER TABLE `product_ingredient` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_ingredientcategory`
--

DROP TABLE IF EXISTS `product_ingredientcategory`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_ingredientcategory` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `slug` varchar(60) NOT NULL,
  `ordering` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`),
  UNIQUE KEY `slug` (`slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_ingredientcategory`
--

LOCK TABLES `product_ingredientcategory` WRITE;
/*!40000 ALTER TABLE `product_ingredientcategory` DISABLE KEYS */;
/*!40000 ALTER TABLE `product_ingredientcategory` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_product`
--

DROP TABLE IF EXISTS `product_product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_product` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `title` varchar(50) NOT NULL,
  `slug` varchar(55) NOT NULL,
  `description` longtext,
  `price` int NOT NULL,
  `added_date` datetime(6) NOT NULL,
  `image` varchar(100) DEFAULT NULL,
  `thumbnail` varchar(100) DEFAULT NULL,
  `category_id` bigint NOT NULL,
  `vendor_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `product_product_slug_76cde0ae_uniq` (`slug`),
  KEY `product_product_category_id_0c725779_fk_product_category_id` (`category_id`),
  KEY `product_product_vendor_id_49ed2699_fk_vendor_vendor_id` (`vendor_id`),
  CONSTRAINT `product_product_category_id_0c725779_fk_product_category_id` FOREIGN KEY (`category_id`) REFERENCES `product_category` (`id`),
  CONSTRAINT `product_product_vendor_id_49ed2699_fk_vendor_vendor_id` FOREIGN KEY (`vendor_id`) REFERENCES `vendor_vendor` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_product`
--

LOCK TABLES `product_product` WRITE;
/*!40000 ALTER TABLE `product_product` DISABLE KEYS */;
/*!40000 ALTER TABLE `product_product` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_product_preferences`
--

DROP TABLE IF EXISTS `product_product_preferences`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_product_preferences` (
  `id` int NOT NULL AUTO_INCREMENT,
  `product_id` bigint NOT NULL,
  `preference_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `product_product_preferen_product_id_preference_id_0f8710fb_uniq` (`product_id`,`preference_id`),
  KEY `product_product_pref_preference_id_53ea356e_fk_vendor_pr` (`preference_id`),
  CONSTRAINT `product_product_pref_preference_id_53ea356e_fk_vendor_pr` FOREIGN KEY (`preference_id`) REFERENCES `vendor_preference` (`id`),
  CONSTRAINT `product_product_pref_product_id_f601bd55_fk_product_p` FOREIGN KEY (`product_id`) REFERENCES `product_product` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_product_preferences`
--

LOCK TABLES `product_product_preferences` WRITE;
/*!40000 ALTER TABLE `product_product_preferences` DISABLE KEYS */;
/*!40000 ALTER TABLE `product_product_preferences` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_productingredient`
--

DROP TABLE IF EXISTS `product_productingredient`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_productingredient` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `ingredient_id` bigint NOT NULL,
  `product_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `product_productingredient_product_id_ingredient_id_584fcc61_uniq` (`product_id`,`ingredient_id`),
  KEY `product_productingre_ingredient_id_bce8ab56_fk_product_i` (`ingredient_id`),
  CONSTRAINT `product_productingre_ingredient_id_bce8ab56_fk_product_i` FOREIGN KEY (`ingredient_id`) REFERENCES `product_ingredient` (`id`),
  CONSTRAINT `product_productingre_product_id_6fd25e9d_fk_product_p` FOREIGN KEY (`product_id`) REFERENCES `product_product` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_productingredient`
--

LOCK TABLES `product_productingredient` WRITE;
/*!40000 ALTER TABLE `product_productingredient` DISABLE KEYS */;
/*!40000 ALTER TABLE `product_productingredient` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `superadmin_panel_vendormessagelog`
--

DROP TABLE IF EXISTS `superadmin_panel_vendormessagelog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `superadmin_panel_vendormessagelog` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `target_type` varchar(20) NOT NULL,
  `comuna` varchar(120) DEFAULT NULL,
  `vendor_id` int DEFAULT NULL,
  `subject` varchar(255) NOT NULL,
  `body` longtext NOT NULL,
  `attachment` varchar(100) DEFAULT NULL,
  `recipients_count` int unsigned NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `sent_by_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `superadmin_panel_ven_sent_by_id_b1fdafe4_fk_auth_user` (`sent_by_id`),
  CONSTRAINT `superadmin_panel_ven_sent_by_id_b1fdafe4_fk_auth_user` FOREIGN KEY (`sent_by_id`) REFERENCES `auth_user` (`id`),
  CONSTRAINT `superadmin_panel_vendormessagelog_chk_1` CHECK ((`recipients_count` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `superadmin_panel_vendormessagelog`
--

LOCK TABLES `superadmin_panel_vendormessagelog` WRITE;
/*!40000 ALTER TABLE `superadmin_panel_vendormessagelog` DISABLE KEYS */;
/*!40000 ALTER TABLE `superadmin_panel_vendormessagelog` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vendor_allergy`
--

DROP TABLE IF EXISTS `vendor_allergy`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vendor_allergy` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `slug` varchar(110) NOT NULL,
  `description` longtext,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`),
  UNIQUE KEY `slug` (`slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vendor_allergy`
--

LOCK TABLES `vendor_allergy` WRITE;
/*!40000 ALTER TABLE `vendor_allergy` DISABLE KEYS */;
/*!40000 ALTER TABLE `vendor_allergy` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vendor_allergy_ingredients`
--

DROP TABLE IF EXISTS `vendor_allergy_ingredients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vendor_allergy_ingredients` (
  `id` int NOT NULL AUTO_INCREMENT,
  `allergy_id` bigint NOT NULL,
  `ingredient_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `vendor_allergy_ingredien_allergy_id_ingredient_id_85bdcbb1_uniq` (`allergy_id`,`ingredient_id`),
  KEY `vendor_allergy_ingre_ingredient_id_314b61d1_fk_product_i` (`ingredient_id`),
  CONSTRAINT `vendor_allergy_ingre_allergy_id_388f51fb_fk_vendor_al` FOREIGN KEY (`allergy_id`) REFERENCES `vendor_allergy` (`id`),
  CONSTRAINT `vendor_allergy_ingre_ingredient_id_314b61d1_fk_product_i` FOREIGN KEY (`ingredient_id`) REFERENCES `product_ingredient` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vendor_allergy_ingredients`
--

LOCK TABLES `vendor_allergy_ingredients` WRITE;
/*!40000 ALTER TABLE `vendor_allergy_ingredients` DISABLE KEYS */;
/*!40000 ALTER TABLE `vendor_allergy_ingredients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vendor_preference`
--

DROP TABLE IF EXISTS `vendor_preference`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vendor_preference` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `slug` varchar(50) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`),
  UNIQUE KEY `slug` (`slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vendor_preference`
--

LOCK TABLES `vendor_preference` WRITE;
/*!40000 ALTER TABLE `vendor_preference` DISABLE KEYS */;
/*!40000 ALTER TABLE `vendor_preference` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vendor_profile`
--

DROP TABLE IF EXISTS `vendor_profile`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vendor_profile` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `phone` varchar(128) NOT NULL,
  `address` varchar(255) NOT NULL,
  `zipcode` varchar(255) NOT NULL,
  `user_id` int NOT NULL,
  `country_id` bigint DEFAULT NULL,
  `comuna_id` bigint DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `provincia_id` bigint DEFAULT NULL,
  `region_id` bigint DEFAULT NULL,
  `updated_at` datetime(6) NOT NULL,
  `lat` decimal(9,6) DEFAULT NULL,
  `lng` decimal(9,6) DEFAULT NULL,
  `manzana` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`),
  KEY `vendor_profile_country_id_26508869_fk_core_country_id` (`country_id`),
  KEY `vendor_profile_comuna_id_234835b6_fk_location_comuna_id` (`comuna_id`),
  KEY `vendor_profile_provincia_id_4cb484ce_fk_location_provincia_id` (`provincia_id`),
  KEY `vendor_profile_region_id_d5a52573_fk_location_region_id` (`region_id`),
  KEY `vendor_profile_manzana_caf31134` (`manzana`),
  CONSTRAINT `vendor_profile_comuna_id_234835b6_fk_location_comuna_id` FOREIGN KEY (`comuna_id`) REFERENCES `location_comuna` (`id`),
  CONSTRAINT `vendor_profile_country_id_26508869_fk_core_country_id` FOREIGN KEY (`country_id`) REFERENCES `core_country` (`id`),
  CONSTRAINT `vendor_profile_provincia_id_4cb484ce_fk_location_provincia_id` FOREIGN KEY (`provincia_id`) REFERENCES `location_provincia` (`id`),
  CONSTRAINT `vendor_profile_region_id_d5a52573_fk_location_region_id` FOREIGN KEY (`region_id`) REFERENCES `location_region` (`id`),
  CONSTRAINT `vendor_profile_user_id_d7b04aab_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=61 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vendor_profile`
--

LOCK TABLES `vendor_profile` WRITE;
/*!40000 ALTER TABLE `vendor_profile` DISABLE KEYS */;
INSERT INTO `vendor_profile` VALUES (36,'','Edificios Altos de Viña, 55, Sendero Norte, Población Lourdes, Nueva Aurora, Viña del Mar, Provincia de Valparaíso, Región de Valparaíso, 2571546, Chile','',1,1,83,'2026-01-27 12:27:08.629679',20,6,'2026-01-27 15:01:32.042175',-33.038936,-71.554821,'5109101002018'),(41,'+56927740989','15 Norte 961, Viña del Mar','2500000',34,1,83,'2026-01-28 14:19:03.079565',20,6,'2026-01-28 22:17:34.434204',-33.006793,-71.545389,'5109131003007'),(50,'+56927740989','Arlegui 646, Viña del Mar','2500000',43,1,83,'2026-01-28 22:27:02.310044',20,6,'2026-01-28 22:27:07.552232',-33.023947,-71.553212,'5109011004007'),(52,'+56927740989','Borgoño 14700, Reñaca, Viña del Mar','2500000',45,1,83,'2026-01-28 23:03:29.621683',20,6,'2026-01-28 23:03:34.358850',-32.964106,-71.546270,'5109041006001'),(57,'+56927740989','Arlegui 615, Viña del Mar.','2500000',50,1,83,'2026-01-29 00:26:06.078993',20,6,'2026-01-29 00:26:11.144969',-33.023488,-71.553491,'5109011004002'),(58,'+56927740989','viana 273','2500000',51,1,83,'2026-01-29 00:28:11.422414',20,6,'2026-01-29 00:28:16.816836',-33.024853,-71.559040,'5109011002005'),(59,'+56927740989','alvarez 1136','2500000',52,1,83,'2026-01-29 01:26:07.233714',20,6,'2026-01-29 01:26:11.531458',-33.027961,-71.546459,'5109181001005'),(60,'+56927740989','sendero norte 55','admin',53,1,83,'2026-01-29 01:33:15.678469',20,6,'2026-01-29 01:33:19.266698',-33.038936,-71.554821,'5109101002018');
/*!40000 ALTER TABLE `vendor_profile` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vendor_profile_allergies`
--

DROP TABLE IF EXISTS `vendor_profile_allergies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vendor_profile_allergies` (
  `id` int NOT NULL AUTO_INCREMENT,
  `profile_id` bigint NOT NULL,
  `allergy_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `vendor_profile_allergies_profile_id_allergy_id_a076c1c2_uniq` (`profile_id`,`allergy_id`),
  KEY `vendor_profile_aller_allergy_id_6f1afe15_fk_vendor_al` (`allergy_id`),
  CONSTRAINT `vendor_profile_aller_allergy_id_6f1afe15_fk_vendor_al` FOREIGN KEY (`allergy_id`) REFERENCES `vendor_allergy` (`id`),
  CONSTRAINT `vendor_profile_aller_profile_id_9eeaec37_fk_vendor_pr` FOREIGN KEY (`profile_id`) REFERENCES `vendor_profile` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vendor_profile_allergies`
--

LOCK TABLES `vendor_profile_allergies` WRITE;
/*!40000 ALTER TABLE `vendor_profile_allergies` DISABLE KEYS */;
/*!40000 ALTER TABLE `vendor_profile_allergies` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vendor_profile_preferences`
--

DROP TABLE IF EXISTS `vendor_profile_preferences`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vendor_profile_preferences` (
  `id` int NOT NULL AUTO_INCREMENT,
  `profile_id` bigint NOT NULL,
  `preference_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `vendor_profile_preferenc_profile_id_preference_id_079efe6e_uniq` (`profile_id`,`preference_id`),
  KEY `vendor_profile_prefe_preference_id_b1f77d94_fk_vendor_pr` (`preference_id`),
  CONSTRAINT `vendor_profile_prefe_preference_id_b1f77d94_fk_vendor_pr` FOREIGN KEY (`preference_id`) REFERENCES `vendor_preference` (`id`),
  CONSTRAINT `vendor_profile_prefe_profile_id_e01e335c_fk_vendor_pr` FOREIGN KEY (`profile_id`) REFERENCES `vendor_profile` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vendor_profile_preferences`
--

LOCK TABLES `vendor_profile_preferences` WRITE;
/*!40000 ALTER TABLE `vendor_profile_preferences` DISABLE KEYS */;
/*!40000 ALTER TABLE `vendor_profile_preferences` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vendor_userpreference`
--

DROP TABLE IF EXISTS `vendor_userpreference`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vendor_userpreference` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `action` varchar(10) NOT NULL,
  `timestamp` datetime(6) NOT NULL,
  `preference_id` bigint NOT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `vendor_userpreferenc_preference_id_bd8bac30_fk_vendor_pr` (`preference_id`),
  KEY `vendor_userpreference_user_id_d03a2c0f_fk_auth_user_id` (`user_id`),
  CONSTRAINT `vendor_userpreferenc_preference_id_bd8bac30_fk_vendor_pr` FOREIGN KEY (`preference_id`) REFERENCES `vendor_preference` (`id`),
  CONSTRAINT `vendor_userpreference_user_id_d03a2c0f_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vendor_userpreference`
--

LOCK TABLES `vendor_userpreference` WRITE;
/*!40000 ALTER TABLE `vendor_userpreference` DISABLE KEYS */;
/*!40000 ALTER TABLE `vendor_userpreference` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vendor_vendor`
--

DROP TABLE IF EXISTS `vendor_vendor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vendor_vendor` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `created_by_id` int NOT NULL,
  `country_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `created_by_id` (`created_by_id`),
  KEY `vendor_vendor_country_id_cd36ff99_fk_core_country_id` (`country_id`),
  CONSTRAINT `vendor_vendor_country_id_cd36ff99_fk_core_country_id` FOREIGN KEY (`country_id`) REFERENCES `core_country` (`id`),
  CONSTRAINT `vendor_vendor_created_by_id_cc25b777_fk_auth_user_id` FOREIGN KEY (`created_by_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vendor_vendor`
--

LOCK TABLES `vendor_vendor` WRITE;
/*!40000 ALTER TABLE `vendor_vendor` DISABLE KEYS */;
INSERT INTO `vendor_vendor` VALUES (12,'Pizzeria Don j','2026-01-28 22:27:07.583574',43,1),(13,'Pizzeria vina','2026-01-28 23:03:34.392279',45,1),(14,'Pdj','2026-01-29 00:28:16.845043',51,1),(15,'djp','2026-01-29 01:26:11.557194',52,1);
/*!40000 ALTER TABLE `vendor_vendor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vendor_vendorweeklymenu`
--

DROP TABLE IF EXISTS `vendor_vendorweeklymenu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vendor_vendorweeklymenu` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `date` date NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `product_id` bigint NOT NULL,
  `vendor_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `vendor_vendorweeklymenu_vendor_id_date_f371dafd_uniq` (`vendor_id`,`date`),
  KEY `vendor_vendorweeklym_product_id_83c4fbe9_fk_product_p` (`product_id`),
  CONSTRAINT `vendor_vendorweeklym_product_id_83c4fbe9_fk_product_p` FOREIGN KEY (`product_id`) REFERENCES `product_product` (`id`),
  CONSTRAINT `vendor_vendorweeklymenu_vendor_id_4c35eb36_fk_vendor_vendor_id` FOREIGN KEY (`vendor_id`) REFERENCES `vendor_vendor` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vendor_vendorweeklymenu`
--

LOCK TABLES `vendor_vendorweeklymenu` WRITE;
/*!40000 ALTER TABLE `vendor_vendorweeklymenu` DISABLE KEYS */;
/*!40000 ALTER TABLE `vendor_vendorweeklymenu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vendorapi_vendorapikey`
--

DROP TABLE IF EXISTS `vendorapi_vendorapikey`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vendorapi_vendorapikey` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `key` varchar(255) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `last_used` datetime(6) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL,
  `vendor_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `key` (`key`),
  UNIQUE KEY `vendor_id` (`vendor_id`),
  CONSTRAINT `vendorapi_vendorapikey_vendor_id_9339d0e7_fk_vendor_vendor_id` FOREIGN KEY (`vendor_id`) REFERENCES `vendor_vendor` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vendorapi_vendorapikey`
--

LOCK TABLES `vendorapi_vendorapikey` WRITE;
/*!40000 ALTER TABLE `vendorapi_vendorapikey` DISABLE KEYS */;
/*!40000 ALTER TABLE `vendorapi_vendorapikey` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-01-29 14:17:32
