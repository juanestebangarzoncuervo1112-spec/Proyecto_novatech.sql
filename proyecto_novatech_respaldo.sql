-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: novatech-novatech3315785.e.aivencloud.com    Database: defaultdb
-- ------------------------------------------------------
-- Server version	8.4.13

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
SET @MYSQLDUMP_TEMP_LOG_BIN = @@SESSION.SQL_LOG_BIN;
SET @@SESSION.SQL_LOG_BIN= 0;

--
-- GTID state at the beginning of the backup 
--

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ '117a04c6-c8b8-11f1-a21e-6213129910a4:1-92,
75aee7f1-f001-11f1-9dd5-da6856044fe7:1-155';

--
-- Table structure for table `carrito`
--

DROP TABLE IF EXISTS `carrito`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `carrito` (
  `id_carrito` int NOT NULL AUTO_INCREMENT,
  `id_ssn` bigint unsigned NOT NULL,
  `fecha_creacion` date NOT NULL DEFAULT (curdate()),
  `estado_carrito` enum('activo','convertido','abandonado') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'activo',
  PRIMARY KEY (`id_carrito`),
  KEY `idx_carrito_usuario` (`id_ssn`),
  CONSTRAINT `fk_carrito_usuario` FOREIGN KEY (`id_ssn`) REFERENCES `usuario` (`id_ssn`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `carrito`
--

LOCK TABLES `carrito` WRITE;
/*!40000 ALTER TABLE `carrito` DISABLE KEYS */;
INSERT INTO `carrito` VALUES (1,1016952650,'2026-11-13','activo'),(2,123455678,'2026-11-13','activo'),(3,1016577856,'2026-12-07','activo'),(4,80160297,'2026-12-10','activo'),(5,1073502836,'2026-12-11','activo'),(6,103967854,'2026-12-11','activo');
/*!40000 ALTER TABLE `carrito` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `carrito_producto`
--

DROP TABLE IF EXISTS `carrito_producto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `carrito_producto` (
  `id_carrito` int NOT NULL,
  `id_producto` int NOT NULL,
  `cantidad` int NOT NULL DEFAULT '1',
  PRIMARY KEY (`id_carrito`,`id_producto`),
  KEY `idx_cp_producto` (`id_producto`),
  CONSTRAINT `fk_cp_carrito` FOREIGN KEY (`id_carrito`) REFERENCES `carrito` (`id_carrito`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_cp_producto` FOREIGN KEY (`id_producto`) REFERENCES `producto` (`id_producto`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_cp_cantidad` CHECK ((`cantidad` > 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `carrito_producto`
--

LOCK TABLES `carrito_producto` WRITE;
/*!40000 ALTER TABLE `carrito_producto` DISABLE KEYS */;
INSERT INTO `carrito_producto` VALUES (1,2,1),(1,3,1),(1,4,1),(2,9,1),(2,10,1),(4,2,1),(4,3,1),(4,4,1);
/*!40000 ALTER TABLE `carrito_producto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `direccion`
--

DROP TABLE IF EXISTS `direccion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `direccion` (
  `id_direccion` int NOT NULL AUTO_INCREMENT,
  `id_ssn` bigint unsigned NOT NULL,
  `nombre_destinatario` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telefono` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `departamento` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ciudad` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `direccion_entrega` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `es_principal` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id_direccion`),
  KEY `idx_direccion_usuario` (`id_ssn`),
  CONSTRAINT `fk_direccion_usuario` FOREIGN KEY (`id_ssn`) REFERENCES `usuario` (`id_ssn`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `direccion`
--

LOCK TABLES `direccion` WRITE;
/*!40000 ALTER TABLE `direccion` DISABLE KEYS */;
INSERT INTO `direccion` VALUES (1,31376391,'Nestor Castro',NULL,'Cundinamarca','Mosquera','Cra 10 a este # 16a-22',1),(2,41376391,'Ana Celmira',NULL,'Cundinamarca','Mosquera','Cra 10 a este # 16a-22',1),(3,1073235401,'Cristian Fajardo',NULL,'Cundinamarca','Mosquera','Cra 10 a este # 16a-22',1),(5,1073235405,'Gaby Castro',NULL,'Cundinamarca','Mosquera','Cra 10 a este # 16a-22',1),(6,1073502837,'Alexandra Castro',NULL,'Cundinamarca','Mosquera','Cra 10 a este # 16a-22',1),(7,1016577856,'Nicolas Rodriguez','3219940737','cundinamarca ','mosquera ','Carrera 10 a Este # 16a-22',0),(8,1016577856,'Nicolas Rodriguez Muñoz','3219940737','Cundinamarca','Cajicá','Cra 10 a este # 16a-22',0),(9,80160297,'Victor Manuel','3219940737','Cundinamarca','Mosquera','Carrera 10 a Este # 16a-22',0),(10,1073502836,'pancho','3219940737','Bogotá','Bogotá D.C.','Carrera 10 a Este # 16a-22',0),(11,103967854,'maya piñeros','3228567450','Boyacá','Nobsa','carrera 3 # 5 - 48',0);
/*!40000 ALTER TABLE `direccion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notificacion`
--

DROP TABLE IF EXISTS `notificacion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notificacion` (
  `id_notificacion` int NOT NULL AUTO_INCREMENT,
  `id_ssn` bigint unsigned NOT NULL,
  `id_pedido` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mensaje` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado` enum('pendiente','enviada','leida','fallida') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pendiente',
  `fecha_envio` datetime DEFAULT NULL,
  PRIMARY KEY (`id_notificacion`),
  KEY `idx_notif_usuario` (`id_ssn`),
  KEY `idx_notif_pedido` (`id_pedido`),
  CONSTRAINT `fk_notif_pedido` FOREIGN KEY (`id_pedido`) REFERENCES `pedido` (`id_pedido`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_notif_usuario` FOREIGN KEY (`id_ssn`) REFERENCES `usuario` (`id_ssn`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notificacion`
--

LOCK TABLES `notificacion` WRITE;
/*!40000 ALTER TABLE `notificacion` DISABLE KEYS */;
/*!40000 ALTER TABLE `notificacion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pago`
--

DROP TABLE IF EXISTS `pago`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pago` (
  `id_pago` int NOT NULL AUTO_INCREMENT,
  `id_pedido` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Total_pago` decimal(12,2) NOT NULL,
  `Metodo` enum('payu','paypal') COLLATE utf8mb4_unicode_ci NOT NULL,
  `Estado` enum('pendiente','aprobado','rechazado','reembolsado') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pendiente',
  `Fecha_pago` date DEFAULT NULL,
  `referencia_pago` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `transaccion_pago` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id_pago`),
  UNIQUE KEY `referencia_wompi` (`referencia_pago`),
  KEY `idx_pago_pedido` (`id_pedido`),
  CONSTRAINT `fk_pago_pedido` FOREIGN KEY (`id_pedido`) REFERENCES `pedido` (`id_pedido`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_pago_total` CHECK ((`Total_pago` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pago`
--

LOCK TABLES `pago` WRITE;
/*!40000 ALTER TABLE `pago` DISABLE KEYS */;
INSERT INTO `pago` VALUES (1,'NVMXI86HG62806',6700.00,'payu','pendiente',NULL,'NOVATECHNVMXI86HG62806',NULL),(2,'NVMXI8JWQQ9D62',6700.00,'payu','pendiente',NULL,'NOVATECHNVMXI8JWQQ9D62',NULL),(3,'NVMXI8SYH30899',6700.00,'payu','pendiente',NULL,'NOVATECHNVMXI8SYH30899',NULL),(4,'NVMXI95Q0D00FB',24700.00,'payu','pendiente',NULL,'NOVATECHNVMXI95Q0D00FB',NULL),(5,'NVMXI9DRIL7C0B',24700.00,'payu','pendiente',NULL,'NOVATECHNVMXI9DRIL7C0B',NULL),(6,'NVMXI9KETH1D44',24700.00,'payu','pendiente',NULL,'NOVATECHNVMXI9KETH1D44',NULL),(7,'NVMXI9XECV1FAB',27200.00,'payu','pendiente',NULL,'NOVATECHNVMXI9XECV1FAB',NULL),(8,'NVMXIA7UK1EC1B',27200.00,'payu','pendiente',NULL,'NOVATECHNVMXIA7UK1EC1B',NULL),(9,'NVMXIAJGHQB83A',27200.00,'payu','pendiente',NULL,'NOVATECHNVMXIAJGHQB83A',NULL),(10,'NVMXIAXGQV97BB',27200.00,'payu','pendiente',NULL,'NOVATECHNVMXIAXGQV97BB',NULL),(11,'NVMXIB8TBP1101',27200.00,'payu','pendiente',NULL,'NOVATECHNVMXIB8TBP1101',NULL),(12,'NVMXIBCD9HF3E7',27200.00,'payu','pendiente',NULL,'NOVATECHNVMXIBCD9HF3E7',NULL),(13,'NVMXIBIYGN67E0',27200.00,'payu','pendiente',NULL,'NOVATECHNVMXIBIYGN67E0',NULL),(14,'NVMXIBNK76E3A2',27200.00,'payu','pendiente',NULL,'NOVATECHNVMXIBNK76E3A2',NULL),(15,'NVMXIBTBQKA2C2',27200.00,'payu','pendiente',NULL,'NOVATECHNVMXIBTBQKA2C2',NULL),(16,'NVMXIGNN2CF54C',45200.00,'paypal','pendiente',NULL,'NOVATECHNVMXIGNN2CF54C','96122155XL119210L'),(17,'NVMXIGQA4IAA5C',45200.00,'paypal','pendiente',NULL,'NOVATECHNVMXIGQA4IAA5C','35570546HV780434R'),(18,'NVMXIGT8P9CAD0',45200.00,'paypal','pendiente',NULL,'NOVATECHNVMXIGT8P9CAD0','8TS84541VG646982K'),(19,'NVMXIGTUGMDDC6',45200.00,'paypal','pendiente',NULL,'NOVATECHNVMXIGTUGMDDC6','7UW34279E00376844'),(20,'NVMXIGWOOX29EB',9200.00,'paypal','pendiente',NULL,'NOVATECHNVMXIGWOOX29EB','63X57752RX933543J'),(21,'NVMXIH38DA3420',9200.00,'paypal','pendiente',NULL,'NOVATECHNVMXIH38DA3420','3R6663538S634071Y'),(22,'NVMXIH5KRN6ABC',9200.00,'paypal','pendiente',NULL,'NOVATECHNVMXIH5KRN6ABC','78U26393S4911561K'),(23,'NVMXIHNSPVCB56',45200.00,'paypal','pendiente',NULL,'NOVATECHNVMXIHNSPVCB56','65538200YG224043M'),(24,'NVMXIHUFV2BCAC',45200.00,'paypal','aprobado','2026-12-11','NOVATECHNVMXIHUFV2BCAC','1UL31577VW6705730'),(25,'NVMXIJ46SQC3ED',350000.00,'paypal','aprobado','2026-12-11','NOVATECHNVMXIJ46SQC3ED','0J7172253T674091J'),(26,'NVMXJ5AZZDF4B6',6700.00,'paypal','aprobado','2026-12-11','NOVATECHNVMXJ5AZZDF4B6','4SL29783YM4290325'),(27,'NVMXJ9779XDF7B',24700.00,'paypal','aprobado','2026-12-11','NOVATECHNVMXJ9779XDF7B','33K22543DE6796542'),(28,'NVMXJDVK4W7DCE',6700.00,'paypal','aprobado','2026-12-11','NOVATECHNVMXJDVK4W7DCE','98082708S7108121T'),(29,'NVMXJEVWGT662B',83000.00,'paypal','aprobado','2026-12-11','NOVATECHNVMXJEVWGT662B','0Y795131C29429420');
/*!40000 ALTER TABLE `pago` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedido`
--

DROP TABLE IF EXISTS `pedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedido` (
  `id_pedido` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `id_ssn` bigint unsigned NOT NULL,
  `id_direccion` int NOT NULL,
  `fecha_creacion` date NOT NULL,
  `estado_pedido` enum('pendiente','pagado','enviado','entregado','cancelado') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pendiente',
  `observaciones` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id_pedido`),
  KEY `idx_pedido_usuario` (`id_ssn`),
  KEY `idx_pedido_direccion` (`id_direccion`),
  CONSTRAINT `fk_pedido_direccion` FOREIGN KEY (`id_direccion`) REFERENCES `direccion` (`id_direccion`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_pedido_usuario` FOREIGN KEY (`id_ssn`) REFERENCES `usuario` (`id_ssn`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedido`
--

LOCK TABLES `pedido` WRITE;
/*!40000 ALTER TABLE `pedido` DISABLE KEYS */;
INSERT INTO `pedido` VALUES ('NVMXI86HG62806',1016577856,8,'2026-12-11','pendiente',NULL),('NVMXI8JWQQ9D62',1016577856,8,'2026-12-11','pendiente',NULL),('NVMXI8SYH30899',1016577856,8,'2026-12-11','pendiente',NULL),('NVMXI95Q0D00FB',1016577856,8,'2026-12-11','pendiente',NULL),('NVMXI9DRIL7C0B',1016577856,8,'2026-12-11','pendiente',NULL),('NVMXI9KETH1D44',1016577856,8,'2026-12-11','pendiente',NULL),('NVMXI9XECV1FAB',1016577856,8,'2026-12-11','pendiente',NULL),('NVMXIA7UK1EC1B',1016577856,8,'2026-12-11','pendiente',NULL),('NVMXIAJGHQB83A',1016577856,8,'2026-12-11','pendiente',NULL),('NVMXIAXGQV97BB',1016577856,8,'2026-12-11','pendiente',NULL),('NVMXIB8TBP1101',1016577856,8,'2026-12-11','pendiente',NULL),('NVMXIBCD9HF3E7',1016577856,8,'2026-12-11','pendiente',NULL),('NVMXIBIYGN67E0',1016577856,8,'2026-12-11','pendiente',NULL),('NVMXIBNK76E3A2',1016577856,8,'2026-12-11','pendiente',NULL),('NVMXIBTBQKA2C2',1016577856,8,'2026-12-11','pendiente',NULL),('NVMXIGNN2CF54C',1016577856,8,'2026-12-11','pendiente',NULL),('NVMXIGQA4IAA5C',1016577856,8,'2026-12-11','pendiente',NULL),('NVMXIGT8P9CAD0',1016577856,8,'2026-12-11','pendiente',NULL),('NVMXIGTUGMDDC6',1016577856,8,'2026-12-11','pendiente',NULL),('NVMXIGWOOX29EB',80160297,9,'2026-12-11','pendiente',NULL),('NVMXIH38DA3420',80160297,9,'2026-12-11','pendiente',NULL),('NVMXIH5KRN6ABC',80160297,9,'2026-12-11','pendiente',NULL),('NVMXIHNSPVCB56',1016577856,8,'2026-12-11','pendiente',NULL),('NVMXIHUFV2BCAC',1016577856,8,'2026-12-11','pagado',NULL),('NVMXIJ46SQC3ED',1016577856,8,'2026-12-11','pagado',NULL),('NVMXJ5AZZDF4B6',1073502836,10,'2026-12-11','pagado',NULL),('NVMXJ9779XDF7B',103967854,11,'2026-12-11','pagado',NULL),('NVMXJDVK4W7DCE',103967854,11,'2026-12-11','pagado',NULL),('NVMXJEVWGT662B',1016577856,8,'2026-12-11','pagado',NULL);
/*!40000 ALTER TABLE `pedido` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedido_producto`
--

DROP TABLE IF EXISTS `pedido_producto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedido_producto` (
  `id_pedido` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `id_producto` int NOT NULL,
  `cantidad` int NOT NULL,
  `precio_unitario` decimal(12,2) NOT NULL,
  PRIMARY KEY (`id_pedido`,`id_producto`),
  KEY `idx_pp_producto` (`id_producto`),
  CONSTRAINT `fk_pp_pedido` FOREIGN KEY (`id_pedido`) REFERENCES `pedido` (`id_pedido`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_pp_producto` FOREIGN KEY (`id_producto`) REFERENCES `producto` (`id_producto`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_pp_cantidad` CHECK ((`cantidad` > 0)),
  CONSTRAINT `chk_pp_precio` CHECK ((`precio_unitario` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedido_producto`
--

LOCK TABLES `pedido_producto` WRITE;
/*!40000 ALTER TABLE `pedido_producto` DISABLE KEYS */;
INSERT INTO `pedido_producto` VALUES ('NVMXI86HG62806',3,1,2500.00),('NVMXI86HG62806',4,1,4200.00),('NVMXI8JWQQ9D62',3,1,2500.00),('NVMXI8JWQQ9D62',4,1,4200.00),('NVMXI8SYH30899',3,1,2500.00),('NVMXI8SYH30899',4,1,4200.00),('NVMXI95Q0D00FB',2,1,18000.00),('NVMXI95Q0D00FB',3,1,2500.00),('NVMXI95Q0D00FB',4,1,4200.00),('NVMXI9DRIL7C0B',2,1,18000.00),('NVMXI9DRIL7C0B',3,1,2500.00),('NVMXI9DRIL7C0B',4,1,4200.00),('NVMXI9KETH1D44',2,1,18000.00),('NVMXI9KETH1D44',3,1,2500.00),('NVMXI9KETH1D44',4,1,4200.00),('NVMXI9XECV1FAB',2,1,18000.00),('NVMXI9XECV1FAB',3,2,2500.00),('NVMXI9XECV1FAB',4,1,4200.00),('NVMXIA7UK1EC1B',2,1,18000.00),('NVMXIA7UK1EC1B',3,2,2500.00),('NVMXIA7UK1EC1B',4,1,4200.00),('NVMXIAJGHQB83A',2,1,18000.00),('NVMXIAJGHQB83A',3,2,2500.00),('NVMXIAJGHQB83A',4,1,4200.00),('NVMXIAXGQV97BB',2,1,18000.00),('NVMXIAXGQV97BB',3,2,2500.00),('NVMXIAXGQV97BB',4,1,4200.00),('NVMXIB8TBP1101',2,1,18000.00),('NVMXIB8TBP1101',3,2,2500.00),('NVMXIB8TBP1101',4,1,4200.00),('NVMXIBCD9HF3E7',2,1,18000.00),('NVMXIBCD9HF3E7',3,2,2500.00),('NVMXIBCD9HF3E7',4,1,4200.00),('NVMXIBIYGN67E0',2,1,18000.00),('NVMXIBIYGN67E0',3,2,2500.00),('NVMXIBIYGN67E0',4,1,4200.00),('NVMXIBNK76E3A2',2,1,18000.00),('NVMXIBNK76E3A2',3,2,2500.00),('NVMXIBNK76E3A2',4,1,4200.00),('NVMXIBTBQKA2C2',2,1,18000.00),('NVMXIBTBQKA2C2',3,2,2500.00),('NVMXIBTBQKA2C2',4,1,4200.00),('NVMXIGNN2CF54C',2,2,18000.00),('NVMXIGNN2CF54C',3,2,2500.00),('NVMXIGNN2CF54C',4,1,4200.00),('NVMXIGQA4IAA5C',2,2,18000.00),('NVMXIGQA4IAA5C',3,2,2500.00),('NVMXIGQA4IAA5C',4,1,4200.00),('NVMXIGT8P9CAD0',2,2,18000.00),('NVMXIGT8P9CAD0',3,2,2500.00),('NVMXIGT8P9CAD0',4,1,4200.00),('NVMXIGTUGMDDC6',2,2,18000.00),('NVMXIGTUGMDDC6',3,2,2500.00),('NVMXIGTUGMDDC6',4,1,4200.00),('NVMXIGWOOX29EB',3,2,2500.00),('NVMXIGWOOX29EB',4,1,4200.00),('NVMXIH38DA3420',3,2,2500.00),('NVMXIH38DA3420',4,1,4200.00),('NVMXIH5KRN6ABC',3,2,2500.00),('NVMXIH5KRN6ABC',4,1,4200.00),('NVMXIHNSPVCB56',2,2,18000.00),('NVMXIHNSPVCB56',3,2,2500.00),('NVMXIHNSPVCB56',4,1,4200.00),('NVMXIHUFV2BCAC',2,2,18000.00),('NVMXIHUFV2BCAC',3,2,2500.00),('NVMXIHUFV2BCAC',4,1,4200.00),('NVMXIJ46SQC3ED',11,1,350000.00),('NVMXJ5AZZDF4B6',3,1,2500.00),('NVMXJ5AZZDF4B6',4,1,4200.00),('NVMXJ9779XDF7B',2,1,18000.00),('NVMXJ9779XDF7B',3,1,2500.00),('NVMXJ9779XDF7B',4,1,4200.00),('NVMXJDVK4W7DCE',3,1,2500.00),('NVMXJDVK4W7DCE',4,1,4200.00),('NVMXJEVWGT662B',6,1,45000.00),('NVMXJEVWGT662B',7,1,38000.00);
/*!40000 ALTER TABLE `pedido_producto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `producto`
--

DROP TABLE IF EXISTS `producto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `producto` (
  `id_producto` int NOT NULL AUTO_INCREMENT,
  `Nommbre` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Precio` decimal(12,2) NOT NULL,
  `stock` int NOT NULL DEFAULT '0',
  `Descripcion` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `estado` enum('activo','inactivo') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'activo',
  `imagen` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id_producto`),
  CONSTRAINT `chk_producto_precio` CHECK ((`Precio` >= 0)),
  CONSTRAINT `chk_producto_stock` CHECK ((`stock` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `producto`
--

LOCK TABLES `producto` WRITE;
/*!40000 ALTER TABLE `producto` DISABLE KEYS */;
INSERT INTO `producto` VALUES (1,'Cemento Gris',32000.00,100,'Bulto de cemento gris de alta resistencia','activo','/uploads/productos/6da3d34cfa92e33413e18532a5680583.jpg'),(2,'Arena Fina',18000.00,117,'Arena fina para mezclas y acabados','activo','/uploads/productos/c29cf35d74bbb5d1341d8c7e908a341c.webp'),(3,'Ladrillo Rojo',2500.00,495,'Ladrillo tradicional para construccion','activo','/uploads/productos/7b3a30bc2eeaf9953ecf00709ad35121.jpg'),(4,'Bloque Concreto',4200.00,346,'Bloque de concreto para muros','activo','/uploads/productos/1cbf327e744de57a25bb61a0984e434b.jpg'),(5,'Varilla 3/8',28000.00,100,'Varilla corrugada de acero de 6 metros','activo','/uploads/productos/c9958a8208b5b8cbcafe307abb9df523.jpg'),(6,'Pala Punta Acero',45000.00,34,'Pala metalica con mango de madera','activo','/uploads/productos/c0c394699bc711ff3be8586773d09d43.jpg'),(7,'Martillo Acero',38000.00,44,'Martillo de acero para trabajos de construccion','activo','/uploads/productos/ed5ec117a14f644fefa86bf91716c372.jpg'),(8,'Taladro Electrico',185000.00,20,'Taladro electrico de uso profesional','activo','/uploads/productos/320be8525a80f996e99d93a357c474b1.jpg'),(9,'Pintura Blanca',75000.00,30,'Galon de pintura blanca para interiores','activo','/uploads/productos/074439c310c5ad9ebc7e3cfecccdcf16.jpg'),(10,'Guantes Trabajo',15000.00,90,'Guantes resistentes para trabajos de construccion','activo','/uploads/productos/a98b71a029907cb7504414d10a7b309b.jpg'),(11,'Cerretilla De Construccion',350000.00,9,'Carretilla manual de carga con una sola rueda delantera, un cajón o platón.','activo','/uploads/productos/ea6b3ee80333cc0d89ea588fbb8e4688.jpg');
/*!40000 ALTER TABLE `producto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario`
--

DROP TABLE IF EXISTS `usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario` (
  `id_ssn` bigint unsigned NOT NULL,
  `nombre` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `contrasenas` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado` enum('activo','inactivo','bloqueado') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'activo',
  `fecha_registro` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `rol` enum('cliente','admin') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'cliente',
  PRIMARY KEY (`id_ssn`),
  UNIQUE KEY `uq_usuario_email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario`
--

LOCK TABLES `usuario` WRITE;
/*!40000 ALTER TABLE `usuario` DISABLE KEYS */;
INSERT INTO `usuario` VALUES (123,'dvdvdvdv','vdvdvdv','$2b$10$EhDf9RNIaEALI3/Ey40poun0R5IgrQ/y8f0cXRopQHOKOqL3TN8jS','activo','2026-11-12 23:17:10','cliente'),(12344,'kdmkdnks','ola@gmail.com','$2b$10$mp1bBoCGEmDfnPClgtN3j.LNOYlik0KXigCJR8EyExuW/jpBbyAX.','activo','2026-11-12 23:22:21','cliente'),(1234566,'polla','olaa@gmail.com','$2b$10$8gJn6XdmJRY3etIZuQRs.OQCRajxZb2qwuZsMQxV/KjrFgLQ1tIY.','activo','2026-11-12 23:26:58','cliente'),(31376391,'Nestor Castro','nestor@gmail.com','$2y$10$IbGubT7sFgn.Ih4WTF5jverLu0/VX6ZIXrFRIi1K1bAh3GvXmuguy','activo','2026-09-18 19:44:08','cliente'),(41376391,'Ana Celmira','anacel@gmail.com','$2y$10$gzQ3Gq8muv6S.hLlvt0O8u7hAt7OODXMCaXfGMjwkmG19STF5a2fS','activo','2026-09-18 18:38:25','cliente'),(80160297,'Victor manuel','manuel@gmail.com','$2b$10$dd7.R.QGeX/SgQ4hkm3YKuhRqkN0BCbgCUyO4zTXAttKuRnPvlDo2','activo','2026-12-09 17:18:45','cliente'),(103967854,'Maya','maya@gmail.com','$2b$10$QQzCcYsmBFLK4eFfm9W5g.eL7sR12FSyFatlR6F8vZAnhUsSJzBbm','activo','2026-12-11 17:16:52','cliente'),(123445678,'kxscsc','knkncks','$2b$10$EhIzx3XQSV8FClL.AQh.Lex.BgHYRss/NPkxhyvTgXnAxmMZdvf1G','activo','2026-11-12 23:16:19','cliente'),(123455678,'Kilyan Mbappe','mbppe@gmail.com','$2b$10$5xW.IdXnChJPcHCLTGZmAOJ8.RbuNVluHcpv24OMBz.YXJq/Ul3oy','activo','2026-11-12 22:45:57','cliente'),(123456678,'Lamin Yamal','barca@gmail.com','$2b$10$Ug.MdEhoC9kcE1jcbel0VeYcIRrR73vG0YeItztP12edXUdaJ2iH6','activo','2026-11-12 23:06:11','cliente'),(123456778,'dcdc','ola','$2b$10$3OpDYdHdPE6zjmariUkeGOQ97MoldM81PUuceG7yyWfD4GbvN3hf.','activo','2026-11-12 23:12:27','cliente'),(1016021348,'salsero pizza','slasas@gmail.com','$2b$10$WBmBjAblmFf.V6HzWvYnv.8NKkNKiqUtlwXhC9/QupBjCUHXfCbPC','activo','2026-11-13 16:52:22','cliente'),(1016577856,'nicoloco','nicoperra@gmail.com','$2b$10$9Tx1T/ussohyUzTEoUXiROorpoJv/b8DkRO3Zmi40vVSMpAmMBV0q','activo','2026-12-07 00:17:00','cliente'),(1016952650,'juan garzon','garzon@gmail.com','$2b$10$HdlEqATrlC3CqJ7LC9UkGuMD1f4l8AQaRJndecRzzMX1q1keoHQ/y','activo','2026-11-13 15:50:00','cliente'),(1034662775,'Ana victoria','anavi@gmail.com','$2b$10$BehsSk1y5MRzh6WiYJNXp.ANp.8PFYYEloqi1t3MU1sQ2lM3W6vp6','activo','2026-11-13 03:25:51','cliente'),(1073235401,'Cristian Fajardo','crisca@gmail.com','$2y$10$5iYsxxgPzxvx8G0WuHNt8.7Gwhomz3Cpn0.aEM0iINQx8lrSqxHfq','activo','2026-09-18 19:39:12','cliente'),(1073235404,'Juan Manuel Muñoz Castro','jm7069787@gmail.com','$2b$10$zpoGW3mT9sN2SWUJXMoOyuyJ7waky5rP2MgVCi8.K3ejPc0k.hLZ6','activo','2026-12-07 01:59:24','admin'),(1073235405,'Gaby Castro','gaby@gmail.com','$2y$10$HzO8y3Acwi1YsNkPeAMhpeddMPEChFgtI9/wwtKb2Fk4FBjV9VA.q','activo','2026-09-18 18:46:08','cliente'),(1073235406,'Juan Manuel Garzon Cuervo','jm7069788@gmail.com','$2b$10$qw0AfypKJJs1v5z2emI8ROiEl3RL1x9s85VWrzmRrlH4hgXXT8/wm','activo','2026-11-13 16:57:22','cliente'),(1073502836,'Pancho Panchet','pancho@gmail.com','$2b$10$GEAU1h.fCQn2J2UBOR33DeKa7/WsVwVJOn1fdYY/J1/WSUaHq5xVS','activo','2026-12-11 15:31:39','cliente'),(1073502837,'Alexandra Castro','n.alexa.castro@gmail.com','$2y$10$oa5S2gaWxJ6ON','activo','2026-09-18 17:37:54','cliente');
/*!40000 ALTER TABLE `usuario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `vista_pedido_total`
--

DROP TABLE IF EXISTS `vista_pedido_total`;
/*!50001 DROP VIEW IF EXISTS `vista_pedido_total`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vista_pedido_total` AS SELECT 
 1 AS `id_pedido`,
 1 AS `id_ssn`,
 1 AS `estado_pedido`,
 1 AS `total_pedido`*/;
SET character_set_client = @saved_cs_client;

--
-- Dumping routines for database 'defaultdb'
--

--
-- Final view structure for view `vista_pedido_total`
--

/*!50001 DROP VIEW IF EXISTS `vista_pedido_total`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`avnadmin`@`%` SQL SECURITY DEFINER */
/*!50001 VIEW `vista_pedido_total` AS select `p`.`id_pedido` AS `id_pedido`,`p`.`id_ssn` AS `id_ssn`,`p`.`estado_pedido` AS `estado_pedido`,sum((`pp`.`cantidad` * `pp`.`precio_unitario`)) AS `total_pedido` from (`pedido` `p` join `pedido_producto` `pp` on((`pp`.`id_pedido` = `p`.`id_pedido`))) group by `p`.`id_pedido`,`p`.`id_ssn`,`p`.`estado_pedido` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
SET @@SESSION.SQL_LOG_BIN = @MYSQLDUMP_TEMP_LOG_BIN;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-16 15:11:32
