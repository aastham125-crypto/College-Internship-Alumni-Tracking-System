-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: collegecareertrackerr
-- ------------------------------------------------------
-- Server version	8.4.9

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `alumni`
--

DROP TABLE IF EXISTS `alumni`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `alumni` (
  `alumni_id` int NOT NULL AUTO_INCREMENT,
  `student_id` int DEFAULT NULL,
  `graduation_year` int DEFAULT NULL,
  `experience_years` decimal(4,1) DEFAULT NULL,
  PRIMARY KEY (`alumni_id`),
  KEY `student_id` (`student_id`),
  CONSTRAINT `alumni_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `alumni`
--

LOCK TABLES `alumni` WRITE;
/*!40000 ALTER TABLE `alumni` DISABLE KEYS */;
INSERT INTO `alumni` VALUES (1,1,2025,1.0),(2,2,2025,1.5),(3,3,2024,2.0),(4,4,2024,2.5),(5,5,2025,1.0),(6,1,2025,1.0),(7,2,2025,1.5),(8,3,2024,2.0),(9,4,2024,2.5),(10,5,2025,1.0);
/*!40000 ALTER TABLE `alumni` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `career_records`
--

DROP TABLE IF EXISTS `career_records`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `career_records` (
  `record_id` int NOT NULL AUTO_INCREMENT,
  `student_id` int DEFAULT NULL,
  `company_id` int DEFAULT NULL,
  `record_type` varchar(20) DEFAULT NULL,
  `job_role` varchar(100) DEFAULT NULL,
  `location` varchar(100) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `salary` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`record_id`),
  KEY `student_id` (`student_id`),
  KEY `company_id` (`company_id`),
  CONSTRAINT `career_records_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`),
  CONSTRAINT `career_records_ibfk_2` FOREIGN KEY (`company_id`) REFERENCES `companies` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `career_records`
--

LOCK TABLES `career_records` WRITE;
/*!40000 ALTER TABLE `career_records` DISABLE KEYS */;
INSERT INTO `career_records` VALUES (1,1,1,'Internship','Web Developer','Mumbai','2024-01-01','2024-06-30',15000.00),(2,2,2,'Full-time','Software Engineer','Bangalore','2025-07-01',NULL,600000.00),(3,3,3,'Internship','Mechanical Engineer','Pune','2023-06-01','2023-08-31',12000.00),(4,4,4,'Full-time','Data Analyst','Pune','2025-08-01',NULL,550000.00),(5,5,5,'Internship','Software Tester','Mumbai','2024-05-01','2024-07-31',18000.00),(6,1,1,'Internship','Web Developer','Mumbai','2024-01-01','2024-06-30',15000.00),(7,2,2,'Full-time','Software Engineer','Bangalore','2025-07-01',NULL,600000.00),(8,3,3,'Internship','Mechanical Engineer','Pune','2023-06-01','2023-08-31',12000.00),(9,4,4,'Full-time','Data Analyst','Pune','2025-08-01',NULL,550000.00),(10,5,5,'Internship','Software Tester','Mumbai','2024-05-01','2024-07-31',18000.00);
/*!40000 ALTER TABLE `career_records` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `companies`
--

DROP TABLE IF EXISTS `companies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `companies` (
  `company_id` int NOT NULL AUTO_INCREMENT,
  `company_name` varchar(100) NOT NULL,
  `industry` varchar(100) DEFAULT NULL,
  `headquarters` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `companies`
--

LOCK TABLES `companies` WRITE;
/*!40000 ALTER TABLE `companies` DISABLE KEYS */;
INSERT INTO `companies` VALUES (1,'TCS','IT','Mumbai'),(2,'Infosys','IT','Bangalore'),(3,'Wipro','IT','Bangalore'),(4,'Accenture','Consulting','Pune'),(5,'Capgemini','IT','Mumbai'),(6,'TCS','IT','Mumbai'),(7,'Infosys','IT','Bangalore'),(8,'Wipro','IT','Bangalore'),(9,'Accenture','Consulting','Pune'),(10,'Capgemini','IT','Mumbai');
/*!40000 ALTER TABLE `companies` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `student_career_report`
--

DROP TABLE IF EXISTS `student_career_report`;
/*!50001 DROP VIEW IF EXISTS `student_career_report`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `student_career_report` AS SELECT 
 1 AS `student_name`,
 1 AS `company_name`,
 1 AS `record_type`,
 1 AS `job_role`,
 1 AS `salary`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `students`
--

DROP TABLE IF EXISTS `students`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `students` (
  `student_id` int NOT NULL AUTO_INCREMENT,
  `student_name` varchar(100) NOT NULL,
  `branch` varchar(50) DEFAULT NULL,
  `graduation_year` int DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`student_id`),
  KEY `idx_student_name` (`student_name`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `students`
--

LOCK TABLES `students` WRITE;
/*!40000 ALTER TABLE `students` DISABLE KEYS */;
INSERT INTO `students` VALUES (1,'Rahul Sharma','Computer',2025,'rahul@gmail.com'),(2,'Priya Verma','Electronics',2025,'priya@gmail.com'),(3,'Amit Patil','Mechanical',2024,'amit@gmail.com'),(4,'Sneha Joshi','Computer',2024,'sneha@gmail.com'),(5,'Rohan Gupta','IT',2025,'rohan@gmail.com'),(6,'Rahul Sharma','Computer',2025,'rahul@gmail.com'),(7,'Priya Verma','Electronics',2025,'priya@gmail.com'),(8,'Amit Patil','Mechanical',2024,'amit@gmail.com'),(9,'Sneha Joshi','Computer',2024,'sneha@gmail.com'),(10,'Rohan Gupta','IT',2025,'rohan@gmail.com'),(11,'Rahul Sharma','Computer',2025,'rahul@gmail.com'),(12,'Priya Verma','Electronics',2025,'priya@gmail.com'),(13,'Amit Patil','Mechanical',2024,'amit@gmail.com'),(14,'Sneha Joshi','Computer',2024,'sneha@gmail.com'),(15,'Rohan Gupta','IT',2025,'rohan@gmail.com');
/*!40000 ALTER TABLE `students` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Final view structure for view `student_career_report`
--

/*!50001 DROP VIEW IF EXISTS `student_career_report`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `student_career_report` AS select `students`.`student_name` AS `student_name`,`companies`.`company_name` AS `company_name`,`career_records`.`record_type` AS `record_type`,`career_records`.`job_role` AS `job_role`,`career_records`.`salary` AS `salary` from ((`students` join `career_records` on((`students`.`student_id` = `career_records`.`student_id`))) join `companies` on((`career_records`.`company_id` = `companies`.`company_id`))) */;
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

-- Dump completed on 2026-12-11  1:58:37
