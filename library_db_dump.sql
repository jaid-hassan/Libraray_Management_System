/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19-11.8.6-MariaDB, for debian-linux-gnu (x86_64)
--
-- Host: localhost    Database: library_db
-- ------------------------------------------------------
-- Server version	11.8.6-MariaDB-0+deb13u1 from Debian

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Current Database: `library_db`
--

/*!40000 DROP DATABASE IF EXISTS `library_db`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `library_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */;

USE `library_db`;

--
-- Table structure for table `auth_group`
--

DROP TABLE IF EXISTS `auth_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `auth_group` WRITE;
/*!40000 ALTER TABLE `auth_group` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `auth_group_permissions`
--

DROP TABLE IF EXISTS `auth_group_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group_permissions`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `auth_group_permissions` WRITE;
/*!40000 ALTER TABLE `auth_group_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group_permissions` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `auth_permission`
--

DROP TABLE IF EXISTS `auth_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_permission`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `auth_permission` WRITE;
/*!40000 ALTER TABLE `auth_permission` DISABLE KEYS */;
INSERT INTO `auth_permission` VALUES
(1,'Can add log entry',1,'add_logentry'),
(2,'Can change log entry',1,'change_logentry'),
(3,'Can delete log entry',1,'delete_logentry'),
(4,'Can view log entry',1,'view_logentry'),
(5,'Can add permission',3,'add_permission'),
(6,'Can change permission',3,'change_permission'),
(7,'Can delete permission',3,'delete_permission'),
(8,'Can view permission',3,'view_permission'),
(9,'Can add group',2,'add_group'),
(10,'Can change group',2,'change_group'),
(11,'Can delete group',2,'delete_group'),
(12,'Can view group',2,'view_group'),
(13,'Can add user',4,'add_user'),
(14,'Can change user',4,'change_user'),
(15,'Can delete user',4,'delete_user'),
(16,'Can view user',4,'view_user'),
(17,'Can add content type',5,'add_contenttype'),
(18,'Can change content type',5,'change_contenttype'),
(19,'Can delete content type',5,'delete_contenttype'),
(20,'Can view content type',5,'view_contenttype'),
(21,'Can add session',6,'add_session'),
(22,'Can change session',6,'change_session'),
(23,'Can delete session',6,'delete_session'),
(24,'Can view session',6,'view_session'),
(25,'Can add category',9,'add_category'),
(26,'Can change category',9,'change_category'),
(27,'Can delete category',9,'delete_category'),
(28,'Can view category',9,'view_category'),
(29,'Can add book',7,'add_book'),
(30,'Can change book',7,'change_book'),
(31,'Can delete book',7,'delete_book'),
(32,'Can view book',7,'view_book'),
(33,'Can add member profile',10,'add_memberprofile'),
(34,'Can change member profile',10,'change_memberprofile'),
(35,'Can delete member profile',10,'delete_memberprofile'),
(36,'Can view member profile',10,'view_memberprofile'),
(37,'Can add borrow record',8,'add_borrowrecord'),
(38,'Can change borrow record',8,'change_borrowrecord'),
(39,'Can delete borrow record',8,'delete_borrowrecord'),
(40,'Can view borrow record',8,'view_borrowrecord');
/*!40000 ALTER TABLE `auth_permission` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `auth_user`
--

DROP TABLE IF EXISTS `auth_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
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
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `auth_user` WRITE;
/*!40000 ALTER TABLE `auth_user` DISABLE KEYS */;
INSERT INTO `auth_user` VALUES
(6,'pbkdf2_sha256$1500000$4PZ54uvfbXlyo69MhQYdul$xZFDwRpm7WiVyLhp6Wo2gfyDxoBpz8j3693RkGuc4Js=',NULL,1,'admin','Library','Admin','admin@openshelf.local',1,1,'2026-10-11 17:52:39.370339'),
(7,'pbkdf2_sha256$1500000$sgOGTWmjFbdUREN9CORhtl$0x1R78xY7xlJFZDleRNqwCeF6rgiH/EnF1/SFXZDmTQ=','2026-10-11 17:52:57.742756',0,'reader','Ayesha','Karim','ayesha@example.com',0,1,'2026-10-11 17:52:39.739767'),
(8,'pbkdf2_sha256$1500000$SypAMC30B1shSpY1GLFBCw$JH86xMfB1+X62z8V1vbkTiXnNdyBHQXacfnIDY5LtNE=',NULL,0,'sadia','Sadia','Islam','sadia@example.com',0,1,'2026-10-11 17:52:40.073303'),
(9,'pbkdf2_sha256$1500000$bTsOSO7rqzEaC8rxcWjK2u$vB8YtPSaAg0FuaVnMhXGgf3xmQsJ1nLHAoz/AIXz87c=',NULL,0,'tanvir','Tanvir','Hasan','tanvir@example.com',0,1,'2026-10-11 17:52:40.408481');
/*!40000 ALTER TABLE `auth_user` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `auth_user_groups`
--

DROP TABLE IF EXISTS `auth_user_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_groups` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`),
  CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_groups`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `auth_user_groups` WRITE;
/*!40000 ALTER TABLE `auth_user_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user_groups` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `auth_user_user_permissions`
--

DROP TABLE IF EXISTS `auth_user_user_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_user_permissions`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `auth_user_user_permissions` WRITE;
/*!40000 ALTER TABLE `auth_user_user_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user_user_permissions` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `django_admin_log`
--

DROP TABLE IF EXISTS `django_admin_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) unsigned NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_admin_log`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `django_admin_log` WRITE;
/*!40000 ALTER TABLE `django_admin_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `django_admin_log` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `django_content_type`
--

DROP TABLE IF EXISTS `django_content_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_content_type`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `django_content_type` WRITE;
/*!40000 ALTER TABLE `django_content_type` DISABLE KEYS */;
INSERT INTO `django_content_type` VALUES
(1,'admin','logentry'),
(2,'auth','group'),
(3,'auth','permission'),
(4,'auth','user'),
(5,'contenttypes','contenttype'),
(7,'library','book'),
(8,'library','borrowrecord'),
(9,'library','category'),
(10,'library','memberprofile'),
(6,'sessions','session');
/*!40000 ALTER TABLE `django_content_type` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `django_migrations`
--

DROP TABLE IF EXISTS `django_migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_migrations`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `django_migrations` WRITE;
/*!40000 ALTER TABLE `django_migrations` DISABLE KEYS */;
INSERT INTO `django_migrations` VALUES
(1,'contenttypes','0001_initial','2026-10-11 17:50:02.327209'),
(2,'auth','0001_initial','2026-10-11 17:50:02.440283'),
(3,'admin','0001_initial','2026-10-11 17:50:02.466212'),
(4,'admin','0002_logentry_remove_auto_add','2026-10-11 17:50:02.471667'),
(5,'admin','0003_logentry_add_action_flag_choices','2026-10-11 17:50:02.477626'),
(6,'contenttypes','0002_remove_content_type_name','2026-10-11 17:50:02.500814'),
(7,'auth','0002_alter_permission_name_max_length','2026-10-11 17:50:02.514279'),
(8,'auth','0003_alter_user_email_max_length','2026-10-11 17:50:02.523285'),
(9,'auth','0004_alter_user_username_opts','2026-10-11 17:50:02.527907'),
(10,'auth','0005_alter_user_last_login_null','2026-10-11 17:50:02.540092'),
(11,'auth','0006_require_contenttypes_0002','2026-10-11 17:50:02.541035'),
(12,'auth','0007_alter_validators_add_error_messages','2026-10-11 17:50:02.546056'),
(13,'auth','0008_alter_user_username_max_length','2026-10-11 17:50:02.558335'),
(14,'auth','0009_alter_user_last_name_max_length','2026-10-11 17:50:02.566268'),
(15,'auth','0010_alter_group_name_max_length','2026-10-11 17:50:02.575517'),
(16,'auth','0011_update_proxy_permissions','2026-10-11 17:50:02.582653'),
(17,'auth','0012_alter_user_first_name_max_length','2026-10-11 17:50:02.590465'),
(18,'sessions','0001_initial','2026-10-11 17:50:02.598842'),
(19,'library','0001_initial','2026-10-11 17:50:30.836404');
/*!40000 ALTER TABLE `django_migrations` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `django_session`
--

DROP TABLE IF EXISTS `django_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_session`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `django_session` WRITE;
/*!40000 ALTER TABLE `django_session` DISABLE KEYS */;
INSERT INTO `django_session` VALUES
('aay5kbja4qpjk8o18ffjqul42fosc930','.eJxVjEEOgjAQRe_StWkGaYbWpXvPQKb9g0VNSSisiHdXEha6_e-9v5le1iX3a9W5H2EupjGn3y1KemrZAR5S7pNNU1nmMdpdsQet9jZBX9fD_TvIUvO31gj2GkhiSxx8ICIooxkEHYjS4DwjOD2jDUBgEGvHgIrzSQdn3h_6SzjW:1xFxhz:j4SXjC11yssWw97DuOHtYM8rfULPbzIDh605MItSzYw','2026-10-25 17:51:39.020678'),
('juckusateklf2zk6fbury5w559ar2v1m','.eJxVjMsOwiAQRf-FtSG8AtSle7-BDDODVA0kpV0Z_12bdKHbe865L5FgW2vaBi9pJnEWQZx-twz44LYDukO7dYm9rcuc5a7Igw557cTPy-H-HVQY9VsXDkFHH9CqQGyLMQAYfFYYI3uttYsFddZUEEzEKRfnLCk0bCckUOL9AfLxOIw:1xFxjF:xrZ_AMxwRxh4mhV1GXsoXdEINol3jR6P3rv1caxoH4M','2026-10-25 17:52:57.744304'),
('qgn5mqyy5kq62u07lvzlck6qtvjwwcgh','.eJxVjDsOwyAQBe9CHSEMu2BSpvcZrIWF4CQCyZ8qyt1jSy6Sdmbee4uRtrWM25LmcWJxFVpcflmg-Ez1EPygem8ytrrOU5BHIk-7yKFxet3O9u-g0FL2dXC2D75TkKOx2oDpNBOgdZl8jL3BbBASMmsENJ4CMllvnVIRYGfi8wXHGjbm:1xFxhS:QE5Jxr2j0IzlOcsvdvco0li-oHz411wyrQmwACdGsqE','2026-10-25 17:51:06.828948'),
('ycg9qdvwjj9yswtv2pzwetmzalvpeff1','.eJxVjMsOgyAUBf-FdUO4ogG67L7fQLgPi20DiejK9N-riYt2e2bmbCqmdclxbTLHidVVDeryu2Gil5QD8DOVR9VUyzJPqA9Fn7Tpe2V530737yCnlvc6-J4IWByLd4TBGRJPPLINPnkcLYAENkk6u2O0YAzYzhkB44fQo_p8AQyXODM:1xFxiw:UV3o15G3o9yTMf-bxIxfkZs9U_Vemfo_KwoiVSwH4nY','2026-10-25 17:52:38.389825');
/*!40000 ALTER TABLE `django_session` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `library_book`
--

DROP TABLE IF EXISTS `library_book`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `library_book` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `author` varchar(255) NOT NULL,
  `isbn` varchar(17) NOT NULL,
  `publisher` varchar(255) NOT NULL,
  `published_year` int(10) unsigned DEFAULT NULL CHECK (`published_year` >= 0),
  `edition` varchar(50) NOT NULL,
  `pages` int(10) unsigned DEFAULT NULL CHECK (`pages` >= 0),
  `language` varchar(50) NOT NULL,
  `description` longtext NOT NULL,
  `cover` varchar(100) DEFAULT NULL,
  `total_copies` int(10) unsigned NOT NULL CHECK (`total_copies` >= 0),
  `available_copies` int(10) unsigned NOT NULL CHECK (`available_copies` >= 0),
  `created_at` datetime(6) NOT NULL,
  `category_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `isbn` (`isbn`),
  KEY `library_book_category_id_c90a2d6d_fk_library_category_id` (`category_id`),
  CONSTRAINT `library_book_category_id_c90a2d6d_fk_library_category_id` FOREIGN KEY (`category_id`) REFERENCES `library_category` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=46 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `library_book`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `library_book` WRITE;
/*!40000 ALTER TABLE `library_book` DISABLE KEYS */;
INSERT INTO `library_book` VALUES
(24,'The Great Gatsby','F. Scott Fitzgerald','9780743273565','Scribner',1925,'',180,'English','Jay Gatsby\'s glittering parties hide a tragedy of love and the American Dream. Fitzgerald\'s portrait of the Jazz Age remains one of the great American novels.','',5,5,'2026-10-11 17:52:39.352270',13),
(25,'1984','George Orwell','9780451524935','Secker & Warburg',1949,'',328,'English','Winston Smith lives under the watchful eye of Big Brother in Oceania. Orwell\'s chilling vision of totalitarianism coined \'thoughtcrime\' and \'doublethink\'.','',4,3,'2026-10-11 17:52:39.352984',14),
(26,'To Kill a Mockingbird','Harper Lee','9780061120084','J.B. Lippincott & Co.',1960,'',281,'English','Through the eyes of Scout Finch, a small Alabama town confronts racial injustice as her father Atticus defends an innocent Black man in court.','',4,4,'2026-10-11 17:52:39.353635',13),
(27,'Pride and Prejudice','Jane Austen','9781503290563','T. Egerton',1813,'',432,'English','Elizabeth Bennet spars with the proud Mr Darcy in Austen\'s sparkling comedy of manners, marriage and misjudgment in Regency England.','',3,3,'2026-10-11 17:52:39.354946',13),
(28,'The Alchemist','Paulo Coelho','9780062315007','HarperOne',1988,'',208,'English','Santiago, an Andalusian shepherd, travels to Egypt in search of treasure and discovers his Personal Legend in Coelho\'s beloved fable about following your dreams.','',4,4,'2026-10-11 17:52:39.355522',13),
(29,'The Hobbit','J.R.R. Tolkien','9780547928227','George Allen & Unwin',1937,'',310,'English','Bilbo Baggins is swept from his cosy hole into a quest with thirteen dwarves and a wizard to reclaim treasure from the dragon Smaug.','',5,4,'2026-10-11 17:52:39.356169',15),
(30,'Harry Potter and the Sorcerer\'s Stone','J.K. Rowling','9780590353427','Scholastic',1997,'',309,'English','An orphaned boy discovers he is a wizard and enters Hogwarts, where friendship, courage and a hidden stone await. The book that started it all.','',4,4,'2026-10-11 17:52:39.356851',15),
(31,'The Da Vinci Code','Dan Brown','9780307474278','Doubleday',2003,'',454,'English','A murder in the Louvre sends symbologist Robert Langdon on a breathless trail through codes, secret societies and an ancient mystery.','',3,3,'2026-10-11 17:52:39.357505',16),
(32,'Murder on the Orient Express','Agatha Christie','9780062693662','Collins Crime Club',1934,'',256,'English','Snowbound aboard the Orient Express, Hercule Poirot must solve a stunning murder in Christie\'s most ingenious and famous puzzle.','',3,3,'2026-10-11 17:52:39.358135',16),
(33,'Sapiens: A Brief History of Humankind','Yuval Noah Harari','9780062316097','Harper',2011,'',443,'English','How did an insignificant ape come to rule the planet? Harari sweeps through 70,000 years of human history, from cognitive revolution to capitalism.','',4,4,'2026-10-11 17:52:39.358764',17),
(34,'A Brief History of Time','Stephen Hawking','9780553380163','Bantam',1988,'',256,'English','From the Big Bang to black holes, Hawking makes the deepest questions of cosmology — where did the universe come from, and will it end? — accessible to all.','',3,3,'2026-10-11 17:52:39.359375',18),
(35,'A Short History of Nearly Everything','Bill Bryson','9780767908184','Broadway Books',2003,'',544,'English','Bryson\'s witty quest to understand science takes readers from atoms to galaxies through the stories of the people who figured it all out.','',3,3,'2026-10-11 17:52:39.360734',18),
(36,'Clean Code','Robert C. Martin','9780132350884','Prentice Hall',2008,'',464,'English','Uncle Bob\'s handbook of agile software craftsmanship — how to write code that is readable, maintainable and a pleasure to work with.','',3,2,'2026-10-11 17:52:39.361349',19),
(37,'The Pragmatic Programmer','Andrew Hunt & David Thomas','9780135957059','Addison-Wesley',1999,'',352,'English','Timeless, practical advice for developers: DRY, orthogonality, tracer bullets and the broken-window theory of software quality.','',2,2,'2026-10-11 17:52:39.361969',19),
(38,'Python Crash Course','Eric Matthes','9781593279288','No Starch Press',2019,'',544,'English','A fast-paced, hands-on introduction to Python programming with exercises and real projects — from games to data visualisation.','',3,3,'2026-10-11 17:52:39.362612',19),
(39,'Atomic Habits','James Clear','9780735211292','Avery',2018,'',320,'English','Tiny changes, remarkable results. Clear shows how small habits compound into extraordinary outcomes, with a practical system for building good ones.','',4,4,'2026-10-11 17:52:39.363485',21),
(40,'Rich Dad Poor Dad','Robert T. Kiyosaki','9781612680194','Plata Publishing',1997,'',336,'English','Two fathers, two mindsets about money. Kiyosaki\'s bestseller challenges how we think about assets, liabilities and financial education.','',2,2,'2026-10-11 17:52:39.364336',20),
(41,'Gitanjali','Rabindranath Tagore','9788175993059','Manik Bandopadhyay',1910,'',157,'English','Tagore\'s luminous song offerings, in his own English translation, earned him the 1913 Nobel Prize in Literature — the first for a non-European.','',3,3,'2026-10-11 17:52:39.365254',22),
(42,'Shesher Kobita','Rabindranath Tagore','9788175251948','Indian Associated Publishing',1929,'',208,'English','Tagore\'s lyrical \'Farewell Song\' — a witty, melancholy romance between Amit Ray and Labanya that meditates on love, poetry and convention.','',2,2,'2026-10-11 17:52:39.366841',23),
(43,'Pather Panchali','Bibhutibhushan Bandyopadhyay','9788172153822','Ranjan Prakashalaya',1929,'',288,'English','The \'Song of the Road\' — Apu and Durga\'s childhood in a rural Bengali village, a tender classic later immortalised in Satyajit Ray\'s film.','',2,2,'2026-10-11 17:52:39.367715',23),
(44,'Nondito Noroke','Humayun Ahmed','9789840045722','Annya Prakash',1972,'',140,'English','Humayun Ahmed\'s debut novel — a gentle yet piercing story of a middle-class Dhaka family living in the shadow of a daughter lost to mental illness.','',3,2,'2026-10-11 17:52:39.368719',23),
(45,'The Little Prince','Antoine de Saint-Exupéry','9780156012195','Reynal & Hitchcock',1943,'',96,'English','A stranded pilot meets a prince from a tiny asteroid who teaches him what is essential is invisible to the eye. A fable for children and grown-ups alike.','',4,4,'2026-10-11 17:52:39.369611',24);
/*!40000 ALTER TABLE `library_book` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `library_borrowrecord`
--

DROP TABLE IF EXISTS `library_borrowrecord`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `library_borrowrecord` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `issued_on` datetime(6) NOT NULL,
  `due_date` date NOT NULL,
  `returned_on` date DEFAULT NULL,
  `fine_amount` decimal(8,2) NOT NULL,
  `fine_paid` tinyint(1) NOT NULL,
  `book_id` bigint(20) NOT NULL,
  `member_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `library_borrowrecord_book_id_f63b7809_fk_library_book_id` (`book_id`),
  KEY `library_borrowrecord_member_id_70b6ceaa_fk_auth_user_id` (`member_id`),
  KEY `library_bor_returne_107b18_idx` (`returned_on`),
  KEY `library_bor_due_dat_0e2d9f_idx` (`due_date`),
  CONSTRAINT `library_borrowrecord_book_id_f63b7809_fk_library_book_id` FOREIGN KEY (`book_id`) REFERENCES `library_book` (`id`),
  CONSTRAINT `library_borrowrecord_member_id_70b6ceaa_fk_auth_user_id` FOREIGN KEY (`member_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `library_borrowrecord`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `library_borrowrecord` WRITE;
/*!40000 ALTER TABLE `library_borrowrecord` DISABLE KEYS */;
INSERT INTO `library_borrowrecord` VALUES
(10,'2026-10-02 17:52:40.747516','2026-10-16',NULL,0.00,1,36,7),
(11,'2026-09-21 17:52:40.749486','2026-10-05',NULL,0.00,1,25,7),
(12,'2026-09-01 17:52:40.750744','2026-09-15','2026-09-25',100.00,0,33,7),
(13,'2026-09-10 17:52:40.752034','2026-09-24','2026-09-22',0.00,1,39,7),
(14,'2026-10-06 17:52:40.753221','2026-10-20',NULL,0.00,1,29,8),
(15,'2026-09-21 17:52:40.754398','2026-10-05','2026-10-04',0.00,1,41,8),
(16,'2026-09-29 17:52:40.755602','2026-10-13',NULL,0.00,1,44,9),
(17,'2026-09-09 17:52:40.757421','2026-09-23','2026-09-25',20.00,1,31,9);
/*!40000 ALTER TABLE `library_borrowrecord` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `library_category`
--

DROP TABLE IF EXISTS `library_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `library_category` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `description` longtext NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `library_category`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `library_category` WRITE;
/*!40000 ALTER TABLE `library_category` DISABLE KEYS */;
INSERT INTO `library_category` VALUES
(13,'Fiction','Classic and contemporary literary fiction.'),
(14,'Science Fiction','Journeys to the future, space and beyond.'),
(15,'Fantasy','Magic, myth and imagined worlds.'),
(16,'Mystery & Thriller','Whodunits, detectives and page-turning suspense.'),
(17,'History','People and events that shaped our world.'),
(18,'Science & Technology','Big ideas explained clearly.'),
(19,'Programming','Software craft, code and computer science.'),
(20,'Business','Money, markets and management.'),
(21,'Self Development','Habits, thinking and personal growth.'),
(22,'Poetry','Verse from every corner of the world.'),
(23,'Bangladeshi Literature','Beloved works of Bengali letters.'),
(24,'Children','Stories for the youngest readers.');
/*!40000 ALTER TABLE `library_category` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `library_memberprofile`
--

DROP TABLE IF EXISTS `library_memberprofile`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `library_memberprofile` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `membership_id` varchar(20) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `address` longtext NOT NULL,
  `user_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `membership_id` (`membership_id`),
  UNIQUE KEY `user_id` (`user_id`),
  CONSTRAINT `library_memberprofile_user_id_798e1b6d_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `library_memberprofile`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `library_memberprofile` WRITE;
/*!40000 ALTER TABLE `library_memberprofile` DISABLE KEYS */;
INSERT INTO `library_memberprofile` VALUES
(6,'LIB-06A2E4','01700-000001','Central Library, Dhaka',6),
(7,'LIB-F3B8B6','01711-234567','House 12, Road 5, Dhanmondi, Dhaka',7),
(8,'LIB-A1785B','01812-345678','Flat 4B, Uttara Sector 7, Dhaka',8),
(9,'LIB-997F09','01913-456789','Block C, Mirpur 10, Dhaka',9);
/*!40000 ALTER TABLE `library_memberprofile` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Dumping routines for database 'library_db'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2026-10-11 17:55:37
