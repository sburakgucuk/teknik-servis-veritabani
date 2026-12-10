-- MySQL dump 10.13  Distrib 8.0.30, for Win64 (x86_64)
--
-- Host: localhost    Database: teknikservisddb
-- ------------------------------------------------------
-- Server version	8.0.30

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
-- Current Database: `teknikservisddb`
--

CREATE DATABASE IF NOT EXISTS `teknikservisdb` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */;

USE `teknikservisdb`;

--
-- Table structure for table `cihaz`
--

DROP TABLE IF EXISTS `cihaz`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cihaz` (
  `CihazID` varchar(12) NOT NULL,
  `MusteriID` varchar(12) DEFAULT NULL,
  `CihazTuru` varchar(30) DEFAULT NULL,
  `Marka` varchar(15) DEFAULT NULL,
  `Model` varchar(50) DEFAULT NULL,
  `SeriNo` varchar(20) DEFAULT NULL,
  `Aciklama` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`CihazID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cihaz`
--

LOCK TABLES `cihaz` WRITE;
/*!40000 ALTER TABLE `cihaz` DISABLE KEYS */;
INSERT INTO `cihaz` VALUES ('CHZ000010','MST000001','Laptop','Lenovo','IdeaPad 3','SN1001','Açılmıyor'),('CHZ000011','MST000002','Masaüstü','HP','Pavilion','SN1002','Çok ısınıyor'),('CHZ000012','MST000003','Telefon','Apple','iphone 15 ','SN1003','Ekran Kırık'),('CHZ000013','MST000004','Laptop','Asus','TufGaming','SN1004','Klavye kırık'),('CHZ000014','MST000005','Tablet','Apple','İpad Air','SN1005','Batarya sis '),('CHZ000015','MST000006','Kamera','LOGİTECH','c310','SN1006','Lens degisimi'),('CHZ000016','MST000007','Laptop','Apple','Macbook pro ','SN1007','Fan Degisimi'),('CHZ000017','MST000008','Masaüstü','HP','ALL İN ONE ','SN1008','Bakım'),('CHZ000018','MST000009','Laptop','Asus','ROG','SN1009','touchpad degisim'),('CHZ000019','MST000010','Televizyon','Samsung','Smart','SN1010','Ekran Degisim');
/*!40000 ALTER TABLE `cihaz` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `islem`
--

DROP TABLE IF EXISTS `islem`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `islem` (
  `IslemID` varchar(12) NOT NULL,
  `KayitID` varchar(12) DEFAULT NULL,
  `IslemAciklamasi` varchar(100) DEFAULT NULL,
  `IslemUcreti` int DEFAULT NULL,
  `IslemTarihi` date DEFAULT NULL,
  PRIMARY KEY (`IslemID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `islem`
--

