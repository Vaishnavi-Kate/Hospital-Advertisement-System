-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: hospital_advertieser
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
-- Table structure for table `admin`
--

CREATE DATABASE IF NOT EXISTS hospital_advertieser;
USE hospital_advertieser;

DROP TABLE IF EXISTS `admin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admin` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(50) DEFAULT NULL,
  `admin` varchar(50) DEFAULT NULL,
  `pass` varchar(50) DEFAULT NULL,
  `cpass` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin`
--

LOCK TABLES `admin` WRITE;
/*!40000 ALTER TABLE `admin` DISABLE KEYS */;
INSERT INTO `admin` VALUES (1,'mahesh','mahesh@gmail.com','mahesh','mahesh');
/*!40000 ALTER TABLE `admin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ambulance`
--

DROP TABLE IF EXISTS `ambulance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ambulance` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `photo` varchar(450) DEFAULT NULL,
  `aname` varchar(450) DEFAULT NULL,
  `dname` varchar(450) DEFAULT NULL,
  `vnumber` varchar(45) DEFAULT NULL,
  `time` varchar(45) DEFAULT NULL,
  `mobile` varchar(45) DEFAULT NULL,
  `address` varchar(1000) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ambulance`
--

LOCK TABLES `ambulance` WRITE;
/*!40000 ALTER TABLE `ambulance` DISABLE KEYS */;
INSERT INTO `ambulance` VALUES (2,'ambulancephoto/l.jpg','ambulance latur','latur','mh24 9935','12 hours','7391919639','latur maharashtra\r\n'),(3,'ambulancephoto/l.jpg','ambulance latur','latur','mh24 9935','12 hours','7391919639','latur maharashtra\r\n'),(4,'ambulancephoto/l.jpg','ambulance latur','latur','mh24 9935','12 hours','7391919639','latur maharashtra\r\n'),(5,'ambulancephoto/l.jpg','ambulance latur','latur','mh24 9935','12 hours','7391919639','latur maharashtra\r\n'),(6,'ambulancephoto/Chrysanthemum.jpg','ambulance latur','latur','mh24 9935','12 hours','7391919639','latur maharashtra\r\n');
/*!40000 ALTER TABLE `ambulance` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `appointment`
--

DROP TABLE IF EXISTS `appointment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `appointment` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `dname` varchar(100) DEFAULT NULL,
  `hname` varchar(100) DEFAULT NULL,
  `pname` varchar(60) DEFAULT NULL,
  `date` varchar(45) DEFAULT NULL,
  `mobile` varchar(45) DEFAULT NULL,
  `address` varchar(450) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `appointment`
--

LOCK TABLES `appointment` WRITE;
/*!40000 ALTER TABLE `appointment` DISABLE KEYS */;
INSERT INTO `appointment` VALUES (1,NULL,NULL,'dfds','2019-02-13','54545','dff'),(2,'dfdf','dsffd','mahesh','2019-02-13','7391919638','dfdsffgfgfd'),(3,'mahesh kulkarni','vivekanand ','vaibhav','2026-01-10','1234567890','latur');
/*!40000 ALTER TABLE `appointment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bloodbank`
--

DROP TABLE IF EXISTS `bloodbank`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bloodbank` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `bankname` varchar(450) DEFAULT NULL,
  `time` varchar(45) DEFAULT NULL,
  `daddress` varchar(1000) DEFAULT NULL,
  `photo` varchar(150) DEFAULT NULL,
  `mobile` varchar(14) DEFAULT NULL,
  `email` varchar(45) DEFAULT NULL,
  `address` varchar(950) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bloodbank`
--

LOCK TABLES `bloodbank` WRITE;
/*!40000 ALTER TABLE `bloodbank` DISABLE KEYS */;
INSERT INTO `bloodbank` VALUES (2,'mauli blood bank latur','24*7 hours','cff','bloodphoto/Chrysanthemum.jpg','655555555','mahesh@gmail.com','dsfds'),(3,'mauli blood bank ','24 hours','fvfgfd','bloodphoto/Penguins.jpg','7391919638','m@gmail.com','dfgfgfh'),(4,'mauli blood bank ','24 hours','fvfgfd','bloodphoto/Penguins.jpg','7391919638','m@gmail.com','dfgfgfh'),(5,'mauli blood bank ','24 hours','fvfgfd','bloodphoto/Penguins.jpg','7391919638','m@gmail.com','dfgfgfh'),(6,'mauli blood bank ','24 hours','fvfgfd','bloodphoto/Penguins.jpg','7391919638','m@gmail.com','dfgfgfh'),(7,'mauli blood bank ','24 hours','fvfgfd','bloodphoto/Penguins.jpg','7391919638','m@gmail.com','dfgfgfh'),(8,'mauli blood bank ','24 hours','fvfgfd','bloodphoto/Penguins.jpg','7391919638','m@gmail.com','dfgfgfh'),(9,'mauli blood bank ','24 hours','fvfgfd','bloodphoto/Penguins.jpg','7391919638','m@gmail.com','dfgfgfh'),(10,'mauli blood bank ','24 hours','fvfgfd','bloodphoto/Penguins.jpg','7391919638','m@gmail.com','dfgfgfh');
/*!40000 ALTER TABLE `bloodbank` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `doctor`
--

DROP TABLE IF EXISTS `doctor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `doctor` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `hname` varchar(100) DEFAULT NULL,
  `dname` varchar(100) DEFAULT NULL,
  `speciality` varchar(2000) DEFAULT NULL,
  `dphoto` varchar(500) DEFAULT NULL,
  `email` varchar(70) DEFAULT NULL,
  `mobile` varchar(13) DEFAULT NULL,
  `address` varchar(1000) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `doctor`
--

LOCK TABLES `doctor` WRITE;
/*!40000 ALTER TABLE `doctor` DISABLE KEYS */;
INSERT INTO `doctor` VALUES (1,'fdg','fg','ffgg','doctorphoto/Penguins.jpg','m@gmail.com','456656545','ddddddddddddddddd'),(2,'df','fg','fg','doctorphoto/Penguins.jpg','f@gmail.com','595566','jhhhhhhhhhh\r\n'),(3,'dsffd','dfdf','dfd','doctorphoto/Tulips.jpg','m@gmail.com','5555555555555','sssssssssssssssssssss'),(5,'vivekanand ','mahesh kulkarni','phd','doctorphoto/Desert.jpg','m@gmail.coma','7391919638','latur');
/*!40000 ALTER TABLE `doctor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `feedback`
--

DROP TABLE IF EXISTS `feedback`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `feedback` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `phone` varchar(45) DEFAULT NULL,
  `email` varchar(45) DEFAULT NULL,
  `message` varchar(10000) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `feedback`
--

LOCK TABLES `feedback` WRITE;
/*!40000 ALTER TABLE `feedback` DISABLE KEYS */;
INSERT INTO `feedback` VALUES (1,'Mahesh Ramesh Sherekar','7391919638','m@gmail.com','dsfyu uydstr7fyidurf');
/*!40000 ALTER TABLE `feedback` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gallery`
--

DROP TABLE IF EXISTS `gallery`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gallery` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `photo` varchar(200) DEFAULT NULL,
  `name` varchar(150) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gallery`
--

LOCK TABLES `gallery` WRITE;
/*!40000 ALTER TABLE `gallery` DISABLE KEYS */;
INSERT INTO `gallery` VALUES (9,'image/doctor2.jpg','doctor2'),(10,'image/download (3).jpg','doctor3'),(11,'image/bloodbank1.jpg','BloodBank'),(12,'image/bloodbank4.jpg','BloodBank2');
/*!40000 ALTER TABLE `gallery` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hospital`
--

DROP TABLE IF EXISTS `hospital`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hospital` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `hname` varchar(100) DEFAULT NULL,
  `speciality` varchar(1000) DEFAULT NULL,
  `hphoto` varchar(500) DEFAULT NULL,
  `email` varchar(45) DEFAULT NULL,
  `mobile` varchar(45) DEFAULT NULL,
  `address` varchar(1000) DEFAULT NULL,
  `otime` varchar(45) DEFAULT NULL,
  `ctime` varchar(45) DEFAULT NULL,
  `holiday` varchar(45) DEFAULT NULL,
  `fees` varchar(45) DEFAULT NULL,
  `facilities` varchar(10500) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hospital`
--

LOCK TABLES `hospital` WRITE;
/*!40000 ALTER TABLE `hospital` DISABLE KEYS */;
INSERT INTO `hospital` VALUES (1,'Vivekanand Hospital Latur,Maharashtra','maharashtra','hospital_img/l.jpg','vivekanandhospital016@gmail.com','9175987890','vivekananad hospital ,signal camp,latur,maharashtra','10:30 am','11:30 pm','sunday and monday','400','this is a facilities'),(2,'Alpha Hospital','fyuegfjg','hospital_img/Desert.jpg','alpha@gmail.com','7391919638','Alpha hospital,Ambajogai road,Keshavraj school behind,latur','10:00 am','11:30 pm','no','500 rs','hdfhdsgggggfuil'),(3,'dgf uygyy','yfyfyy','hospital_img/l.jpg','m@gmail.com','7391919638','ddddddddddddddddddddddd','ddddddddddddddddddd','dddddddddddddddddddddddddd','ddddddddddddddddddddddddd','ddddddddddddddd','dddddddddd');
/*!40000 ALTER TABLE `hospital` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pathology_lab`
--

DROP TABLE IF EXISTS `pathology_lab`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pathology_lab` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `photo` varchar(500) DEFAULT NULL,
  `labname` varchar(1000) DEFAULT NULL,
  `speciality` varchar(5000) DEFAULT NULL,
  `address` varchar(500) DEFAULT NULL,
  `email` varchar(45) DEFAULT NULL,
  `mobile` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pathology_lab`
--

LOCK TABLES `pathology_lab` WRITE;
/*!40000 ALTER TABLE `pathology_lab` DISABLE KEYS */;
INSERT INTO `pathology_lab` VALUES (1,'PhathologyPhoto/l.jpg','Omsai Pathology Lab','dsfggfgf','ffffffffffffffffffff','m@gmail.com','7391919638'),(3,'PhathologyPhoto/l.jpg','Omsai Pathology Lab','dsfggfgf','ffffffffffffffffffff','m@gmail.com',''),(4,'PhathologyPhoto/Chrysanthemum.jpg','Omsai Pathology Lab','dsfggfgf','ffffffffffffffffffff','m@gmail.com',''),(5,'PhathologyPhoto/l.jpg','Omsai Pathology Lab','dsfggfgf','ffffffffffffffffffff','m@gmail.com','7787878778'),(6,'PhathologyPhoto/l.jpg','Omsai Pathology Lab','dsfggfgf','ffffffffffffffffffff','m@gmail.com','445545654'),(7,'PhathologyPhoto/l.jpg','Omsai Pathology Lab','dsfggfgf','ffffffffffffffffffff','m@gmail.com','56'),(8,'PhathologyPhoto/l.jpg','Omsai Pathology Lab','Omsai Pathology Lab','latur','m@gmail.comahesh','7391919638');
/*!40000 ALTER TABLE `pathology_lab` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reg`
--

DROP TABLE IF EXISTS `reg`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reg` (
  `id` int NOT NULL AUTO_INCREMENT,
  `sname` varchar(100) DEFAULT NULL,
  `address` varchar(500) DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL,
  `dob` varchar(20) DEFAULT NULL,
  `mobile` varchar(12) DEFAULT NULL,
  `photo` varchar(100) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `pass` varchar(60) DEFAULT NULL,
  `cpass` varchar(60) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reg`
--

LOCK TABLES `reg` WRITE;
/*!40000 ALTER TABLE `reg` DISABLE KEYS */;
INSERT INTO `reg` VALUES (1,'Mahesh Ramesh Sherekar','shera latur','latur','1997-12-07','7391919638','image/Jellyfish.jpg','m@gmail.com','mahesh','mahesh'),(2,'Mahesh Ramesh Sherekar','latur,maharashtra','latur','1997-07-12','7391919638',NULL,NULL,NULL,NULL),(3,'Mahesh sherekar','At.Shera Ta.Renapur Dist.Latur','Latur','1997-12-07','7391919638','image/l.jpg','mahesh@gmail.com','mahesh1','mahesh1'),(4,'vaibhav','latur','latur','1998-12-04','1234567890','image/20220724_113542.jpg','vaibhav@gmail.com','1122','1122');
/*!40000 ALTER TABLE `reg` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-03-07 13:15:07
