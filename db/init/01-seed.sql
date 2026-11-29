-- MySQL dump 10.13  Distrib 8.4.13, for Linux (x86_64)
--
-- Host: localhost    Database: building_access_control
-- ------------------------------------------------------
-- Server version	8.4.13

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
-- Current Database: `building_access_control`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `building_access_control` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `building_access_control`;

--
-- Table structure for table `access_denials`
--

DROP TABLE IF EXISTS `access_denials`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `access_denials` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `attempt_time` datetime(6) DEFAULT NULL,
  `entered_code` varchar(255) DEFAULT NULL,
  `person_name` varchar(255) DEFAULT NULL,
  `reason_note` varchar(255) DEFAULT NULL,
  `reason_type` enum('CANCELED','EXPIRED','INVALID_CODE','MANUAL_DENIAL','USED_UP') DEFAULT NULL,
  `building_id` bigint NOT NULL,
  `gate_pass_id` bigint DEFAULT NULL,
  `processed_by_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FKi9gpokjqneontt35eob0bplv0` (`building_id`),
  KEY `FK870kicir1s3kq5hcjy7310u03` (`gate_pass_id`),
  KEY `FKbjsvb6bpa4x2ym5yljpqj4yn1` (`processed_by_id`),
  CONSTRAINT `FK870kicir1s3kq5hcjy7310u03` FOREIGN KEY (`gate_pass_id`) REFERENCES `gate_passes` (`id`),
  CONSTRAINT `FKbjsvb6bpa4x2ym5yljpqj4yn1` FOREIGN KEY (`processed_by_id`) REFERENCES `users` (`id`),
  CONSTRAINT `FKi9gpokjqneontt35eob0bplv0` FOREIGN KEY (`building_id`) REFERENCES `buildings` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `access_denials`
--

LOCK TABLES `access_denials` WRITE;
/*!40000 ALTER TABLE `access_denials` DISABLE KEYS */;
INSERT INTO `access_denials` VALUES (2,'2026-08-31 16:11:35.000000','GP-HH4UQ9VH','Majstor Misa','Zabranjena je buka danas.','MANUAL_DENIAL',3,3,6),(4,'2026-08-31 17:17:44.000000','343',NULL,NULL,'INVALID_CODE',3,NULL,6);
/*!40000 ALTER TABLE `access_denials` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `apartments`
--

DROP TABLE IF EXISTS `apartments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `apartments` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `floor` int NOT NULL,
  `number` varchar(255) DEFAULT NULL,
  `building_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_apartment_building_number` (`building_id`,`number`),
  CONSTRAINT `FKr2gnfdtdjbc8uyss7rlsf9jxk` FOREIGN KEY (`building_id`) REFERENCES `buildings` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `apartments`
--

LOCK TABLES `apartments` WRITE;
/*!40000 ALTER TABLE `apartments` DISABLE KEYS */;
INSERT INTO `apartments` VALUES (2,0,'1',3),(3,0,'2',3),(4,0,'3',3),(5,0,'4',3),(6,0,'5',3),(7,0,'6',3),(8,0,'7',3),(9,0,'8',3),(10,0,'9',3),(11,0,'10',3),(12,0,'11',3),(13,0,'12',3),(16,1,'1',6),(17,1,'2',6),(18,1,'3',6),(19,1,'4',6),(20,2,'5',6),(21,2,'6',6),(22,2,'7',6),(23,2,'8',6),(24,3,'9',6),(25,3,'10',6),(26,3,'11',6),(27,3,'12',6),(28,4,'13',6),(29,4,'14',6),(30,4,'15',6),(31,1,'1',7),(32,1,'2',7),(33,1,'3',7),(34,1,'4',7),(35,2,'5',7),(36,2,'6',7),(37,2,'7',7),(38,2,'8',7),(39,3,'9',7),(40,3,'10',7),(41,3,'11',7),(42,3,'12',7),(43,4,'13',7),(44,4,'14',7),(45,4,'15',7),(46,4,'16',7),(47,5,'17',7),(48,5,'18',7),(49,5,'19',7),(50,5,'20',7);
/*!40000 ALTER TABLE `apartments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `buildings`
--

DROP TABLE IF EXISTS `buildings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `buildings` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `address` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `buildings`
--

LOCK TABLES `buildings` WRITE;
/*!40000 ALTER TABLE `buildings` DISABLE KEYS */;
INSERT INTO `buildings` VALUES (3,'Galerija 1','Libera'),(6,'Bulevar Zorana Djindjica 45','Sole'),(7,'Vojvode Stepe 120','Skala');
/*!40000 ALTER TABLE `buildings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `entry_logs`
--

DROP TABLE IF EXISTS `entry_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `entry_logs` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `entry_time` datetime(6) DEFAULT NULL,
  `exit_time` datetime(6) DEFAULT NULL,
  `manual_entry` bit(1) NOT NULL,
  `note` varchar(255) DEFAULT NULL,
  `person_name` varchar(255) DEFAULT NULL,
  `person_type` enum('GUEST','RESIDENT','STAFF') DEFAULT NULL,
  `building_id` bigint NOT NULL,
  `gate_pass_id` bigint DEFAULT NULL,
  `processed_by_id` bigint NOT NULL,
  `user_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKs6o0l5yifqn58ojgdb2bwag8k` (`building_id`),
  KEY `FKl59kuchpiqev9kouhburrvt2t` (`gate_pass_id`),
  KEY `FKm6lkr9gis7nt3tkkhelo6k7ox` (`processed_by_id`),
  KEY `FKegil43j6vfxw142eg828ut8b1` (`user_id`),
  CONSTRAINT `FKegil43j6vfxw142eg828ut8b1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `FKl59kuchpiqev9kouhburrvt2t` FOREIGN KEY (`gate_pass_id`) REFERENCES `gate_passes` (`id`),
  CONSTRAINT `FKm6lkr9gis7nt3tkkhelo6k7ox` FOREIGN KEY (`processed_by_id`) REFERENCES `users` (`id`),
  CONSTRAINT `FKs6o0l5yifqn58ojgdb2bwag8k` FOREIGN KEY (`building_id`) REFERENCES `buildings` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `entry_logs`
--

LOCK TABLES `entry_logs` WRITE;
/*!40000 ALTER TABLE `entry_logs` DISABLE KEYS */;
INSERT INTO `entry_logs` VALUES (6,'2026-08-31 16:10:59.000000',NULL,_binary '\0',NULL,'Majstor Misa','GUEST',3,3,6,NULL),(12,'2026-09-04 22:02:13.000000','2026-09-04 22:02:36.000000',_binary '\0',NULL,'Teodora Jovanovac','RESIDENT',3,NULL,12,5),(13,'2026-09-04 22:03:15.000000','2026-09-05 08:18:26.000000',_binary '','Ručni unos','Teodora Jovanovac','RESIDENT',3,NULL,12,5),(14,'2026-09-05 08:02:35.000000',NULL,_binary '\0',NULL,'teodora','GUEST',3,12,12,NULL);
/*!40000 ALTER TABLE `entry_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gate_passes`
--

DROP TABLE IF EXISTS `gate_passes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gate_passes` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `code` varchar(255) NOT NULL,
  `created_at` datetime(6) DEFAULT NULL,
  `guest_email` varchar(255) DEFAULT NULL,
  `guest_name` varchar(255) DEFAULT NULL,
  `guest_phone` varchar(255) DEFAULT NULL,
  `max_entries` int NOT NULL,
  `reason` varchar(255) DEFAULT NULL,
  `status` enum('ACTIVE','CANCELED','EXPIRED','USED_UP') DEFAULT NULL,
  `type` enum('LIMITED','RECURRING','SINGLE') DEFAULT NULL,
  `used_entries` int NOT NULL,
  `valid_from` datetime(6) DEFAULT NULL,
  `valid_to` datetime(6) DEFAULT NULL,
  `apartment_id` bigint NOT NULL,
  `created_by_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKbokvscruv8drajii8mqr85t7y` (`code`),
  KEY `FKagmmqgdw2er99mecwguatpg4a` (`apartment_id`),
  KEY `FK1ey7enick4e4wda5he1k6rs8t` (`created_by_id`),
  CONSTRAINT `FK1ey7enick4e4wda5he1k6rs8t` FOREIGN KEY (`created_by_id`) REFERENCES `users` (`id`),
  CONSTRAINT `FKagmmqgdw2er99mecwguatpg4a` FOREIGN KEY (`apartment_id`) REFERENCES `apartments` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gate_passes`
--

LOCK TABLES `gate_passes` WRITE;
/*!40000 ALTER TABLE `gate_passes` DISABLE KEYS */;
INSERT INTO `gate_passes` VALUES (3,'GP-HH4UQ9VH','2026-08-31 16:01:33.000000',NULL,'Majstor Misa',NULL,1,'Majstor','USED_UP','SINGLE',1,'2026-08-31 16:00:00.000000','2026-08-31 18:00:00.000000',2,5),(11,'GP-EBVV864L','2026-09-04 21:21:43.000000','vukasin.lukic.sr@gmail.com','Vukasin Lukic',NULL,10,'Poseta','ACTIVE','LIMITED',0,'2026-09-04 21:20:00.000000','2026-09-08 21:20:00.000000',2,5),(12,'GP-LJPGKZLX','2026-09-05 08:00:23.000000','teica.jovanovac@gmail.com','teodora',NULL,1,'poseta prijatelju','USED_UP','SINGLE',1,'2026-09-05 08:00:00.000000','2026-09-08 08:00:00.000000',10,5),(13,'GP-GKHAACKB','2026-09-05 08:20:01.000000','teica.jovanovac@gmail.com','Teodora',NULL,1,'Poseta','ACTIVE','SINGLE',0,'2026-09-05 08:19:00.000000','2026-09-06 08:19:00.000000',10,5);
/*!40000 ALTER TABLE `gate_passes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pass_status_history`
--

DROP TABLE IF EXISTS `pass_status_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pass_status_history` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `changed_at` datetime(6) DEFAULT NULL,
  `new_status` enum('ACTIVE','CANCELED','EXPIRED','USED_UP') DEFAULT NULL,
  `previous_status` enum('ACTIVE','CANCELED','EXPIRED','USED_UP') DEFAULT NULL,
  `changed_by_id` bigint DEFAULT NULL,
  `gate_pass_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FKtn5tj5xwxbycgjshhwwxhfplc` (`changed_by_id`),
  KEY `FKpib265knslc0smkbyrpsdw0ma` (`gate_pass_id`),
  CONSTRAINT `FKpib265knslc0smkbyrpsdw0ma` FOREIGN KEY (`gate_pass_id`) REFERENCES `gate_passes` (`id`),
  CONSTRAINT `FKtn5tj5xwxbycgjshhwwxhfplc` FOREIGN KEY (`changed_by_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pass_status_history`
--

LOCK TABLES `pass_status_history` WRITE;
/*!40000 ALTER TABLE `pass_status_history` DISABLE KEYS */;
INSERT INTO `pass_status_history` VALUES (2,'2026-08-31 16:10:59.000000','USED_UP','ACTIVE',NULL,3),(5,'2026-09-05 08:02:35.000000','USED_UP','ACTIVE',NULL,12);
/*!40000 ALTER TABLE `pass_status_history` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `badge_code` varchar(255) DEFAULT NULL,
  `created_at` datetime(6) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `first_name` varchar(255) DEFAULT NULL,
  `job_title` varchar(255) DEFAULT NULL,
  `last_name` varchar(255) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('ADMIN','RESIDENT','SECURITY','STAFF') NOT NULL,
  `apartment_id` bigint DEFAULT NULL,
  `building_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK6dotkott2kjsp8vw4d0m25fb7` (`email`),
  UNIQUE KEY `UK7loifkwd1qpy4ho8njaovo4wi` (`badge_code`),
  KEY `FKo77vtey7gpjuiuy0x8t8mkjod` (`apartment_id`),
  KEY `FK713jg2mvw2hflfn7g401wh7ec` (`building_id`),
  CONSTRAINT `FK713jg2mvw2hflfn7g401wh7ec` FOREIGN KEY (`building_id`) REFERENCES `buildings` (`id`),
  CONSTRAINT `FKo77vtey7gpjuiuy0x8t8mkjod` FOREIGN KEY (`apartment_id`) REFERENCES `apartments` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,NULL,'2026-08-30 15:14:24.000000','admin@buildingaccess.com','Admin',NULL,'Admin','$2a$10$nQ1kuJbSQcN5okzH2qdmseUr6nFuKIoy1qKd4MOGajplMq3aMaD4K','ADMIN',NULL,NULL),(2,'RES-NAB2F3M7','2026-08-30 19:33:46.000000','marko@example.com','Marko',NULL,'Markovic','$2a$10$xae26h0teKJ5OHFWmfnyuOUWpTpjhXwml.Mv13bzGrZMWaF4astpS','RESIDENT',2,NULL),(4,'RES-DD43GNPY','2026-08-31 12:52:23.000000','nina.staff@example.com','Nina','Odrzavanje zgrade','Odrzavanje','$2a$10$pKGpSPga3PaHu7zUuKOKy.674qguYQD.klnSlpihiaeKbC8eNSQja','STAFF',NULL,3),(5,'RES-28ZYYP7B','2026-08-31 15:59:17.000000','teodora.jovanovac@gmail.com','Teodora',NULL,'Jovanovac','$2a$10$WHPMS8zeK7xiyclNa7/gJeF4gpVw0CFAaqY9yP01z4Lk5VjMkT9jS','RESIDENT',10,NULL),(6,NULL,'2026-08-31 16:09:11.000000','marko@gmail.com','Marko',NULL,'Markovic','$2a$10$46m7zRTBU7DsUkWqr5ZSo.8S1ejYZzCJdwCBj9p9kHxXdfKxD46qu','SECURITY',NULL,3),(7,NULL,'2026-08-31 16:25:30.000000','vukasin@gmail.com','Vukasin',NULL,'Lukic','$2a$10$wJpMnCEQjiHcGVW9at6QzOS2lyqVX4XR02lKslU7a3dnLTYUJ8J4.','SECURITY',NULL,3),(12,NULL,'2026-09-04 21:26:52.000000','slavko@gmail.com','Slavko',NULL,'Tehnicar','$2a$10$FgDTf2tgzbpSmCf1YxFmkuueuoNRxT3lrhGmJqkXyIc6zQiiribt2','SECURITY',NULL,3),(14,'RES-QK7F3M2X','2026-09-05 00:18:31.000000','pera.peric@gmail.com','Pera',NULL,'Peric','$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy','RESIDENT',3,NULL),(15,'RES-TZ4H8N6R','2026-09-05 00:18:31.000000','ana.anic@gmail.com','Ana',NULL,'Anic','$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy','RESIDENT',4,NULL),(16,'RES-VB2Q9L5K','2026-09-05 00:18:31.000000','jovan.jovanovic@gmail.com','Jovan',NULL,'Jovanovic','$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy','RESIDENT',5,NULL),(17,'RES-XN6T3H8Q','2026-09-05 00:18:31.000000','milica.milic@gmail.com','Milica',NULL,'Milic','$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy','RESIDENT',6,NULL),(18,'RES-LM9K2Q4Z','2026-09-05 00:18:31.000000','stefan.stefanovic@gmail.com','Stefan',NULL,'Stefanovic','$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy','RESIDENT',7,NULL),(19,'RES-PF3X7V2N','2026-09-05 00:18:31.000000','dragan.dragic@gmail.com','Dragan',NULL,'Dragic','$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy','RESIDENT',16,NULL),(20,'RES-DR8K4T6Q','2026-09-05 00:18:31.000000','jelena.jelic@gmail.com','Jelena',NULL,'Jelic','$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy','RESIDENT',17,NULL),(21,'RES-WH2N9F5L','2026-09-05 00:18:31.000000','nemanja.nemanjic@gmail.com','Nemanja',NULL,'Nemanjic','$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy','RESIDENT',18,NULL),(22,'RES-YQ7B3M8K','2026-09-05 00:18:31.000000','ivana.ivic@gmail.com','Ivana',NULL,'Ivic','$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy','RESIDENT',31,NULL),(23,'RES-CT4V6X2R','2026-09-05 00:18:31.000000','filip.filipovic@gmail.com','Filip',NULL,'Filipovic','$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy','RESIDENT',32,NULL),(24,'RES-JN8Q3H5M','2026-09-05 00:18:31.000000','sara.saric@gmail.com','Sara',NULL,'Saric','$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy','RESIDENT',33,NULL);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed
