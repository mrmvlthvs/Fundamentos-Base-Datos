-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: abarrotes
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
-- Table structure for table `cliente`
--

DROP TABLE IF EXISTS `cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cliente` (
  `id_cliente` int NOT NULL,
  `nombrecliente` varchar(100) NOT NULL,
  `calle` varchar(120) NOT NULL,
  `codigo_postal` varchar(10) NOT NULL,
  PRIMARY KEY (`id_cliente`),
  KEY `codigo_postal` (`codigo_postal`),
  CONSTRAINT `cliente_ibfk_1` FOREIGN KEY (`codigo_postal`) REFERENCES `codigo_postal` (`codigo_postal`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cliente`
--

LOCK TABLES `cliente` WRITE;
/*!40000 ALTER TABLE `cliente` DISABLE KEYS */;
INSERT INTO `cliente` VALUES (1,'Ana Martínez','Av. López Mateos 105','37000'),(2,'Luis Hernández','Blvd. Campestre 420','37150'),(3,'Pedro Ramírez','Calle Alonso 18','36000'),(4,'Mariana Gómez','Blvd. Adolfo López Mateos 810','38000'),(5,'Carlos López','Av. Guerrero 250','36500');
/*!40000 ALTER TABLE `cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `codigo_postal`
--

DROP TABLE IF EXISTS `codigo_postal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `codigo_postal` (
  `codigo_postal` varchar(10) NOT NULL,
  `ciudad` varchar(60) NOT NULL,
  `estado` varchar(60) NOT NULL,
  PRIMARY KEY (`codigo_postal`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `codigo_postal`
--

LOCK TABLES `codigo_postal` WRITE;
/*!40000 ALTER TABLE `codigo_postal` DISABLE KEYS */;
INSERT INTO `codigo_postal` VALUES ('36000','Guanajuato','Guanajuato'),('36500','Irapuato','Guanajuato'),('37000','León','Guanajuato'),('37150','León','Guanajuato'),('38000','Celaya','Guanajuato');
/*!40000 ALTER TABLE `codigo_postal` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `compra`
--

DROP TABLE IF EXISTS `compra`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `compra` (
  `clavecompra` varchar(15) NOT NULL,
  `claveproveedor` varchar(15) NOT NULL,
  `fechacompra` date NOT NULL,
  PRIMARY KEY (`clavecompra`),
  KEY `claveproveedor` (`claveproveedor`),
  CONSTRAINT `compra_ibfk_1` FOREIGN KEY (`claveproveedor`) REFERENCES `proveedor` (`claveproveedor`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `compra`
--

LOCK TABLES `compra` WRITE;
/*!40000 ALTER TABLE `compra` DISABLE KEYS */;
INSERT INTO `compra` VALUES ('CMP-01','PROV-02','2026-11-10'),('CMP-02','PROV-01','2026-11-12'),('CMP-03','PROV-03','2026-11-15'),('CMP-04','PROV-04','2026-11-18'),('CMP-05','PROV-05','2026-11-20');
/*!40000 ALTER TABLE `compra` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `correo_cliente`
--

DROP TABLE IF EXISTS `correo_cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `correo_cliente` (
  `id_cor_cli` int NOT NULL,
  `id_cliente` int NOT NULL,
  `correo` varchar(100) NOT NULL,
  PRIMARY KEY (`id_cor_cli`),
  UNIQUE KEY `correo` (`correo`),
  KEY `id_cliente` (`id_cliente`),
  CONSTRAINT `correo_cliente_ibfk_1` FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`id_cliente`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `correo_cliente`
--

LOCK TABLES `correo_cliente` WRITE;
/*!40000 ALTER TABLE `correo_cliente` DISABLE KEYS */;
INSERT INTO `correo_cliente` VALUES (1,1,'ana.martinez@email.com'),(2,2,'luis.hernandez@email.com'),(3,3,'pedro.ramirez@email.com'),(4,4,'mariana.gomez@email.com'),(5,5,'carlos.lopez@email.com');
/*!40000 ALTER TABLE `correo_cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `correo_proveedor`
--

DROP TABLE IF EXISTS `correo_proveedor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `correo_proveedor` (
  `id_cor_prov` int NOT NULL,
  `claveproveedor` varchar(15) NOT NULL,
  `correo` varchar(100) NOT NULL,
  PRIMARY KEY (`id_cor_prov`),
  UNIQUE KEY `correo` (`correo`),
  KEY `claveproveedor` (`claveproveedor`),
  CONSTRAINT `correo_proveedor_ibfk_1` FOREIGN KEY (`claveproveedor`) REFERENCES `proveedor` (`claveproveedor`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `correo_proveedor`
--

LOCK TABLES `correo_proveedor` WRITE;
/*!40000 ALTER TABLE `correo_proveedor` DISABLE KEYS */;
INSERT INTO `correo_proveedor` VALUES (1,'PROV-01','ventas@lamoderna.com'),(2,'PROV-02','pedidos@lacteosbajio.com'),(3,'PROV-03','contacto@refresqueranacional.com'),(4,'PROV-04','surtimiento@mayoristascentro.com'),(5,'PROV-05','atencion@limpiezabrillante.com');
/*!40000 ALTER TABLE `correo_proveedor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cuenta_acceso`
--

DROP TABLE IF EXISTS `cuenta_acceso`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cuenta_acceso` (
  `id_cuenta` int NOT NULL,
  `usuario` varchar(50) NOT NULL,
  `contrasena` varchar(100) NOT NULL,
  `perfil` varchar(30) DEFAULT 'Cliente',
  `id_cliente` int NOT NULL,
  PRIMARY KEY (`id_cuenta`),
  UNIQUE KEY `usuario` (`usuario`),
  KEY `id_cliente` (`id_cliente`),
  CONSTRAINT `cuenta_acceso_ibfk_1` FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`id_cliente`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cuenta_acceso`
--

LOCK TABLES `cuenta_acceso` WRITE;
/*!40000 ALTER TABLE `cuenta_acceso` DISABLE KEYS */;
INSERT INTO `cuenta_acceso` VALUES (1,'amartinez','pass123','Cliente',1),(2,'lhernandez','pass456','Cliente VIP',2),(3,'pramirez','pass789','Cliente',3),(4,'mgomez','pass012','Cliente',4),(5,'clopez','pass345','Cliente',5);
/*!40000 ALTER TABLE `cuenta_acceso` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_compra`
--

DROP TABLE IF EXISTS `detalle_compra`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_compra` (
  `clavecompra` varchar(15) NOT NULL,
  `claveproducto` varchar(15) NOT NULL,
  `cantidad` int NOT NULL,
  `costocompra_unitario` decimal(10,2) NOT NULL,
  PRIMARY KEY (`clavecompra`,`claveproducto`),
  KEY `claveproducto` (`claveproducto`),
  CONSTRAINT `detalle_compra_ibfk_1` FOREIGN KEY (`clavecompra`) REFERENCES `compra` (`clavecompra`),
  CONSTRAINT `detalle_compra_ibfk_2` FOREIGN KEY (`claveproducto`) REFERENCES `producto` (`claveproducto`),
  CONSTRAINT `detalle_compra_chk_1` CHECK ((`cantidad` > 0)),
  CONSTRAINT `detalle_compra_chk_2` CHECK ((`costocompra_unitario` > 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_compra`
--

LOCK TABLES `detalle_compra` WRITE;
/*!40000 ALTER TABLE `detalle_compra` DISABLE KEYS */;
INSERT INTO `detalle_compra` VALUES ('CMP-01','PROD-01',120,19.50),('CMP-02','PROD-02',200,7.20),('CMP-03','PROD-03',150,12.80),('CMP-04','PROD-04',80,31.00),('CMP-05','PROD-05',95,10.50);
/*!40000 ALTER TABLE `detalle_compra` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_venta`
--

DROP TABLE IF EXISTS `detalle_venta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_venta` (
  `claveventa` varchar(15) NOT NULL,
  `claveproducto` varchar(15) NOT NULL,
  `cantidad` int NOT NULL,
  PRIMARY KEY (`claveventa`,`claveproducto`),
  KEY `claveproducto` (`claveproducto`),
  CONSTRAINT `detalle_venta_ibfk_1` FOREIGN KEY (`claveventa`) REFERENCES `venta` (`claveventa`),
  CONSTRAINT `detalle_venta_ibfk_2` FOREIGN KEY (`claveproducto`) REFERENCES `producto` (`claveproducto`),
  CONSTRAINT `detalle_venta_chk_1` CHECK ((`cantidad` > 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_venta`
--

LOCK TABLES `detalle_venta` WRITE;
/*!40000 ALTER TABLE `detalle_venta` DISABLE KEYS */;
INSERT INTO `detalle_venta` VALUES ('VTA-01','PROD-01',4),('VTA-01','PROD-02',5),('VTA-02','PROD-04',2),('VTA-03','PROD-03',6),('VTA-04','PROD-05',3);
/*!40000 ALTER TABLE `detalle_venta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lote`
--

DROP TABLE IF EXISTS `lote`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lote` (
  `clavelote` varchar(20) NOT NULL,
  `claveproducto` varchar(15) NOT NULL,
  `cantidad_lote` int NOT NULL,
  `unidaddeventa` varchar(30) NOT NULL,
  `caducidad` date DEFAULT NULL,
  PRIMARY KEY (`clavelote`),
  KEY `claveproducto` (`claveproducto`),
  CONSTRAINT `lote_ibfk_1` FOREIGN KEY (`claveproducto`) REFERENCES `producto` (`claveproducto`),
  CONSTRAINT `lote_chk_1` CHECK ((`cantidad_lote` > 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lote`
--

LOCK TABLES `lote` WRITE;
/*!40000 ALTER TABLE `lote` DISABLE KEYS */;
INSERT INTO `lote` VALUES ('LOT-01','PROD-01',120,'Caja c/12','2026-12-20'),('LOT-02','PROD-02',200,'Caja c/20','2027-06-15'),('LOT-03','PROD-03',150,'Reja c/24','2027-03-10'),('LOT-04','PROD-04',80,'Bulto 20kg','2027-08-01'),('LOT-05','PROD-05',95,'Caja c/12',NULL);
/*!40000 ALTER TABLE `lote` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `producto`
--

DROP TABLE IF EXISTS `producto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `producto` (
  `claveproducto` varchar(15) NOT NULL,
  `nombreproducto` varchar(100) NOT NULL,
  `existencia` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`claveproducto`),
  CONSTRAINT `producto_chk_1` CHECK ((`existencia` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `producto`
--

LOCK TABLES `producto` WRITE;
/*!40000 ALTER TABLE `producto` DISABLE KEYS */;
INSERT INTO `producto` VALUES ('PROD-01','Leche Entera 1L',116),('PROD-02','Pasta Espagueti 200g',200),('PROD-03','Refresco Cola 600ml',150),('PROD-04','Frijol Flor de Mayo 1kg',80),('PROD-05','Cloro Multiusos 1L',95);
/*!40000 ALTER TABLE `producto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `proveedor`
--

DROP TABLE IF EXISTS `proveedor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `proveedor` (
  `claveproveedor` varchar(15) NOT NULL,
  `nombreproveedor` varchar(100) NOT NULL,
  PRIMARY KEY (`claveproveedor`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `proveedor`
--

LOCK TABLES `proveedor` WRITE;
/*!40000 ALTER TABLE `proveedor` DISABLE KEYS */;
INSERT INTO `proveedor` VALUES ('PROV-01','Distribuidora La Moderna'),('PROV-02','Lácteos del Bajío'),('PROV-03','Refresquera Nacional'),('PROV-04','Abarrotes Mayoristas del Centro'),('PROV-05','Limpieza Brillante S.A.');
/*!40000 ALTER TABLE `proveedor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `telefono_cliente`
--

DROP TABLE IF EXISTS `telefono_cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `telefono_cliente` (
  `id_tel_cli` int NOT NULL,
  `id_cliente` int NOT NULL,
  `telefono` varchar(20) NOT NULL,
  PRIMARY KEY (`id_tel_cli`),
  KEY `id_cliente` (`id_cliente`),
  CONSTRAINT `telefono_cliente_ibfk_1` FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`id_cliente`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `telefono_cliente`
--

LOCK TABLES `telefono_cliente` WRITE;
/*!40000 ALTER TABLE `telefono_cliente` DISABLE KEYS */;
INSERT INTO `telefono_cliente` VALUES (1,1,'4771234567'),(2,2,'4775551234'),(3,3,'4731112233'),(4,4,'4614445566'),(5,5,'4627778899');
/*!40000 ALTER TABLE `telefono_cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `telefono_proveedor`
--

DROP TABLE IF EXISTS `telefono_proveedor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `telefono_proveedor` (
  `id_tel_prov` int NOT NULL,
  `claveproveedor` varchar(15) NOT NULL,
  `telefono` varchar(20) NOT NULL,
  PRIMARY KEY (`id_tel_prov`),
  KEY `claveproveedor` (`claveproveedor`),
  CONSTRAINT `telefono_proveedor_ibfk_1` FOREIGN KEY (`claveproveedor`) REFERENCES `proveedor` (`claveproveedor`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `telefono_proveedor`
--

LOCK TABLES `telefono_proveedor` WRITE;
/*!40000 ALTER TABLE `telefono_proveedor` DISABLE KEYS */;
INSERT INTO `telefono_proveedor` VALUES (1,'PROV-01','4778001001'),(2,'PROV-02','4778001002'),(3,'PROV-03','4778001003'),(4,'PROV-04','4618001004'),(5,'PROV-05','4628001005');
/*!40000 ALTER TABLE `telefono_proveedor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `venta`
--

DROP TABLE IF EXISTS `venta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `venta` (
  `claveventa` varchar(15) NOT NULL,
  `id_cliente` int NOT NULL,
  `fechaventa` date NOT NULL,
  PRIMARY KEY (`claveventa`),
  KEY `id_cliente` (`id_cliente`),
  CONSTRAINT `venta_ibfk_1` FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`id_cliente`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `venta`
--

LOCK TABLES `venta` WRITE;
/*!40000 ALTER TABLE `venta` DISABLE KEYS */;
INSERT INTO `venta` VALUES ('VTA-01',1,'2026-11-25'),('VTA-02',2,'2026-11-26'),('VTA-03',1,'2026-11-28'),('VTA-04',3,'2026-11-30'),('VTA-05',4,'2026-12-01');
/*!40000 ALTER TABLE `venta` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-02 23:31:41
