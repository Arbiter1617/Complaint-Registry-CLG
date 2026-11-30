-- MariaDB dump 10.19  Distrib 10.4.28-MariaDB, for Linux (x86_64)
--
-- Host: localhost    Database: hostel_complaints
-- ------------------------------------------------------
-- Server version	10.4.28-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `hostel_complaints`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `hostel_complaints` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;

USE `hostel_complaints`;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `categories` (
  `category_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(80) NOT NULL,
  `scope` enum('global','room') NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`category_id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'Water / Plumbing','room',1),(2,'Electrical','room',1),(3,'Internet / Wi-Fi','global',1),(4,'Mess / Food','global',1),(5,'Cleanliness','global',1),(6,'Noise','global',1);
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `complaint_proofs`
--

DROP TABLE IF EXISTS `complaint_proofs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `complaint_proofs` (
  `proof_id` int(11) NOT NULL AUTO_INCREMENT,
  `complaint_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `file_name` varchar(100) NOT NULL,
  `uploaded_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`proof_id`),
  UNIQUE KEY `file_name` (`file_name`),
  KEY `user_id` (`user_id`),
  KEY `fk_proofs_complaint` (`complaint_id`),
  CONSTRAINT `complaint_proofs_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `fk_proofs_complaint` FOREIGN KEY (`complaint_id`) REFERENCES `complaints` (`complaint_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `complaint_proofs`
--

LOCK TABLES `complaint_proofs` WRITE;
/*!40000 ALTER TABLE `complaint_proofs` DISABLE KEYS */;
/*!40000 ALTER TABLE `complaint_proofs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `complaint_supporters`
--

DROP TABLE IF EXISTS `complaint_supporters`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `complaint_supporters` (
  `complaint_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`complaint_id`,`user_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `complaint_supporters_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `fk_supporters_complaint` FOREIGN KEY (`complaint_id`) REFERENCES `complaints` (`complaint_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `complaint_supporters`
--

LOCK TABLES `complaint_supporters` WRITE;
/*!40000 ALTER TABLE `complaint_supporters` DISABLE KEYS */;
INSERT INTO `complaint_supporters` VALUES (1,2,'2026-11-30 10:49:48'),(2,2,'2026-11-30 10:49:48'),(3,1,'2026-11-30 10:49:48'),(5,2,'2026-11-30 10:49:48'),(6,1,'2026-11-30 10:49:48');
/*!40000 ALTER TABLE `complaint_supporters` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `complaint_updates`
--

DROP TABLE IF EXISTS `complaint_updates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `complaint_updates` (
  `update_id` int(11) NOT NULL AUTO_INCREMENT,
  `complaint_id` int(11) NOT NULL,
  `changed_by` int(11) NOT NULL,
  `old_status` enum('unresolved','in_progress','finished') DEFAULT NULL,
  `new_status` enum('unresolved','in_progress','finished') NOT NULL,
  `message` varchar(500) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`update_id`),
  KEY `changed_by` (`changed_by`),
  KEY `fk_updates_complaint` (`complaint_id`),
  CONSTRAINT `complaint_updates_ibfk_2` FOREIGN KEY (`changed_by`) REFERENCES `users` (`user_id`),
  CONSTRAINT `fk_updates_complaint` FOREIGN KEY (`complaint_id`) REFERENCES `complaints` (`complaint_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `complaint_updates`
--

LOCK TABLES `complaint_updates` WRITE;
/*!40000 ALTER TABLE `complaint_updates` DISABLE KEYS */;
INSERT INTO `complaint_updates` VALUES (1,1,1,NULL,'unresolved','Complaint created','2026-11-30 10:49:48'),(2,2,1,NULL,'in_progress','Complaint created','2026-11-30 10:49:48'),(3,3,2,NULL,'finished','Complaint created','2026-11-30 10:49:48'),(4,4,2,NULL,'unresolved','Complaint created','2026-11-30 10:49:48'),(5,5,1,NULL,'in_progress','Complaint created','2026-11-30 10:49:48'),(6,6,2,NULL,'finished','Complaint created','2026-11-30 10:49:48'),(7,2,2,'unresolved','in_progress','Maintenance team has picked this up.','2026-11-30 10:49:48'),(8,3,2,'unresolved','finished','Maintenance team has picked this up.','2026-11-30 10:49:48'),(9,5,2,'unresolved','in_progress','Maintenance team has picked this up.','2026-11-30 10:49:48'),(10,6,2,'unresolved','finished','Maintenance team has picked this up.','2026-11-30 10:49:48');
/*!40000 ALTER TABLE `complaint_updates` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `complaints`
--

DROP TABLE IF EXISTS `complaints`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `complaints` (
  `complaint_id` int(11) NOT NULL AUTO_INCREMENT,
  `hostel_id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `room_no` varchar(10) DEFAULT NULL,
  `title` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `status` enum('unresolved','in_progress','finished') NOT NULL DEFAULT 'unresolved',
  `priority_override` enum('low','mid','high') DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `finished_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`complaint_id`),
  KEY `hostel_id` (`hostel_id`),
  KEY `category_id` (`category_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `complaints_ibfk_1` FOREIGN KEY (`hostel_id`) REFERENCES `hostels` (`hostel_id`),
  CONSTRAINT `complaints_ibfk_2` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`),
  CONSTRAINT `complaints_ibfk_3` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `complaints`
--

LOCK TABLES `complaints` WRITE;
/*!40000 ALTER TABLE `complaints` DISABLE KEYS */;
INSERT INTO `complaints` VALUES (1,1,1,1,'312','Water leakage in Room 312','Ceiling pipe leaks whenever the floor above uses water.','unresolved',NULL,'2026-11-28 10:49:48',NULL,NULL),(2,1,4,1,NULL,'Mess food quality concern','Rice and dal served cold for the past week.','in_progress',NULL,'2026-11-30 05:49:48',NULL,NULL),(3,2,3,2,NULL,'Wi-Fi not working - Block B','No connectivity on the 2nd floor since Monday.','finished',NULL,'2026-11-26 10:49:48',NULL,NULL),(4,2,6,2,NULL,'Noise complaint - night hours','Loud music after midnight in the common room.','unresolved',NULL,'2026-11-23 10:49:48',NULL,NULL),(5,1,2,1,'312','Ceiling fan regulator not working','Regulator stuck at max speed and sparks.','in_progress',NULL,'2026-11-09 10:49:48',NULL,NULL),(6,2,5,2,NULL,'Cleanliness issue - common washroom','Washroom not cleaned for three days.','finished',NULL,'2026-09-30 10:49:48',NULL,NULL);
/*!40000 ALTER TABLE `complaints` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER check_complaint_validity
BEFORE INSERT ON complaints
FOR EACH ROW
BEGIN
  DECLARE cat_scope VARCHAR(10);
  SELECT scope INTO cat_scope FROM categories WHERE category_id = NEW.category_id;

  IF cat_scope = 'room' AND (NEW.room_no IS NULL OR NEW.room_no = '') THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Room number is required for room-level complaints';
  END IF;

  IF NOT EXISTS (SELECT 1 FROM hostel_categories
                 WHERE hostel_id = NEW.hostel_id AND category_id = NEW.category_id) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'This hostel does not offer that category';
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER create_log
AFTER INSERT ON complaints
FOR EACH ROW
BEGIN
  INSERT INTO complaint_updates (complaint_id, changed_by, old_status, new_status, message)
  VALUES (NEW.complaint_id, NEW.user_id, NULL, NEW.status, 'Complaint created');
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER set_finish_time
BEFORE UPDATE ON complaints
FOR EACH ROW
BEGIN
  IF NEW.status = 'finished' AND OLD.status <> 'finished' THEN
    SET NEW.finished_at = CURRENT_TIMESTAMP;
  ELSEIF NEW.status <> 'finished' AND OLD.status = 'finished' THEN
    SET NEW.finished_at = NULL;
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `emergency_contacts`
--

DROP TABLE IF EXISTS `emergency_contacts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `emergency_contacts` (
  `contact_id` int(11) NOT NULL AUTO_INCREMENT,
  `hostel_id` int(11) DEFAULT NULL,
  `label` varchar(100) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `verified_on` date DEFAULT NULL,
  PRIMARY KEY (`contact_id`),
  KEY `hostel_id` (`hostel_id`),
  CONSTRAINT `emergency_contacts_ibfk_1` FOREIGN KEY (`hostel_id`) REFERENCES `hostels` (`hostel_id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emergency_contacts`
--

LOCK TABLES `emergency_contacts` WRITE;
/*!40000 ALTER TABLE `emergency_contacts` DISABLE KEYS */;
INSERT INTO `emergency_contacts` VALUES (1,NULL,'Campus Ambulance / Medical Emergency','+91 98765 43200','2026-11-30'),(2,NULL,'Campus Security Control Room','+91 98765 43201','2026-11-30'),(3,7,'Warden','+91 98765 43214','2026-11-30'),(4,5,'Warden','+91 98765 43210','2026-11-30'),(5,6,'Warden','+91 98765 43212','2026-11-30'),(6,4,'Warden','+91 98765 43208','2026-11-30'),(7,3,'Warden','+91 98765 43206','2026-11-30'),(8,1,'Warden','+91 98765 43202','2026-11-30'),(9,2,'Warden','+91 98765 43204','2026-11-30'),(10,7,'Day Caretaker','+91 98765 43215','2026-11-30'),(11,5,'Day Caretaker','+91 98765 43211','2026-11-30'),(12,6,'Day Caretaker','+91 98765 43213','2026-11-30'),(13,4,'Day Caretaker','+91 98765 43209','2026-11-30'),(14,3,'Day Caretaker','+91 98765 43207','2026-11-30'),(15,1,'Day Caretaker','+91 98765 43203','2026-11-30'),(16,2,'Day Caretaker','+91 98765 43205','2026-11-30');
/*!40000 ALTER TABLE `emergency_contacts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hostel_categories`
--

DROP TABLE IF EXISTS `hostel_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `hostel_categories` (
  `hostel_id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  PRIMARY KEY (`hostel_id`,`category_id`),
  KEY `category_id` (`category_id`),
  CONSTRAINT `hostel_categories_ibfk_1` FOREIGN KEY (`hostel_id`) REFERENCES `hostels` (`hostel_id`),
  CONSTRAINT `hostel_categories_ibfk_2` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hostel_categories`
--

LOCK TABLES `hostel_categories` WRITE;
/*!40000 ALTER TABLE `hostel_categories` DISABLE KEYS */;
INSERT INTO `hostel_categories` VALUES (1,1),(1,2),(1,3),(1,4),(1,5),(1,6),(2,1),(2,2),(2,3),(2,4),(2,5),(2,6),(3,1),(3,2),(3,3),(3,4),(3,5),(3,6),(4,1),(4,2),(4,3),(4,4),(4,5),(4,6),(5,1),(5,2),(5,3),(5,4),(5,5),(5,6),(6,1),(6,2),(6,3),(6,4),(6,5),(6,6),(7,1),(7,2),(7,3),(7,4),(7,5),(7,6);
/*!40000 ALTER TABLE `hostel_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hostels`
--

DROP TABLE IF EXISTS `hostels`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `hostels` (
  `hostel_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(80) NOT NULL,
  `code` varchar(10) NOT NULL,
  PRIMARY KEY (`hostel_id`),
  UNIQUE KEY `name` (`name`),
  UNIQUE KEY `code` (`code`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hostels`
--

LOCK TABLES `hostels` WRITE;
/*!40000 ALTER TABLE `hostels` DISABLE KEYS */;
INSERT INTO `hostels` VALUES (1,'Panini Block A','P1'),(2,'Panini Block B','P2'),(3,'Nagarjuna','N1'),(4,'Maa Saraswati','MS'),(5,'Aryabhatta','H3'),(6,'Vivekananda','H4'),(7,'Vasishtha','H1');
/*!40000 ALTER TABLE `hostels` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student_profiles`
--

DROP TABLE IF EXISTS `student_profiles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `student_profiles` (
  `user_id` int(11) NOT NULL,
  `roll_no` varchar(20) NOT NULL,
  `branch` varchar(50) DEFAULT NULL,
  `admission_year` smallint(6) DEFAULT NULL,
  `hostel_id` int(11) DEFAULT NULL,
  `room_no` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `roll_no` (`roll_no`),
  KEY `hostel_id` (`hostel_id`),
  CONSTRAINT `student_profiles_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `student_profiles_ibfk_2` FOREIGN KEY (`hostel_id`) REFERENCES `hostels` (`hostel_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student_profiles`
--

LOCK TABLES `student_profiles` WRITE;
/*!40000 ALTER TABLE `student_profiles` DISABLE KEYS */;
INSERT INTO `student_profiles` VALUES (1,'25BCS001','Computer Science',2025,1,'312'),(2,'25BCS002','Computer Science',2025,2,'204'),(3,'25BCS003','Computer Science',2025,2,'204'),(17,'24BCS008','Computer Science',2024,4,'I301'),(18,'24BCS047','Computer Science',2024,7,'I204'),(19,'24BCS063','Computer Science',2024,2,'F102'),(20,'24BCS154','Computer Science',2024,4,'A102'),(21,'23BCS231','Computer Science',2023,4,'G401'),(22,'25BCS004','Computer Science',2025,5,'C203'),(23,'25BCS005','Computer Science',2025,6,'I402'),(24,'25BCS007','Computer Science',2025,6,'E303'),(25,'25BCS008','Computer Science',2025,7,'A402'),(26,'25BCS009','Computer Science',2025,4,'F104'),(27,'25BCS010','Computer Science',2025,2,'E204'),(28,'25BCS011','Computer Science',2025,7,'D404'),(29,'25BCS012','Computer Science',2025,3,'I402'),(30,'25BCS013','Computer Science',2025,7,'C202'),(31,'25BCS014','Computer Science',2025,6,'D202'),(32,'25BCS015','Computer Science',2025,3,'H303'),(33,'25BCS016','Computer Science',2025,7,'C203'),(34,'25BCS017','Computer Science',2025,6,'C103'),(35,'25BCS018','Computer Science',2025,7,'I104'),(36,'25BCS019','Computer Science',2025,6,'E202'),(37,'25BCS020','Computer Science',2025,4,'G103'),(38,'25BCS021','Computer Science',2025,1,'E401'),(39,'25BCS022','Computer Science',2025,2,'C103'),(40,'25BCS024','Computer Science',2025,5,'H201'),(41,'25BCS025','Computer Science',2025,1,'F403'),(42,'25BCS026','Computer Science',2025,1,'B301'),(43,'25BCS027','Computer Science',2025,5,'A202'),(44,'25BCS028','Computer Science',2025,3,'H201'),(45,'25BCS029','Computer Science',2025,2,'G103'),(46,'25BCS030','Computer Science',2025,4,'A403'),(47,'25BCS031','Computer Science',2025,5,'D201'),(48,'25BCS032','Computer Science',2025,2,'E102'),(49,'25BCS033','Computer Science',2025,2,'B102'),(50,'25BCS034','Computer Science',2025,1,'A304'),(51,'25BCS035','Computer Science',2025,5,'B303'),(52,'25BCS036','Computer Science',2025,4,'E404'),(53,'25BCS037','Computer Science',2025,7,'A104'),(54,'25BCS038','Computer Science',2025,5,'I402'),(55,'25BCS039','Computer Science',2025,4,'C103'),(56,'25BCS040','Computer Science',2025,4,'I402'),(57,'25BCS041','Computer Science',2025,6,'G101'),(58,'25BCS042','Computer Science',2025,6,'I402'),(59,'25BCS044','Computer Science',2025,2,'G201'),(60,'25BCS046','Computer Science',2025,3,'F203'),(61,'25BCS047','Computer Science',2025,1,'F102'),(62,'25BCS048','Computer Science',2025,3,'D303'),(63,'25BCS049','Computer Science',2025,3,'B301'),(64,'25BCS050','Computer Science',2025,4,'G401'),(65,'25BCS051','Computer Science',2025,1,'E203'),(66,'25BCS052','Computer Science',2025,5,'I402'),(67,'25BCS053','Computer Science',2025,4,'E402'),(68,'25BCS054','Computer Science',2025,5,'A103'),(69,'25BCS055','Computer Science',2025,7,'C302'),(70,'25BCS056','Computer Science',2025,7,'I103'),(71,'25BCS057','Computer Science',2025,4,'G104'),(72,'25BCS058','Computer Science',2025,4,'D104'),(73,'25BCS059','Computer Science',2025,6,'A102'),(74,'25BCS060','Computer Science',2025,5,'E101'),(75,'25BCS061','Computer Science',2025,1,'F402'),(76,'25BCS062','Computer Science',2025,1,'H203'),(77,'25BCS063','Computer Science',2025,5,'E102'),(78,'25BCS064','Computer Science',2025,1,'D201'),(79,'25BCS065','Computer Science',2025,2,'G202'),(80,'25BCS066','Computer Science',2025,5,'C201'),(81,'25BCS067','Computer Science',2025,6,'H102'),(82,'25BCS068','Computer Science',2025,7,'B301'),(83,'25BCS069','Computer Science',2025,1,'B302'),(84,'25BCS071','Computer Science',2025,5,'E202'),(85,'25BCS072','Computer Science',2025,5,'B204'),(86,'25BCS073','Computer Science',2025,6,'D403'),(87,'25BCS074','Computer Science',2025,6,'I102'),(88,'25BCS075','Computer Science',2025,2,'H102'),(89,'25BCS076','Computer Science',2025,4,'I303'),(90,'25BCS077','Computer Science',2025,5,'F202'),(91,'25BCS078','Computer Science',2025,4,'C404'),(92,'25BCS079','Computer Science',2025,7,'A102'),(93,'25BCS080','Computer Science',2025,5,'I103'),(94,'25BCS081','Computer Science',2025,3,'H401'),(95,'25BCS082','Computer Science',2025,7,'I201'),(96,'25BCS083','Computer Science',2025,7,'F101'),(97,'25BCS084','Computer Science',2025,6,'H202'),(98,'25BCS085','Computer Science',2025,3,'B204'),(99,'25BCS086','Computer Science',2025,6,'C201'),(100,'25BCS087','Computer Science',2025,4,'F203'),(101,'25BCS088','Computer Science',2025,1,'D301'),(102,'25BCS089','Computer Science',2025,6,'F303'),(103,'25BCS090','Computer Science',2025,6,'B404'),(104,'25BCS091','Computer Science',2025,7,'B302'),(105,'25BCS092','Computer Science',2025,2,'A103'),(106,'25BCS093','Computer Science',2025,7,'F404'),(107,'25BCS094','Computer Science',2025,3,'C404'),(108,'25BCS095','Computer Science',2025,2,'I202'),(109,'25BCS096','Computer Science',2025,5,'E103'),(110,'25BCS097','Computer Science',2025,3,'E301'),(111,'25BCS098','Computer Science',2025,3,'E204'),(112,'25BCS099','Computer Science',2025,2,'F204'),(113,'25BCS100','Computer Science',2025,4,'H102'),(114,'25BCS101','Computer Science',2025,6,'B302'),(115,'25BCS102','Computer Science',2025,6,'G203'),(116,'25BCS103','Computer Science',2025,4,'G202'),(117,'25BCS104','Computer Science',2025,3,'E103'),(118,'25BCS105','Computer Science',2025,4,'D103'),(119,'25BCS106','Computer Science',2025,6,'I402'),(120,'25BCS107','Computer Science',2025,3,'B303'),(121,'25BCS108','Computer Science',2025,1,'C303'),(122,'25BCS109','Computer Science',2025,7,'B201'),(123,'25BCS110','Computer Science',2025,5,'A304'),(124,'25BCS111','Computer Science',2025,5,'I202'),(125,'25BCS112','Computer Science',2025,2,'I402'),(126,'25BCS113','Computer Science',2025,6,'D301'),(127,'25BCS114','Computer Science',2025,2,'F403'),(128,'25BCS115','Computer Science',2025,2,'H303'),(129,'25BCS116','Computer Science',2025,4,'D104'),(130,'25BCS117','Computer Science',2025,1,'B101'),(131,'25BCS118','Computer Science',2025,7,'C301'),(132,'25BCS119','Computer Science',2025,3,'C103'),(133,'25BCS120','Computer Science',2025,1,'E202'),(134,'25BCS121','Computer Science',2025,2,'B203'),(135,'25BCS122','Computer Science',2025,1,'D404'),(136,'25BCS123','Computer Science',2025,3,'H401'),(137,'25BCS124','Computer Science',2025,3,'A303'),(138,'25BCS125','Computer Science',2025,7,'C401'),(139,'25BCS126','Computer Science',2025,2,'C101'),(140,'25BCS127','Computer Science',2025,6,'G404'),(141,'25BCS128','Computer Science',2025,3,'A301'),(142,'25BCS129','Computer Science',2025,1,'G303'),(143,'25BCS130','Computer Science',2025,2,'H401'),(144,'25BCS131','Computer Science',2025,7,'F102'),(145,'25BCS132','Computer Science',2025,1,'C204'),(146,'25BCS133','Computer Science',2025,4,'I103'),(147,'25BCS134','Computer Science',2025,6,'E403'),(148,'25BCS135','Computer Science',2025,6,'I202'),(149,'25BCS136','Computer Science',2025,5,'E202'),(150,'25BCS137','Computer Science',2025,5,'F102'),(151,'25BCS138','Computer Science',2025,4,'G301'),(152,'25BCS139','Computer Science',2025,6,'C101'),(153,'25BCS140','Computer Science',2025,6,'B303'),(154,'25BCS142','Computer Science',2025,1,'H202'),(155,'25BCS143','Computer Science',2025,1,'C102'),(156,'25BCS144','Computer Science',2025,5,'H404'),(157,'25BCS145','Computer Science',2025,2,'I404'),(158,'25BCS146','Computer Science',2025,3,'B204'),(159,'25BCS147','Computer Science',2025,6,'G201'),(160,'25BCS148','Computer Science',2025,2,'H204'),(161,'25BCS149','Computer Science',2025,4,'E101'),(162,'25BCS150','Computer Science',2025,6,'G103');
/*!40000 ALTER TABLE `student_profiles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_roles`
--

DROP TABLE IF EXISTS `user_roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `user_roles` (
  `user_role_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `role` enum('student','professor','teacher','dsa','caretaker','warden','admin') NOT NULL,
  `hostel_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`user_role_id`),
  KEY `user_id` (`user_id`),
  KEY `hostel_id` (`hostel_id`),
  CONSTRAINT `user_roles_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `user_roles_ibfk_2` FOREIGN KEY (`hostel_id`) REFERENCES `hostels` (`hostel_id`)
) ENGINE=InnoDB AUTO_INCREMENT=180 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_roles`
--

LOCK TABLES `user_roles` WRITE;
/*!40000 ALTER TABLE `user_roles` DISABLE KEYS */;
INSERT INTO `user_roles` VALUES (1,1,'student',1),(2,3,'student',2),(3,10,'caretaker',7),(4,9,'caretaker',7),(5,4,'warden',7),(6,12,'caretaker',5),(7,11,'caretaker',5),(8,5,'warden',5),(9,14,'caretaker',6),(10,13,'caretaker',6),(11,6,'warden',6),(12,16,'caretaker',4),(13,8,'warden',4),(14,7,'warden',3),(15,15,'caretaker',1),(16,6,'warden',1),(17,15,'caretaker',2),(18,6,'warden',2),(34,17,'student',4),(35,18,'student',7),(36,19,'student',2),(37,20,'student',4),(38,21,'student',4),(39,22,'student',5),(40,23,'student',6),(41,24,'student',6),(42,25,'student',7),(43,26,'student',4),(44,27,'student',2),(45,28,'student',7),(46,29,'student',3),(47,30,'student',7),(48,31,'student',6),(49,32,'student',3),(50,33,'student',7),(51,34,'student',6),(52,35,'student',7),(53,36,'student',6),(54,37,'student',4),(55,38,'student',1),(56,39,'student',2),(57,40,'student',5),(58,41,'student',1),(59,42,'student',1),(60,43,'student',5),(61,44,'student',3),(62,45,'student',2),(63,46,'student',4),(64,47,'student',5),(65,48,'student',2),(66,49,'student',2),(67,50,'student',1),(68,51,'student',5),(69,52,'student',4),(70,53,'student',7),(71,54,'student',5),(72,55,'student',4),(73,56,'student',4),(74,57,'student',6),(75,58,'student',6),(76,59,'student',2),(77,60,'student',3),(78,61,'student',1),(79,62,'student',3),(80,63,'student',3),(81,64,'student',4),(82,65,'student',1),(83,66,'student',5),(84,67,'student',4),(85,68,'student',5),(86,69,'student',7),(87,70,'student',7),(88,71,'student',4),(89,72,'student',4),(90,73,'student',6),(91,74,'student',5),(92,75,'student',1),(93,76,'student',1),(94,77,'student',5),(95,78,'student',1),(96,79,'student',2),(97,80,'student',5),(98,81,'student',6),(99,82,'student',7),(100,83,'student',1),(101,84,'student',5),(102,85,'student',5),(103,86,'student',6),(104,87,'student',6),(105,88,'student',2),(106,89,'student',4),(107,90,'student',5),(108,91,'student',4),(109,92,'student',7),(110,93,'student',5),(111,94,'student',3),(112,95,'student',7),(113,96,'student',7),(114,97,'student',6),(115,98,'student',3),(116,99,'student',6),(117,100,'student',4),(118,101,'student',1),(119,102,'student',6),(120,103,'student',6),(121,104,'student',7),(122,105,'student',2),(123,106,'student',7),(124,107,'student',3),(125,108,'student',2),(126,109,'student',5),(127,110,'student',3),(128,111,'student',3),(129,112,'student',2),(130,113,'student',4),(131,114,'student',6),(132,115,'student',6),(133,116,'student',4),(134,117,'student',3),(135,118,'student',4),(136,119,'student',6),(137,120,'student',3),(138,121,'student',1),(139,122,'student',7),(140,123,'student',5),(141,124,'student',5),(142,125,'student',2),(143,126,'student',6),(144,127,'student',2),(145,128,'student',2),(146,129,'student',4),(147,130,'student',1),(148,131,'student',7),(149,132,'student',3),(150,133,'student',1),(151,134,'student',2),(152,135,'student',1),(153,136,'student',3),(154,137,'student',3),(155,138,'student',7),(156,139,'student',2),(157,140,'student',6),(158,141,'student',3),(159,142,'student',1),(160,143,'student',2),(161,144,'student',7),(162,145,'student',1),(163,146,'student',4),(164,147,'student',6),(165,148,'student',6),(166,149,'student',5),(167,150,'student',5),(168,151,'student',4),(169,152,'student',6),(170,153,'student',6),(171,154,'student',1),(172,155,'student',1),(173,156,'student',5),(174,157,'student',2),(175,158,'student',3),(176,159,'student',6),(177,160,'student',2),(178,161,'student',4),(179,162,'student',6);
/*!40000 ALTER TABLE `user_roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `user_id` int(11) NOT NULL AUTO_INCREMENT,
  `email` varchar(190) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `full_name` varchar(120) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=163 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'test@test.com','$2y$10$fCZCdYszo4k1Ecz3RUpNL.syhlWiT9up4Nv5oNR.ekaP30MFNL.ty','Test Student','9876543210',1),(2,'riya@test.com','$2y$10$fCZCdYszo4k1Ecz3RUpNL.syhlWiT9up4Nv5oNR.ekaP30MFNL.ty','Riya Sharma','9000000001',1),(3,'roomie@test.com','$2y$10$fCZCdYszo4k1Ecz3RUpNL.syhlWiT9up4Nv5oNR.ekaP30MFNL.ty','Roomie Patel','9000000002',1),(4,'gowthaman.s@example.com','$2y$10$wcdsZXjpK.hmv.pwWy7zW.EBHAHjOH4vgaAp4PNMrBIl06p7Bli5a','Dr. Gowthaman S',NULL,1),(5,'sachin.kumar@example.com','$2y$10$wcdsZXjpK.hmv.pwWy7zW.EBHAHjOH4vgaAp4PNMrBIl06p7Bli5a','Dr. Sachin Kumar',NULL,1),(6,'akshay.pandey@example.com','$2y$10$wcdsZXjpK.hmv.pwWy7zW.EBHAHjOH4vgaAp4PNMrBIl06p7Bli5a','Dr. Akshay Pandey',NULL,1),(7,'ponappa.k@example.com','$2y$10$wcdsZXjpK.hmv.pwWy7zW.EBHAHjOH4vgaAp4PNMrBIl06p7Bli5a','Dr. Ponappa K.',NULL,1),(8,'pushpa.raikwal@example.com','$2y$10$wcdsZXjpK.hmv.pwWy7zW.EBHAHjOH4vgaAp4PNMrBIl06p7Bli5a','Dr. Pushpa Raikwal',NULL,1),(9,'shyam.saini@example.com','$2y$10$wcdsZXjpK.hmv.pwWy7zW.EBHAHjOH4vgaAp4PNMrBIl06p7Bli5a','Shyam Saini',NULL,1),(10,'dina.nath.singh@example.com','$2y$10$wcdsZXjpK.hmv.pwWy7zW.EBHAHjOH4vgaAp4PNMrBIl06p7Bli5a','Dina Nath Singh',NULL,1),(11,'jayprakash.rinayat@example.com','$2y$10$wcdsZXjpK.hmv.pwWy7zW.EBHAHjOH4vgaAp4PNMrBIl06p7Bli5a','Jayprakash Rinayat',NULL,1),(12,'manoj.tiwari@example.com','$2y$10$wcdsZXjpK.hmv.pwWy7zW.EBHAHjOH4vgaAp4PNMrBIl06p7Bli5a','Manoj Tiwari',NULL,1),(13,'ashwini.garg@example.com','$2y$10$wcdsZXjpK.hmv.pwWy7zW.EBHAHjOH4vgaAp4PNMrBIl06p7Bli5a','Ashwini Garg',NULL,1),(14,'ramnivas.mishra@example.com','$2y$10$wcdsZXjpK.hmv.pwWy7zW.EBHAHjOH4vgaAp4PNMrBIl06p7Bli5a','Ramnivas Mishra',NULL,1),(15,'avinash.sharma@example.com','$2y$10$wcdsZXjpK.hmv.pwWy7zW.EBHAHjOH4vgaAp4PNMrBIl06p7Bli5a','Avinash Sharma',NULL,1),(16,'neha.jaitly@example.com','$2y$10$wcdsZXjpK.hmv.pwWy7zW.EBHAHjOH4vgaAp4PNMrBIl06p7Bli5a','Neha Jaitly',NULL,1),(17,'24bcs008@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Abhinay Singh',NULL,1),(18,'24bcs047@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Badveli Varshitha',NULL,1),(19,'24bcs063@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Bushipalle Tharun Reddy',NULL,1),(20,'24bcs154@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Mudavath Venu',NULL,1),(21,'23bcs231@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Shelke Sakshi Vishwas',NULL,1),(22,'25bcs004@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Aayush Kumawat',NULL,1),(23,'25bcs005@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Abhay Dhurve',NULL,1),(24,'25bcs007@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Abhiram Darbha',NULL,1),(25,'25bcs008@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Abhishank Jitendra Singh',NULL,1),(26,'25bcs009@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Adarsh Nath',NULL,1),(27,'25bcs010@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Adbalwar Pandurang Rajendrakumar',NULL,1),(28,'25bcs011@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Aditya Niranjan Patil',NULL,1),(29,'25bcs012@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Aditya Pratap Singh',NULL,1),(30,'25bcs013@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Aditya Rai',NULL,1),(31,'25bcs014@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Aditya Raj Dhaked',NULL,1),(32,'25bcs015@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Aditya Sharma',NULL,1),(33,'25bcs016@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Aditya Yadav',NULL,1),(34,'25bcs017@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Aeman Khan',NULL,1),(35,'25bcs018@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Agapati Abhiram',NULL,1),(36,'25bcs019@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Akubathini Sumithsai Chandra',NULL,1),(37,'25bcs020@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Allam Santhosh',NULL,1),(38,'25bcs021@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Alok Prajapati',NULL,1),(39,'25bcs022@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Aman Sheoran',NULL,1),(40,'25bcs024@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Amruthala Sushanth',NULL,1),(41,'25bcs025@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Anil Poswal',NULL,1),(42,'25bcs026@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Anmol Gajanan Patil',NULL,1),(43,'25bcs027@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Anshu Kanrar',NULL,1),(44,'25bcs028@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Anubhav Sharma',NULL,1),(45,'25bcs029@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Aranya Mandal',NULL,1),(46,'25bcs030@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Arav Prajapat',NULL,1),(47,'25bcs031@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Arjav Jain',NULL,1),(48,'25bcs032@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Aryan Srikant Rawas',NULL,1),(49,'25bcs033@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Ashutosh Verma',NULL,1),(50,'25bcs034@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Ashwin Singh',NULL,1),(51,'25bcs035@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Atharv Ashutosh Kulkarni',NULL,1),(52,'25bcs036@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Atharv Nawab',NULL,1),(53,'25bcs037@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Atindra Kundu',NULL,1),(54,'25bcs038@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Avik Sharma',NULL,1),(55,'25bcs039@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Avneesh Kumar',NULL,1),(56,'25bcs040@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Avunoori Shiva Shankar',NULL,1),(57,'25bcs041@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Ayush Gupta',NULL,1),(58,'25bcs042@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Ayush Mishra',NULL,1),(59,'25bcs044@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Ayush Prasad',NULL,1),(60,'25bcs046@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Bammidi Yaswanth',NULL,1),(61,'25bcs047@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Bellala Praveen Kumar',NULL,1),(62,'25bcs048@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Bellamkonda Vijwal',NULL,1),(63,'25bcs049@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Bhavesh Kag',NULL,1),(64,'25bcs050@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Bhavesh Pandey',NULL,1),(65,'25bcs051@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Bhavya Singh',NULL,1),(66,'25bcs052@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Bishwajit Dash',NULL,1),(67,'25bcs053@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Bollam Adithya',NULL,1),(68,'25bcs054@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Buragapu Yaswanth Krishna',NULL,1),(69,'25bcs055@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Challa Penchala Chaithanya',NULL,1),(70,'25bcs056@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Chavda Dev Ganshyamkumar',NULL,1),(71,'25bcs057@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Cheepati Nithin Reddy',NULL,1),(72,'25bcs058@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Chintabatthini Anand Babu',NULL,1),(73,'25bcs059@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Chowdireddygari Hasini',NULL,1),(74,'25bcs060@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Dave Nairuti Alpesh',NULL,1),(75,'25bcs061@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Deekshith Reddy Katukuri',NULL,1),(76,'25bcs062@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Deep Ranjan Kumar',NULL,1),(77,'25bcs063@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Deepali',NULL,1),(78,'25bcs064@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Deependra',NULL,1),(79,'25bcs065@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Dev Verma',NULL,1),(80,'25bcs066@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Devaguptapu Ram Cheran',NULL,1),(81,'25bcs067@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Dhanani Rudra Tusharbhai',NULL,1),(82,'25bcs068@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Dhanraj Kumar',NULL,1),(83,'25bcs069@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Dharmani Aditya Durga Prasad',NULL,1),(84,'25bcs071@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Dhruv Bohra',NULL,1),(85,'25bcs072@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Dhruvi Pradip Patil',NULL,1),(86,'25bcs073@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Diddukuri Likith Akshay',NULL,1),(87,'25bcs074@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Divyansh Singh',NULL,1),(88,'25bcs075@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Divyanshi Bhagwat Madavi',NULL,1),(89,'25bcs076@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Divyanshu Prajapati',NULL,1),(90,'25bcs077@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Dixit Vedant Sujit',NULL,1),(91,'25bcs078@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Dulla Sharan Teja Reddy',NULL,1),(92,'25bcs079@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Eedala Rishi Raghavendra',NULL,1),(93,'25bcs080@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Ella Hasini',NULL,1),(94,'25bcs081@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Eslavath Aravind',NULL,1),(95,'25bcs082@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Eswara Venkata Manohar',NULL,1),(96,'25bcs083@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Gadilli Madhuri',NULL,1),(97,'25bcs084@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Gajula Vishnu Vardhan',NULL,1),(98,'25bcs085@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Gamit Jaykumar Ashwinbhai',NULL,1),(99,'25bcs086@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Goka Harshitha',NULL,1),(100,'25bcs087@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Govind Gautam',NULL,1),(101,'25bcs088@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Grandhi Praneetha',NULL,1),(102,'25bcs089@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Grandhi Tanay Kumar',NULL,1),(103,'25bcs090@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Gunda Vikas',NULL,1),(104,'25bcs091@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Hari Bhagat',NULL,1),(105,'25bcs092@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Harish Swami',NULL,1),(106,'25bcs093@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Harsh Vardhan Singh',NULL,1),(107,'25bcs094@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Harshal Vishalbhai Kansagara',NULL,1),(108,'25bcs095@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Harshit Nigam',NULL,1),(109,'25bcs096@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Ishika Singh',NULL,1),(110,'25bcs097@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Jaiveer Singh',NULL,1),(111,'25bcs098@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Jangid Shreyan Mukesh',NULL,1),(112,'25bcs099@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Jeeya Ajaykumar Patel',NULL,1),(113,'25bcs100@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Jenil Nathabhai Korat',NULL,1),(114,'25bcs101@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Jetti Jahnavi',NULL,1),(115,'25bcs102@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Joginipelli Sachith',NULL,1),(116,'25bcs103@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','K V Raghav',NULL,1),(117,'25bcs104@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Kadagoti Babitha Rao',NULL,1),(118,'25bcs105@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Kakarla Satyanvith Reddy',NULL,1),(119,'25bcs106@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Kalikant Tripathi',NULL,1),(120,'25bcs107@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Kanchi Nigam',NULL,1),(121,'25bcs108@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Kanike Kedharnath',NULL,1),(122,'25bcs109@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Karanam Shriya',NULL,1),(123,'25bcs110@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Karna Nihaal Reddy',NULL,1),(124,'25bcs111@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Karnati Sahasra',NULL,1),(125,'25bcs112@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Katari Nutan Kishore',NULL,1),(126,'25bcs113@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Keerthanraj Jakanur',NULL,1),(127,'25bcs114@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Kekan Vedant Ramprasad',NULL,1),(128,'25bcs115@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Kemisetty Sai Ajay Kumar',NULL,1),(129,'25bcs116@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Ketan Sharma',NULL,1),(130,'25bcs117@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Kethepally Hari Srikar',NULL,1),(131,'25bcs118@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Kishlay Kumar',NULL,1),(132,'25bcs119@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Konda Rishit Sai',NULL,1),(133,'25bcs120@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Kondreddy Revanth Reddy',NULL,1),(134,'25bcs121@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Korvi Sharan',NULL,1),(135,'25bcs122@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Kota Muraridhar Reddy',NULL,1),(136,'25bcs123@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Krishiv Kumar',NULL,1),(137,'25bcs124@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Kritarth Sharma',NULL,1),(138,'25bcs125@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Kshitij Goyal',NULL,1),(139,'25bcs126@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Kunal Chouhan',NULL,1),(140,'25bcs127@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Lakkireddy Ajith Kumar Reddy',NULL,1),(141,'25bcs128@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Lakshya Sharma',NULL,1),(142,'25bcs129@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Lingavarapu Lohi Aishwarya',NULL,1),(143,'25bcs130@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Maddireddy Vinayaka Karthikeya Reddy',NULL,1),(144,'25bcs131@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Madhur Tare',NULL,1),(145,'25bcs132@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Mahak Saloniya',NULL,1),(146,'25bcs133@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Mahesh Vishnoi',NULL,1),(147,'25bcs134@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Manda Vasanth Anvesh',NULL,1),(148,'25bcs135@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Mandugula Titus',NULL,1),(149,'25bcs136@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Mangal Suresh Sharma',NULL,1),(150,'25bcs137@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Manjeet Kumar',NULL,1),(151,'25bcs138@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Mankar Subodh Swagat',NULL,1),(152,'25bcs139@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Manvi Naredi',NULL,1),(153,'25bcs140@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Mayank Manithia',NULL,1),(154,'25bcs142@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Mishthi Gupta',NULL,1),(155,'25bcs143@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Mohammed Abdul Muqeem',NULL,1),(156,'25bcs144@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Mohd Amash Misbah',NULL,1),(157,'25bcs145@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Mohit Kumar',NULL,1),(158,'25bcs146@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Mohit Kumar Meena',NULL,1),(159,'25bcs147@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Mohit Raj',NULL,1),(160,'25bcs148@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Mooli Sree Lekha',NULL,1),(161,'25bcs149@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Morasa Ramcharan',NULL,1),(162,'25bcs150@college.edu','$2y$10$BPt.d7HLhaDgd4NPmMY28ekuRESA9mrC8wd/x5xo0Iu6cjyeRtojG','Mukesh',NULL,1);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary table structure for view `v_complaint_details`
--

DROP TABLE IF EXISTS `v_complaint_details`;
/*!50001 DROP VIEW IF EXISTS `v_complaint_details`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `v_complaint_details` AS SELECT
 1 AS `complaint_id`,
  1 AS `title`,
  1 AS `description`,
  1 AS `status`,
  1 AS `room_no`,
  1 AS `created_at`,
  1 AS `finished_at`,
  1 AS `hostel_id`,
  1 AS `hostel_name`,
  1 AS `hostel_code`,
  1 AS `category_id`,
  1 AS `category_name`,
  1 AS `scope`,
  1 AS `user_id`,
  1 AS `raised_by`,
  1 AS `supporter_count`,
  1 AS `proof_count` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `v_complaint_timeline`
--

DROP TABLE IF EXISTS `v_complaint_timeline`;
/*!50001 DROP VIEW IF EXISTS `v_complaint_timeline`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `v_complaint_timeline` AS SELECT
 1 AS `complaint_id`,
  1 AS `update_id`,
  1 AS `old_status`,
  1 AS `new_status`,
  1 AS `message`,
  1 AS `created_at`,
  1 AS `changed_by_name` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `v_hostel_status_summary`
--

DROP TABLE IF EXISTS `v_hostel_status_summary`;
/*!50001 DROP VIEW IF EXISTS `v_hostel_status_summary`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `v_hostel_status_summary` AS SELECT
 1 AS `hostel_id`,
  1 AS `hostel_name`,
  1 AS `hostel_code`,
  1 AS `unresolved`,
  1 AS `in_progress`,
  1 AS `finished`,
  1 AS `total` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `v_students_h1`
--

DROP TABLE IF EXISTS `v_students_h1`;
/*!50001 DROP VIEW IF EXISTS `v_students_h1`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `v_students_h1` AS SELECT
 1 AS `user_id`,
  1 AS `full_name`,
  1 AS `email`,
  1 AS `phone`,
  1 AS `roll_no`,
  1 AS `branch`,
  1 AS `admission_year`,
  1 AS `room_no` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `v_students_h3`
--

DROP TABLE IF EXISTS `v_students_h3`;
/*!50001 DROP VIEW IF EXISTS `v_students_h3`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `v_students_h3` AS SELECT
 1 AS `user_id`,
  1 AS `full_name`,
  1 AS `email`,
  1 AS `phone`,
  1 AS `roll_no`,
  1 AS `branch`,
  1 AS `admission_year`,
  1 AS `room_no` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `v_students_h4`
--

DROP TABLE IF EXISTS `v_students_h4`;
/*!50001 DROP VIEW IF EXISTS `v_students_h4`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `v_students_h4` AS SELECT
 1 AS `user_id`,
  1 AS `full_name`,
  1 AS `email`,
  1 AS `phone`,
  1 AS `roll_no`,
  1 AS `branch`,
  1 AS `admission_year`,
  1 AS `room_no` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `v_students_ms`
--

DROP TABLE IF EXISTS `v_students_ms`;
/*!50001 DROP VIEW IF EXISTS `v_students_ms`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `v_students_ms` AS SELECT
 1 AS `user_id`,
  1 AS `full_name`,
  1 AS `email`,
  1 AS `phone`,
  1 AS `roll_no`,
  1 AS `branch`,
  1 AS `admission_year`,
  1 AS `room_no` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `v_students_n1`
--

DROP TABLE IF EXISTS `v_students_n1`;
/*!50001 DROP VIEW IF EXISTS `v_students_n1`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `v_students_n1` AS SELECT
 1 AS `user_id`,
  1 AS `full_name`,
  1 AS `email`,
  1 AS `phone`,
  1 AS `roll_no`,
  1 AS `branch`,
  1 AS `admission_year`,
  1 AS `room_no` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `v_students_p1`
--

DROP TABLE IF EXISTS `v_students_p1`;
/*!50001 DROP VIEW IF EXISTS `v_students_p1`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `v_students_p1` AS SELECT
 1 AS `user_id`,
  1 AS `full_name`,
  1 AS `email`,
  1 AS `phone`,
  1 AS `roll_no`,
  1 AS `branch`,
  1 AS `admission_year`,
  1 AS `room_no` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `v_students_p2`
--

DROP TABLE IF EXISTS `v_students_p2`;
/*!50001 DROP VIEW IF EXISTS `v_students_p2`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `v_students_p2` AS SELECT
 1 AS `user_id`,
  1 AS `full_name`,
  1 AS `email`,
  1 AS `phone`,
  1 AS `roll_no`,
  1 AS `branch`,
  1 AS `admission_year`,
  1 AS `room_no` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `v_user_access`
--

DROP TABLE IF EXISTS `v_user_access`;
/*!50001 DROP VIEW IF EXISTS `v_user_access`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `v_user_access` AS SELECT
 1 AS `user_id`,
  1 AS `email`,
  1 AS `full_name`,
  1 AS `is_active`,
  1 AS `role`,
  1 AS `hostel_id`,
  1 AS `hostel_name` */;
SET character_set_client = @saved_cs_client;

--
-- Dumping routines for database 'hostel_complaints'
--
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `remove_student_from_hostel` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `remove_student_from_hostel`(
  IN p_user_id INT,
  IN p_hostel_code VARCHAR(10),
  IN p_deactivate TINYINT
)
BEGIN
  DECLARE v_hostel_id INT;
  SELECT hostel_id INTO v_hostel_id FROM hostels WHERE code = p_hostel_code;

  UPDATE student_profiles
  SET hostel_id = NULL, room_no = NULL
  WHERE user_id = p_user_id AND hostel_id = v_hostel_id;

  IF ROW_COUNT() = 1 AND p_deactivate = 1 THEN
    UPDATE users SET is_active = 0 WHERE user_id = p_user_id;
  END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `wipe_departed_student_complaints` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `wipe_departed_student_complaints`(IN p_hostel_code VARCHAR(10))
BEGIN
  DELETE c
  FROM complaints c
  JOIN hostels h           ON h.hostel_id = c.hostel_id
  JOIN student_profiles sp ON sp.user_id  = c.user_id
  WHERE h.code = p_hostel_code
    AND (sp.hostel_id IS NULL OR sp.hostel_id <> h.hostel_id);

  SELECT ROW_COUNT() AS complaints_deleted;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Current Database: `hostel_complaints`
--

USE `hostel_complaints`;

--
-- Final view structure for view `v_complaint_details`
--

/*!50001 DROP VIEW IF EXISTS `v_complaint_details`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_complaint_details` AS select `c`.`complaint_id` AS `complaint_id`,`c`.`title` AS `title`,`c`.`description` AS `description`,`c`.`status` AS `status`,`c`.`room_no` AS `room_no`,`c`.`created_at` AS `created_at`,`c`.`finished_at` AS `finished_at`,`h`.`hostel_id` AS `hostel_id`,`h`.`name` AS `hostel_name`,`h`.`code` AS `hostel_code`,`cat`.`category_id` AS `category_id`,`cat`.`name` AS `category_name`,`cat`.`scope` AS `scope`,`u`.`user_id` AS `user_id`,`u`.`full_name` AS `raised_by`,(select count(0) from `complaint_supporters` `s` where `s`.`complaint_id` = `c`.`complaint_id`) AS `supporter_count`,(select count(0) from `complaint_proofs` `p` where `p`.`complaint_id` = `c`.`complaint_id`) AS `proof_count` from (((`complaints` `c` join `hostels` `h` on(`h`.`hostel_id` = `c`.`hostel_id`)) join `categories` `cat` on(`cat`.`category_id` = `c`.`category_id`)) join `users` `u` on(`u`.`user_id` = `c`.`user_id`)) where `c`.`deleted_at` is null */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_complaint_timeline`
--

/*!50001 DROP VIEW IF EXISTS `v_complaint_timeline`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_complaint_timeline` AS select `u`.`complaint_id` AS `complaint_id`,`u`.`update_id` AS `update_id`,`u`.`old_status` AS `old_status`,`u`.`new_status` AS `new_status`,`u`.`message` AS `message`,`u`.`created_at` AS `created_at`,`usr`.`full_name` AS `changed_by_name` from (`complaint_updates` `u` join `users` `usr` on(`usr`.`user_id` = `u`.`changed_by`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_hostel_status_summary`
--

/*!50001 DROP VIEW IF EXISTS `v_hostel_status_summary`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_hostel_status_summary` AS select `h`.`hostel_id` AS `hostel_id`,`h`.`name` AS `hostel_name`,`h`.`code` AS `hostel_code`,sum(`c`.`status` = 'unresolved') AS `unresolved`,sum(`c`.`status` = 'in_progress') AS `in_progress`,sum(`c`.`status` = 'finished') AS `finished`,count(`c`.`complaint_id`) AS `total` from (`hostels` `h` left join `complaints` `c` on(`c`.`hostel_id` = `h`.`hostel_id` and `c`.`deleted_at` is null)) group by `h`.`hostel_id`,`h`.`name`,`h`.`code` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_students_h1`
--

/*!50001 DROP VIEW IF EXISTS `v_students_h1`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_students_h1` AS select `u`.`user_id` AS `user_id`,`u`.`full_name` AS `full_name`,`u`.`email` AS `email`,`u`.`phone` AS `phone`,`sp`.`roll_no` AS `roll_no`,`sp`.`branch` AS `branch`,`sp`.`admission_year` AS `admission_year`,`sp`.`room_no` AS `room_no` from ((`student_profiles` `sp` join `users` `u` on(`u`.`user_id` = `sp`.`user_id`)) join `hostels` `h` on(`h`.`hostel_id` = `sp`.`hostel_id`)) where `h`.`code` = 'H1' */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_students_h3`
--

/*!50001 DROP VIEW IF EXISTS `v_students_h3`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_students_h3` AS select `u`.`user_id` AS `user_id`,`u`.`full_name` AS `full_name`,`u`.`email` AS `email`,`u`.`phone` AS `phone`,`sp`.`roll_no` AS `roll_no`,`sp`.`branch` AS `branch`,`sp`.`admission_year` AS `admission_year`,`sp`.`room_no` AS `room_no` from ((`student_profiles` `sp` join `users` `u` on(`u`.`user_id` = `sp`.`user_id`)) join `hostels` `h` on(`h`.`hostel_id` = `sp`.`hostel_id`)) where `h`.`code` = 'H3' */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_students_h4`
--

/*!50001 DROP VIEW IF EXISTS `v_students_h4`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_students_h4` AS select `u`.`user_id` AS `user_id`,`u`.`full_name` AS `full_name`,`u`.`email` AS `email`,`u`.`phone` AS `phone`,`sp`.`roll_no` AS `roll_no`,`sp`.`branch` AS `branch`,`sp`.`admission_year` AS `admission_year`,`sp`.`room_no` AS `room_no` from ((`student_profiles` `sp` join `users` `u` on(`u`.`user_id` = `sp`.`user_id`)) join `hostels` `h` on(`h`.`hostel_id` = `sp`.`hostel_id`)) where `h`.`code` = 'H4' */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_students_ms`
--

/*!50001 DROP VIEW IF EXISTS `v_students_ms`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_students_ms` AS select `u`.`user_id` AS `user_id`,`u`.`full_name` AS `full_name`,`u`.`email` AS `email`,`u`.`phone` AS `phone`,`sp`.`roll_no` AS `roll_no`,`sp`.`branch` AS `branch`,`sp`.`admission_year` AS `admission_year`,`sp`.`room_no` AS `room_no` from ((`student_profiles` `sp` join `users` `u` on(`u`.`user_id` = `sp`.`user_id`)) join `hostels` `h` on(`h`.`hostel_id` = `sp`.`hostel_id`)) where `h`.`code` = 'MS' */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_students_n1`
--

/*!50001 DROP VIEW IF EXISTS `v_students_n1`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_students_n1` AS select `u`.`user_id` AS `user_id`,`u`.`full_name` AS `full_name`,`u`.`email` AS `email`,`u`.`phone` AS `phone`,`sp`.`roll_no` AS `roll_no`,`sp`.`branch` AS `branch`,`sp`.`admission_year` AS `admission_year`,`sp`.`room_no` AS `room_no` from ((`student_profiles` `sp` join `users` `u` on(`u`.`user_id` = `sp`.`user_id`)) join `hostels` `h` on(`h`.`hostel_id` = `sp`.`hostel_id`)) where `h`.`code` = 'N1' */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_students_p1`
--

/*!50001 DROP VIEW IF EXISTS `v_students_p1`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_students_p1` AS select `u`.`user_id` AS `user_id`,`u`.`full_name` AS `full_name`,`u`.`email` AS `email`,`u`.`phone` AS `phone`,`sp`.`roll_no` AS `roll_no`,`sp`.`branch` AS `branch`,`sp`.`admission_year` AS `admission_year`,`sp`.`room_no` AS `room_no` from ((`student_profiles` `sp` join `users` `u` on(`u`.`user_id` = `sp`.`user_id`)) join `hostels` `h` on(`h`.`hostel_id` = `sp`.`hostel_id`)) where `h`.`code` = 'P1' */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_students_p2`
--

/*!50001 DROP VIEW IF EXISTS `v_students_p2`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_students_p2` AS select `u`.`user_id` AS `user_id`,`u`.`full_name` AS `full_name`,`u`.`email` AS `email`,`u`.`phone` AS `phone`,`sp`.`roll_no` AS `roll_no`,`sp`.`branch` AS `branch`,`sp`.`admission_year` AS `admission_year`,`sp`.`room_no` AS `room_no` from ((`student_profiles` `sp` join `users` `u` on(`u`.`user_id` = `sp`.`user_id`)) join `hostels` `h` on(`h`.`hostel_id` = `sp`.`hostel_id`)) where `h`.`code` = 'P2' */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_user_access`
--

/*!50001 DROP VIEW IF EXISTS `v_user_access`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_user_access` AS select `u`.`user_id` AS `user_id`,`u`.`email` AS `email`,`u`.`full_name` AS `full_name`,`u`.`is_active` AS `is_active`,`ur`.`role` AS `role`,`ur`.`hostel_id` AS `hostel_id`,`h`.`name` AS `hostel_name` from ((`users` `u` join `user_roles` `ur` on(`ur`.`user_id` = `u`.`user_id`)) left join `hostels` `h` on(`h`.`hostel_id` = `ur`.`hostel_id`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed
