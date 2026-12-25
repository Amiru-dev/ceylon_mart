-- ceylon_mart sanitized database schema and demo seed data
--
-- This file contains schema definitions and synthetic demo data only.
-- It does NOT contain real customer, employee or supplier details
-- (names, emails, mobile numbers, NICs, addresses or passwords).
--
-- Demo admin login: admin@example.com / DemoPass123
-- Change this password immediately after the first login.

CREATE DATABASE IF NOT EXISTS `ceylon_mart` /*!40100 DEFAULT CHARACTER SET utf8mb3 */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `ceylon_mart`;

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
-- Table structure for table `brand`
--
DROP TABLE IF EXISTS `brand`;
CREATE TABLE `brand` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(45) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb3;

INSERT INTO `brand` VALUES (1,'Munchee'),(2,'Maliban'),(3,'Kist'),(4,'Fortune'),(5,'Marina'),(6,'Kothmale'),(7,'Rathna'),(8,'Sera'),(9,'Maggie'),(10,'Lifebuoy'),(11,'Nikado'),(12,'Detol'),(13,'Nipuna'),(14,'Clogard'),(15,'Sudantha'),(16,'Signal'),(17,'Atlas'),(18,'Jedel'),(19,'Havit'),(20,'Pesuru'),(21,'Chamara'),(22,'Hawai');

--
-- Table structure for table `city`
--
DROP TABLE IF EXISTS `city`;
CREATE TABLE `city` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(45) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb3;

INSERT INTO `city` VALUES (1,'Ambalangoda'),(2,'Galle'),(3,'Balapitiya'),(4,'Ahungalla'),(5,'Hikkaduwa'),(6,'Colombo');

--
-- Table structure for table `company`
-- Hotlines are synthetic placeholders.
--
DROP TABLE IF EXISTS `company`;
CREATE TABLE `company` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(45) NOT NULL,
  `hotline` varchar(10) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;

INSERT INTO `company` VALUES (1,'CBL Munchee','0910000001'),(2,'Maliban','0910000002'),(3,'Kist','0910000003'),(4,'Kothmale','0910000004'),(5,'Sera','0910000005');

