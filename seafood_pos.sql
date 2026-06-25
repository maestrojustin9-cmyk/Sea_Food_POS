CREATE DATABASE  IF NOT EXISTS `seafood_pos` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `seafood_pos`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: seafood_pos
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `audit_logs`
--

DROP TABLE IF EXISTS `audit_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `audit_logs` (
  `log_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `action` varchar(255) NOT NULL,
  `table_name` varchar(50) DEFAULT NULL,
  `record_id` int DEFAULT NULL,
  `log_time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`log_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `audit_logs_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=262 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `audit_logs`
--

LOCK TABLES `audit_logs` WRITE;
/*!40000 ALTER TABLE `audit_logs` DISABLE KEYS */;
INSERT INTO `audit_logs` VALUES (223,1,'Opened Admin Dashboard',NULL,NULL,'2026-06-23 12:10:58'),(224,1,'Admin Logged Out',NULL,NULL,'2026-06-23 12:11:07'),(225,1,'Opened Admin Dashboard',NULL,NULL,'2026-06-23 12:23:15'),(226,1,'Admin Logged Out',NULL,NULL,'2026-06-23 12:24:42'),(231,1,'Opened Admin Dashboard',NULL,NULL,'2026-06-24 23:23:02'),(232,1,'Admin Logged Out',NULL,NULL,'2026-06-24 23:25:32'),(233,1,'Opened Admin Dashboard',NULL,NULL,'2026-06-24 23:34:29'),(234,1,'Admin Logged Out',NULL,NULL,'2026-06-24 23:35:37'),(235,1,'Opened Admin Dashboard',NULL,NULL,'2026-06-25 06:27:43'),(236,1,'Admin Logged Out',NULL,NULL,'2026-06-25 06:28:20'),(237,1,'Opened Admin Dashboard',NULL,NULL,'2026-06-25 07:57:25'),(238,1,'Admin Logged Out',NULL,NULL,'2026-06-25 07:58:28'),(239,1,'Opened Admin Dashboard',NULL,NULL,'2026-06-25 08:07:22'),(240,1,'Admin Logged Out',NULL,NULL,'2026-06-25 08:08:24'),(241,1,'Opened Admin Dashboard',NULL,NULL,'2026-06-25 08:11:17'),(242,1,'Admin Logged Out',NULL,NULL,'2026-06-25 08:12:29'),(243,1,'Opened Admin Dashboard',NULL,NULL,'2026-06-25 08:27:47'),(244,1,'Admin Logged Out',NULL,NULL,'2026-06-25 08:28:28'),(245,1,'Opened Admin Dashboard',NULL,NULL,'2026-06-25 08:29:38'),(246,1,'Admin Logged Out',NULL,NULL,'2026-06-25 08:30:47'),(247,1,'Opened Admin Dashboard',NULL,NULL,'2026-06-25 08:47:35'),(248,1,'Admin Logged Out',NULL,NULL,'2026-06-25 08:48:06'),(249,1,'Opened Admin Dashboard',NULL,NULL,'2026-06-25 08:54:10'),(250,1,'Admin Logged Out',NULL,NULL,'2026-06-25 08:54:32'),(251,1,'Opened Admin Dashboard',NULL,NULL,'2026-06-25 08:57:11'),(252,1,'Opened Admin Dashboard',NULL,NULL,'2026-06-25 10:16:18'),(253,1,'Opened Admin Dashboard',NULL,NULL,'2026-06-25 10:26:27'),(254,1,'Opened Admin Dashboard',NULL,NULL,'2026-06-25 10:38:37'),(255,1,'Admin Logged Out',NULL,NULL,'2026-06-25 10:43:40'),(256,1,'Opened Admin Dashboard',NULL,NULL,'2026-06-25 11:02:42'),(257,1,'Admin Logged Out',NULL,NULL,'2026-06-25 11:13:12'),(258,1,'Opened Admin Dashboard',NULL,NULL,'2026-06-25 11:53:28'),(259,1,'Admin Logged Out',NULL,NULL,'2026-06-25 11:54:11'),(260,1,'Opened Admin Dashboard',NULL,NULL,'2026-06-25 13:18:29'),(261,1,'Admin Logged Out',NULL,NULL,'2026-06-25 13:30:49');
/*!40000 ALTER TABLE `audit_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `category_id` int NOT NULL AUTO_INCREMENT,
  `category_name` varchar(50) NOT NULL,
  PRIMARY KEY (`category_id`),
  UNIQUE KEY `category_name` (`category_name`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (3,'Crustaceans'),(1,'Fish'),(5,'Other Seafood'),(2,'Shellfish'),(4,'Squid & Cephalopods');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customers`
--

DROP TABLE IF EXISTS `customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customers` (
  `customer_id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `address` varchar(200) DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`customer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customers`
--

LOCK TABLES `customers` WRITE;
/*!40000 ALTER TABLE `customers` DISABLE KEYS */;
INSERT INTO `customers` VALUES (1,'Giorno','','8990999','','2026-06-22 22:12:41'),(2,'enrique','','',NULL,'2026-06-22 22:14:50'),(3,'Kurt','','','','2026-06-25 08:29:03'),(4,'Dan','','','','2026-06-25 10:58:40'),(5,'Dan','Lucas','12345678','Signal','2026-06-25 10:59:00'),(7,'lance','','','','2026-06-25 11:13:56'),(8,'kilo','','','','2026-06-25 13:17:59');
/*!40000 ALTER TABLE `customers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `expenses`
--

DROP TABLE IF EXISTS `expenses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `expenses` (
  `expense_id` int NOT NULL AUTO_INCREMENT,
  `expense_name` varchar(100) NOT NULL,
  `category` enum('transport','ice_supply','packaging','procurement','miscellaneous') NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `description` text,
  `recorded_by` int NOT NULL,
  `expense_date` date NOT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`expense_id`),
  KEY `recorded_by` (`recorded_by`),
  CONSTRAINT `expenses_ibfk_1` FOREIGN KEY (`recorded_by`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `expenses`
--

LOCK TABLES `expenses` WRITE;
/*!40000 ALTER TABLE `expenses` DISABLE KEYS */;
INSERT INTO `expenses` VALUES (1,'Fish Delivery Fee','transport',250.00,'Delivery from Navotas Fish Port',1,'2025-06-01','2026-06-25 10:33:26'),(2,'Ice Supply','ice_supply',180.00,'Crushed ice for display freezers',1,'2025-06-02','2026-06-25 10:33:26'),(3,'Plastic Bags Restock','packaging',320.00,'Medium and large plastic bags',1,'2025-06-03','2026-06-25 10:33:26'),(4,'Supplier Payment','procurement',1500.00,'Partial payment to Ocean Fresh',1,'2025-06-04','2026-06-25 10:33:26'),(5,'Electricity Bill','miscellaneous',890.00,'Monthly electric bill share',1,'2025-06-05','2026-06-25 10:33:26');
/*!40000 ALTER TABLE `expenses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventory`
--

DROP TABLE IF EXISTS `inventory`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventory` (
  `inventory_id` int NOT NULL AUTO_INCREMENT,
  `product_id` int NOT NULL,
  `batch_quantity` int NOT NULL DEFAULT '0',
  `expiration_date` date DEFAULT NULL,
  `received_date` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`inventory_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `inventory_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventory`
--

LOCK TABLES `inventory` WRITE;
/*!40000 ALTER TABLE `inventory` DISABLE KEYS */;
INSERT INTO `inventory` VALUES (1,1,42,'2026-06-15','2026-06-12 14:54:35'),(2,2,76,'2026-06-16','2026-06-12 14:54:35'),(3,3,28,'2026-06-14','2026-06-12 14:54:35'),(4,4,58,'2026-06-15','2026-06-12 14:54:35'),(5,5,39,'2026-06-15','2026-06-12 14:54:35'),(6,6,50,NULL,'2026-06-25 00:00:00'),(7,7,48,NULL,'2026-06-25 00:00:00'),(8,8,49,NULL,'2026-06-25 00:00:00'),(9,9,47,NULL,'2026-06-25 00:00:00'),(10,10,50,NULL,'2026-06-25 00:00:00'),(11,11,50,NULL,'2026-06-25 00:00:00');
/*!40000 ALTER TABLE `inventory` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventory_adjustments`
--

DROP TABLE IF EXISTS `inventory_adjustments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventory_adjustments` (
  `adjustment_id` int NOT NULL AUTO_INCREMENT,
  `product_id` int NOT NULL,
  `adjusted_by` int NOT NULL,
  `adjustment_type` enum('add','deduct','spoiled','expired','damaged') NOT NULL,
  `quantity` int NOT NULL,
  `reason` varchar(255) DEFAULT NULL,
  `adjusted_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`adjustment_id`),
  KEY `product_id` (`product_id`),
  KEY `adjusted_by` (`adjusted_by`),
  CONSTRAINT `inventory_adjustments_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`),
  CONSTRAINT `inventory_adjustments_ibfk_2` FOREIGN KEY (`adjusted_by`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventory_adjustments`
--

LOCK TABLES `inventory_adjustments` WRITE;
/*!40000 ALTER TABLE `inventory_adjustments` DISABLE KEYS */;
/*!40000 ALTER TABLE `inventory_adjustments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `login_logs`
--

DROP TABLE IF EXISTS `login_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `login_logs` (
  `log_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `action` enum('login','logout') NOT NULL,
  `log_time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`log_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `login_logs_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=131 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `login_logs`
--

LOCK TABLES `login_logs` WRITE;
/*!40000 ALTER TABLE `login_logs` DISABLE KEYS */;
INSERT INTO `login_logs` VALUES (89,1,'login','2026-06-23 12:10:58'),(90,1,'logout','2026-06-23 12:11:07'),(91,2,'login','2026-06-23 12:13:30'),(92,2,'login','2026-06-23 12:22:16'),(93,1,'login','2026-06-23 12:23:15'),(94,1,'logout','2026-06-23 12:24:42'),(97,1,'login','2026-06-24 23:23:02'),(98,1,'logout','2026-06-24 23:25:32'),(99,1,'login','2026-06-24 23:34:29'),(100,1,'logout','2026-06-24 23:35:37'),(101,1,'login','2026-06-25 06:27:43'),(102,1,'logout','2026-06-25 06:28:20'),(103,1,'login','2026-06-25 07:57:25'),(104,1,'logout','2026-06-25 07:58:28'),(105,1,'login','2026-06-25 08:07:22'),(106,1,'logout','2026-06-25 08:08:24'),(107,1,'login','2026-06-25 08:11:16'),(108,1,'logout','2026-06-25 08:12:29'),(109,1,'login','2026-06-25 08:27:47'),(110,1,'logout','2026-06-25 08:28:28'),(111,1,'login','2026-06-25 08:29:37'),(112,1,'logout','2026-06-25 08:30:47'),(113,1,'login','2026-06-25 08:47:35'),(114,1,'logout','2026-06-25 08:48:06'),(115,2,'login','2026-06-25 08:50:02'),(116,1,'login','2026-06-25 08:54:10'),(117,1,'logout','2026-06-25 08:54:32'),(118,1,'login','2026-06-25 08:57:10'),(119,1,'login','2026-06-25 10:16:17'),(120,1,'login','2026-06-25 10:26:27'),(121,1,'login','2026-06-25 10:38:37'),(122,1,'logout','2026-06-25 10:43:40'),(123,1,'login','2026-06-25 11:02:42'),(124,1,'logout','2026-06-25 11:13:12'),(125,2,'login','2026-06-25 11:14:24'),(126,1,'login','2026-06-25 11:53:28'),(127,1,'logout','2026-06-25 11:54:11'),(128,1,'login','2026-06-25 13:18:29'),(129,1,'logout','2026-06-25 13:30:49'),(130,2,'login','2026-06-25 13:31:11');
/*!40000 ALTER TABLE `login_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `product_id` int NOT NULL AUTO_INCREMENT,
  `product_name` varchar(100) NOT NULL,
  `category_id` int NOT NULL,
  `supplier_id` int DEFAULT NULL,
  `cost_price` decimal(10,2) NOT NULL DEFAULT '0.00',
  `sell_price` decimal(10,2) NOT NULL DEFAULT '0.00',
  `low_stock_alert` int DEFAULT '10',
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`product_id`),
  KEY `category_id` (`category_id`),
  KEY `supplier_id` (`supplier_id`),
  CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`),
  CONSTRAINT `products_ibfk_2` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`supplier_id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,'Bangus',1,1,80.00,180.00,10,1,'2026-06-12 14:54:35'),(2,'Tilapya',1,1,50.00,350.00,10,1,'2026-06-12 14:54:35'),(3,'Crab',3,1,110.00,270.00,5,1,'2026-06-12 14:54:35'),(4,'Tahong',2,1,40.00,150.00,10,1,'2026-06-12 14:54:35'),(5,'Pusit',4,1,90.00,250.00,8,1,'2026-06-12 14:54:35'),(6,'Tuna',1,1,120.00,200.00,10,1,'2026-06-25 00:21:05'),(7,'Shrimp',3,1,100.00,200.00,10,1,'2026-06-25 00:21:05'),(8,'Oyster',2,1,150.00,300.00,8,1,'2026-06-25 00:21:05'),(9,'Lobster',3,1,300.00,550.00,5,1,'2026-06-25 00:21:05'),(10,'Scallop',2,1,150.00,290.00,8,1,'2026-06-25 00:21:05'),(11,'Hasahasa',1,1,90.00,210.00,10,1,'2026-06-25 00:21:05'),(12,'Shellfish',2,1,150.00,220.00,5,0,'2026-06-25 11:03:29');
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `rpt_customers`
--

DROP TABLE IF EXISTS `rpt_customers`;
/*!50001 DROP VIEW IF EXISTS `rpt_customers`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `rpt_customers` AS SELECT 
 1 AS `customer_name`,
 1 AS `phone`,
 1 AS `total_transactions`,
 1 AS `total_spent`,
 1 AS `last_purchase`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `rpt_expenses`
--

DROP TABLE IF EXISTS `rpt_expenses`;
/*!50001 DROP VIEW IF EXISTS `rpt_expenses`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `rpt_expenses` AS SELECT 
 1 AS `expense_name`,
 1 AS `category`,
 1 AS `amount`,
 1 AS `description`,
 1 AS `expense_date`,
 1 AS `recorded_by`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `rpt_monthly_income`
--

DROP TABLE IF EXISTS `rpt_monthly_income`;
/*!50001 DROP VIEW IF EXISTS `rpt_monthly_income`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `rpt_monthly_income` AS SELECT 
 1 AS `month_year`,
 1 AS `month_name`,
 1 AS `report_year`,
 1 AS `total_sales`,
 1 AS `total_discounts`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `rpt_receipt`
--

DROP TABLE IF EXISTS `rpt_receipt`;
/*!50001 DROP VIEW IF EXISTS `rpt_receipt`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `rpt_receipt` AS SELECT 
 1 AS `transaction_id`,
 1 AS `transaction_date`,
 1 AS `customer_name`,
 1 AS `customer_phone`,
 1 AS `product_name`,
 1 AS `category_name`,
 1 AS `quantity`,
 1 AS `unit_price`,
 1 AS `line_total`,
 1 AS `subtotal`,
 1 AS `discount_amount`,
 1 AS `total_amount`,
 1 AS `cashier_name`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `rpt_sales`
--

DROP TABLE IF EXISTS `rpt_sales`;
/*!50001 DROP VIEW IF EXISTS `rpt_sales`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `rpt_sales` AS SELECT 
 1 AS `product_name`,
 1 AS `category_name`,
 1 AS `qty_sold`,
 1 AS `revenue`,
 1 AS `sale_date`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `supplier_deliveries`
--

DROP TABLE IF EXISTS `supplier_deliveries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `supplier_deliveries` (
  `delivery_id` int NOT NULL AUTO_INCREMENT,
  `supplier_id` int NOT NULL,
  `product_id` int NOT NULL,
  `quantity` int NOT NULL,
  `delivery_date` datetime DEFAULT CURRENT_TIMESTAMP,
  `received_by` int NOT NULL,
  PRIMARY KEY (`delivery_id`),
  KEY `supplier_id` (`supplier_id`),
  KEY `product_id` (`product_id`),
  KEY `received_by` (`received_by`),
  CONSTRAINT `supplier_deliveries_ibfk_1` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`supplier_id`),
  CONSTRAINT `supplier_deliveries_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`),
  CONSTRAINT `supplier_deliveries_ibfk_3` FOREIGN KEY (`received_by`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `supplier_deliveries`
--

LOCK TABLES `supplier_deliveries` WRITE;
/*!40000 ALTER TABLE `supplier_deliveries` DISABLE KEYS */;
/*!40000 ALTER TABLE `supplier_deliveries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `suppliers`
--

DROP TABLE IF EXISTS `suppliers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `suppliers` (
  `supplier_id` int NOT NULL AUTO_INCREMENT,
  `supplier_name` varchar(100) NOT NULL,
  `contact_name` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `address` varchar(200) DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`supplier_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `suppliers`
--

LOCK TABLES `suppliers` WRITE;
/*!40000 ALTER TABLE `suppliers` DISABLE KEYS */;
INSERT INTO `suppliers` VALUES (1,'Ocean Fresh Supplies','Maria Santos','09171234567','Navotas Fish Port, Batangas','2026-06-12 14:54:35');
/*!40000 ALTER TABLE `suppliers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transaction_details`
--

DROP TABLE IF EXISTS `transaction_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transaction_details` (
  `detail_id` int NOT NULL AUTO_INCREMENT,
  `transaction_id` int NOT NULL,
  `product_id` int NOT NULL,
  `quantity` int NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `line_total` decimal(10,2) NOT NULL,
  PRIMARY KEY (`detail_id`),
  KEY `transaction_id` (`transaction_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `transaction_details_ibfk_1` FOREIGN KEY (`transaction_id`) REFERENCES `transactions` (`transaction_id`),
  CONSTRAINT `transaction_details_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transaction_details`
--

LOCK TABLES `transaction_details` WRITE;
/*!40000 ALTER TABLE `transaction_details` DISABLE KEYS */;
INSERT INTO `transaction_details` VALUES (1,1,1,2,50.00,100.00),(2,2,4,1,70.00,70.00),(3,2,2,1,90.00,90.00),(4,3,5,1,150.00,150.00),(5,9,1,1,130.00,130.00),(6,10,3,1,200.00,200.00),(7,11,3,1,200.00,200.00),(8,12,1,1,180.00,180.00),(9,13,2,1,350.00,350.00),(10,14,1,1,180.00,180.00),(11,15,1,1,180.00,180.00),(12,15,7,1,200.00,200.00),(13,15,9,1,550.00,550.00),(14,16,2,1,350.00,350.00),(15,17,8,1,300.00,300.00),(16,17,9,1,550.00,550.00),(17,17,7,1,200.00,200.00),(18,17,9,1,550.00,550.00),(19,17,1,2,180.00,360.00),(20,18,1,1,180.00,180.00),(21,19,4,1,150.00,150.00),(22,20,2,1,350.00,350.00),(23,21,1,1,180.00,180.00);
/*!40000 ALTER TABLE `transaction_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transactions`
--

DROP TABLE IF EXISTS `transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transactions` (
  `transaction_id` int NOT NULL AUTO_INCREMENT,
  `customer_id` int DEFAULT NULL,
  `processed_by` int NOT NULL,
  `transaction_date` datetime DEFAULT CURRENT_TIMESTAMP,
  `subtotal` decimal(10,2) NOT NULL DEFAULT '0.00',
  `discount_amount` decimal(10,2) NOT NULL DEFAULT '0.00',
  `total_amount` decimal(10,2) NOT NULL DEFAULT '0.00',
  `status` enum('completed','cancelled','refunded') DEFAULT 'completed',
  PRIMARY KEY (`transaction_id`),
  KEY `customer_id` (`customer_id`),
  KEY `processed_by` (`processed_by`),
  CONSTRAINT `transactions_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`),
  CONSTRAINT `transactions_ibfk_2` FOREIGN KEY (`processed_by`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transactions`
--

LOCK TABLES `transactions` WRITE;
/*!40000 ALTER TABLE `transactions` DISABLE KEYS */;
INSERT INTO `transactions` VALUES (1,NULL,1,'2026-06-22 07:15:10',100.00,0.00,100.00,'completed'),(2,1,1,'2026-06-22 22:12:42',160.00,0.00,160.00,'completed'),(3,2,1,'2026-06-22 22:14:50',150.00,0.00,150.00,'completed'),(9,1,1,'2026-06-24 23:23:17',130.00,0.00,130.00,'completed'),(10,1,1,'2026-06-24 23:23:49',200.00,0.00,200.00,'completed'),(11,2,1,'2026-06-24 23:34:45',200.00,0.00,200.00,'completed'),(12,3,1,'2026-06-25 08:29:03',180.00,0.00,180.00,'completed'),(13,3,2,'2026-06-25 08:50:31',350.00,0.00,350.00,'completed'),(14,4,1,'2026-06-25 10:58:40',180.00,0.00,180.00,'completed'),(15,5,1,'2026-06-25 10:59:00',930.00,0.00,930.00,'completed'),(16,1,1,'2026-06-25 11:08:19',350.00,0.00,350.00,'completed'),(17,7,1,'2026-06-25 11:13:56',1960.00,0.00,1960.00,'completed'),(18,1,1,'2026-06-25 11:53:46',180.00,0.00,180.00,'completed'),(19,8,1,'2026-06-25 13:17:59',150.00,0.00,150.00,'completed'),(20,2,1,'2026-06-25 13:19:51',350.00,0.00,350.00,'completed'),(21,2,1,'2026-06-25 13:28:04',180.00,0.00,180.00,'completed');
/*!40000 ALTER TABLE `transactions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `role` enum('admin','employee') NOT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'admin','Admin@123','Store Administrator','admin',1,'2026-06-12 14:54:35'),(2,'emp1','Emp@123','Juan dela Cruz','employee',1,'2026-06-12 14:54:35');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `vw_expiring_soon`
--

DROP TABLE IF EXISTS `vw_expiring_soon`;
/*!50001 DROP VIEW IF EXISTS `vw_expiring_soon`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_expiring_soon` AS SELECT 
 1 AS `product_id`,
 1 AS `product_name`,
 1 AS `category_name`,
 1 AS `sell_price`,
 1 AS `cost_price`,
 1 AS `low_stock_alert`,
 1 AS `total_stock`,
 1 AS `nearest_expiry`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_low_stock`
--

DROP TABLE IF EXISTS `vw_low_stock`;
/*!50001 DROP VIEW IF EXISTS `vw_low_stock`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_low_stock` AS SELECT 
 1 AS `product_id`,
 1 AS `product_name`,
 1 AS `category_name`,
 1 AS `sell_price`,
 1 AS `cost_price`,
 1 AS `low_stock_alert`,
 1 AS `total_stock`,
 1 AS `nearest_expiry`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_stock`
--

DROP TABLE IF EXISTS `vw_stock`;
/*!50001 DROP VIEW IF EXISTS `vw_stock`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_stock` AS SELECT 
 1 AS `product_id`,
 1 AS `product_name`,
 1 AS `category_name`,
 1 AS `sell_price`,
 1 AS `cost_price`,
 1 AS `low_stock_alert`,
 1 AS `total_stock`,
 1 AS `nearest_expiry`*/;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `rpt_customers`
--

/*!50001 DROP VIEW IF EXISTS `rpt_customers`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `rpt_customers` AS select concat(`c`.`first_name`,' ',`c`.`last_name`) AS `customer_name`,`c`.`phone` AS `phone`,count(`t`.`transaction_id`) AS `total_transactions`,sum(`t`.`total_amount`) AS `total_spent`,max(`t`.`transaction_date`) AS `last_purchase` from (`customers` `c` join `transactions` `t` on((`c`.`customer_id` = `t`.`customer_id`))) where (`t`.`status` = 'completed') group by `c`.`customer_id` order by `total_spent` desc */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `rpt_expenses`
--

/*!50001 DROP VIEW IF EXISTS `rpt_expenses`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `rpt_expenses` AS select `e`.`expense_name` AS `expense_name`,`e`.`category` AS `category`,`e`.`amount` AS `amount`,`e`.`description` AS `description`,`e`.`expense_date` AS `expense_date`,`u`.`full_name` AS `recorded_by` from (`expenses` `e` left join `users` `u` on((`e`.`recorded_by` = `u`.`user_id`))) order by `e`.`expense_date` desc */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `rpt_monthly_income`
--

/*!50001 DROP VIEW IF EXISTS `rpt_monthly_income`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `rpt_monthly_income` AS select date_format(`t`.`transaction_date`,'%Y-%m') AS `month_year`,monthname(`t`.`transaction_date`) AS `month_name`,year(`t`.`transaction_date`) AS `report_year`,sum(`t`.`total_amount`) AS `total_sales`,sum(`t`.`discount_amount`) AS `total_discounts` from `transactions` `t` where (`t`.`status` = 'completed') group by date_format(`t`.`transaction_date`,'%Y-%m'),monthname(`t`.`transaction_date`),year(`t`.`transaction_date`) order by `month_year` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `rpt_receipt`
--

/*!50001 DROP VIEW IF EXISTS `rpt_receipt`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `rpt_receipt` AS select `t`.`transaction_id` AS `transaction_id`,`t`.`transaction_date` AS `transaction_date`,concat(`c`.`first_name`,' ',`c`.`last_name`) AS `customer_name`,`c`.`phone` AS `customer_phone`,`p`.`product_name` AS `product_name`,`cat`.`category_name` AS `category_name`,`td`.`quantity` AS `quantity`,`td`.`unit_price` AS `unit_price`,`td`.`line_total` AS `line_total`,`t`.`subtotal` AS `subtotal`,`t`.`discount_amount` AS `discount_amount`,`t`.`total_amount` AS `total_amount`,`u`.`full_name` AS `cashier_name` from (((((`transactions` `t` join `transaction_details` `td` on((`t`.`transaction_id` = `td`.`transaction_id`))) join `products` `p` on((`td`.`product_id` = `p`.`product_id`))) join `categories` `cat` on((`p`.`category_id` = `cat`.`category_id`))) left join `customers` `c` on((`t`.`customer_id` = `c`.`customer_id`))) left join `users` `u` on((`t`.`processed_by` = `u`.`user_id`))) order by `t`.`transaction_id`,`p`.`product_name` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `rpt_sales`
--

/*!50001 DROP VIEW IF EXISTS `rpt_sales`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `rpt_sales` AS select `p`.`product_name` AS `product_name`,`c`.`category_name` AS `category_name`,sum(`td`.`quantity`) AS `qty_sold`,sum(`td`.`line_total`) AS `revenue`,cast(`t`.`transaction_date` as date) AS `sale_date` from (((`transaction_details` `td` join `products` `p` on((`td`.`product_id` = `p`.`product_id`))) join `categories` `c` on((`p`.`category_id` = `c`.`category_id`))) join `transactions` `t` on((`td`.`transaction_id` = `t`.`transaction_id`))) where (`t`.`status` = 'completed') group by `p`.`product_id`,cast(`t`.`transaction_date` as date) order by `revenue` desc */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_expiring_soon`
--

/*!50001 DROP VIEW IF EXISTS `vw_expiring_soon`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_expiring_soon` AS select `vw_stock`.`product_id` AS `product_id`,`vw_stock`.`product_name` AS `product_name`,`vw_stock`.`category_name` AS `category_name`,`vw_stock`.`sell_price` AS `sell_price`,`vw_stock`.`cost_price` AS `cost_price`,`vw_stock`.`low_stock_alert` AS `low_stock_alert`,`vw_stock`.`total_stock` AS `total_stock`,`vw_stock`.`nearest_expiry` AS `nearest_expiry` from `vw_stock` where (`vw_stock`.`nearest_expiry` <= (curdate() + interval 2 day)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_low_stock`
--

/*!50001 DROP VIEW IF EXISTS `vw_low_stock`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_low_stock` AS select `vw_stock`.`product_id` AS `product_id`,`vw_stock`.`product_name` AS `product_name`,`vw_stock`.`category_name` AS `category_name`,`vw_stock`.`sell_price` AS `sell_price`,`vw_stock`.`cost_price` AS `cost_price`,`vw_stock`.`low_stock_alert` AS `low_stock_alert`,`vw_stock`.`total_stock` AS `total_stock`,`vw_stock`.`nearest_expiry` AS `nearest_expiry` from `vw_stock` where (`vw_stock`.`total_stock` <= `vw_stock`.`low_stock_alert`) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_stock`
--

/*!50001 DROP VIEW IF EXISTS `vw_stock`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_stock` AS select `p`.`product_id` AS `product_id`,`p`.`product_name` AS `product_name`,`c`.`category_name` AS `category_name`,`p`.`sell_price` AS `sell_price`,`p`.`cost_price` AS `cost_price`,`p`.`low_stock_alert` AS `low_stock_alert`,coalesce(sum(`i`.`batch_quantity`),0) AS `total_stock`,min(`i`.`expiration_date`) AS `nearest_expiry` from ((`products` `p` left join `categories` `c` on((`p`.`category_id` = `c`.`category_id`))) left join `inventory` `i` on((`p`.`product_id` = `i`.`product_id`))) where (`p`.`is_active` = 1) group by `p`.`product_id` */;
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

-- Dump completed on 2026-06-25 17:20:20
