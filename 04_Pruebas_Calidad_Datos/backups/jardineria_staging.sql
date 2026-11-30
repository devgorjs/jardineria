-- MySQL dump 10.13  Distrib 8.4.13, for Win64 (x86_64)
--
-- Host: localhost    Database: jardineria_staging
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
-- Current Database: `jardineria_staging`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `jardineria_staging` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `jardineria_staging`;

--
-- Table structure for table `cat_paises`
--

DROP TABLE IF EXISTS `cat_paises`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cat_paises` (
  `pais_origen` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pais_estandar` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`pais_origen`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cat_paises`
--

LOCK TABLES `cat_paises` WRITE;
/*!40000 ALTER TABLE `cat_paises` DISABLE KEYS */;
INSERT INTO `cat_paises` VALUES ('Australia','Australia'),('EEUU','Estados Unidos'),('España','España'),('France','Francia'),('Francia','Francia'),('Inglaterra','Reino Unido'),('Japón','Japón'),('Spain','España'),('United Kingdom','Reino Unido'),('USA','Estados Unidos');
/*!40000 ALTER TABLE `cat_paises` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `etl_rechazos`
--

DROP TABLE IF EXISTS `etl_rechazos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `etl_rechazos` (
  `ID_Rechazo` int NOT NULL AUTO_INCREMENT,
  `ID_detalle_pedido` int NOT NULL,
  `ID_pedido` int DEFAULT NULL,
  `ID_producto` int DEFAULT NULL,
  `Estado_Pedido` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Monto_Afectado` decimal(15,2) NOT NULL,
  `Motivo_Rechazo` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Fecha_Registro` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ID_Rechazo`),
  UNIQUE KEY `ID_detalle_pedido` (`ID_detalle_pedido`)
) ENGINE=InnoDB AUTO_INCREMENT=511 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `etl_rechazos`
--

LOCK TABLES `etl_rechazos` WRITE;
/*!40000 ALTER TABLE `etl_rechazos` DISABLE KEYS */;
INSERT INTO `etl_rechazos` VALUES (256,13,3,66,'Rechazado',1080.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(257,14,3,146,'Rechazado',160.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(258,15,3,147,'Rechazado',55.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(259,16,3,237,'Rechazado',7980.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(260,17,3,241,'Rechazado',975.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(261,18,3,242,'Rechazado',600.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(262,19,4,48,'Pendiente',96.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(263,20,4,51,'Pendiente',336.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(264,21,4,58,'Pendiente',378.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(265,22,4,176,'Pendiente',18.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(266,23,4,179,'Pendiente',24.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(267,24,4,180,'Pendiente',153.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(268,25,4,181,'Pendiente',380.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(269,26,4,246,'Pendiente',1239.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(270,27,8,23,'Pendiente',33.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(271,28,8,25,'Pendiente',32.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(272,29,8,26,'Pendiente',1000.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(273,30,9,5,'Pendiente',80.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(274,31,9,12,'Pendiente',450.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(275,32,9,23,'Pendiente',640.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(276,33,9,89,'Pendiente',1365.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(277,37,11,10,'Rechazado',180.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(278,38,11,271,'Rechazado',640.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(279,49,16,4,'Pendiente',144.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(280,50,16,53,'Pendiente',90.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(281,51,17,1,'Pendiente',70.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(282,52,17,3,'Pendiente',60.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(283,53,17,54,'Pendiente',45.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(284,54,17,84,'Pendiente',110.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(285,55,17,160,'Pendiente',90.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(286,56,18,3,'Rechazado',48.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(287,57,18,38,'Rechazado',8.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(288,58,18,183,'Rechazado',60.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(289,64,20,1,'Rechazado',196.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(290,65,20,4,'Rechazado',96.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(291,69,22,264,'Rechazado',6.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(292,70,23,6,'Rechazado',110.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(293,71,23,24,'Rechazado',1100.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(294,72,23,107,'Rechazado',280.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(295,73,23,273,'Rechazado',150.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(296,81,26,30,'Rechazado',225.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(297,82,26,212,'Rechazado',100.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(298,83,26,242,'Rechazado',350.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(299,87,28,26,'Rechazado',792.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(300,88,28,237,'Rechazado',798.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(301,89,28,271,'Rechazado',462.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(302,95,30,8,'Rechazado',10.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(303,96,30,25,'Rechazado',64.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(304,97,30,27,'Rechazado',38.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(305,98,30,93,'Rechazado',124.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(306,99,30,111,'Rechazado',450.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(307,100,30,144,'Rechazado',25.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(308,104,32,1,'Rechazado',14.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(309,105,32,2,'Rechazado',60.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(310,106,32,3,'Rechazado',15.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(311,107,32,152,'Rechazado',2900.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(312,108,32,217,'Rechazado',100.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(313,113,34,46,'Pendiente',392.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(314,114,34,90,'Pendiente',348.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(315,115,34,196,'Pendiente',360.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(316,116,34,198,'Pendiente',432.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(317,122,36,4,'Pendiente',48.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(318,123,36,15,'Pendiente',14.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(319,124,36,171,'Pendiente',42.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(320,125,36,227,'Pendiente',12.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(321,126,36,276,'Pendiente',195.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(322,127,37,22,'Rechazado',280.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(323,128,37,76,'Rechazado',1624.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(324,129,37,200,'Rechazado',380.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(325,134,40,5,'Pendiente',4.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(326,135,40,6,'Pendiente',8.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(327,136,41,7,'Pendiente',5.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(328,137,41,8,'Pendiente',5.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(329,140,43,11,'Rechazado',9.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(330,146,47,17,'Pendiente',99.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(331,147,47,18,'Pendiente',65.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(332,153,49,228,'Pendiente',500.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(333,154,49,229,'Pendiente',100.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(334,155,49,230,'Pendiente',25.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(335,159,51,233,'Pendiente',500.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(336,160,51,234,'Pendiente',3120.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(337,161,51,235,'Pendiente',4130.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(338,162,53,35,'Rechazado',7.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(339,163,53,107,'Rechazado',70.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(340,164,53,108,'Rechazado',22.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(341,165,53,140,'Rechazado',42.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(342,166,54,1,'Pendiente',42.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(343,167,54,17,'Pendiente',450.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(344,168,54,33,'Pendiente',20.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(345,169,54,100,'Pendiente',66.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(346,170,54,140,'Pendiente',56.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(347,171,54,147,'Pendiente',15.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(348,172,54,192,'Pendiente',20.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(349,188,58,126,'Pendiente',1170.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(350,189,58,163,'Pendiente',320.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(351,190,58,196,'Pendiente',1035.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(352,191,58,201,'Pendiente',2250.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(353,294,59,87,'Pendiente',700.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(354,295,60,87,'Pendiente',700.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(355,297,62,87,'Rechazado',700.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(356,298,63,87,'Rechazado',700.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(357,301,66,87,'Rechazado',700.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(358,203,77,3,'Pendiente',408.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(359,204,77,4,'Pendiente',180.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(360,213,81,232,'Pendiente',120.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(361,222,90,5,'Pendiente',19.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(362,223,90,6,'Pendiente',10.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(363,224,90,7,'Pendiente',12.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(364,228,92,25,'Rechazado',276.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(365,229,92,26,'Rechazado',2000.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(366,230,92,27,'Rechazado',630.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(367,231,93,73,'Pendiente',225.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(368,232,93,77,'Pendiente',561.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(369,233,93,80,'Pendiente',96.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(370,252,99,181,'Pendiente',150.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(371,253,99,251,'Pendiente',1920.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(372,318,100,87,'Rechazado',700.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(373,254,100,109,'Rechazado',440.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(374,255,100,117,'Rechazado',360.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(375,317,101,87,'Entregado',700.00,'Detalle duplicado exacto','2026-11-30 02:10:00'),(376,258,102,3,'Pendiente',384.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(377,259,102,4,'Pendiente',276.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(378,316,102,87,'Pendiente',700.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(379,314,104,87,'Rechazado',700.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(380,262,104,107,'Rechazado',630.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(381,263,104,181,'Rechazado',1130.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(382,315,105,87,'Pendiente',700.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(383,264,105,251,'Pendiente',1344.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(384,265,105,264,'Pendiente',162.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(385,268,107,4,'Rechazado',1716.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(386,269,107,26,'Rechazado',1500.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(387,291,110,8,'Pendiente',15.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(388,279,110,14,'Pendiente',6.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(389,280,110,15,'Pendiente',98.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(390,281,110,31,'Pendiente',45.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(391,311,110,87,'Pendiente',700.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(392,292,110,174,'Pendiente',36.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(393,305,112,87,'Rechazado',700.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(394,306,113,87,'Pendiente',700.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(395,282,115,2,'Rechazado',70.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(396,283,115,5,'Rechazado',32.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(397,284,115,9,'Rechazado',18.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(398,285,115,50,'Rechazado',104.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(399,308,115,87,'Rechazado',700.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00'),(400,286,115,224,'Rechazado',40.00,'Pedido no entregado o sin estado','2026-11-30 02:10:00');
/*!40000 ALTER TABLE `etl_rechazos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lim_cliente`
--

DROP TABLE IF EXISTS `lim_cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lim_cliente` (
  `ID_cliente` int NOT NULL,
  `Nombre_Cliente` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Ciudad` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Pais` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`ID_cliente`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lim_cliente`
--

LOCK TABLES `lim_cliente` WRITE;
/*!40000 ALTER TABLE `lim_cliente` DISABLE KEYS */;
INSERT INTO `lim_cliente` VALUES (1,'GoldFish Garden','San Francisco','Estados Unidos'),(2,'Gardening Associates','Miami','Estados Unidos'),(3,'Gerudo Valley','New York','Estados Unidos'),(4,'Tendo Garden','Miami','Estados Unidos'),(5,'Lasas S.A.','Fuenlabrada','España'),(6,'Beragua','Madrid','España'),(7,'Club Golf Puerta del hierro','Madrid','España'),(8,'Naturagua','Madrid','España'),(9,'DaraDistribuciones','Madrid','España'),(10,'Madrileña de riegos','Madrid','España'),(11,'Lasas S.A.','Fuenlabrada','España'),(12,'Camunas Jardines S.L.','San Lorenzo del Escorial','España'),(13,'Dardena S.A.','Madrid','España'),(14,'Jardin de Flores','Madrid','España'),(15,'Flores Marivi','Fuenlabrada','España'),(16,'Flowers, S.A','Montornes del valles','España'),(17,'Naturajardin','Madrid','España'),(18,'Golf S.A.','Santa cruz de Tenerife','España'),(19,'Americh Golf Management SL','Barcelona','España'),(20,'Aloha','Canarias','España'),(21,'El Prat','Barcelona','España'),(22,'Sotogrande','Sotogrande','España'),(23,'Vivero Humanes','Humanes','España'),(24,'Fuenla City','Fuenlabrada','España'),(25,'Jardines y Mansiones Cactus SL','Madrid','España'),(26,'Jardinerías Matías SL','Madrid','España'),(27,'Agrojardin','Getafe','España'),(28,'Top Campo','Humanes','España'),(29,'Jardineria Sara','Fuenlabrada','España'),(30,'Campohermoso','Fuenlabrada','España'),(31,'france telecom','Paris','Francia'),(32,'Musée du Louvre','Paris','Francia'),(33,'Tutifruti S.A','Sydney','Australia'),(34,'Flores S.L.','Madrid','España'),(35,'The Magic Garden','London','Reino Unido'),(36,'El Jardin Viviente S.L','Sydney','Australia');
/*!40000 ALTER TABLE `lim_cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lim_producto`
--

DROP TABLE IF EXISTS `lim_producto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lim_producto` (
  `ID_producto` int NOT NULL,
  `CodigoProducto` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Nombre_Producto` varchar(70) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Nombre_Categoria` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Proveedor` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Precio_Venta` decimal(15,2) NOT NULL,
  PRIMARY KEY (`ID_producto`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lim_producto`
--

LOCK TABLES `lim_producto` WRITE;
/*!40000 ALTER TABLE `lim_producto` DISABLE KEYS */;
INSERT INTO `lim_producto` VALUES (1,'11679','Sierra de Poda 400MM','Herramientas','HiperGarden Tools',14.00),(2,'21636','Pala','Herramientas','HiperGarden Tools',14.00),(3,'22225','Rastrillo de Jardín','Herramientas','HiperGarden Tools',12.00),(4,'30310','Azadón','Herramientas','HiperGarden Tools',12.00),(5,'AR-001','Ajedrea','Aromáticas','Murcia Seasons',1.00),(6,'AR-002','Lavándula Dentata','Aromáticas','Murcia Seasons',1.00),(7,'AR-003','Mejorana','Aromáticas','Murcia Seasons',1.00),(8,'AR-004','Melissa','Aromáticas','Murcia Seasons',1.00),(9,'AR-005','Mentha Sativa','Aromáticas','Murcia Seasons',1.00),(10,'AR-006','Petrosilium Hortense (Peregil)','Aromáticas','Murcia Seasons',1.00),(11,'AR-007','Salvia Mix','Aromáticas','Murcia Seasons',1.00),(12,'AR-008','Thymus Citriodra (Tomillo limón)','Aromáticas','Murcia Seasons',1.00),(13,'AR-009','Thymus Vulgaris','Aromáticas','Murcia Seasons',1.00),(14,'AR-010','Santolina Chamaecyparys','Aromáticas','Murcia Seasons',1.00),(15,'FR-1','Expositor Cítricos Mix','Frutales','Frutales Talavera S.A',7.00),(16,'FR-10','Limonero 2 años injerto','Frutales','NaranjasValencianas.com',7.00),(17,'FR-100','Nectarina','Frutales','Frutales Talavera S.A',11.00),(18,'FR-101','Nogal','Frutales','Frutales Talavera S.A',13.00),(19,'FR-102','Olea-Olivos','Frutales','Frutales Talavera S.A',18.00),(20,'FR-103','Olea-Olivos','Frutales','Frutales Talavera S.A',25.00),(21,'FR-104','Olea-Olivos','Frutales','Frutales Talavera S.A',49.00),(22,'FR-105','Olea-Olivos','Frutales','Frutales Talavera S.A',70.00),(23,'FR-106','Peral','Frutales','Frutales Talavera S.A',11.00),(24,'FR-107','Peral','Frutales','Frutales Talavera S.A',22.00),(25,'FR-108','Peral','Frutales','Frutales Talavera S.A',32.00),(26,'FR-11','Limonero 30/40','Frutales','NaranjasValencianas.com',100.00),(27,'FR-12','Kunquat','Frutales','NaranjasValencianas.com',21.00),(28,'FR-13','Kunquat  EXTRA con FRUTA','Frutales','NaranjasValencianas.com',57.00),(29,'FR-14','Calamondin Mini','Frutales','Frutales Talavera S.A',10.00),(30,'FR-15','Calamondin Copa','Frutales','Frutales Talavera S.A',25.00),(31,'FR-16','Calamondin Copa EXTRA Con FRUTA','Frutales','Frutales Talavera S.A',45.00),(32,'FR-17','Rosal bajo 1ª -En maceta-inicio brotación','Frutales','Frutales Talavera S.A',2.00),(33,'FR-18','ROSAL TREPADOR','Frutales','Frutales Talavera S.A',4.00),(34,'FR-19','Camelia Blanco, Chrysler Rojo, Soraya Naranja,','Frutales','NaranjasValencianas.com',4.00),(35,'FR-2','Naranjo -Plantón joven 1 año injerto','Frutales','NaranjasValencianas.com',6.00),(36,'FR-20','Landora Amarillo, Rose Gaujard bicolor blanco-rojo','Frutales','Frutales Talavera S.A',4.00),(37,'FR-21','Kordes Perfect bicolor rojo-amarillo, Roundelay rojo fuerte','Frutales','Frutales Talavera S.A',4.00),(38,'FR-22','Pitimini rojo','Frutales','Frutales Talavera S.A',4.00),(39,'FR-23','Rosal copa','Frutales','Frutales Talavera S.A',8.00),(40,'FR-24','Albaricoquero Corbato','Frutales','Melocotones de Cieza S.A.',8.00),(41,'FR-25','Albaricoquero Moniqui','Frutales','Melocotones de Cieza S.A.',8.00),(42,'FR-26','Albaricoquero Kurrot','Frutales','Melocotones de Cieza S.A.',8.00),(43,'FR-27','Cerezo Burlat','Frutales','Jerte Distribuciones S.L.',8.00),(44,'FR-28','Cerezo Picota','Frutales','Jerte Distribuciones S.L.',8.00),(45,'FR-29','Cerezo Napoleón','Frutales','Jerte Distribuciones S.L.',8.00),(46,'FR-3','Naranjo 2 años injerto','Frutales','NaranjasValencianas.com',7.00),(47,'FR-30','Ciruelo R. Claudia Verde','Frutales','Frutales Talavera S.A',8.00),(48,'FR-31','Ciruelo Santa Rosa','Frutales','Frutales Talavera S.A',8.00),(49,'FR-32','Ciruelo Golden Japan','Frutales','Frutales Talavera S.A',8.00),(50,'FR-33','Ciruelo Friar','Frutales','Frutales Talavera S.A',8.00),(51,'FR-34','Ciruelo Reina C. De Ollins','Frutales','Frutales Talavera S.A',8.00),(52,'FR-35','Ciruelo Claudia Negra','Frutales','Frutales Talavera S.A',8.00),(53,'FR-36','Granado Mollar de Elche','Frutales','Frutales Talavera S.A',9.00),(54,'FR-37','Higuera Napolitana','Frutales','Frutales Talavera S.A',9.00),(55,'FR-38','Higuera Verdal','Frutales','Frutales Talavera S.A',9.00),(56,'FR-39','Higuera Breva','Frutales','Frutales Talavera S.A',9.00),(57,'FR-4','Naranjo calibre 8/10','Frutales','NaranjasValencianas.com',29.00),(58,'FR-40','Manzano Starking Delicious','Frutales','Frutales Talavera S.A',8.00),(59,'FR-41','Manzano Reineta','Frutales','Frutales Talavera S.A',8.00),(60,'FR-42','Manzano Golden Delicious','Frutales','Frutales Talavera S.A',8.00),(61,'FR-43','Membrillero Gigante de Wranja','Frutales','Frutales Talavera S.A',8.00),(62,'FR-44','Melocotonero Spring Crest','Frutales','Melocotones de Cieza S.A.',8.00),(63,'FR-45','Melocotonero Amarillo de Agosto','Frutales','Melocotones de Cieza S.A.',8.00),(64,'FR-46','Melocotonero Federica','Frutales','Melocotones de Cieza S.A.',8.00),(65,'FR-47','Melocotonero Paraguayo','Frutales','Melocotones de Cieza S.A.',8.00),(66,'FR-48','Nogal Común','Frutales','Frutales Talavera S.A',9.00),(67,'FR-49','Parra Uva de Mesa','Frutales','Frutales Talavera S.A',8.00),(68,'FR-5','Mandarino -Plantón joven','Frutales','Frutales Talavera S.A',6.00),(69,'FR-50','Peral Castell','Frutales','Frutales Talavera S.A',8.00),(70,'FR-51','Peral Williams','Frutales','Frutales Talavera S.A',8.00),(71,'FR-52','Peral Conference','Frutales','Frutales Talavera S.A',8.00),(72,'FR-53','Peral Blanq. de Aranjuez','Frutales','Frutales Talavera S.A',8.00),(73,'FR-54','Níspero Tanaca','Frutales','Frutales Talavera S.A',9.00),(74,'FR-55','Olivo Cipresino','Frutales','Frutales Talavera S.A',8.00),(75,'FR-56','Nectarina','Frutales','Frutales Talavera S.A',8.00),(76,'FR-57','Kaki Rojo Brillante','Frutales','NaranjasValencianas.com',9.00),(77,'FR-58','Albaricoquero','Frutales','Melocotones de Cieza S.A.',11.00),(78,'FR-59','Albaricoquero','Frutales','Melocotones de Cieza S.A.',22.00),(79,'FR-6','Mandarino 2 años injerto','Frutales','Frutales Talavera S.A',7.00),(80,'FR-60','Albaricoquero','Frutales','Melocotones de Cieza S.A.',32.00),(81,'FR-61','Albaricoquero','Frutales','Melocotones de Cieza S.A.',49.00),(82,'FR-62','Albaricoquero','Frutales','Melocotones de Cieza S.A.',70.00),(83,'FR-63','Cerezo','Frutales','Jerte Distribuciones S.L.',11.00),(84,'FR-64','Cerezo','Frutales','Jerte Distribuciones S.L.',22.00),(85,'FR-65','Cerezo','Frutales','Jerte Distribuciones S.L.',32.00),(86,'FR-66','Cerezo','Frutales','Jerte Distribuciones S.L.',49.00),(87,'FR-67','Cerezo','Frutales','Jerte Distribuciones S.L.',70.00),(88,'FR-68','Cerezo','Frutales','Jerte Distribuciones S.L.',80.00),(89,'FR-69','Cerezo','Frutales','Jerte Distribuciones S.L.',91.00),(90,'FR-7','Mandarino calibre 8/10','Frutales','Frutales Talavera S.A',29.00),(91,'FR-70','Ciruelo','Frutales','Frutales Talavera S.A',11.00),(92,'FR-71','Ciruelo','Frutales','Frutales Talavera S.A',22.00),(93,'FR-72','Ciruelo','Frutales','Frutales Talavera S.A',32.00),(94,'FR-73','Granado','Frutales','Frutales Talavera S.A',13.00),(95,'FR-74','Granado','Frutales','Frutales Talavera S.A',22.00),(96,'FR-75','Granado','Frutales','Frutales Talavera S.A',32.00),(97,'FR-76','Granado','Frutales','Frutales Talavera S.A',49.00),(98,'FR-77','Granado','Frutales','Frutales Talavera S.A',70.00),(99,'FR-78','Higuera','Frutales','Frutales Talavera S.A',15.00),(100,'FR-79','Higuera','Frutales','Frutales Talavera S.A',22.00),(101,'FR-8','Limonero -Plantón joven','Frutales','NaranjasValencianas.com',6.00),(102,'FR-80','Higuera','Frutales','Frutales Talavera S.A',32.00),(103,'FR-81','Higuera','Frutales','Frutales Talavera S.A',49.00),(104,'FR-82','Higuera','Frutales','Frutales Talavera S.A',70.00),(105,'FR-83','Higuera','Frutales','Frutales Talavera S.A',80.00),(106,'FR-84','Kaki','Frutales','NaranjasValencianas.com',13.00),(107,'FR-85','Kaki','Frutales','NaranjasValencianas.com',70.00),(108,'FR-86','Manzano','Frutales','Frutales Talavera S.A',11.00),(109,'FR-87','Manzano','Frutales','Frutales Talavera S.A',22.00),(110,'FR-88','Manzano','Frutales','Frutales Talavera S.A',32.00),(111,'FR-89','Manzano','Frutales','Frutales Talavera S.A',49.00),(112,'FR-9','Limonero calibre 8/10','Frutales','NaranjasValencianas.com',29.00),(113,'FR-90','Níspero','Frutales','Frutales Talavera S.A',70.00),(114,'FR-91','Níspero','Frutales','Frutales Talavera S.A',80.00),(115,'FR-92','Melocotonero','Frutales','Melocotones de Cieza S.A.',11.00),(116,'FR-93','Melocotonero','Frutales','Melocotones de Cieza S.A.',22.00),(117,'FR-94','Melocotonero','Frutales','Melocotones de Cieza S.A.',32.00),(118,'FR-95','Melocotonero','Frutales','Melocotones de Cieza S.A.',49.00),(119,'FR-96','Membrillero','Frutales','Frutales Talavera S.A',11.00),(120,'FR-97','Membrillero','Frutales','Frutales Talavera S.A',22.00),(121,'FR-98','Membrillero','Frutales','Frutales Talavera S.A',32.00),(122,'FR-99','Membrillero','Frutales','Frutales Talavera S.A',49.00),(123,'OR-001','Arbustos Mix Maceta','Ornamentales','Valencia Garden Service',5.00),(124,'OR-100','Mimosa Injerto CLASICA Dealbata','Ornamentales','Viveros EL OASIS',12.00),(125,'OR-101','Expositor Mimosa Semilla Mix','Ornamentales','Viveros EL OASIS',6.00),(126,'OR-102','Mimosa Semilla Bayleyana','Ornamentales','Viveros EL OASIS',6.00),(127,'OR-103','Mimosa Semilla Bayleyana','Ornamentales','Viveros EL OASIS',10.00),(128,'OR-104','Mimosa Semilla Cyanophylla','Ornamentales','Viveros EL OASIS',10.00),(129,'OR-105','Mimosa Semilla Espectabilis','Ornamentales','Viveros EL OASIS',6.00),(130,'OR-106','Mimosa Semilla Longifolia','Ornamentales','Viveros EL OASIS',10.00),(131,'OR-107','Mimosa Semilla Floribunda 4 estaciones','Ornamentales','Viveros EL OASIS',6.00),(132,'OR-108','Abelia Floribunda','Ornamentales','Viveros EL OASIS',5.00),(133,'OR-109','Callistemom (Mix)','Ornamentales','Viveros EL OASIS',5.00),(134,'OR-110','Callistemom (Mix)','Ornamentales','Viveros EL OASIS',2.00),(135,'OR-111','Corylus Avellana \"Contorta\"','Ornamentales','Viveros EL OASIS',5.00),(136,'OR-112','Escallonia (Mix)','Ornamentales','Viveros EL OASIS',5.00),(137,'OR-113','Evonimus Emerald Gayeti','Ornamentales','Viveros EL OASIS',5.00),(138,'OR-114','Evonimus Pulchellus','Ornamentales','Viveros EL OASIS',5.00),(139,'OR-115','Forsytia Intermedia \"Lynwood\"','Ornamentales','Viveros EL OASIS',7.00),(140,'OR-116','Hibiscus Syriacus  \"Diana\" -Blanco Puro','Ornamentales','Viveros EL OASIS',7.00),(141,'OR-117','Hibiscus Syriacus  \"Helene\" -Blanco-C.rojo','Ornamentales','Viveros EL OASIS',7.00),(142,'OR-118','Hibiscus Syriacus \"Pink Giant\" Rosa','Ornamentales','Viveros EL OASIS',7.00),(143,'OR-119','Laurus Nobilis Arbusto - Ramificado Bajo','Ornamentales','Viveros EL OASIS',5.00),(144,'OR-120','Lonicera Nitida','Ornamentales','Viveros EL OASIS',5.00),(145,'OR-121','Lonicera Nitida \"Maigrum\"','Ornamentales','Viveros EL OASIS',5.00),(146,'OR-122','Lonicera Pileata','Ornamentales','Viveros EL OASIS',5.00),(147,'OR-123','Philadelphus \"Virginal\"','Ornamentales','Viveros EL OASIS',5.00),(148,'OR-124','Prunus pisardii','Ornamentales','Viveros EL OASIS',5.00),(149,'OR-125','Viburnum Tinus \"Eve Price\"','Ornamentales','Viveros EL OASIS',5.00),(150,'OR-126','Weigelia \"Bristol Ruby\"','Ornamentales','Viveros EL OASIS',5.00),(151,'OR-127','Camelia japonica','Ornamentales','Viveros EL OASIS',7.00),(152,'OR-128','Camelia japonica ejemplar','Ornamentales','Viveros EL OASIS',98.00),(153,'OR-129','Camelia japonica ejemplar','Ornamentales','Viveros EL OASIS',110.00),(154,'OR-130','Callistemom COPA','Ornamentales','Viveros EL OASIS',18.00),(155,'OR-131','Leptospermum formado PIRAMIDE','Ornamentales','Viveros EL OASIS',18.00),(156,'OR-132','Leptospermum COPA','Ornamentales','Viveros EL OASIS',18.00),(157,'OR-133','Nerium oleander-CALIDAD \"GARDEN\"','Ornamentales','Viveros EL OASIS',2.00),(158,'OR-134','Nerium Oleander Arbusto GRANDE','Ornamentales','Viveros EL OASIS',38.00),(159,'OR-135','Nerium oleander COPA  Calibre 6/8','Ornamentales','Viveros EL OASIS',5.00),(160,'OR-136','Nerium oleander ARBOL Calibre 8/10','Ornamentales','Viveros EL OASIS',18.00),(161,'OR-137','ROSAL TREPADOR','Ornamentales','Viveros EL OASIS',4.00),(162,'OR-138','Camelia Blanco, Chrysler Rojo, Soraya Naranja,','Ornamentales','Viveros EL OASIS',4.00),(163,'OR-139','Landora Amarillo, Rose Gaujard bicolor blanco-rojo','Ornamentales','Viveros EL OASIS',4.00),(164,'OR-140','Kordes Perfect bicolor rojo-amarillo, Roundelay rojo fuerte','Ornamentales','Viveros EL OASIS',4.00),(165,'OR-141','Pitimini rojo','Ornamentales','Viveros EL OASIS',4.00),(166,'OR-142','Solanum Jazminoide','Ornamentales','Viveros EL OASIS',2.00),(167,'OR-143','Wisteria Sinensis  azul, rosa, blanca','Ornamentales','Viveros EL OASIS',9.00),(168,'OR-144','Wisteria Sinensis INJERTADAS DECÃ“','Ornamentales','Viveros EL OASIS',12.00),(169,'OR-145','Bougamvillea Sanderiana Tutor','Ornamentales','Viveros EL OASIS',2.00),(170,'OR-146','Bougamvillea Sanderiana Tutor','Ornamentales','Viveros EL OASIS',4.00),(171,'OR-147','Bougamvillea Sanderiana Tutor','Ornamentales','Viveros EL OASIS',7.00),(172,'OR-148','Bougamvillea Sanderiana Espaldera','Ornamentales','Viveros EL OASIS',7.00),(173,'OR-149','Bougamvillea Sanderiana Espaldera','Ornamentales','Viveros EL OASIS',17.00),(174,'OR-150','Bougamvillea roja, naranja','Ornamentales','Viveros EL OASIS',2.00),(175,'OR-151','Bougamvillea Sanderiana, 3 tut. piramide','Ornamentales','Viveros EL OASIS',6.00),(176,'OR-152','Expositor Árboles clima continental','Ornamentales','Viveros EL OASIS',6.00),(177,'OR-153','Expositor Árboles clima mediterráneo','Ornamentales','Viveros EL OASIS',6.00),(178,'OR-154','Expositor Árboles borde del mar','Ornamentales','Viveros EL OASIS',6.00),(179,'OR-155','Acer Negundo','Ornamentales','Viveros EL OASIS',6.00),(180,'OR-156','Acer platanoides','Ornamentales','Viveros EL OASIS',10.00),(181,'OR-157','Acer Pseudoplatanus','Ornamentales','Viveros EL OASIS',10.00),(182,'OR-158','Brachychiton Acerifolius','Ornamentales','Viveros EL OASIS',6.00),(183,'OR-159','Brachychiton Discolor','Ornamentales','Viveros EL OASIS',6.00),(184,'OR-160','Brachychiton Rupestris','Ornamentales','Viveros EL OASIS',10.00),(185,'OR-161','Cassia Corimbosa','Ornamentales','Viveros EL OASIS',6.00),(186,'OR-162','Cassia Corimbosa','Ornamentales','Viveros EL OASIS',10.00),(187,'OR-163','Chitalpa Summer Bells','Ornamentales','Viveros EL OASIS',10.00),(188,'OR-164','Erytrina Kafra','Ornamentales','Viveros EL OASIS',6.00),(189,'OR-165','Erytrina Kafra','Ornamentales','Viveros EL OASIS',10.00),(190,'OR-166','Eucalyptus Citriodora','Ornamentales','Viveros EL OASIS',6.00),(191,'OR-167','Eucalyptus Ficifolia','Ornamentales','Viveros EL OASIS',6.00),(192,'OR-168','Eucalyptus Ficifolia','Ornamentales','Viveros EL OASIS',10.00),(193,'OR-169','Hibiscus Syriacus  Var. Injertadas 1 Tallo','Ornamentales','Viveros EL OASIS',12.00),(194,'OR-170','Lagunaria Patersonii','Ornamentales','Viveros EL OASIS',6.00),(195,'OR-171','Lagunaria Patersonii','Ornamentales','Viveros EL OASIS',10.00),(196,'OR-172','Lagunaria patersonii  calibre 8/10','Ornamentales','Viveros EL OASIS',18.00),(197,'OR-173','Morus Alba','Ornamentales','Viveros EL OASIS',6.00),(198,'OR-174','Morus Alba  calibre 8/10','Ornamentales','Viveros EL OASIS',18.00),(199,'OR-175','Platanus Acerifolia','Ornamentales','Viveros EL OASIS',10.00),(200,'OR-176','Prunus pisardii','Ornamentales','Viveros EL OASIS',10.00),(201,'OR-177','Robinia Pseudoacacia Casque Rouge','Ornamentales','Viveros EL OASIS',15.00),(202,'OR-178','Salix Babylonica  Pendula','Ornamentales','Viveros EL OASIS',6.00),(203,'OR-179','Sesbania Punicea','Ornamentales','Viveros EL OASIS',6.00),(204,'OR-180','Tamarix  Ramosissima Pink Cascade','Ornamentales','Viveros EL OASIS',6.00),(205,'OR-181','Tamarix  Ramosissima Pink Cascade','Ornamentales','Viveros EL OASIS',10.00),(206,'OR-182','Tecoma Stands','Ornamentales','Viveros EL OASIS',6.00),(207,'OR-183','Tecoma Stands','Ornamentales','Viveros EL OASIS',10.00),(208,'OR-184','Tipuana Tipu','Ornamentales','Viveros EL OASIS',6.00),(209,'OR-185','Pleioblastus distichus-Bambú enano','Ornamentales','Viveros EL OASIS',6.00),(210,'OR-186','Sasa palmata','Ornamentales','Viveros EL OASIS',6.00),(211,'OR-187','Sasa palmata','Ornamentales','Viveros EL OASIS',10.00),(212,'OR-188','Sasa palmata','Ornamentales','Viveros EL OASIS',25.00),(213,'OR-189','Phylostachys aurea','Ornamentales','Viveros EL OASIS',22.00),(214,'OR-190','Phylostachys aurea','Ornamentales','Viveros EL OASIS',32.00),(215,'OR-191','Phylostachys Bambusa Spectabilis','Ornamentales','Viveros EL OASIS',24.00),(216,'OR-192','Phylostachys biseti','Ornamentales','Viveros EL OASIS',22.00),(217,'OR-193','Phylostachys biseti','Ornamentales','Viveros EL OASIS',20.00),(218,'OR-194','Pseudosasa japonica (Metake)','Ornamentales','Viveros EL OASIS',20.00),(219,'OR-195','Pseudosasa japonica (Metake)','Ornamentales','Viveros EL OASIS',6.00),(220,'OR-196','Cedrus Deodara','Ornamentales','Viveros EL OASIS',10.00),(221,'OR-197','Cedrus Deodara \"Feeling Blue\" Novedad','Ornamentales','Viveros EL OASIS',12.00),(222,'OR-198','Juniperus chinensis \"Blue Alps\"','Ornamentales','Viveros EL OASIS',4.00),(223,'OR-199','Juniperus Chinensis Stricta','Ornamentales','Viveros EL OASIS',4.00),(224,'OR-200','Juniperus horizontalis Wiltonii','Ornamentales','Viveros EL OASIS',4.00),(225,'OR-201','Juniperus squamata \"Blue Star\"','Ornamentales','Viveros EL OASIS',4.00),(226,'OR-202','Juniperus x media Phitzeriana verde','Ornamentales','Viveros EL OASIS',4.00),(227,'OR-203','Pinus Canariensis','Ornamentales','Viveros EL OASIS',10.00),(228,'OR-204','Pinus Halepensis','Ornamentales','Viveros EL OASIS',10.00),(229,'OR-205','Pinus Pinea -Pino Piñonero','Ornamentales','Viveros EL OASIS',10.00),(230,'OR-206','Thuja Esmeralda','Ornamentales','Viveros EL OASIS',5.00),(231,'OR-207','Tuja Occidentalis Woodwardii','Ornamentales','Viveros EL OASIS',4.00),(232,'OR-208','Tuja orientalis \"Aurea nana\"','Ornamentales','Viveros EL OASIS',4.00),(233,'OR-209','Archontophoenix Cunninghamiana','Ornamentales','Viveros EL OASIS',10.00),(234,'OR-210','Beucarnea Recurvata','Ornamentales','Viveros EL OASIS',39.00),(235,'OR-211','Beucarnea Recurvata','Ornamentales','Viveros EL OASIS',59.00),(236,'OR-212','Bismarckia Nobilis','Ornamentales','Viveros EL OASIS',217.00),(237,'OR-213','Bismarckia Nobilis','Ornamentales','Viveros EL OASIS',266.00),(238,'OR-214','Brahea Armata','Ornamentales','Viveros EL OASIS',10.00),(239,'OR-215','Brahea Armata','Ornamentales','Viveros EL OASIS',112.00),(240,'OR-216','Brahea Edulis','Ornamentales','Viveros EL OASIS',19.00),(241,'OR-217','Brahea Edulis','Ornamentales','Viveros EL OASIS',64.00),(242,'OR-218','Butia Capitata','Ornamentales','Viveros EL OASIS',25.00),(243,'OR-219','Butia Capitata','Ornamentales','Viveros EL OASIS',29.00),(244,'OR-220','Butia Capitata','Ornamentales','Viveros EL OASIS',36.00),(245,'OR-221','Butia Capitata','Ornamentales','Viveros EL OASIS',59.00),(246,'OR-222','Butia Capitata','Ornamentales','Viveros EL OASIS',87.00),(247,'OR-223','Chamaerops Humilis','Ornamentales','Viveros EL OASIS',4.00),(248,'OR-224','Chamaerops Humilis','Ornamentales','Viveros EL OASIS',7.00),(249,'OR-225','Chamaerops Humilis','Ornamentales','Viveros EL OASIS',10.00),(250,'OR-226','Chamaerops Humilis','Ornamentales','Viveros EL OASIS',38.00),(251,'OR-227','Chamaerops Humilis','Ornamentales','Viveros EL OASIS',64.00),(252,'OR-228','Chamaerops Humilis \"Cerifera\"','Ornamentales','Viveros EL OASIS',32.00),(253,'OR-229','Chrysalidocarpus Lutescens -ARECA','Ornamentales','Viveros EL OASIS',22.00),(254,'OR-230','Cordyline Australis -DRACAENA','Ornamentales','Viveros EL OASIS',38.00),(255,'OR-231','Cycas Revoluta','Ornamentales','Viveros EL OASIS',15.00),(256,'OR-232','Cycas Revoluta','Ornamentales','Viveros EL OASIS',34.00),(257,'OR-233','Dracaena Drago','Ornamentales','Viveros EL OASIS',13.00),(258,'OR-234','Dracaena Drago','Ornamentales','Viveros EL OASIS',64.00),(259,'OR-235','Dracaena Drago','Ornamentales','Viveros EL OASIS',92.00),(260,'OR-236','Jubaea Chilensis','Ornamentales','Viveros EL OASIS',49.00),(261,'OR-237','Livistonia Australis','Ornamentales','Viveros EL OASIS',19.00),(262,'OR-238','Livistonia Decipiens','Ornamentales','Viveros EL OASIS',19.00),(263,'OR-239','Livistonia Decipiens','Ornamentales','Viveros EL OASIS',49.00),(264,'OR-240','Phoenix Canariensis','Ornamentales','Viveros EL OASIS',6.00),(265,'OR-241','Phoenix Canariensis','Ornamentales','Viveros EL OASIS',19.00),(266,'OR-242','Rhaphis Excelsa','Ornamentales','Viveros EL OASIS',21.00),(267,'OR-243','Rhaphis Humilis','Ornamentales','Viveros EL OASIS',64.00),(268,'OR-244','Sabal Minor','Ornamentales','Viveros EL OASIS',11.00),(269,'OR-245','Sabal Minor','Ornamentales','Viveros EL OASIS',34.00),(270,'OR-246','Trachycarpus Fortunei','Ornamentales','Viveros EL OASIS',18.00),(271,'OR-247','Trachycarpus Fortunei','Ornamentales','Viveros EL OASIS',462.00),(272,'OR-248','Washingtonia Robusta','Ornamentales','Viveros EL OASIS',3.00),(273,'OR-249','Washingtonia Robusta','Ornamentales','Viveros EL OASIS',5.00),(274,'OR-250','Yucca Jewel','Ornamentales','Viveros EL OASIS',10.00),(275,'OR-251','Zamia Furfuracaea','Ornamentales','Viveros EL OASIS',168.00),(276,'OR-99','Mimosa DEALBATA Gaulois Astier','Ornamentales','Viveros EL OASIS',14.00);
/*!40000 ALTER TABLE `lim_producto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lim_vendedor`
--

DROP TABLE IF EXISTS `lim_vendedor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lim_vendedor` (
  `ID_empleado` int NOT NULL,
  `Nombre_Vendedor` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Puesto` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Ciudad_Oficina` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Pais_Oficina` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`ID_empleado`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lim_vendedor`
--

LOCK TABLES `lim_vendedor` WRITE;
/*!40000 ALTER TABLE `lim_vendedor` DISABLE KEYS */;
INSERT INTO `lim_vendedor` VALUES (1,'Marcos Magaña Perez','Director General','Talavera de la Reina','España'),(2,'Ruben López Martinez','Subdirector Marketing','Talavera de la Reina','España'),(3,'Alberto Soria Carrasco','Subdirector Ventas','Talavera de la Reina','España'),(4,'Maria Solís Jerez','Secretaria','Talavera de la Reina','España'),(5,'Felipe Rosas Marquez','Representante Ventas','Talavera de la Reina','España'),(6,'Juan Carlos Ortiz Serrano','Representante Ventas','Talavera de la Reina','España'),(7,'Carlos Soria Jimenez','Director Oficina','Madrid','España'),(8,'Mariano López Murcia','Representante Ventas','Madrid','España'),(9,'Lucio Campoamor Martín','Representante Ventas','Madrid','España'),(10,'Hilario Rodriguez Huertas','Representante Ventas','Madrid','España'),(11,'Emmanuel Magaña Perez','Director Oficina','Barcelona','España'),(12,'José Manuel Martinez De la Osa','Representante Ventas','Barcelona','España'),(13,'David Palma Aceituno','Representante Ventas','Barcelona','España'),(14,'Oscar Palma Aceituno','Representante Ventas','Barcelona','España'),(15,'Francois Fignon','Director Oficina','Paris','Francia'),(16,'Lionel Narvaez','Representante Ventas','Paris','Francia'),(17,'Laurent Serra','Representante Ventas','Paris','Francia'),(18,'Michael Bolton','Director Oficina','San Francisco','Estados Unidos'),(19,'Walter Santiago Sanchez Lopez','Representante Ventas','San Francisco','Estados Unidos'),(20,'Hilary Washington','Director Oficina','Boston','Estados Unidos'),(21,'Marcus Paxton','Representante Ventas','Boston','Estados Unidos'),(22,'Lorena Paxton','Representante Ventas','Boston','Estados Unidos'),(23,'Nei Nishikori','Director Oficina','Tokyo','Japón'),(24,'Narumi Riko','Representante Ventas','Tokyo','Japón'),(25,'Takuma Nomura','Representante Ventas','Tokyo','Japón'),(26,'Amy Johnson','Director Oficina','Londres','Reino Unido'),(27,'Larry Westfalls','Representante Ventas','Londres','Reino Unido'),(28,'John Walton','Representante Ventas','Londres','Reino Unido'),(29,'Kevin Fallmer','Director Oficina','Sydney','Australia'),(30,'Julian Bellinelli','Representante Ventas','Sydney','Australia'),(31,'Mariko Kishi','Representante Ventas','Sydney','Australia');
/*!40000 ALTER TABLE `lim_vendedor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lim_ventas`
--

DROP TABLE IF EXISTS `lim_ventas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lim_ventas` (
  `ID_Detalle_NK` int NOT NULL,
  `ID_Pedido_NK` int NOT NULL,
  `ID_Producto_NK` int NOT NULL,
  `ID_Cliente_NK` int NOT NULL,
  `ID_Vendedor_NK` int NOT NULL,
  `ID_Tiempo_SKey` int NOT NULL,
  `Fecha_Pedido` date NOT NULL,
  `Cantidad_Vendida` int NOT NULL,
  `Precio_Unidad` decimal(15,2) NOT NULL,
  `Monto_Total` decimal(15,2) NOT NULL,
  PRIMARY KEY (`ID_Detalle_NK`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lim_ventas`
--

LOCK TABLES `lim_ventas` WRITE;
/*!40000 ALTER TABLE `lim_ventas` DISABLE KEYS */;
INSERT INTO `lim_ventas` VALUES (1,1,87,5,8,20060117,'2006-01-17',10,70.00,700.00),(2,1,151,5,8,20060117,'2006-01-17',40,4.00,160.00),(3,1,165,5,8,20060117,'2006-01-17',25,4.00,100.00),(4,1,265,5,8,20060117,'2006-01-17',15,19.00,285.00),(5,1,276,5,8,20060117,'2006-01-17',23,14.00,322.00),(6,2,57,5,8,20071023,'2007-10-23',3,29.00,87.00),(7,2,58,5,8,20071023,'2007-10-23',7,8.00,56.00),(8,2,164,5,8,20071023,'2007-10-23',50,4.00,200.00),(9,2,165,5,8,20071023,'2007-10-23',20,5.00,100.00),(10,2,183,5,8,20071023,'2007-10-23',12,6.00,72.00),(11,2,251,5,8,20071023,'2007-10-23',67,64.00,4288.00),(12,2,271,5,8,20071023,'2007-10-23',5,462.00,2310.00),(34,10,104,7,11,20090112,'2009-01-12',5,70.00,350.00),(35,10,114,7,11,20090112,'2009-01-12',30,75.00,2250.00),(36,10,258,7,11,20090112,'2009-01-12',5,64.00,320.00),(39,12,13,7,11,20090109,'2009-01-09',290,1.00,290.00),(40,13,1,7,11,20090106,'2009-01-06',5,14.00,70.00),(41,13,2,7,11,20090106,'2009-01-06',12,14.00,168.00),(42,13,26,7,11,20090106,'2009-01-06',5,100.00,500.00),(43,14,17,7,11,20090108,'2009-01-08',8,11.00,88.00),(44,14,28,7,11,20090108,'2009-01-08',13,57.00,741.00),(45,15,106,9,11,20090105,'2009-01-05',4,13.00,52.00),(46,15,125,9,11,20090105,'2009-01-05',2,6.00,12.00),(47,15,180,9,11,20090105,'2009-01-05',6,10.00,60.00),(48,15,227,9,11,20090105,'2009-01-05',9,10.00,90.00),(59,19,4,9,11,20090111,'2009-01-11',9,12.00,108.00),(60,19,39,9,11,20090111,'2009-01-11',6,8.00,48.00),(61,19,96,9,11,20090111,'2009-01-11',1,32.00,32.00),(62,19,106,9,11,20090111,'2009-01-11',5,13.00,65.00),(63,19,232,9,11,20090111,'2009-01-11',20,4.00,80.00),(66,21,2,14,30,20080714,'2008-07-14',5,14.00,70.00),(67,21,33,14,30,20080714,'2008-07-14',22,4.00,88.00),(68,21,72,14,30,20080714,'2008-07-14',3,8.00,24.00),(74,24,3,3,22,20090207,'2009-02-07',3,15.00,45.00),(75,24,15,3,22,20090207,'2009-02-07',4,7.00,28.00),(76,24,39,3,22,20090207,'2009-02-07',2,7.00,14.00),(77,24,265,3,22,20090207,'2009-02-07',10,20.00,200.00),(78,25,98,3,22,20090210,'2009-02-10',15,69.00,1035.00),(79,25,112,3,22,20090210,'2009-02-10',4,30.00,120.00),(80,25,117,3,22,20090210,'2009-02-10',10,30.00,300.00),(84,27,125,13,8,20080803,'2008-08-03',22,6.00,132.00),(85,27,126,13,8,20080803,'2008-08-03',22,6.00,132.00),(86,27,210,13,8,20080803,'2008-08-03',40,6.00,240.00),(90,29,104,4,22,20070107,'2007-01-07',4,70.00,280.00),(91,29,112,4,22,20070107,'2007-01-07',4,28.00,112.00),(92,29,117,4,22,20070107,'2007-01-07',20,31.00,620.00),(93,29,153,4,22,20070107,'2007-01-07',2,111.00,222.00),(94,29,184,4,22,20070107,'2007-01-07',10,9.00,90.00),(101,31,13,4,22,20070620,'2007-06-20',25,2.00,50.00),(102,31,19,4,22,20070620,'2007-06-20',1,20.00,20.00),(103,31,57,4,22,20070620,'2007-06-20',6,29.00,174.00),(109,33,32,14,30,20081015,'2008-10-15',423,2.00,846.00),(110,33,45,14,30,20081015,'2008-10-15',120,8.00,960.00),(111,33,238,14,30,20081015,'2008-10-15',212,10.00,2120.00),(112,33,271,14,30,20081015,'2008-10-15',150,462.00,69300.00),(117,35,2,19,12,20090305,'2009-03-05',12,14.00,168.00),(118,35,65,19,12,20090305,'2009-03-05',55,8.00,440.00),(119,35,189,19,12,20090305,'2009-03-05',3,10.00,30.00),(120,35,205,19,12,20090305,'2009-03-05',36,10.00,360.00),(121,35,249,19,12,20090305,'2009-03-05',72,10.00,720.00),(130,38,1,19,12,20090312,'2009-03-12',5,14.00,70.00),(131,38,2,19,12,20090312,'2009-03-12',2,14.00,28.00),(132,39,3,19,12,20090322,'2009-03-22',3,12.00,36.00),(133,39,4,19,12,20090322,'2009-03-22',6,12.00,72.00),(138,42,9,23,30,20090401,'2009-04-01',3,1.00,3.00),(139,42,10,23,30,20090401,'2009-04-01',1,1.00,1.00),(141,44,12,23,30,20090415,'2009-04-15',5,1.00,5.00),(142,45,13,26,9,20080317,'2008-03-17',6,1.00,6.00),(143,45,14,26,9,20080317,'2008-03-17',4,1.00,4.00),(144,46,15,26,9,20080712,'2008-07-12',4,7.00,28.00),(145,46,16,26,9,20080712,'2008-07-12',8,7.00,56.00),(148,48,19,26,9,20081001,'2008-10-01',1,18.00,18.00),(149,48,20,26,9,20081001,'2008-10-01',1,25.00,25.00),(150,48,258,26,9,20081001,'2008-10-01',50,64.00,3200.00),(151,48,260,26,9,20081001,'2008-10-01',45,49.00,2205.00),(152,48,261,26,9,20081001,'2008-10-01',50,19.00,950.00),(156,50,249,13,8,20081015,'2008-10-15',12,10.00,120.00),(157,50,250,13,8,20081015,'2008-10-15',15,38.00,570.00),(158,50,251,13,8,20081015,'2008-10-15',44,64.00,2816.00),(173,55,139,3,22,20090124,'2009-01-24',9,7.00,63.00),(174,55,237,3,22,20090124,'2009-01-24',2,266.00,532.00),(175,55,251,3,22,20090124,'2009-01-24',6,64.00,384.00),(176,55,267,3,22,20090124,'2009-01-24',2,64.00,128.00),(177,55,271,3,22,20090124,'2009-01-24',1,462.00,462.00),(178,56,153,1,19,20081109,'2008-11-09',1,115.00,115.00),(179,56,154,1,19,20081109,'2008-11-09',10,18.00,180.00),(180,56,203,1,19,20081109,'2008-11-09',1,6.00,6.00),(181,56,220,1,19,20081109,'2008-11-09',3,10.00,30.00),(182,56,231,1,19,20081109,'2008-11-09',4,4.00,16.00),(183,56,274,1,19,20081109,'2008-11-09',3,10.00,30.00),(184,57,89,1,19,20081222,'2008-12-22',6,91.00,546.00),(185,57,103,1,19,20081222,'2008-12-22',3,49.00,147.00),(186,57,106,1,19,20081222,'2008-12-22',2,13.00,26.00),(187,57,117,1,19,20081222,'2008-12-22',6,9.00,54.00),(192,74,87,28,5,20090120,'2009-01-20',15,70.00,1050.00),(193,74,251,28,5,20090120,'2009-01-20',34,64.00,2176.00),(194,74,271,28,5,20090120,'2009-01-20',42,8.00,336.00),(195,75,10,28,5,20090124,'2009-01-24',60,1.00,60.00),(196,75,109,28,5,20090124,'2009-01-24',24,22.00,528.00),(197,75,181,28,5,20090124,'2009-01-24',46,10.00,460.00),(198,76,13,35,18,20071005,'2007-10-05',250,1.00,250.00),(199,76,100,35,18,20071005,'2007-10-05',40,22.00,880.00),(200,76,109,35,18,20071005,'2007-10-05',24,22.00,528.00),(201,76,117,35,18,20071005,'2007-10-05',35,9.00,315.00),(202,76,220,35,18,20071005,'2007-10-05',25,10.00,250.00),(205,78,72,27,30,20090318,'2009-03-18',25,8.00,200.00),(206,78,107,27,30,20090318,'2009-03-18',56,70.00,3920.00),(207,78,181,27,30,20090318,'2009-03-18',42,10.00,420.00),(208,78,232,27,30,20090318,'2009-03-18',30,4.00,120.00),(209,79,264,27,30,20090419,'2009-04-19',50,6.00,300.00),(210,80,26,27,30,20090503,'2009-05-03',40,100.00,4000.00),(211,80,53,27,30,20090503,'2009-05-03',47,9.00,423.00),(212,80,160,27,30,20090503,'2009-05-03',75,18.00,1350.00),(214,82,251,35,18,20080104,'2008-01-04',34,64.00,2176.00),(215,83,232,35,18,20080320,'2008-03-20',30,4.00,120.00),(216,89,25,16,5,20081228,'2008-12-28',3,32.00,96.00),(217,89,46,16,5,20081228,'2008-12-28',15,7.00,105.00),(218,89,60,16,5,20081228,'2008-12-28',12,8.00,96.00),(219,89,86,16,5,20081228,'2008-12-28',5,49.00,245.00),(220,89,109,16,5,20081228,'2008-12-28',4,22.00,88.00),(221,89,181,16,5,20081228,'2008-12-28',8,10.00,80.00),(225,91,17,30,30,20090302,'2009-03-02',52,11.00,572.00),(226,91,18,30,30,20090302,'2009-03-02',14,13.00,182.00),(227,91,19,30,30,20090302,'2009-03-02',35,18.00,630.00),(234,94,1,30,30,20090406,'2009-04-06',12,14.00,168.00),(235,94,26,30,30,20090406,'2009-04-06',33,100.00,3300.00),(236,94,57,30,30,20090406,'2009-04-06',79,29.00,2291.00),(237,95,16,16,5,20090409,'2009-04-09',9,7.00,63.00),(238,95,96,16,5,20090409,'2009-04-09',6,32.00,192.00),(239,95,104,16,5,20090409,'2009-04-09',5,70.00,350.00),(240,96,61,36,31,20060525,'2006-05-25',6,8.00,48.00),(241,96,79,36,31,20060525,'2006-05-25',16,7.00,112.00),(242,96,92,36,31,20060525,'2006-05-25',10,22.00,220.00),(243,96,113,36,31,20060525,'2006-05-25',4,70.00,280.00),(244,97,59,36,31,20070319,'2007-03-19',12,8.00,96.00),(245,97,73,36,31,20070319,'2007-03-19',14,9.00,126.00),(246,97,180,36,31,20070319,'2007-03-19',10,10.00,100.00),(247,98,50,36,31,20080305,'2008-03-05',14,8.00,112.00),(248,98,75,36,31,20080305,'2008-03-05',16,8.00,128.00),(249,98,80,36,31,20080305,'2008-03-05',8,32.00,256.00),(250,98,101,36,31,20080305,'2008-03-05',18,6.00,108.00),(251,98,107,36,31,20080305,'2008-03-05',6,70.00,420.00),(256,101,10,36,31,20090115,'2009-01-15',50,1.00,50.00),(257,101,13,36,31,20090115,'2009-01-15',159,1.00,159.00),(260,103,72,35,18,20080628,'2008-06-28',12,8.00,96.00),(261,103,232,35,18,20080628,'2008-06-28',52,4.00,208.00),(266,106,13,16,5,20090110,'2009-01-10',231,1.00,231.00),(267,106,160,16,5,20090110,'2009-01-10',47,18.00,846.00),(270,108,72,16,5,20081228,'2008-12-28',53,8.00,424.00),(271,108,232,16,5,20081228,'2008-12-28',59,4.00,236.00),(272,109,38,16,5,20090409,'2009-04-09',8,4.00,32.00),(273,109,53,16,5,20090409,'2009-04-09',12,9.00,108.00),(274,109,63,16,5,20090409,'2009-04-09',14,8.00,112.00),(275,109,128,16,5,20090409,'2009-04-09',20,10.00,200.00),(276,109,143,16,5,20090409,'2009-04-09',10,5.00,50.00),(277,109,149,16,5,20090409,'2009-04-09',3,5.00,15.00),(278,109,154,16,5,20090409,'2009-04-09',2,18.00,36.00),(287,114,99,30,30,20090406,'2009-04-06',2,15.00,30.00),(288,114,102,30,30,20090406,'2009-04-06',1,32.00,32.00),(289,114,170,30,30,20090406,'2009-04-06',17,4.00,68.00),(290,114,203,30,30,20090406,'2009-04-06',4,6.00,24.00),(293,52,87,14,30,20081210,'2008-12-10',10,70.00,700.00),(296,61,87,1,19,20090124,'2009-01-24',10,70.00,700.00),(299,64,87,3,22,20090207,'2009-02-07',10,70.00,700.00),(300,65,87,3,22,20090210,'2009-02-10',10,70.00,700.00),(302,67,87,15,5,20090111,'2009-01-11',10,70.00,700.00),(303,68,87,15,5,20081115,'2008-11-15',10,70.00,700.00),(304,111,87,30,30,20090302,'2009-03-02',10,70.00,700.00),(307,114,87,30,30,20090406,'2009-04-06',10,70.00,700.00),(309,108,87,16,5,20081228,'2008-12-28',10,70.00,700.00),(310,109,87,16,5,20090409,'2009-04-09',10,70.00,700.00),(312,101,87,36,31,20090115,'2009-01-15',10,70.00,700.00),(313,103,87,35,18,20080628,'2008-06-28',10,70.00,700.00);
/*!40000 ALTER TABLE `lim_ventas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stg_cliente`
--

DROP TABLE IF EXISTS `stg_cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stg_cliente` (
  `ID_cliente` int NOT NULL,
  `Nombre_Cliente` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Ciudad` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Pais` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ID_empleado_rep_ventas` int DEFAULT NULL,
  PRIMARY KEY (`ID_cliente`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stg_cliente`
--

LOCK TABLES `stg_cliente` WRITE;
/*!40000 ALTER TABLE `stg_cliente` DISABLE KEYS */;
INSERT INTO `stg_cliente` VALUES (1,'GoldFish Garden','San Francisco','USA',19),(2,'Gardening Associates','Miami','USA',19),(3,'Gerudo Valley','New York','USA',22),(4,'Tendo Garden','Miami','USA',22),(5,'Lasas S.A.','Fuenlabrada','Spain',8),(6,'Beragua','Madrid','Spain',11),(7,'Club Golf Puerta del hierro','Madrid','Spain',11),(8,'Naturagua','Madrid','Spain',11),(9,'DaraDistribuciones','Madrid','Spain',11),(10,'Madrileña de riegos','Madrid','Spain',11),(11,'Lasas S.A.','Fuenlabrada','Spain',8),(12,'Camunas Jardines S.L.','San Lorenzo del Escorial','Spain',8),(13,'Dardena S.A.','Madrid','Spain',8),(14,'Jardin de Flores','Madrid','Spain',30),(15,'Flores Marivi','Fuenlabrada','Spain',5),(16,'Flowers, S.A','Montornes del valles','Spain',5),(17,'Naturajardin','Madrid','Spain',30),(18,'Golf S.A.','Santa cruz de Tenerife','Spain',12),(19,'Americh Golf Management SL','Barcelona','Spain',12),(20,'Aloha','Canarias','Spain',12),(21,'El Prat','Barcelona','Spain',12),(22,'Sotogrande','Sotogrande','Spain',12),(23,'Vivero Humanes','Humanes','Spain',30),(24,'Fuenla City','Fuenlabrada','Spain',5),(25,'Jardines y Mansiones Cactus SL','Madrid','Spain',9),(26,'Jardinerías Matías SL','Madrid','Spain',9),(27,'Agrojardin','Getafe','Spain',30),(28,'Top Campo','Humanes','Spain',5),(29,'Jardineria Sara','Fuenlabrada','Spain',5),(30,'Campohermoso','Fuenlabrada','Spain',30),(31,'france telecom','Paris','France',16),(32,'Musée du Louvre','Paris','France',16),(33,'Tutifruti S.A','Sydney','Australia',31),(34,'Flores S.L.','Madrid','Spain',18),(35,'The Magic Garden','London','United Kingdom',18),(36,'El Jardin Viviente S.L','Sydney','Australia',31);
/*!40000 ALTER TABLE `stg_cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stg_producto`
--

DROP TABLE IF EXISTS `stg_producto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stg_producto` (
  `ID_producto` int NOT NULL,
  `CodigoProducto` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Nombre_Producto` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Id_Categoria` int DEFAULT NULL,
  `Nombre_Categoria` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Proveedor` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Precio_Venta` decimal(15,2) DEFAULT NULL,
  PRIMARY KEY (`ID_producto`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stg_producto`
--

LOCK TABLES `stg_producto` WRITE;
/*!40000 ALTER TABLE `stg_producto` DISABLE KEYS */;
INSERT INTO `stg_producto` VALUES (1,'11679','Sierra de Poda 400MM',2,'Herramientas','HiperGarden Tools',14.00),(2,'21636','Pala',2,'Herramientas','HiperGarden Tools',14.00),(3,'22225','Rastrillo de Jardín',2,'Herramientas','HiperGarden Tools',12.00),(4,'30310','Azadón',2,'Herramientas','HiperGarden Tools',12.00),(5,'AR-001','Ajedrea',3,'Aromaticas','Murcia Seasons',1.00),(6,'AR-002','Lavándula Dentata',3,'Aromaticas','Murcia Seasons',1.00),(7,'AR-003','Mejorana',3,'Aromaticas','Murcia Seasons',1.00),(8,'AR-004','Melissa ',3,'Aromaticas','Murcia Seasons',1.00),(9,'AR-005','Mentha Sativa',3,'Aromaticas','Murcia Seasons',1.00),(10,'AR-006','Petrosilium Hortense (Peregil)',3,'Aromaticas','Murcia Seasons',1.00),(11,'AR-007','Salvia Mix',3,'Aromaticas','Murcia Seasons',1.00),(12,'AR-008','Thymus Citriodra (Tomillo limón)',3,'Aromaticas','Murcia Seasons',1.00),(13,'AR-009','Thymus Vulgaris',3,'Aromaticas','Murcia Seasons',1.00),(14,'AR-010','Santolina Chamaecyparys',3,'Aromaticas','Murcia Seasons',1.00),(15,'FR-1','Expositor Cítricos Mix',4,'Frutales','Frutales Talavera S.A',7.00),(16,'FR-10','Limonero 2 años injerto',4,'Frutales','NaranjasValencianas.com',7.00),(17,'FR-100','Nectarina',4,'Frutales','Frutales Talavera S.A',11.00),(18,'FR-101','Nogal',4,'Frutales','Frutales Talavera S.A',13.00),(19,'FR-102','Olea-Olivos',4,'Frutales','Frutales Talavera S.A',18.00),(20,'FR-103','Olea-Olivos',4,'Frutales','Frutales Talavera S.A',25.00),(21,'FR-104','Olea-Olivos',4,'Frutales','Frutales Talavera S.A',49.00),(22,'FR-105','Olea-Olivos',4,'Frutales','Frutales Talavera S.A',70.00),(23,'FR-106','Peral',4,'Frutales','Frutales Talavera S.A',11.00),(24,'FR-107','Peral',4,'Frutales','Frutales Talavera S.A',22.00),(25,'FR-108','Peral',4,'Frutales','Frutales Talavera S.A',32.00),(26,'FR-11','Limonero 30/40',4,'Frutales','NaranjasValencianas.com',100.00),(27,'FR-12','Kunquat ',4,'Frutales','NaranjasValencianas.com',21.00),(28,'FR-13','Kunquat  EXTRA con FRUTA',4,'Frutales','NaranjasValencianas.com',57.00),(29,'FR-14','Calamondin Mini',4,'Frutales','Frutales Talavera S.A',10.00),(30,'FR-15','Calamondin Copa ',4,'Frutales','Frutales Talavera S.A',25.00),(31,'FR-16','Calamondin Copa EXTRA Con FRUTA',4,'Frutales','Frutales Talavera S.A',45.00),(32,'FR-17','Rosal bajo 1Âª -En maceta-inicio brotación',4,'Frutales','Frutales Talavera S.A',2.00),(33,'FR-18','ROSAL TREPADOR',4,'Frutales','Frutales Talavera S.A',4.00),(34,'FR-19','Camelia Blanco, Chrysler Rojo, Soraya Naranja, ',4,'Frutales','NaranjasValencianas.com',4.00),(35,'FR-2','Naranjo -Plantón joven 1 año injerto',4,'Frutales','NaranjasValencianas.com',6.00),(36,'FR-20','Landora Amarillo, Rose Gaujard bicolor blanco-rojo',4,'Frutales','Frutales Talavera S.A',4.00),(37,'FR-21','Kordes Perfect bicolor rojo-amarillo, Roundelay rojo fuerte',4,'Frutales','Frutales Talavera S.A',4.00),(38,'FR-22','Pitimini rojo',4,'Frutales','Frutales Talavera S.A',4.00),(39,'FR-23','Rosal copa ',4,'Frutales','Frutales Talavera S.A',8.00),(40,'FR-24','Albaricoquero Corbato',4,'Frutales','Melocotones de Cieza S.A.',8.00),(41,'FR-25','Albaricoquero Moniqui',4,'Frutales','Melocotones de Cieza S.A.',8.00),(42,'FR-26','Albaricoquero Kurrot',4,'Frutales','Melocotones de Cieza S.A.',8.00),(43,'FR-27','Cerezo Burlat',4,'Frutales','Jerte Distribuciones S.L.',8.00),(44,'FR-28','Cerezo Picota',4,'Frutales','Jerte Distribuciones S.L.',8.00),(45,'FR-29','Cerezo Napoleón',4,'Frutales','Jerte Distribuciones S.L.',8.00),(46,'FR-3','Naranjo 2 años injerto',4,'Frutales','NaranjasValencianas.com',7.00),(47,'FR-30','Ciruelo R. Claudia Verde   ',4,'Frutales','Frutales Talavera S.A',8.00),(48,'FR-31','Ciruelo Santa Rosa',4,'Frutales','Frutales Talavera S.A',8.00),(49,'FR-32','Ciruelo Golden Japan',4,'Frutales','Frutales Talavera S.A',8.00),(50,'FR-33','Ciruelo Friar',4,'Frutales','Frutales Talavera S.A',8.00),(51,'FR-34','Ciruelo Reina C. De Ollins',4,'Frutales','Frutales Talavera S.A',8.00),(52,'FR-35','Ciruelo Claudia Negra',4,'Frutales','Frutales Talavera S.A',8.00),(53,'FR-36','Granado Mollar de Elche',4,'Frutales','Frutales Talavera S.A',9.00),(54,'FR-37','Higuera Napolitana',4,'Frutales','Frutales Talavera S.A',9.00),(55,'FR-38','Higuera Verdal',4,'Frutales','Frutales Talavera S.A',9.00),(56,'FR-39','Higuera Breva',4,'Frutales','Frutales Talavera S.A',9.00),(57,'FR-4','Naranjo calibre 8/10',4,'Frutales','NaranjasValencianas.com',29.00),(58,'FR-40','Manzano Starking Delicious',4,'Frutales','Frutales Talavera S.A',8.00),(59,'FR-41','Manzano Reineta',4,'Frutales','Frutales Talavera S.A',8.00),(60,'FR-42','Manzano Golden Delicious',4,'Frutales','Frutales Talavera S.A',8.00),(61,'FR-43','Membrillero Gigante de Wranja',4,'Frutales','Frutales Talavera S.A',8.00),(62,'FR-44','Melocotonero Spring Crest',4,'Frutales','Melocotones de Cieza S.A.',8.00),(63,'FR-45','Melocotonero Amarillo de Agosto',4,'Frutales','Melocotones de Cieza S.A.',8.00),(64,'FR-46','Melocotonero Federica',4,'Frutales','Melocotones de Cieza S.A.',8.00),(65,'FR-47','Melocotonero Paraguayo',4,'Frutales','Melocotones de Cieza S.A.',8.00),(66,'FR-48','Nogal Común',4,'Frutales','Frutales Talavera S.A',9.00),(67,'FR-49','Parra Uva de Mesa',4,'Frutales','Frutales Talavera S.A',8.00),(68,'FR-5','Mandarino -Plantón joven',4,'Frutales','Frutales Talavera S.A',6.00),(69,'FR-50','Peral Castell',4,'Frutales','Frutales Talavera S.A',8.00),(70,'FR-51','Peral Williams',4,'Frutales','Frutales Talavera S.A',8.00),(71,'FR-52','Peral Conference',4,'Frutales','Frutales Talavera S.A',8.00),(72,'FR-53','Peral Blanq. de Aranjuez',4,'Frutales','Frutales Talavera S.A',8.00),(73,'FR-54','Níspero Tanaca',4,'Frutales','Frutales Talavera S.A',9.00),(74,'FR-55','Olivo Cipresino',4,'Frutales','Frutales Talavera S.A',8.00),(75,'FR-56','Nectarina',4,'Frutales','Frutales Talavera S.A',8.00),(76,'FR-57','Kaki Rojo Brillante',4,'Frutales','NaranjasValencianas.com',9.00),(77,'FR-58','Albaricoquero',4,'Frutales','Melocotones de Cieza S.A.',11.00),(78,'FR-59','Albaricoquero',4,'Frutales','Melocotones de Cieza S.A.',22.00),(79,'FR-6','Mandarino 2 años injerto',4,'Frutales','Frutales Talavera S.A',7.00),(80,'FR-60','Albaricoquero',4,'Frutales','Melocotones de Cieza S.A.',32.00),(81,'FR-61','Albaricoquero',4,'Frutales','Melocotones de Cieza S.A.',49.00),(82,'FR-62','Albaricoquero',4,'Frutales','Melocotones de Cieza S.A.',70.00),(83,'FR-63','Cerezo',4,'Frutales','Jerte Distribuciones S.L.',11.00),(84,'FR-64','Cerezo',4,'Frutales','Jerte Distribuciones S.L.',22.00),(85,'FR-65','Cerezo',4,'Frutales','Jerte Distribuciones S.L.',32.00),(86,'FR-66','Cerezo',4,'Frutales','Jerte Distribuciones S.L.',49.00),(87,'FR-67','Cerezo',4,'Frutales','Jerte Distribuciones S.L.',70.00),(88,'FR-68','Cerezo',4,'Frutales','Jerte Distribuciones S.L.',80.00),(89,'FR-69','Cerezo',4,'Frutales','Jerte Distribuciones S.L.',91.00),(90,'FR-7','Mandarino calibre 8/10',4,'Frutales','Frutales Talavera S.A',29.00),(91,'FR-70','Ciruelo',4,'Frutales','Frutales Talavera S.A',11.00),(92,'FR-71','Ciruelo',4,'Frutales','Frutales Talavera S.A',22.00),(93,'FR-72','Ciruelo',4,'Frutales','Frutales Talavera S.A',32.00),(94,'FR-73','Granado',4,'Frutales','Frutales Talavera S.A',13.00),(95,'FR-74','Granado',4,'Frutales','Frutales Talavera S.A',22.00),(96,'FR-75','Granado',4,'Frutales','Frutales Talavera S.A',32.00),(97,'FR-76','Granado',4,'Frutales','Frutales Talavera S.A',49.00),(98,'FR-77','Granado',4,'Frutales','Frutales Talavera S.A',70.00),(99,'FR-78','Higuera',4,'Frutales','Frutales Talavera S.A',15.00),(100,'FR-79','Higuera',4,'Frutales','Frutales Talavera S.A',22.00),(101,'FR-8','Limonero -Plantón joven',4,'Frutales','NaranjasValencianas.com',6.00),(102,'FR-80','Higuera',4,'Frutales','Frutales Talavera S.A',32.00),(103,'FR-81','Higuera',4,'Frutales','Frutales Talavera S.A',49.00),(104,'FR-82','Higuera',4,'Frutales','Frutales Talavera S.A',70.00),(105,'FR-83','Higuera',4,'Frutales','Frutales Talavera S.A',80.00),(106,'FR-84','Kaki',4,'Frutales','NaranjasValencianas.com',13.00),(107,'FR-85','Kaki',4,'Frutales','NaranjasValencianas.com',70.00),(108,'FR-86','Manzano',4,'Frutales','Frutales Talavera S.A',11.00),(109,'FR-87','Manzano',4,'Frutales','Frutales Talavera S.A',22.00),(110,'FR-88','Manzano',4,'Frutales','Frutales Talavera S.A',32.00),(111,'FR-89','Manzano',4,'Frutales','Frutales Talavera S.A',49.00),(112,'FR-9','Limonero calibre 8/10',4,'Frutales','NaranjasValencianas.com',29.00),(113,'FR-90','Níspero',4,'Frutales','Frutales Talavera S.A',70.00),(114,'FR-91','Níspero',4,'Frutales','Frutales Talavera S.A',80.00),(115,'FR-92','Melocotonero',4,'Frutales','Melocotones de Cieza S.A.',11.00),(116,'FR-93','Melocotonero',4,'Frutales','Melocotones de Cieza S.A.',22.00),(117,'FR-94','Melocotonero',4,'Frutales','Melocotones de Cieza S.A.',32.00),(118,'FR-95','Melocotonero',4,'Frutales','Melocotones de Cieza S.A.',49.00),(119,'FR-96','Membrillero',4,'Frutales','Frutales Talavera S.A',11.00),(120,'FR-97','Membrillero',4,'Frutales','Frutales Talavera S.A',22.00),(121,'FR-98','Membrillero',4,'Frutales','Frutales Talavera S.A',32.00),(122,'FR-99','Membrillero',4,'Frutales','Frutales Talavera S.A',49.00),(123,'OR-001','Arbustos Mix Maceta',5,'Ornamentales','Valencia Garden Service',5.00),(124,'OR-100','Mimosa Injerto CLASICA Dealbata ',5,'Ornamentales','Viveros EL OASIS',12.00),(125,'OR-101','Expositor Mimosa Semilla Mix',5,'Ornamentales','Viveros EL OASIS',6.00),(126,'OR-102','Mimosa Semilla Bayleyana  ',5,'Ornamentales','Viveros EL OASIS',6.00),(127,'OR-103','Mimosa Semilla Bayleyana   ',5,'Ornamentales','Viveros EL OASIS',10.00),(128,'OR-104','Mimosa Semilla Cyanophylla    ',5,'Ornamentales','Viveros EL OASIS',10.00),(129,'OR-105','Mimosa Semilla Espectabilis  ',5,'Ornamentales','Viveros EL OASIS',6.00),(130,'OR-106','Mimosa Semilla Longifolia   ',5,'Ornamentales','Viveros EL OASIS',10.00),(131,'OR-107','Mimosa Semilla Floribunda 4 estaciones',5,'Ornamentales','Viveros EL OASIS',6.00),(132,'OR-108','Abelia Floribunda',5,'Ornamentales','Viveros EL OASIS',5.00),(133,'OR-109','Callistemom (Mix)',5,'Ornamentales','Viveros EL OASIS',5.00),(134,'OR-110','Callistemom (Mix)',5,'Ornamentales','Viveros EL OASIS',2.00),(135,'OR-111','Corylus Avellana \"Contorta\"',5,'Ornamentales','Viveros EL OASIS',5.00),(136,'OR-112','Escallonia (Mix)',5,'Ornamentales','Viveros EL OASIS',5.00),(137,'OR-113','Evonimus Emerald Gayeti',5,'Ornamentales','Viveros EL OASIS',5.00),(138,'OR-114','Evonimus Pulchellus',5,'Ornamentales','Viveros EL OASIS',5.00),(139,'OR-115','Forsytia Intermedia \"Lynwood\"',5,'Ornamentales','Viveros EL OASIS',7.00),(140,'OR-116','Hibiscus Syriacus  \"Diana\" -Blanco Puro',5,'Ornamentales','Viveros EL OASIS',7.00),(141,'OR-117','Hibiscus Syriacus  \"Helene\" -Blanco-C.rojo',5,'Ornamentales','Viveros EL OASIS',7.00),(142,'OR-118','Hibiscus Syriacus \"Pink Giant\" Rosa',5,'Ornamentales','Viveros EL OASIS',7.00),(143,'OR-119','Laurus Nobilis Arbusto - Ramificado Bajo',5,'Ornamentales','Viveros EL OASIS',5.00),(144,'OR-120','Lonicera Nitida ',5,'Ornamentales','Viveros EL OASIS',5.00),(145,'OR-121','Lonicera Nitida \"Maigrum\"',5,'Ornamentales','Viveros EL OASIS',5.00),(146,'OR-122','Lonicera Pileata',5,'Ornamentales','Viveros EL OASIS',5.00),(147,'OR-123','Philadelphus \"Virginal\"',5,'Ornamentales','Viveros EL OASIS',5.00),(148,'OR-124','Prunus pisardii  ',5,'Ornamentales','Viveros EL OASIS',5.00),(149,'OR-125','Viburnum Tinus \"Eve Price\"',5,'Ornamentales','Viveros EL OASIS',5.00),(150,'OR-126','Weigelia \"Bristol Ruby\"',5,'Ornamentales','Viveros EL OASIS',5.00),(151,'OR-127','Camelia japonica',5,'Ornamentales','Viveros EL OASIS',7.00),(152,'OR-128','Camelia japonica ejemplar',5,'Ornamentales','Viveros EL OASIS',98.00),(153,'OR-129','Camelia japonica ejemplar',5,'Ornamentales','Viveros EL OASIS',110.00),(154,'OR-130','Callistemom COPA',5,'Ornamentales','Viveros EL OASIS',18.00),(155,'OR-131','Leptospermum formado PIRAMIDE',5,'Ornamentales','Viveros EL OASIS',18.00),(156,'OR-132','Leptospermum COPA',5,'Ornamentales','Viveros EL OASIS',18.00),(157,'OR-133','Nerium oleander-CALIDAD \"GARDEN\"',5,'Ornamentales','Viveros EL OASIS',2.00),(158,'OR-134','Nerium Oleander Arbusto GRANDE',5,'Ornamentales','Viveros EL OASIS',38.00),(159,'OR-135','Nerium oleander COPA  Calibre 6/8',5,'Ornamentales','Viveros EL OASIS',5.00),(160,'OR-136','Nerium oleander ARBOL Calibre 8/10',5,'Ornamentales','Viveros EL OASIS',18.00),(161,'OR-137','ROSAL TREPADOR',5,'Ornamentales','Viveros EL OASIS',4.00),(162,'OR-138','Camelia Blanco, Chrysler Rojo, Soraya Naranja, ',5,'Ornamentales','Viveros EL OASIS',4.00),(163,'OR-139','Landora Amarillo, Rose Gaujard bicolor blanco-rojo',5,'Ornamentales','Viveros EL OASIS',4.00),(164,'OR-140','Kordes Perfect bicolor rojo-amarillo, Roundelay rojo fuerte',5,'Ornamentales','Viveros EL OASIS',4.00),(165,'OR-141','Pitimini rojo',5,'Ornamentales','Viveros EL OASIS',4.00),(166,'OR-142','Solanum Jazminoide',5,'Ornamentales','Viveros EL OASIS',2.00),(167,'OR-143','Wisteria Sinensis  azul, rosa, blanca',5,'Ornamentales','Viveros EL OASIS',9.00),(168,'OR-144','Wisteria Sinensis INJERTADAS DECÃ“',5,'Ornamentales','Viveros EL OASIS',12.00),(169,'OR-145','Bougamvillea Sanderiana Tutor',5,'Ornamentales','Viveros EL OASIS',2.00),(170,'OR-146','Bougamvillea Sanderiana Tutor',5,'Ornamentales','Viveros EL OASIS',4.00),(171,'OR-147','Bougamvillea Sanderiana Tutor',5,'Ornamentales','Viveros EL OASIS',7.00),(172,'OR-148','Bougamvillea Sanderiana Espaldera',5,'Ornamentales','Viveros EL OASIS',7.00),(173,'OR-149','Bougamvillea Sanderiana Espaldera',5,'Ornamentales','Viveros EL OASIS',17.00),(174,'OR-150','Bougamvillea roja, naranja',5,'Ornamentales','Viveros EL OASIS',2.00),(175,'OR-151','Bougamvillea Sanderiana, 3 tut. piramide',5,'Ornamentales','Viveros EL OASIS',6.00),(176,'OR-152','Expositor Árboles clima continental',5,'Ornamentales','Viveros EL OASIS',6.00),(177,'OR-153','Expositor Árboles clima mediterráneo',5,'Ornamentales','Viveros EL OASIS',6.00),(178,'OR-154','Expositor Árboles borde del mar',5,'Ornamentales','Viveros EL OASIS',6.00),(179,'OR-155','Acer Negundo  ',5,'Ornamentales','Viveros EL OASIS',6.00),(180,'OR-156','Acer platanoides  ',5,'Ornamentales','Viveros EL OASIS',10.00),(181,'OR-157','Acer Pseudoplatanus ',5,'Ornamentales','Viveros EL OASIS',10.00),(182,'OR-158','Brachychiton Acerifolius  ',5,'Ornamentales','Viveros EL OASIS',6.00),(183,'OR-159','Brachychiton Discolor  ',5,'Ornamentales','Viveros EL OASIS',6.00),(184,'OR-160','Brachychiton Rupestris',5,'Ornamentales','Viveros EL OASIS',10.00),(185,'OR-161','Cassia Corimbosa  ',5,'Ornamentales','Viveros EL OASIS',6.00),(186,'OR-162','Cassia Corimbosa ',5,'Ornamentales','Viveros EL OASIS',10.00),(187,'OR-163','Chitalpa Summer Bells   ',5,'Ornamentales','Viveros EL OASIS',10.00),(188,'OR-164','Erytrina Kafra',5,'Ornamentales','Viveros EL OASIS',6.00),(189,'OR-165','Erytrina Kafra',5,'Ornamentales','Viveros EL OASIS',10.00),(190,'OR-166','Eucalyptus Citriodora  ',5,'Ornamentales','Viveros EL OASIS',6.00),(191,'OR-167','Eucalyptus Ficifolia  ',5,'Ornamentales','Viveros EL OASIS',6.00),(192,'OR-168','Eucalyptus Ficifolia   ',5,'Ornamentales','Viveros EL OASIS',10.00),(193,'OR-169','Hibiscus Syriacus  Var. Injertadas 1 Tallo ',5,'Ornamentales','Viveros EL OASIS',12.00),(194,'OR-170','Lagunaria Patersonii  ',5,'Ornamentales','Viveros EL OASIS',6.00),(195,'OR-171','Lagunaria Patersonii   ',5,'Ornamentales','Viveros EL OASIS',10.00),(196,'OR-172','Lagunaria patersonii  calibre 8/10',5,'Ornamentales','Viveros EL OASIS',18.00),(197,'OR-173','Morus Alba  ',5,'Ornamentales','Viveros EL OASIS',6.00),(198,'OR-174','Morus Alba  calibre 8/10',5,'Ornamentales','Viveros EL OASIS',18.00),(199,'OR-175','Platanus Acerifolia   ',5,'Ornamentales','Viveros EL OASIS',10.00),(200,'OR-176','Prunus pisardii  ',5,'Ornamentales','Viveros EL OASIS',10.00),(201,'OR-177','Robinia Pseudoacacia Casque Rouge   ',5,'Ornamentales','Viveros EL OASIS',15.00),(202,'OR-178','Salix Babylonica  Pendula  ',5,'Ornamentales','Viveros EL OASIS',6.00),(203,'OR-179','Sesbania Punicea   ',5,'Ornamentales','Viveros EL OASIS',6.00),(204,'OR-180','Tamarix  Ramosissima Pink Cascade   ',5,'Ornamentales','Viveros EL OASIS',6.00),(205,'OR-181','Tamarix  Ramosissima Pink Cascade   ',5,'Ornamentales','Viveros EL OASIS',10.00),(206,'OR-182','Tecoma Stands   ',5,'Ornamentales','Viveros EL OASIS',6.00),(207,'OR-183','Tecoma Stands  ',5,'Ornamentales','Viveros EL OASIS',10.00),(208,'OR-184','Tipuana Tipu  ',5,'Ornamentales','Viveros EL OASIS',6.00),(209,'OR-185','Pleioblastus distichus-Bambú enano',5,'Ornamentales','Viveros EL OASIS',6.00),(210,'OR-186','Sasa palmata ',5,'Ornamentales','Viveros EL OASIS',6.00),(211,'OR-187','Sasa palmata ',5,'Ornamentales','Viveros EL OASIS',10.00),(212,'OR-188','Sasa palmata ',5,'Ornamentales','Viveros EL OASIS',25.00),(213,'OR-189','Phylostachys aurea',5,'Ornamentales','Viveros EL OASIS',22.00),(214,'OR-190','Phylostachys aurea',5,'Ornamentales','Viveros EL OASIS',32.00),(215,'OR-191','Phylostachys Bambusa Spectabilis',5,'Ornamentales','Viveros EL OASIS',24.00),(216,'OR-192','Phylostachys biseti',5,'Ornamentales','Viveros EL OASIS',22.00),(217,'OR-193','Phylostachys biseti',5,'Ornamentales','Viveros EL OASIS',20.00),(218,'OR-194','Pseudosasa japonica (Metake)',5,'Ornamentales','Viveros EL OASIS',20.00),(219,'OR-195','Pseudosasa japonica (Metake) ',5,'Ornamentales','Viveros EL OASIS',6.00),(220,'OR-196','Cedrus Deodara ',5,'Ornamentales','Viveros EL OASIS',10.00),(221,'OR-197','Cedrus Deodara \"Feeling Blue\" Novedad',5,'Ornamentales','Viveros EL OASIS',12.00),(222,'OR-198','Juniperus chinensis \"Blue Alps\"',5,'Ornamentales','Viveros EL OASIS',4.00),(223,'OR-199','Juniperus Chinensis Stricta',5,'Ornamentales','Viveros EL OASIS',4.00),(224,'OR-200','Juniperus horizontalis Wiltonii',5,'Ornamentales','Viveros EL OASIS',4.00),(225,'OR-201','Juniperus squamata \"Blue Star\"',5,'Ornamentales','Viveros EL OASIS',4.00),(226,'OR-202','Juniperus x media Phitzeriana verde',5,'Ornamentales','Viveros EL OASIS',4.00),(227,'OR-203','Pinus Canariensis',5,'Ornamentales','Viveros EL OASIS',10.00),(228,'OR-204','Pinus Halepensis',5,'Ornamentales','Viveros EL OASIS',10.00),(229,'OR-205','Pinus Pinea -Pino Piñonero',5,'Ornamentales','Viveros EL OASIS',10.00),(230,'OR-206','Thuja Esmeralda ',5,'Ornamentales','Viveros EL OASIS',5.00),(231,'OR-207','Tuja Occidentalis Woodwardii',5,'Ornamentales','Viveros EL OASIS',4.00),(232,'OR-208','Tuja orientalis \"Aurea nana\"',5,'Ornamentales','Viveros EL OASIS',4.00),(233,'OR-209','Archontophoenix Cunninghamiana',5,'Ornamentales','Viveros EL OASIS',10.00),(234,'OR-210','Beucarnea Recurvata',5,'Ornamentales','Viveros EL OASIS',39.00),(235,'OR-211','Beucarnea Recurvata',5,'Ornamentales','Viveros EL OASIS',59.00),(236,'OR-212','Bismarckia Nobilis',5,'Ornamentales','Viveros EL OASIS',217.00),(237,'OR-213','Bismarckia Nobilis',5,'Ornamentales','Viveros EL OASIS',266.00),(238,'OR-214','Brahea Armata',5,'Ornamentales','Viveros EL OASIS',10.00),(239,'OR-215','Brahea Armata',5,'Ornamentales','Viveros EL OASIS',112.00),(240,'OR-216','Brahea Edulis',5,'Ornamentales','Viveros EL OASIS',19.00),(241,'OR-217','Brahea Edulis',5,'Ornamentales','Viveros EL OASIS',64.00),(242,'OR-218','Butia Capitata',5,'Ornamentales','Viveros EL OASIS',25.00),(243,'OR-219','Butia Capitata',5,'Ornamentales','Viveros EL OASIS',29.00),(244,'OR-220','Butia Capitata',5,'Ornamentales','Viveros EL OASIS',36.00),(245,'OR-221','Butia Capitata',5,'Ornamentales','Viveros EL OASIS',59.00),(246,'OR-222','Butia Capitata',5,'Ornamentales','Viveros EL OASIS',87.00),(247,'OR-223','Chamaerops Humilis',5,'Ornamentales','Viveros EL OASIS',4.00),(248,'OR-224','Chamaerops Humilis',5,'Ornamentales','Viveros EL OASIS',7.00),(249,'OR-225','Chamaerops Humilis',5,'Ornamentales','Viveros EL OASIS',10.00),(250,'OR-226','Chamaerops Humilis',5,'Ornamentales','Viveros EL OASIS',38.00),(251,'OR-227','Chamaerops Humilis',5,'Ornamentales','Viveros EL OASIS',64.00),(252,'OR-228','Chamaerops Humilis \"Cerifera\"',5,'Ornamentales','Viveros EL OASIS',32.00),(253,'OR-229','Chrysalidocarpus Lutescens -ARECA',5,'Ornamentales','Viveros EL OASIS',22.00),(254,'OR-230','Cordyline Australis -DRACAENA',5,'Ornamentales','Viveros EL OASIS',38.00),(255,'OR-231','Cycas Revoluta',5,'Ornamentales','Viveros EL OASIS',15.00),(256,'OR-232','Cycas Revoluta',5,'Ornamentales','Viveros EL OASIS',34.00),(257,'OR-233','Dracaena Drago',5,'Ornamentales','Viveros EL OASIS',13.00),(258,'OR-234','Dracaena Drago',5,'Ornamentales','Viveros EL OASIS',64.00),(259,'OR-235','Dracaena Drago',5,'Ornamentales','Viveros EL OASIS',92.00),(260,'OR-236','Jubaea Chilensis',5,'Ornamentales','Viveros EL OASIS',49.00),(261,'OR-237','Livistonia Australis',5,'Ornamentales','Viveros EL OASIS',19.00),(262,'OR-238','Livistonia Decipiens',5,'Ornamentales','Viveros EL OASIS',19.00),(263,'OR-239','Livistonia Decipiens',5,'Ornamentales','Viveros EL OASIS',49.00),(264,'OR-240','Phoenix Canariensis',5,'Ornamentales','Viveros EL OASIS',6.00),(265,'OR-241','Phoenix Canariensis',5,'Ornamentales','Viveros EL OASIS',19.00),(266,'OR-242','Rhaphis Excelsa',5,'Ornamentales','Viveros EL OASIS',21.00),(267,'OR-243','Rhaphis Humilis',5,'Ornamentales','Viveros EL OASIS',64.00),(268,'OR-244','Sabal Minor',5,'Ornamentales','Viveros EL OASIS',11.00),(269,'OR-245','Sabal Minor',5,'Ornamentales','Viveros EL OASIS',34.00),(270,'OR-246','Trachycarpus Fortunei',5,'Ornamentales','Viveros EL OASIS',18.00),(271,'OR-247','Trachycarpus Fortunei',5,'Ornamentales','Viveros EL OASIS',462.00),(272,'OR-248','Washingtonia Robusta',5,'Ornamentales','Viveros EL OASIS',3.00),(273,'OR-249','Washingtonia Robusta',5,'Ornamentales','Viveros EL OASIS',5.00),(274,'OR-250','Yucca Jewel',5,'Ornamentales','Viveros EL OASIS',10.00),(275,'OR-251','Zamia Furfuracaea',5,'Ornamentales','Viveros EL OASIS',168.00),(276,'OR-99','Mimosa DEALBATA Gaulois Astier  ',5,'Ornamentales','Viveros EL OASIS',14.00);
/*!40000 ALTER TABLE `stg_producto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stg_vendedor`
--

DROP TABLE IF EXISTS `stg_vendedor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stg_vendedor` (
  `ID_empleado` int NOT NULL,
  `Nombre_Vendedor` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Puesto` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Ciudad_Oficina` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Pais_Oficina` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`ID_empleado`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stg_vendedor`
--

LOCK TABLES `stg_vendedor` WRITE;
/*!40000 ALTER TABLE `stg_vendedor` DISABLE KEYS */;
INSERT INTO `stg_vendedor` VALUES (1,'Marcos Magaña Perez','Director General','Talavera de la Reina','España'),(2,'Ruben López Martinez','Subdirector Marketing','Talavera de la Reina','España'),(3,'Alberto Soria Carrasco','Subdirector Ventas','Talavera de la Reina','España'),(4,'Maria Solís Jerez','Secretaria','Talavera de la Reina','España'),(5,'Felipe Rosas Marquez','Representante Ventas','Talavera de la Reina','España'),(6,'Juan Carlos Ortiz Serrano','Representante Ventas','Talavera de la Reina','España'),(7,'Carlos Soria Jimenez','Director Oficina','Madrid','España'),(8,'Mariano López Murcia','Representante Ventas','Madrid','España'),(9,'Lucio Campoamor Martín','Representante Ventas','Madrid','España'),(10,'Hilario Rodriguez Huertas','Representante Ventas','Madrid','España'),(11,'Emmanuel Magaña Perez','Director Oficina','Barcelona','España'),(12,'José Manuel Martinez De la Osa','Representante Ventas','Barcelona','España'),(13,'David Palma Aceituno','Representante Ventas','Barcelona','España'),(14,'Oscar Palma Aceituno','Representante Ventas','Barcelona','España'),(15,'Francois Fignon ','Director Oficina','Paris','Francia'),(16,'Lionel Narvaez ','Representante Ventas','Paris','Francia'),(17,'Laurent Serra ','Representante Ventas','Paris','Francia'),(18,'Michael Bolton ','Director Oficina','San Francisco','EEUU'),(19,'Walter Santiago Sanchez Lopez','Representante Ventas','San Francisco','EEUU'),(20,'Hilary Washington ','Director Oficina','Boston','EEUU'),(21,'Marcus Paxton ','Representante Ventas','Boston','EEUU'),(22,'Lorena Paxton ','Representante Ventas','Boston','EEUU'),(23,'Nei Nishikori ','Director Oficina','Tokyo','Japón'),(24,'Narumi Riko ','Representante Ventas','Tokyo','Japón'),(25,'Takuma Nomura ','Representante Ventas','Tokyo','Japón'),(26,'Amy Johnson ','Director Oficina','Londres','Inglaterra'),(27,'Larry Westfalls ','Representante Ventas','Londres','Inglaterra'),(28,'John Walton ','Representante Ventas','Londres','Inglaterra'),(29,'Kevin Fallmer ','Director Oficina','Sydney','Australia'),(30,'Julian Bellinelli ','Representante Ventas','Sydney','Australia'),(31,'Mariko Kishi ','Representante Ventas','Sydney','Australia');
/*!40000 ALTER TABLE `stg_vendedor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stg_ventas`
--

DROP TABLE IF EXISTS `stg_ventas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stg_ventas` (
  `ID_detalle_pedido` int NOT NULL,
  `ID_pedido` int DEFAULT NULL,
  `ID_producto` int DEFAULT NULL,
  `ID_cliente` int DEFAULT NULL,
  `ID_vendedor` int DEFAULT NULL,
  `Fecha_Pedido` date DEFAULT NULL,
  `Cantidad` int DEFAULT NULL,
  `Precio_Unidad` decimal(15,2) DEFAULT NULL,
  PRIMARY KEY (`ID_detalle_pedido`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stg_ventas`
--

LOCK TABLES `stg_ventas` WRITE;
/*!40000 ALTER TABLE `stg_ventas` DISABLE KEYS */;
INSERT INTO `stg_ventas` VALUES (1,1,87,5,8,'2006-01-17',10,70.00),(2,1,151,5,8,'2006-01-17',40,4.00),(3,1,165,5,8,'2006-01-17',25,4.00),(4,1,265,5,8,'2006-01-17',15,19.00),(5,1,276,5,8,'2006-01-17',23,14.00),(6,2,57,5,8,'2007-10-23',3,29.00),(7,2,58,5,8,'2007-10-23',7,8.00),(8,2,164,5,8,'2007-10-23',50,4.00),(9,2,165,5,8,'2007-10-23',20,5.00),(10,2,183,5,8,'2007-10-23',12,6.00),(11,2,251,5,8,'2007-10-23',67,64.00),(12,2,271,5,8,'2007-10-23',5,462.00),(34,10,104,7,11,'2009-01-12',5,70.00),(35,10,114,7,11,'2009-01-12',30,75.00),(36,10,258,7,11,'2009-01-12',5,64.00),(39,12,13,7,11,'2009-01-09',290,1.00),(40,13,1,7,11,'2009-01-06',5,14.00),(41,13,2,7,11,'2009-01-06',12,14.00),(42,13,26,7,11,'2009-01-06',5,100.00),(43,14,17,7,11,'2009-01-08',8,11.00),(44,14,28,7,11,'2009-01-08',13,57.00),(45,15,106,9,11,'2009-01-05',4,13.00),(46,15,125,9,11,'2009-01-05',2,6.00),(47,15,180,9,11,'2009-01-05',6,10.00),(48,15,227,9,11,'2009-01-05',9,10.00),(59,19,4,9,11,'2009-01-11',9,12.00),(60,19,39,9,11,'2009-01-11',6,8.00),(61,19,96,9,11,'2009-01-11',1,32.00),(62,19,106,9,11,'2009-01-11',5,13.00),(63,19,232,9,11,'2009-01-11',20,4.00),(66,21,2,14,30,'2008-07-14',5,14.00),(67,21,33,14,30,'2008-07-14',22,4.00),(68,21,72,14,30,'2008-07-14',3,8.00),(74,24,3,3,22,'2009-02-07',3,15.00),(75,24,15,3,22,'2009-02-07',4,7.00),(76,24,39,3,22,'2009-02-07',2,7.00),(77,24,265,3,22,'2009-02-07',10,20.00),(78,25,98,3,22,'2009-02-10',15,69.00),(79,25,112,3,22,'2009-02-10',4,30.00),(80,25,117,3,22,'2009-02-10',10,30.00),(84,27,125,13,8,'2008-08-03',22,6.00),(85,27,126,13,8,'2008-08-03',22,6.00),(86,27,210,13,8,'2008-08-03',40,6.00),(90,29,104,4,22,'2007-01-07',4,70.00),(91,29,112,4,22,'2007-01-07',4,28.00),(92,29,117,4,22,'2007-01-07',20,31.00),(93,29,153,4,22,'2007-01-07',2,111.00),(94,29,184,4,22,'2007-01-07',10,9.00),(101,31,13,4,22,'2007-06-20',25,2.00),(102,31,19,4,22,'2007-06-20',1,20.00),(103,31,57,4,22,'2007-06-20',6,29.00),(109,33,32,14,30,'2008-10-15',423,2.00),(110,33,45,14,30,'2008-10-15',120,8.00),(111,33,238,14,30,'2008-10-15',212,10.00),(112,33,271,14,30,'2008-10-15',150,462.00),(117,35,2,19,12,'2009-03-05',12,14.00),(118,35,65,19,12,'2009-03-05',55,8.00),(119,35,189,19,12,'2009-03-05',3,10.00),(120,35,205,19,12,'2009-03-05',36,10.00),(121,35,249,19,12,'2009-03-05',72,10.00),(130,38,1,19,12,'2009-03-12',5,14.00),(131,38,2,19,12,'2009-03-12',2,14.00),(132,39,3,19,12,'2009-03-22',3,12.00),(133,39,4,19,12,'2009-03-22',6,12.00),(138,42,9,23,30,'2009-04-01',3,1.00),(139,42,10,23,30,'2009-04-01',1,1.00),(141,44,12,23,30,'2009-04-15',5,1.00),(142,45,13,26,9,'2008-03-17',6,1.00),(143,45,14,26,9,'2008-03-17',4,1.00),(144,46,15,26,9,'2008-07-12',4,7.00),(145,46,16,26,9,'2008-07-12',8,7.00),(148,48,19,26,9,'2008-10-01',1,18.00),(149,48,20,26,9,'2008-10-01',1,25.00),(150,48,258,26,9,'2008-10-01',50,64.00),(151,48,260,26,9,'2008-10-01',45,49.00),(152,48,261,26,9,'2008-10-01',50,19.00),(156,50,249,13,8,'2008-10-15',12,10.00),(157,50,250,13,8,'2008-10-15',15,38.00),(158,50,251,13,8,'2008-10-15',44,64.00),(173,55,139,3,22,'2009-01-24',9,7.00),(174,55,237,3,22,'2009-01-24',2,266.00),(175,55,251,3,22,'2009-01-24',6,64.00),(176,55,267,3,22,'2009-01-24',2,64.00),(177,55,271,3,22,'2009-01-24',1,462.00),(178,56,153,1,19,'2008-11-09',1,115.00),(179,56,154,1,19,'2008-11-09',10,18.00),(180,56,203,1,19,'2008-11-09',1,6.00),(181,56,220,1,19,'2008-11-09',3,10.00),(182,56,231,1,19,'2008-11-09',4,4.00),(183,56,274,1,19,'2008-11-09',3,10.00),(184,57,89,1,19,'2008-12-22',6,91.00),(185,57,103,1,19,'2008-12-22',3,49.00),(186,57,106,1,19,'2008-12-22',2,13.00),(187,57,117,1,19,'2008-12-22',6,9.00),(192,74,87,28,5,'2009-01-20',15,70.00),(193,74,251,28,5,'2009-01-20',34,64.00),(194,74,271,28,5,'2009-01-20',42,8.00),(195,75,10,28,5,'2009-01-24',60,1.00),(196,75,109,28,5,'2009-01-24',24,22.00),(197,75,181,28,5,'2009-01-24',46,10.00),(198,76,13,35,18,'2007-10-05',250,1.00),(199,76,100,35,18,'2007-10-05',40,22.00),(200,76,109,35,18,'2007-10-05',24,22.00),(201,76,117,35,18,'2007-10-05',35,9.00),(202,76,220,35,18,'2007-10-05',25,10.00),(205,78,72,27,30,'2009-03-18',25,8.00),(206,78,107,27,30,'2009-03-18',56,70.00),(207,78,181,27,30,'2009-03-18',42,10.00),(208,78,232,27,30,'2009-03-18',30,4.00),(209,79,264,27,30,'2009-04-19',50,6.00),(210,80,26,27,30,'2009-05-03',40,100.00),(211,80,53,27,30,'2009-05-03',47,9.00),(212,80,160,27,30,'2009-05-03',75,18.00),(214,82,251,35,18,'2008-01-04',34,64.00),(215,83,232,35,18,'2008-03-20',30,4.00),(216,89,25,16,5,'2008-12-28',3,32.00),(217,89,46,16,5,'2008-12-28',15,7.00),(218,89,60,16,5,'2008-12-28',12,8.00),(219,89,86,16,5,'2008-12-28',5,49.00),(220,89,109,16,5,'2008-12-28',4,22.00),(221,89,181,16,5,'2008-12-28',8,10.00),(225,91,17,30,30,'2009-03-02',52,11.00),(226,91,18,30,30,'2009-03-02',14,13.00),(227,91,19,30,30,'2009-03-02',35,18.00),(234,94,1,30,30,'2009-04-06',12,14.00),(235,94,26,30,30,'2009-04-06',33,100.00),(236,94,57,30,30,'2009-04-06',79,29.00),(237,95,16,16,5,'2009-04-09',9,7.00),(238,95,96,16,5,'2009-04-09',6,32.00),(239,95,104,16,5,'2009-04-09',5,70.00),(240,96,61,36,31,'2006-05-25',6,8.00),(241,96,79,36,31,'2006-05-25',16,7.00),(242,96,92,36,31,'2006-05-25',10,22.00),(243,96,113,36,31,'2006-05-25',4,70.00),(244,97,59,36,31,'2007-03-19',12,8.00),(245,97,73,36,31,'2007-03-19',14,9.00),(246,97,180,36,31,'2007-03-19',10,10.00),(247,98,50,36,31,'2008-03-05',14,8.00),(248,98,75,36,31,'2008-03-05',16,8.00),(249,98,80,36,31,'2008-03-05',8,32.00),(250,98,101,36,31,'2008-03-05',18,6.00),(251,98,107,36,31,'2008-03-05',6,70.00),(256,101,10,36,31,'2009-01-15',50,1.00),(257,101,13,36,31,'2009-01-15',159,1.00),(260,103,72,35,18,'2008-06-28',12,8.00),(261,103,232,35,18,'2008-06-28',52,4.00),(266,106,13,16,5,'2009-01-10',231,1.00),(267,106,160,16,5,'2009-01-10',47,18.00),(270,108,72,16,5,'2008-12-28',53,8.00),(271,108,232,16,5,'2008-12-28',59,4.00),(272,109,38,16,5,'2009-04-09',8,4.00),(273,109,53,16,5,'2009-04-09',12,9.00),(274,109,63,16,5,'2009-04-09',14,8.00),(275,109,128,16,5,'2009-04-09',20,10.00),(276,109,143,16,5,'2009-04-09',10,5.00),(277,109,149,16,5,'2009-04-09',3,5.00),(278,109,154,16,5,'2009-04-09',2,18.00),(287,114,99,30,30,'2009-04-06',2,15.00),(288,114,102,30,30,'2009-04-06',1,32.00),(289,114,170,30,30,'2009-04-06',17,4.00),(290,114,203,30,30,'2009-04-06',4,6.00),(293,52,87,14,30,'2008-12-10',10,70.00),(296,61,87,1,19,'2009-01-24',10,70.00),(299,64,87,3,22,'2009-02-07',10,70.00),(300,65,87,3,22,'2009-02-10',10,70.00),(302,67,87,15,5,'2009-01-11',10,70.00),(303,68,87,15,5,'2008-11-15',10,70.00),(304,111,87,30,30,'2009-03-02',10,70.00),(307,114,87,30,30,'2009-04-06',10,70.00),(309,108,87,16,5,'2008-12-28',10,70.00),(310,109,87,16,5,'2009-04-09',10,70.00),(312,101,87,36,31,'2009-01-15',10,70.00),(313,103,87,35,18,'2008-06-28',10,70.00),(317,101,87,36,31,'2009-01-15',10,70.00);
/*!40000 ALTER TABLE `stg_ventas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stg_ventas_crudo`
--

DROP TABLE IF EXISTS `stg_ventas_crudo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stg_ventas_crudo` (
  `ID_detalle_pedido` int NOT NULL,
  `ID_pedido` int DEFAULT NULL,
  `ID_producto` int DEFAULT NULL,
  `ID_cliente` int DEFAULT NULL,
  `ID_vendedor` int DEFAULT NULL,
  `Fecha_Pedido` date DEFAULT NULL,
  `Estado_Pedido` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Numero_Linea` smallint DEFAULT NULL,
  `Cantidad` int DEFAULT NULL,
  `Precio_Unidad` decimal(15,2) DEFAULT NULL,
  PRIMARY KEY (`ID_detalle_pedido`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stg_ventas_crudo`
--

LOCK TABLES `stg_ventas_crudo` WRITE;
/*!40000 ALTER TABLE `stg_ventas_crudo` DISABLE KEYS */;
INSERT INTO `stg_ventas_crudo` VALUES (1,1,87,5,8,'2006-01-17','Entregado',3,10,70.00),(2,1,151,5,8,'2006-01-17','Entregado',1,40,4.00),(3,1,165,5,8,'2006-01-17','Entregado',2,25,4.00),(4,1,265,5,8,'2006-01-17','Entregado',4,15,19.00),(5,1,276,5,8,'2006-01-17','Entregado',5,23,14.00),(6,2,57,5,8,'2007-10-23','Entregado',6,3,29.00),(7,2,58,5,8,'2007-10-23','Entregado',7,7,8.00),(8,2,164,5,8,'2007-10-23','Entregado',3,50,4.00),(9,2,165,5,8,'2007-10-23','Entregado',2,20,5.00),(10,2,183,5,8,'2007-10-23','Entregado',5,12,6.00),(11,2,251,5,8,'2007-10-23','Entregado',1,67,64.00),(12,2,271,5,8,'2007-10-23','Entregado',4,5,462.00),(13,3,66,5,8,'2008-06-20','Rechazado',6,120,9.00),(14,3,146,5,8,'2008-06-20','Rechazado',4,32,5.00),(15,3,147,5,8,'2008-06-20','Rechazado',5,11,5.00),(16,3,237,5,8,'2008-06-20','Rechazado',1,30,266.00),(17,3,241,5,8,'2008-06-20','Rechazado',2,15,65.00),(18,3,242,5,8,'2008-06-20','Rechazado',3,24,25.00),(19,4,48,5,8,'2009-01-20','Pendiente',7,12,8.00),(20,4,51,5,8,'2009-01-20','Pendiente',6,42,8.00),(21,4,58,5,8,'2009-01-20','Pendiente',8,42,9.00),(22,4,176,5,8,'2009-01-20','Pendiente',5,3,6.00),(23,4,179,5,8,'2009-01-20','Pendiente',3,4,6.00),(24,4,180,5,8,'2009-01-20','Pendiente',4,17,9.00),(25,4,181,5,8,'2009-01-20','Pendiente',2,38,10.00),(26,4,246,5,8,'2009-01-20','Pendiente',1,21,59.00),(27,8,23,1,19,'2009-01-20','Pendiente',1,3,11.00),(28,8,25,1,19,'2009-01-20','Pendiente',2,1,32.00),(29,8,26,1,19,'2009-01-20','Pendiente',3,10,100.00),(30,9,5,1,19,'2009-01-22','Pendiente',3,80,1.00),(31,9,12,1,19,'2009-01-22','Pendiente',2,450,1.00),(32,9,23,1,19,'2009-01-22','Pendiente',1,80,8.00),(33,9,89,1,19,'2009-01-22','Pendiente',2,15,91.00),(34,10,104,7,11,'2009-01-12','Entregado',2,5,70.00),(35,10,114,7,11,'2009-01-12','Entregado',1,30,75.00),(36,10,258,7,11,'2009-01-12','Entregado',3,5,64.00),(37,11,10,7,11,'2009-01-02','Rechazado',3,180,1.00),(38,11,271,7,11,'2009-01-02','Rechazado',1,80,8.00),(39,12,13,7,11,'2009-01-09','Entregado',1,290,1.00),(40,13,1,7,11,'2009-01-06','Entregado',1,5,14.00),(41,13,2,7,11,'2009-01-06','Entregado',2,12,14.00),(42,13,26,7,11,'2009-01-06','Entregado',3,5,100.00),(43,14,17,7,11,'2009-01-08','Entregado',2,8,11.00),(44,14,28,7,11,'2009-01-08','Entregado',1,13,57.00),(45,15,106,9,11,'2009-01-05','Entregado',3,4,13.00),(46,15,125,9,11,'2009-01-05','Entregado',2,2,6.00),(47,15,180,9,11,'2009-01-05','Entregado',1,6,10.00),(48,15,227,9,11,'2009-01-05','Entregado',4,9,10.00),(49,16,4,9,11,'2009-01-18','Pendiente',1,12,12.00),(50,16,53,9,11,'2009-01-18','Pendiente',2,10,9.00),(51,17,1,9,11,'2009-01-20','Pendiente',1,5,14.00),(52,17,3,9,11,'2009-01-20','Pendiente',3,5,12.00),(53,17,54,9,11,'2009-01-20','Pendiente',2,5,9.00),(54,17,84,9,11,'2009-01-20','Pendiente',4,5,22.00),(55,17,160,9,11,'2009-01-20','Pendiente',5,5,18.00),(56,18,3,9,11,'2009-01-09','Rechazado',2,4,12.00),(57,18,38,9,11,'2009-01-09','Rechazado',1,2,4.00),(58,18,183,9,11,'2009-01-09','Rechazado',3,10,6.00),(59,19,4,9,11,'2009-01-11','Entregado',5,9,12.00),(60,19,39,9,11,'2009-01-11','Entregado',4,6,8.00),(61,19,96,9,11,'2009-01-11','Entregado',2,1,32.00),(62,19,106,9,11,'2009-01-11','Entregado',1,5,13.00),(63,19,232,9,11,'2009-01-11','Entregado',3,20,4.00),(64,20,1,5,8,'2008-12-30','Rechazado',1,14,14.00),(65,20,4,5,8,'2008-12-30','Rechazado',2,8,12.00),(66,21,2,14,30,'2008-07-14','Entregado',3,5,14.00),(67,21,33,14,30,'2008-07-14','Entregado',1,22,4.00),(68,21,72,14,30,'2008-07-14','Entregado',2,3,8.00),(69,22,264,1,19,'2009-02-02','Rechazado',1,1,6.00),(70,23,6,3,22,'2009-02-06','Rechazado',4,110,1.00),(71,23,24,3,22,'2009-02-06','Rechazado',3,50,22.00),(72,23,107,3,22,'2009-02-06','Rechazado',2,4,70.00),(73,23,273,3,22,'2009-02-06','Rechazado',1,30,5.00),(74,24,3,3,22,'2009-02-07','Entregado',1,3,15.00),(75,24,15,3,22,'2009-02-07','Entregado',4,4,7.00),(76,24,39,3,22,'2009-02-07','Entregado',2,2,7.00),(77,24,265,3,22,'2009-02-07','Entregado',3,10,20.00),(78,25,98,3,22,'2009-02-10','Entregado',1,15,69.00),(79,25,112,3,22,'2009-02-10','Entregado',3,4,30.00),(80,25,117,3,22,'2009-02-10','Entregado',2,10,30.00),(81,26,30,14,30,'2008-08-01','Rechazado',3,9,25.00),(82,26,212,14,30,'2008-08-01','Rechazado',1,4,25.00),(83,26,242,14,30,'2008-08-01','Rechazado',2,14,25.00),(84,27,125,13,8,'2008-08-03','Entregado',2,22,6.00),(85,27,126,13,8,'2008-08-03','Entregado',3,22,6.00),(86,27,210,13,8,'2008-08-03','Entregado',1,40,6.00),(87,28,26,13,8,'2008-09-04','Rechazado',3,8,99.00),(88,28,237,13,8,'2008-09-04','Rechazado',2,3,266.00),(89,28,271,13,8,'2008-09-04','Rechazado',1,1,462.00),(90,29,104,4,22,'2007-01-07','Entregado',4,4,70.00),(91,29,112,4,22,'2007-01-07','Entregado',1,4,28.00),(92,29,117,4,22,'2007-01-07','Entregado',5,20,31.00),(93,29,153,4,22,'2007-01-07','Entregado',2,2,111.00),(94,29,184,4,22,'2007-01-07','Entregado',3,10,9.00),(95,30,8,4,22,'2007-05-20','Rechazado',6,10,1.00),(96,30,25,4,22,'2007-05-20','Rechazado',2,2,32.00),(97,30,27,4,22,'2007-05-20','Rechazado',3,2,19.00),(98,30,93,4,22,'2007-05-20','Rechazado',5,4,31.00),(99,30,111,4,22,'2007-05-20','Rechazado',1,10,45.00),(100,30,144,4,22,'2007-05-20','Rechazado',4,5,5.00),(101,31,13,4,22,'2007-06-20','Entregado',3,25,2.00),(102,31,19,4,22,'2007-06-20','Entregado',1,1,20.00),(103,31,57,4,22,'2007-06-20','Entregado',2,6,29.00),(104,32,1,4,22,'2008-03-10','Rechazado',4,1,14.00),(105,32,2,4,22,'2008-03-10','Rechazado',5,4,15.00),(106,32,3,4,22,'2008-03-10','Rechazado',3,1,15.00),(107,32,152,4,22,'2008-03-10','Rechazado',2,29,100.00),(108,32,217,4,22,'2008-03-10','Rechazado',1,5,20.00),(109,33,32,14,30,'2008-10-15','Entregado',4,423,2.00),(110,33,45,14,30,'2008-10-15','Entregado',3,120,8.00),(111,33,238,14,30,'2008-10-15','Entregado',2,212,10.00),(112,33,271,14,30,'2008-10-15','Entregado',1,150,462.00),(113,34,46,4,22,'2008-11-03','Pendiente',4,56,7.00),(114,34,90,4,22,'2008-11-03','Pendiente',3,12,29.00),(115,34,196,4,22,'2008-11-03','Pendiente',1,20,18.00),(116,34,198,4,22,'2008-11-03','Pendiente',2,24,18.00),(117,35,2,19,12,'2009-03-05','Entregado',4,12,14.00),(118,35,65,19,12,'2009-03-05','Entregado',3,55,8.00),(119,35,189,19,12,'2009-03-05','Entregado',2,3,10.00),(120,35,205,19,12,'2009-03-05','Entregado',1,36,10.00),(121,35,249,19,12,'2009-03-05','Entregado',5,72,10.00),(122,36,4,19,12,'2009-03-06','Pendiente',2,4,12.00),(123,36,15,19,12,'2009-03-06','Pendiente',3,2,7.00),(124,36,171,19,12,'2009-03-06','Pendiente',4,6,7.00),(125,36,227,19,12,'2009-03-06','Pendiente',5,1,12.00),(126,36,276,19,12,'2009-03-06','Pendiente',1,15,13.00),(127,37,22,19,12,'2009-03-09','Rechazado',1,4,70.00),(128,37,76,19,12,'2009-03-09','Rechazado',2,203,8.00),(129,37,200,19,12,'2009-03-09','Rechazado',3,38,10.00),(130,38,1,19,12,'2009-03-12','Entregado',1,5,14.00),(131,38,2,19,12,'2009-03-12','Entregado',2,2,14.00),(132,39,3,19,12,'2009-03-22','Entregado',1,3,12.00),(133,39,4,19,12,'2009-03-22','Entregado',2,6,12.00),(134,40,5,23,30,'2009-03-25','Pendiente',1,4,1.00),(135,40,6,23,30,'2009-03-25','Pendiente',2,8,1.00),(136,41,7,23,30,'2009-03-26','Pendiente',1,5,1.00),(137,41,8,23,30,'2009-03-26','Pendiente',2,5,1.00),(138,42,9,23,30,'2009-04-01','Entregado',1,3,1.00),(139,42,10,23,30,'2009-04-01','Entregado',2,1,1.00),(140,43,11,23,30,'2009-04-03','Rechazado',1,9,1.00),(141,44,12,23,30,'2009-04-15','Entregado',1,5,1.00),(142,45,13,26,9,'2008-03-17','Entregado',1,6,1.00),(143,45,14,26,9,'2008-03-17','Entregado',2,4,1.00),(144,46,15,26,9,'2008-07-12','Entregado',1,4,7.00),(145,46,16,26,9,'2008-07-12','Entregado',2,8,7.00),(146,47,17,26,9,'2008-03-17','Pendiente',1,9,11.00),(147,47,18,26,9,'2008-03-17','Pendiente',2,5,13.00),(148,48,19,26,9,'2008-10-01','Entregado',1,1,18.00),(149,48,20,26,9,'2008-10-01','Entregado',2,1,25.00),(150,48,258,26,9,'2008-10-01','Entregado',1,50,64.00),(151,48,260,26,9,'2008-10-01','Entregado',2,45,49.00),(152,48,261,26,9,'2008-10-01','Entregado',3,50,19.00),(153,49,228,26,9,'2008-12-07','Pendiente',1,50,10.00),(154,49,229,26,9,'2008-12-07','Pendiente',2,10,10.00),(155,49,230,26,9,'2008-12-07','Pendiente',3,5,5.00),(156,50,249,13,8,'2008-10-15','Entregado',1,12,10.00),(157,50,250,13,8,'2008-10-15','Entregado',2,15,38.00),(158,50,251,13,8,'2008-10-15','Entregado',3,44,64.00),(159,51,233,14,30,'2009-01-11','Pendiente',1,50,10.00),(160,51,234,14,30,'2009-01-11','Pendiente',2,80,39.00),(161,51,235,14,30,'2009-01-11','Pendiente',3,70,59.00),(162,53,35,13,8,'2008-12-19','Rechazado',1,1,7.00),(163,53,107,13,8,'2008-12-19','Rechazado',3,1,70.00),(164,53,108,13,8,'2008-12-19','Rechazado',2,2,11.00),(165,53,140,13,8,'2008-12-19','Rechazado',4,6,7.00),(166,54,1,13,8,'2009-01-05','Pendiente',3,3,14.00),(167,54,17,13,8,'2009-01-05','Pendiente',2,45,10.00),(168,54,33,13,8,'2009-01-05','Pendiente',1,5,4.00),(169,54,100,13,8,'2009-01-05','Pendiente',4,3,22.00),(170,54,140,13,8,'2009-01-05','Pendiente',6,8,7.00),(171,54,147,13,8,'2009-01-05','Pendiente',5,3,5.00),(172,54,192,13,8,'2009-01-05','Pendiente',7,2,10.00),(173,55,139,3,22,'2009-01-24','Entregado',1,9,7.00),(174,55,237,3,22,'2009-01-24','Entregado',2,2,266.00),(175,55,251,3,22,'2009-01-24','Entregado',5,6,64.00),(176,55,267,3,22,'2009-01-24','Entregado',4,2,64.00),(177,55,271,3,22,'2009-01-24','Entregado',3,1,462.00),(178,56,153,1,19,'2008-11-09','Entregado',5,1,115.00),(179,56,154,1,19,'2008-11-09','Entregado',6,10,18.00),(180,56,203,1,19,'2008-11-09','Entregado',3,1,6.00),(181,56,220,1,19,'2008-11-09','Entregado',4,3,10.00),(182,56,231,1,19,'2008-11-09','Entregado',2,4,4.00),(183,56,274,1,19,'2008-11-09','Entregado',1,3,10.00),(184,57,89,1,19,'2008-12-22','Entregado',4,6,91.00),(185,57,103,1,19,'2008-12-22','Entregado',3,3,49.00),(186,57,106,1,19,'2008-12-22','Entregado',1,2,13.00),(187,57,117,1,19,'2008-12-22','Entregado',2,6,9.00),(188,58,126,3,22,'2009-01-15','Pendiente',3,65,18.00),(189,58,163,3,22,'2009-01-15','Pendiente',1,80,4.00),(190,58,196,3,22,'2009-01-15','Pendiente',2,69,15.00),(191,58,201,3,22,'2009-01-15','Pendiente',4,150,15.00),(192,74,87,28,5,'2009-01-20','Entregado',1,15,70.00),(193,74,251,28,5,'2009-01-20','Entregado',2,34,64.00),(194,74,271,28,5,'2009-01-20','Entregado',3,42,8.00),(195,75,10,28,5,'2009-01-24','Entregado',2,60,1.00),(196,75,109,28,5,'2009-01-24','Entregado',3,24,22.00),(197,75,181,28,5,'2009-01-24','Entregado',1,46,10.00),(198,76,13,35,18,'2007-10-05','Entregado',5,250,1.00),(199,76,100,35,18,'2007-10-05','Entregado',3,40,22.00),(200,76,109,35,18,'2007-10-05','Entregado',4,24,22.00),(201,76,117,35,18,'2007-10-05','Entregado',1,35,9.00),(202,76,220,35,18,'2007-10-05','Entregado',2,25,10.00),(203,77,3,27,30,'2009-02-07','Pendiente',2,34,12.00),(204,77,4,27,30,'2009-02-07','Pendiente',1,15,12.00),(205,78,72,27,30,'2009-03-18','Entregado',2,25,8.00),(206,78,107,27,30,'2009-03-18','Entregado',3,56,70.00),(207,78,181,27,30,'2009-03-18','Entregado',4,42,10.00),(208,78,232,27,30,'2009-03-18','Entregado',1,30,4.00),(209,79,264,27,30,'2009-04-19','Entregado',1,50,6.00),(210,80,26,27,30,'2009-05-03','Entregado',3,40,100.00),(211,80,53,27,30,'2009-05-03','Entregado',2,47,9.00),(212,80,160,27,30,'2009-05-03','Entregado',1,75,18.00),(213,81,232,27,30,'2009-10-18','Pendiente',1,30,4.00),(214,82,251,35,18,'2008-01-04','Entregado',1,34,64.00),(215,83,232,35,18,'2008-03-20','Entregado',1,30,4.00),(216,89,25,16,5,'2008-12-28','Entregado',2,3,32.00),(217,89,46,16,5,'2008-12-28','Entregado',6,15,7.00),(218,89,60,16,5,'2008-12-28','Entregado',4,12,8.00),(219,89,86,16,5,'2008-12-28','Entregado',1,5,49.00),(220,89,109,16,5,'2008-12-28','Entregado',3,4,22.00),(221,89,181,16,5,'2008-12-28','Entregado',5,8,10.00),(222,90,5,30,30,'2009-01-15','Pendiente',1,19,1.00),(223,90,6,30,30,'2009-01-15','Pendiente',2,10,1.00),(224,90,7,30,30,'2009-01-15','Pendiente',3,12,1.00),(225,91,17,30,30,'2009-03-02','Entregado',1,52,11.00),(226,91,18,30,30,'2009-03-02','Entregado',2,14,13.00),(227,91,19,30,30,'2009-03-02','Entregado',3,35,18.00),(228,92,25,30,30,'2009-02-14','Rechazado',1,12,23.00),(229,92,26,30,30,'2009-02-14','Rechazado',2,20,100.00),(230,92,27,30,30,'2009-02-14','Rechazado',3,30,21.00),(231,93,73,30,30,'2009-05-13','Pendiente',1,25,9.00),(232,93,77,30,30,'2009-05-13','Pendiente',2,51,11.00),(233,93,80,30,30,'2009-05-13','Pendiente',3,3,32.00),(234,94,1,30,30,'2009-04-06','Entregado',1,12,14.00),(235,94,26,30,30,'2009-04-06','Entregado',3,33,100.00),(236,94,57,30,30,'2009-04-06','Entregado',2,79,29.00),(237,95,16,16,5,'2009-04-09','Entregado',2,9,7.00),(238,95,96,16,5,'2009-04-09','Entregado',1,6,32.00),(239,95,104,16,5,'2009-04-09','Entregado',3,5,70.00),(240,96,61,36,31,'2006-05-25','Entregado',1,6,8.00),(241,96,79,36,31,'2006-05-25','Entregado',4,16,7.00),(242,96,92,36,31,'2006-05-25','Entregado',3,10,22.00),(243,96,113,36,31,'2006-05-25','Entregado',2,4,70.00),(244,97,59,36,31,'2007-03-19','Entregado',1,12,8.00),(245,97,73,36,31,'2007-03-19','Entregado',2,14,9.00),(246,97,180,36,31,'2007-03-19','Entregado',3,10,10.00),(247,98,50,36,31,'2008-03-05','Entregado',4,14,8.00),(248,98,75,36,31,'2008-03-05','Entregado',3,16,8.00),(249,98,80,36,31,'2008-03-05','Entregado',1,8,32.00),(250,98,101,36,31,'2008-03-05','Entregado',5,18,6.00),(251,98,107,36,31,'2008-03-05','Entregado',2,6,70.00),(252,99,181,36,31,'2009-03-05','Pendiente',2,15,10.00),(253,99,251,36,31,'2009-03-05','Pendiente',1,30,64.00),(254,100,109,36,31,'2008-10-28','Rechazado',1,20,22.00),(255,100,117,36,31,'2008-10-28','Rechazado',2,40,9.00),(256,101,10,36,31,'2009-01-15','Entregado',1,50,1.00),(257,101,13,36,31,'2009-01-15','Entregado',2,159,1.00),(258,102,3,36,31,'2008-11-29','Pendiente',2,32,12.00),(259,102,4,36,31,'2008-11-29','Pendiente',1,23,12.00),(260,103,72,35,18,'2008-06-28','Entregado',2,12,8.00),(261,103,232,35,18,'2008-06-28','Entregado',1,52,4.00),(262,104,107,32,16,'2008-08-25','Rechazado',1,9,70.00),(263,104,181,32,16,'2008-08-25','Rechazado',2,113,10.00),(264,105,251,16,5,'2009-02-15','Pendiente',2,21,64.00),(265,105,264,16,5,'2009-02-15','Pendiente',1,27,6.00),(266,106,13,16,5,'2009-01-10','Entregado',1,231,1.00),(267,106,160,16,5,'2009-01-10','Entregado',2,47,18.00),(268,107,4,16,5,'2009-03-07','Rechazado',2,143,12.00),(269,107,26,16,5,'2009-03-07','Rechazado',1,15,100.00),(270,108,72,16,5,'2008-12-28','Entregado',1,53,8.00),(271,108,232,16,5,'2008-12-28','Entregado',2,59,4.00),(272,109,38,16,5,'2009-04-09','Entregado',5,8,4.00),(273,109,53,16,5,'2009-04-09','Entregado',3,12,9.00),(274,109,63,16,5,'2009-04-09','Entregado',4,14,8.00),(275,109,128,16,5,'2009-04-09','Entregado',1,20,10.00),(276,109,143,16,5,'2009-04-09','Entregado',2,10,5.00),(277,109,149,16,5,'2009-04-09','Entregado',6,3,5.00),(278,109,154,16,5,'2009-04-09','Entregado',7,2,18.00),(279,110,14,30,30,'2009-01-15','Pendiente',3,6,1.00),(280,110,15,30,30,'2009-01-15','Pendiente',1,14,7.00),(281,110,31,30,30,'2009-01-15','Pendiente',2,1,45.00),(282,115,2,36,31,'2008-11-10','Rechazado',1,5,14.00),(283,115,5,36,31,'2008-11-10','Rechazado',2,32,1.00),(284,115,9,36,31,'2008-11-10','Rechazado',5,18,1.00),(285,115,50,36,31,'2008-11-10','Rechazado',3,13,8.00),(286,115,224,36,31,'2008-11-10','Rechazado',4,10,4.00),(287,114,99,30,30,'2009-04-06','Entregado',1,2,15.00),(288,114,102,30,30,'2009-04-06','Entregado',3,1,32.00),(289,114,170,30,30,'2009-04-06','Entregado',2,17,4.00),(290,114,203,30,30,'2009-04-06','Entregado',4,4,6.00),(291,110,8,30,30,'2009-01-15','Pendiente',1,15,1.00),(292,110,174,30,30,'2009-01-15','Pendiente',2,18,2.00),(293,52,87,14,30,'2008-12-10','Entregado',1,10,70.00),(294,59,87,1,19,'2009-01-20','Pendiente',1,10,70.00),(295,60,87,1,19,'2009-01-22','Pendiente',1,10,70.00),(296,61,87,1,19,'2009-01-24','Entregado',1,10,70.00),(297,62,87,1,19,'2009-02-02','Rechazado',1,10,70.00),(298,63,87,3,22,'2009-02-06','Rechazado',1,10,70.00),(299,64,87,3,22,'2009-02-07','Entregado',1,10,70.00),(300,65,87,3,22,'2009-02-10','Entregado',1,10,70.00),(301,66,87,15,5,'2009-01-14','Rechazado',1,10,70.00),(302,67,87,15,5,'2009-01-11','Entregado',1,10,70.00),(303,68,87,15,5,'2008-11-15','Entregado',1,10,70.00),(304,111,87,30,30,'2009-03-02','Entregado',1,10,70.00),(305,112,87,30,30,'2009-02-14','Rechazado',1,10,70.00),(306,113,87,30,30,'2009-05-13','Pendiente',1,10,70.00),(307,114,87,30,30,'2009-04-06','Entregado',1,10,70.00),(308,115,87,36,31,'2008-11-10','Rechazado',1,10,70.00),(309,108,87,16,5,'2008-12-28','Entregado',1,10,70.00),(310,109,87,16,5,'2009-04-09','Entregado',1,10,70.00),(311,110,87,30,30,'2009-01-15','Pendiente',1,10,70.00),(312,101,87,36,31,'2009-01-15','Entregado',1,10,70.00),(313,103,87,35,18,'2008-06-28','Entregado',1,10,70.00),(314,104,87,32,16,'2008-08-25','Rechazado',1,10,70.00),(315,105,87,16,5,'2009-02-15','Pendiente',1,10,70.00),(316,102,87,36,31,'2008-11-29','Pendiente',1,10,70.00),(317,101,87,36,31,'2009-01-15','Entregado',1,10,70.00),(318,100,87,36,31,'2008-10-28','Rechazado',1,10,70.00);
/*!40000 ALTER TABLE `stg_ventas_crudo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `vw_ventas_clasificadas`
--

DROP TABLE IF EXISTS `vw_ventas_clasificadas`;
/*!50001 DROP VIEW IF EXISTS `vw_ventas_clasificadas`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_ventas_clasificadas` AS SELECT 
 1 AS `ID_detalle_pedido`,
 1 AS `ID_pedido`,
 1 AS `ID_producto`,
 1 AS `ID_cliente`,
 1 AS `ID_vendedor`,
 1 AS `Fecha_Pedido`,
 1 AS `Estado_Pedido`,
 1 AS `Numero_Linea`,
 1 AS `Cantidad`,
 1 AS `Precio_Unidad`,
 1 AS `Posicion`,
 1 AS `Motivo_Rechazo`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_ventas_limpias`
--

DROP TABLE IF EXISTS `vw_ventas_limpias`;
/*!50001 DROP VIEW IF EXISTS `vw_ventas_limpias`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_ventas_limpias` AS SELECT 
 1 AS `ID_Detalle_NK`,
 1 AS `ID_Pedido_NK`,
 1 AS `ID_Producto_NK`,
 1 AS `ID_Cliente_NK`,
 1 AS `ID_Vendedor_NK`,
 1 AS `ID_Tiempo_SKey`,
 1 AS `Fecha_Pedido`,
 1 AS `Cantidad_Vendida`,
 1 AS `Precio_Unidad`,
 1 AS `Monto_Total`*/;
SET character_set_client = @saved_cs_client;

--
-- Dumping events for database 'jardineria_staging'
--

--
-- Dumping routines for database 'jardineria_staging'
--
/*!50003 DROP PROCEDURE IF EXISTS `sp_extraer_bronce` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_extraer_bronce`(IN p_independiente BOOLEAN)
BEGIN
    DECLARE v_safe INT DEFAULT 0;
    DECLARE v_lock INT DEFAULT 0;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        IF p_independiente THEN
            ROLLBACK;
            SET SESSION SQL_SAFE_UPDATES = v_safe;
            IF v_lock = 1 THEN DO RELEASE_LOCK('jardineria_etl_v3'); END IF;
        END IF;
        RESIGNAL;
    END;
    IF p_independiente THEN
        SET v_safe = @@SESSION.SQL_SAFE_UPDATES;
        SELECT GET_LOCK('jardineria_etl_v3', 10) INTO v_lock;
        IF COALESCE(v_lock,0) <> 1 THEN
            SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Otra carga ETL está en ejecución';
        END IF;
        SET SESSION SQL_SAFE_UPDATES = 0;
        SET TRANSACTION ISOLATION LEVEL REPEATABLE READ;
        START TRANSACTION WITH CONSISTENT SNAPSHOT;
    END IF;
    -- Protección para este conjunto histórico: las ocho tablas deben estar
    -- cargadas y pertenecer a una misma extracción. Ejecutar antes el script 04.
    IF EXISTS (
        SELECT MIN(n) FROM (
            SELECT COUNT(*) AS n, COUNT(fecha_carga) AS nf, MIN(fecha_carga) AS fmin, MAX(fecha_carga) AS fmax FROM jardineria_staging_raw.stg_categoria_producto
            UNION ALL
            SELECT COUNT(*) AS n, COUNT(fecha_carga) AS nf, MIN(fecha_carga) AS fmin, MAX(fecha_carga) AS fmax FROM jardineria_staging_raw.stg_cliente
            UNION ALL
            SELECT COUNT(*) AS n, COUNT(fecha_carga) AS nf, MIN(fecha_carga) AS fmin, MAX(fecha_carga) AS fmax FROM jardineria_staging_raw.stg_detalle_pedido
            UNION ALL
            SELECT COUNT(*) AS n, COUNT(fecha_carga) AS nf, MIN(fecha_carga) AS fmin, MAX(fecha_carga) AS fmax FROM jardineria_staging_raw.stg_empleado
            UNION ALL
            SELECT COUNT(*) AS n, COUNT(fecha_carga) AS nf, MIN(fecha_carga) AS fmin, MAX(fecha_carga) AS fmax FROM jardineria_staging_raw.stg_oficina
            UNION ALL
            SELECT COUNT(*) AS n, COUNT(fecha_carga) AS nf, MIN(fecha_carga) AS fmin, MAX(fecha_carga) AS fmax FROM jardineria_staging_raw.stg_pago
            UNION ALL
            SELECT COUNT(*) AS n, COUNT(fecha_carga) AS nf, MIN(fecha_carga) AS fmin, MAX(fecha_carga) AS fmax FROM jardineria_staging_raw.stg_pedido
            UNION ALL
            SELECT COUNT(*) AS n, COUNT(fecha_carga) AS nf, MIN(fecha_carga) AS fmin, MAX(fecha_carga) AS fmax FROM jardineria_staging_raw.stg_producto
        ) lote
        HAVING MIN(n) = 0 OR SUM(n) <> SUM(nf)
            OR NOT (MIN(fmin) <=> MAX(fmax))
    ) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Staging crudo incompleto o con fechas de carga distintas';
    END IF;
    -- Preparación EA3: integrar las tablas crudas (uniones y filtro de negocio).
    -- No se transforma ni se modifica el Staging crudo.
    DELETE FROM jardineria_staging.stg_producto;
    DELETE FROM jardineria_staging.stg_cliente;
    DELETE FROM jardineria_staging.stg_vendedor;
    DELETE FROM jardineria_staging.stg_ventas_crudo;
    DELETE FROM jardineria_staging.stg_ventas;
    INSERT INTO jardineria_staging.stg_producto (ID_producto, CodigoProducto, Nombre_Producto, Id_Categoria, Nombre_Categoria, Proveedor, Precio_Venta)
    SELECT p.ID_producto, p.CodigoProducto, p.nombre, c.Id_Categoria, c.Desc_Categoria, p.proveedor, p.precio_venta
    FROM jardineria_staging_raw.stg_producto p
    JOIN jardineria_staging_raw.stg_categoria_producto c ON p.Categoria = c.Id_Categoria;

    INSERT INTO jardineria_staging.stg_cliente (ID_cliente, Nombre_Cliente, Ciudad, Pais, ID_empleado_rep_ventas)
    SELECT ID_cliente, nombre_cliente, ciudad, pais, ID_empleado_rep_ventas
    FROM jardineria_staging_raw.stg_cliente;

    INSERT INTO jardineria_staging.stg_vendedor (ID_empleado, Nombre_Vendedor, Puesto, Ciudad_Oficina, Pais_Oficina)
    SELECT e.ID_empleado,
           CONCAT(e.nombre, ' ', e.apellido1, IFNULL(CONCAT(' ', e.apellido2), '')),
           e.puesto, o.ciudad, o.pais
    FROM jardineria_staging_raw.stg_empleado e
    JOIN jardineria_staging_raw.stg_oficina o ON e.ID_oficina = o.ID_oficina;

    INSERT INTO jardineria_staging.stg_ventas_crudo (
        ID_detalle_pedido, ID_pedido, ID_producto, ID_cliente, ID_vendedor,
        Fecha_Pedido, Estado_Pedido, Numero_Linea, Cantidad, Precio_Unidad
    )
    SELECT dp.ID_detalle_pedido, p.ID_pedido, dp.ID_producto, p.ID_cliente, c.ID_empleado_rep_ventas,
           p.fecha_pedido, p.estado, dp.numero_linea, dp.cantidad, dp.precio_unidad
    FROM jardineria_staging_raw.stg_detalle_pedido dp
    LEFT JOIN jardineria_staging_raw.stg_pedido p ON dp.ID_pedido = p.ID_pedido
    LEFT JOIN jardineria_staging_raw.stg_cliente c ON p.ID_cliente = c.ID_cliente;

    INSERT INTO jardineria_staging.stg_ventas (
        ID_detalle_pedido, ID_pedido, ID_producto, ID_cliente, ID_vendedor,
        Fecha_Pedido, Cantidad, Precio_Unidad
    )
    SELECT ID_detalle_pedido, ID_pedido, ID_producto, ID_cliente, ID_vendedor,
           Fecha_Pedido, Cantidad, Precio_Unidad
    FROM jardineria_staging.stg_ventas_crudo
    WHERE Estado_Pedido = 'Entregado';


    -- Validar que la preparación conserve los registros del Staging crudo.
    IF (SELECT COUNT(*) FROM jardineria_staging.stg_producto) <> (SELECT COUNT(*) FROM jardineria_staging_raw.stg_producto)
     OR (SELECT COUNT(*) FROM jardineria_staging.stg_cliente) <> (SELECT COUNT(*) FROM jardineria_staging_raw.stg_cliente)
     OR (SELECT COUNT(*) FROM jardineria_staging.stg_vendedor) <> (SELECT COUNT(*) FROM jardineria_staging_raw.stg_empleado)
     OR (SELECT COUNT(*) FROM jardineria_staging.stg_ventas_crudo) <> (SELECT COUNT(*) FROM jardineria_staging_raw.stg_detalle_pedido)
     OR (SELECT COUNT(*) FROM jardineria_staging.stg_ventas) <>
        (SELECT COUNT(*) FROM jardineria_staging.stg_ventas_crudo WHERE Estado_Pedido = 'Entregado')
     OR COALESCE((SELECT SUM(Cantidad * Precio_Unidad) FROM jardineria_staging.stg_ventas_crudo),0) <>
        COALESCE((SELECT SUM(cantidad * precio_unidad) FROM jardineria_staging_raw.stg_detalle_pedido),0)
    THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Preparación incompleta desde Staging crudo'; END IF;

    IF p_independiente THEN
        COMMIT;
        SET SESSION SQL_SAFE_UPDATES = v_safe;
        DO RELEASE_LOCK('jardineria_etl_v3');
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_transformar_plata` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_transformar_plata`(IN p_independiente BOOLEAN)
BEGIN
    DECLARE v_safe INT DEFAULT 0;
    DECLARE v_lock INT DEFAULT 0;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        IF p_independiente THEN
            ROLLBACK;
            SET SESSION SQL_SAFE_UPDATES = v_safe;
            IF v_lock = 1 THEN DO RELEASE_LOCK('jardineria_etl_v3'); END IF;
        END IF;
        RESIGNAL;
    END;
    IF p_independiente THEN
        SET v_safe = @@SESSION.SQL_SAFE_UPDATES;
        SELECT GET_LOCK('jardineria_etl_v3', 10) INTO v_lock;
        IF COALESCE(v_lock,0) <> 1 THEN
            SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Otra carga ETL está en ejecución';
        END IF;
        SET SESSION SQL_SAFE_UPDATES = 0;
        SET TRANSACTION ISOLATION LEVEL REPEATABLE READ;
        START TRANSACTION WITH CONSISTENT SNAPSHOT;
    END IF;
    -- 3.2 Refrescar Plata y auditoría de la carga actual
    DELETE FROM jardineria_staging.etl_rechazos;
    DELETE FROM jardineria_staging.lim_ventas;
    DELETE FROM jardineria_staging.lim_producto;
    DELETE FROM jardineria_staging.lim_cliente;
    DELETE FROM jardineria_staging.lim_vendedor;
    INSERT INTO jardineria_staging.lim_producto (ID_producto, CodigoProducto, Nombre_Producto, Nombre_Categoria, Proveedor, Precio_Venta)
    SELECT 
        ID_producto,
        TRIM(CodigoProducto),
        REPLACE(TRIM(Nombre_Producto), 'Âª', 'ª'),
        CASE TRIM(Nombre_Categoria)
            WHEN 'Herbaceas' THEN 'Herbáceas'
            WHEN 'Aromaticas' THEN 'Aromáticas'
            ELSE TRIM(Nombre_Categoria)
        END,
        TRIM(Proveedor),
        CAST(Precio_Venta AS DECIMAL(15,2))
    FROM jardineria_staging.stg_producto;

    INSERT INTO jardineria_staging.lim_cliente (ID_cliente, Nombre_Cliente, Ciudad, Pais)
    SELECT 
        sc.ID_cliente,
        TRIM(sc.Nombre_Cliente),
        TRIM(sc.Ciudad),
        COALESCE(cp.pais_estandar, NULLIF(TRIM(sc.Pais), ''), 'Sin dato')
    FROM jardineria_staging.stg_cliente sc
    LEFT JOIN jardineria_staging.cat_paises cp ON TRIM(sc.Pais) = cp.pais_origen;

    INSERT INTO jardineria_staging.lim_vendedor (ID_empleado, Nombre_Vendedor, Puesto, Ciudad_Oficina, Pais_Oficina)
    SELECT 
        sv.ID_empleado,
        TRIM(sv.Nombre_Vendedor),
        TRIM(sv.Puesto),
        TRIM(sv.Ciudad_Oficina),
        COALESCE(cp.pais_estandar, TRIM(sv.Pais_Oficina))
    FROM jardineria_staging.stg_vendedor sv
    LEFT JOIN jardineria_staging.cat_paises cp ON TRIM(sv.Pais_Oficina) = cp.pais_origen;

    INSERT INTO jardineria_staging.etl_rechazos (ID_detalle_pedido, ID_pedido, ID_producto,
                              Estado_Pedido, Monto_Afectado, Motivo_Rechazo)
    SELECT ID_detalle_pedido, ID_pedido, ID_producto, Estado_Pedido,
           COALESCE(Cantidad * Precio_Unidad, 0), Motivo_Rechazo
    FROM jardineria_staging.vw_ventas_clasificadas WHERE Motivo_Rechazo IS NOT NULL;

    INSERT INTO jardineria_staging.lim_ventas SELECT * FROM jardineria_staging.vw_ventas_limpias;

    -- Verificar que cada detalle esté en Plata o en rechazos, pero no en ambos.
    IF (SELECT COUNT(*) FROM jardineria_staging.stg_ventas_crudo) <>
       ((SELECT COUNT(*) FROM jardineria_staging.lim_ventas) + (SELECT COUNT(*) FROM jardineria_staging.etl_rechazos))
     OR COALESCE((SELECT SUM(Cantidad * Precio_Unidad) FROM jardineria_staging.stg_ventas_crudo),0) <>
       (COALESCE((SELECT SUM(Monto_Total) FROM jardineria_staging.lim_ventas),0) +
        COALESCE((SELECT SUM(Monto_Afectado) FROM jardineria_staging.etl_rechazos),0))
     OR EXISTS (SELECT 1 FROM jardineria_staging.stg_ventas_crudo b
                LEFT JOIN jardineria_staging.lim_ventas l ON l.ID_Detalle_NK = b.ID_detalle_pedido
                LEFT JOIN jardineria_staging.etl_rechazos r ON r.ID_detalle_pedido = b.ID_detalle_pedido
                WHERE (l.ID_Detalle_NK IS NULL AND r.ID_detalle_pedido IS NULL)
                   OR (l.ID_Detalle_NK IS NOT NULL AND r.ID_detalle_pedido IS NOT NULL))
    THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Error de reconciliación Bronce-Plata'; END IF;
    IF p_independiente THEN
        COMMIT;
        SET SESSION SQL_SAFE_UPDATES = v_safe;
        DO RELEASE_LOCK('jardineria_etl_v3');
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Current Database: `jardineria_staging`
--

USE `jardineria_staging`;

--
-- Final view structure for view `vw_ventas_clasificadas`
--

/*!50001 DROP VIEW IF EXISTS `vw_ventas_clasificadas`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_ventas_clasificadas` AS select `x`.`ID_detalle_pedido` AS `ID_detalle_pedido`,`x`.`ID_pedido` AS `ID_pedido`,`x`.`ID_producto` AS `ID_producto`,`x`.`ID_cliente` AS `ID_cliente`,`x`.`ID_vendedor` AS `ID_vendedor`,`x`.`Fecha_Pedido` AS `Fecha_Pedido`,`x`.`Estado_Pedido` AS `Estado_Pedido`,`x`.`Numero_Linea` AS `Numero_Linea`,`x`.`Cantidad` AS `Cantidad`,`x`.`Precio_Unidad` AS `Precio_Unidad`,`x`.`Posicion` AS `Posicion`,(case when ((`x`.`Estado_Pedido` is null) or (`x`.`Estado_Pedido` <> 'Entregado')) then 'Pedido no entregado o sin estado' when ((`x`.`Cantidad` is null) or (`x`.`Cantidad` <= 0) or (`x`.`Precio_Unidad` is null) or (`x`.`Precio_Unidad` <= 0) or (`x`.`Fecha_Pedido` is null)) then 'Cantidad, precio o fecha inválidos' when ((`lp`.`ID_producto` is null) or (`lc`.`ID_cliente` is null) or (`le`.`ID_empleado` is null)) then 'Dimensión sin correspondencia' when (`x`.`Posicion` > 1) then 'Detalle duplicado exacto' else NULL end) AS `Motivo_Rechazo` from ((((select `sv`.`ID_detalle_pedido` AS `ID_detalle_pedido`,`sv`.`ID_pedido` AS `ID_pedido`,`sv`.`ID_producto` AS `ID_producto`,`sv`.`ID_cliente` AS `ID_cliente`,`sv`.`ID_vendedor` AS `ID_vendedor`,`sv`.`Fecha_Pedido` AS `Fecha_Pedido`,`sv`.`Estado_Pedido` AS `Estado_Pedido`,`sv`.`Numero_Linea` AS `Numero_Linea`,`sv`.`Cantidad` AS `Cantidad`,`sv`.`Precio_Unidad` AS `Precio_Unidad`,row_number() OVER (PARTITION BY `sv`.`ID_pedido`,`sv`.`ID_producto`,`sv`.`ID_cliente`,`sv`.`ID_vendedor`,`sv`.`Fecha_Pedido`,`sv`.`Estado_Pedido`,`sv`.`Numero_Linea`,`sv`.`Cantidad`,`sv`.`Precio_Unidad` ORDER BY `sv`.`ID_detalle_pedido` )  AS `Posicion` from `stg_ventas_crudo` `sv`) `x` left join `lim_producto` `lp` on((`lp`.`ID_producto` = `x`.`ID_producto`))) left join `lim_cliente` `lc` on((`lc`.`ID_cliente` = `x`.`ID_cliente`))) left join `lim_vendedor` `le` on((`le`.`ID_empleado` = `x`.`ID_vendedor`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_ventas_limpias`
--

/*!50001 DROP VIEW IF EXISTS `vw_ventas_limpias`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_ventas_limpias` AS select `vw_ventas_clasificadas`.`ID_detalle_pedido` AS `ID_Detalle_NK`,`vw_ventas_clasificadas`.`ID_pedido` AS `ID_Pedido_NK`,`vw_ventas_clasificadas`.`ID_producto` AS `ID_Producto_NK`,`vw_ventas_clasificadas`.`ID_cliente` AS `ID_Cliente_NK`,`vw_ventas_clasificadas`.`ID_vendedor` AS `ID_Vendedor_NK`,cast(date_format(`vw_ventas_clasificadas`.`Fecha_Pedido`,'%Y%m%d') as unsigned) AS `ID_Tiempo_SKey`,`vw_ventas_clasificadas`.`Fecha_Pedido` AS `Fecha_Pedido`,cast(`vw_ventas_clasificadas`.`Cantidad` as unsigned) AS `Cantidad_Vendida`,cast(`vw_ventas_clasificadas`.`Precio_Unidad` as decimal(15,2)) AS `Precio_Unidad`,cast((`vw_ventas_clasificadas`.`Cantidad` * `vw_ventas_clasificadas`.`Precio_Unidad`) as decimal(15,2)) AS `Monto_Total` from `vw_ventas_clasificadas` where (`vw_ventas_clasificadas`.`Motivo_Rechazo` is null) */;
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

-- Dump completed on 2026-11-29 23:00:59
