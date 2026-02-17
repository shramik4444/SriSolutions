-- MySQL dump 10.13  Distrib 8.0.44, for Linux (x86_64)
--
-- Host: localhost    Database: sri_solutions
-- ------------------------------------------------------
-- Server version	8.0.44-0ubuntu0.24.04.2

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
-- Table structure for table `application_audit_log`
--

DROP TABLE IF EXISTS `application_audit_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `application_audit_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `application_id` int NOT NULL,
  `action` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `old_status` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `new_status` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `changed_by` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `changed_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_application_id` (`application_id`),
  KEY `idx_changed_at` (`changed_at`),
  CONSTRAINT `application_audit_log_ibfk_1` FOREIGN KEY (`application_id`) REFERENCES `loan_applications` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `application_audit_log`
--

LOCK TABLES `application_audit_log` WRITE;
/*!40000 ALTER TABLE `application_audit_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `application_audit_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `application_comments`
--

DROP TABLE IF EXISTS `application_comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `application_comments` (
  `id` int NOT NULL AUTO_INCREMENT,
  `application_id` int NOT NULL,
  `comment` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_by` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_application_id` (`application_id`),
  CONSTRAINT `application_comments_ibfk_1` FOREIGN KEY (`application_id`) REFERENCES `loan_applications` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `application_comments`
--

LOCK TABLES `application_comments` WRITE;
/*!40000 ALTER TABLE `application_comments` DISABLE KEYS */;
/*!40000 ALTER TABLE `application_comments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `loan_applications`
--

DROP TABLE IF EXISTS `loan_applications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `loan_applications` (
  `id` int NOT NULL AUTO_INCREMENT,
  `application_id` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `loan_type` enum('personal_loan','business_loan','home_loan','auto_loan','working_capital','od_cc','lap_loan','education_loan','commercial_vehicle','commercial_equipment','balance_transfer') COLLATE utf8mb4_unicode_ci NOT NULL,
  `full_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `contact_number` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `company_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `loan_amount` decimal(15,2) DEFAULT NULL,
  `location` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `form_data` json NOT NULL,
  `status` enum('pending','under_review','approved','rejected','contacted','documents_pending') COLLATE utf8mb4_unicode_ci DEFAULT 'pending',
  `submitted_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id`),
  UNIQUE KEY `application_id` (`application_id`),
  KEY `idx_loan_type` (`loan_type`),
  KEY `idx_status` (`status`),
  KEY `idx_submitted_at` (`submitted_at`),
  KEY `idx_email` (`email`),
  KEY `idx_contact` (`contact_number`),
  KEY `idx_application_id` (`application_id`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `loan_applications`
--

LOCK TABLES `loan_applications` WRITE;
/*!40000 ALTER TABLE `loan_applications` DISABLE KEYS */;
INSERT INTO `loan_applications` VALUES (2,'BT-2026-0001','balance_transfer','shramik','mickeykanny.mk@gmail.com','1234567893','micktronics pvt ltd',12321232.00,'hyderbad','{\"email\": \"mickeykanny.mk@gmail.com\", \"fullName\": \"shramik\", \"loanType\": \"balance_transfer\", \"location\": \"hyderbad\", \"loanAmount\": \"12321232\", \"companyName\": \"micktronics pvt ltd\", \"companyType\": \"proprietorship\", \"currentRate\": \"5\", \"topupAmount\": \"\", \"existingBank\": \"ICICI\", \"topupPurpose\": \"\", \"contactNumber\": \"1234567893\", \"annualTurnover\": \"1000000000\", \"alternateNumber\": \"3998765432\", \"existingLoanType\": \"business\", \"incorporationYear\": \"2000\", \"outstandingAmount\": \"1232210\"}','pending','2026-02-14 11:59:12','2026-02-14 11:59:12','127.0.0.1','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36'),(3,'BT-2026-0002','balance_transfer','gopi grandhi','gopi1234@gmail.com','9908264980','gopi solutions',5000000.00,'hyderabad','{\"email\": \"gopi1234@gmail.com\", \"fullName\": \"gopi grandhi\", \"loanType\": \"balance_transfer\", \"location\": \"hyderabad\", \"loanAmount\": \"5000000\", \"companyName\": \"gopi solutions \", \"companyType\": \"proprietorship\", \"currentRate\": \"3\", \"topupAmount\": \"\", \"existingBank\": \"Axis\", \"topupPurpose\": \"\", \"contactNumber\": \"9908264980\", \"annualTurnover\": \"10000000\", \"alternateNumber\": \"9908264980\", \"existingLoanType\": \"business\", \"incorporationYear\": \"2010\", \"outstandingAmount\": \"1234567\"}','pending','2026-02-16 09:29:13','2026-02-16 09:29:13','127.0.0.1','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36'),(4,'OD-2026-0001','od_cc','thiru G','thiru1234@gmail.com','9988998899','thiru solutions pvt ltd',5000000.00,'hyderabad','{\"email\": \"thiru1234@gmail.com\", \"fullName\": \"thiru G\", \"loanType\": \"od_cc\", \"location\": \"hyderabad\", \"loanAmount\": \"5000000\", \"companyName\": \"thiru solutions pvt ltd\", \"companyType\": \"proprietorship\", \"contactNumber\": \"9988998899\", \"annualTurnover\": \"20000000\", \"securedODLimit\": \"\", \"alternateNumber\": \"7788998878\", \"unsecuredODLimit\": \"\", \"incorporationYear\": \"2010\", \"securedCollateralType\": \"industrial\", \"securedCollateralDetails\": \"\"}','pending','2026-02-16 09:45:51','2026-02-16 09:45:51','127.0.0.1','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36'),(5,'PL-2026-0001','personal_loan','gowtham','gowtham1234@gmail.com','9112123333','gnxt',3000000.00,'hyderabad','{\"email\": \"gowtham1234@gmail.com\", \"fullName\": \"gowtham \", \"loanType\": \"personal_loan\", \"location\": \"hyderabad\", \"netSalary\": \"10000000\", \"loanAmount\": \"3000000\", \"companyName\": \"gnxt \", \"companyType\": \"proprietorship\", \"existingEMI\": \"500000\", \"loanPurpose\": \"home-renovation\", \"submittedAt\": \"2026-02-16T09:55:28.889Z\", \"contactNumber\": \"9112123333\", \"annualTurnover\": \"20000000\", \"workExperience\": \"10\", \"alternateNumber\": \"9344323144\", \"incorporationYear\": \"2009\"}','pending','2026-02-16 09:55:28','2026-02-16 09:55:28','127.0.0.1','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36'),(6,'HL-2026-0001','home_loan','Shramik Kanduri','shramikkanduri44@gmail.com','0950222079','shramik',40000000.00,'hyderabad','{\"email\": \"shramikkanduri44@gmail.com\", \"fullName\": \"Shramik Kanduri\", \"loanType\": \"home_loan\", \"location\": \"hyderabad\", \"loanAmount\": \"40000000\", \"companyName\": \"shramik\", \"companyType\": \"proprietorship\", \"loanPurpose\": \"construction\", \"contactNumber\": \"0950222079\", \"annualTurnover\": \"200000000\", \"alternateNumber\": \"1234567896\", \"additionalDetails\": \"i\'m constructing a home at my own place , in a 1000 sq yards place\", \"incorporationYear\": \"2000\"}','pending','2026-02-16 10:01:38','2026-02-16 10:01:38','127.0.0.1','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36'),(7,'AL-2026-0001','auto_loan','gopi grandhi','gopigrandhi12@gmail.com','9934322129','gopi designs pvt lt',5000000.00,'hyderabad','{\"email\": \"gopigrandhi12@gmail.com\", \"fullName\": \"gopi grandhi\", \"loanType\": \"auto_loan\", \"location\": \"hyderabad\", \"loanAmount\": \"5000000\", \"companyName\": \"gopi designs pvt lt\", \"companyType\": \"proprietorship\", \"vehicleType\": \"bmw \", \"autoLoanType\": \"new\", \"vehicleModel\": \"2020\", \"contactNumber\": \"9934322129\", \"annualTurnover\": \"10000000\", \"alternateNumber\": \"9888992949\", \"incorporationYear\": \"2010\"}','pending','2026-02-16 10:05:30','2026-02-16 10:05:30','127.0.0.1','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36'),(8,'WC-2026-0001','working_capital','G suresh','suresh1234@gmail.com','1234567898','gnxt soluitions pvt ltd',12000000.00,'hyderabad','{\"email\": \"suresh1234@gmail.com\", \"fullName\": \"G suresh\", \"loanType\": \"working_capital\", \"location\": \"hyderabad\", \"loanAmount\": \"12000000\", \"companyName\": \"gnxt soluitions pvt ltd\", \"companyType\": \"proprietorship\", \"contactNumber\": \"1234567898\", \"annualTurnover\": \"20000000\", \"monthlyRevenue\": \"10000000\", \"alternateNumber\": \"9876543212\", \"monthlyExpenses\": \"5000000\", \"incorporationYear\": \"2015\", \"workingCapitalPurpose\": \"\"}','pending','2026-02-16 10:09:56','2026-02-16 10:09:56','127.0.0.1','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36'),(9,'LP-2026-0001','lap_loan','kannytronics pvt ltd','shramikkanduri44@gmail.com','9502220795','kanny troncis pvt ltd',10000000.00,'hyderabad','{\"email\": \"shramikkanduri44@gmail.com\", \"fullName\": \"kannytronics pvt ltd\", \"loanType\": \"lap_loan\", \"location\": \"hyderabad\", \"loanAmount\": \"10000000\", \"companyName\": \"kanny troncis pvt ltd\", \"companyType\": \"proprietorship\", \"propertyType\": \"industrial\", \"contactNumber\": \"9502220795\", \"annualTurnover\": \"9800000000\", \"alternateNumber\": \"9876543210\", \"propertyDetails\": \"Hyderabad\", \"incorporationYear\": \"2000\"}','pending','2026-02-16 10:14:10','2026-02-16 10:14:10','127.0.0.1','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36'),(10,'CV-2026-0001','commercial_vehicle','gopi grandhi','gopigrandhi12@gmail.com','9765432123','gopi graphics solutions',9987654.00,'hyderabad','{\"email\": \"gopigrandhi12@gmail.com\", \"fullName\": \"gopi grandhi\", \"loanType\": \"commercial_vehicle\", \"location\": \"hyderabad\", \"loanAmount\": \"9987654\", \"companyName\": \"gopi graphics solutions \", \"companyType\": \"partnership\", \"contactNumber\": \"9765432123\", \"annualTurnover\": \"90000000\", \"alternateNumber\": \"9876543211\", \"vehicleCapacity\": \"20 Tonn\", \"vehicleCategory\": \"Truck\", \"vehicleLoanType\": \"new\", \"incorporationYear\": \"2005\"}','pending','2026-02-16 10:33:52','2026-02-16 10:33:52','127.0.0.1','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36'),(11,'CE-2026-0001','commercial_equipment','suresh g','suresh1234@gmail.com','9876543233','gnxt soluitions pvt ltd',7632345.00,'hyderabad','{\"email\": \"suresh1234@gmail.com\", \"fullName\": \"suresh g\", \"loanType\": \"commercial_equipment\", \"location\": \"hyderabad\", \"loanAmount\": \"7632345\", \"companyName\": \"gnxt soluitions pvt ltd\", \"companyType\": \"llp\", \"contactNumber\": \"9876543233\", \"equipmentType\": \"Computer systems\", \"annualTurnover\": \"10000000\", \"equipmentSpecs\": \"\", \"alternateNumber\": \"9876676361\", \"equipmentLoanType\": \"new\", \"equipmentSupplier\": \"\", \"incorporationYear\": \"2015\"}','pending','2026-02-16 10:37:59','2026-02-16 10:37:59','127.0.0.1','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36'),(12,'EL-2026-0001','education_loan','akhil','akhil1234@gmail.com','9543212345',NULL,NULL,NULL,'{\"email\": \"akhil1234@gmail.com\", \"fullName\": \"akhil\", \"loanType\": \"education_loan\", \"location\": \"\", \"netSalary\": \"60,000\", \"courseName\": \"M.Sc\", \"fatherName\": \"akhil father\", \"loanAmount\": \"\", \"plLocation\": \"hyderabad\", \"companyName\": \"\", \"companyType\": \"\", \"existingEMI\": \"0\", \"institution\": \"university of texas\", \"plLoanAmount\": \"4500000\", \"contactNumber\": \"9543212345\", \"plCompanyName\": \"gnxt innovations\", \"annualTurnover\": \"\", \"workExperience\": \"2\", \"alternateNumber\": \"9876543212\", \"fatherOccupation\": \"business\", \"studyDestination\": \"overseas\", \"incorporationYear\": \"\"}','pending','2026-02-16 10:50:53','2026-02-16 10:50:53','127.0.0.1','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36'),(13,'BL-2026-0001','business_loan','Shramik Kanduri','shramikkanduri44@gmail.com','9502220795','shramik infrastructure pvt ltd',40000000.00,NULL,'{\"email\": \"shramikkanduri44@gmail.com\", \"fullName\": \"Shramik Kanduri\", \"loanType\": \"business_loan\", \"loanAmount\": \"40000000\", \"companyName\": \"shramik infrastructure pvt ltd\", \"companyType\": \"proprietorship\", \"designation\": \"owner\", \"loanPurpose\": \"\", \"contactNumber\": \"9502220795\", \"preferredTime\": \"morning\", \"annualTurnover\": \"9800000000\", \"alternateNumber\": \"\", \"businessLocation\": \"hyderabad\", \"incorporationYear\": \"2000\", \"additionalComments\": \"\"}','pending','2026-02-16 10:57:56','2026-02-16 10:57:56','127.0.0.1','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36'),(14,'BL-2026-0002','business_loan','Shramik Kanduri','shramikkanduri44@gmail.com','9502220795','shramik infrastructure pvt ltd',40000000.00,NULL,'{\"email\": \"shramikkanduri44@gmail.com\", \"fullName\": \"Shramik Kanduri\", \"loanType\": \"business_loan\", \"loanAmount\": \"40000000\", \"companyName\": \"shramik infrastructure pvt ltd\", \"companyType\": \"proprietorship\", \"designation\": \"owner\", \"loanPurpose\": \"\", \"contactNumber\": \"9502220795\", \"preferredTime\": \"morning\", \"annualTurnover\": \"9800000000\", \"alternateNumber\": \"\", \"businessLocation\": \"hyderabad\", \"incorporationYear\": \"2000\", \"additionalComments\": \"\"}','pending','2026-02-16 10:58:12','2026-02-16 10:58:12','127.0.0.1','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36'),(15,'BL-2026-0003','business_loan','Shramik Kanduri','shramikkanduri44@gmail.com','9502220795','shramik infrastructure pvt ltd',40000000.00,NULL,'{\"email\": \"shramikkanduri44@gmail.com\", \"fullName\": \"Shramik Kanduri\", \"loanType\": \"business_loan\", \"loanAmount\": \"40000000\", \"companyName\": \"shramik infrastructure pvt ltd\", \"companyType\": \"proprietorship\", \"designation\": \"owner\", \"loanPurpose\": \"\", \"contactNumber\": \"9502220795\", \"preferredTime\": \"afternoon\", \"annualTurnover\": \"1000000000\", \"alternateNumber\": \"\", \"businessLocation\": \"hyderabad\", \"incorporationYear\": \"2000\", \"additionalComments\": \"\"}','pending','2026-02-16 10:59:04','2026-02-16 10:59:04','127.0.0.1','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36'),(16,'BL-2026-0004','business_loan','Shramik Kanduri','shramikkanduri44@gmail.com','9502220795','shramik infrastructure pvt ltd',40000000.00,NULL,'{\"email\": \"shramikkanduri44@gmail.com\", \"fullName\": \"Shramik Kanduri\", \"loanType\": \"business_loan\", \"loanAmount\": \"40000000\", \"companyName\": \"shramik infrastructure pvt ltd\", \"companyType\": \"proprietorship\", \"designation\": \"owner\", \"loanPurpose\": \"\", \"contactNumber\": \"9502220795\", \"preferredTime\": \"afternoon\", \"annualTurnover\": \"1000000000\", \"alternateNumber\": \"\", \"businessLocation\": \"hyderabad\", \"incorporationYear\": \"2000\", \"additionalComments\": \"\"}','pending','2026-02-16 11:02:09','2026-02-16 11:02:09','127.0.0.1','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36'),(17,'BL-2026-0005','business_loan','Shramik Kanduri','shramikkanduri44@gmail.com','9502220795','shramik infrastructure pvt ltd',5000000.00,NULL,'{\"email\": \"shramikkanduri44@gmail.com\", \"fullName\": \"Shramik Kanduri\", \"loanType\": \"business_loan\", \"loanAmount\": \"5000000\", \"companyName\": \"shramik infrastructure pvt ltd\", \"companyType\": \"proprietorship\", \"designation\": \"owner\", \"loanPurpose\": \"\", \"contactNumber\": \"9502220795\", \"preferredTime\": \"morning\", \"annualTurnover\": \"9800000000\", \"alternateNumber\": \"9502220795\", \"businessLocation\": \"hyderabad\", \"incorporationYear\": \"2000\", \"additionalComments\": \"\"}','pending','2026-02-16 11:03:41','2026-02-16 11:03:41','127.0.0.1','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36'),(18,'BL-2026-0006','business_loan','Shramik Kanduri','shramikkanduri44@gmail.com','9502220795','shramik infrastructure pvt ltd',5000000.00,NULL,'{\"email\": \"shramikkanduri44@gmail.com\", \"fullName\": \"Shramik Kanduri\", \"loanType\": \"business_loan\", \"loanAmount\": \"5000000\", \"companyName\": \"shramik infrastructure pvt ltd\", \"companyType\": \"proprietorship\", \"designation\": \"owner\", \"loanPurpose\": \"\", \"contactNumber\": \"9502220795\", \"preferredTime\": \"morning\", \"annualTurnover\": \"9800000000\", \"alternateNumber\": \"9502220795\", \"businessLocation\": \"hyderabad\", \"incorporationYear\": \"2000\", \"additionalComments\": \"\"}','pending','2026-02-16 11:06:30','2026-02-16 11:06:30','127.0.0.1','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36'),(19,'BL-2026-0007','business_loan','Shramik Kanduri','shramikkanduri44@gmail.com','9502220795','shramik infrastructure pvt ltd',12345677.00,NULL,'{\"email\": \"shramikkanduri44@gmail.com\", \"fullName\": \"Shramik Kanduri\", \"loanType\": \"business_loan\", \"loanAmount\": \"12345677\", \"companyName\": \"shramik infrastructure pvt ltd\", \"companyType\": \"proprietorship\", \"designation\": \"owner\", \"loanPurpose\": \"\", \"contactNumber\": \"9502220795\", \"preferredTime\": \"afternoon\", \"annualTurnover\": \"1000000000\", \"alternateNumber\": \"9876543211\", \"businessLocation\": \"hyderabad\", \"incorporationYear\": \"2000\", \"additionalComments\": \"\"}','pending','2026-02-16 11:07:22','2026-02-16 11:07:22','127.0.0.1','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36'),(20,'BL-2026-0008','business_loan','Shramik Kanduri','shramikkanduri44@gmail.com','9502220795','shramik infrastructure pvt ltd',76543210.00,NULL,'{\"email\": \"shramikkanduri44@gmail.com\", \"fullName\": \"Shramik Kanduri\", \"loanType\": \"business_loan\", \"loanAmount\": \"76543210\", \"companyName\": \"shramik infrastructure pvt ltd\", \"companyType\": \"proprietorship\", \"designation\": \"owner\", \"loanPurpose\": \"\", \"contactNumber\": \"9502220795\", \"preferredTime\": \"morning\", \"annualTurnover\": \"9800000000\", \"alternateNumber\": \"\", \"businessLocation\": \"hyderabad\", \"incorporationYear\": \"2000\", \"additionalComments\": \"\"}','pending','2026-02-16 11:13:52','2026-02-16 11:13:52','127.0.0.1','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36'),(21,'BL-2026-0009','business_loan','Shramik Kanduri','shramikkanduri44@gmail.com','9502220795','shramik infrastructure pvt ltd',12000000.00,NULL,'{\"email\": \"shramikkanduri44@gmail.com\", \"fullName\": \"Shramik Kanduri\", \"loanType\": \"business_loan\", \"loanAmount\": \"12000000\", \"companyName\": \"shramik infrastructure pvt ltd\", \"companyType\": \"proprietorship\", \"designation\": \"owner\", \"loanPurpose\": \"\", \"contactNumber\": \"9502220795\", \"preferredTime\": \"morning\", \"annualTurnover\": \"1000000000\", \"alternateNumber\": \"\", \"businessLocation\": \"hyderabad\", \"incorporationYear\": \"2000\", \"additionalComments\": \"\"}','pending','2026-02-16 11:15:44','2026-02-16 11:15:44','127.0.0.1','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36'),(22,'BL-2026-0010','business_loan','Shramik Kanduri','shramikkanduri44@gmail.com','9502220795','shramik infrastructure pvt ltd',12000000.00,NULL,'{\"email\": \"shramikkanduri44@gmail.com\", \"fullName\": \"Shramik Kanduri\", \"loanType\": \"business_loan\", \"loanAmount\": \"12000000\", \"companyName\": \"shramik infrastructure pvt ltd\", \"companyType\": \"proprietorship\", \"designation\": \"owner\", \"loanPurpose\": \"\", \"contactNumber\": \"9502220795\", \"preferredTime\": \"morning\", \"annualTurnover\": \"1000000000\", \"alternateNumber\": \"\", \"businessLocation\": \"hyderabad\", \"incorporationYear\": \"2000\", \"additionalComments\": \"\"}','pending','2026-02-16 11:18:16','2026-02-16 11:18:16','127.0.0.1','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36'),(23,'BL-2026-0011','business_loan','Shramik Kanduri','shramikkanduri44@gmail.com','9502220795','shramik infrastructure pvt ltd',40000000.00,NULL,'{\"email\": \"shramikkanduri44@gmail.com\", \"fullName\": \"Shramik Kanduri\", \"loanType\": \"business_loan\", \"loanAmount\": \"40000000\", \"companyName\": \"shramik infrastructure pvt ltd\", \"companyType\": \"proprietorship\", \"designation\": \"owner\", \"loanPurpose\": \"\", \"contactNumber\": \"9502220795\", \"preferredTime\": \"afternoon\", \"annualTurnover\": \"1000000000\", \"alternateNumber\": \"\", \"businessLocation\": \"hyderabad\", \"incorporationYear\": \"2000\", \"additionalComments\": \"\"}','pending','2026-02-16 12:07:48','2026-02-16 12:07:48','127.0.0.1','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36'),(24,'PL-2026-0002','personal_loan','mickey marx','shramikkanduri44@gmail.com','9876543210','shramik infrastructure pvt ltd',10000000.00,'hyderabad','{\"email\": \"shramikkanduri44@gmail.com\", \"fullName\": \"mickey marx\", \"loanType\": \"personal_loan\", \"location\": \"hyderabad\", \"netSalary\": \"10000000\", \"loanAmount\": \"10000000\", \"companyName\": \"shramik infrastructure pvt ltd\", \"companyType\": \"proprietorship\", \"existingEMI\": \"\", \"loanPurpose\": \"travel\", \"submittedAt\": \"2026-02-16T15:11:11.761Z\", \"contactNumber\": \"9876543210\", \"annualTurnover\": \"444444444\", \"workExperience\": \"10\", \"alternateNumber\": \"9876543212\", \"incorporationYear\": \"2000\"}','pending','2026-02-16 15:11:11','2026-02-16 15:11:11','127.0.0.1','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36');
/*!40000 ALTER TABLE `loan_applications` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-02-16 21:44:56
