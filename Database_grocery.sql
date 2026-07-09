-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: grocery
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `billing`
--

DROP TABLE IF EXISTS `billing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `billing` (
  `bill_id` int NOT NULL AUTO_INCREMENT,
  `customer_id` int DEFAULT NULL,
  `total_amount` float DEFAULT NULL,
  `bill_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`bill_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `billing`
--

LOCK TABLES `billing` WRITE;
/*!40000 ALTER TABLE `billing` DISABLE KEYS */;
/*!40000 ALTER TABLE `billing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `billing_info`
--

DROP TABLE IF EXISTS `billing_info`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `billing_info` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) DEFAULT NULL,
  `total_amount` float DEFAULT NULL,
  `bill_date` date DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `billing_info`
--

LOCK TABLES `billing_info` WRITE;
/*!40000 ALTER TABLE `billing_info` DISABLE KEYS */;
INSERT INTO `billing_info` VALUES (1,'Ankit',300,'2025-11-10'),(2,'kp',4800,'2025-11-14'),(3,'Nikhil',0,'2025-11-18'),(4,'Ash',0,'2025-11-18'),(5,'bhishu',0,'2026-07-06');
/*!40000 ALTER TABLE `billing_info` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `billing_login`
--

DROP TABLE IF EXISTS `billing_login`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `billing_login` (
  `name` varchar(50) DEFAULT NULL,
  `password` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `billing_login`
--

LOCK TABLES `billing_login` WRITE;
/*!40000 ALTER TABLE `billing_login` DISABLE KEYS */;
/*!40000 ALTER TABLE `billing_login` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `billing_records`
--

DROP TABLE IF EXISTS `billing_records`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `billing_records` (
  `id` int NOT NULL AUTO_INCREMENT,
  `customer_name` varchar(255) DEFAULT NULL,
  `total_items` int DEFAULT NULL,
  `bill_date` date DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `billing_records`
--

LOCK TABLES `billing_records` WRITE;
/*!40000 ALTER TABLE `billing_records` DISABLE KEYS */;
/*!40000 ALTER TABLE `billing_records` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `billing_users`
--

DROP TABLE IF EXISTS `billing_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `billing_users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(255) NOT NULL,
  `password` varchar(64) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `billing_users`
--

LOCK TABLES `billing_users` WRITE;
/*!40000 ALTER TABLE `billing_users` DISABLE KEYS */;
INSERT INTO `billing_users` VALUES (1,'Ram','a871c1c3271eaa6ecdd932f6ac94b62bef55cd36535f8ad3a04406a7d2bceb4c'),(2,'Aryab','a27f5faa6f85afb95fb5a7512e5328660f1067348eccd250fb182c00a6a72e3a'),(3,'Pooja','999efe12e03bd850cc8329c6de3e53217e3406ef667452678a29d2050ecfa062'),(4,'hello','13e89ce22c4a03a55534f6a1ba4542b7bef4af35d57d857152938b0105a5f70a'),(5,'hg','d6207fb003cf6d20273056c447ba7a14971a62bb0129a175afe669e571ec7e9e'),(6,'shri','75dc7186472b56c134602eeab2b3ec8edbe6d1e1580d4a1fe0badcb3ca0b5356'),(7,'jk','afe7307b4ad8ac1a16f5bded986841b28bcf84ed9251c4f6c511ea0a61fd8623'),(8,'hj','3e98f48a1b7d3873d255ca8d7e5f65b938a65889144af5e6689a1168542388d0'),(9,'fg','235333e3bc808642bede0a602c943b358c7f55605d41acd852831a2c7f27e869');
/*!40000 ALTER TABLE `billing_users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customer_cart`
--

DROP TABLE IF EXISTS `customer_cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer_cart` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) DEFAULT NULL,
  `item_name` varchar(50) DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customer_cart`
--

LOCK TABLES `customer_cart` WRITE;
/*!40000 ALTER TABLE `customer_cart` DISABLE KEYS */;
/*!40000 ALTER TABLE `customer_cart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customer_login`
--

DROP TABLE IF EXISTS `customer_login`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer_login` (
  `name` varchar(50) DEFAULT NULL,
  `password` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customer_login`
--

LOCK TABLES `customer_login` WRITE;
/*!40000 ALTER TABLE `customer_login` DISABLE KEYS */;
INSERT INTO `customer_login` VALUES ('prince','123');
/*!40000 ALTER TABLE `customer_login` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customer_users`
--

DROP TABLE IF EXISTS `customer_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer_users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(255) NOT NULL,
  `password` varchar(64) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customer_users`
--

LOCK TABLES `customer_users` WRITE;
/*!40000 ALTER TABLE `customer_users` DISABLE KEYS */;
INSERT INTO `customer_users` VALUES (1,'prince','512c7e40538a535dcd77e74e8446be98d336d7e58f93abb37f4de9ad4bc4e163'),(2,'ankush','6ae3c64aae1125e18b26731fc0bd36367aa3dca709fcfe0c0b7c41e6d5a1ef4d'),(3,'Ankit','2e8ba1d846f0b62cf06eade82f8a4298ef6faa2f9982f1d6d1ebc2f429f87cab'),(4,'kp','7bd034ea648ffe0091b28b8e1fd738a6fde43b2c9574c7e5b72be5708e7f1ace'),(5,'Nikhil','7d297493c4c785851ef7cd456e20c01befa2bc61d43939a6cee18a03292df0ef'),(6,'Ash','4b5562ddd882129db29d8aeef58c23ad24c3c06d2b7a4e0ccf20faf2d28a3c4d'),(7,'bhishu','9686e3e8f8384710b451cb98c3d201b36b1fded92fb546265cd350c4cc938376'),(8,'hello','1912d032865e889831a836df777f91047eaeab57ce10ef63a086b216b1b69e95'),(9,'hg','d6207fb003cf6d20273056c447ba7a14971a62bb0129a175afe669e571ec7e9e'),(10,'he','814106709b9e3448942d11a66070d7bcf659b9a98a1805b6be3b3a60f28bdd1d'),(11,'fg','235333e3bc808642bede0a602c943b358c7f55605d41acd852831a2c7f27e869'),(12,'mn','94971be96ab6e5a3d7ce11bfa62be2f0a07d79d616898511be985902e8490cd5');
/*!40000 ALTER TABLE `customer_users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fac_to_wholesaler`
--

DROP TABLE IF EXISTS `fac_to_wholesaler`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fac_to_wholesaler` (
  `id` int NOT NULL AUTO_INCREMENT,
  `item_name` varchar(100) DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `wholesaler_name` varchar(100) DEFAULT NULL,
  `transfer_date` date DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fac_to_wholesaler`
--

LOCK TABLES `fac_to_wholesaler` WRITE;
/*!40000 ALTER TABLE `fac_to_wholesaler` DISABLE KEYS */;
/*!40000 ALTER TABLE `fac_to_wholesaler` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `factory_inventory`
--

DROP TABLE IF EXISTS `factory_inventory`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `factory_inventory` (
  `id` int NOT NULL AUTO_INCREMENT,
  `item_name` varchar(100) DEFAULT NULL,
  `category` varchar(100) DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `production_date` date DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `factory_inventory`
--

LOCK TABLES `factory_inventory` WRITE;
/*!40000 ALTER TABLE `factory_inventory` DISABLE KEYS */;
INSERT INTO `factory_inventory` VALUES (1,'Almond','Grocery',0,'2025-11-04'),(2,'Dragon fruit','Grocery',3,'2025-11-09'),(3,'maggie','eatables',9896,'2025-11-14'),(4,'paper clip','stationary',880,'2025-11-14'),(5,'Coconut','grocery',1000,'2025-11-18'),(6,'Fan','Electronics',50,'2025-11-18'),(7,'dxa','furn',0,'2025-11-18'),(8,'Sofa','furniture',5,'2025-11-18'),(9,'specs','uncategorized',1,'2026-07-06');
/*!40000 ALTER TABLE `factory_inventory` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `factory_login`
--

DROP TABLE IF EXISTS `factory_login`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `factory_login` (
  `name` varchar(50) DEFAULT NULL,
  `password` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `factory_login`
--

LOCK TABLES `factory_login` WRITE;
/*!40000 ALTER TABLE `factory_login` DISABLE KEYS */;
/*!40000 ALTER TABLE `factory_login` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `factory_to_wholesaler`
--

DROP TABLE IF EXISTS `factory_to_wholesaler`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `factory_to_wholesaler` (
  `id` int NOT NULL AUTO_INCREMENT,
  `item_name` varchar(100) NOT NULL,
  `quantity` int NOT NULL,
  `wholesaler_name` varchar(100) NOT NULL,
  `transfer_date` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `factory_to_wholesaler`
--

LOCK TABLES `factory_to_wholesaler` WRITE;
/*!40000 ALTER TABLE `factory_to_wholesaler` DISABLE KEYS */;
INSERT INTO `factory_to_wholesaler` VALUES (1,'Almond',4,'Agreem','2025-11-04 00:00:00'),(2,'Almond',1,'Agreem','2025-11-09 00:00:00'),(3,'Dragon fruit',2,'Agreem','2025-11-09 00:00:00'),(4,'maggie',100,'Agreem','2025-11-14 00:00:00'),(5,'maggie',4,'agreem','2025-11-14 00:00:00'),(6,'paper clip',20,'agreem','2025-11-14 00:00:00'),(7,'Fan',10,'Bharat','2025-11-18 00:00:00'),(8,'Fan',40,'Bharat','2025-11-18 00:00:00'),(9,'sofa',5,'Sneha','2025-11-18 00:00:00'),(10,'specs',2,'Kartik','2026-07-06 00:00:00');
/*!40000 ALTER TABLE `factory_to_wholesaler` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `factory_users`
--

DROP TABLE IF EXISTS `factory_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `factory_users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(255) NOT NULL,
  `password` varchar(64) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `factory_users`
--

LOCK TABLES `factory_users` WRITE;
/*!40000 ALTER TABLE `factory_users` DISABLE KEYS */;
INSERT INTO `factory_users` VALUES (1,'ansh','07095eb915cf0ed88672a7f920fa659ed44294bd6eade94163a3586d91cc1078'),(2,'Rajeev kumar','7a7144194585fd0fd621be25f02574b2ee7eb699def1c8811dbdc85865155432'),(3,'Riya','2eaef78b5fdc9d53cc23c78a75dcf33962801be733272d55d6f4772b394c792e'),(4,'rudra','dc7b4622ff99f8e8a3c4b63c6112c0f587d32cf471bbeb5b4b357be74e66e979'),(5,'Yash','6e0e73aea15235b63faf3fb1ab9dffe4ebc518c89cbea4df68ec6422af5420be'),(6,'pro','da06ce76fd29b2465455f1a66113c460700f0fa8510ae4eea8c52c5c9c1b60fe'),(7,'akshat','9c96c2574a4e43f6fcbf805d2db15afa9e014c54b15ea1ed0d4e649d949dd453'),(8,'Mohit','d243a8452e6cff56ff61fc2f296e03cf691e14ac02b52529dd8bc99eadc9d9ba'),(9,'Rahul','76b5573f4fa5e70ce8bc70f4af6671e8da3af3e802e83e0a9183c70b3abb007d'),(10,'Gaurav','09fbae4f774eac4bd974df5231dd79b5349e355c367989db17f3f7d443a7382d'),(11,'admin','e00e83931583c10e4a9b22dce9fa7401e02de588b55d8e59a6d485ce88ef3f1d'),(12,'admin2','25bebfe87f96fda413a7de2e454fe96a7da08f6a2922b4d1136fa9401edffa5b'),(13,'fusion','c4a24cdeb7ca65549b8ad5e6d72325504391785f811aeb1628afc89c0aaaba9f'),(14,'hi','39acbcf27bf453b1f7b9c5bc4438d1130b032cd98c2aeb01479be263939618a0'),(15,'hii','6829fcaefc454b56c66f2bc8ccec400d5a7c43b9803c60db95658533c6323e96'),(16,'hello','c99251d716e37a3d955d9abdd58a3789302239794adf10d604b2b1cae086dae8'),(17,'HEE','639d3afb8a13aef744008fdab8487b9cfdbdee45e4456871c0f01e27f618cc5a'),(18,'HE','8b7bf29eec5bc9076df31e0d077cab016314961670bc2be7a42a49496ff0a127'),(19,'SHRIYANS','af840a57945a973afc3579185f83ca6a1bfd5b1b001cc0fe4f99a8261486f28c'),(20,'BRO','832a4d2d637190ce4ea63d736315a1fda6237f2774a624e69595a6adc55bf1c6'),(21,'admin3','0667d806418828f947fee52d587d6d6e8c9edfdd9694a8a94656edfe0b34de70'),(22,'hj','5f62dbea29d81a7650fec40ded0b00f68bb0085832fdf59dd9cf1e9bca0c8bf3'),(23,'sd','97544e58763ecb8da3bdaa99f8e0d03deb6bc879cad0a12a90428f0304f0e08f');
/*!40000 ALTER TABLE `factory_users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventory`
--

DROP TABLE IF EXISTS `inventory`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventory` (
  `item_id` int NOT NULL AUTO_INCREMENT,
  `item_name` varchar(100) DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `price` float DEFAULT NULL,
  `added_by` varchar(100) DEFAULT NULL,
  `discount` float DEFAULT NULL,
  `final_price` float DEFAULT NULL,
  PRIMARY KEY (`item_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventory`
--

LOCK TABLES `inventory` WRITE;
/*!40000 ALTER TABLE `inventory` DISABLE KEYS */;
/*!40000 ALTER TABLE `inventory` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `price_list`
--

DROP TABLE IF EXISTS `price_list`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `price_list` (
  `item_name` varchar(50) NOT NULL,
  `price_per_unit` float DEFAULT NULL,
  PRIMARY KEY (`item_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `price_list`
--

LOCK TABLES `price_list` WRITE;
/*!40000 ALTER TABLE `price_list` DISABLE KEYS */;
INSERT INTO `price_list` VALUES ('Biscuits',35),('Bleach',60),('Body Lotion',130),('Bread',40),('Burger',120),('Butter',80),('Candle',30),('Cereal',120),('Cheese',90),('Chili Powder',30),('Chocolates',50),('Coffee Powder',200),('Cold Drink (1L)',60),('Cooking Oil (1L)',150),('Curd',40),('Deodorant',150),('Detergent',100),('Dish Wash Liquid',90),('dxa',1),('Eggs (dozen)',60),('Face Cream',120),('Face Wash',75),('Flour (1kg)',40),('Garlic Paste',50),('Ginger Paste',50),('Hair Oil',120),('Hand Sanitizer',50),('Honey',150),('Ice Cream',90),('Jam',80),('Juice (1L)',70),('Lentils (1kg)',90),('Matches (pack of 10)',10),('Mayonnaise',70),('Milk',45),('Noodles',60),('Paneer',110),('Paper Towels',50),('Pasta',100),('Pickle',60),('Pizza',180),('Rice (1kg)',80),('Salt (1kg)',20),('Shampoo',90),('Shampoo (500ml)',180),('Snacks',45),('Soap',25),('Soaps (pack of 3)',70),('Sofa',10000),('specs',400),('Sugar (1kg)',55),('Tea Powder',150),('Tissues (pack of 5)',40),('Tomato Ketchup',50),('Toothbrush',30),('Toothpaste',55),('Turmeric Powder',25);
/*!40000 ALTER TABLE `price_list` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sales_records`
--

DROP TABLE IF EXISTS `sales_records`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sales_records` (
  `id` int NOT NULL AUTO_INCREMENT,
  `vendor_name` varchar(100) DEFAULT NULL,
  `item_name` varchar(100) DEFAULT NULL,
  `quantity_sold` int DEFAULT NULL,
  `username` varchar(100) DEFAULT NULL,
  `sale_date` date DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales_records`
--

LOCK TABLES `sales_records` WRITE;
/*!40000 ALTER TABLE `sales_records` DISABLE KEYS */;
/*!40000 ALTER TABLE `sales_records` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `password` varchar(100) DEFAULT NULL,
  `role` enum('wholesaler','vendor','customer','billing') DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vendor_inventory`
--

DROP TABLE IF EXISTS `vendor_inventory`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vendor_inventory` (
  `id` int NOT NULL AUTO_INCREMENT,
  `item_name` varchar(50) DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `category` varchar(50) DEFAULT NULL,
  `last_updated` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `vendor_name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=58 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vendor_inventory`
--

LOCK TABLES `vendor_inventory` WRITE;
/*!40000 ALTER TABLE `vendor_inventory` DISABLE KEYS */;
INSERT INTO `vendor_inventory` VALUES (1,'Soap',100,'Personal Care','2025-11-10 00:00:14','Manya'),(2,'Shampoo',80,'Personal Care','2025-11-10 00:00:14','Manya'),(3,'Toothpaste',120,'Personal Care','2025-11-10 00:00:14','Manya'),(4,'Toothbrush',150,'Personal Care','2025-11-10 00:00:14','Manya'),(5,'Hair Oil',60,'Personal Care','2025-11-10 00:00:14','Manya'),(6,'Face Wash',90,'Personal Care','2025-11-10 00:00:14','Manya'),(7,'Hand Sanitizer',70,'Personal Care','2025-11-10 00:00:14','Manya'),(8,'Detergent',50,'Household','2025-11-10 00:00:14','Manya'),(9,'Milk',199,'Grocery','2025-11-10 00:00:14','Manya'),(10,'Bread',180,'Grocery','2025-11-10 00:00:14','Manya'),(11,'Eggs (dozen)',150,'Grocery','2025-11-10 00:00:14','Manya'),(12,'Rice (1kg)',100,'Grocery','2025-11-10 00:00:14','Manya'),(13,'Sugar (1kg)',120,'Grocery','2025-11-10 00:00:14','Manya'),(14,'Salt (1kg)',130,'Grocery','2025-11-10 00:00:14','Manya'),(15,'Cooking Oil (1L)',80,'Grocery','2025-11-10 00:00:14','Manya'),(16,'Biscuits',200,'Snacks','2025-11-10 00:00:14','Manya'),(17,'Cold Drink (1L)',150,'Beverages','2025-11-10 00:00:14','Manya'),(18,'Juice (1L)',100,'Beverages','2025-11-10 00:00:14','Manya'),(19,'Chocolates',90,'Snacks','2025-11-10 00:00:14','Manya'),(20,'Snacks',120,'Snacks','2025-11-10 00:00:14','Manya'),(21,'Butter',70,'Dairy','2025-11-10 00:00:14','Manya'),(22,'Cheese',60,'Dairy','2025-11-10 00:00:14','Manya'),(23,'Cereal',80,'Grocery','2025-11-10 00:00:14','Manya'),(24,'Tea Powder',100,'Grocery','2025-11-10 00:00:14','Manya'),(25,'Coffee Powder',90,'Grocery','2025-11-10 00:00:14','Manya'),(26,'Curd',120,'Dairy','2025-11-10 00:00:14','Manya'),(27,'Paneer',80,'Dairy','2025-11-10 00:00:14','Manya'),(28,'Ice Cream',70,'Snacks','2025-11-10 00:00:14','Manya'),(29,'Pizza',60,'Snacks','2025-11-10 00:00:14','Manya'),(30,'Burger',60,'Snacks','2025-11-10 00:00:14','Manya'),(31,'Noodles',100,'Grocery','2025-11-10 00:00:14','Manya'),(32,'Pasta',90,'Grocery','2025-11-10 00:00:14','Manya'),(33,'Tomato Ketchup',110,'Grocery','2025-11-10 00:00:14','Manya'),(34,'Mayonnaise',80,'Grocery','2025-11-10 00:00:14','Manya'),(35,'Pickle',70,'Grocery','2025-11-10 00:00:14','Manya'),(36,'Honey',60,'Grocery','2025-11-10 00:00:14','Manya'),(37,'Jam',80,'Grocery','2025-11-10 00:00:14','Manya'),(38,'Flour (1kg)',100,'Grocery','2025-11-10 00:00:14','Manya'),(39,'Lentils (1kg)',90,'Grocery','2025-11-10 00:00:14','Manya'),(40,'Chili Powder',50,'Grocery','2025-11-10 00:00:14','Manya'),(41,'Turmeric Powder',50,'Grocery','2025-11-10 00:00:14','Manya'),(42,'Ginger Paste',60,'Grocery','2025-11-10 00:00:14','Manya'),(43,'Garlic Paste',60,'Grocery','2025-11-10 00:00:14','Manya'),(44,'Soaps (pack of 3)',80,'Personal Care','2025-11-10 00:00:14','Manya'),(45,'Shampoo (500ml)',70,'Personal Care','2025-11-10 00:00:14','Manya'),(46,'Face Cream',50,'Personal Care','2025-11-10 00:00:14','Manya'),(47,'Deodorant',60,'Personal Care','2025-11-10 00:00:14','Manya'),(48,'Body Lotion',50,'Personal Care','2025-11-10 00:00:14','Manya'),(49,'Dish Wash Liquid',80,'Household','2025-11-10 00:00:14','Manya'),(50,'Bleach',70,'Household','2025-11-10 00:00:14','Manya'),(51,'Tissues (pack of 5)',100,'Household','2025-11-10 00:00:14','Manya'),(52,'Paper Towels',90,'Household','2025-11-10 00:00:14','Manya'),(53,'Candle',120,'Household','2025-11-10 00:00:14','Manya'),(54,'Matches (pack of 10)',150,'Household','2025-11-10 00:00:14','Manya'),(55,'Almond',2,'Uncategorized','2025-11-10 00:00:14','Manya'),(56,'Fan',10,'Uncategorized','2025-11-18 13:31:13',NULL);
/*!40000 ALTER TABLE `vendor_inventory` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vendor_login`
--

DROP TABLE IF EXISTS `vendor_login`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vendor_login` (
  `name` varchar(50) DEFAULT NULL,
  `password` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vendor_login`
--

LOCK TABLES `vendor_login` WRITE;
/*!40000 ALTER TABLE `vendor_login` DISABLE KEYS */;
/*!40000 ALTER TABLE `vendor_login` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vendor_queries`
--

DROP TABLE IF EXISTS `vendor_queries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vendor_queries` (
  `query_id` int NOT NULL AUTO_INCREMENT,
  `vendor_name` varchar(100) DEFAULT NULL,
  `item_name` varchar(100) DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `status` enum('pending','approved','rejected') DEFAULT 'pending',
  PRIMARY KEY (`query_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vendor_queries`
--

LOCK TABLES `vendor_queries` WRITE;
/*!40000 ALTER TABLE `vendor_queries` DISABLE KEYS */;
/*!40000 ALTER TABLE `vendor_queries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vendor_sales`
--

DROP TABLE IF EXISTS `vendor_sales`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vendor_sales` (
  `id` int NOT NULL AUTO_INCREMENT,
  `item_name` varchar(50) DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `sale_date` date DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vendor_sales`
--

LOCK TABLES `vendor_sales` WRITE;
/*!40000 ALTER TABLE `vendor_sales` DISABLE KEYS */;
INSERT INTO `vendor_sales` VALUES (1,'milk',1,'2025-11-04');
/*!40000 ALTER TABLE `vendor_sales` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vendor_users`
--

DROP TABLE IF EXISTS `vendor_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vendor_users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(255) NOT NULL,
  `password` varchar(64) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vendor_users`
--

LOCK TABLES `vendor_users` WRITE;
/*!40000 ALTER TABLE `vendor_users` DISABLE KEYS */;
INSERT INTO `vendor_users` VALUES (1,'Raj','ed51926a51c61b34a17f9da145c5268415e506778aacbfe30b8712d843e21645'),(2,'Manya','15e37afb42dc0735b5b3e90b8fe6280ead391a3c8bd040f56f5e800c6cec951e'),(3,'Mihir','cd4c67deb83a539a6751b904a763a0ba9a614cde5ec601f21352e5b8ade5cb51'),(4,'Asif','4b61d833d786d3c2f4c16f4dd8f7c30faf731be477e596896e2d69c4b3c21b66'),(5,'AKSHAT','9c96c2574a4e43f6fcbf805d2db15afa9e014c54b15ea1ed0d4e649d949dd453'),(6,'hello','4295cdb097584144d6ecde735287b4ab2278714a6ea24b3d64e7a9588a61a9fc'),(7,'fg','235333e3bc808642bede0a602c943b358c7f55605d41acd852831a2c7f27e869');
/*!40000 ALTER TABLE `vendor_users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wholesaler_inventory`
--

DROP TABLE IF EXISTS `wholesaler_inventory`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wholesaler_inventory` (
  `id` int NOT NULL AUTO_INCREMENT,
  `item_name` varchar(50) DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `category` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wholesaler_inventory`
--

LOCK TABLES `wholesaler_inventory` WRITE;
/*!40000 ALTER TABLE `wholesaler_inventory` DISABLE KEYS */;
INSERT INTO `wholesaler_inventory` VALUES (1,'Almond',6,'Uncategorized'),(2,'Dragon fruit',6,'Uncategorized'),(3,'maggie',100,'Uncategorized'),(4,'Fan',5,'Uncategorized'),(5,'sofa',2,'Uncategorized'),(6,'CONDOMS',0,'SEX');
/*!40000 ALTER TABLE `wholesaler_inventory` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wholesaler_login`
--

DROP TABLE IF EXISTS `wholesaler_login`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wholesaler_login` (
  `name` varchar(50) DEFAULT NULL,
  `password` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wholesaler_login`
--

LOCK TABLES `wholesaler_login` WRITE;
/*!40000 ALTER TABLE `wholesaler_login` DISABLE KEYS */;
/*!40000 ALTER TABLE `wholesaler_login` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wholesaler_requests`
--

DROP TABLE IF EXISTS `wholesaler_requests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wholesaler_requests` (
  `id` int NOT NULL AUTO_INCREMENT,
  `wholesaler_name` varchar(50) DEFAULT NULL,
  `item_name` varchar(50) DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `request_date` date DEFAULT NULL,
  `factory_name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wholesaler_requests`
--

LOCK TABLES `wholesaler_requests` WRITE;
/*!40000 ALTER TABLE `wholesaler_requests` DISABLE KEYS */;
INSERT INTO `wholesaler_requests` VALUES (1,'Agreem','Cashew',5,'2025-11-04',NULL),(2,'Agreem','cashew',4,'2025-11-04',NULL),(3,'Agreem','Kiwi',30,'2025-11-09','ansh'),(4,'Agreem','Maggie',10,'2025-11-14','akshat');
/*!40000 ALTER TABLE `wholesaler_requests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wholesaler_to_vendor`
--

DROP TABLE IF EXISTS `wholesaler_to_vendor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wholesaler_to_vendor` (
  `id` int NOT NULL AUTO_INCREMENT,
  `item_name` varchar(50) DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `vendor_name` varchar(50) DEFAULT NULL,
  `transfer_date` date DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wholesaler_to_vendor`
--

LOCK TABLES `wholesaler_to_vendor` WRITE;
/*!40000 ALTER TABLE `wholesaler_to_vendor` DISABLE KEYS */;
INSERT INTO `wholesaler_to_vendor` VALUES (1,'Almond',2,'Raj','2025-11-04'),(2,'Almond',10,'Raj','2025-11-09'),(3,'Fan',10,'Mihir','2025-11-18'),(4,'Almond',10,'ram','2025-11-18'),(5,'sofa',3,'Sneha','2025-11-18'),(6,'CONDOMS',69,'AKSHAT','2026-06-24');
/*!40000 ALTER TABLE `wholesaler_to_vendor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wholesaler_users`
--

DROP TABLE IF EXISTS `wholesaler_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wholesaler_users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(255) NOT NULL,
  `password` varchar(64) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wholesaler_users`
--

LOCK TABLES `wholesaler_users` WRITE;
/*!40000 ALTER TABLE `wholesaler_users` DISABLE KEYS */;
INSERT INTO `wholesaler_users` VALUES (1,'agrim','8dffb0412b99e1f5e4969eb65172f7f94e528f55b96cae9b8f25797326b8839a'),(2,'Agreem','f3536286f23a5eb16f31e53aca32e456fad008126cbf9dad3cd8f17e97ef3fa3'),(3,'Bharat','e6765aec9d55fbcbbcd9095b00bb7778f1521c2d40225bceb825514c16a20569'),(4,'Sneha','0aa091579aace75be4424f4d42c872da999db616c95733a04fb973ab6d1642d8'),(5,'shrieagle','f2061cbb8b6bf34050d3542f995433b349e8f6234fa4ec83c35b9fd1818fe743'),(6,'hello','139f1a4dced5b6d45c638a1ba361cca4bddb5bc4728ef63c3a3e9cc5fe8b6f11'),(7,'karik','7f27113d589fce5491719872609fce8b2ca2d38d4965642fd897c3d54c4288eb');
/*!40000 ALTER TABLE `wholesaler_users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-07-07 18:01:05