--
-- Table structure for table `customer`
-- Synthetic demo rows only.
--
DROP TABLE IF EXISTS `customer`;
CREATE TABLE `customer` (
  `mobile` varchar(10) NOT NULL,
  `first_name` varchar(45) NOT NULL,
  `last_name` varchar(45) NOT NULL,
  `email` varchar(45) NOT NULL,
  `points` double NOT NULL,
  PRIMARY KEY (`mobile`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

INSERT INTO `customer` VALUES ('0700000001','Demo','Customer1','customer1@example.com',0),('0700000002','Demo','Customer2','customer2@example.com',0),('0700000003','Demo','Customer3','customer3@example.com',0),('0700000004','Demo','Customer4','customer4@example.com',12),('0700000005','Demo','Customer5','customer5@example.com',0);

--
-- Table structure for table `discount`
--
DROP TABLE IF EXISTS `discount`;
CREATE TABLE `discount` (
  `id` int NOT NULL AUTO_INCREMENT,
  `discount_type` varchar(30) NOT NULL,
  `discount_value` double NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb3;

INSERT INTO `discount` VALUES (1,'Gross Amount Discount',10),(2,'Loyalty Discount',10);

--
-- Table structure for table `employee`
-- Synthetic demo admin only. Change the password after first login.
--
DROP TABLE IF EXISTS `employee`;
CREATE TABLE `employee` (
  `email` varchar(45) NOT NULL,
  `password` varchar(45) NOT NULL,
  `first_name` varchar(45) NOT NULL,
  `last_name` varchar(45) NOT NULL,
  `nic` varchar(20) NOT NULL,
  `mobile` varchar(10) NOT NULL,
  `date_registered` date NOT NULL,
  `employee_type_id` int NOT NULL,
  `gender_id` int NOT NULL,
  `employee_status_id` int NOT NULL,
  PRIMARY KEY (`email`),
  KEY `fk_employee_employee_type1_idx` (`employee_type_id`),
  KEY `fk_employee_gender1_idx` (`gender_id`),
  KEY `fk_employee_employee_status1_idx` (`employee_status_id`),
  CONSTRAINT `fk_employee_employee_status1` FOREIGN KEY (`employee_status_id`) REFERENCES `employee_status` (`id`),
  CONSTRAINT `fk_employee_employee_type1` FOREIGN KEY (`employee_type_id`) REFERENCES `employee_type` (`id`),
  CONSTRAINT `fk_employee_gender1` FOREIGN KEY (`gender_id`) REFERENCES `gender` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

INSERT INTO `employee` VALUES ('admin@example.com','DemoPass123','Demo','Admin','199000000001','0720000001','2024-08-29',1,1,1);

--
-- Table structure for table `employee_address`
-- Synthetic demo row only.
--
DROP TABLE IF EXISTS `employee_address`;
CREATE TABLE `employee_address` (
  `id` int NOT NULL AUTO_INCREMENT,
  `line1` varchar(45) NOT NULL,
  `line2` varchar(45) NOT NULL,
  `city_id` int NOT NULL,
  `employee_email` varchar(45) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_employee_address_city1_idx` (`city_id`),
  KEY `fk_employee_address_employee1_idx` (`employee_email`),
  CONSTRAINT `fk_employee_address_city1` FOREIGN KEY (`city_id`) REFERENCES `city` (`id`),
  CONSTRAINT `fk_employee_address_employee1` FOREIGN KEY (`employee_email`) REFERENCES `employee` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3;

INSERT INTO `employee_address` VALUES (1,'No. 1','Sample Road',4,'admin@example.com');

--
-- Table structure for table `employee_attendance`
--
DROP TABLE IF EXISTS `employee_attendance`;
CREATE TABLE `employee_attendance` (
  `id` int NOT NULL AUTO_INCREMENT,
  `date` date NOT NULL,
  `checkin` time NOT NULL,
  `checkout` time DEFAULT NULL,
  `employee_email` varchar(45) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_employee_attendance_employee1_idx` (`employee_email`),
  CONSTRAINT `fk_employee_attendance_employee1` FOREIGN KEY (`employee_email`) REFERENCES `employee` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Table structure for table `employee_status`
--
DROP TABLE IF EXISTS `employee_status`;
CREATE TABLE `employee_status` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(10) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb3;

INSERT INTO `employee_status` VALUES (1,'Active'),(2,'Deactive');

--
-- Table structure for table `employee_type`
--
DROP TABLE IF EXISTS `employee_type`;
CREATE TABLE `employee_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(45) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb3;

INSERT INTO `employee_type` VALUES (1,'Admin'),(2,'Employee');

--
-- Table structure for table `gender`
--
DROP TABLE IF EXISTS `gender`;
CREATE TABLE `gender` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(10) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb3;

INSERT INTO `gender` VALUES (1,'Male'),(2,'Female');

--
-- Table structure for table `grn`
--
DROP TABLE IF EXISTS `grn`;
CREATE TABLE `grn` (
  `id` bigint NOT NULL,
  `supplier_mobile` varchar(10) NOT NULL,
  `date` date NOT NULL,
  `employee_email` varchar(45) NOT NULL,
  `paid_amount` double NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_grn_supplier1_idx` (`supplier_mobile`),
  KEY `fk_grn_employee1_idx` (`employee_email`),
  CONSTRAINT `fk_grn_employee1` FOREIGN KEY (`employee_email`) REFERENCES `employee` (`email`),
  CONSTRAINT `fk_grn_supplier1` FOREIGN KEY (`supplier_mobile`) REFERENCES `supplier` (`mobile`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Table structure for table `grn_item`
--
DROP TABLE IF EXISTS `grn_item`;
CREATE TABLE `grn_item` (
  `id` int NOT NULL AUTO_INCREMENT,
  `qty` varchar(45) NOT NULL,
  `price` double NOT NULL,
  `stock_id` int NOT NULL,
  `grn_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_grn_item_stock1_idx` (`stock_id`),
  KEY `fk_grn_item_grn1_idx` (`grn_id`),
  CONSTRAINT `fk_grn_item_grn1` FOREIGN KEY (`grn_id`) REFERENCES `grn` (`id`),
  CONSTRAINT `fk_grn_item_stock1` FOREIGN KEY (`stock_id`) REFERENCES `stock` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Table structure for table `invoice`
--
DROP TABLE IF EXISTS `invoice`;
CREATE TABLE `invoice` (
  `id` bigint NOT NULL,
  `customer_mobile` varchar(10) DEFAULT NULL,
  `employee_email` varchar(45) NOT NULL,
  `date` datetime NOT NULL,
  `paid_amount` double NOT NULL,
  `payment_method_id` int NOT NULL,
  `discount_value` double NOT NULL,
  `discount_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_invoice_customer1_idx` (`customer_mobile`),
  KEY `fk_invoice_employee1_idx` (`employee_email`),
  KEY `fk_invoice_payment_method1_idx` (`payment_method_id`),
  KEY `fk_invoice_discount1_idx` (`discount_id`),
  CONSTRAINT `fk_invoice_customer1` FOREIGN KEY (`customer_mobile`) REFERENCES `customer` (`mobile`),
  CONSTRAINT `fk_invoice_discount1` FOREIGN KEY (`discount_id`) REFERENCES `discount` (`id`),
  CONSTRAINT `fk_invoice_employee1` FOREIGN KEY (`employee_email`) REFERENCES `employee` (`email`),
  CONSTRAINT `fk_invoice_payment_method1` FOREIGN KEY (`payment_method_id`) REFERENCES `payment_method` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Table structure for table `invoice_item`
--
DROP TABLE IF EXISTS `invoice_item`;
CREATE TABLE `invoice_item` (
  `id` int NOT NULL AUTO_INCREMENT,
  `stock_id` int NOT NULL,
  `qty` double NOT NULL,
  `invoice_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_invoice_item_stock1_idx` (`stock_id`),
  KEY `fk_invoice_item_invoice1_idx` (`invoice_id`),
  CONSTRAINT `fk_invoice_item_invoice1` FOREIGN KEY (`invoice_id`) REFERENCES `invoice` (`id`),
  CONSTRAINT `fk_invoice_item_stock1` FOREIGN KEY (`stock_id`) REFERENCES `stock` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Table structure for table `payment_method`
--
DROP TABLE IF EXISTS `payment_method`;
CREATE TABLE `payment_method` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(10) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb3;

INSERT INTO `payment_method` VALUES (1,'Cash'),(2,'Card');

--
-- Table structure for table `product`
--
DROP TABLE IF EXISTS `product`;
CREATE TABLE `product` (
  `id` varchar(20) NOT NULL,
  `name` varchar(45) NOT NULL,
  `brand_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_product_brand1_idx` (`brand_id`),
  CONSTRAINT `fk_product_brand1` FOREIGN KEY (`brand_id`) REFERENCES `brand` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

INSERT INTO `product` VALUES ('1726745321975','chocolate marie 400g',1),('1726745665339','gold marie 400g',2),('1726750343035','fresh milk 450ml',6),('1726750381545','chocolate milk 450ml',6),('1726750410320','coconut oil 400ml',4),('1726839801756','chocolate cream biscuits 200g',2),('1726839998677','chocolate cream biscuits 200g',3),('1726840633508','cream cracker 300g',1),('1726841054860','tikiri marie 300g',1),('1726844683154','soup mixture 100g',8);

--
-- Table structure for table `stock`
--
DROP TABLE IF EXISTS `stock`;
CREATE TABLE `stock` (
  `id` int NOT NULL AUTO_INCREMENT,
  `product_id` varchar(20) NOT NULL,
  `qty` double NOT NULL,
  `price` double NOT NULL,
  `mfd` date NOT NULL,
  `exp` date NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_stock_product1_idx` (`product_id`),
  CONSTRAINT `fk_stock_product1` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb3;

INSERT INTO `stock` VALUES (1,'1726745665339',6,480,'2024-09-03','2024-12-03'),(2,'1726745321975',7,360,'2024-09-04','2025-02-04'),(3,'1726745665339',5,350,'2024-09-17','2024-12-24'),(4,'1726839801756',5,400,'2024-09-16','2025-03-11'),(5,'1726839998677',8,280,'2024-09-08','2025-02-02'),(6,'1726745665339',0,350,'2024-09-10','2025-04-07'),(7,'1726840633508',0,250,'2024-09-01','2025-03-02'),(8,'1726841054860',3,300,'2024-09-02','2025-01-28'),(9,'1726750343035',8,400,'2024-09-17','2024-10-22'),(10,'1726844683154',9,200,'2024-09-19','2024-12-24'),(11,'1726750381545',5,400,'2024-09-16','2024-12-25'),(12,'1726844683154',5,130,'2024-09-17','2025-02-11'),(13,'1726745665339',9,400,'2024-09-16','2025-02-03'),(14,'1726750410320',8,550,'2024-10-03','2025-02-05'),(15,'1726745665339',2,25,'2024-12-18','2024-12-26');

--
-- Table structure for table `supplier`
-- Synthetic demo rows only.
--
DROP TABLE IF EXISTS `supplier`;
CREATE TABLE `supplier` (
  `mobile` varchar(10) NOT NULL,
  `first_name` varchar(45) NOT NULL,
  `last_name` varchar(45) NOT NULL,
  `email` varchar(45) NOT NULL,
  `company_id` int NOT NULL,
  PRIMARY KEY (`mobile`),
  KEY `fk_supplier_company_idx` (`company_id`),
  CONSTRAINT `fk_supplier_company` FOREIGN KEY (`company_id`) REFERENCES `company` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

INSERT INTO `supplier` VALUES ('0710000001','Demo','Supplier1','supplier1@example.com',5),('0710000002','Demo','Supplier2','supplier2@example.com',3),('0710000003','Demo','Supplier3','supplier3@example.com',2),('0710000004','Demo','Supplier4','supplier4@example.com',1),('0710000005','Demo','Supplier5','supplier5@example.com',4);

/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;
/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
