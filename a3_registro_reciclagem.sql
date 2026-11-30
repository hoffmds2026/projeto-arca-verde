-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: a3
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
-- Table structure for table `registro_reciclagem`
--

DROP TABLE IF EXISTS `registro_reciclagem`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `registro_reciclagem` (
  `id` int NOT NULL AUTO_INCREMENT,
  `id_jogador` int DEFAULT NULL,
  `id_ecoponto` int DEFAULT NULL,
  `data_registro` datetime DEFAULT CURRENT_TIMESTAMP,
  `xp_ganho` int DEFAULT NULL,
  `id_material` int DEFAULT NULL,
  `peso_kg` decimal(5,2) DEFAULT '0.50',
  PRIMARY KEY (`id`),
  KEY `id_jogador` (`id_jogador`),
  KEY `id_ecoponto` (`id_ecoponto`),
  KEY `fk_material` (`id_material`),
  CONSTRAINT `fk_material` FOREIGN KEY (`id_material`) REFERENCES `categoria_material` (`id`),
  CONSTRAINT `registro_reciclagem_ibfk_1` FOREIGN KEY (`id_jogador`) REFERENCES `jogador` (`id`),
  CONSTRAINT `registro_reciclagem_ibfk_2` FOREIGN KEY (`id_ecoponto`) REFERENCES `ecoponto` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `registro_reciclagem`
--

LOCK TABLES `registro_reciclagem` WRITE;
/*!40000 ALTER TABLE `registro_reciclagem` DISABLE KEYS */;
INSERT INTO `registro_reciclagem` VALUES (1,1,1,'2026-09-23 19:33:21',50,NULL,0.50),(2,1,1,'2026-09-23 19:34:35',50,NULL,0.50),(6,1,1,'2026-09-24 18:01:21',50,NULL,0.50),(11,1,1,'2026-10-19 21:36:54',50,NULL,0.50),(12,1,1,'2026-10-21 16:51:21',50,1,0.50);
/*!40000 ALTER TABLE `registro_reciclagem` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-10-21 17:02:06
