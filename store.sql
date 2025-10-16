CREATE DATABASE  IF NOT EXISTS `store` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `store`;
-- MySQL dump 10.13  Distrib 8.0.22, for Win64 (x86_64)
--
-- Host: localhost    Database: store
-- ------------------------------------------------------
-- Server version	8.0.22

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
-- Table structure for table `cart`
--

DROP TABLE IF EXISTS `cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart` (
  `cid` int NOT NULL AUTO_INCREMENT,
  `pic1` varchar(20) NOT NULL,
  `product_name` varchar(45) NOT NULL,
  `buy` int NOT NULL,
  `product_price` int NOT NULL,
  `account` varchar(45) DEFAULT NULL,
  `pid` int DEFAULT NULL,
  `inventory` int DEFAULT NULL,
  PRIMARY KEY (`cid`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart`
--

LOCK TABLES `cart` WRITE;
/*!40000 ALTER TABLE `cart` DISABLE KEYS */;
/*!40000 ALTER TABLE `cart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `member`
--

DROP TABLE IF EXISTS `member`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `member` (
  `mid` int NOT NULL AUTO_INCREMENT,
  `account` varchar(45) NOT NULL,
  `password` varchar(45) NOT NULL,
  `name` varchar(45) NOT NULL,
  `phone` varchar(45) NOT NULL,
  `birthday` date NOT NULL,
  `email` varchar(45) NOT NULL,
  `address` varchar(45) NOT NULL,
  `gender` varchar(45) NOT NULL,
  PRIMARY KEY (`mid`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `member`
--

LOCK TABLES `member` WRITE;
/*!40000 ALTER TABLE `member` DISABLE KEYS */;
/*!40000 ALTER TABLE `member` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `message`
--

DROP TABLE IF EXISTS `message`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `message` (
  `msgid` int NOT NULL AUTO_INCREMENT,
  `pid` int NOT NULL,
  `pnum` int DEFAULT NULL,
  `pic` varchar(20) DEFAULT NULL,
  `mid` varchar(20) DEFAULT NULL,
  `msg_date` date DEFAULT NULL,
  `msg_content` text NOT NULL,
  `name` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`msgid`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `message`
--

LOCK TABLES `message` WRITE;
/*!40000 ALTER TABLE `message` DISABLE KEYS */;
/*!40000 ALTER TABLE `message` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order`
--

DROP TABLE IF EXISTS `order`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order` (
  `oid` int NOT NULL AUTO_INCREMENT,
  `account` varchar(45) DEFAULT NULL,
  `tot_name` text,
  `subtotal` int DEFAULT NULL,
  `order_date` date DEFAULT NULL,
  `pid` int DEFAULT NULL,
  `inventory` int DEFAULT NULL,
  `buy` int DEFAULT NULL,
  PRIMARY KEY (`oid`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order`
--

LOCK TABLES `order` WRITE;
/*!40000 ALTER TABLE `order` DISABLE KEYS */;
/*!40000 ALTER TABLE `order` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product`
--

DROP TABLE IF EXISTS `product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product` (
  `pid` int NOT NULL AUTO_INCREMENT,
  `kind_id` varchar(20) NOT NULL,
  `brand_id` varchar(20) DEFAULT NULL,
  `area_id` varchar(20) DEFAULT NULL,
  `product_name` varchar(45) NOT NULL,
  `product_brand` varchar(45) NOT NULL,
  `product_note` text NOT NULL,
  `product_price` int NOT NULL,
  `quantity` int DEFAULT NULL,
  `inventory` int NOT NULL,
  `product_kind` varchar(45) NOT NULL,
  `product_area` varchar(20) NOT NULL,
  `product_year` varchar(20) NOT NULL,
  `product_alcohol` varchar(20) NOT NULL,
  `product_capacity` varchar(20) NOT NULL,
  `product_color` text NOT NULL,
  `product_smell` text NOT NULL,
  `product_flavor` text NOT NULL,
  `brand_note` text NOT NULL,
  `pic1` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `pic2` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `pic3` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `add` varchar(10) NOT NULL,
  PRIMARY KEY (`pid`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product`
--

LOCK TABLES `product` WRITE;
/*!40000 ALTER TABLE `product` DISABLE KEYS */;
INSERT INTO `product` VALUES (1,'K001','B001','A004','ZUCCARDI Q MALBEC',' Zuccardi Valle de Uco','深寶石紅色澤，酒體帶有成熟濃厚深色水果香味，經橡木桶醇化後，帶有煙草及巧克力的味道，強烈滿足飽滿的口感，令人驚嘆這從水晶般的藍天覆蓋的美酒。',2650,0,10,'Red Wine紅酒','Argentina阿根廷','2018','12.5','750','紫紅色帶藍色調，隨著葡萄酒在杯中甦醒逐漸綻放耀眼的光彩','成熟的紅色和黑色水果的濃郁香氣，香料、紫羅蘭和巧克力的細微差別','口感柔滑，結構良好，單寧柔軟成熟，果味濃郁，回味悠長','「我不再尋找完美的葡萄酒，而是尋找能夠真實表達其原產地的葡萄酒 」- 釀酒師Sebastián Zuccardi  ZUCCARDI 通過其每一款葡萄酒、其原產地的精髓、氣候、土壤、海拔和人類工作的獨特而完美的組合來表達。Zuccardi 葡萄酒的每一行都代表著一個強烈的概念、一種信念、一種致敬，是對葡萄園的忠實表達，每一款葡萄酒都力求獨特，釀造出品質卓越的氣泡酒。','red/ar1','red/ar1-1','red/ar1-2','true'),(2,'K001','B001','A004','ZUCCARDI Q CONCRETO MALBEC','Zuccardi Valle de Uco','特殊的發酵方式-採Paraje Altamira的石灰質土壤從中發酵，隨著時間推移，風味層層堆疊，這是一個令人難以置信的價值。',1500,0,10,'Red Wine紅酒','Argentina阿根廷','2019','14','750','深濃的牡丹色','帶有黑莓果醬和泥土氣息的辛辣香氣','壓倒性的果味和辛辣味道，口感非常純淨和光滑','「我不再尋找完美的葡萄酒，而是尋找能夠真實表達其原產地的葡萄酒 」- 釀酒師Sebastián Zuccardi  ZUCCARDI 通過其每一款葡萄酒、其原產地的精髓、氣候、土壤、海拔和人類工作的獨特而完美的組合來表達。Zuccardi 葡萄酒的每一行都代表著一個強烈的概念、一種信念、一種致敬，是對葡萄園的忠實表達，每一款葡萄酒都力求獨特，釀造出品質卓越的氣泡酒。','red/ar2','red/ar2-1','red/ar2-2','true'),(3,'K001','B002','A005','CABERNET SAUVIGNON STAGS LEAP DISTRICT','Robert Mondavi','加州宜人的天氣培養出最好的葡萄。黑莓、黑李子、紅櫻桃和活潑的香料在鼻尖飄蕩。在口感上，明亮可口的香草優雅地包裹在可愛的深色水果風味中。',1500,0,10,'Red Wine紅酒','USA 美國','2017','14','750','深濃的牡丹色','帶有黑莓果醬和泥土氣息的辛辣香氣','壓倒性的果味和辛辣味道，口感非常純淨和光滑','「葡萄酒是我的摯愛，它是親人，是朋友；是心之溫暖，精神之動力。葡萄酒也是一種文明，一種藝術——是人類文明的精髓，是生活的藝術。」  Robert Mondavi Winery羅伯蒙岱維酒廠在1966年由Robert G. Mondavi先生及其家族所建立，目前是世界上最現代化的酒廠之一。三十年來酒廠包含了羅伯蒙岱維家族在那帕山谷裡特殊優良並且創新的各式酒款。','red/ar3','red/ar3-1','red/ar3-2','true'),(4,'K001','B002','A005','PINOT NOIR NAPA VALLEY','Robert Mondavi','使用嬌貴優雅的黑皮諾，有著明亮的黑紅櫻桃香氣，加入蔓越莓般的熱情滋味將風味提升到另一個層次，最後化為新鮮肉豆蔻和森林大地複雜的氣息。',1580,0,10,'Red Wine紅酒','USA 美國','2018','14.5','750','淡雅的金黃色','充滿濃郁的黑莓果實，伴隨丁香、荳蔻氣息','層次豐富，口感飽滿，紮實的單寧，平衡了美味多汁的果味，使酒的架構更加完整','「葡萄酒是我的摯愛，它是親人，是朋友；是心之溫暖，精神之動力。葡萄酒也是一種文明，一種藝術——是人類文明的精髓，是生活的藝術。」  Robert Mondavi Winery羅伯蒙岱維酒廠在1966年由Robert G. Mondavi先生及其家族所建立，目前是世界上最現代化的酒廠之一。三十年來酒廠包含了羅伯蒙岱維家族在那帕山谷裡特殊優良並且創新的各式酒款。','red/ar4','red/ar4-1','red/ar4-2','true'),(5,'K001','B002','A005','RESERVE TO KALON VINEYARD CABERNET SAUVIGNON','Robert Mondavi','新鮮黑莓、野生漿果蜜餞、黑醋栗、黑可可粉、香料和甜香草的複雜混合，酸度平衡，使其成為一款完美的周年紀念酒。這是美麗，當然是一個偉大的儲備，對傳奇的羅伯特·蒙達維（Robert Mondavi）值得敬意。',3980,0,10,'Red Wine紅酒','USA 美國','2013','15','750','深紅寶石色','酒體飽滿而強勁，帶有強烈的樹皮、焦油和黑甘草味，並帶有點點椰子味，香氣誘人','茴香、摩卡咖啡、馬達加斯加香草、黑胡椒和鹹味的令人愉悅的混合味道','「葡萄酒是我的摯愛，它是親人，是朋友；是心之溫暖，精神之動力。葡萄酒也是一種文明，一種藝術——是人類文明的精髓，是生活的藝術。」  Robert Mondavi Winery羅伯蒙岱維酒廠在1966年由Robert G. Mondavi先生及其家族所建立，目前是世界上最現代化的酒廠之一。三十年來酒廠包含了羅伯蒙岱維家族在那帕山谷裡特殊優良並且創新的各式酒款。','red/ar5','red/ar5-1','red/ar5-2','true'),(6,'K001','B003','A002','Grand Cru Classe','CHÂTEAU SMITH HAUT LAFITT','成熟而誘人的黑醋栗、李子泥和黑莓蜜餞的味道在整個過程中佔據主導地位，同時伴隨著誘人的鹹味、甘草、溫暖的壤土和礦物質的味道，展現出非凡的拋光和優雅。',5988,0,10,'Red Wine紅酒','France法國','NV','14','750','石榴紫色','有豐富而緊實的黑色水果風味，伴隨著煙燻、黑胡椒、香料盒子和一絲月桂氣息','這款酒酒體飽滿、濃度驚人、悠長、豐富且單寧適中','Chateau Smith Haut Lafitte 創立於1365年，時至十八世紀時由蘇格蘭的航海人GEORGE SMITH買下了這座莊園，並在莊園名稱上面加上「SMITH」，並用自己的船隻將葡萄酒載運到英國去銷售。 1842年，由波爾多市長DUFFOUR- DUBERGIER 購得此莊園，並加以發揚光大，成就了今日的知名酒莊。目前擁有67公頃的葡萄園，平均樹齡約30歲，在Daniel Cathiard的努力下，白酒已經成為品質最卓越的Graves白酒之一。','red/er1','red/er1-1','red/er1-2','true'),(7,'K001','B003','A001','Badia a Passignano','Marchesi Antinori','強烈的紅寶石紅葡萄酒，帶有紫羅蘭色的反射，黑櫻桃，草莓和覆盆子的香氣與典型的木質香氣完美融合，它充滿活力，甜美，並具有持久而美味的持久性。',1100,0,10,'Red Wine紅酒','Italy義大利','2017','14','750','紅寶石色羅蘭色的反射','帶有櫻桃的味道，帶有黑莓和橡木的味道','口感柔和，結構良好，單寧柔滑，酸度活潑','「每個年份、每個地塊、每個新想法，都意味著一個全新的開始，一段提升品質的新征程。」安東尼世家（Marchesi Antinori） 是世界上最古老的葡萄酒家族之一，同時也是意大利數一數二的葡萄酒集團，在全世界擁有多座獨立酒莊，其總部位於意大利托斯卡納（Tuscany）地區。家族的每一代傳人都親身參與到葡萄酒事業中，在秉承傳統的同時勇於創新，逐漸將安東尼世家打造成一個版圖遍及新舊世界的葡萄酒帝國。','red/er2','red/er2-1','red/er2-2','true'),(8,'K001','B004','A001','Il Bruciato','Marchesi Antinori','Bruciato 是一款無需介紹的葡萄酒，它為將 Bolgheri 的知識傳播到全世界做出了貢獻。作為其領土上的標誌性葡萄酒，Tenuta Guado al Tasso 的 Bruciato 真的是一個神話！',1100,0,10,'Red Wine紅酒','Italy義大利','2002','15','750','紅寶石色','帶有美妙的黑櫻桃、皮革、摩卡和薰衣草花香','口感結構良好，持久，果味回味非常宜人','「每個年份、每個地塊、每個新想法，都意味著一個全新的開始，一段提升品質的新征程。」安東尼世家（Marchesi Antinori） 是世界上最古老的葡萄酒家族之一，同時也是意大利數一數二的葡萄酒集團，在全世界擁有多座獨立酒莊，其總部位於意大利托斯卡納（Tuscany）地區。家族的每一代傳人都親身參與到葡萄酒事業中，在秉承傳統的同時勇於創新，逐漸將安東尼世家打造成一個版圖遍及新舊世界的葡萄酒帝國。','red/er3','red/er3-1','red/er3-2','true'),(9,'K001','B004','A001','Pian delle Vigne','Marchesi Antinori','明亮的紅寶石色，散發出成熟水果、木瓜果醬和李子的香氣，混合了桑嬌維塞典型的花香和來自木材陳釀的烤香，一打開就會被它迷人香氣所圍繞。',799,0,10,'Red Wine紅酒','Italy義大利','2019','13.5','750','明亮的紅寶石色，隨著葡萄酒在杯中甦醒逐漸綻放耀眼的光彩','散發著成熟水果的香氣和木材老化產生的烤製香氣','在口感上，它呈現出令人愉悅、柔軟、活潑但柔滑的單寧','「每個年份、每個地塊、每個新想法，都意味著一個全新的開始，一段提升品質的新征程。」安東尼世家（Marchesi Antinori） 是世界上最古老的葡萄酒家族之一，同時也是意大利數一數二的葡萄酒集團，在全世界擁有多座獨立酒莊，其總部位於意大利托斯卡納（Tuscany）地區。家族的每一代傳人都親身參與到葡萄酒事業中，在秉承傳統的同時勇於創新，逐漸將安東尼世家打造成一個版圖遍及新舊世界的葡萄酒帝國。','red/er4','red/er4-1','red/er4-2','true'),(10,'K002','B001','A004','ZUCCARDI FÓSIL','Zuccardi Valle de Uco','來自南美洲最頂級的白葡萄酒-採海拔 1,400 米的Chardonnay葡萄園，外觀精緻且具有柑橘、檸檬油和金合歡花的味道，香氣美味讓人為之瘋狂。',2560,0,10,'White Wine白酒','Argentina阿根廷','NV','13','750','金黃色','具有柑橘、檸檬油和金合歡花的香氣','甜度與酸度完美平衡，韻味十足','「我不再尋找完美的葡萄酒，而是尋找能夠真實表達其原產地的葡萄酒 」- 釀酒師Sebastián Zuccardi  ZUCCARDI 通過其每一款葡萄酒、其原產地的精髓、氣候、土壤、海拔和人類工作的獨特而完美的組合來表達。Zuccardi 葡萄酒的每一行都代表著一個強烈的概念、一種信念、一種致敬，是對葡萄園的忠實表達，每一款葡萄酒都力求獨特，釀造出品質卓越的氣泡酒。','white/aw1','white/aw1-1','white/aw1-2','true'),(11,'K002','B002','A004','FUMÉ BLANC NAPA VALLEY','Robert Mondavi','“ Fume Blanc ”以引用法國的優質白葡萄酒。富有明亮的風格和豐富的質地而聞名，多汁的柑橘、桃子和熱帶水果以永不停歇的餘味向您襲來。',2150,0,10,'White Wine白酒','Argentina阿根廷','2018','14.5','750','清澈的稻草黃色，帶有金色的微光','多層次的水果香味，帶有成熟的葡萄柚、楊桃和酸橙花，其後是柑橘和新鮮的茉莉花香','口感醇厚多汁，帶有黃桃的味道。酒體圓潤柔順，酸度令人耳目一新','「葡萄酒是我的摯愛，它是親人，是朋友；是心之溫暖，精神之動力。葡萄酒也是一種文明，一種藝術——是人類文明的精髓，是生活的藝術。」  Robert Mondavi Winery羅伯蒙岱維酒廠在1966年由Robert G. Mondavi先生及其家族所建立，目前是世界上最現代化的酒廠之一。三十年來酒廠包含了羅伯蒙岱維家族在那帕山谷裡特殊優良並且創新的各式酒款。','white/aw2','white/aw2-1','white/aw2-2','true'),(12,'K002','B002','A005','SAUVIGNON BLANC STAGS LEAP DISTRICT','Robert Mondavi','充滿活力的風味，奶油檸檬凝乳和梨子的味道與些許茉莉花和複雜性交織在一起，在這款小批量生產的Sauvignon Blanc葡萄酒清新的口感交織在一起。',940,0,10,'White Wine白酒','USA 美國','2019','13.5','750','深邃的稻草色澤帶點金色映射','富含檸檬草，青蘋果，酸橙皮的誘人香氣','可口柔滑，結構良好，有著柔順且清爽的尾韻','「葡萄酒是我的摯愛，它是親人，是朋友；是心之溫暖，精神之動力。葡萄酒也是一種文明，一種藝術——是人類文明的精髓，是生活的藝術。」  Robert Mondavi Winery羅伯蒙岱維酒廠在1966年由Robert G. Mondavi先生及其家族所建立，目前是世界上最現代化的酒廠之一。三十年來酒廠包含了羅伯蒙岱維家族在那帕山谷裡特殊優良並且創新的各式酒款。','white/aw3','white/aw3-1','white/aw3-2','true'),(13,'K002','B003','A002','Sauvignon Blanc','CHÂTEAU SMITH HAUT LAFITT','濃郁而分層的Sauvignon Blanc，令人難以置信的質地和水晶般的口感，將優雅、新鮮、複雜和豐富等特點於一體，餘味悠長可口。',2900,0,10,'White Wine白酒','France法國','2014','12.5','750','深邃的稻草色澤帶點金色映射','具有獨特的芳香色調','酸度清脆，微調的柑橘類水果與克萊門汀和黃李子相結合，辛辣的餘味在口中縈繞','Chateau Smith Haut Lafitte 創立於1365年，時至十八世紀時由蘇格蘭的航海人GEORGE SMITH買下了這座莊園，並在莊園名稱上面加上「SMITH」，並用自己的船隻將葡萄酒載運到英國去銷售。 1842年，由波爾多市長DUFFOUR- DUBERGIER 購得此莊園，並加以發揚光大，成就了今日的知名酒莊。目前擁有67公頃的葡萄園，平均樹齡約30歲，在Daniel Cathiard的努力下，白酒已經成為品質最卓越的Graves白酒之一。','white/ew1','white/ew1-1','white/ew1-2','true'),(14,'K002','B004','A001','Vermentino','Marchesi Antinori','Tyrrhenian沿海地區特有的本土品種，無論是在領土的構造上還是在靠近大海的地方，賦予葡萄酒顯著的礦物味和新鮮度，並增強了其芳香成分。',590,0,10,'White Wine白酒','Italy義大利','2020','13','750','明亮的稻草黃色，略帶綠色反射','呈現出一系列複雜的礦物香氣，並帶有柑橘和花朵的香氣','口感優雅清新，餘味悠長，回味宜人','「每個年份、每個地塊、每個新想法，都意味著一個全新的開始，一段提升品質的新征程。」安東尼世家（Marchesi Antinori） 是世界上最古老的葡萄酒家族之一，同時也是意大利數一數二的葡萄酒集團，在全世界擁有多座獨立酒莊，其總部位於意大利托斯卡納（Tuscany）地區。家族的每一代傳人都親身參與到葡萄酒事業中，在秉承傳統的同時勇於創新，逐漸將安東尼世家打造成一個版圖遍及新舊世界的葡萄酒帝國。','white/ew2','white/ew2-1','white/ew2-2','true'),(15,'K002','B004','A001','Bramìto della Sala','Marchesi Antinori','在義大利最好的土地上擁有超過六個世紀的經驗。這些日子下來，年輕的釀酒師可能是“它”的人群，但有時你就是無法超越Sala Bramito Sala的純粹味道。',590,0,10,'White Wine白酒','Italy義大利','2020','12.5','750','呈稻草黃色，略帶綠色反射','具有新鮮而復雜的熱帶水果、菠蘿、柑橘、榛子醬和香草的香氣','味道鮮美，清新，與精緻的水果風味完美融合','「每個年份、每個地塊、每個新想法，都意味著一個全新的開始，一段提升品質的新征程。」安東尼世家（Marchesi Antinori） 是世界上最古老的葡萄酒家族之一，同時也是意大利數一數二的葡萄酒集團，在全世界擁有多座獨立酒莊，其總部位於意大利托斯卡納（Tuscany）地區。家族的每一代傳人都親身參與到葡萄酒事業中，在秉承傳統的同時勇於創新，逐漸將安東尼世家打造成一個版圖遍及新舊世界的葡萄酒帝國。','white/ew3','white/ew3-1','white/ew3-2','true'),(16,'K002','B004','A001','Conte della Vipera','Marchesi Antinori','來自精心挑選的Sauvignon Blanc和Sémillon葡萄，水果和柑橘的味道與白桃和荔枝的香味完美結合，深邃的稻草色澤帶點金色的色澤映射向城堡的第一任主人致敬。',940,0,10,'White Wine白酒','Italy義大利','2018','12.5','750','帶有綠色反射的稻草黃色','香氣以濃郁的柑橘味開啟，充滿宜人的色調和淡淡的黃楊木','果香和精緻的礦物感在平衡與和諧中相得益彰，餘味和余味果斷而持久','「每個年份、每個地塊、每個新想法，都意味著一個全新的開始，一段提升品質的新征程。」安東尼世家（Marchesi Antinori） 是世界上最古老的葡萄酒家族之一，同時也是意大利數一數二的葡萄酒集團，在全世界擁有多座獨立酒莊，其總部位於意大利托斯卡納（Tuscany）地區。家族的每一代傳人都親身參與到葡萄酒事業中，在秉承傳統的同時勇於創新，逐漸將安東尼世家打造成一個版圖遍及新舊世界的葡萄酒帝國。','white/ew4','white/ew4-1','white/ew4-2','true'),(17,'K002','B004','A001','Muffato della Sala','Marchesi Antinori','精心挑選品種與 Castello della Sala 獨特的當地地形與氣候之間的迷人結合，所產生的糖分和香氣的濃度賦予了 Muffato 其獨特且無可挑剔的風味。',1080,0,10,'White Wine白酒','Italy義大利','2016','13','750','明亮的金黃色','散發出乾果和蜜餞、堅果和黃色花朵的香氣','口感甜美，酒體平衡，清新怡人，令人精神振奮','位於德國Rheingau萊茵高葡萄酒產區，是此區最具代表性的酒莊，目前已是喝德國白酒必得朝拜的酒廠，是當地最著名的地標，也是人文與葡萄酒薈萃之地。35公頃的頂級葡萄園見證著偉大的葡萄酒歷史，是全世界歷史最悠久的Riesling葡萄園，它是優良德國葡萄酒的代表，它們是萊茵高最為優雅細緻的代表，有長久陳年的實力，而隨著時光推逝，則會展現越發圓潤與均衡的風貌，最佳的明證就是整批自1748年留存至今的Riesling。','white/ew5','white/ew5-1','white/ew5-2','true'),(18,'K002','B005','A003','GRUNLACK RIESLING SPÄTLESE','Schloss Johannisberg','來自世界百大酒莊所珍釀，自苦寒又漫長的冬季之後展開，春天帶相當暖和，夏季的雨量恰到好處，充分展現出柔美的水果風味。',1580,0,10,'White Wine白酒','Germany 德國','2014','8.5','750','明亮的金黃色','香氣飽滿而細緻，帶有花香、熱帶水果芬芳','展現出集中的口感及柔美的水果風味','位於德國Rheingau萊茵高葡萄酒產區，是此區最具代表性的酒莊，目前已是喝德國白酒必得朝拜的酒廠，是當地最著名的地標，也是人文與葡萄酒薈萃之地。','white/ew6','white/ew6-1','white/ew6-2','true'),(19,'K003','B006','A004','ZUCCARDI BLANC DE BLANCS','Bodega Zuccardi Valle de Uco','Uco Valley具有理想的氣候和自然條件，可釀造出品質卓越的起泡酒。使用來自Tupungato 高海拔葡萄園的霞多麗葡萄釀製而成。',3470,0,10,'Sparkling Wine 氣泡酒','Argentina阿根廷','2012','12.5','750','黃綠色，帶有細而穩定的連續氣泡鏈。','帶有成熟的桃子和甜瓜、柑橘類水果和奶油，香氣完美結合，散發出優雅細膩的奶油味。','口感乾爽，棱角分明，餘味如激光般清新。','「我不再尋找完美的葡萄酒，而是尋找能夠真實表達其原產地的葡萄酒 」- 釀酒師Sebastián Zuccardi  ZUCCARDI 通過其每一款葡萄酒、其原產地的精髓、氣候、土壤、海拔和人類工作的獨特而完美的組合來表達。Zuccardi 葡萄酒的每一行都代表著一個強烈的概念、一種信念、一種致敬，是對葡萄園的忠實表達，每一款葡萄酒都力求獨特，釀造出品質卓越的氣泡酒。','sparkling/as1','sparkling/as1-1','sparkling/as1-2','true'),(20,'K003','B007','A002','Moët Impérial','Moët & Chandon','明亮清新的果香氣息，誘人的口感和優雅的成熟度，富有青蘋果及橘類水果的濃郁香氣，並擁有如花朵般的清爽氣息',970,0,10,'Sparkling Wine 氣泡酒','France 法國','NV','12.0','375','帶有優雅的金黃色澤，時而透露綠寶的光澤','香氣活潑，透露出清新白果香，柑橘果香，淡淡的檸檬花與優雅的奶油餅乾及新鮮堅果香','味蕾表現非常性感，濃郁又滑順的口感，圓潤細緻的境界，最後帶有清新爽口的感覺，達到將香檳最完美平衡的境界','“毫無疑問，這是Moët & Chandon的傳統遺產與先鋒精神。我們的品牌不僅以卓越釀造技藝著稱，更具有無與倫比的開創精神。從成功創新混調酒品，到全力打造新式釀造技藝，Moët & Chandon始終堅持與全世界共享香檳美酒的神奇魅力。”酩悅香檳的旗艦系列Impérial就是以皇帝拿破崙的稱號來命名，展現其不凡且卓越的精釀品質，如同皇帝拿破崙班，征服饕客的味蕾，完整呈現出三種香檳葡萄品種所代表的多樣性，表現出香檳區特有的濃郁性，讓全世界的香檳愛好者為之傾倒。','sparkling/ec1','sparkling/ec1-1','sparkling/ec1-2','true'),(21,'K003','B007','A002','Rosé Impérial','Moët & Chandon','Moët & Chandon Rosé Impérial可說是酩悅香檳中大膽性感的象徵。粉紅香檳最具代表性的特徵就是它浪漫的色澤、強烈的果香與讓人驚豔的味蕾表現。',2299,0,10,'Sparkling Wine 氣泡酒','France 法國','NV','12.0','750','浪漫的粉紅色酒汁，深受全球名媛仕女的喜愛。','強烈且無法抗拒的活潑的新鮮莓果香與淡淡花香，外加些許白胡椒辛香，表現出強度與厚度。','清新多汁的口感，隨之而來的是果香再加上些許草本香氣這一罕見有葡萄酒的濃郁花香。','“毫無疑問，這是Moët & Chandon的傳統遺產與先鋒精神。我們的品牌不僅以卓越釀造技藝著稱，更具有無與倫比的開創精神。從成功創新混調酒品，到全力打造新式釀造技藝，Moët & Chandon始終堅持與全世界共享香檳美酒的神奇魅力。”酩悅香檳的旗艦系列Impérial就是以皇帝拿破崙的稱號來命名，展現其不凡且卓越的精釀品質，如同皇帝拿破崙班，征服饕客的味蕾，完整呈現出三種香檳葡萄品種所代表的多樣性，表現出香檳區特有的濃郁性，讓全世界的香檳愛好者為之傾倒。','sparkling/ec2','sparkling/ec2-1','sparkling/ec2-2','true'),(22,'K003','B007','A002','Grand Vintage','Moët & Chandon','清新淡雅的淺黃色，細緻綿密又迷人持久的氣泡，清新的白色花朵香氣，逐漸流溢出柔和又金栗色的甜點香，隱約散發新鮮核桃與榛果的甜美氣息。',2588,0,10,'Sparkling Wine 氣泡酒','France 法國','2012','12.5','750','清新淡雅的淺黃色，明亮耀眼，散發綠色光暈。細緻綿密又迷人持久的氣泡','最初雅緻清新的白色花朵香氣，隱約散發新鮮核桃、榛果或者餅乾的甜美氣息','清香的酸味逐漸延伸，鮮明持久，留下粉色葡萄柚那般如碘與微酸的尾韻，令人精神一振','“毫無疑問，這是Moët & Chandon的傳統遺產與先鋒精神。我們的品牌不僅以卓越釀造技藝著稱，更具有無與倫比的開創精神。從成功創新混調酒品，到全力打造新式釀造技藝，Moët & Chandon始終堅持與全世界共享香檳美酒的神奇魅力。”酩悅香檳的旗艦系列Impérial就是以皇帝拿破崙的稱號來命名，展現其不凡且卓越的精釀品質，如同皇帝拿破崙班，征服饕客的味蕾，完整呈現出三種香檳葡萄品種所代表的多樣性，表現出香檳區特有的濃郁性，讓全世界的香檳愛好者為之傾倒。','sparkling/ec3','sparkling/ec3-1','sparkling/ec3-2','true'),(23,'K003','B007','A002','Grand Vintage Rosé','Moët & Chandon','複雜的浪漫-個性鮮明獨特的年份香檳，以優雅的成熟度、繁複的口感與流淌著超凡的魅力盡顯其高雅出眾，並完美地喚起了春天向夏天的微妙轉變。',2650,0,10,'Sparkling Wine 氣泡酒','France 法國','2012','12.5','750','珊瑚紅中散發橙色光暈。細緻綿密又迷人持久的氣泡','最初是粉色葡萄柚和血橙的爽朗清新，接著如櫻桃般帶核紅色果實的香氣逐漸蔓延，最後則散發出野草莓與大黃的植物香氣','初入口時柔順而絲滑。輕盈細緻的結構逐漸清晰，尾韻稍稍帶有李子與紫李等水果味','“毫無疑問，這是Moët & Chandon的傳統遺產與先鋒精神。我們的品牌不僅以卓越釀造技藝著稱，更具有無與倫比的開創精神。從成功創新混調酒品，到全力打造新式釀造技藝，Moët & Chandon始終堅持與全世界共享香檳美酒的神奇魅力。”酩悅香檳的旗艦系列Impérial就是以皇帝拿破崙的稱號來命名，展現其不凡且卓越的精釀品質，如同皇帝拿破崙班，征服饕客的味蕾，完整呈現出三種香檳葡萄品種所代表的多樣性，表現出香檳區特有的濃郁性，讓全世界的香檳愛好者為之傾倒。','sparkling/ec4','sparkling/ec4-1','sparkling/ec4-2','true'),(24,'K003','B004','A001','Conte Aymo','Marchesi Antinori','Conte Aymo 出生於蒙特尼薩莊園，採用黑比諾葡萄釀製。葡萄樹的典型性賦予了葡萄酒結構和個性。酒糟的長時間陳釀，結合紅色漿果的細膩香氣，使其成為一款複雜而優雅的葡萄酒。',2650,0,10,'Sparkling Wine 氣泡酒','Italy 義大利','2009','12.5','750','明亮的金色，帶有奶油狀的泡沫和細膩而持久的珍珠層','散發出典型的黑比諾香氣，帶有紅色漿果的香氣','在口感上，黑比諾特有的香氣賦予了和諧、優雅、複雜和平衡，在口中極其和諧和平衡','「每個年份、每個地塊、每個新想法，都意味著一個全新的開始，一段提升品質的新征程。」安東尼世家（Marchesi Antinori） 是世界上最古老的葡萄酒家族之一，同時也是意大利數一數二的葡萄酒集團，在全世界擁有多座獨立酒莊，其總部位於意大利托斯卡納（Tuscany）地區。家族的每一代傳人都親身參與到葡萄酒事業中，在秉承傳統的同時勇於創新，逐漸將安東尼世家打造成一個版圖遍及新舊世界的葡萄酒帝國。','sparkling/es1','sparkling/es1-1','sparkling/es1-2','true'),(25,'K003','B004','A001','Cuvée Royale','Marchesi Antinori','精心選用Tenuta Montenisa 的葡萄，打造出前所未有的珍貴和諧，具有極強的表現力和優雅氣質，增強了Brut典型的活力。',1190,0,10,'Sparkling Wine 氣泡酒','Italy義大利','NV','12.5','750','淺黃色，帶有奶油色的氣泡和優雅而持久的光澤','散發出白桃、蘋果和烤麵包的濃郁香氣','細膩而持久的泡沫，使口感呈現出奶油般美味的質地，並點綴著明亮的酸度，並增強了Brut典型的活力','「每個年份、每個地塊、每個新想法，都意味著一個全新的開始，一段提升品質的新征程。」安東尼世家（Marchesi Antinori） 是世界上最古老的葡萄酒家族之一，同時也是意大利數一數二的葡萄酒集團，在全世界擁有多座獨立酒莊，其總部位於意大利托斯卡納（Tuscany）地區。家族的每一代傳人都親身參與到葡萄酒事業中，在秉承傳統的同時勇於創新，逐漸將安東尼世家打造成一個版圖遍及新舊世界的葡萄酒帝國。','sparkling/es2','sparkling/es2-1','sparkling/es2-2','true'),(26,'K003','B004','A001','Blanc de Blancs','Marchesi Antinori','精心選用CHARDONNAY 的葡萄，打造優雅清新的佳釀。在酒糟上的長時間停留使葡萄酒具有活潑的花香和果味，平衡和細膩。',890,0,10,'Sparkling Wine 氣泡酒','Italy義大利','NV','12.5','750','淡稻草黃色，帶有奶油狀泡沫和細膩而持久的泡沫','散發出青蘋果和白果肉桃子、紫藤和麵包皮的香氣','在口感上，賦予活力和新鮮感，以其平衡和顯著的優雅而著稱','「每個年份、每個地塊、每個新想法，都意味著一個全新的開始，一段提升品質的新征程。」安東尼世家（Marchesi Antinori） 是世界上最古老的葡萄酒家族之一，同時也是意大利數一數二的葡萄酒集團，在全世界擁有多座獨立酒莊，其總部位於意大利托斯卡納（Tuscany）地區。家族的每一代傳人都親身參與到葡萄酒事業中，在秉承傳統的同時勇於創新，逐漸將安東尼世家打造成一個版圖遍及新舊世界的葡萄酒帝國。','sparkling/es3','sparkling/es3-1','sparkling/es3-2','true'),(27,'K003','B008','A003','Peter Lauer','Fürst von Metternich','無與倫比的高貴外觀和口感，優雅地展現出細緻入微的香氣，散發出令人無法抗拒的香氣，並以其活潑的花香味引人入勝。',450,0,10,'Sparkling Wine 氣泡酒','Germany 德國','1996','12.5','750','深邃的稻草色澤帶點金色映射','散發出香草味及無花果的香氣','帶有微妙的梨、甜瓜和紫薇李子的味道，質地滑順','近 200 年的成功歷史代表了 Fürst von Metternich 品牌，其根源可以追溯到著名的萊茵高約翰尼斯堡城堡。約翰尼斯貝格城堡被認為是德國雷司令文化的搖籃，也是世界上最古老的雷司令葡萄園。19 世紀初，著名外交官馮·梅特涅親王 Prince von Metternich 的道路與萊茵高的約翰尼斯貝格Johannisberg相交。利用萊茵河水對太陽的反射、岩石儲存的溫暖以及土壤的特殊地質和礦物成分，為我們的每個品種創造出首屈一指的高品質單葡萄特釀。','sparkling/es4','sparkling/es4-1','sparkling/es4-2','true');
/*!40000 ALTER TABLE `product` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2021-06-19  4:27:46
