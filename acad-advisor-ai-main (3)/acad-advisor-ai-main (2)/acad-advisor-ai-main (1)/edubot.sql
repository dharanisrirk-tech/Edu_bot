-- MySQL Dump for EduBot AI Academic Advisor Database
-- Database: edubot_ai

CREATE DATABASE IF NOT EXISTS `edubot_ai`;
USE `edubot_ai`;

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
-- Table structure for table `students`
--
DROP TABLE IF EXISTS `students`;
CREATE TABLE `students` (
  `id` int NOT NULL AUTO_INCREMENT,
  `sin_number` varchar(20) NOT NULL,
  `register_number` varchar(30) NOT NULL,
  `name` varchar(100) NOT NULL,
  `department` varchar(50) DEFAULT NULL,
  `batch` varchar(20) DEFAULT NULL,
  `section` varchar(10) DEFAULT NULL,
  `year` int DEFAULT NULL,
  `attendance` decimal(5,2) DEFAULT '0.00',
  `overall_cgpa` decimal(4,2) DEFAULT '0.00',
  `phone` varchar(20) DEFAULT NULL,
  `parent_phone` varchar(20) DEFAULT NULL,
  `personal_email` varchar(100) DEFAULT NULL,
  `college_email` varchar(100) DEFAULT NULL,
  `address` text,
  `gender` varchar(20) DEFAULT NULL,
  `blood_group` varchar(10) DEFAULT NULL,
  `dob` varchar(20) DEFAULT NULL,
  `password` varchar(100) DEFAULT 'student@123',
  PRIMARY KEY (`id`),
  UNIQUE KEY `sin_number` (`sin_number`),
  UNIQUE KEY `register_number` (`register_number`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

LOCK TABLES `students` WRITE;
/*!40000 ALTER TABLE `students` DISABLE KEYS */;
INSERT INTO `students` (`id`, `sin_number`, `register_number`, `name`, `department`, `batch`, `section`, `year`, `attendance`, `overall_cgpa`, `phone`, `parent_phone`, `personal_email`, `college_email`, `address`, `gender`, `blood_group`, `dob`, `password`) VALUES
(1,'E23AI010','2303732724322033','Vinothini S','AI&DS','2023-2027','A',3,92.00,7.75,'8610997234','9384387178','vinothinis357@gmail.com','e23ai010@shanmugha.edu.in','No 13, Anna Pudhu Colony, Modakkurichi, Erode - 638104','Female','O+','27-05-2006','student@123'),
(2,'E23AI016','2303732724322004','Ammu R','AI&DS','2023-2027','A',3,95.00,8.50,'6381229682','8270239875','ammudeepika007@gmail.com','e23ai016@shanmugha.edu.in','Murugan Kovil Street, Sethiyathope, Cuddalore - 608702','Female','A1+','04-09-2005','student@123'),
(3,'E23AI046','2303732724322007','R K Dharani Sri','AI&DS','2023-2027','A',3,90.00,9.06,'6369381417','6379478061','dharanisrirk@gmail.com','e23ai046@shanmugha.edu.in','26, Kamaraj Nagar, 1st Street, Bhavani (Erode District)','Female','B+','27-12-2005','student@123'),
(4,'E23AI048','2303732724322002','Abinaya K','AI&DS','2023-2027','A',3,92.00,8.50,'7502932020','9842919345','k.abinaya7kanagaraj@gmail.com','e23ai048@shanmugha.edu.in','76 F1, Chokkaramman Nagar, Bhavani - 638301','Female','A1+','05-03-2006','student@123');
/*!40000 ALTER TABLE `students` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `staff`
--
DROP TABLE IF EXISTS `staff`;
CREATE TABLE `staff` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password` varchar(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `department` varchar(50) DEFAULT NULL,
  `role` varchar(50) DEFAULT 'Staff',
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

LOCK TABLES `staff` WRITE;
/*!40000 ALTER TABLE `staff` DISABLE KEYS */;
INSERT INTO `staff` (`id`, `username`, `password`, `name`, `department`, `role`) VALUES
(1,'ASHA','STAFF@123','Asha','AI&DS','Staff');
/*!40000 ALTER TABLE `staff` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `semester_cgpa`
--
DROP TABLE IF EXISTS `semester_cgpa`;
CREATE TABLE `semester_cgpa` (
  `id` int NOT NULL AUTO_INCREMENT,
  `student_id` int DEFAULT NULL,
  `semester` int DEFAULT NULL,
  `cgpa` decimal(4,2) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `student_id` (`student_id`),
  CONSTRAINT `semester_cgpa_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

LOCK TABLES `semester_cgpa` WRITE;
/*!40000 ALTER TABLE `semester_cgpa` DISABLE KEYS */;
INSERT INTO `semester_cgpa` (`id`, `student_id`, `semester`, `cgpa`) VALUES
(1,1,1,7.73),(2,1,2,7.57),(3,1,3,7.88),(4,1,4,7.90),(5,1,5,7.71),
(6,2,1,8.90),(7,2,2,8.60),(8,2,3,7.90),(9,2,4,8.30),(10,2,5,8.60),
(11,3,1,8.88),(12,3,2,9.04),(13,3,3,8.86),(14,3,4,9.04),(15,3,5,9.06),
(16,4,1,8.17),(17,4,2,7.79),(18,4,3,7.83),(19,4,4,8.36),(20,4,5,8.50);
/*!40000 ALTER TABLE `semester_cgpa` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `subjects`
--
DROP TABLE IF EXISTS `subjects`;
CREATE TABLE `subjects` (
  `id` int NOT NULL AUTO_INCREMENT,
  `student_id` int DEFAULT NULL,
  `semester` int DEFAULT NULL,
  `subject_code` varchar(30) DEFAULT NULL,
  `subject_name` varchar(150) DEFAULT NULL,
  `grade` varchar(5) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `student_id` (`student_id`),
  CONSTRAINT `subjects_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=141 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

LOCK TABLES `subjects` WRITE;
/*!40000 ALTER TABLE `subjects` DISABLE KEYS */;
INSERT INTO `subjects` (`id`, `student_id`, `semester`, `subject_code`, `subject_name`, `grade`) VALUES
(1,1,1,'23EN101','Communicative English','B+'),(2,1,1,'23MA201','Engineering Mathematics I','B+'),(3,1,1,'23PH202','Physics for Information Science','B+'),(4,1,1,'23CS301','Python Programming','A'),(5,1,1,'23CY201','Chemistry for Engineers','A'),(6,1,1,'23TA101','Heritage of Tamil','A'),(7,1,1,'23PC201','Physics and Chemistry Laboratory','A+'),(8,1,1,'23CS302','Python Programming Laboratory','A'),(9,1,2,'23MA202','Engineering Mathematics II','C'),(10,1,2,'23EC301','BEEE','U'),(11,1,2,'23CS401','Data Structures and Algorithms','A'),(12,1,2,'23IT301','Programming in C','B+'),(13,1,2,'23ME301','Engineering Graphics','U'),(14,1,2,'23TA102','Tamils and Technology','A'),(15,1,2,'23HS701','Soft Skill I','B+'),(16,1,2,'23CS402','DSA Laboratory','A+'),(17,1,2,'23ME302','EP Laboratory','A+'),(18,1,3,'23MA203','Discrete Mathematics','B+'),(19,1,3,'23CS404','Operating Systems','A'),(20,1,3,'23CS403','Computer Networks','B+'),(21,1,3,'23CS405','Design and Analysis of Algorithm','A'),(22,1,3,'23IT402','DBMS','A'),(23,1,3,'23EC304','DPCO','A'),(24,1,3,'23IT702','DBMS Laboratory','O'),(25,1,3,'23HS702','Soft Skill II','A'),(26,1,4,'23EC301','BEEE','B+'),(27,1,4,'23ME301','Engineering Graphics','A'),(28,1,4,'23AD401','Artificial Intelligence','B+'),(29,1,4,'NPT406','Programming in Java','B+'),(30,1,4,'23MA205','Probability, Queuing Theory and Statistics','B+'),(31,1,4,'23AD406','Data Mining and Data Warehousing','A'),(32,1,4,'23HS101','Universal Human Values II','A+'),(33,1,4,'23ME701','Design Thinking','A'),(34,1,4,'23CS409','OOPS Laboratory','O'),(35,1,4,'23AD407','AI Laboratory','O'),(36,2,1,'23EN101','Communicative English','A'),(37,2,1,'23MA201','Engineering Mathematics I','U'),(38,2,1,'23PH202','Physics for Information Science','A'),(39,2,1,'23CS301','Python Programming','B'),(40,2,1,'23CY201','Chemistry for Engineers','A+'),(41,2,1,'23TA101','Heritage of Tamil','A'),(42,2,1,'23PC201','Physics and Chemistry Laboratory','B+'),(43,2,1,'23CS301','Python Programming Laboratory','B+'),(44,2,2,'23MA201','Engineering Mathematics I','B'),(45,2,2,'23MA202','Engineering Mathematics II','B+'),(46,2,2,'23EC301','BEEE','A'),(47,2,2,'23CS401','Data Structures and Algorithms','A'),(48,2,2,'23IT301','Programming in C','A+'),(49,2,2,'23ME301','Engineering Graphics','A'),(50,2,2,'23TA102','Tamils and Technology','A'),(51,2,2,'23HS701','Soft Skill I','A'),(52,2,2,'23CS402','DSA Laboratory','A'),(53,2,2,'23ME302','EP Laboratory','O'),(54,2,3,'23MA203','Discrete Mathematics','A'),(55,2,3,'23CS404','Operating Systems','A+'),(56,2,3,'23CS403','Computer Networks','B+'),(57,2,3,'23CS405','Design and Analysis of Algorithm','O'),(58,2,3,'23IT402','DBMS','B+'),(59,2,3,'23EC304','DPCO','B'),(60,2,3,'23IT403','DBMS Laboratory','A'),(61,2,3,'23HS702','Soft Skill II','A'),(62,2,4,'23AD401','Artificial Intelligence','A'),(63,2,4,'NPT406','Programming in Java','B'),(64,2,4,'23MA205','Probability, Queuing Theory and Statistics','B+'),(65,2,4,'23AD406','Data Mining and Data Warehousing','A'),(66,2,4,'23HS101','Universal Human Values II','B+'),(67,2,4,'23ME701','Design Thinking','A'),(68,2,4,'23CS407','Software Engineering','A'),(69,2,4,'23CS409','OOPS Laboratory','O'),(70,2,4,'23AD407','AI Laboratory','A'),(71,3,1,'23EN101','Communicative English','A'),(72,3,1,'23MA201','Engineering Mathematics I','A+'),(73,3,1,'23PH202','Physics for Information Science','A'),(74,3,1,'23CS301','Python Programming','A+'),(75,3,1,'23CY201','Chemistry for Engineers','A+'),(76,3,1,'23TA101','Heritage of Tamil','A'),(77,3,1,'23PC201','Physics and Chemistry Laboratory','O'),(78,3,1,'23CS302','Python Programming Laboratory','A+'),(79,3,2,'23MA202','Engineering Mathematics II','O'),(80,3,2,'23EC301','BEEE','A+'),(81,3,2,'23CS401','Data Structures and Algorithms','O'),(82,3,2,'23IT301','Programming in C','A'),(83,3,2,'23ME301','Engineering Graphics','A'),(84,3,2,'23TA101','Tamils and Technology','A+'),(85,3,2,'23HS701','Soft Skill I','B+'),(86,3,2,'23CS402','DSA Laboratory','O'),(87,3,2,'23MA302','EP Laboratory','O'),(88,3,3,'23MA203','Discrete Mathematics','A'),(89,3,3,'23CS404','Operating Systems','U'),(90,3,3,'23CS403','Computer Networks','O'),(91,3,3,'23CS405','Design and Analysis of Algorithm','A+'),(92,3,3,'23IT402','DBMS','O'),(93,3,3,'23EC304','DPCO','A+'),(94,3,3,'23IT403','DBMS Laboratory','O'),(95,3,3,'23HS702','Soft Skill II','A'),(96,3,4,'23AD401','Artificial Intelligence','O'),(97,3,4,'NPT406','Programming in Java','B+'),(98,3,4,'23CS404','Operating System','A+'),(99,3,4,'23MA205','Probability, Queuing Theory and Statistics','O'),(100,3,4,'23AD406','Data Mining and Data Warehousing','A+'),(101,3,4,'23HS101','Universal Human Values II','O'),(102,3,4,'23ME701','Design Thinking','O'),(103,3,4,'23CS407','Software Engineering','A'),(104,3,4,'23CS409','OOPS Laboratory','A'),(105,3,4,'23AD407','AI Laboratory','O'),(106,4,1,'23EN101','Communicative English','A'),(107,4,1,'23MA201','Engineering Mathematics I','U'),(108,4,1,'23PH202','Physics for Information Science','A'),(109,4,1,'23CS301','Python Programming','B+'),(110,4,1,'23CY201','Chemistry for Engineers','A'),(111,4,1,'23TA101','Heritage of Tamil','A'),(112,4,1,'23PC201','Physics and Chemistry Laboratory','A+'),(113,4,1,'23CS302','Python Programming Laboratory','A+'),(114,4,2,'23MA201','Engineering Mathematics','A'),(115,4,2,'23MA202','Engineering Mathematics II','B+'),(116,4,2,'23EC301','BEEE','A'),(117,4,2,'23CS401','Data Structures and Algorithms','A'),(118,4,2,'23IT301','Programming in C','B+'),(119,4,2,'23ME301','Engineering Graphics','A'),(120,4,2,'23TA102','Tamils and Technology','A'),(121,4,2,'23HS701','Soft Skill I','B+'),(122,4,2,'23CS402','DSA Laboratory','A+'),(123,4,2,'23ME302','EP Laboratory','A+'),(124,4,3,'23MA203','Discrete Mathematics','B'),(125,4,3,'23CS404','Operating Systems','A'),(126,4,3,'23CS403','Computer Networks','A+'),(127,4,3,'23CS405','Design and Analysis of Algorithm','A'),(128,4,3,'23IT402','DBMS','B+'),(129,4,3,'23EC304','DPCO','A'),(130,4,3,'23IT403','DBMS Laboratory','O'),(131,4,3,'23HS702','Soft Skill II','A'),(132,4,4,'23AD401','Artificial Intelligence','A+'),(133,4,4,'NPT406','Programming in Java','B+'),(134,4,4,'23MA205','Probability, Queuing Theory and Statistics','A'),(135,4,4,'23AD406','Data Mining and Data Warehousing','A'),(136,4,4,'23HS101','Universal Human Values II','A+'),(137,4,4,'23ME701','Design Thinking','A'),(138,4,4,'23CS407','Software Engineering','A'),(139,4,4,'23CS409','OOPS Laboratory','O'),(140,4,4,'23AD407','AI Laboratory','O');
/*!40000 ALTER TABLE `subjects` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `skills`
--
DROP TABLE IF EXISTS `skills`;
CREATE TABLE `skills` (
  `id` int NOT NULL AUTO_INCREMENT,
  `student_id` int DEFAULT NULL,
  `skill_name` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `student_id` (`student_id`),
  CONSTRAINT `skills_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

LOCK TABLES `skills` WRITE;
/*!40000 ALTER TABLE `skills` DISABLE KEYS */;
INSERT INTO `skills` (`id`, `student_id`, `skill_name`) VALUES
(1,1,'Python'),(2,1,'C'),(3,1,'Java'),(4,1,'SQL'),
(5,2,'Python'),(6,2,'Data Analysis'),
(7,3,'Figma'),(8,3,'Java'),(9,3,'HTML CSS'),
(10,4,'Python'),(11,4,'React'),(12,4,'SQL');
/*!40000 ALTER TABLE `skills` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `achievements`
--
DROP TABLE IF EXISTS `achievements`;
CREATE TABLE `achievements` (
  `id` int NOT NULL AUTO_INCREMENT,
  `student_id` int DEFAULT NULL,
  `achievement` text,
  PRIMARY KEY (`id`),
  KEY `student_id` (`student_id`),
  CONSTRAINT `achievements_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

LOCK TABLES `achievements` WRITE;
/*!40000 ALTER TABLE `achievements` DISABLE KEYS */;
INSERT INTO `achievements` (`id`, `student_id`, `achievement`) VALUES
(1,1,'NPTEL Certificate in Programming in Java'),(2,1,'NPTEL Certificate in Cloud Computing'),(3,1,'Simplilearn Certificate in UI & UX'),(4,1,'Workshop Certificate at Nandha College'),
(5,2,'NPTEL Certificate in Programming in Java'),(6,2,'NPTEL Certificate in Cloud Computing'),(7,2,'Simplilearn Certificate in UI & UX'),(8,2,'Workshop Certificate at PSG College'),
(9,3,'NPTEL Certificate in Programming in Java'),(10,3,'NPTEL Certificate in Cloud Computing'),(11,3,'Simplilearn Basics in HTML, CSS, JS'),(12,3,'Workshop Certificate at PSG College'),
(13,4,'NPTEL Certificate in Programming in Java'),(14,4,'NPTEL Certificate in Cloud Computing'),(15,4,'Simplilearn Basics in Cyber'),(16,4,'Workshop Certificate at PSG');
/*!40000 ALTER TABLE `achievements` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `arrears`
--
DROP TABLE IF EXISTS `arrears`;
CREATE TABLE `arrears` (
  `id` int NOT NULL AUTO_INCREMENT,
  `student_id` int DEFAULT NULL,
  `subject_code` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `student_id` (`student_id`),
  CONSTRAINT `arrears_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

LOCK TABLES `arrears` WRITE;
/*!40000 ALTER TABLE `arrears` DISABLE KEYS */;
/*!40000 ALTER TABLE `arrears` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chat_history`
--
DROP TABLE IF EXISTS `chat_history`;
CREATE TABLE `chat_history` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_type` varchar(20) DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  `question` text,
  `answer` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

LOCK TABLES `chat_history` WRITE;
/*!40000 ALTER TABLE `chat_history` DISABLE KEYS */;
/*!40000 ALTER TABLE `chat_history` ENABLE KEYS */;
UNLOCK TABLES;

/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;
/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
