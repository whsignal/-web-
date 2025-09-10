-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: localhost    Database: zaishichang
-- ------------------------------------------------------
-- Server version	8.0.41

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
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `name` (`name`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=COMPACT;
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
  `id` int NOT NULL AUTO_INCREMENT,
  `group_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`) USING BTREE,
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`) USING BTREE,
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=COMPACT;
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
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`) USING BTREE,
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=68 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_permission`
--

LOCK TABLES `auth_permission` WRITE;
/*!40000 ALTER TABLE `auth_permission` DISABLE KEYS */;
INSERT INTO `auth_permission` VALUES (1,'Can add log entry',1,'add_logentry'),(2,'Can change log entry',1,'change_logentry'),(3,'Can delete log entry',1,'delete_logentry'),(4,'Can add permission',2,'add_permission'),(5,'Can change permission',2,'change_permission'),(6,'Can delete permission',2,'delete_permission'),(7,'Can add group',3,'add_group'),(8,'Can change group',3,'change_group'),(9,'Can delete group',3,'delete_group'),(10,'Can add user',4,'add_user'),(11,'Can change user',4,'change_user'),(12,'Can delete user',4,'delete_user'),(13,'Can add content type',5,'add_contenttype'),(14,'Can change content type',5,'change_contenttype'),(15,'Can delete content type',5,'delete_contenttype'),(16,'Can add 商品',6,'add_goodsinfo'),(17,'Can change 商品',6,'change_goodsinfo'),(18,'Can delete 商品',6,'delete_goodsinfo'),(19,'Can add 商品类型',7,'add_typeinfo'),(20,'Can change 商品类型',7,'change_typeinfo'),(21,'Can delete 商品类型',7,'delete_typeinfo'),(22,'Can add 评论回复',8,'add_contentchart'),(23,'Can change 评论回复',8,'change_contentchart'),(24,'Can delete 评论回复',8,'delete_contentchart'),(25,'Can add 商品评论',9,'add_goodscontent'),(26,'Can change 商品评论',9,'change_goodscontent'),(27,'Can delete 商品评论',9,'delete_goodscontent'),(28,'Can add 用户信息',10,'add_userinfo'),(29,'Can change 用户信息',10,'change_userinfo'),(30,'Can delete 用户信息',10,'delete_userinfo'),(31,'Can add 用户浏览记录',11,'add_goodsbrowser'),(32,'Can change 用户浏览记录',11,'change_goodsbrowser'),(33,'Can delete 用户浏览记录',11,'delete_goodsbrowser'),(34,'Can add 用户消息',12,'add_information'),(35,'Can change 用户消息',12,'change_information'),(36,'Can delete 用户消息',12,'delete_information'),(37,'Can add 退款订单',13,'add_tuihuoinfo'),(38,'Can change 退款订单',13,'change_tuihuoinfo'),(39,'Can delete 退款订单',13,'delete_tuihuoinfo'),(40,'Can add session',14,'add_session'),(41,'Can change session',14,'change_session'),(42,'Can delete session',14,'delete_session'),(43,'Can add 购物车',15,'add_cartinfo'),(44,'Can change 购物车',15,'change_cartinfo'),(45,'Can delete 购物车',15,'delete_cartinfo'),(46,'Can add 付款订单',16,'add_orderdetailinfo'),(47,'Can change 付款订单',16,'change_orderdetailinfo'),(48,'Can delete 付款订单',16,'delete_orderdetailinfo'),(49,'Can add 未付款订单',17,'add_orderinfo'),(50,'Can change 未付款订单',17,'change_orderinfo'),(51,'Can delete 未付款订单',17,'delete_orderinfo'),(52,'Can view log entry',1,'view_logentry'),(53,'Can view permission',2,'view_permission'),(54,'Can view group',3,'view_group'),(55,'Can view user',4,'view_user'),(56,'Can view content type',5,'view_contenttype'),(57,'Can view session',14,'view_session'),(58,'Can view 购物车',15,'view_cartinfo'),(59,'Can view 商品',6,'view_goodsinfo'),(60,'Can view 商品类型',7,'view_typeinfo'),(61,'Can view 评论回复',8,'view_contentchart'),(62,'Can view 商品评论',9,'view_goodscontent'),(63,'Can view 用户信息',10,'view_userinfo'),(64,'Can view 用户浏览记录',11,'view_goodsbrowser'),(65,'Can view 用户消息',12,'view_information'),(66,'Can view 付款订单',16,'view_orderdetailinfo'),(67,'Can view 未付款订单',17,'view_orderinfo');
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
  `password` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `first_name` varchar(30) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `last_name` varchar(150) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `email` varchar(254) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `username` (`username`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user`
--

