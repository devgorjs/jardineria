-- MySQL dump 10.13  Distrib 8.4.13, for Win64 (x86_64)
--
-- Host: localhost    Database: jardineria_datamart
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
-- Current Database: `jardineria_datamart`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `jardineria_datamart` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `jardineria_datamart`;

--
-- Table structure for table `dim_cliente`
--

DROP TABLE IF EXISTS `dim_cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dim_cliente` (
  `ID_Cliente_SKey` int NOT NULL AUTO_INCREMENT,
  `ID_Cliente_NK` int NOT NULL,
  `Nombre_Cliente` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Ciudad` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Pais` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`ID_Cliente_SKey`),
  UNIQUE KEY `ID_Cliente_NK` (`ID_Cliente_NK`)
) ENGINE=InnoDB AUTO_INCREMENT=65 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dim_cliente`
--

LOCK TABLES `dim_cliente` WRITE;
/*!40000 ALTER TABLE `dim_cliente` DISABLE KEYS */;
INSERT INTO `dim_cliente` VALUES (1,1,'GoldFish Garden','San Francisco','Estados Unidos'),(2,2,'Gardening Associates','Miami','Estados Unidos'),(3,3,'Gerudo Valley','New York','Estados Unidos'),(4,4,'Tendo Garden','Miami','Estados Unidos'),(5,5,'Lasas S.A.','Fuenlabrada','España'),(6,6,'Beragua','Madrid','España'),(7,7,'Club Golf Puerta del hierro','Madrid','España'),(8,8,'Naturagua','Madrid','España'),(9,9,'DaraDistribuciones','Madrid','España'),(10,10,'Madrileña de riegos','Madrid','España'),(11,11,'Lasas S.A.','Fuenlabrada','España'),(12,12,'Camunas Jardines S.L.','San Lorenzo del Escorial','España'),(13,13,'Dardena S.A.','Madrid','España'),(14,14,'Jardin de Flores','Madrid','España'),(15,15,'Flores Marivi','Fuenlabrada','España'),(16,16,'Flowers, S.A','Montornes del valles','España'),(17,17,'Naturajardin','Madrid','España'),(18,18,'Golf S.A.','Santa cruz de Tenerife','España'),(19,19,'Americh Golf Management SL','Barcelona','España'),(20,20,'Aloha','Canarias','España'),(21,21,'El Prat','Barcelona','España'),(22,22,'Sotogrande','Sotogrande','España'),(23,23,'Vivero Humanes','Humanes','España'),(24,24,'Fuenla City','Fuenlabrada','España'),(25,25,'Jardines y Mansiones Cactus SL','Madrid','España'),(26,26,'Jardinerías Matías SL','Madrid','España'),(27,27,'Agrojardin','Getafe','España'),(28,28,'Top Campo','Humanes','España'),(29,29,'Jardineria Sara','Fuenlabrada','España'),(30,30,'Campohermoso','Fuenlabrada','España'),(31,31,'france telecom','Paris','Francia'),(32,32,'Musée du Louvre','Paris','Francia'),(33,33,'Tutifruti S.A','Sydney','Australia'),(34,34,'Flores S.L.','Madrid','España'),(35,35,'The Magic Garden','London','Reino Unido'),(36,36,'El Jardin Viviente S.L','Sydney','Australia');
/*!40000 ALTER TABLE `dim_cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dim_producto`
--

DROP TABLE IF EXISTS `dim_producto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dim_producto` (
  `ID_Producto_SKey` int NOT NULL AUTO_INCREMENT,
  `ID_Producto_NK` int NOT NULL,
  `Codigo_Producto` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Nombre_Producto` varchar(70) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Nombre_Categoria` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Proveedor` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Precio_Venta` decimal(15,2) NOT NULL,
  PRIMARY KEY (`ID_Producto_SKey`),
  UNIQUE KEY `ID_Producto_NK` (`ID_Producto_NK`)
) ENGINE=InnoDB AUTO_INCREMENT=513 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dim_producto`
--

LOCK TABLES `dim_producto` WRITE;
/*!40000 ALTER TABLE `dim_producto` DISABLE KEYS */;
INSERT INTO `dim_producto` VALUES (1,1,'11679','Sierra de Poda 400MM','Herramientas','HiperGarden Tools',14.00),(2,2,'21636','Pala','Herramientas','HiperGarden Tools',14.00),(3,3,'22225','Rastrillo de Jardín','Herramientas','HiperGarden Tools',12.00),(4,4,'30310','Azadón','Herramientas','HiperGarden Tools',12.00),(5,5,'AR-001','Ajedrea','Aromáticas','Murcia Seasons',1.00),(6,6,'AR-002','Lavándula Dentata','Aromáticas','Murcia Seasons',1.00),(7,7,'AR-003','Mejorana','Aromáticas','Murcia Seasons',1.00),(8,8,'AR-004','Melissa','Aromáticas','Murcia Seasons',1.00),(9,9,'AR-005','Mentha Sativa','Aromáticas','Murcia Seasons',1.00),(10,10,'AR-006','Petrosilium Hortense (Peregil)','Aromáticas','Murcia Seasons',1.00),(11,11,'AR-007','Salvia Mix','Aromáticas','Murcia Seasons',1.00),(12,12,'AR-008','Thymus Citriodra (Tomillo limón)','Aromáticas','Murcia Seasons',1.00),(13,13,'AR-009','Thymus Vulgaris','Aromáticas','Murcia Seasons',1.00),(14,14,'AR-010','Santolina Chamaecyparys','Aromáticas','Murcia Seasons',1.00),(15,15,'FR-1','Expositor Cítricos Mix','Frutales','Frutales Talavera S.A',7.00),(16,16,'FR-10','Limonero 2 años injerto','Frutales','NaranjasValencianas.com',7.00),(17,17,'FR-100','Nectarina','Frutales','Frutales Talavera S.A',11.00),(18,18,'FR-101','Nogal','Frutales','Frutales Talavera S.A',13.00),(19,19,'FR-102','Olea-Olivos','Frutales','Frutales Talavera S.A',18.00),(20,20,'FR-103','Olea-Olivos','Frutales','Frutales Talavera S.A',25.00),(21,21,'FR-104','Olea-Olivos','Frutales','Frutales Talavera S.A',49.00),(22,22,'FR-105','Olea-Olivos','Frutales','Frutales Talavera S.A',70.00),(23,23,'FR-106','Peral','Frutales','Frutales Talavera S.A',11.00),(24,24,'FR-107','Peral','Frutales','Frutales Talavera S.A',22.00),(25,25,'FR-108','Peral','Frutales','Frutales Talavera S.A',32.00),(26,26,'FR-11','Limonero 30/40','Frutales','NaranjasValencianas.com',100.00),(27,27,'FR-12','Kunquat','Frutales','NaranjasValencianas.com',21.00),(28,28,'FR-13','Kunquat  EXTRA con FRUTA','Frutales','NaranjasValencianas.com',57.00),(29,29,'FR-14','Calamondin Mini','Frutales','Frutales Talavera S.A',10.00),(30,30,'FR-15','Calamondin Copa','Frutales','Frutales Talavera S.A',25.00),(31,31,'FR-16','Calamondin Copa EXTRA Con FRUTA','Frutales','Frutales Talavera S.A',45.00),(32,32,'FR-17','Rosal bajo 1ª -En maceta-inicio brotación','Frutales','Frutales Talavera S.A',2.00),(33,33,'FR-18','ROSAL TREPADOR','Frutales','Frutales Talavera S.A',4.00),(34,34,'FR-19','Camelia Blanco, Chrysler Rojo, Soraya Naranja,','Frutales','NaranjasValencianas.com',4.00),(35,35,'FR-2','Naranjo -Plantón joven 1 año injerto','Frutales','NaranjasValencianas.com',6.00),(36,36,'FR-20','Landora Amarillo, Rose Gaujard bicolor blanco-rojo','Frutales','Frutales Talavera S.A',4.00),(37,37,'FR-21','Kordes Perfect bicolor rojo-amarillo, Roundelay rojo fuerte','Frutales','Frutales Talavera S.A',4.00),(38,38,'FR-22','Pitimini rojo','Frutales','Frutales Talavera S.A',4.00),(39,39,'FR-23','Rosal copa','Frutales','Frutales Talavera S.A',8.00),(40,40,'FR-24','Albaricoquero Corbato','Frutales','Melocotones de Cieza S.A.',8.00),(41,41,'FR-25','Albaricoquero Moniqui','Frutales','Melocotones de Cieza S.A.',8.00),(42,42,'FR-26','Albaricoquero Kurrot','Frutales','Melocotones de Cieza S.A.',8.00),(43,43,'FR-27','Cerezo Burlat','Frutales','Jerte Distribuciones S.L.',8.00),(44,44,'FR-28','Cerezo Picota','Frutales','Jerte Distribuciones S.L.',8.00),(45,45,'FR-29','Cerezo Napoleón','Frutales','Jerte Distribuciones S.L.',8.00),(46,46,'FR-3','Naranjo 2 años injerto','Frutales','NaranjasValencianas.com',7.00),(47,47,'FR-30','Ciruelo R. Claudia Verde','Frutales','Frutales Talavera S.A',8.00),(48,48,'FR-31','Ciruelo Santa Rosa','Frutales','Frutales Talavera S.A',8.00),(49,49,'FR-32','Ciruelo Golden Japan','Frutales','Frutales Talavera S.A',8.00),(50,50,'FR-33','Ciruelo Friar','Frutales','Frutales Talavera S.A',8.00),(51,51,'FR-34','Ciruelo Reina C. De Ollins','Frutales','Frutales Talavera S.A',8.00),(52,52,'FR-35','Ciruelo Claudia Negra','Frutales','Frutales Talavera S.A',8.00),(53,53,'FR-36','Granado Mollar de Elche','Frutales','Frutales Talavera S.A',9.00),(54,54,'FR-37','Higuera Napolitana','Frutales','Frutales Talavera S.A',9.00),(55,55,'FR-38','Higuera Verdal','Frutales','Frutales Talavera S.A',9.00),(56,56,'FR-39','Higuera Breva','Frutales','Frutales Talavera S.A',9.00),(57,57,'FR-4','Naranjo calibre 8/10','Frutales','NaranjasValencianas.com',29.00),(58,58,'FR-40','Manzano Starking Delicious','Frutales','Frutales Talavera S.A',8.00),(59,59,'FR-41','Manzano Reineta','Frutales','Frutales Talavera S.A',8.00),(60,60,'FR-42','Manzano Golden Delicious','Frutales','Frutales Talavera S.A',8.00),(61,61,'FR-43','Membrillero Gigante de Wranja','Frutales','Frutales Talavera S.A',8.00),(62,62,'FR-44','Melocotonero Spring Crest','Frutales','Melocotones de Cieza S.A.',8.00),(63,63,'FR-45','Melocotonero Amarillo de Agosto','Frutales','Melocotones de Cieza S.A.',8.00),(64,64,'FR-46','Melocotonero Federica','Frutales','Melocotones de Cieza S.A.',8.00),(65,65,'FR-47','Melocotonero Paraguayo','Frutales','Melocotones de Cieza S.A.',8.00),(66,66,'FR-48','Nogal Común','Frutales','Frutales Talavera S.A',9.00),(67,67,'FR-49','Parra Uva de Mesa','Frutales','Frutales Talavera S.A',8.00),(68,68,'FR-5','Mandarino -Plantón joven','Frutales','Frutales Talavera S.A',6.00),(69,69,'FR-50','Peral Castell','Frutales','Frutales Talavera S.A',8.00),(70,70,'FR-51','Peral Williams','Frutales','Frutales Talavera S.A',8.00),(71,71,'FR-52','Peral Conference','Frutales','Frutales Talavera S.A',8.00),(72,72,'FR-53','Peral Blanq. de Aranjuez','Frutales','Frutales Talavera S.A',8.00),(73,73,'FR-54','Níspero Tanaca','Frutales','Frutales Talavera S.A',9.00),(74,74,'FR-55','Olivo Cipresino','Frutales','Frutales Talavera S.A',8.00),(75,75,'FR-56','Nectarina','Frutales','Frutales Talavera S.A',8.00),(76,76,'FR-57','Kaki Rojo Brillante','Frutales','NaranjasValencianas.com',9.00),(77,77,'FR-58','Albaricoquero','Frutales','Melocotones de Cieza S.A.',11.00),(78,78,'FR-59','Albaricoquero','Frutales','Melocotones de Cieza S.A.',22.00),(79,79,'FR-6','Mandarino 2 años injerto','Frutales','Frutales Talavera S.A',7.00),(80,80,'FR-60','Albaricoquero','Frutales','Melocotones de Cieza S.A.',32.00),(81,81,'FR-61','Albaricoquero','Frutales','Melocotones de Cieza S.A.',49.00),(82,82,'FR-62','Albaricoquero','Frutales','Melocotones de Cieza S.A.',70.00),(83,83,'FR-63','Cerezo','Frutales','Jerte Distribuciones S.L.',11.00),(84,84,'FR-64','Cerezo','Frutales','Jerte Distribuciones S.L.',22.00),(85,85,'FR-65','Cerezo','Frutales','Jerte Distribuciones S.L.',32.00),(86,86,'FR-66','Cerezo','Frutales','Jerte Distribuciones S.L.',49.00),(87,87,'FR-67','Cerezo','Frutales','Jerte Distribuciones S.L.',70.00),(88,88,'FR-68','Cerezo','Frutales','Jerte Distribuciones S.L.',80.00),(89,89,'FR-69','Cerezo','Frutales','Jerte Distribuciones S.L.',91.00),(90,90,'FR-7','Mandarino calibre 8/10','Frutales','Frutales Talavera S.A',29.00),(91,91,'FR-70','Ciruelo','Frutales','Frutales Talavera S.A',11.00),(92,92,'FR-71','Ciruelo','Frutales','Frutales Talavera S.A',22.00),(93,93,'FR-72','Ciruelo','Frutales','Frutales Talavera S.A',32.00),(94,94,'FR-73','Granado','Frutales','Frutales Talavera S.A',13.00),(95,95,'FR-74','Granado','Frutales','Frutales Talavera S.A',22.00),(96,96,'FR-75','Granado','Frutales','Frutales Talavera S.A',32.00),(97,97,'FR-76','Granado','Frutales','Frutales Talavera S.A',49.00),(98,98,'FR-77','Granado','Frutales','Frutales Talavera S.A',70.00),(99,99,'FR-78','Higuera','Frutales','Frutales Talavera S.A',15.00),(100,100,'FR-79','Higuera','Frutales','Frutales Talavera S.A',22.00),(101,101,'FR-8','Limonero -Plantón joven','Frutales','NaranjasValencianas.com',6.00),(102,102,'FR-80','Higuera','Frutales','Frutales Talavera S.A',32.00),(103,103,'FR-81','Higuera','Frutales','Frutales Talavera S.A',49.00),(104,104,'FR-82','Higuera','Frutales','Frutales Talavera S.A',70.00),(105,105,'FR-83','Higuera','Frutales','Frutales Talavera S.A',80.00),(106,106,'FR-84','Kaki','Frutales','NaranjasValencianas.com',13.00),(107,107,'FR-85','Kaki','Frutales','NaranjasValencianas.com',70.00),(108,108,'FR-86','Manzano','Frutales','Frutales Talavera S.A',11.00),(109,109,'FR-87','Manzano','Frutales','Frutales Talavera S.A',22.00),(110,110,'FR-88','Manzano','Frutales','Frutales Talavera S.A',32.00),(111,111,'FR-89','Manzano','Frutales','Frutales Talavera S.A',49.00),(112,112,'FR-9','Limonero calibre 8/10','Frutales','NaranjasValencianas.com',29.00),(113,113,'FR-90','Níspero','Frutales','Frutales Talavera S.A',70.00),(114,114,'FR-91','Níspero','Frutales','Frutales Talavera S.A',80.00),(115,115,'FR-92','Melocotonero','Frutales','Melocotones de Cieza S.A.',11.00),(116,116,'FR-93','Melocotonero','Frutales','Melocotones de Cieza S.A.',22.00),(117,117,'FR-94','Melocotonero','Frutales','Melocotones de Cieza S.A.',32.00),(118,118,'FR-95','Melocotonero','Frutales','Melocotones de Cieza S.A.',49.00),(119,119,'FR-96','Membrillero','Frutales','Frutales Talavera S.A',11.00),(120,120,'FR-97','Membrillero','Frutales','Frutales Talavera S.A',22.00),(121,121,'FR-98','Membrillero','Frutales','Frutales Talavera S.A',32.00),(122,122,'FR-99','Membrillero','Frutales','Frutales Talavera S.A',49.00),(123,123,'OR-001','Arbustos Mix Maceta','Ornamentales','Valencia Garden Service',5.00),(124,124,'OR-100','Mimosa Injerto CLASICA Dealbata','Ornamentales','Viveros EL OASIS',12.00),(125,125,'OR-101','Expositor Mimosa Semilla Mix','Ornamentales','Viveros EL OASIS',6.00),(126,126,'OR-102','Mimosa Semilla Bayleyana','Ornamentales','Viveros EL OASIS',6.00),(127,127,'OR-103','Mimosa Semilla Bayleyana','Ornamentales','Viveros EL OASIS',10.00),(128,128,'OR-104','Mimosa Semilla Cyanophylla','Ornamentales','Viveros EL OASIS',10.00),(129,129,'OR-105','Mimosa Semilla Espectabilis','Ornamentales','Viveros EL OASIS',6.00),(130,130,'OR-106','Mimosa Semilla Longifolia','Ornamentales','Viveros EL OASIS',10.00),(131,131,'OR-107','Mimosa Semilla Floribunda 4 estaciones','Ornamentales','Viveros EL OASIS',6.00),(132,132,'OR-108','Abelia Floribunda','Ornamentales','Viveros EL OASIS',5.00),(133,133,'OR-109','Callistemom (Mix)','Ornamentales','Viveros EL OASIS',5.00),(134,134,'OR-110','Callistemom (Mix)','Ornamentales','Viveros EL OASIS',2.00),(135,135,'OR-111','Corylus Avellana \"Contorta\"','Ornamentales','Viveros EL OASIS',5.00),(136,136,'OR-112','Escallonia (Mix)','Ornamentales','Viveros EL OASIS',5.00),(137,137,'OR-113','Evonimus Emerald Gayeti','Ornamentales','Viveros EL OASIS',5.00),(138,138,'OR-114','Evonimus Pulchellus','Ornamentales','Viveros EL OASIS',5.00),(139,139,'OR-115','Forsytia Intermedia \"Lynwood\"','Ornamentales','Viveros EL OASIS',7.00),(140,140,'OR-116','Hibiscus Syriacus  \"Diana\" -Blanco Puro','Ornamentales','Viveros EL OASIS',7.00),(141,141,'OR-117','Hibiscus Syriacus  \"Helene\" -Blanco-C.rojo','Ornamentales','Viveros EL OASIS',7.00),(142,142,'OR-118','Hibiscus Syriacus \"Pink Giant\" Rosa','Ornamentales','Viveros EL OASIS',7.00),(143,143,'OR-119','Laurus Nobilis Arbusto - Ramificado Bajo','Ornamentales','Viveros EL OASIS',5.00),(144,144,'OR-120','Lonicera Nitida','Ornamentales','Viveros EL OASIS',5.00),(145,145,'OR-121','Lonicera Nitida \"Maigrum\"','Ornamentales','Viveros EL OASIS',5.00),(146,146,'OR-122','Lonicera Pileata','Ornamentales','Viveros EL OASIS',5.00),(147,147,'OR-123','Philadelphus \"Virginal\"','Ornamentales','Viveros EL OASIS',5.00),(148,148,'OR-124','Prunus pisardii','Ornamentales','Viveros EL OASIS',5.00),(149,149,'OR-125','Viburnum Tinus \"Eve Price\"','Ornamentales','Viveros EL OASIS',5.00),(150,150,'OR-126','Weigelia \"Bristol Ruby\"','Ornamentales','Viveros EL OASIS',5.00),(151,151,'OR-127','Camelia japonica','Ornamentales','Viveros EL OASIS',7.00),(152,152,'OR-128','Camelia japonica ejemplar','Ornamentales','Viveros EL OASIS',98.00),(153,153,'OR-129','Camelia japonica ejemplar','Ornamentales','Viveros EL OASIS',110.00),(154,154,'OR-130','Callistemom COPA','Ornamentales','Viveros EL OASIS',18.00),(155,155,'OR-131','Leptospermum formado PIRAMIDE','Ornamentales','Viveros EL OASIS',18.00),(156,156,'OR-132','Leptospermum COPA','Ornamentales','Viveros EL OASIS',18.00),(157,157,'OR-133','Nerium oleander-CALIDAD \"GARDEN\"','Ornamentales','Viveros EL OASIS',2.00),(158,158,'OR-134','Nerium Oleander Arbusto GRANDE','Ornamentales','Viveros EL OASIS',38.00),(159,159,'OR-135','Nerium oleander COPA  Calibre 6/8','Ornamentales','Viveros EL OASIS',5.00),(160,160,'OR-136','Nerium oleander ARBOL Calibre 8/10','Ornamentales','Viveros EL OASIS',18.00),(161,161,'OR-137','ROSAL TREPADOR','Ornamentales','Viveros EL OASIS',4.00),(162,162,'OR-138','Camelia Blanco, Chrysler Rojo, Soraya Naranja,','Ornamentales','Viveros EL OASIS',4.00),(163,163,'OR-139','Landora Amarillo, Rose Gaujard bicolor blanco-rojo','Ornamentales','Viveros EL OASIS',4.00),(164,164,'OR-140','Kordes Perfect bicolor rojo-amarillo, Roundelay rojo fuerte','Ornamentales','Viveros EL OASIS',4.00),(165,165,'OR-141','Pitimini rojo','Ornamentales','Viveros EL OASIS',4.00),(166,166,'OR-142','Solanum Jazminoide','Ornamentales','Viveros EL OASIS',2.00),(167,167,'OR-143','Wisteria Sinensis  azul, rosa, blanca','Ornamentales','Viveros EL OASIS',9.00),(168,168,'OR-144','Wisteria Sinensis INJERTADAS DECÃ“','Ornamentales','Viveros EL OASIS',12.00),(169,169,'OR-145','Bougamvillea Sanderiana Tutor','Ornamentales','Viveros EL OASIS',2.00),(170,170,'OR-146','Bougamvillea Sanderiana Tutor','Ornamentales','Viveros EL OASIS',4.00),(171,171,'OR-147','Bougamvillea Sanderiana Tutor','Ornamentales','Viveros EL OASIS',7.00),(172,172,'OR-148','Bougamvillea Sanderiana Espaldera','Ornamentales','Viveros EL OASIS',7.00),(173,173,'OR-149','Bougamvillea Sanderiana Espaldera','Ornamentales','Viveros EL OASIS',17.00),(174,174,'OR-150','Bougamvillea roja, naranja','Ornamentales','Viveros EL OASIS',2.00),(175,175,'OR-151','Bougamvillea Sanderiana, 3 tut. piramide','Ornamentales','Viveros EL OASIS',6.00),(176,176,'OR-152','Expositor Árboles clima continental','Ornamentales','Viveros EL OASIS',6.00),(177,177,'OR-153','Expositor Árboles clima mediterráneo','Ornamentales','Viveros EL OASIS',6.00),(178,178,'OR-154','Expositor Árboles borde del mar','Ornamentales','Viveros EL OASIS',6.00),(179,179,'OR-155','Acer Negundo','Ornamentales','Viveros EL OASIS',6.00),(180,180,'OR-156','Acer platanoides','Ornamentales','Viveros EL OASIS',10.00),(181,181,'OR-157','Acer Pseudoplatanus','Ornamentales','Viveros EL OASIS',10.00),(182,182,'OR-158','Brachychiton Acerifolius','Ornamentales','Viveros EL OASIS',6.00),(183,183,'OR-159','Brachychiton Discolor','Ornamentales','Viveros EL OASIS',6.00),(184,184,'OR-160','Brachychiton Rupestris','Ornamentales','Viveros EL OASIS',10.00),(185,185,'OR-161','Cassia Corimbosa','Ornamentales','Viveros EL OASIS',6.00),(186,186,'OR-162','Cassia Corimbosa','Ornamentales','Viveros EL OASIS',10.00),(187,187,'OR-163','Chitalpa Summer Bells','Ornamentales','Viveros EL OASIS',10.00),(188,188,'OR-164','Erytrina Kafra','Ornamentales','Viveros EL OASIS',6.00),(189,189,'OR-165','Erytrina Kafra','Ornamentales','Viveros EL OASIS',10.00),(190,190,'OR-166','Eucalyptus Citriodora','Ornamentales','Viveros EL OASIS',6.00),(191,191,'OR-167','Eucalyptus Ficifolia','Ornamentales','Viveros EL OASIS',6.00),(192,192,'OR-168','Eucalyptus Ficifolia','Ornamentales','Viveros EL OASIS',10.00),(193,193,'OR-169','Hibiscus Syriacus  Var. Injertadas 1 Tallo','Ornamentales','Viveros EL OASIS',12.00),(194,194,'OR-170','Lagunaria Patersonii','Ornamentales','Viveros EL OASIS',6.00),(195,195,'OR-171','Lagunaria Patersonii','Ornamentales','Viveros EL OASIS',10.00),(196,196,'OR-172','Lagunaria patersonii  calibre 8/10','Ornamentales','Viveros EL OASIS',18.00),(197,197,'OR-173','Morus Alba','Ornamentales','Viveros EL OASIS',6.00),(198,198,'OR-174','Morus Alba  calibre 8/10','Ornamentales','Viveros EL OASIS',18.00),(199,199,'OR-175','Platanus Acerifolia','Ornamentales','Viveros EL OASIS',10.00),(200,200,'OR-176','Prunus pisardii','Ornamentales','Viveros EL OASIS',10.00),(201,201,'OR-177','Robinia Pseudoacacia Casque Rouge','Ornamentales','Viveros EL OASIS',15.00),(202,202,'OR-178','Salix Babylonica  Pendula','Ornamentales','Viveros EL OASIS',6.00),(203,203,'OR-179','Sesbania Punicea','Ornamentales','Viveros EL OASIS',6.00),(204,204,'OR-180','Tamarix  Ramosissima Pink Cascade','Ornamentales','Viveros EL OASIS',6.00),(205,205,'OR-181','Tamarix  Ramosissima Pink Cascade','Ornamentales','Viveros EL OASIS',10.00),(206,206,'OR-182','Tecoma Stands','Ornamentales','Viveros EL OASIS',6.00),(207,207,'OR-183','Tecoma Stands','Ornamentales','Viveros EL OASIS',10.00),(208,208,'OR-184','Tipuana Tipu','Ornamentales','Viveros EL OASIS',6.00),(209,209,'OR-185','Pleioblastus distichus-Bambú enano','Ornamentales','Viveros EL OASIS',6.00),(210,210,'OR-186','Sasa palmata','Ornamentales','Viveros EL OASIS',6.00),(211,211,'OR-187','Sasa palmata','Ornamentales','Viveros EL OASIS',10.00),(212,212,'OR-188','Sasa palmata','Ornamentales','Viveros EL OASIS',25.00),(213,213,'OR-189','Phylostachys aurea','Ornamentales','Viveros EL OASIS',22.00),(214,214,'OR-190','Phylostachys aurea','Ornamentales','Viveros EL OASIS',32.00),(215,215,'OR-191','Phylostachys Bambusa Spectabilis','Ornamentales','Viveros EL OASIS',24.00),(216,216,'OR-192','Phylostachys biseti','Ornamentales','Viveros EL OASIS',22.00),(217,217,'OR-193','Phylostachys biseti','Ornamentales','Viveros EL OASIS',20.00),(218,218,'OR-194','Pseudosasa japonica (Metake)','Ornamentales','Viveros EL OASIS',20.00),(219,219,'OR-195','Pseudosasa japonica (Metake)','Ornamentales','Viveros EL OASIS',6.00),(220,220,'OR-196','Cedrus Deodara','Ornamentales','Viveros EL OASIS',10.00),(221,221,'OR-197','Cedrus Deodara \"Feeling Blue\" Novedad','Ornamentales','Viveros EL OASIS',12.00),(222,222,'OR-198','Juniperus chinensis \"Blue Alps\"','Ornamentales','Viveros EL OASIS',4.00),(223,223,'OR-199','Juniperus Chinensis Stricta','Ornamentales','Viveros EL OASIS',4.00),(224,224,'OR-200','Juniperus horizontalis Wiltonii','Ornamentales','Viveros EL OASIS',4.00),(225,225,'OR-201','Juniperus squamata \"Blue Star\"','Ornamentales','Viveros EL OASIS',4.00),(226,226,'OR-202','Juniperus x media Phitzeriana verde','Ornamentales','Viveros EL OASIS',4.00),(227,227,'OR-203','Pinus Canariensis','Ornamentales','Viveros EL OASIS',10.00),(228,228,'OR-204','Pinus Halepensis','Ornamentales','Viveros EL OASIS',10.00),(229,229,'OR-205','Pinus Pinea -Pino Piñonero','Ornamentales','Viveros EL OASIS',10.00),(230,230,'OR-206','Thuja Esmeralda','Ornamentales','Viveros EL OASIS',5.00),(231,231,'OR-207','Tuja Occidentalis Woodwardii','Ornamentales','Viveros EL OASIS',4.00),(232,232,'OR-208','Tuja orientalis \"Aurea nana\"','Ornamentales','Viveros EL OASIS',4.00),(233,233,'OR-209','Archontophoenix Cunninghamiana','Ornamentales','Viveros EL OASIS',10.00),(234,234,'OR-210','Beucarnea Recurvata','Ornamentales','Viveros EL OASIS',39.00),(235,235,'OR-211','Beucarnea Recurvata','Ornamentales','Viveros EL OASIS',59.00),(236,236,'OR-212','Bismarckia Nobilis','Ornamentales','Viveros EL OASIS',217.00),(237,237,'OR-213','Bismarckia Nobilis','Ornamentales','Viveros EL OASIS',266.00),(238,238,'OR-214','Brahea Armata','Ornamentales','Viveros EL OASIS',10.00),(239,239,'OR-215','Brahea Armata','Ornamentales','Viveros EL OASIS',112.00),(240,240,'OR-216','Brahea Edulis','Ornamentales','Viveros EL OASIS',19.00),(241,241,'OR-217','Brahea Edulis','Ornamentales','Viveros EL OASIS',64.00),(242,242,'OR-218','Butia Capitata','Ornamentales','Viveros EL OASIS',25.00),(243,243,'OR-219','Butia Capitata','Ornamentales','Viveros EL OASIS',29.00),(244,244,'OR-220','Butia Capitata','Ornamentales','Viveros EL OASIS',36.00),(245,245,'OR-221','Butia Capitata','Ornamentales','Viveros EL OASIS',59.00),(246,246,'OR-222','Butia Capitata','Ornamentales','Viveros EL OASIS',87.00),(247,247,'OR-223','Chamaerops Humilis','Ornamentales','Viveros EL OASIS',4.00),(248,248,'OR-224','Chamaerops Humilis','Ornamentales','Viveros EL OASIS',7.00),(249,249,'OR-225','Chamaerops Humilis','Ornamentales','Viveros EL OASIS',10.00),(250,250,'OR-226','Chamaerops Humilis','Ornamentales','Viveros EL OASIS',38.00),(251,251,'OR-227','Chamaerops Humilis','Ornamentales','Viveros EL OASIS',64.00),(252,252,'OR-228','Chamaerops Humilis \"Cerifera\"','Ornamentales','Viveros EL OASIS',32.00),(253,253,'OR-229','Chrysalidocarpus Lutescens -ARECA','Ornamentales','Viveros EL OASIS',22.00),(254,254,'OR-230','Cordyline Australis -DRACAENA','Ornamentales','Viveros EL OASIS',38.00),(255,255,'OR-231','Cycas Revoluta','Ornamentales','Viveros EL OASIS',15.00),(256,256,'OR-232','Cycas Revoluta','Ornamentales','Viveros EL OASIS',34.00),(257,257,'OR-233','Dracaena Drago','Ornamentales','Viveros EL OASIS',13.00),(258,258,'OR-234','Dracaena Drago','Ornamentales','Viveros EL OASIS',64.00),(259,259,'OR-235','Dracaena Drago','Ornamentales','Viveros EL OASIS',92.00),(260,260,'OR-236','Jubaea Chilensis','Ornamentales','Viveros EL OASIS',49.00),(261,261,'OR-237','Livistonia Australis','Ornamentales','Viveros EL OASIS',19.00),(262,262,'OR-238','Livistonia Decipiens','Ornamentales','Viveros EL OASIS',19.00),(263,263,'OR-239','Livistonia Decipiens','Ornamentales','Viveros EL OASIS',49.00),(264,264,'OR-240','Phoenix Canariensis','Ornamentales','Viveros EL OASIS',6.00),(265,265,'OR-241','Phoenix Canariensis','Ornamentales','Viveros EL OASIS',19.00),(266,266,'OR-242','Rhaphis Excelsa','Ornamentales','Viveros EL OASIS',21.00),(267,267,'OR-243','Rhaphis Humilis','Ornamentales','Viveros EL OASIS',64.00),(268,268,'OR-244','Sabal Minor','Ornamentales','Viveros EL OASIS',11.00),(269,269,'OR-245','Sabal Minor','Ornamentales','Viveros EL OASIS',34.00),(270,270,'OR-246','Trachycarpus Fortunei','Ornamentales','Viveros EL OASIS',18.00),(271,271,'OR-247','Trachycarpus Fortunei','Ornamentales','Viveros EL OASIS',462.00),(272,272,'OR-248','Washingtonia Robusta','Ornamentales','Viveros EL OASIS',3.00),(273,273,'OR-249','Washingtonia Robusta','Ornamentales','Viveros EL OASIS',5.00),(274,274,'OR-250','Yucca Jewel','Ornamentales','Viveros EL OASIS',10.00),(275,275,'OR-251','Zamia Furfuracaea','Ornamentales','Viveros EL OASIS',168.00),(276,276,'OR-99','Mimosa DEALBATA Gaulois Astier','Ornamentales','Viveros EL OASIS',14.00);
/*!40000 ALTER TABLE `dim_producto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dim_tiempo`
--

DROP TABLE IF EXISTS `dim_tiempo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dim_tiempo` (
  `ID_Tiempo_SKey` int NOT NULL,
  `Fecha_Completa` date NOT NULL,
  `Anio` int NOT NULL,
  `Mes` int NOT NULL,
  `Nombre_Mes` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Trimestre` int NOT NULL,
  `Dia` int NOT NULL,
  PRIMARY KEY (`ID_Tiempo_SKey`),
  UNIQUE KEY `Fecha_Completa` (`Fecha_Completa`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dim_tiempo`
--

LOCK TABLES `dim_tiempo` WRITE;
/*!40000 ALTER TABLE `dim_tiempo` DISABLE KEYS */;
INSERT INTO `dim_tiempo` VALUES (20060117,'2006-01-17',2006,1,'Enero',1,17),(20060525,'2006-05-25',2006,5,'Mayo',2,25),(20070107,'2007-01-07',2007,1,'Enero',1,7),(20070319,'2007-03-19',2007,3,'Marzo',1,19),(20070620,'2007-06-20',2007,6,'Junio',2,20),(20071005,'2007-10-05',2007,10,'Octubre',4,5),(20071023,'2007-10-23',2007,10,'Octubre',4,23),(20080104,'2008-01-04',2008,1,'Enero',1,4),(20080305,'2008-03-05',2008,3,'Marzo',1,5),(20080317,'2008-03-17',2008,3,'Marzo',1,17),(20080320,'2008-03-20',2008,3,'Marzo',1,20),(20080628,'2008-06-28',2008,6,'Junio',2,28),(20080712,'2008-07-12',2008,7,'Julio',3,12),(20080714,'2008-07-14',2008,7,'Julio',3,14),(20080803,'2008-08-03',2008,8,'Agosto',3,3),(20081001,'2008-10-01',2008,10,'Octubre',4,1),(20081015,'2008-10-15',2008,10,'Octubre',4,15),(20081109,'2008-11-09',2008,11,'Noviembre',4,9),(20081115,'2008-11-15',2008,11,'Noviembre',4,15),(20081210,'2008-12-10',2008,12,'Diciembre',4,10),(20081222,'2008-12-22',2008,12,'Diciembre',4,22),(20081228,'2008-12-28',2008,12,'Diciembre',4,28),(20090105,'2009-01-05',2009,1,'Enero',1,5),(20090106,'2009-01-06',2009,1,'Enero',1,6),(20090108,'2009-01-08',2009,1,'Enero',1,8),(20090109,'2009-01-09',2009,1,'Enero',1,9),(20090110,'2009-01-10',2009,1,'Enero',1,10),(20090111,'2009-01-11',2009,1,'Enero',1,11),(20090112,'2009-01-12',2009,1,'Enero',1,12),(20090115,'2009-01-15',2009,1,'Enero',1,15),(20090120,'2009-01-20',2009,1,'Enero',1,20),(20090124,'2009-01-24',2009,1,'Enero',1,24),(20090207,'2009-02-07',2009,2,'Febrero',1,7),(20090210,'2009-02-10',2009,2,'Febrero',1,10),(20090302,'2009-03-02',2009,3,'Marzo',1,2),(20090305,'2009-03-05',2009,3,'Marzo',1,5),(20090312,'2009-03-12',2009,3,'Marzo',1,12),(20090318,'2009-03-18',2009,3,'Marzo',1,18),(20090322,'2009-03-22',2009,3,'Marzo',1,22),(20090401,'2009-04-01',2009,4,'Abril',2,1),(20090406,'2009-04-06',2009,4,'Abril',2,6),(20090409,'2009-04-09',2009,4,'Abril',2,9),(20090415,'2009-04-15',2009,4,'Abril',2,15),(20090419,'2009-04-19',2009,4,'Abril',2,19),(20090503,'2009-05-03',2009,5,'Mayo',2,3);
/*!40000 ALTER TABLE `dim_tiempo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dim_vendedor`
--

DROP TABLE IF EXISTS `dim_vendedor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dim_vendedor` (
  `ID_Vendedor_SKey` int NOT NULL AUTO_INCREMENT,
  `ID_Vendedor_NK` int NOT NULL,
  `Nombre_Vendedor` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Puesto` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Ciudad_Oficina` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Pais_Oficina` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`ID_Vendedor_SKey`),
  UNIQUE KEY `ID_Vendedor_NK` (`ID_Vendedor_NK`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dim_vendedor`
--

LOCK TABLES `dim_vendedor` WRITE;
/*!40000 ALTER TABLE `dim_vendedor` DISABLE KEYS */;
INSERT INTO `dim_vendedor` VALUES (1,1,'Marcos Magaña Perez','Director General','Talavera de la Reina','España'),(2,2,'Ruben López Martinez','Subdirector Marketing','Talavera de la Reina','España'),(3,3,'Alberto Soria Carrasco','Subdirector Ventas','Talavera de la Reina','España'),(4,4,'Maria Solís Jerez','Secretaria','Talavera de la Reina','España'),(5,5,'Felipe Rosas Marquez','Representante Ventas','Talavera de la Reina','España'),(6,6,'Juan Carlos Ortiz Serrano','Representante Ventas','Talavera de la Reina','España'),(7,7,'Carlos Soria Jimenez','Director Oficina','Madrid','España'),(8,8,'Mariano López Murcia','Representante Ventas','Madrid','España'),(9,9,'Lucio Campoamor Martín','Representante Ventas','Madrid','España'),(10,10,'Hilario Rodriguez Huertas','Representante Ventas','Madrid','España'),(11,11,'Emmanuel Magaña Perez','Director Oficina','Barcelona','España'),(12,12,'José Manuel Martinez De la Osa','Representante Ventas','Barcelona','España'),(13,13,'David Palma Aceituno','Representante Ventas','Barcelona','España'),(14,14,'Oscar Palma Aceituno','Representante Ventas','Barcelona','España'),(15,15,'Francois Fignon','Director Oficina','Paris','Francia'),(16,16,'Lionel Narvaez','Representante Ventas','Paris','Francia'),(17,17,'Laurent Serra','Representante Ventas','Paris','Francia'),(18,18,'Michael Bolton','Director Oficina','San Francisco','Estados Unidos'),(19,19,'Walter Santiago Sanchez Lopez','Representante Ventas','San Francisco','Estados Unidos'),(20,20,'Hilary Washington','Director Oficina','Boston','Estados Unidos'),(21,21,'Marcus Paxton','Representante Ventas','Boston','Estados Unidos'),(22,22,'Lorena Paxton','Representante Ventas','Boston','Estados Unidos'),(23,23,'Nei Nishikori','Director Oficina','Tokyo','Japón'),(24,24,'Narumi Riko','Representante Ventas','Tokyo','Japón'),(25,25,'Takuma Nomura','Representante Ventas','Tokyo','Japón'),(26,26,'Amy Johnson','Director Oficina','Londres','Reino Unido'),(27,27,'Larry Westfalls','Representante Ventas','Londres','Reino Unido'),(28,28,'John Walton','Representante Ventas','Londres','Reino Unido'),(29,29,'Kevin Fallmer','Director Oficina','Sydney','Australia'),(30,30,'Julian Bellinelli','Representante Ventas','Sydney','Australia'),(31,31,'Mariko Kishi','Representante Ventas','Sydney','Australia');
/*!40000 ALTER TABLE `dim_vendedor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fact_ventas`
--

DROP TABLE IF EXISTS `fact_ventas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fact_ventas` (
  `ID_Venta_SKey` int NOT NULL AUTO_INCREMENT,
  `ID_Tiempo_SKey` int NOT NULL,
  `ID_Producto_SKey` int NOT NULL,
  `ID_Cliente_SKey` int NOT NULL,
  `ID_Vendedor_SKey` int NOT NULL,
  `ID_Pedido_NK` int NOT NULL,
  `ID_Detalle_NK` int NOT NULL,
  `Cantidad_Vendida` int NOT NULL,
  `Precio_Unidad` decimal(15,2) NOT NULL,
  `Monto_Total` decimal(15,2) NOT NULL,
  PRIMARY KEY (`ID_Venta_SKey`),
  UNIQUE KEY `ID_Detalle_NK` (`ID_Detalle_NK`),
  KEY `fk_ventas_tiempo` (`ID_Tiempo_SKey`),
  KEY `fk_ventas_producto` (`ID_Producto_SKey`),
  KEY `fk_ventas_cliente` (`ID_Cliente_SKey`),
  KEY `fk_ventas_vendedor` (`ID_Vendedor_SKey`),
  CONSTRAINT `fk_ventas_cliente` FOREIGN KEY (`ID_Cliente_SKey`) REFERENCES `dim_cliente` (`ID_Cliente_SKey`),
  CONSTRAINT `fk_ventas_producto` FOREIGN KEY (`ID_Producto_SKey`) REFERENCES `dim_producto` (`ID_Producto_SKey`),
  CONSTRAINT `fk_ventas_tiempo` FOREIGN KEY (`ID_Tiempo_SKey`) REFERENCES `dim_tiempo` (`ID_Tiempo_SKey`),
  CONSTRAINT `fk_ventas_vendedor` FOREIGN KEY (`ID_Vendedor_SKey`) REFERENCES `dim_vendedor` (`ID_Vendedor_SKey`)
) ENGINE=InnoDB AUTO_INCREMENT=511 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fact_ventas`
--

LOCK TABLES `fact_ventas` WRITE;
/*!40000 ALTER TABLE `fact_ventas` DISABLE KEYS */;
INSERT INTO `fact_ventas` VALUES (256,20060117,87,5,8,1,1,10,70.00,700.00),(257,20060117,151,5,8,1,2,40,4.00,160.00),(258,20060117,165,5,8,1,3,25,4.00,100.00),(259,20060117,265,5,8,1,4,15,19.00,285.00),(260,20060117,276,5,8,1,5,23,14.00,322.00),(261,20071023,57,5,8,2,6,3,29.00,87.00),(262,20071023,58,5,8,2,7,7,8.00,56.00),(263,20071023,164,5,8,2,8,50,4.00,200.00),(264,20071023,165,5,8,2,9,20,5.00,100.00),(265,20071023,183,5,8,2,10,12,6.00,72.00),(266,20071023,251,5,8,2,11,67,64.00,4288.00),(267,20071023,271,5,8,2,12,5,462.00,2310.00),(268,20090112,104,7,11,10,34,5,70.00,350.00),(269,20090112,114,7,11,10,35,30,75.00,2250.00),(270,20090112,258,7,11,10,36,5,64.00,320.00),(271,20090109,13,7,11,12,39,290,1.00,290.00),(272,20090106,1,7,11,13,40,5,14.00,70.00),(273,20090106,2,7,11,13,41,12,14.00,168.00),(274,20090106,26,7,11,13,42,5,100.00,500.00),(275,20090108,17,7,11,14,43,8,11.00,88.00),(276,20090108,28,7,11,14,44,13,57.00,741.00),(277,20090105,106,9,11,15,45,4,13.00,52.00),(278,20090105,125,9,11,15,46,2,6.00,12.00),(279,20090105,180,9,11,15,47,6,10.00,60.00),(280,20090105,227,9,11,15,48,9,10.00,90.00),(281,20090111,4,9,11,19,59,9,12.00,108.00),(282,20090111,39,9,11,19,60,6,8.00,48.00),(283,20090111,96,9,11,19,61,1,32.00,32.00),(284,20090111,106,9,11,19,62,5,13.00,65.00),(285,20090111,232,9,11,19,63,20,4.00,80.00),(286,20080714,2,14,30,21,66,5,14.00,70.00),(287,20080714,33,14,30,21,67,22,4.00,88.00),(288,20080714,72,14,30,21,68,3,8.00,24.00),(289,20090207,3,3,22,24,74,3,15.00,45.00),(290,20090207,15,3,22,24,75,4,7.00,28.00),(291,20090207,39,3,22,24,76,2,7.00,14.00),(292,20090207,265,3,22,24,77,10,20.00,200.00),(293,20090210,98,3,22,25,78,15,69.00,1035.00),(294,20090210,112,3,22,25,79,4,30.00,120.00),(295,20090210,117,3,22,25,80,10,30.00,300.00),(296,20080803,125,13,8,27,84,22,6.00,132.00),(297,20080803,126,13,8,27,85,22,6.00,132.00),(298,20080803,210,13,8,27,86,40,6.00,240.00),(299,20070107,104,4,22,29,90,4,70.00,280.00),(300,20070107,112,4,22,29,91,4,28.00,112.00),(301,20070107,117,4,22,29,92,20,31.00,620.00),(302,20070107,153,4,22,29,93,2,111.00,222.00),(303,20070107,184,4,22,29,94,10,9.00,90.00),(304,20070620,13,4,22,31,101,25,2.00,50.00),(305,20070620,19,4,22,31,102,1,20.00,20.00),(306,20070620,57,4,22,31,103,6,29.00,174.00),(307,20081015,32,14,30,33,109,423,2.00,846.00),(308,20081015,45,14,30,33,110,120,8.00,960.00),(309,20081015,238,14,30,33,111,212,10.00,2120.00),(310,20081015,271,14,30,33,112,150,462.00,69300.00),(311,20090305,2,19,12,35,117,12,14.00,168.00),(312,20090305,65,19,12,35,118,55,8.00,440.00),(313,20090305,189,19,12,35,119,3,10.00,30.00),(314,20090305,205,19,12,35,120,36,10.00,360.00),(315,20090305,249,19,12,35,121,72,10.00,720.00),(316,20090312,1,19,12,38,130,5,14.00,70.00),(317,20090312,2,19,12,38,131,2,14.00,28.00),(318,20090322,3,19,12,39,132,3,12.00,36.00),(319,20090322,4,19,12,39,133,6,12.00,72.00),(320,20090401,9,23,30,42,138,3,1.00,3.00),(321,20090401,10,23,30,42,139,1,1.00,1.00),(322,20090415,12,23,30,44,141,5,1.00,5.00),(323,20080317,13,26,9,45,142,6,1.00,6.00),(324,20080317,14,26,9,45,143,4,1.00,4.00),(325,20080712,15,26,9,46,144,4,7.00,28.00),(326,20080712,16,26,9,46,145,8,7.00,56.00),(327,20081001,19,26,9,48,148,1,18.00,18.00),(328,20081001,20,26,9,48,149,1,25.00,25.00),(329,20081001,258,26,9,48,150,50,64.00,3200.00),(330,20081001,260,26,9,48,151,45,49.00,2205.00),(331,20081001,261,26,9,48,152,50,19.00,950.00),(332,20081015,249,13,8,50,156,12,10.00,120.00),(333,20081015,250,13,8,50,157,15,38.00,570.00),(334,20081015,251,13,8,50,158,44,64.00,2816.00),(335,20090124,139,3,22,55,173,9,7.00,63.00),(336,20090124,237,3,22,55,174,2,266.00,532.00),(337,20090124,251,3,22,55,175,6,64.00,384.00),(338,20090124,267,3,22,55,176,2,64.00,128.00),(339,20090124,271,3,22,55,177,1,462.00,462.00),(340,20081109,153,1,19,56,178,1,115.00,115.00),(341,20081109,154,1,19,56,179,10,18.00,180.00),(342,20081109,203,1,19,56,180,1,6.00,6.00),(343,20081109,220,1,19,56,181,3,10.00,30.00),(344,20081109,231,1,19,56,182,4,4.00,16.00),(345,20081109,274,1,19,56,183,3,10.00,30.00),(346,20081222,89,1,19,57,184,6,91.00,546.00),(347,20081222,103,1,19,57,185,3,49.00,147.00),(348,20081222,106,1,19,57,186,2,13.00,26.00),(349,20081222,117,1,19,57,187,6,9.00,54.00),(350,20090120,87,28,5,74,192,15,70.00,1050.00),(351,20090120,251,28,5,74,193,34,64.00,2176.00),(352,20090120,271,28,5,74,194,42,8.00,336.00),(353,20090124,10,28,5,75,195,60,1.00,60.00),(354,20090124,109,28,5,75,196,24,22.00,528.00),(355,20090124,181,28,5,75,197,46,10.00,460.00),(356,20071005,13,35,18,76,198,250,1.00,250.00),(357,20071005,100,35,18,76,199,40,22.00,880.00),(358,20071005,109,35,18,76,200,24,22.00,528.00),(359,20071005,117,35,18,76,201,35,9.00,315.00),(360,20071005,220,35,18,76,202,25,10.00,250.00),(361,20090318,72,27,30,78,205,25,8.00,200.00),(362,20090318,107,27,30,78,206,56,70.00,3920.00),(363,20090318,181,27,30,78,207,42,10.00,420.00),(364,20090318,232,27,30,78,208,30,4.00,120.00),(365,20090419,264,27,30,79,209,50,6.00,300.00),(366,20090503,26,27,30,80,210,40,100.00,4000.00),(367,20090503,53,27,30,80,211,47,9.00,423.00),(368,20090503,160,27,30,80,212,75,18.00,1350.00),(369,20080104,251,35,18,82,214,34,64.00,2176.00),(370,20080320,232,35,18,83,215,30,4.00,120.00),(371,20081228,25,16,5,89,216,3,32.00,96.00),(372,20081228,46,16,5,89,217,15,7.00,105.00),(373,20081228,60,16,5,89,218,12,8.00,96.00),(374,20081228,86,16,5,89,219,5,49.00,245.00),(375,20081228,109,16,5,89,220,4,22.00,88.00),(376,20081228,181,16,5,89,221,8,10.00,80.00),(377,20090302,17,30,30,91,225,52,11.00,572.00),(378,20090302,18,30,30,91,226,14,13.00,182.00),(379,20090302,19,30,30,91,227,35,18.00,630.00),(380,20090406,1,30,30,94,234,12,14.00,168.00),(381,20090406,26,30,30,94,235,33,100.00,3300.00),(382,20090406,57,30,30,94,236,79,29.00,2291.00),(383,20090409,16,16,5,95,237,9,7.00,63.00),(384,20090409,96,16,5,95,238,6,32.00,192.00),(385,20090409,104,16,5,95,239,5,70.00,350.00),(386,20060525,61,36,31,96,240,6,8.00,48.00),(387,20060525,79,36,31,96,241,16,7.00,112.00),(388,20060525,92,36,31,96,242,10,22.00,220.00),(389,20060525,113,36,31,96,243,4,70.00,280.00),(390,20070319,59,36,31,97,244,12,8.00,96.00),(391,20070319,73,36,31,97,245,14,9.00,126.00),(392,20070319,180,36,31,97,246,10,10.00,100.00),(393,20080305,50,36,31,98,247,14,8.00,112.00),(394,20080305,75,36,31,98,248,16,8.00,128.00),(395,20080305,80,36,31,98,249,8,32.00,256.00),(396,20080305,101,36,31,98,250,18,6.00,108.00),(397,20080305,107,36,31,98,251,6,70.00,420.00),(398,20090115,10,36,31,101,256,50,1.00,50.00),(399,20090115,13,36,31,101,257,159,1.00,159.00),(400,20080628,72,35,18,103,260,12,8.00,96.00),(401,20080628,232,35,18,103,261,52,4.00,208.00),(402,20090110,13,16,5,106,266,231,1.00,231.00),(403,20090110,160,16,5,106,267,47,18.00,846.00),(404,20081228,72,16,5,108,270,53,8.00,424.00),(405,20081228,232,16,5,108,271,59,4.00,236.00),(406,20090409,38,16,5,109,272,8,4.00,32.00),(407,20090409,53,16,5,109,273,12,9.00,108.00),(408,20090409,63,16,5,109,274,14,8.00,112.00),(409,20090409,128,16,5,109,275,20,10.00,200.00),(410,20090409,143,16,5,109,276,10,5.00,50.00),(411,20090409,149,16,5,109,277,3,5.00,15.00),(412,20090409,154,16,5,109,278,2,18.00,36.00),(413,20090406,99,30,30,114,287,2,15.00,30.00),(414,20090406,102,30,30,114,288,1,32.00,32.00),(415,20090406,170,30,30,114,289,17,4.00,68.00),(416,20090406,203,30,30,114,290,4,6.00,24.00),(417,20081210,87,14,30,52,293,10,70.00,700.00),(418,20090124,87,1,19,61,296,10,70.00,700.00),(419,20090207,87,3,22,64,299,10,70.00,700.00),(420,20090210,87,3,22,65,300,10,70.00,700.00),(421,20090111,87,15,5,67,302,10,70.00,700.00),(422,20081115,87,15,5,68,303,10,70.00,700.00),(423,20090302,87,30,30,111,304,10,70.00,700.00),(424,20090406,87,30,30,114,307,10,70.00,700.00),(425,20081228,87,16,5,108,309,10,70.00,700.00),(426,20090409,87,16,5,109,310,10,70.00,700.00),(427,20090115,87,36,31,101,312,10,70.00,700.00),(428,20080628,87,35,18,103,313,10,70.00,700.00);
/*!40000 ALTER TABLE `fact_ventas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'jardineria_datamart'
--

--
-- Dumping routines for database 'jardineria_datamart'
--
/*!50003 DROP PROCEDURE IF EXISTS `sp_cargar_oro` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_cargar_oro`(IN p_independiente BOOLEAN)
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
    -- 3.3 Actualizar dimensiones (SCD 1) y reconstruir hechos
    INSERT INTO Dim_Producto (ID_Producto_NK, Codigo_Producto, Nombre_Producto, Nombre_Categoria, Proveedor, Precio_Venta)
    SELECT ID_producto, CodigoProducto, Nombre_Producto, Nombre_Categoria, Proveedor, Precio_Venta
    FROM jardineria_staging.lim_producto
    ON DUPLICATE KEY UPDATE
        Codigo_Producto = VALUES(Codigo_Producto),
        Nombre_Producto = VALUES(Nombre_Producto),
        Nombre_Categoria = VALUES(Nombre_Categoria),
        Proveedor = VALUES(Proveedor),
        Precio_Venta = VALUES(Precio_Venta);

    INSERT INTO Dim_Cliente (ID_Cliente_NK, Nombre_Cliente, Ciudad, Pais)
    SELECT ID_cliente, Nombre_Cliente, Ciudad, Pais
    FROM jardineria_staging.lim_cliente
    ON DUPLICATE KEY UPDATE
        Nombre_Cliente = VALUES(Nombre_Cliente),
        Ciudad = VALUES(Ciudad),
        Pais = VALUES(Pais);

    INSERT INTO Dim_Vendedor (ID_Vendedor_NK, Nombre_Vendedor, Puesto, Ciudad_Oficina, Pais_Oficina)
    SELECT ID_empleado, Nombre_Vendedor, Puesto, Ciudad_Oficina, Pais_Oficina
    FROM jardineria_staging.lim_vendedor
    ON DUPLICATE KEY UPDATE
        Nombre_Vendedor = VALUES(Nombre_Vendedor),
        Puesto = VALUES(Puesto),
        Ciudad_Oficina = VALUES(Ciudad_Oficina),
        Pais_Oficina = VALUES(Pais_Oficina);

    INSERT INTO Dim_Tiempo (ID_Tiempo_SKey, Fecha_Completa, Anio, Mes, Nombre_Mes, Trimestre, Dia)
    SELECT DISTINCT
        ID_Tiempo_SKey,
        Fecha_Pedido,
        YEAR(Fecha_Pedido),
        MONTH(Fecha_Pedido),
        CASE MONTH(Fecha_Pedido)
            WHEN 1 THEN 'Enero' WHEN 2 THEN 'Febrero' WHEN 3 THEN 'Marzo'
            WHEN 4 THEN 'Abril' WHEN 5 THEN 'Mayo' WHEN 6 THEN 'Junio'
            WHEN 7 THEN 'Julio' WHEN 8 THEN 'Agosto' WHEN 9 THEN 'Septiembre'
            WHEN 10 THEN 'Octubre' WHEN 11 THEN 'Noviembre' WHEN 12 THEN 'Diciembre'
        END,
        QUARTER(Fecha_Pedido),
        DAY(Fecha_Pedido)
    FROM jardineria_staging.lim_ventas
    ORDER BY Fecha_Pedido
    ON DUPLICATE KEY UPDATE Fecha_Completa = VALUES(Fecha_Completa);

    DELETE FROM Fact_Ventas;
    INSERT INTO Fact_Ventas (
        ID_Tiempo_SKey, ID_Producto_SKey, ID_Cliente_SKey, ID_Vendedor_SKey,
        ID_Pedido_NK, ID_Detalle_NK, Cantidad_Vendida, Precio_Unidad, Monto_Total
    )
    SELECT 
        lv.ID_Tiempo_SKey,
        dp.ID_Producto_SKey,
        dc.ID_Cliente_SKey,
        dv.ID_Vendedor_SKey,
        lv.ID_Pedido_NK,
        lv.ID_Detalle_NK,
        lv.Cantidad_Vendida,
        lv.Precio_Unidad,
        lv.Monto_Total
    FROM jardineria_staging.lim_ventas lv
    JOIN Dim_Producto dp ON lv.ID_Producto_NK = dp.ID_Producto_NK
    JOIN Dim_Cliente dc ON lv.ID_Cliente_NK = dc.ID_Cliente_NK
    JOIN Dim_Vendedor dv ON lv.ID_Vendedor_NK = dv.ID_Vendedor_NK
    JOIN Dim_Tiempo dt ON lv.ID_Tiempo_SKey = dt.ID_Tiempo_SKey;


    -- 3.4 Validaciones: cada detalle tiene un destino y los montos cuadran.
    IF (SELECT COUNT(*) FROM jardineria_staging.stg_ventas_crudo) <>
       ((SELECT COUNT(*) FROM jardineria_staging.lim_ventas) + (SELECT COUNT(*) FROM jardineria_staging.etl_rechazos))
     OR (SELECT COUNT(*) FROM jardineria_staging.lim_ventas) <> (SELECT COUNT(*) FROM Fact_Ventas)
     OR COALESCE((SELECT SUM(Cantidad * Precio_Unidad) FROM jardineria_staging.stg_ventas_crudo),0) <>
       (COALESCE((SELECT SUM(Monto_Total) FROM jardineria_staging.lim_ventas),0) +
        COALESCE((SELECT SUM(Monto_Afectado) FROM jardineria_staging.etl_rechazos),0))
     OR COALESCE((SELECT SUM(Monto_Total) FROM jardineria_staging.lim_ventas),0) <>
        COALESCE((SELECT SUM(Monto_Total) FROM Fact_Ventas),0)
     OR EXISTS (SELECT 1 FROM jardineria_staging.stg_ventas_crudo b
                LEFT JOIN jardineria_staging.lim_ventas l ON l.ID_Detalle_NK = b.ID_detalle_pedido
                LEFT JOIN jardineria_staging.etl_rechazos r ON r.ID_detalle_pedido = b.ID_detalle_pedido
                WHERE (l.ID_Detalle_NK IS NULL AND r.ID_detalle_pedido IS NULL)
                   OR (l.ID_Detalle_NK IS NOT NULL AND r.ID_detalle_pedido IS NOT NULL))
     OR EXISTS (SELECT 1 FROM jardineria_staging.lim_ventas l
                LEFT JOIN Fact_Ventas f ON f.ID_Detalle_NK = l.ID_Detalle_NK
                WHERE f.ID_Detalle_NK IS NULL OR f.Monto_Total <> l.Monto_Total
                  OR f.Cantidad_Vendida <> l.Cantidad_Vendida
                  OR f.Precio_Unidad <> l.Precio_Unidad)
    THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Error de reconciliación ETL'; END IF;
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
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-29 23:00:49