LOCK TABLES `islem` WRITE;
/*!40000 ALTER TABLE `islem` DISABLE KEYS */;
INSERT INTO `islem` VALUES ('ISL010001','SRV000010','RAM değişimi ve test',1000,'2026-06-24'),('ISL010002','SRV000011','Bakırblok değişimi ve test',1100,'2026-06-26'),('ISL010003','SRV000012','Ekran değişimi ve test',1300,'2026-06-28'),('ISL010004','SRV000013','Klavye değişimi ve test',750,'2026-06-30'),('ISL010005','SRV000014','Batarya değişimi ve test',3000,'2026-07-02'),('ISL010006','SRV000015','Lens değişimi ve test',1350,'2026-07-03'),('ISL010007','SRV000016','Fan değişimi ve test',700,'2026-07-04'),('ISL010008','SRV000017','Bakım ve test',3550,'2026-07-05'),('ISL010009','SRV000018','Touchpad değişimi ve test',2000,'2026-07-06'),('ISL010010','SRV000019','Ekran değişimi ve test',2000,'2026-07-07');
/*!40000 ALTER TABLE `islem` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kullanilanparca`
--

DROP TABLE IF EXISTS `kullanilanparca`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kullanilanparca` (
  `KayitID` varchar(12) DEFAULT NULL,
  `ParcaID` varchar(12) DEFAULT NULL,
  `Adet` int DEFAULT NULL,
  `ParcaFiyat` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kullanilanparca`
--

LOCK TABLES `kullanilanparca` WRITE;
/*!40000 ALTER TABLE `kullanilanparca` DISABLE KEYS */;
INSERT INTO `kullanilanparca` VALUES ('SRV000010','PRC000701',1,2000),('SRV000011','PRC000702',1,2200),('SRV000012','PRC000703',1,3700),('SRV000013','PRC000704',1,750),('SRV000014','PRC000705',1,3000),('SRV000015','PRC000706',1,1350),('SRV000016','PRC000707',1,300),('SRV000017','PRC000708',1,450),('SRV000018','PRC000709',1,6000),('SRV000019','PRC000710',1,3500);
/*!40000 ALTER TABLE `kullanilanparca` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `musteri`
--

DROP TABLE IF EXISTS `musteri`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `musteri` (
  `MusteriID` varchar(12) NOT NULL,
  `Ad` varchar(50) DEFAULT NULL,
  `Soyad` varchar(50) DEFAULT NULL,
  `Telefon` varchar(15) DEFAULT NULL,
  `Eposta` varchar(100) DEFAULT NULL,
  `Adres` varchar(255) DEFAULT NULL,
  `KayitTarihi` date DEFAULT NULL,
  PRIMARY KEY (`MusteriID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `musteri`
--

LOCK TABLES `musteri` WRITE;
/*!40000 ALTER TABLE `musteri` DISABLE KEYS */;
INSERT INTO `musteri` VALUES ('MST000001','Ahmet','Yılmaz','05321112233','ahmet@mail.com','Kadıköy / İstanbul','2026-06-23'),('MST000002','Ayşe','Demir','05334445566','ayse@mail.com','Çankaya / Ankara','2026-06-25'),('MST000003','Hasan','Balci','05321112244','hasan@mail.com','Maltepe / İstanbul','2026-06-27'),('MST000004','Halil','Kurt','05321112255','halil@mail.com','Kartal / İstanbul','2026-06-29'),('MST000005','Burak','Gücük','05321112266','burak@mail.com','Pendik / İstanbul','2026-07-01'),('MST000006','Ege','Bülbül','05321112277','ege@mail.com','Tuzla / İstanbul','2026-07-02'),('MST000007','Samet','Öz','05321112288','samet@mail.com','Beylikduzu / İstanbul','2026-07-03'),('MST000008','Zehra','Işık','05321112299','zehra@mail.com','Bostancı / İstanbul','2026-07-04'),('MST000009','Mahmut','Tuncer','05321112200','mahmut@mail.com','Beykoz / İstanbul','2026-07-05'),('MST000010','Ali','Koc','05321112212','ali@mail.com','Çekmekoy / İstanbul','2026-07-06');
/*!40000 ALTER TABLE `musteri` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `odeme`
--

DROP TABLE IF EXISTS `odeme`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `odeme` (
  `OdemeID` varchar(12) NOT NULL,
  `KayitID` varchar(12) DEFAULT NULL,
  `OdemeTarihi` date DEFAULT NULL,
  `Tutar` int DEFAULT NULL,
  `OdemeTuru` text,
  PRIMARY KEY (`OdemeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `odeme`
--

LOCK TABLES `odeme` WRITE;
/*!40000 ALTER TABLE `odeme` DISABLE KEYS */;
INSERT INTO `odeme` VALUES ('ODM100001','SRV000010','2026-06-24',3000,'Nakit'),('ODM100002','SRV000011','2026-06-26',3300,'Kart'),('ODM100003','SRV000012','2026-06-28',5000,'Kart'),('ODM100004','SRV000013','2026-06-30',1500,'Nakit'),('ODM100005','SRV000014','2026-07-03',6000,'Kart'),('ODM100006','SRV000015','2026-07-04',2700,'Nakit'),('ODM100007','SRV000016','2026-07-05',1000,'Nakit'),('ODM100008','SRV000017','2026-07-06',4000,'Kart'),('ODM100009','SRV000018','2026-07-07',8000,'Kart'),('ODM100010','SRV000019','2026-07-08',5500,'Kart');
/*!40000 ALTER TABLE `odeme` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `parca`
--

DROP TABLE IF EXISTS `parca`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `parca` (
  `ParcaID` varchar(12) NOT NULL,
  `ParcaAdi` varchar(40) DEFAULT NULL,
  `Marka` varchar(15) DEFAULT NULL,
  `StokAdedi` int DEFAULT NULL,
  `ParcaFiyat` int DEFAULT NULL,
  PRIMARY KEY (`ParcaID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `parca`
--

LOCK TABLES `parca` WRITE;
/*!40000 ALTER TABLE `parca` DISABLE KEYS */;
INSERT INTO `parca` VALUES ('PRC000701','8GB DDR4 RAM','Kingston',300,2000),('PRC000702','Bakır Blok','Hp',50,2200),('PRC000703','Ekran','Apple',200,3700),('PRC000704','Klavye','Asus',72,750),('PRC000705','Batarya','Apple',54,3000),('PRC000706','Lens','Logitech',13,1350),('PRC000707','Fan','Apple',320,300),('PRC000708','Termal Macun','Termaltech',286,450),('PRC000709','Touchpad','Asus',52,6000),('PRC000710','Ekran 55 inc','Samsung',61,3500);
/*!40000 ALTER TABLE `parca` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `personel`
--

DROP TABLE IF EXISTS `personel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `personel` (
  `PersonelID` varchar(12) NOT NULL,
  `Ad` varchar(30) DEFAULT NULL,
  `Soyad` varchar(30) DEFAULT NULL,
  `Telefon` varchar(11) DEFAULT NULL,
  `Gorev` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`PersonelID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personel`
--

LOCK TABLES `personel` WRITE;
/*!40000 ALTER TABLE `personel` DISABLE KEYS */;
INSERT INTO `personel` VALUES ('PRS000123','Mehmet','Kaya','05351012233','Teknisyen'),('PRS000124','Mahmut','Demir','05351022233','Teknisyen'),('PRS000125','Utku','Altın','05351032233','Teknisyen'),('PRS000126','Kerem','Aksoy','05351042233','Teknisyen'),('PRS000127','Tugce','Altas','05351052233','Muhasabe'),('PRS000128','Emre ','Ulusoy','05351062233','Muhendis'),('PRS000129','Anıl','Gumus','05351072233','Muhendis'),('PRS000130','Mustafa','Yıldız','05351082233','SEF'),('PRS000131','Hilmi','Ertekin','05351092233','Mudur Yardımcısı'),('PRS000132','Mert','Demir','05351102233','Mudur');
/*!40000 ALTER TABLE `personel` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `serviskaydi`
--

DROP TABLE IF EXISTS `serviskaydi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `serviskaydi` (
  `KayitID` varchar(12) NOT NULL,
  `CihazID` varchar(12) DEFAULT NULL,
  `PersonelID` varchar(12) DEFAULT NULL,
  `GelisTarihi` date DEFAULT NULL,
  `ArizaAciklamasi` text,
  `TeslimTarihi` date DEFAULT NULL,
  `ToplamUcret` int DEFAULT NULL,
  PRIMARY KEY (`KayitID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `serviskaydi`
--

LOCK TABLES `serviskaydi` WRITE;
/*!40000 ALTER TABLE `serviskaydi` DISABLE KEYS */;
INSERT INTO `serviskaydi` VALUES ('SRV000010','CHZ000010','PRS000123','2026-06-23','Laptop açılmıyor','2026-06-24',3000),('SRV000011','CHZ000011','PRS000124','2026-06-25','Bilgisayar Isınıyor','2026-06-26',3300),('SRV000012','CHZ000012','PRS000125','2026-06-27','Ekran Kırık','2026-06-28',5000),('SRV000013','CHZ000013','PRS000126','2026-06-29','Klavye Kırık','2026-06-30',1500),('SRV000014','CHZ000014','PRS000123','2026-07-01','Batarya sis','2026-07-03',6000),('SRV000015','CHZ000015','PRS000128','2026-07-02','Lens degisimi','2026-07-04',2700),('SRV000016','CHZ000016','PRS000129','2026-07-03','Fan degisimi','2026-07-05',1000),('SRV000017','CHZ000017','PRS000124','2026-07-04','bakım','2026-07-06',4000),('SRV000018','CHZ000018','PRS000125','2026-07-05','touchpad degisimi','2026-07-07',8000),('SRV000019','CHZ000019','PRS000126','2026-07-06','Ekran Degisimi','2026-07-08',5500);
/*!40000 ALTER TABLE `serviskaydi` ENABLE KEYS */;
UNLOCK TABLES;

-- iliskiler
USE `teknikservisdb`;

ALTER TABLE kullanilanparca ADD PRIMARY KEY (KayitID, ParcaID);

ALTER TABLE cihaz ADD FOREIGN KEY (MusteriID) REFERENCES musteri(MusteriID);
ALTER TABLE serviskaydi ADD FOREIGN KEY (CihazID) REFERENCES cihaz(CihazID);
ALTER TABLE serviskaydi ADD FOREIGN KEY (PersonelID) REFERENCES personel(PersonelID);
ALTER TABLE islem ADD FOREIGN KEY (KayitID) REFERENCES serviskaydi(KayitID);
ALTER TABLE odeme ADD FOREIGN KEY (KayitID) REFERENCES serviskaydi(KayitID);
ALTER TABLE kullanilanparca ADD FOREIGN KEY (KayitID) REFERENCES serviskaydi(KayitID);
ALTER TABLE kullanilanparca ADD FOREIGN KEY (ParcaID) REFERENCES parca(ParcaID);

/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-23 23:08:38
