--
-- Table structure for table `google_users`
--

DROP TABLE IF EXISTS `google_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `google_users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` varchar(50) NOT NULL,
  `google_id` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified` tinyint(1) DEFAULT '0',
  `name` varchar(255) DEFAULT NULL,
  `given_name` varchar(255) DEFAULT NULL,
  `family_name` varchar(255) DEFAULT NULL,
  `picture_url` text,
  `role` enum('student','supervisor','problem','problemmaintenance','problemsolver') DEFAULT 'student',
  `last_login` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`),
  UNIQUE KEY `google_id` (`google_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `google_users`
--

LOCK TABLES `google_users` WRITE;
/*!40000 ALTER TABLE `google_users` DISABLE KEYS */;
INSERT INTO `google_users` VALUES (1,'EI101','110067925225148368632','jayanthan.ei23@bitsathy.ac.in',1,'JAYANTHAN S K','JAYANTHAN','S K','https://lh3.googleusercontent.com/a/ACg8ocKIPJ8lSrtZ99A8NoTTdXutCUCJ_NEuF6C3ErgFs5H1ZXWdG5Ub=s96-c','student','2025-03-20 12:51:05','2025-03-20 12:51:05','2025-03-20 12:51:05'),(2,'ME101','100445767380229394918','yogeshkumar.me23@bitsathy.ac.in',1,'YOGESH KUMAR S','YOGESH KUMAR','S','https://lh3.googleusercontent.com/a/ACg8ocKBM1QJFOlfn9JNu56mYngJT_yr9H_1lYOMa57FWprqia96dw=s96-c','student','2025-03-20 12:51:05','2025-03-20 12:51:05','2025-03-20 12:51:05'),(3,'CS101','113878430152990325630','raksith.cs23@bitsathy.ac.in',1,'RAKSITH S S','RAKSITH','S S','https://lh3.googleusercontent.com/a/ACg8ocIy6GYpN2ERqqGtOz3oY9hUV3xcAWsm98AkQ5dFDUGhJnxEkg=s96-c','supervisor','2025-03-20 12:51:05','2025-03-20 12:51:05','2025-03-20 12:51:05'),(4,'AL101','108466155066633628839','mithunram.al23@bitsathy.ac.in',1,'MITHUNRAM S U','MITHUNRAM','S U','https://lh3.googleusercontent.com/a/ACg8ocL-N5vvIFf1rCwD0Aj0mvuYkszoZY_hzMNgZKevCZeFmiM-iQ=s96-c','problemmaintenance','2025-03-20 12:51:05','2025-03-20 12:51:05','2025-03-20 12:51:05'),(5,'ME102','113493572680549530318','tharunkumar.me23@bitsathy.ac.in',1,'THARUN KUMAR P','THARUN KUMAR','P','https://lh3.googleusercontent.com/a/ACg8ocIND6OywxqTGDdUe4VGzDHCqI3lyG7ixO711CdpaJyWKs9XsA=s96-c','problemsolver','2025-03-20 12:51:05','2025-03-20 12:51:05','2025-03-20 12:51:05');
/*!40000 ALTER TABLE `google_users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `master_login`
--

DROP TABLE IF EXISTS `master_login`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `master_login` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` varchar(50) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('student','supervisor','problem','problemmaintenance','problemsolver') DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `master_login`
--

LOCK TABLES `master_login` WRITE;
/*!40000 ALTER TABLE `master_login` DISABLE KEYS */;
INSERT INTO `master_login` VALUES (1,'EI101','Jayanthan','1@gmail.com','123','student'),(2,'ME101','Yogesh','2@gmail.com','123','supervisor'),(3,'CS101','Raksith','3@gmail.com','123','problem'),(4,'AD101','Kavin','4@gmail.com','123','problemmaintenance'),(5,'AL101','Varshan','5@gmail.com','123','problemsolver');
/*!40000 ALTER TABLE `master_login` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `master_problem`
--

DROP TABLE IF EXISTS `master_problem`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `master_problem` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `Category` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `problem_title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Media_Upload` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Questions_1` varchar(2055) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Questions_2` varchar(2055) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Questions_3` varchar(2055) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Questions_4` varchar(2055) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Questions_5` varchar(2055) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `updated_by` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('Accepted','Rejected') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remarks` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pr_remarks` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pr_status` enum('Accepted', 'Rejected', 'Pending') COLLATE utf8mb4_unicode_ci DEFAULT 'Pending',
  `maintainence_id` bigint unsigned DEFAULT NULL,
  `severity` enum('Low','Medium','High') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rewards` int DEFAULT NULL,
  `deadline` datetime DEFAULT NULL,
  `assigned_to` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `assigned_by` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `assigned_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `master_problem`
--

LOCK TABLES `master_problem` WRITE;
/*!40000 ALTER TABLE `master_problem` DISABLE KEYS */;
INSERT INTO `master_problem` VALUES (19,'Productivity failure','Sample Test','Balancing coursework, extracurricular activities, and potentially a job can be difficult, leading to poor time management and missed deadlines.','http://localhost:4000/uploads/sample.png','yes','yesterday','as canteen','pipe leakage','yesterday evening','2025-03-20 12:51:05','YourUser',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),(20,'Mismanagement','Hi, Yogesh','jbjkbjbn,ljhgjlhkjfglihguyuft t bjhfgjkbjjhfghgsfd ma I','http://localhost:4000/uploads/Media_Upload-1742475231878.png','No','gdfb dn fc','fbxhngdchnfcj t','fdsh rxhtdyjmtugckm','hgjmyucmyckhmu','2025-03-20 12:53:51','YourUser',NULL,NULL,'Accepted','Yah! It should be solved Immediately!',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),(21,'Communication Issues','Communication mis match','Due to poor wifi','http://localhost:4000/uploads/Media_Upload-1744880804702.png','No','No','No','No','No','2025-04-17 09:06:44','YourUser',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),(22,'Productivity failure','Low quantity chicken','Very poor management','http://localhost:4000/uploads/Media_Upload-1744881896111.png','No','No','No','No','No','2025-04-17 09:24:56','YourUser',NULL,NULL,'Accepted','Very interesting',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `master_problem` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `master_prsolving`
--

DROP TABLE IF EXISTS `master_prsolving`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `master_prsolving` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `category` varchar(255) NOT NULL,
  `problem_title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `media_upload` varchar(255) NOT NULL,
  `questions` varchar(2055) NOT NULL,
  `status_pr` enum('pending','in_progress','completed') NOT NULL DEFAULT 'pending',
  `deadline` datetime NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` varchar(255) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `master_prsolving`
--

LOCK TABLES `master_prsolving` WRITE;
/*!40000 ALTER TABLE `master_prsolving` DISABLE KEYS */;
/*!40000 ALTER TABLE `master_prsolving` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `master_supervisor`
--

DROP TABLE IF EXISTS `master_supervisor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `master_supervisor` (
  `id` int NOT NULL AUTO_INCREMENT,
  `category` varchar(255) DEFAULT NULL,
  `problem_title` varchar(255) DEFAULT NULL,
  `status` enum('Accepted','Rejected') DEFAULT NULL,
  `remarks` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

use tqc2;
ALTER TABLE master_problem
MODIFY pr_status ENUM('Accepted', 'Rejected', 'Pending') DEFAULT 'Pending'
COLLATE utf8mb4_unicode_ci;

--
-- Dumping data for table `master_supervisor`
--

LOCK TABLES `master_supervisor` WRITE;
/*!40000 ALTER TABLE `master_supervisor` DISABLE KEYS */;
INSERT INTO `master_supervisor` VALUES (1,'React','Component Rendering Issue','Accepted',NULL,'2025-03-20 12:51:05','Your Name'),(2,'Database','MySQL Connection Error','Rejected',NULL,'2025-03-20 12:51:05','Your Name');
/*!40000 ALTER TABLE `master_supervisor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'tqc2'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-04-23 14:56:48
