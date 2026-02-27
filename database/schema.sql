-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: marketplace_digital
-- ------------------------------------------------------
-- Server version	8.0.44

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
-- Table structure for table `product`
--

DROP TABLE IF EXISTS `product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product` (
  `product_id` int NOT NULL AUTO_INCREMENT,
  `category_id` int NOT NULL,
  `user_id` int NOT NULL,
  `product_name` varchar(200) NOT NULL,
  `description` text,
  `price` decimal(15,2) NOT NULL,
  `stock` int NOT NULL DEFAULT '0',
  `file_url` varchar(500) DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`product_id`),
  KEY `fk_product_category` (`category_id`),
  KEY `fk_product_user` (`user_id`),
  CONSTRAINT `fk_product_category` FOREIGN KEY (`category_id`) REFERENCES `product_category` (`category_id`),
  CONSTRAINT `fk_product_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product`
--

LOCK TABLES `product` WRITE;
/*!40000 ALTER TABLE `product` DISABLE KEYS */;
INSERT INTO `product` VALUES (1,1,1,'Belajar JavaScript Dasar PDF','E-book lengkap 200 halaman membahas fundamental JavaScript dari dasar hingga OOP.',75000.00,999,'https://yourdomain.com/files/ebook-javascript-dasar.pdf','2026-02-27 11:17:42'),(2,1,1,'E-Book Panduan Digital Marketing','Strategi marketing digital yang efektif',125000.00,30,'storage/ebooks/digmark.pdf','2026-02-27 11:17:42'),(3,2,2,'React Admin Dashboard Template','Template dashboard React siap pakai dengan autentikasi dan REST API integration.',150000.00,300,'https://yourdomain.com/files/react-admin-dashboard.zip','2026-02-27 11:17:42'),(4,2,2,'Template Presentasi Bisnis Premium','50 slide presentasi bisnis yang elegan',95000.00,999,'storage/template/ppt.zip','2026-02-27 11:17:42'),(5,3,3,'Source Code Toko Online Laravel','Full source code e-commerce dengan Laravel',450000.00,20,'storage/code/laravel.zip','2026-02-27 11:17:42'),(6,3,7,'Script Login System PHP Native','Sistem autentikasi lengkap dengan PHP',99000.00,80,'storage/code/login.zip','2026-02-27 11:17:42'),(7,4,7,'UI Kit Dashboard Admin','200+ komponen dashboard siap pakai',185000.00,999,'storage/uikit/dashboard.fig','2026-02-27 11:17:42'),(8,4,10,'Mobile UI Kit E-Commerce','Desain UI aplikasi belanja mobile lengkap',220000.00,999,'storage/uikit/mobile.fig','2026-02-27 11:17:42'),(9,5,3,'Preset Lightroom Foto Produk','30 preset profesional untuk foto produk',65000.00,999,'storage/preset/lr.zip','2026-02-27 11:17:42'),(10,6,10,'Paket Sound Effect Cinematic','500+ sound effect untuk video cinematic',145000.00,999,'storage/audio/sfx.zip','2026-02-27 11:17:42'),(11,7,12,'Footage Alam Indonesia 4K','50 klip video alam Indonesia resolusi 4K',350000.00,0,'storage/video/alam.zip','2026-02-27 11:17:42'),(12,8,1,'Kursus UI UX Design Lengkap','Belajar UI/UX dari nol hingga portfolio',525000.00,40,'storage/course/uiux','2026-02-27 11:17:42'),(13,8,12,'Kursus Full Stack Web Development','React + Laravel + MySQL dari dasar',650000.00,0,'storage/course/fullstack','2026-02-27 11:17:42'),(14,9,2,'Font Collection Indonesian Vibe','15 font unik bertema Indonesia',45000.00,999,'storage/font/indo.zip','2026-02-27 11:17:42'),(15,10,3,'Plugin SEO Optimizer WordPress','Optimalkan SEO website WordPress kamu',175000.00,60,'storage/plugin/seo.zip','2026-02-27 11:17:42');
/*!40000 ALTER TABLE `product` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_category`
--

DROP TABLE IF EXISTS `product_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_category` (
  `category_id` int NOT NULL AUTO_INCREMENT,
  `category_name` varchar(100) NOT NULL,
  `description` text,
  PRIMARY KEY (`category_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_category`
--

LOCK TABLES `product_category` WRITE;
/*!40000 ALTER TABLE `product_category` DISABLE KEYS */;
INSERT INTO `product_category` VALUES (1,'E-Book','Buku digital dalam format PDF, EPUB, atau MOBI'),(2,'Online Course','Kursus digital berbentuk video atau modul pembelajaran'),(3,'Software & Tools','Aplikasi desktop, mobile, atau tools produktivitas'),(4,'Template & UI Kit','Template website, mobile app, Figma, atau design kit'),(5,'Website Theme','Theme WordPress, Shopify, atau CMS lainnya'),(6,'Stock Asset','Foto, video, audio, atau asset digital lainnya'),(7,'Plugin & Extension','Plugin WordPress, browser extension, atau addon sistem'),(8,'Game Digital','Game PC, mobile, atau asset game digital'),(9,'Membership & Subscription','Produk berbasis langganan atau akses premium'),(10,'Source Code','Source code aplikasi web, mobile, atau backend system');
/*!40000 ALTER TABLE `product_category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transactions`
--

DROP TABLE IF EXISTS `transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transactions` (
  `transaction_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `product_id` int NOT NULL,
  `quantity` int NOT NULL DEFAULT '1',
  `total_price` decimal(15,2) NOT NULL,
  `status` enum('pending','success','failed') NOT NULL DEFAULT 'pending',
  `transaction_date` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`transaction_id`),
  KEY `fk_transaction_user` (`user_id`),
  KEY `fk_transaction_product` (`product_id`),
  CONSTRAINT `fk_transaction_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`),
  CONSTRAINT `fk_transaction_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transactions`
--

LOCK TABLES `transactions` WRITE;
/*!40000 ALTER TABLE `transactions` DISABLE KEYS */;
INSERT INTO `transactions` VALUES (1,4,1,1,79000.00,'success','2026-02-27 11:18:28'),(2,4,3,1,55000.00,'success','2026-02-27 11:18:28'),(3,5,5,1,450000.00,'success','2026-02-27 11:18:28'),(4,5,7,1,185000.00,'success','2026-02-27 11:18:28'),(5,6,2,1,125000.00,'success','2026-02-27 11:18:28'),(6,6,9,1,65000.00,'success','2026-02-27 11:18:28'),(7,8,14,1,45000.00,'success','2026-02-27 11:18:28'),(8,8,12,1,525000.00,'pending','2026-02-27 11:18:28'),(9,9,6,1,99000.00,'success','2026-02-27 11:18:28'),(10,9,8,1,220000.00,'success','2026-02-27 11:18:28'),(11,11,10,1,145000.00,'success','2026-02-27 11:18:28'),(12,11,4,1,95000.00,'failed','2026-02-27 11:18:28');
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
  `username` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('buyer','seller') NOT NULL DEFAULT 'buyer',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Budi Santoso','budi@email.com','hash_pass1','seller','2026-02-27 11:04:20'),(2,'Siti Rahayu','siti@email.com','hash_pass2','seller','2026-02-27 11:04:20'),(3,'Ahmad Fauzi','ahmad@email.com','hash_pass3','seller','2026-02-27 11:04:20'),(4,'Dewi Lestari','dewi@email.com','hash_pass4','buyer','2026-02-27 11:04:20'),(5,'Eko Prasetyo','eko@email.com','hash_pass5','buyer','2026-02-27 11:04:20'),(6,'Fitri Handayani','fitri@email.com','hash_pass6','buyer','2026-02-27 11:04:20'),(7,'Galih Wicaksono','galih@email.com','hash_pass7','seller','2026-02-27 11:04:20'),(8,'Hana Pertiwi','hana@email.com','hash_pass8','buyer','2026-02-27 11:04:20'),(9,'Irfan Maulana','irfan@email.com','hash_pass9','buyer','2026-02-27 11:04:20'),(10,'Saifudin Reza','reza@email.com','hash_pass10','seller','2026-02-27 11:04:20'),(11,'Kartika Sari','kartika@email.com','hash_pass11','buyer','2026-02-27 11:04:20'),(12,'Luthfi Hakim','luthfi@email.com','hash_pass12','seller','2026-02-27 11:04:20');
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

-- Dump completed on 2026-02-27 14:49:43