LOCK TABLES `auth_user` WRITE;
/*!40000 ALTER TABLE `auth_user` DISABLE KEYS */;
INSERT INTO `auth_user` VALUES (1,'pbkdf2_sha256$600000$5CZWuUVwZWv8V8q4kqCC12$gH+Y5YMduIM3fKh2LLmq0Ikr3Vd1jv3zpdaiwrMH3vc=','2025-04-11 13:31:49.900166',1,'admin','','','2753398955@qq.com',1,1,'2023-06-03 22:00:15.000000');
/*!40000 ALTER TABLE `auth_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user_groups`
--

DROP TABLE IF EXISTS `auth_user_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_groups` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `group_id` int NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`) USING BTREE,
  KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`) USING BTREE,
  CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=COMPACT;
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
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`) USING BTREE,
  KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`) USING BTREE,
  CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_user_permissions`
--

LOCK TABLES `auth_user_user_permissions` WRITE;
/*!40000 ALTER TABLE `auth_user_user_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user_user_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `df_cart_cartinfo`
--

DROP TABLE IF EXISTS `df_cart_cartinfo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `df_cart_cartinfo` (
  `id` int NOT NULL AUTO_INCREMENT,
  `count` int NOT NULL,
  `goods_id` int NOT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `df_cart_cartinfo_goods_id_4357294f_fk_df_goods_goodsinfo_id` (`goods_id`) USING BTREE,
  KEY `df_cart_cartinfo_user_id_db76e708_fk_df_user_userinfo_id` (`user_id`) USING BTREE,
  CONSTRAINT `df_cart_cartinfo_goods_id_4357294f_fk_df_goods_goodsinfo_id` FOREIGN KEY (`goods_id`) REFERENCES `df_goods_goodsinfo` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `df_cart_cartinfo_user_id_db76e708_fk_df_user_userinfo_id` FOREIGN KEY (`user_id`) REFERENCES `df_user_userinfo` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `df_cart_cartinfo`
--

LOCK TABLES `df_cart_cartinfo` WRITE;
/*!40000 ALTER TABLE `df_cart_cartinfo` DISABLE KEYS */;
INSERT INTO `df_cart_cartinfo` VALUES (21,1,9,10),(22,1,22,10);
/*!40000 ALTER TABLE `df_cart_cartinfo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `df_goods_contentchart`
--

DROP TABLE IF EXISTS `df_goods_contentchart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `df_goods_contentchart` (
  `id` int NOT NULL AUTO_INCREMENT,
  `isDelete` tinyint(1) NOT NULL,
  `ctitle` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `cusername` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `cusername1` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `ccontent_chart` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `date_publish` datetime(6) NOT NULL,
  `ccontent_id` int NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `df_goods_contentchar_ccontent_id_b10a0757_fk_df_goods_` (`ccontent_id`) USING BTREE,
  CONSTRAINT `df_goods_contentchar_ccontent_id_b10a0757_fk_df_goods_` FOREIGN KEY (`ccontent_id`) REFERENCES `df_goods_goodscontent` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `df_goods_contentchart`
--

LOCK TABLES `df_goods_contentchart` WRITE;
/*!40000 ALTER TABLE `df_goods_contentchart` DISABLE KEYS */;
/*!40000 ALTER TABLE `df_goods_contentchart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `df_goods_goodscontent`
--

DROP TABLE IF EXISTS `df_goods_goodscontent`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `df_goods_goodscontent` (
  `id` int NOT NULL AUTO_INCREMENT,
  `isDelete` tinyint(1) NOT NULL,
  `ctitle` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `cpic` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `cusername` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `clogo` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `cuser_content` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `date_publish` datetime(6) NOT NULL,
  `cgoodsname_id` int NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `df_goods_goodsconten_cgoodsname_id_a19f6072_fk_df_goods_` (`cgoodsname_id`) USING BTREE,
  CONSTRAINT `df_goods_goodsconten_cgoodsname_id_a19f6072_fk_df_goods_` FOREIGN KEY (`cgoodsname_id`) REFERENCES `df_goods_goodsinfo` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `df_goods_goodscontent`
--

LOCK TABLES `df_goods_goodscontent` WRITE;
/*!40000 ALTER TABLE `df_goods_goodscontent` DISABLE KEYS */;
INSERT INTO `df_goods_goodscontent` VALUES (1,0,'自行车','df_goods/image/2025/04/8.jpg','wanghan','images/yangmi.jpg','自行车不错哦！','2025-04-11 18:00:00.000000',7);
/*!40000 ALTER TABLE `df_goods_goodscontent` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `df_goods_goodsinfo`
--

DROP TABLE IF EXISTS `df_goods_goodsinfo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `df_goods_goodsinfo` (
  `id` int NOT NULL AUTO_INCREMENT,
  `isDelete` tinyint(1) NOT NULL,
  `gtitle` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `gpic` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `gprice` decimal(7,2) NOT NULL,
  `gunit` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `gclick` int NOT NULL,
  `gjianjie` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `gkucun` int NOT NULL,
  `gcontent` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `gtype_id` int NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `df_goods_goodsinfo_gtitle_8ec0f32b_uniq` (`gtitle`) USING BTREE,
  KEY `df_goods_goodsinfo_gtype_id_63a02cef_fk_df_goods_typeinfo_id` (`gtype_id`) USING BTREE,
  CONSTRAINT `df_goods_goodsinfo_gtype_id_63a02cef_fk_df_goods_typeinfo_id` FOREIGN KEY (`gtype_id`) REFERENCES `df_goods_typeinfo` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `df_goods_goodsinfo`
--

LOCK TABLES `df_goods_goodsinfo` WRITE;
/*!40000 ALTER TABLE `df_goods_goodsinfo` DISABLE KEYS */;
INSERT INTO `df_goods_goodsinfo` VALUES (1,0,'月亮与六便士','df_goods/image/2025/03/28/月亮与六便士.jpg',29.00,'wanghan',12,'8.5成新',10,'<p>【新华文轩】月亮与六便士 正版未删减毛姆代表作月亮和六便士外</p>',1),(3,0,'长袖T恤女','df_goods/image/2025/03/28/长袖T恤女.jpg',34.00,'wangyiran',5,'7成新',3,'<p>不规则斜领设计长袖T恤女秋季新款奢侈高级感打底衫修身显瘦上衣</p>',3),(4,0,'【晓艳推荐】考研英语你还在背单词','df_goods/image/2025/03/28/考研英语你还在背单词吗.jpg',48.00,'wanghan',16,'8.5成新',4,'<p>晓燕推荐】2026刘晓艳考研英语你还在背单词吗大雁教你语法长难句</p>',1),(5,0,'笔记本','df_goods/image/2025/04/09/笔记本电脑.jpg',1000.00,'wangyiran',2,'用了一个月',1,'<p>Lenovo/联想 小新 Air14轻薄便携学生商务办公游戏笔记本电脑</p>',6),(7,0,'自行车','df_goods/image/2025/04/09/自行车.jpg',200.00,'wangyiran',15,'性能很好，仅使用一学期',1,'<p>自行车成人女士轻便上班代步通勤男24寸26寸实心胎大学生校园单车</p>',4),(8,0,'红宝书','df_goods/image/2025/03/28/红宝书.png',45.00,'wanghan',6,'9.9成新',2,'<p>25版红宝书考研英语词汇红宝书2025考研英语考研词汇书红宝石正版</p>',1),(9,0,'盗墓笔记','df_goods/image/2025/03/28/盗墓笔记.jpg',269.00,'wanghan',10,'9.5成新',1,'<p>盗墓笔记全套13册 南派三叔著 侦探推理悬疑盗墓小说 推理小说</p>\r\n<p>一部复杂晦涩的神秘古卷、一群死于非命的士夫子，引发了一场波云诡谲的寻觅绝旅。<br>奇特的战国古墓、巧夺天工的云顶天宫、危机丛生的蛇沼鬼城、诡昇神秘的湖底古寨<br>天真无邪、王胖子、闷油瓶<br>七星疑梢、青眼狐尸、九头蛇柏、青銅神树、螭蛊、昆仑胎、墙串子、百足龙神、蛇王、人葬、雷王像、石中影⋯</p>',1),(10,0,'脆香米巧克力','df_goods/image/2025/03/28/脆香米巧克力.jpg',3.50,'wanghan',1,'买五赠二，多买多送',26,'<p>脆香米巧克力168g盒装牛奶白巧草莓味夹心巧克力送女友儿童零食</p>',5),(11,0,'方便面','df_goods/image/2025/03/28/方便面.jpg',3.50,'wangyiran',3,'3.5一包，买三赠一',12,'<p>白象好喝方便面老母鸡招牌猪骨牛肉汤面速食泡面台式袋装整箱批发</p>',5),(12,0,'果冻','df_goods/image/2025/03/28/果冻.jpg',5.00,'wangyiran',3,'五块一包，很好吃，北二543自提',10,'<p>满满板蒟蒻果冻网红0脂肪低卡果板果冻水果味解馋小零食1袋*30g</p>',5),(13,0,'可爱小狗夏短袖T恤','df_goods/image/2025/03/28/可爱小狗夏短袖T恤.jpg',67.00,'wangyiran',4,'9成新',5,'<p>日系复古植绒可爱小狗夏短袖T恤男女小众设计感大码300斤别致情侣</p>',3),(14,0,'POLO衫宽松星星涂鸦','df_goods/image/2025/03/28/POLO衫宽松星星涂鸦.jpg',45.00,'wangyiran',2,'9成新',5,'<p>女童夏季短袖t恤新款百搭衣服中大童POLO衫宽松星星涂鸦印花洋气</p>',3),(15,0,'旗袍改良','df_goods/image/2025/03/28/旗袍改良.jpg',90.00,'wangyiran',5,'9成新',7,'<p>大码旗袍改良新中式夏季国风少女改良旗袍收腰显瘦遮肉气质裙子</p>',3),(16,0,'电瓶车头盔','df_goods/image/2025/04/09/电动车头盔.jpg',39.00,'wanghan',5,'9成新',0,'<p>新国标3C认证电动摩托车头盔男女电瓶车防晒镜片夏四季通用安全帽</p>',4),(17,0,'电瓶车','df_goods/image/2025/04/09/电动车.jpg',999.00,'wanghan',4,'9成新',1,'<p>【北京专区】雅迪电动车钉钉Plus新国标电动自行车【门店自提】</p>',4),(18,0,'行李箱','df_goods/image/2025/04/09/行李箱.jpg',229.00,'wanghan',5,'9成新',0,'<p>行李箱拉杆箱女2025新款20寸登机学生密码皮箱子旅行结实耐用加厚</p>',4),(19,0,'蓝牙耳机','df_goods/image/2025/04/09/蓝牙耳机.jpg',99.99,'wangyiran',1,'用了2个月',1,'<p>华为FreeBuds SE 3无线蓝牙耳机42小时超长续航时尚拼接华为耳机</p>',6),(20,0,'蓝牙鼠标','df_goods/image/2025/04/09/蓝牙鼠标.jpg',88.00,'wanghan',0,'用了一个月',1,'<p>罗技轻音系列M221无线鼠标标办公滑鼠笔记本电脑女生粉色键盘套装</p>',6),(21,0,'华为手环10','df_goods/image/2025/04/09/华为手环10.jpg',130.00,'wanghan',1,'用了一个月',1,'<p>【新品】华为手环10智能手环专业睡眠分析情绪健康铝合金机身心率监测运动手环华为手表支持NFC手环9升级</p>',6),(22,0,'沈星回·光猎系列爆闪色纸','df_goods/image/2025/03/28/沈星回光猎系列爆闪色纸.jpg',36.00,'diezhi',11,'光猎周边上新啦！猎人小姐们快冲',6,'<p>色纸采用高清印刷再现与他的心动思念，以纸质和亚克力相结合的形式呈现，特选拉丝银葱垫底工艺搭配镭射包边，光线之下银河闪烁衬托着他的身影，局部点缀鎏彩工艺，更显精致。</p>',2),(23,0,'祁煜2025生日立绘立牌','df_goods/image/2025/03/28/祁煜2025生日立绘立牌.jpg',58.00,'diezhi',7,'祁煜生日立牌来啦！保镖小姐们还在等待什么~',3,'<p>为他的生日特别设计的立牌，采用组合形式，高清印刷，配合本次主题全新绘制了插画风背景和底座，局部点缀烫银工艺。</p>',2),(24,0,'沈星回2024生日马口铁徽章','df_goods/image/2025/03/28/沈星回2024生日马口铁徽章.jpg',18.00,'diezhi',20,'本打算普通度过的悠悠常日，因为这次身边有你而变得特别',9,'<p>马口铁徽章采用75mm大直径尺寸,搭配高清印刷，展露夜空下的星光闪烁。配合本次生日主题特别选用了拉丝银葱垫底，愿璀璨的流星永远陪伴在你身侧。</p>',2),(26,0,'祁煜2025生日马口铁徽章','df_goods/image/2025/03/28/祁煜1jpg.jpg',18.00,'diezhi',4,'银葱垫底，搭配局部烫镭射工艺，勾勒海浪的波纹，极具收藏价值',2,'<p>采用75mm直径尺寸，高清印刷，定格他的身影</p>',2),(27,0,'鸿星尔克男运动外套','df_goods/image/2025/03/28/鸿星尔克男运动外套.jpg',109.00,'wangyiran',3,'9.5成新',1,'<p>种地吧同款 鸿星尔克男运动外套春秋款男女情侣学院风潮流风衣男</p>',3);
/*!40000 ALTER TABLE `df_goods_goodsinfo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `df_goods_typeinfo`
--

DROP TABLE IF EXISTS `df_goods_typeinfo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `df_goods_typeinfo` (
  `id` int NOT NULL AUTO_INCREMENT,
  `isDelete` tinyint(1) NOT NULL,
  `ttitle` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `df_goods_typeinfo`
--

LOCK TABLES `df_goods_typeinfo` WRITE;
/*!40000 ALTER TABLE `df_goods_typeinfo` DISABLE KEYS */;
INSERT INTO `df_goods_typeinfo` VALUES (1,0,'书籍'),(2,0,'谷子'),(3,0,'衣物'),(4,0,'出行'),(5,0,'零食'),(6,0,'智能');
/*!40000 ALTER TABLE `df_goods_typeinfo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `df_order_orderdetailinfo`
--

DROP TABLE IF EXISTS `df_order_orderdetailinfo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `df_order_orderdetailinfo` (
  `id` int NOT NULL AUTO_INCREMENT,
  `price` decimal(6,2) NOT NULL,
  `count` int NOT NULL,
  `goods_id` int NOT NULL,
  `order_id` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `datatime` datetime(6) NOT NULL,
  `shopername` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `username` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `df_order_orderdetail_goods_id_d0acef4d_fk_df_goods_` (`goods_id`) USING BTREE,
  KEY `df_order_orderdetail_order_id_b91dcf67_fk_df_order_` (`order_id`) USING BTREE,
  CONSTRAINT `df_order_orderdetail_goods_id_d0acef4d_fk_df_goods_` FOREIGN KEY (`goods_id`) REFERENCES `df_goods_goodsinfo` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `df_order_orderdetail_order_id_b91dcf67_fk_df_order_` FOREIGN KEY (`order_id`) REFERENCES `df_order_orderinfo` (`oid`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `df_order_orderdetailinfo`
--

LOCK TABLES `df_order_orderdetailinfo` WRITE;
/*!40000 ALTER TABLE `df_order_orderdetailinfo` DISABLE KEYS */;
INSERT INTO `df_order_orderdetailinfo` VALUES (14,18.00,1,24,'2025041023592411','2025-04-10 23:59:24.354543','diezhi','wangyiran'),(15,3.50,4,10,'2025041023592411','2025-04-10 23:59:24.361543','wanghan','wangyiran'),(16,45.00,1,8,'2025041023592411','2025-04-10 23:59:24.365384','wanghan','wangyiran'),(17,58.00,1,23,'2025041101002710','2025-04-11 01:00:27.331219','diezhi','wanghan'),(18,90.00,1,15,'2025041101002710','2025-04-11 01:00:27.333220','wangyiran','wanghan'),(19,99.99,1,19,'2025041101002710','2025-04-11 01:00:27.335476','wangyiran','wanghan'),(20,48.00,1,4,'2025041113302111','2025-04-11 13:30:21.787713','wanghan','wangyiran'),(21,229.00,1,18,'2025041113302111','2025-04-11 13:30:21.795928','wanghan','wangyiran');
/*!40000 ALTER TABLE `df_order_orderdetailinfo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `df_order_orderinfo`
--

DROP TABLE IF EXISTS `df_order_orderinfo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `df_order_orderinfo` (
  `oid` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `odate` datetime(6) NOT NULL,
  `oIsPay` tinyint(1) NOT NULL,
  `ototal` decimal(8,2) NOT NULL,
  `oaddress` varchar(150) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`oid`) USING BTREE,
  KEY `df_order_orderinfo_user_id_2d705949_fk_df_user_userinfo_id` (`user_id`) USING BTREE,
  CONSTRAINT `df_order_orderinfo_user_id_2d705949_fk_df_user_userinfo_id` FOREIGN KEY (`user_id`) REFERENCES `df_user_userinfo` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `df_order_orderinfo`
--

LOCK TABLES `df_order_orderinfo` WRITE;
/*!40000 ALTER TABLE `df_order_orderinfo` DISABLE KEYS */;
INSERT INTO `df_order_orderinfo` VALUES ('2025041023592411','2025-04-10 23:59:24.352544',0,87.00,'北京市西三环北路',11),('2025041101002710','2025-04-11 01:00:27.330219',0,257.99,'北京市西三环北路',10),('2025041113302111','2025-04-11 13:30:21.787713',0,287.00,'北京市西三环北路',11);
/*!40000 ALTER TABLE `df_order_orderinfo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `df_user_goodsbrowser`
--

DROP TABLE IF EXISTS `df_user_goodsbrowser`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `df_user_goodsbrowser` (
  `id` int NOT NULL AUTO_INCREMENT,
  `browser_time` datetime(6) NOT NULL,
  `good_id` int NOT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `df_user_goodsbrowser_good_id_81bbd6f5_fk_df_goods_goodsinfo_id` (`good_id`) USING BTREE,
  KEY `df_user_goodsbrowser_user_id_b7a661a4_fk_df_user_userinfo_id` (`user_id`) USING BTREE,
  CONSTRAINT `df_user_goodsbrowser_good_id_81bbd6f5_fk_df_goods_goodsinfo_id` FOREIGN KEY (`good_id`) REFERENCES `df_goods_goodsinfo` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `df_user_goodsbrowser_user_id_b7a661a4_fk_df_user_userinfo_id` FOREIGN KEY (`user_id`) REFERENCES `df_user_userinfo` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=67 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `df_user_goodsbrowser`
--

LOCK TABLES `df_user_goodsbrowser` WRITE;
/*!40000 ALTER TABLE `df_user_goodsbrowser` DISABLE KEYS */;
INSERT INTO `df_user_goodsbrowser` VALUES (54,'2025-04-11 00:04:34.375414',27,11),(58,'2025-04-11 01:17:56.195461',9,10),(59,'2025-04-11 01:39:38.322839',22,10),(60,'2025-04-11 01:39:48.246532',4,10),(61,'2025-04-11 09:53:01.169941',9,11),(62,'2025-04-11 11:02:27.029496',7,11),(63,'2025-04-11 10:19:20.059759',3,10),(64,'2025-04-11 10:36:34.080668',7,10),(65,'2025-04-11 13:29:44.477660',4,11),(66,'2025-04-11 13:29:53.369244',18,11);
/*!40000 ALTER TABLE `df_user_goodsbrowser` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `df_user_information`
--

DROP TABLE IF EXISTS `df_user_information`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `df_user_information` (
  `id` int NOT NULL AUTO_INCREMENT,
  `isDelete` tinyint(1) NOT NULL,
  `ctitle` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `cusername` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `cusername1` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `ccontent_chart` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `ccheck` tinyint(1) NOT NULL,
  `date_publish` datetime(6) NOT NULL,
  `cinformation_id` int NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `df_user_information_cinformation_id_ead36b05_fk_df_user_u` (`cinformation_id`) USING BTREE,
  CONSTRAINT `df_user_information_cinformation_id_ead36b05_fk_df_user_u` FOREIGN KEY (`cinformation_id`) REFERENCES `df_user_userinfo` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `df_user_information`
--

LOCK TABLES `df_user_information` WRITE;
/*!40000 ALTER TABLE `df_user_information` DISABLE KEYS */;
INSERT INTO `df_user_information` VALUES (1,0,'同学在吗','wanghan','wangyiran','自行车可以便宜一些吗',1,'2025-03-30 17:27:00.000000',11),(12,0,'','wangyiran','wanghan','可以小刀哦~',1,'2025-04-11 10:20:17.716377',10),(13,0,'','wanghan','wangyiran','150自提可以吗^ ^',1,'2025-04-11 10:38:07.731802',11),(14,0,'','wangyiran','wanghan','送你得了 呵呵^ ^',0,'2025-04-11 10:39:07.389188',10);
/*!40000 ALTER TABLE `df_user_information` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `df_user_userinfo`
--

DROP TABLE IF EXISTS `df_user_userinfo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `df_user_userinfo` (
  `id` int NOT NULL AUTO_INCREMENT,
  `uname` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `upwd` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `uemail` varchar(254) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `ushou` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `uaddress` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `uyoubian` varchar(6) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `uphone` varchar(11) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `uage` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `ucheck_passOrfail` tinyint(1) NOT NULL,
  `ulogo` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `uname_passOrfail` tinyint(1) NOT NULL,
  `upersonInf` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `urealname` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `usex` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `uzhengjian_img` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `uzhengjian_tel` varchar(18) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `uzhengjian_type` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `df_user_userinfo_uemail_da079075_uniq` (`uemail`) USING BTREE,
  UNIQUE KEY `df_user_userinfo_uname_feb27ea0_uniq` (`uname`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `df_user_userinfo`
--

LOCK TABLES `df_user_userinfo` WRITE;
/*!40000 ALTER TABLE `df_user_userinfo` DISABLE KEYS */;
INSERT INTO `df_user_userinfo` VALUES (9,'diezhi','7c4a8d09ca3762af61e59520943dc26494f8941b','12345@diezhi.com','','','','','',0,'default.jpg',1,'','','','','',''),(10,'wanghan','7c4a8d09ca3762af61e59520943dc26494f8941b','1221001036@cnu.edu.com','王晗','北京市西三环北路','00000','109827984','20',0,'images/yangmi.jpg',1,'随缘出屋','王晗','女','images/zhengjian_img/yangmi.jpg','1234567890','身份证'),(11,'wangyiran','7c4a8d09ca3762af61e59520943dc26494f8941b','1221001039@cnu.edu.com','王依然','北京市西三环北路','00000','13944907238','21',0,'images/linyunju.jpg',1,'出物回血','王依然','女','images/zhengjian_img/linyunju.jpg','123456789','身份证'),(12,'customer','customer123','customer@example.com','系统客服','系统客服中心','000000','13800000000','0',1,'default.jpg',1,'系统客服账号','系统客服','未知','','000000000000000000','身份证');
/*!40000 ALTER TABLE `df_user_userinfo` ENABLE KEYS */;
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
  `object_id` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci,
  `object_repr` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `action_flag` smallint unsigned NOT NULL,
  `change_message` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `content_type_id` int DEFAULT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`) USING BTREE,
  KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`) USING BTREE,
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=78 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_admin_log`
--

LOCK TABLES `django_admin_log` WRITE;
/*!40000 ALTER TABLE `django_admin_log` DISABLE KEYS */;
INSERT INTO `django_admin_log` VALUES (1,'2023-06-03 22:05:15.000000','1','书籍',1,'[{\"added\": {}}]',7,1),(2,'2023-06-03 22:05:24.000000','2','周边',1,'[{\"added\": {}}]',7,1),(3,'2023-06-03 22:05:31.000000','3','衣物',1,'[{\"added\": {}}]',7,1),(4,'2023-06-03 22:05:39.000000','4','出行',1,'[{\"added\": {}}]',7,1),(5,'2023-06-03 22:05:46.000000','5','零食',1,'[{\"added\": {}}]',7,1),(6,'2023-06-03 22:05:51.000000','6','智能',1,'[{\"added\": {}}]',7,1),(7,'2023-06-03 22:17:38.000000','1','123456',2,'[{\"changed\": {\"fields\": [\"usex\", \"uage\", \"upersonInf\", \"ulogo\", \"urealname\", \"uzhengjian_type\", \"uzhengjian_tel\", \"uzhengjian_img\", \"ucheck_passOrfail\"]}}]',10,1),(8,'2023-06-03 22:19:38.000000','2','STU001',2,'[{\"changed\": {\"fields\": [\"usex\", \"uage\", \"upersonInf\", \"ulogo\", \"urealname\", \"uzhengjian_type\", \"uzhengjian_tel\", \"uzhengjian_img\", \"ushou\", \"uaddress\", \"uyoubian\", \"uphone\"]}}]',10,1),(9,'2023-06-03 22:28:23.000000','1','三国演义',1,'[{\"added\": {}}]',9,1),(10,'2023-06-03 22:33:47.000000','2345678909876','碎花裙',1,'[{\"added\": {}}]',17,1),(11,'2023-06-03 22:33:56.000000','1','三国演义',1,'[{\"added\": {}}]',16,1),(12,'2023-06-03 22:53:14.000000','4','python编程',1,'[{\"added\": {}}]',6,1),(13,'2023-06-03 22:54:36.000000','1','三国演义',2,'[{\"changed\": {\"fields\": [\"gpic\", \"gcontent\"]}}]',6,1),(14,'2023-06-03 22:55:17.000000','3','裙子',2,'[{\"changed\": {\"fields\": [\"gpic\", \"gcontent\"]}}]',6,1),(15,'2023-06-03 22:55:30.000000','2','热水壶',2,'[{\"changed\": {\"fields\": [\"gpic\", \"gcontent\"]}}]',6,1),(16,'2023-06-03 22:55:58.000000','1','三国演义',2,'[{\"changed\": {\"fields\": [\"gpic\"]}}]',6,1),(17,'2023-06-03 23:15:09.000000','1','三国演义',2,'[{\"changed\": {\"fields\": [\"gpic\"]}}]',6,1),(18,'2023-06-03 23:15:23.000000','4','python编程',2,'[{\"changed\": {\"fields\": [\"gpic\"]}}]',6,1),(19,'2023-06-03 23:15:35.000000','3','裙子',2,'[{\"changed\": {\"fields\": [\"gpic\"]}}]',6,1),(20,'2023-06-03 23:15:46.000000','2','热水壶',2,'[{\"changed\": {\"fields\": [\"gpic\"]}}]',6,1),(21,'2023-06-03 23:16:44.000000','2','STU001',2,'[{\"changed\": {\"fields\": [\"ulogo\"]}}]',10,1),(22,'2023-06-03 20:31:49.000000','7','user1',2,'[{\"changed\": {\"fields\": [\"ucheck_passOrfail\"]}}]',10,1),(23,'2025-03-28 15:48:22.474368','25','摇摇车',3,'',6,1),(24,'2025-03-28 15:48:56.273313','2','热水壶',3,'',6,1),(25,'2025-03-28 16:00:17.029353','7','谷子',1,'[{\"added\": {}}]',7,1),(26,'2025-03-28 16:01:09.370853','26','祁煜2025生日马口铁徽章',1,'[{\"added\": {}}]',6,1),(27,'2025-03-28 16:11:35.863327','9','盗墓笔记',2,'[{\"changed\": {\"fields\": [\"\\u5546\\u54c1\\u540d\\u79f0\", \"\\u5546\\u54c1\\u56fe\\u7247\", \"\\u5546\\u54c1\\u4ef7\\u683c\", \"\\u5356\\u5bb6\\u6635\\u79f0\", \"\\u7b80\\u4ecb\", \"\\u8be6\\u60c5\"]}}]',6,1),(28,'2025-03-28 16:15:01.826889','8','红宝书',2,'[{\"changed\": {\"fields\": [\"\\u5546\\u54c1\\u540d\\u79f0\", \"\\u5546\\u54c1\\u56fe\\u7247\", \"\\u5356\\u5bb6\\u6635\\u79f0\", \"\\u5e93\\u5b58\", \"\\u8be6\\u60c5\"]}}]',6,1),(29,'2025-03-28 16:17:14.657883','4','【晓艳老师倾情推荐】考研英语你还在背单词',2,'[{\"changed\": {\"fields\": [\"\\u5546\\u54c1\\u540d\\u79f0\", \"\\u5546\\u54c1\\u4ef7\\u683c\", \"\\u5356\\u5bb6\\u6635\\u79f0\", \"\\u7b80\\u4ecb\", \"\\u8be6\\u60c5\"]}}]',6,1),(30,'2025-03-28 16:17:37.442866','4','【晓艳推荐】考研英语你还在背单词',2,'[{\"changed\": {\"fields\": [\"\\u5546\\u54c1\\u540d\\u79f0\"]}}]',6,1),(31,'2025-03-28 16:17:50.831150','4','【晓艳推荐】考研英语你还在背单词',2,'[{\"changed\": {\"fields\": [\"\\u5546\\u54c1\\u56fe\\u7247\"]}}]',6,1),(32,'2025-03-28 16:19:22.792663','1','月亮与六便士',2,'[{\"changed\": {\"fields\": [\"\\u5546\\u54c1\\u540d\\u79f0\", \"\\u5546\\u54c1\\u56fe\\u7247\", \"\\u5546\\u54c1\\u4ef7\\u683c\", \"\\u5356\\u5bb6\\u6635\\u79f0\", \"\\u7b80\\u4ecb\", \"\\u5e93\\u5b58\", \"\\u8be6\\u60c5\"]}}]',6,1),(33,'2025-03-28 16:20:42.916739','26','祁煜2025生日马口铁徽章',2,'[{\"changed\": {\"fields\": [\"\\u5206\\u7c7b\"]}}]',6,1),(34,'2025-03-28 16:20:54.106733','7','谷子',3,'',7,1),(35,'2025-03-28 16:21:03.777849','2','谷子',2,'[{\"changed\": {\"fields\": [\"\\u5206\\u7c7b\"]}}]',7,1),(36,'2025-03-28 16:26:12.833239','24','沈星回2024生日马口铁徽章',2,'[{\"changed\": {\"fields\": [\"\\u5546\\u54c1\\u540d\\u79f0\", \"\\u5546\\u54c1\\u56fe\\u7247\", \"\\u5546\\u54c1\\u4ef7\\u683c\", \"\\u5356\\u5bb6\\u6635\\u79f0\", \"\\u7b80\\u4ecb\", \"\\u5e93\\u5b58\", \"\\u8be6\\u60c5\"]}}]',6,1),(37,'2025-03-28 16:35:04.124130','22','沈星回·光猎系列爆闪色纸',2,'[{\"changed\": {\"fields\": [\"\\u5546\\u54c1\\u540d\\u79f0\", \"\\u5546\\u54c1\\u56fe\\u7247\", \"\\u5546\\u54c1\\u4ef7\\u683c\", \"\\u5356\\u5bb6\\u6635\\u79f0\", \"\\u7b80\\u4ecb\", \"\\u8be6\\u60c5\"]}}]',6,1),(38,'2025-03-28 16:40:53.827914','23','祁煜2025生日立绘立牌',2,'[{\"changed\": {\"fields\": [\"\\u5546\\u54c1\\u540d\\u79f0\", \"\\u5546\\u54c1\\u56fe\\u7247\", \"\\u5546\\u54c1\\u4ef7\\u683c\", \"\\u5356\\u5bb6\\u6635\\u79f0\", \"\\u7b80\\u4ecb\", \"\\u5e93\\u5b58\", \"\\u8be6\\u60c5\"]}}]',6,1),(39,'2025-03-28 16:46:12.112009','15','旗袍改良',2,'[{\"changed\": {\"fields\": [\"\\u5546\\u54c1\\u540d\\u79f0\", \"\\u5546\\u54c1\\u56fe\\u7247\", \"\\u5546\\u54c1\\u4ef7\\u683c\", \"\\u5356\\u5bb6\\u6635\\u79f0\", \"\\u8be6\\u60c5\"]}}]',6,1),(40,'2025-03-28 16:47:43.121854','3','长袖T恤女',2,'[{\"changed\": {\"fields\": [\"\\u5546\\u54c1\\u540d\\u79f0\", \"\\u5546\\u54c1\\u56fe\\u7247\", \"\\u5356\\u5bb6\\u6635\\u79f0\", \"\\u7b80\\u4ecb\", \"\\u8be6\\u60c5\"]}}]',6,1),(41,'2025-03-28 16:48:51.846866','13','可爱小狗夏短袖T恤',2,'[{\"changed\": {\"fields\": [\"\\u5546\\u54c1\\u540d\\u79f0\", \"\\u5546\\u54c1\\u56fe\\u7247\", \"\\u5546\\u54c1\\u4ef7\\u683c\", \"\\u5356\\u5bb6\\u6635\\u79f0\", \"\\u8be6\\u60c5\"]}}]',6,1),(42,'2025-03-28 16:50:07.914830','14','POLO衫宽松星星涂鸦',2,'[{\"changed\": {\"fields\": [\"\\u5546\\u54c1\\u540d\\u79f0\", \"\\u5546\\u54c1\\u56fe\\u7247\", \"\\u5546\\u54c1\\u4ef7\\u683c\", \"\\u5356\\u5bb6\\u6635\\u79f0\", \"\\u8be6\\u60c5\"]}}]',6,1),(43,'2025-03-28 16:51:08.903980','27','鸿星尔克男运动外套',1,'[{\"added\": {}}]',6,1),(44,'2025-03-28 16:53:22.326096','5','零食',2,'[{\"changed\": {\"fields\": [\"\\u5206\\u7c7b\"]}}]',7,1),(45,'2025-03-28 16:55:29.547337','6','鹌鹑蛋',2,'[{\"changed\": {\"fields\": [\"\\u5546\\u54c1\\u540d\\u79f0\", \"\\u5546\\u54c1\\u56fe\\u7247\", \"\\u5546\\u54c1\\u4ef7\\u683c\", \"\\u5356\\u5bb6\\u6635\\u79f0\", \"\\u7b80\\u4ecb\", \"\\u8be6\\u60c5\"]}}]',6,1),(46,'2025-03-28 16:57:45.923954','11','方便面',2,'[{\"changed\": {\"fields\": [\"\\u5546\\u54c1\\u540d\\u79f0\", \"\\u5546\\u54c1\\u56fe\\u7247\", \"\\u5546\\u54c1\\u4ef7\\u683c\", \"\\u5356\\u5bb6\\u6635\\u79f0\", \"\\u7b80\\u4ecb\", \"\\u5e93\\u5b58\", \"\\u8be6\\u60c5\"]}}]',6,1),(47,'2025-03-28 16:59:17.283511','12','果冻',2,'[{\"changed\": {\"fields\": [\"\\u5546\\u54c1\\u540d\\u79f0\", \"\\u5546\\u54c1\\u56fe\\u7247\", \"\\u5546\\u54c1\\u4ef7\\u683c\", \"\\u5356\\u5bb6\\u6635\\u79f0\", \"\\u7b80\\u4ecb\", \"\\u5e93\\u5b58\", \"\\u8be6\\u60c5\"]}}]',6,1),(48,'2025-03-28 17:00:49.872830','10','脆香米巧克力',2,'[{\"changed\": {\"fields\": [\"\\u5546\\u54c1\\u540d\\u79f0\", \"\\u5546\\u54c1\\u56fe\\u7247\", \"\\u5546\\u54c1\\u4ef7\\u683c\", \"\\u5356\\u5bb6\\u6635\\u79f0\", \"\\u7b80\\u4ecb\", \"\\u5e93\\u5b58\", \"\\u8be6\\u60c5\"]}}]',6,1),(49,'2025-04-09 19:12:01.826283','17','电瓶车',2,'[{\"changed\": {\"fields\": [\"\\u5546\\u54c1\\u540d\\u79f0\", \"\\u5546\\u54c1\\u56fe\\u7247\", \"\\u5546\\u54c1\\u4ef7\\u683c\", \"\\u5356\\u5bb6\\u6635\\u79f0\", \"\\u5e93\\u5b58\", \"\\u8be6\\u60c5\"]}}]',6,1),(50,'2025-04-09 19:14:56.621112','7','自行车',2,'[{\"changed\": {\"fields\": [\"\\u5546\\u54c1\\u56fe\\u7247\", \"\\u5546\\u54c1\\u4ef7\\u683c\", \"\\u5356\\u5bb6\\u6635\\u79f0\", \"\\u7b80\\u4ecb\", \"\\u8be6\\u60c5\"]}}]',6,1),(51,'2025-04-09 19:17:15.678593','16','电瓶车头盔',2,'[{\"changed\": {\"fields\": [\"\\u5546\\u54c1\\u56fe\\u7247\", \"\\u5356\\u5bb6\\u6635\\u79f0\", \"\\u5e93\\u5b58\", \"\\u8be6\\u60c5\"]}}]',6,1),(52,'2025-04-09 19:20:10.739585','18','行李箱',2,'[{\"changed\": {\"fields\": [\"\\u5546\\u54c1\\u540d\\u79f0\", \"\\u5546\\u54c1\\u56fe\\u7247\", \"\\u5356\\u5bb6\\u6635\\u79f0\", \"\\u8be6\\u60c5\"]}}]',6,1),(53,'2025-04-09 19:22:42.794228','5','笔记本',2,'[{\"changed\": {\"fields\": [\"\\u5546\\u54c1\\u56fe\\u7247\", \"\\u5546\\u54c1\\u4ef7\\u683c\", \"\\u5356\\u5bb6\\u6635\\u79f0\", \"\\u5e93\\u5b58\", \"\\u8be6\\u60c5\"]}}]',6,1),(54,'2025-04-09 19:29:06.264412','21','华为手环10',2,'[{\"changed\": {\"fields\": [\"\\u5546\\u54c1\\u540d\\u79f0\", \"\\u5546\\u54c1\\u56fe\\u7247\", \"\\u5546\\u54c1\\u4ef7\\u683c\", \"\\u5356\\u5bb6\\u6635\\u79f0\", \"\\u8be6\\u60c5\"]}}]',6,1),(55,'2025-04-09 19:30:36.628168','19','蓝牙耳机',2,'[{\"changed\": {\"fields\": [\"\\u5546\\u54c1\\u56fe\\u7247\", \"\\u5546\\u54c1\\u4ef7\\u683c\", \"\\u5356\\u5bb6\\u6635\\u79f0\", \"\\u5e93\\u5b58\", \"\\u8be6\\u60c5\"]}}]',6,1),(56,'2025-04-09 19:32:08.837448','20','蓝牙鼠标',2,'[{\"changed\": {\"fields\": [\"\\u5546\\u54c1\\u540d\\u79f0\", \"\\u5546\\u54c1\\u56fe\\u7247\", \"\\u5356\\u5bb6\\u6635\\u79f0\", \"\\u5e93\\u5b58\", \"\\u8be6\\u60c5\"]}}]',6,1),(57,'2025-04-09 19:42:18.956008','11','wangyiran',2,'[{\"changed\": {\"fields\": [\"\\u6027\\u522b\", \"\\u5e74\\u9f84\", \"\\u4e2a\\u4eba\\u7b80\\u4ecb\", \"\\u7528\\u6237\\u5bc6\\u7801\", \"\\u771f\\u5b9e\\u59d3\\u540d\", \"\\u8bc1\\u4ef6\\u7c7b\\u578b\", \"\\u8bc1\\u4ef6\\u53f7\\u7801\", \"\\u8bc1\\u4ef6\\u56fe\\u7247\", \"\\u6536\\u8d27\\u540d\\u79f0\", \"\\u5730\\u5740\", \"\\u90ae\\u7f16\", \"\\u624b\\u673a\\u53f7\"]}}]',10,1),(58,'2025-04-09 19:43:30.382518','11','wangyiran',2,'[{\"changed\": {\"fields\": [\"\\u7528\\u6237\\u5934\\u50cf\"]}}]',10,1),(59,'2025-04-09 19:46:53.614833','10','wanghan',2,'[{\"changed\": {\"fields\": [\"\\u6027\\u522b\", \"\\u5e74\\u9f84\", \"\\u4e2a\\u4eba\\u7b80\\u4ecb\", \"\\u7528\\u6237\\u5bc6\\u7801\", \"\\u771f\\u5b9e\\u59d3\\u540d\", \"\\u8bc1\\u4ef6\\u7c7b\\u578b\", \"\\u8bc1\\u4ef6\\u53f7\\u7801\", \"\\u8bc1\\u4ef6\\u56fe\\u7247\", \"\\u6536\\u8d27\\u540d\\u79f0\", \"\\u5730\\u5740\", \"\\u90ae\\u7f16\", \"\\u624b\\u673a\\u53f7\"]}}]',10,1),(60,'2025-04-09 19:50:17.355211','11','wangyiran',2,'[{\"changed\": {\"fields\": [\"\\u7528\\u6237\\u5bc6\\u7801\"]}}]',10,1),(61,'2025-04-09 19:51:17.739308','11','wangyiran',2,'[{\"changed\": {\"fields\": [\"\\u7528\\u6237\\u5bc6\\u7801\"]}}]',10,1),(62,'2025-04-09 20:04:04.230962','10','wanghan',2,'[{\"changed\": {\"fields\": [\"\\u7528\\u6237\\u5bc6\\u7801\"]}}]',10,1),(63,'2025-04-09 20:05:01.831009','10','wanghan',2,'[{\"changed\": {\"fields\": [\"\\u7528\\u6237\\u5934\\u50cf\"]}}]',10,1),(64,'2025-04-09 21:13:00.557945','6','customer',3,'',10,1),(65,'2025-04-09 21:13:00.567659','5','123aaa',3,'',10,1),(66,'2025-04-09 21:13:00.567659','2','STU001',3,'',10,1),(67,'2025-04-09 21:13:00.567659','1','123456',3,'',10,1),(68,'2025-04-09 21:13:07.477085','8','zhenght',3,'',10,1),(69,'2025-04-09 21:13:07.487081','7','user1',3,'',10,1),(70,'2025-04-09 21:29:47.731701','2025040921144910','wanghan在的订单2025-04-09 21:14:49.985766',3,'',17,1),(71,'2025-04-09 21:30:16.037667','4','自行车',3,'',9,1),(72,'2025-04-09 21:30:16.037667','3','自行车',3,'',9,1),(73,'2025-04-09 21:30:16.048136','2','被讨厌的勇气',3,'',9,1),(74,'2025-04-09 21:30:16.050210','1','活着',3,'',9,1),(75,'2025-04-09 21:30:54.369576','16','电瓶车头盔',2,'[{\"changed\": {\"fields\": [\"\\u5356\\u5bb6\\u6635\\u79f0\"]}}]',6,1),(76,'2025-04-11 10:01:47.277582','1','自行车',2,'[{\"changed\": {\"fields\": [\"\\u4e0a\\u4f20\\u56fe\\u7247\", \"\\u4e70\\u5bb6\\u5934\\u50cf\"]}}]',9,1),(77,'2025-04-11 13:32:14.007659','6','鹌鹑蛋',3,'',6,1);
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
  `app_label` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `model` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_content_type`
