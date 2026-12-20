-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: entregaprueba_db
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
-- Table structure for table `auth_group`
--

DROP TABLE IF EXISTS `auth_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group`
--

LOCK TABLES `auth_group` WRITE;
/*!40000 ALTER TABLE `auth_group` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_group_permissions`
--

DROP TABLE IF EXISTS `auth_group_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `group_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group_permissions`
--

LOCK TABLES `auth_group_permissions` WRITE;
/*!40000 ALTER TABLE `auth_group_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_permission`
--

DROP TABLE IF EXISTS `auth_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_permission` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_permission`
--

LOCK TABLES `auth_permission` WRITE;
/*!40000 ALTER TABLE `auth_permission` DISABLE KEYS */;
INSERT INTO `auth_permission` VALUES (1,'Can add log entry',1,'add_logentry'),(2,'Can change log entry',1,'change_logentry'),(3,'Can delete log entry',1,'delete_logentry'),(4,'Can view log entry',1,'view_logentry'),(5,'Can add permission',3,'add_permission'),(6,'Can change permission',3,'change_permission'),(7,'Can delete permission',3,'delete_permission'),(8,'Can view permission',3,'view_permission'),(9,'Can add group',2,'add_group'),(10,'Can change group',2,'change_group'),(11,'Can delete group',2,'delete_group'),(12,'Can view group',2,'view_group'),(13,'Can add user',4,'add_user'),(14,'Can change user',4,'change_user'),(15,'Can delete user',4,'delete_user'),(16,'Can view user',4,'view_user'),(17,'Can add content type',5,'add_contenttype'),(18,'Can change content type',5,'change_contenttype'),(19,'Can delete content type',5,'delete_contenttype'),(20,'Can view content type',5,'view_contenttype'),(21,'Can add session',6,'add_session'),(22,'Can change session',6,'change_session'),(23,'Can delete session',6,'delete_session'),(24,'Can view session',6,'view_session'),(25,'Can add orden servicio',8,'add_ordenservicio'),(26,'Can change orden servicio',8,'change_ordenservicio'),(27,'Can delete orden servicio',8,'delete_ordenservicio'),(28,'Can view orden servicio',8,'view_ordenservicio'),(29,'Can add proveedor',7,'add_proveedor'),(30,'Can change proveedor',7,'change_proveedor'),(31,'Can delete proveedor',7,'delete_proveedor'),(32,'Can view proveedor',7,'view_proveedor');
/*!40000 ALTER TABLE `auth_permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user`
--

DROP TABLE IF EXISTS `auth_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user`
--

LOCK TABLES `auth_user` WRITE;
/*!40000 ALTER TABLE `auth_user` DISABLE KEYS */;
INSERT INTO `auth_user` VALUES (1,'pbkdf2_sha256$1200000$ChQQwS2Ki1jLeNikF1gptX$UOxaqfIe4eo8OpC1ZN30iLsVYg5+d5VkuViDSU1Tan0=','2026-10-06 17:39:17.453611',1,'admin','','','asdasd@gmail.cl',1,1,'2026-10-06 17:28:34.230649'),(2,'pbkdf2_sha256$1200000$2BhekEPfgfWwnc0qfaMSlL$9UBoPyUbew38x7yvS4+4ZiOOnQZWrhgwBdAfFEgIk8o=',NULL,1,'clear','','','adsadasd@gmail.cl',1,1,'2026-10-06 17:30:01.438198');
/*!40000 ALTER TABLE `auth_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user_groups`
--

DROP TABLE IF EXISTS `auth_user_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_groups` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `group_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`),
  CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_groups`
--

LOCK TABLES `auth_user_groups` WRITE;
/*!40000 ALTER TABLE `auth_user_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user_user_permissions`
--

DROP TABLE IF EXISTS `auth_user_user_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_user_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_user_permissions`
--

LOCK TABLES `auth_user_user_permissions` WRITE;
/*!40000 ALTER TABLE `auth_user_user_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user_user_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_admin_log`
--

DROP TABLE IF EXISTS `django_admin_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_admin_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint unsigned NOT NULL,
  `change_message` longtext NOT NULL,
  `content_type_id` int DEFAULT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`),
  CONSTRAINT `django_admin_log_chk_1` CHECK ((`action_flag` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_admin_log`
--

LOCK TABLES `django_admin_log` WRITE;
/*!40000 ALTER TABLE `django_admin_log` DISABLE KEYS */;
INSERT INTO `django_admin_log` VALUES (1,'2026-10-06 17:49:48.501522','1','Sodimac (23123122)',1,'[{\"added\": {}}]',7,1),(2,'2026-10-06 17:53:29.011527','2','Comercial e Industrial Mobil Chile SpA (76.123.456-7)',1,'[{\"added\": {}}]',7,1),(3,'2026-10-06 17:54:53.283668','3','Shell Chile Distribución S.A. (96.789.123-K)',1,'[{\"added\": {}}]',7,1),(4,'2026-10-06 17:55:48.023472','4','Liqui Moly Chile Importaciones Limitada (77.456.789-1)',1,'[{\"added\": {}}]',7,1),(5,'2026-10-06 17:57:44.388859','5','Castrol Distribuidora Automotriz SpA (76.987.654-3)',1,'[{\"added\": {}}]',7,1),(6,'2026-10-06 17:58:21.606771','6','Motul Lubricantes de Alto Rendimiento Ltda (78.321.654-9)',1,'[{\"added\": {}}]',7,1),(7,'2026-10-06 17:59:13.762600','7','Brembo Chile Repuestos S.A. (76.543.210-8)',1,'[{\"added\": {}}]',7,1),(8,'2026-10-06 18:00:03.757548','8','Bosch Sistemas de Frenado SpA (96.111.222-3)',1,'[{\"added\": {}}]',7,1),(9,'2026-10-06 18:00:51.382040','9','Monroe Suspensión y Amortiguadores Ltda (77.888.999-4)',1,'[{\"added\": {}}]',7,1),(10,'2026-10-06 18:01:26.381974','10','TRW Automotive Repuestos Chile SpA (76.333.444-5)',1,'[{\"added\": {}}]',7,1),(11,'2026-10-06 18:02:02.609312','11','Kyb Suspensión Automotriz Limitada (78.555.666-7)',1,'[{\"added\": {}}]',7,1),(12,'2026-10-06 18:02:47.234253','12','Makitool Chile Comercial SpA (76.666.)',1,'[{\"added\": {}}]',7,1),(13,'2026-10-06 18:03:18.802171','13','DeWalt Industrial Tool Chile Ltda (77.111.333-2)',1,'[{\"added\": {}}]',7,1),(14,'2026-10-06 18:03:58.889743','14','Milwaukee Electric Tool Chile SpA (76.888.222-1)',1,'[{\"added\": {}}]',7,1),(15,'2026-10-06 18:04:30.548812','15','Bosch Herramientas Industriales S.A. (96.111.222-K)',1,'[{\"added\": {}}]',7,1),(16,'2026-10-06 18:05:04.279153','16','Stanley Black & Decker Chile Ltda (77.999.000-5)',1,'[{\"added\": {}}]',7,1),(17,'2026-10-06 18:05:34.236954','17','Importadora y Distribuidora de Tornillos Mamut SpA (76.444.555-6)',1,'[{\"added\": {}}]',7,1),(18,'2026-10-06 18:06:02.602975','18','Würth Chile Metalúrgica y Fijaciones Ltda (77.222.888-9)',1,'[{\"added\": {}}]',7,1),(19,'2026-10-06 18:06:33.780747','19','PerfiBolt Soluciones de Fijación SpA (76.000.111-3)',1,'[{\"added\": {}}]',7,1),(20,'2026-10-06 18:07:04.037169','20','Central de Pernos y Tornillos Ltda (78.777.888-2)',1,'[{\"added\": {}}]',7,1);
/*!40000 ALTER TABLE `django_admin_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_content_type`
--

DROP TABLE IF EXISTS `django_content_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_content_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_content_type`
--

LOCK TABLES `django_content_type` WRITE;
/*!40000 ALTER TABLE `django_content_type` DISABLE KEYS */;
INSERT INTO `django_content_type` VALUES (1,'admin','logentry'),(2,'auth','group'),(3,'auth','permission'),(4,'auth','user'),(5,'contenttypes','contenttype'),(8,'gestionRepuestosApp','ordenservicio'),(7,'gestionRepuestosApp','proveedor'),(6,'sessions','session');
/*!40000 ALTER TABLE `django_content_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_migrations`
--

DROP TABLE IF EXISTS `django_migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_migrations` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_migrations`
--

LOCK TABLES `django_migrations` WRITE;
/*!40000 ALTER TABLE `django_migrations` DISABLE KEYS */;
INSERT INTO `django_migrations` VALUES (1,'contenttypes','0001_initial','2026-10-06 17:26:15.527405'),(2,'auth','0001_initial','2026-10-06 17:26:17.921337'),(3,'admin','0001_initial','2026-10-06 17:26:18.262868'),(4,'admin','0002_logentry_remove_auto_add','2026-10-06 17:26:18.281228'),(5,'admin','0003_logentry_add_action_flag_choices','2026-10-06 17:26:18.298450'),(6,'contenttypes','0002_remove_content_type_name','2026-10-06 17:26:18.516235'),(7,'auth','0002_alter_permission_name_max_length','2026-10-06 17:26:18.642027'),(8,'auth','0003_alter_user_email_max_length','2026-10-06 17:26:18.698706'),(9,'auth','0004_alter_user_username_opts','2026-10-06 17:26:18.716116'),(10,'auth','0005_alter_user_last_login_null','2026-10-06 17:26:18.821585'),(11,'auth','0006_require_contenttypes_0002','2026-10-06 17:26:18.827664'),(12,'auth','0007_alter_validators_add_error_messages','2026-10-06 17:26:18.844346'),(13,'auth','0008_alter_user_username_max_length','2026-10-06 17:26:18.971896'),(14,'auth','0009_alter_user_last_name_max_length','2026-10-06 17:26:19.105102'),(15,'auth','0010_alter_group_name_max_length','2026-10-06 17:26:19.152538'),(16,'auth','0011_update_proxy_permissions','2026-10-06 17:26:19.172834'),(17,'auth','0012_alter_user_first_name_max_length','2026-10-06 17:26:19.295110'),(18,'sessions','0001_initial','2026-10-06 17:26:19.372787'),(19,'gestionRepuestosApp','0001_initial','2026-10-06 17:46:56.413044');
/*!40000 ALTER TABLE `django_migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_session`
--

DROP TABLE IF EXISTS `django_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_session`
--

LOCK TABLES `django_session` WRITE;
/*!40000 ALTER TABLE `django_session` DISABLE KEYS */;
INSERT INTO `django_session` VALUES ('bn2zdexb8nis0eeiekf8jnolstj492m7','.eJxVjDEOwjAMAP_iGUV1iE3bkZ03RE6dkAJKpKadEH9HlTrAene6N3jZ1uy3Fhc_K4yAcPplQaZnLLvQh5R7NVMt6zIHsyfmsM3cqsbX9Wj_BllahhGEOu56JmtTZJeURTkx4aWPzgWyFFFJVZImSwMHtCoD6RltQqGA8PkC3Yg3_A:1xE98H:j5wPpu6rRuwjuo0k2s-_r8pHZKWBWiZ_0B9ztV1XvHY','2026-10-20 17:39:17.461377');
/*!40000 ALTER TABLE `django_session` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gestionrepuestosapp_ordenservicio`
--

DROP TABLE IF EXISTS `gestionrepuestosapp_ordenservicio`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gestionrepuestosapp_ordenservicio` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `numero_orden` varchar(20) NOT NULL,
  `descripcion_falla` longtext NOT NULL,
  `tipo_servicio` varchar(50) NOT NULL,
  `fecha_ingreso` date NOT NULL,
  `fecha_estimada_entrega` date NOT NULL,
  `costo_mano_obra` decimal(10,2) NOT NULL,
  `total_estimado` decimal(10,2) NOT NULL,
  `estado` varchar(50) NOT NULL,
  `prioridad` varchar(20) NOT NULL,
  `observaciones_mecanico` longtext,
  PRIMARY KEY (`id`),
  UNIQUE KEY `numero_orden` (`numero_orden`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gestionrepuestosapp_ordenservicio`
--

LOCK TABLES `gestionrepuestosapp_ordenservicio` WRITE;
/*!40000 ALTER TABLE `gestionrepuestosapp_ordenservicio` DISABLE KEYS */;
/*!40000 ALTER TABLE `gestionrepuestosapp_ordenservicio` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gestionrepuestosapp_proveedor`
--

DROP TABLE IF EXISTS `gestionrepuestosapp_proveedor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gestionrepuestosapp_proveedor` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `razon_social` varchar(255) NOT NULL,
  `rut_empresa` varchar(20) NOT NULL,
  `contacto_nombre` varchar(150) NOT NULL,
  `correo` varchar(254) NOT NULL,
  `telefono` varchar(30) NOT NULL,
  `direccion` varchar(255) NOT NULL,
  `sitio_web` varchar(200) DEFAULT NULL,
  `rubro` varchar(50) NOT NULL,
  `plazo_entrega_dias` int NOT NULL,
  `activo` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gestionrepuestosapp_proveedor`
--

LOCK TABLES `gestionrepuestosapp_proveedor` WRITE;
/*!40000 ALTER TABLE `gestionrepuestosapp_proveedor` DISABLE KEYS */;
INSERT INTO `gestionrepuestosapp_proveedor` VALUES (1,'Sodimac','23123122','pedrojuarez','pedro@gmail.cl','123123123','11','http://127.0.0.1:8000/','Tornillería',10,1),(2,'Comercial e Industrial Mobil Chile SpA','76.123.456-7','Juan Carlos Pérez','contacto@mobilchile.cl','+56912345678','Av. La Montaña 1234, Lampa, Santiago','https://www.mobil.cl','Lubricantes',3,1),(3,'Shell Chile Distribución S.A.','96.789.123-K','María José Morales','ventas@shelllubricantes.cl','+56923456789','Av. Vitacura 2939, Las Condes, Santiago','https://www.shell.cl','Lubricantes',2,1),(4,'Liqui Moly Chile Importaciones Limitada','77.456.789-1','Andrés Sepúlveda','asepulveda@liquimoly.cl','+56934567890','Av. Américo Vespucio Norte 1500, Pudahuel','https://www.liquimoly.cl','Lubricantes',4,1),(5,'Castrol Distribuidora Automotriz SpA','76.987.654-3','Camila Figueroa','pedidos@castrolchile.cl','+56945678901','Calle Industriales 450, Maipú, Santiago','https://www.castrol.com/es_cl','Lubricantes',2,1),(6,'Motul Lubricantes de Alto Rendimiento Ltda','78.321.654-9','Roberto Araya','raraya@motulchile.cl','+56956789012','Av. Grecia 7890, Peñalolén, Santiago','https://www.motul.com','Lubricantes',5,1),(7,'Brembo Chile Repuestos S.A.','76.543.210-8','Gonzalo Tapia','ventas@brembo.cl','+56967890123','Av. Matta 890, Santiago Centro','https://www.brembo.com','Frenos y suspensión',3,1),(8,'Bosch Sistemas de Frenado SpA','96.111.222-3','Patricia Gómez','contacto.frenos@bosch.cl','+56978901234','Av. Providencia 1200, Providencia, Santiago','https://www.bosch-automotive.com','Frenos y suspensión',2,1),(9,'Monroe Suspensión y Amortiguadores Ltda','77.888.999-4','Diego Valenzuela','dvalenzuela@monroe.cl','+56989012345','Av. Vicuña Mackenna 3400, San Joaquín','https://www.monroe.com','Frenos y suspensión',4,1),(10,'TRW Automotive Repuestos Chile SpA','76.333.444-5','Natalia Rojas','nrojas@trwauto.cl','+56990123456','Calle Los Cerros 230, Quilicura, Santiago','https://www.trwaftermarket.com','Frenos y suspensión',5,1),(11,'Kyb Suspensión Automotriz Limitada','78.555.666-7','Felipe Castro','fcastro@kybchile.cl','+56901234567','Av. 10 de Julio 456, Santiago Centro','https://www.kyb.com','Frenos y suspensión',2,1),(12,'Makitool Chile Comercial SpA','76.666.','Esteban Muñoz','emunoz@makitool.cl','+56911223344','Av. Marathon 2800, Macul, Santiago','https://www.makita.cl','Herramientas eléctricas',2,1),(13,'DeWalt Industrial Tool Chile Ltda','77.111.333-2','Sofia Henríquez','ventas@dewaltchile.cl','+56922334455','Av. El Salto 4000, Huechuraba, Santiago','https://www.dewalt.cl','Herramientas eléctricas',3,1),(14,'Milwaukee Electric Tool Chile SpA','76.888.222-1','Ignacio Palma','ipalma@milwaukeetool.cl','56933445566','Av. Pedro de Valdivia 1900, Ñuñoa, Santiago','https://www.milwaukeetool.cl','Herramientas eléctricas',4,1),(15,'Bosch Herramientas Industriales S.A.','96.111.222-K','Claudia Vera','cvera@boschherramientas.cl','+56944556677','Av. Presidente Riesco 5335, Las Condes','https://www.bosch-pt.cl','Herramientas eléctricas',2,1),(16,'Stanley Black & Decker Chile Ltda','77.999.000-5','Rodrigo Soto','rsoto@stanleytools.cl','+56955667788','Av. Los Pajaritos 3100, Maipú, Santiago','https://www.stanleytools.cl','Herramientas eléctricas',3,1),(17,'Importadora y Distribuidora de Tornillos Mamut SpA','76.444.555-6','Manuel Navarrete','contacto@tornillosmamut.cl','+56966778899','Av. San Martín 150, San Bernardo, Santiago','https://www.tornillosmamut.cl','Tornillería',2,1),(18,'Würth Chile Metalúrgica y Fijaciones Ltda','77.222.888-9','Daniela Olivares','dolivares@wurth.cl','+56977889900','Camino Melipilla 9800, Maipú, Santiago','https://www.wurth.cl','Tornillería',1,1),(19,'PerfiBolt Soluciones de Fijación SpA','76.000.111-3','Cristián Bravo','cbravo@perfibolt.cl','+56988990011','Av. Santa Rosa 4500, San Joaquín, Santiago','https://www.perfibolt.cl','Tornillería',3,1),(20,'Central de Pernos y Tornillos Ltda','78.777.888-2','Francisca Riquelme','riquelme@centralpernos.cl','+56999001122','Calle Franklin 1020, Santiago Centro','https://www.centralpernos.cl','Tornillería',2,1);
/*!40000 ALTER TABLE `gestionrepuestosapp_proveedor` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;


INSERT INTO gestionrepuestosapp_ordenservicio 
(numero_orden, descripcion_falla, tipo_servicio, fecha_ingreso, fecha_estimada_entrega, costo_mano_obra, total_estimado, estado, prioridad, observaciones_mecanico)
VALUES
('OT-1001', 'Cambio de aceite, filtros y revisión de frenos', 'Mantenimiento preventivo', '2026-10-01', '2026-10-02', 35000.00, 85000.00, 'Entregado', 'Normal', 'Sin novedades, vehículo operativo.'),
('OT-1002', 'Falla en alternador y descarga rápida de batería', 'Diagnóstico eléctrico', '2026-10-03', '2026-10-05', 45000.00, 140000.00, 'En proceso', 'Urgente', 'Se revisa cableado principal.'),
('OT-1003', 'Desgaste irregular en neumáticos delanteros', 'Alineación', '2026-10-04', '2026-10-04', 25000.00, 25000.00, 'Finalizado', 'Baja', 'Alineación y balanceo listos.'),
('OT-1004', 'Ruido metálico en caja de cambios y pérdida de potencia', 'Reparación mayor', '2026-10-05', '2026-10-12', 180000.00, 420000.00, 'En espera de repuestos', 'Urgente', 'Esperando kit de embrague del proveedor.'),
('OT-1005', 'Revisión de 50.000 km y cambio de bujías', 'Mantenimiento preventivo', '2026-10-06', '2026-10-07', 40000.00, 95000.00, 'Recibido', 'Normal', 'Pendiente ingreso a elevador.');

