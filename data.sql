-- MySQL dump 10.13  Distrib 8.0.40, for Win64 (x86_64)
--
-- Host: localhost    Database: ecom_data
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
-- Table structure for table `admindata`
--

DROP TABLE IF EXISTS `admindata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admindata` (
  `adminid` binary(16) NOT NULL,
  `admin_username` varchar(50) NOT NULL,
  `admin_email` varchar(50) NOT NULL,
  `admin_address` tinytext,
  `admin_phone` char(10) NOT NULL,
  `admin_password` varbinary(255) NOT NULL,
  `admin_profilepic` varchar(20) DEFAULT NULL,
  `agree` enum('on','off') DEFAULT NULL,
  PRIMARY KEY (`adminid`),
  UNIQUE KEY `admin_email` (`admin_email`),
  UNIQUE KEY `admin_phone` (`admin_phone`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admindata`
--

LOCK TABLES `admindata` WRITE;
/*!40000 ALTER TABLE `admindata` DISABLE KEYS */;
INSERT INTO `admindata` VALUES (_binary '5Ö€ß Ü\†k\0ˇ∫Y†ˇ','akiranm','avulakiranmayi1@gmail.com','vijayawada','8179826825',_binary '$2b$12$ZQeTRIhyDBvBx3GEvOHFZufsYKqkUlKsUcGhWCpoNgltEP6VhQC/6','W2gU4n.jpg','on'),(_binary 'ëmû∆∫\†k\0ˇ∫Y†ˇ','vyshu','avula.kiranmayi653@gmail.com','vijayawada','123456',_binary '$2b$12$C6Gz03kDn.ig87DnyPxlzetjRfC7AJpGq6ciej6o4GMbcYC8bVEle',NULL,'on'),(_binary '\‡ã:\Œx\ôc\0ˇ∫Y†ˇ','avula','kiranmayiavula566@gmail.com','vijayawada','12345',_binary '$2b$12$f73F.rSeKGbzaAkRuYUaReTVn.8F.Ima6KDoGEC74VsjPbCkho/Ga',NULL,'on'),(_binary '\ËÿßÅ∆π\†k\0ˇ∫Y†ˇ','usasw','kiranmayi.avula91@gmail.com','vijayawada','123455',_binary '$2b$12$BHzsdeQztzYbJmdoNngBVO0Qztpu6NIYZHMOxABswzobi5Sh7KDC2',NULL,'on');
/*!40000 ALTER TABLE `admindata` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `itemreviews`
--

DROP TABLE IF EXISTS `itemreviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `itemreviews` (
  `reviewid` int unsigned NOT NULL AUTO_INCREMENT,
  `rating` enum('1','2','3','4','5') NOT NULL,
  `reviewtext` longtext NOT NULL,
  `itemid` binary(16) NOT NULL,
  `userid` binary(16) NOT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`reviewid`),
  KEY `itemid` (`itemid`),
  KEY `userid` (`userid`),
  CONSTRAINT `itemreviews_ibfk_1` FOREIGN KEY (`itemid`) REFERENCES `items` (`itemid`),
  CONSTRAINT `itemreviews_ibfk_2` FOREIGN KEY (`userid`) REFERENCES `userdata` (`userid`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `itemreviews`
--

LOCK TABLES `itemreviews` WRITE;
/*!40000 ALTER TABLE `itemreviews` DISABLE KEYS */;
INSERT INTO `itemreviews` VALUES (1,'1','nice',_binary 'fï\ƒ\·\œ\\\ôc\0ˇ∫Y†ˇ',_binary 'É6\÷W\ôc\0ˇ∫Y†ˇ','2025-12-16 14:44:12');
/*!40000 ALTER TABLE `itemreviews` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `items`
--

DROP TABLE IF EXISTS `items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `items` (
  `itemid` binary(16) NOT NULL,
  `item_name` longtext NOT NULL,
  `description` longtext,
  `about` longtext,
  `item_price` decimal(20,4) DEFAULT NULL,
  `item_quantity` bigint DEFAULT NULL,
  `item_category` enum('Home_appliences','electronics','fashion','grocery','toys','sports') DEFAULT NULL,
  `item_imgname` varchar(15) DEFAULT NULL,
  `added_by` binary(16) DEFAULT NULL,
  PRIMARY KEY (`itemid`),
  KEY `added_by` (`added_by`),
  CONSTRAINT `items_ibfk_1` FOREIGN KEY (`added_by`) REFERENCES `admindata` (`adminid`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `items`
--

LOCK TABLES `items` WRITE;
/*!40000 ALTER TABLE `items` DISABLE KEYS */;
INSERT INTO `items` VALUES (_binary 'fï\ƒ\·\œ\\\ôc\0ˇ∫Y†ˇ','Click to see full view Light Table Tennis Self Training Indoor Gaming 2 Racket & 6 Practice Ping Pong Ball Parent Child Interaction Indoor Toys for Kids Fun Party Game Sports Toy','[HIGH QUALITY MATERIAL] - This Suspended Table Tennis Trainer comes with 2 racket and 6 balls - which is made of Environmentally friendly material, durable, sturdy, and can be used long time, you can use it without worry. Start your table tennis anywhere.\r\n[EASY TO INSTALL] - Elastic Soft Portable Table Tennis Trainer This elastic soft table tennis ball does not include a table and is suitable for beginners. Hang the ball of string on the hook for easy install.','Amazon Brand - Jam & Honey Hanging Table Tennis Set for Kids I Ping Pong Training Set I Portable Adjustable Game with 2 Rackets, 3 Ping Pong Balls & 1 Pair Paddle for Kids Age 5+ Years',379.0000,2,'sports','W0lT9y.jpg',_binary '5Ö€ß Ü\†k\0ˇ∫Y†ˇ'),(_binary '|π\÷ˇ\Ào\ôc\0ˇ∫Y†ˇ','lord siva','dfghj','drtfy',234.0000,123,'sports','Q9gW5m.png',_binary '5Ö€ß Ü\†k\0ˇ∫Y†ˇ'),(_binary 'ô\rﬂ∂\œ\\\ôc\0ˇ∫Y†ˇ','teddy','HUG \'n\' FEEL SOFT TOYS Teddy Bear, Soft Toys, Teddy Bear 3 feet for Girls, Birthday Gift for Girls, Birthday Gift, Boyfriend, Husband, Wedding, for Couple Special, Plush & Stuffed Toys (3 feet, Pink)','soft and smooth',854.0000,2,'toys','R9sP0y.jpg',_binary '5Ö€ß Ü\†k\0ˇ∫Y†ˇ'),(_binary 'ÕÜ]x\œ\\\ôc\0ˇ∫Y†ˇ','dresses','Jwalin Girl\'s Silk Blend Ethnic Top and Palazzo Set |Kids Salwar Suit Set|Embroidered Suit for Girls|Ethnic Wear|Indo Western Set','Material compositionFabric: Silk Blend\r\nLengthAnkle Length\r\nSleeve type3/4 Sleeve\r\nNeck styleSweetheart Neck\r\nStyleA-Line\r\nMaterial typeSilk Blend\r\nCountry of OriginIndia',1099.0000,10,'fashion','V7mF1h.jpg',_binary '5Ö€ß Ü\†k\0ˇ∫Y†ˇ'),(_binary '\ˆguë\œ[\ôc\0ˇ∫Y†ˇ','CMF BY NOTHING Phone 2 Pro 5G (Black 128 GB 8 GB RAM)','Brand	CMF BY NOTHING\r\nOperating System	Android 15\r\nRAM Memory Installed Size	256 GB\r\nCPU Model	Others\r\nCPU Speed	2.5 GHz','MF Phone 2 Pro presents a refined, flagship-level, 3-camera configuration that prioritizes practicality, delivering optimal benefits. This design empowers you to capture every light and shadow in stunning detail for pro-level shots, wherever you are. Featuring a large, light-absorbing 50 MP sensor‚Äîthe largest in the segment‚Äîa high-resolution 50 MP telephoto sensor with a wide aperture‚Äîa segment first, perfect for portraits, and a 119 degrees ultra-wide camera to capture breathtaking landscapes. Plus, takes centre stage with the 16 MP front camera. All four sensors support Ultra HDR photo output for exceptional images.Empowered to meet all your needs, even including the ultimate gaming experience, the new upgraded MediaTek Dimensity 7300 Pro 5G processor utilizes TSMC‚Äôs advanced 4nm process technology, delivering exceptional power',1898.0000,2,'electronics','X4kB9t.jpg',_binary '5Ö€ß Ü\†k\0ˇ∫Y†ˇ');
/*!40000 ALTER TABLE `items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `order_id` int unsigned DEFAULT NULL,
  `itemid` binary(16) DEFAULT NULL,
  `item_name` longtext,
  `item_price` decimal(20,4) DEFAULT NULL,
  `quantity` int unsigned DEFAULT NULL,
  `subtotal` decimal(10,2) DEFAULT NULL,
  `category` enum('Home_appliences','electronics','fashion','grocery','toys','sports') DEFAULT NULL,
  `img_name` varchar(15) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `order_id` (`order_id`),
  KEY `itemid` (`itemid`),
  CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`itemid`) REFERENCES `items` (`itemid`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (1,1,_binary 'fï\ƒ\·\œ\\\ôc\0ˇ∫Y†ˇ','Click to see full view Light Table Tennis Self Training Indoor Gaming 2 Racket & 6 Practice Ping Pong Ball Parent Child Interaction Indoor Toys for Kids Fun Party Game Sports Toy',379.0000,1,379.00,'sports','W0lT9y.jpg'),(2,1,_binary 'ô\rﬂ∂\œ\\\ôc\0ˇ∫Y†ˇ','teddy',854.0000,1,854.00,'toys','R9sP0y.jpg'),(3,2,_binary 'fï\ƒ\·\œ\\\ôc\0ˇ∫Y†ˇ','Click to see full view Light Table Tennis Self Training Indoor Gaming 2 Racket & 6 Practice Ping Pong Ball Parent Child Interaction Indoor Toys for Kids Fun Party Game Sports Toy',379.0000,1,379.00,'sports','W0lT9y.jpg'),(4,2,_binary '\ˆguë\œ[\ôc\0ˇ∫Y†ˇ','CMF BY NOTHING Phone 2 Pro 5G (Black 128 GB 8 GB RAM)',1898.0000,1,1898.00,'electronics','X4kB9t.jpg'),(5,3,_binary 'ô\rﬂ∂\œ\\\ôc\0ˇ∫Y†ˇ','teddy',854.0000,1,854.00,'toys','R9sP0y.jpg'),(6,3,_binary 'ÕÜ]x\œ\\\ôc\0ˇ∫Y†ˇ','dresses',1099.0000,1,1099.00,'fashion','V7mF1h.jpg'),(7,4,_binary 'ô\rﬂ∂\œ\\\ôc\0ˇ∫Y†ˇ','teddy',854.0000,1,854.00,'toys','R9sP0y.jpg'),(8,5,_binary 'ô\rﬂ∂\œ\\\ôc\0ˇ∫Y†ˇ','teddy',854.0000,1,854.00,'toys','R9sP0y.jpg');
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `razorpay_orderid` varchar(100) NOT NULL,
  `razorpay_paymentid` varchar(100) NOT NULL,
  `user` binary(16) DEFAULT NULL,
  `total_amount` decimal(10,2) DEFAULT NULL,
  `delivery` decimal(10,2) DEFAULT NULL,
  `tax` decimal(10,2) DEFAULT NULL,
  `grand_total` decimal(10,2) DEFAULT NULL,
  `status` varchar(30) DEFAULT 'paid',
  `create_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `user` (`user`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user`) REFERENCES `userdata` (`userid`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,'order_RqFcOcisN7QbW3','pay_RqFcnRWwojZlj7',_binary 'É6\÷W\ôc\0ˇ∫Y†ˇ',1233.00,40.00,61.65,1334.65,'paid','2025-12-11 14:44:22'),(2,'order_RqZsnLasUmrrSc','pay_RqZt9NKJZ3cpIq',_binary 'É6\÷W\ôc\0ˇ∫Y†ˇ',2277.00,40.00,113.85,2430.85,'paid','2025-12-12 10:33:44'),(3,'order_RqbN8u5hg7hpj0','pay_RqbO5AunWu7MvO',_binary 'É6\÷W\ôc\0ˇ∫Y†ˇ',1953.00,40.00,97.65,2090.65,'paid','2025-12-12 12:01:43'),(4,'order_Rqdbs8ssXccTDN','pay_Rqdc2jhGnYBQyC',_binary 'É6\÷W\ôc\0ˇ∫Y†ˇ',854.00,40.00,42.70,936.70,'paid','2025-12-12 14:12:18'),(5,'order_RqdxJBTq9V4yeO','pay_RqdxTz0Vh5pYuo',_binary 'É6\÷W\ôc\0ˇ∫Y†ˇ',854.00,40.00,42.70,936.70,'paid','2025-12-12 14:32:36');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `userdata`
--

DROP TABLE IF EXISTS `userdata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `userdata` (
  `userid` binary(16) NOT NULL,
  `username` varchar(50) NOT NULL,
  `useremail` varchar(50) NOT NULL,
  `userphone_no` varchar(20) NOT NULL,
  `usergender` enum('Male','Female','other') DEFAULT NULL,
  `useraddress` text,
  `userpassword` varbinary(255) NOT NULL,
  PRIMARY KEY (`userid`),
  UNIQUE KEY `useremail` (`useremail`),
  UNIQUE KEY `userphone_no` (`userphone_no`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `userdata`
--

LOCK TABLES `userdata` WRITE;
/*!40000 ALTER TABLE `userdata` DISABLE KEYS */;
INSERT INTO `userdata` VALUES (_binary 'É6\÷W\ôc\0ˇ∫Y†ˇ','KIRANMAYI AVULA','avulakiranmayi1@gmail.com','2456565656','Female','ssjfhjdgsiuesthiuhvndoguaesh',_binary '$2b$12$NUP8lxQ95kpUUPUhqckN8O8zPSv2NeoYMWjI9ZbuNpuY4Nmd/Kj9m'),(_binary '‘ó\’i\’\ôc\0ˇ∫Y†ˇ','KIRANMAYI AVULA','kiranmayiavula566@gmail.com','1234566','Female','asesd',_binary '$2b$12$9vDtvdjG9bf4IHokM0pQJu1AIwvtUh/S44sjEt4hmQr.0HxYFpcpG');
/*!40000 ALTER TABLE `userdata` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-17 14:48:46