--

LOCK TABLES `django_content_type` WRITE;
/*!40000 ALTER TABLE `django_content_type` DISABLE KEYS */;
INSERT INTO `django_content_type` VALUES (1,'admin','logentry'),(3,'auth','group'),(2,'auth','permission'),(4,'auth','user'),(5,'contenttypes','contenttype'),(15,'df_cart','cartinfo'),(8,'df_goods','contentchart'),(9,'df_goods','goodscontent'),(6,'df_goods','goodsinfo'),(7,'df_goods','typeinfo'),(16,'df_order','orderdetailinfo'),(17,'df_order','orderinfo'),(11,'df_user','goodsbrowser'),(12,'df_user','information'),(13,'df_user','tuihuoinfo'),(10,'df_user','userinfo'),(14,'sessions','session');
/*!40000 ALTER TABLE `django_content_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_migrations`
--

DROP TABLE IF EXISTS `django_migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_migrations` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_migrations`
--

LOCK TABLES `django_migrations` WRITE;
/*!40000 ALTER TABLE `django_migrations` DISABLE KEYS */;
INSERT INTO `django_migrations` VALUES (1,'contenttypes','0001_initial','2022-03-22 21:57:41.113511'),(2,'auth','0001_initial','2022-03-22 21:57:43.787299'),(3,'admin','0001_initial','2023-06-03 21:57:44.000000'),(4,'admin','0002_logentry_remove_auto_add','2023-06-03 21:57:44.000000'),(5,'contenttypes','0002_remove_content_type_name','2023-06-03 21:57:44.000000'),(6,'auth','0002_alter_permission_name_max_length','2023-06-03 21:57:44.000000'),(7,'auth','0003_alter_user_email_max_length','2023-06-03 21:57:44.000000'),(8,'auth','0004_alter_user_username_opts','2023-06-03 21:57:44.000000'),(9,'auth','0005_alter_user_last_login_null','2023-06-03 21:57:44.000000'),(10,'auth','0006_require_contenttypes_0002','2023-06-03 21:57:44.000000'),(11,'auth','0007_alter_validators_add_error_messages','2023-06-03 21:57:44.000000'),(12,'auth','0008_alter_user_username_max_length','2023-06-03 21:57:44.000000'),(13,'auth','0009_alter_user_last_name_max_length','2023-06-03 21:57:44.000000'),(14,'df_goods','0001_initial','2023-06-03 21:59:14.000000'),(15,'df_goods','0002_auto_20220322_2157','2023-06-03 21:59:14.000000'),(16,'df_user','0001_initial','2023-06-03 21:59:14.000000'),(17,'df_user','0002_auto_20220322_2157','2023-06-03 21:59:14.000000'),(18,'df_cart','0001_initial','2023-06-03 21:59:14.000000'),(19,'df_cart','0002_auto_20220322_2157','2023-06-03 21:59:14.000000'),(20,'df_order','0001_initial','2023-06-03 21:59:14.000000'),(21,'df_order','0002_auto_20220322_2157','2023-06-03 21:59:14.000000'),(22,'sessions','0001_initial','2023-06-03 21:59:14.000000'),(23,'admin','0003_logentry_add_action_flag_choices','2023-06-05 19:56:10.564782'),(24,'auth','0010_alter_group_name_max_length','2023-06-05 19:56:10.672034'),(25,'auth','0011_update_proxy_permissions','2023-06-05 19:56:10.692030'),(26,'df_goods','0003_auto_20230603_1632','2023-06-05 19:56:10.705089');
/*!40000 ALTER TABLE `django_migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_session`
--

DROP TABLE IF EXISTS `django_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_session` (
  `session_key` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `session_data` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`) USING BTREE,
  KEY `django_session_expire_date_a5c62663` (`expire_date`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_session`
--

LOCK TABLES `django_session` WRITE;
/*!40000 ALTER TABLE `django_session` DISABLE KEYS */;
INSERT INTO `django_session` VALUES ('2c3rh6wsy51m4wn3xcyg2dlg9y02jgnz','MDE0NjVkNDQ5N2ZlYjQ3MjdlZmNmZTdiZGZhOWQ0NGY2YmQyNDE5ODp7InZlcmlmeWNvZGUiOiJDZThqIiwidXNlcl9pZCI6MSwidXNlcl9uYW1lIjoiMTIzNDU2In0=','2023-06-03 22:32:17.000000'),('7y3lu8nbdiklr7nemypnc218lzdcts67','OTE2NmZjYmQ4NDkzOTRiMmU4MzI3YzY4MDA3NmFkNTVmMDVhZDE5ODp7InZlcmlmeWNvZGUiOiJiYTZ2IiwidXNlcl9pZCI6MiwidXNlcl9uYW1lIjoiU1RVMDAxIn0=','2023-06-03 20:45:58.000000'),('b3kmpt0ahayuaxpb1a507lb3fn2kwwze','M2U3NDBjMTQ3MmY2ODc2ZGUyZWYyMDVkMTViOTg3ZTI1N2QzNjcxZDp7InZlcmlmeWNvZGUiOiJzM25lIiwidXNlcl9pZCI6MiwidXNlcl9uYW1lIjoiU1RVMDAxIn0=','2023-06-03 21:26:34.000000'),('cfj9ma48ql8uohbxpmz8fa9ppbubr6ik','YzdhODYyOTBhYWNiOTgwMTcxNjU1NzFlOWFiZDc3NGRlMDNjYzYwZTp7InZlcmlmeWNvZGUiOiI1SDM2IiwidXNlcl9pZCI6MiwidXNlcl9uYW1lIjoiU1RVMDAxIn0=','2023-06-03 17:33:58.000000'),('ff2eumbnydhk267bnsih7rdj5na3m0en','MDA2MGQ2MGYxMmY4N2Q5NWU0OTc5Njk1MWJiZWNjYjE4MWExN2YyNzp7InZlcmlmeWNvZGUiOiJaOUk0In0=','2023-06-03 23:24:50.000000'),('n8f1hoovumlv70bn0vgwn3xaqxk5px3v','ODJkZTNjZWU5OTI5MGVhODMzMTM5MDQyN2Y4ZjBjNWZlM2FiYTBmZDp7InZlcmlmeWNvZGUiOiJzOG53In0=','2023-06-18 22:15:36.928319'),('ww02czbadrt061c8xvt3ewcyan7l0qjp','OGVkMmNiZTQ3OWU2YThkZDUwNmQyNzhmNDAwMWI3N2Q4ODZhMDA1MDp7InZlcmlmeWNvZGUiOiJZRzJZIiwiX2F1dGhfdXNlcl9pZCI6IjEiLCJfYXV0aF91c2VyX2JhY2tlbmQiOiJkamFuZ28uY29udHJpYi5hdXRoLmJhY2tlbmRzLk1vZGVsQmFja2VuZCIsIl9hdXRoX3VzZXJfaGFzaCI6IjZmNTkyNzY0MTA1MTI4MjVkN2MxYzJhMjkyOWI5YTg5MzQ3Y2JjNmEiLCJfbWVudXMiOiJbe1wibmFtZVwiOiBcIlxcdTU1NDZcXHU1NGMxXCIsIFwiaWNvblwiOiBcImZhciBmYS1jaXJjbGVcIiwgXCJtb2RlbHNcIjogW3tcIm5hbWVcIjogXCJcXHU1NTQ2XFx1NTRjMVwiLCBcImljb25cIjogXCJmYXIgZmEtY2lyY2xlXCIsIFwidXJsXCI6IFwiL2FkbWluL2RmX2dvb2RzL2dvb2RzaW5mby9cIiwgXCJhZGRVcmxcIjogXCIvYWRtaW4vZGZfZ29vZHMvZ29vZHNpbmZvL2FkZC9cIiwgXCJicmVhZGNydW1ic1wiOiBbe1wibmFtZVwiOiBcIlxcdTU1NDZcXHU1NGMxXCIsIFwiaWNvblwiOiBcImZhciBmYS1jaXJjbGVcIn0sIHtcIm5hbWVcIjogXCJcXHU1NTQ2XFx1NTRjMVwiLCBcImljb25cIjogXCJmYXIgZmEtY2lyY2xlXCJ9XSwgXCJlaWRcIjogMTAwMn0sIHtcIm5hbWVcIjogXCJcXHU1NTQ2XFx1NTRjMVxcdTdjN2JcXHU1NzhiXCIsIFwiaWNvblwiOiBcImZhciBmYS1jaXJjbGVcIiwgXCJ1cmxcIjogXCIvYWRtaW4vZGZfZ29vZHMvdHlwZWluZm8vXCIsIFwiYWRkVXJsXCI6IFwiL2FkbWluL2RmX2dvb2RzL3R5cGVpbmZvL2FkZC9cIiwgXCJicmVhZGNydW1ic1wiOiBbe1wibmFtZVwiOiBcIlxcdTU1NDZcXHU1NGMxXCIsIFwiaWNvblwiOiBcImZhciBmYS1jaXJjbGVcIn0sIHtcIm5hbWVcIjogXCJcXHU1NTQ2XFx1NTRjMVxcdTdjN2JcXHU1NzhiXCIsIFwiaWNvblwiOiBcImZhciBmYS1jaXJjbGVcIn1dLCBcImVpZFwiOiAxMDAzfSwge1wibmFtZVwiOiBcIlxcdTU1NDZcXHU1NGMxXFx1OGJjNFxcdThiYmFcIiwgXCJpY29uXCI6IFwiZmFyIGZhLWNpcmNsZVwiLCBcInVybFwiOiBcIi9hZG1pbi9kZl9nb29kcy9nb29kc2NvbnRlbnQvXCIsIFwiYWRkVXJsXCI6IFwiL2FkbWluL2RmX2dvb2RzL2dvb2RzY29udGVudC9hZGQvXCIsIFwiYnJlYWRjcnVtYnNcIjogW3tcIm5hbWVcIjogXCJcXHU1NTQ2XFx1NTRjMVwiLCBcImljb25cIjogXCJmYXIgZmEtY2lyY2xlXCJ9LCB7XCJuYW1lXCI6IFwiXFx1NTU0NlxcdTU0YzFcXHU4YmM0XFx1OGJiYVwiLCBcImljb25cIjogXCJmYXIgZmEtY2lyY2xlXCJ9XSwgXCJlaWRcIjogMTAwNH1dLCBcIl93ZWlnaHRcIjogMCwgXCJlaWRcIjogMTAwMX0sIHtcIm5hbWVcIjogXCJcXHU3NTI4XFx1NjIzN1wiLCBcImljb25cIjogXCJmYXIgZmEtY2lyY2xlXCIsIFwibW9kZWxzXCI6IFt7XCJuYW1lXCI6IFwiXFx1NzUyOFxcdTYyMzdcXHU0ZmUxXFx1NjA2ZlwiLCBcImljb25cIjogXCJmYXIgZmEtY2lyY2xlXCIsIFwidXJsXCI6IFwiL2FkbWluL2RmX3VzZXIvdXNlcmluZm8vXCIsIFwiYWRkVXJsXCI6IFwiL2FkbWluL2RmX3VzZXIvdXNlcmluZm8vYWRkL1wiLCBcImJyZWFkY3J1bWJzXCI6IFt7XCJuYW1lXCI6IFwiXFx1NzUyOFxcdTYyMzdcIiwgXCJpY29uXCI6IFwiZmFyIGZhLWNpcmNsZVwifSwge1wibmFtZVwiOiBcIlxcdTc1MjhcXHU2MjM3XFx1NGZlMVxcdTYwNmZcIiwgXCJpY29uXCI6IFwiZmFyIGZhLWNpcmNsZVwifV0sIFwiZWlkXCI6IDEwMDZ9LCB7XCJuYW1lXCI6IFwiXFx1NzUyOFxcdTYyMzdcXHU2ZDRmXFx1ODljOFxcdThiYjBcXHU1ZjU1XCIsIFwiaWNvblwiOiBcImZhciBmYS1jaXJjbGVcIiwgXCJ1cmxcIjogXCIvYWRtaW4vZGZfdXNlci9nb29kc2Jyb3dzZXIvXCIsIFwiYWRkVXJsXCI6IFwiL2FkbWluL2RmX3VzZXIvZ29vZHNicm93c2VyL2FkZC9cIiwgXCJicmVhZGNydW1ic1wiOiBbe1wibmFtZVwiOiBcIlxcdTc1MjhcXHU2MjM3XCIsIFwiaWNvblwiOiBcImZhciBmYS1jaXJjbGVcIn0sIHtcIm5hbWVcIjogXCJcXHU3NTI4XFx1NjIzN1xcdTZkNGZcXHU4OWM4XFx1OGJiMFxcdTVmNTVcIiwgXCJpY29uXCI6IFwiZmFyIGZhLWNpcmNsZVwifV0sIFwiZWlkXCI6IDEwMDd9LCB7XCJuYW1lXCI6IFwiXFx1OTAwMFxcdTZiM2VcXHU4YmEyXFx1NTM1NVwiLCBcImljb25cIjogXCJmYXIgZmEtY2lyY2xlXCIsIFwidXJsXCI6IFwiL2FkbWluL2RmX3VzZXIvdHVpaHVvaW5mby9cIiwgXCJhZGRVcmxcIjogXCIvYWRtaW4vZGZfdXNlci90dWlodW9pbmZvL2FkZC9cIiwgXCJicmVhZGNydW1ic1wiOiBbe1wibmFtZVwiOiBcIlxcdTc1MjhcXHU2MjM3XCIsIFwiaWNvblwiOiBcImZhciBmYS1jaXJjbGVcIn0sIHtcIm5hbWVcIjogXCJcXHU5MDAwXFx1NmIzZVxcdThiYTJcXHU1MzU1XCIsIFwiaWNvblwiOiBcImZhciBmYS1jaXJjbGVcIn1dLCBcImVpZFwiOiAxMDA4fV0sIFwiX3dlaWdodFwiOiAxLCBcImVpZFwiOiAxMDA1fSwge1wibmFtZVwiOiBcIlxcdThiYTJcXHU1MzU1XCIsIFwiaWNvblwiOiBcImZhciBmYS1jaXJjbGVcIiwgXCJtb2RlbHNcIjogW3tcIm5hbWVcIjogXCJcXHU0ZWQ4XFx1NmIzZVxcdThiYTJcXHU1MzU1XCIsIFwiaWNvblwiOiBcImZhciBmYS1jaXJjbGVcIiwgXCJ1cmxcIjogXCIvYWRtaW4vZGZfb3JkZXIvb3JkZXJkZXRhaWxpbmZvL1wiLCBcImFkZFVybFwiOiBcIi9hZG1pbi9kZl9vcmRlci9vcmRlcmRldGFpbGluZm8vYWRkL1wiLCBcImJyZWFkY3J1bWJzXCI6IFt7XCJuYW1lXCI6IFwiXFx1OGJhMlxcdTUzNTVcIiwgXCJpY29uXCI6IFwiZmFyIGZhLWNpcmNsZVwifSwge1wibmFtZVwiOiBcIlxcdTRlZDhcXHU2YjNlXFx1OGJhMlxcdTUzNTVcIiwgXCJpY29uXCI6IFwiZmFyIGZhLWNpcmNsZVwifV0sIFwiZWlkXCI6IDEwMTB9LCB7XCJuYW1lXCI6IFwiXFx1NjcyYVxcdTRlZDhcXHU2YjNlXFx1OGJhMlxcdTUzNTVcIiwgXCJpY29uXCI6IFwiZmFyIGZhLWNpcmNsZVwiLCBcInVybFwiOiBcIi9hZG1pbi9kZl9vcmRlci9vcmRlcmluZm8vXCIsIFwiYWRkVXJsXCI6IFwiL2FkbWluL2RmX29yZGVyL29yZGVyaW5mby9hZGQvXCIsIFwiYnJlYWRjcnVtYnNcIjogW3tcIm5hbWVcIjogXCJcXHU4YmEyXFx1NTM1NVwiLCBcImljb25cIjogXCJmYXIgZmEtY2lyY2xlXCJ9LCB7XCJuYW1lXCI6IFwiXFx1NjcyYVxcdTRlZDhcXHU2YjNlXFx1OGJhMlxcdTUzNTVcIiwgXCJpY29uXCI6IFwiZmFyIGZhLWNpcmNsZVwifV0sIFwiZWlkXCI6IDEwMTF9XSwgXCJfd2VpZ2h0XCI6IDIsIFwiZWlkXCI6IDEwMDl9LCB7XCJuYW1lXCI6IFwiXFx1OGQyZFxcdTcyNjlcXHU4ZjY2XCIsIFwiaWNvblwiOiBcImZhciBmYS1jaXJjbGVcIiwgXCJtb2RlbHNcIjogW3tcIm5hbWVcIjogXCJcXHU4ZDJkXFx1NzI2OVxcdThmNjZcIiwgXCJpY29uXCI6IFwiZmFyIGZhLWNpcmNsZVwiLCBcInVybFwiOiBcIi9hZG1pbi9kZl9jYXJ0L2NhcnRpbmZvL1wiLCBcImFkZFVybFwiOiBcIi9hZG1pbi9kZl9jYXJ0L2NhcnRpbmZvL2FkZC9cIiwgXCJicmVhZGNydW1ic1wiOiBbe1wibmFtZVwiOiBcIlxcdThkMmRcXHU3MjY5XFx1OGY2NlwiLCBcImljb25cIjogXCJmYXIgZmEtY2lyY2xlXCJ9LCB7XCJuYW1lXCI6IFwiXFx1OGQyZFxcdTcyNjlcXHU4ZjY2XCIsIFwiaWNvblwiOiBcImZhciBmYS1jaXJjbGVcIn1dLCBcImVpZFwiOiAxMDEzfV0sIFwiX3dlaWdodFwiOiAzLCBcImVpZFwiOiAxMDEyfSwge1wibmFtZVwiOiBcIlxcdThiYTRcXHU4YmMxXFx1NTQ4Y1xcdTYzODhcXHU2NzQzXCIsIFwiaWNvblwiOiBcImZhcyBmYS1zaGllbGQtYWx0XCIsIFwibW9kZWxzXCI6IFt7XCJuYW1lXCI6IFwiXFx1NzUyOFxcdTYyMzdcIiwgXCJpY29uXCI6IFwiZmFyIGZhLXVzZXJcIiwgXCJ1cmxcIjogXCIvYWRtaW4vYXV0aC91c2VyL1wiLCBcImFkZFVybFwiOiBcIi9hZG1pbi9hdXRoL3VzZXIvYWRkL1wiLCBcImJyZWFkY3J1bWJzXCI6IFt7XCJuYW1lXCI6IFwiXFx1OGJhNFxcdThiYzFcXHU1NDhjXFx1NjM4OFxcdTY3NDNcIiwgXCJpY29uXCI6IFwiZmFzIGZhLXNoaWVsZC1hbHRcIn0sIHtcIm5hbWVcIjogXCJcXHU3NTI4XFx1NjIzN1wiLCBcImljb25cIjogXCJmYXIgZmEtdXNlclwifV0sIFwiZWlkXCI6IDEwMTV9LCB7XCJuYW1lXCI6IFwiXFx1N2VjNFwiLCBcImljb25cIjogXCJmYXMgZmEtdXNlcnMtY29nXCIsIFwidXJsXCI6IFwiL2FkbWluL2F1dGgvZ3JvdXAvXCIsIFwiYWRkVXJsXCI6IFwiL2FkbWluL2F1dGgvZ3JvdXAvYWRkL1wiLCBcImJyZWFkY3J1bWJzXCI6IFt7XCJuYW1lXCI6IFwiXFx1OGJhNFxcdThiYzFcXHU1NDhjXFx1NjM4OFxcdTY3NDNcIiwgXCJpY29uXCI6IFwiZmFzIGZhLXNoaWVsZC1hbHRcIn0sIHtcIm5hbWVcIjogXCJcXHU3ZWM0XCIsIFwiaWNvblwiOiBcImZhcyBmYS11c2Vycy1jb2dcIn1dLCBcImVpZFwiOiAxMDE2fV0sIFwiX3dlaWdodFwiOiA0LCBcImVpZFwiOiAxMDE0fV0iLCJ1c2VyX2lkIjo3LCJ1c2VyX25hbWUiOiJ1c2VyMSJ9','2023-06-03 23:01:15.000000'),('x89j2nk649g1k7851sn9qulkgx26u6il','.eJzFVE2PmzAQ_SuRz9kAxh-QY0-rqj22l7KK_JnQJlAZaBSt8t_LhHRVCCoQ2uZiZM_z88x7M7yiH8al9qRybdAavX_-_AEtUVUYt0k1WgfBdZOJA8SPItueUieyGrQRVbnbvEFR0D6TQn0zGQT01_pWvlJ5VrpUrgCyukaL1cf64f27K7ZFsBPFrr4da01oQDSOLbYxV0IrIUIdKqWYjEIaME4lMVHEGCUxl5oozKkJIy5FLCIJpAeTVUXN9eU1QVBJgtaLBCVJRSlh8CEqSNCyPkvrLJuoFW5hxZNKndqbJniAXAsIzySq3L6JeUIf0szTdrPNc114lzXNbO41QKH1p2FsjbripTO1Pq46yLlpnpeLGZdfIGxSDdHA9_EAW1JxxSXseCTn6FeevpuR8r1BH6DelHq7WoaD3JFU5PKRYnYvwtCarBzbjr_gD9F0fN1dTUlzsDmadLsr4dBvA4KexznFUf1hOOTz_h2_EyUVsQaKYT6z97kHP08PlsFBaCPHeza-8gHZplTb9YwNcjNNLPRDrKKmLXzoFUvpDF0vXS5dfoTNoLYt9EP0vVeDrtr8ZkKCNoD2pBJJgeG5cJTkf5gQYvSlJhmaybQ9TuZO135cVm1Kke4HJ6X_xnhHx6fcI-O91Xc9jHu4Gcfinwo8Rdr_KerMwjvaBv7NfOC2-FHffGisYWIxi2FnGZs3Jnfx9dinhCs9WAbNayMnWDc107-hXtczfONZ2AYE5xd0_gkS2RwE:1u36zV:6-wPigscoqjpXWRmozvGz5QGXCHXfwKhcnFRipkv4ws','2025-04-25 13:31:49.934066'),('yr32ydm9kq16hdjm9ekbxm8d0juayq6i','MTU3ZWMwNzdmZGU0NjIxZjFhZjQwZjY3ZmE5MWFmMGNlZDYzNzljMzp7InZlcmlmeWNvZGUiOiI0dXFTIiwidXNlcl9pZCI6MiwidXNlcl9uYW1lIjoiU1RVMDAxIn0=','2023-06-21 14:59:31.537252'),('zt3m4a7bjby6rtstyq6nknbdk7dk2ssn','YTcxYjI0ZTkwOWQ5M2U2MWE0ODczMTQxZGE5ODM5NjE5ZDQ3NGMzNzp7InZlcmlmeWNvZGUiOiJzM1RzIiwiX2F1dGhfdXNlcl9pZCI6IjEiLCJfYXV0aF91c2VyX2JhY2tlbmQiOiJkamFuZ28uY29udHJpYi5hdXRoLmJhY2tlbmRzLk1vZGVsQmFja2VuZCIsIl9hdXRoX3VzZXJfaGFzaCI6ImM3YmI2MGNiZGI1YzYxYTc3ZjA1ZjU5ZGNiMDQ3NDlmZTYxMzFmZmYifQ==','2023-06-19 10:01:05.500678');
/*!40000 ALTER TABLE `django_session` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-04-11 13:49:25
