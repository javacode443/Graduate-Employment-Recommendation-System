-- MySQL dump 10.13  Distrib 5.7.31, for Linux (x86_64)
--
-- Host: localhost    Database: cl0225912
-- ------------------------------------------------------
-- Server version	5.7.31

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `cl0225912`
--

/*!40000 DROP DATABASE IF EXISTS `cl0225912`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `cl0225912` /*!40100 DEFAULT CHARACTER SET utf8mb4 */;

USE `cl0225912`;

--
-- Table structure for table `chayuejianli`
--

DROP TABLE IF EXISTS `chayuejianli`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chayuejianli` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `gangweimingcheng` varchar(200) NOT NULL COMMENT '岗位名称',
  `gangweileixing` varchar(200) NOT NULL COMMENT '岗位类型',
  `xueliyaoqiu` varchar(200) DEFAULT NULL COMMENT '学历要求',
  `gongzuoshijian` varchar(200) DEFAULT NULL COMMENT '工作时间',
  `xinzidaiyu` varchar(200) DEFAULT NULL COMMENT '薪资待遇',
  `qiyezhanghao` varchar(200) DEFAULT NULL COMMENT '企业账号',
  `qiyemingcheng` varchar(200) DEFAULT NULL COMMENT '企业名称',
  `yonghuzhanghao` varchar(200) DEFAULT NULL COMMENT '用户账号',
  `yonghuxingming` varchar(200) DEFAULT NULL COMMENT '用户姓名',
  `chayueshijian` datetime DEFAULT NULL COMMENT '查阅时间',
  `mianshizhuangtai` varchar(200) DEFAULT NULL COMMENT '面试状态',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1708866480757 DEFAULT CHARSET=utf8 COMMENT='查阅简历';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chayuejianli`
--

LOCK TABLES `chayuejianli` WRITE;
/*!40000 ALTER TABLE `chayuejianli` DISABLE KEYS */;
INSERT INTO `chayuejianli` VALUES (91,'2024-02-25 12:51:05','岗位名称1','岗位类型1','学历要求1','工作时间1','薪资待遇1','企业账号1','企业名称1','用户账号1','用户姓名1','2024-02-25 20:51:05','已通知'),(92,'2024-02-25 12:51:05','岗位名称2','岗位类型2','学历要求2','工作时间2','薪资待遇2','企业账号2','企业名称2','用户账号2','用户姓名2','2024-02-25 20:51:05','已通知'),(93,'2024-02-25 12:51:05','岗位名称3','岗位类型3','学历要求3','工作时间3','薪资待遇3','企业账号3','企业名称3','用户账号3','用户姓名3','2024-02-25 20:51:05','已通知'),(94,'2024-02-25 12:51:05','岗位名称4','岗位类型4','学历要求4','工作时间4','薪资待遇4','企业账号4','企业名称4','用户账号4','用户姓名4','2024-02-25 20:51:05','已通知'),(95,'2024-02-25 12:51:05','岗位名称5','岗位类型5','学历要求5','工作时间5','薪资待遇5','企业账号5','企业名称5','用户账号5','用户姓名5','2024-02-25 20:51:05','已通知'),(96,'2024-02-25 12:51:05','岗位名称6','岗位类型6','学历要求6','工作时间6','薪资待遇6','企业账号6','企业名称6','用户账号6','用户姓名6','2024-02-25 20:51:05','已通知'),(1708866480756,'2024-02-25 13:08:00','编程','计算机类','本科','89.00-12.00','5000','2','大道企业','1','小张','2024-02-26 00:00:00','已通知');
/*!40000 ALTER TABLE `chayuejianli` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `config`
--

DROP TABLE IF EXISTS `config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `config` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) NOT NULL COMMENT '配置参数名称',
  `value` varchar(100) DEFAULT NULL COMMENT '配置参数值',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COMMENT='配置文件';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config`
--

LOCK TABLES `config` WRITE;
/*!40000 ALTER TABLE `config` DISABLE KEYS */;
INSERT INTO `config` VALUES (1,'swiper1','file/swiperPicture1.jpg'),(2,'swiper2','file/1708866346735.png'),(3,'swiper3','file/swiperPicture3.jpg');
/*!40000 ALTER TABLE `config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gangweileixing`
--

DROP TABLE IF EXISTS `gangweileixing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `gangweileixing` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `gangweileixing` varchar(200) NOT NULL COMMENT '岗位类型',
  PRIMARY KEY (`id`),
  UNIQUE KEY `gangweileixing` (`gangweileixing`)
) ENGINE=InnoDB AUTO_INCREMENT=1708866368190 DEFAULT CHARSET=utf8 COMMENT='岗位类型';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gangweileixing`
--

LOCK TABLES `gangweileixing` WRITE;
/*!40000 ALTER TABLE `gangweileixing` DISABLE KEYS */;
INSERT INTO `gangweileixing` VALUES (51,'2024-02-25 12:51:05','岗位类型1'),(52,'2024-02-25 12:51:05','岗位类型2'),(53,'2024-02-25 12:51:05','岗位类型3'),(54,'2024-02-25 12:51:05','岗位类型4'),(55,'2024-02-25 12:51:05','岗位类型5'),(56,'2024-02-25 12:51:05','岗位类型6'),(1708866368189,'2024-02-25 13:06:07','计算机类');
/*!40000 ALTER TABLE `gangweileixing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu`
--

DROP TABLE IF EXISTS `menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `menu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `menujson` longtext COMMENT '菜单',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='菜单';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu`
--

LOCK TABLES `menu` WRITE;
/*!40000 ALTER TABLE `menu` DISABLE KEYS */;
INSERT INTO `menu` VALUES (1,'2024-02-25 12:51:05','[{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-newshot\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"投递简历\",\"menuJump\":\"列表\",\"tableName\":\"toudijianli\"},{\"appFrontIcon\":\"cuIcon-copy\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"查阅简历\",\"menuJump\":\"列表\",\"tableName\":\"chayuejianli\"},{\"appFrontIcon\":\"cuIcon-medal\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"岗位类型\",\"menuJump\":\"列表\",\"tableName\":\"gangweileixing\"},{\"appFrontIcon\":\"cuIcon-rank\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"面试通知\",\"menuJump\":\"列表\",\"tableName\":\"mianshitongzhi\"},{\"appFrontIcon\":\"cuIcon-explore\",\"buttons\":[\"查看\",\"修改\",\"删除\",\"岗位类型统计\",\"首页总数\",\"首页统计\"],\"menu\":\"招聘信息\",\"menuJump\":\"列表\",\"tableName\":\"zhaopinxinxi\"},{\"appFrontIcon\":\"cuIcon-vipcard\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"面试结果\",\"menuJump\":\"列表\",\"tableName\":\"mianshijieguo\"}],\"fontClass\":\"icon-common39\",\"menu\":\"招聘信息管理\",\"unicode\":\"&#xeeba;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-skin\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"审核\"],\"menu\":\"企业\",\"menuJump\":\"列表\",\"tableName\":\"qiye\"},{\"appFrontIcon\":\"cuIcon-brand\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"用户\",\"menuJump\":\"列表\",\"tableName\":\"yonghu\"}],\"fontClass\":\"icon-user4\",\"menu\":\"用户管理\",\"unicode\":\"&#xef9a;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-qrcode\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"公告信息\",\"menuJump\":\"列表\",\"tableName\":\"news\"}],\"fontClass\":\"icon-common42\",\"menu\":\"公告信息管理\",\"unicode\":\"&#xef24;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-vipcard\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"轮播图\",\"menuJump\":\"列表\",\"tableName\":\"config\"}],\"fontClass\":\"icon-common14\",\"menu\":\"管理员管理\",\"unicode\":\"&#xedfb;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-discover\",\"buttons\":[\"查看\",\"投递\"],\"menu\":\"招聘信息\",\"menuJump\":\"列表\",\"tableName\":\"zhaopinxinxi\"}],\"menu\":\"招聘信息管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-circle\",\"buttons\":[\"查看\"],\"fontClass\":\"icon-common28\",\"menu\":\"公告信息\",\"menuJump\":\"列表\",\"tableName\":\"news\",\"unicode\":\"&#xee2d;\"}],\"fontClass\":\"icon-common28\",\"menu\":\"公告信息\",\"unicode\":\"&#xee2d;\"}],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"roleName\":\"管理员\",\"tableName\":\"users\"},{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-copy\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"查阅简历\",\"menuJump\":\"列表\",\"tableName\":\"chayuejianli\"},{\"appFrontIcon\":\"cuIcon-rank\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"面试通知\",\"menuJump\":\"列表\",\"tableName\":\"mianshitongzhi\"},{\"appFrontIcon\":\"cuIcon-vipcard\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"面试结果\",\"menuJump\":\"列表\",\"tableName\":\"mianshijieguo\"},{\"appFrontIcon\":\"cuIcon-newshot\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"投递简历\",\"menuJump\":\"列表\",\"tableName\":\"toudijianli\"}],\"fontClass\":\"icon-common39\",\"menu\":\"招聘信息管理\",\"unicode\":\"&#xeeba;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-cardboard\",\"buttons\":[\"查看\"],\"menu\":\"我的收藏\",\"menuJump\":\"1\",\"tableName\":\"storeup\"}],\"fontClass\":\"icon-common12\",\"menu\":\"我的收藏管理\",\"unicode\":\"&#xedf4;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-discover\",\"buttons\":[\"查看\",\"投递\"],\"menu\":\"招聘信息\",\"menuJump\":\"列表\",\"tableName\":\"zhaopinxinxi\"}],\"menu\":\"招聘信息管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-circle\",\"buttons\":[\"查看\"],\"fontClass\":\"icon-common28\",\"menu\":\"公告信息\",\"menuJump\":\"列表\",\"tableName\":\"news\",\"unicode\":\"&#xee2d;\"}],\"fontClass\":\"icon-common28\",\"menu\":\"公告信息\",\"unicode\":\"&#xee2d;\"}],\"hasBackLogin\":\"否\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"是\",\"hasFrontRegister\":\"是\",\"roleName\":\"用户\",\"tableName\":\"yonghu\"},{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-vipcard\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"面试结果\",\"menuJump\":\"列表\",\"tableName\":\"mianshijieguo\"},{\"appFrontIcon\":\"cuIcon-newshot\",\"buttons\":[\"查看\",\"删除\",\"查阅\"],\"menu\":\"投递简历\",\"menuJump\":\"列表\",\"tableName\":\"toudijianli\"},{\"appFrontIcon\":\"cuIcon-copy\",\"buttons\":[\"通知\",\"查看\",\"删除\"],\"menu\":\"查阅简历\",\"menuJump\":\"列表\",\"tableName\":\"chayuejianli\"},{\"appFrontIcon\":\"cuIcon-medal\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"岗位类型\",\"menuJump\":\"列表\",\"tableName\":\"gangweileixing\"},{\"appFrontIcon\":\"cuIcon-rank\",\"buttons\":[\"结果\",\"查看\",\"删除\"],\"menu\":\"面试通知\",\"menuJump\":\"列表\",\"tableName\":\"mianshitongzhi\"},{\"appFrontIcon\":\"cuIcon-explore\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"岗位类型统计\",\"首页总数\",\"首页统计\"],\"menu\":\"招聘信息\",\"menuJump\":\"列表\",\"tableName\":\"zhaopinxinxi\"}],\"fontClass\":\"icon-common39\",\"menu\":\"招聘信息管理\",\"unicode\":\"&#xeeba;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-discover\",\"buttons\":[\"查看\",\"投递\"],\"menu\":\"招聘信息\",\"menuJump\":\"列表\",\"tableName\":\"zhaopinxinxi\"}],\"menu\":\"招聘信息管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-circle\",\"buttons\":[\"查看\"],\"fontClass\":\"icon-common28\",\"menu\":\"公告信息\",\"menuJump\":\"列表\",\"tableName\":\"news\",\"unicode\":\"&#xee2d;\"}],\"fontClass\":\"icon-common28\",\"menu\":\"公告信息\",\"unicode\":\"&#xee2d;\"}],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"是\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"roleName\":\"企业\",\"tableName\":\"qiye\"}]');
/*!40000 ALTER TABLE `menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mianshijieguo`
--

DROP TABLE IF EXISTS `mianshijieguo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `mianshijieguo` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `gangweimingcheng` varchar(200) NOT NULL COMMENT '岗位名称',
  `gangweileixing` varchar(200) NOT NULL COMMENT '岗位类型',
  `xueliyaoqiu` varchar(200) DEFAULT NULL COMMENT '学历要求',
  `xinzidaiyu` varchar(200) DEFAULT NULL COMMENT '薪资待遇',
  `gongzuoshijian` varchar(200) DEFAULT NULL COMMENT '工作时间',
  `qiyezhanghao` varchar(200) DEFAULT NULL COMMENT '企业账号',
  `qiyemingcheng` varchar(200) DEFAULT NULL COMMENT '企业名称',
  `yonghuzhanghao` varchar(200) DEFAULT NULL COMMENT '用户账号',
  `yonghuxingming` varchar(200) DEFAULT NULL COMMENT '用户姓名',
  `mianshijieguo` varchar(200) DEFAULT NULL COMMENT '面试结果',
  `tongzhishijian` datetime DEFAULT NULL COMMENT '通知时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1708866509919 DEFAULT CHARSET=utf8 COMMENT='面试结果';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mianshijieguo`
--

LOCK TABLES `mianshijieguo` WRITE;
/*!40000 ALTER TABLE `mianshijieguo` DISABLE KEYS */;
INSERT INTO `mianshijieguo` VALUES (121,'2024-02-25 12:51:05','岗位名称1','岗位类型1','学历要求1','薪资待遇1','工作时间1','企业账号1','企业名称1','用户账号1','用户姓名1','录取','2024-02-25 20:51:05'),(122,'2024-02-25 12:51:05','岗位名称2','岗位类型2','学历要求2','薪资待遇2','工作时间2','企业账号2','企业名称2','用户账号2','用户姓名2','录取','2024-02-25 20:51:05'),(123,'2024-02-25 12:51:05','岗位名称3','岗位类型3','学历要求3','薪资待遇3','工作时间3','企业账号3','企业名称3','用户账号3','用户姓名3','录取','2024-02-25 20:51:05'),(124,'2024-02-25 12:51:05','岗位名称4','岗位类型4','学历要求4','薪资待遇4','工作时间4','企业账号4','企业名称4','用户账号4','用户姓名4','录取','2024-02-25 20:51:05'),(125,'2024-02-25 12:51:05','岗位名称5','岗位类型5','学历要求5','薪资待遇5','工作时间5','企业账号5','企业名称5','用户账号5','用户姓名5','录取','2024-02-25 20:51:05'),(126,'2024-02-25 12:51:05','岗位名称6','岗位类型6','学历要求6','薪资待遇6','工作时间6','企业账号6','企业名称6','用户账号6','用户姓名6','录取','2024-02-25 20:51:05'),(1708866509918,'2024-02-25 13:08:29','编程','计算机类','本科','5000','89.00-12.00','2','大道企业','1','小张','录取','2024-02-25 21:08:27');
/*!40000 ALTER TABLE `mianshijieguo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mianshitongzhi`
--

DROP TABLE IF EXISTS `mianshitongzhi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `mianshitongzhi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `gangweimingcheng` varchar(200) NOT NULL COMMENT '岗位名称',
  `gangweileixing` varchar(200) NOT NULL COMMENT '岗位类型',
  `xueliyaoqiu` varchar(200) DEFAULT NULL COMMENT '学历要求',
  `xinzidaiyu` varchar(200) DEFAULT NULL COMMENT '薪资待遇',
  `gongzuoshijian` varchar(200) DEFAULT NULL COMMENT '工作时间',
  `qiyezhanghao` varchar(200) DEFAULT NULL COMMENT '企业账号',
  `qiyemingcheng` varchar(200) DEFAULT NULL COMMENT '企业名称',
  `yonghuzhanghao` varchar(200) DEFAULT NULL COMMENT '用户账号',
  `yonghuxingming` varchar(200) DEFAULT NULL COMMENT '用户姓名',
  `mianshishijian` datetime DEFAULT NULL COMMENT '面试时间',
  `mianshididian` varchar(200) DEFAULT NULL COMMENT '面试地点',
  `zhuangtai` varchar(200) DEFAULT NULL COMMENT '状态',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1708866499677 DEFAULT CHARSET=utf8 COMMENT='面试通知';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mianshitongzhi`
--

LOCK TABLES `mianshitongzhi` WRITE;
/*!40000 ALTER TABLE `mianshitongzhi` DISABLE KEYS */;
INSERT INTO `mianshitongzhi` VALUES (101,'2024-02-25 12:51:05','岗位名称1','岗位类型1','学历要求1','薪资待遇1','工作时间1','企业账号1','企业名称1','用户账号1','用户姓名1','2024-02-25 20:51:05','面试地点1','已录取'),(102,'2024-02-25 12:51:05','岗位名称2','岗位类型2','学历要求2','薪资待遇2','工作时间2','企业账号2','企业名称2','用户账号2','用户姓名2','2024-02-25 20:51:05','面试地点2','已录取'),(103,'2024-02-25 12:51:05','岗位名称3','岗位类型3','学历要求3','薪资待遇3','工作时间3','企业账号3','企业名称3','用户账号3','用户姓名3','2024-02-25 20:51:05','面试地点3','已录取'),(104,'2024-02-25 12:51:05','岗位名称4','岗位类型4','学历要求4','薪资待遇4','工作时间4','企业账号4','企业名称4','用户账号4','用户姓名4','2024-02-25 20:51:05','面试地点4','已录取'),(105,'2024-02-25 12:51:05','岗位名称5','岗位类型5','学历要求5','薪资待遇5','工作时间5','企业账号5','企业名称5','用户账号5','用户姓名5','2024-02-25 20:51:05','面试地点5','已录取'),(106,'2024-02-25 12:51:05','岗位名称6','岗位类型6','学历要求6','薪资待遇6','工作时间6','企业账号6','企业名称6','用户账号6','用户姓名6','2024-02-25 20:51:05','面试地点6','已录取'),(1708866499676,'2024-02-25 13:08:19','编程','计算机类','本科','5000','89.00-12.00','2','大道企业','1','小张','2024-02-26 00:00:00','广大道2号','已录取');
/*!40000 ALTER TABLE `mianshitongzhi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `news`
--

DROP TABLE IF EXISTS `news`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `news` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(200) NOT NULL COMMENT '标题',
  `introduction` longtext COMMENT '简介',
  `picture` longtext NOT NULL COMMENT '图片',
  `content` longtext NOT NULL COMMENT '内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1708866333698 DEFAULT CHARSET=utf8 COMMENT='公告信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `news`
--

LOCK TABLES `news` WRITE;
/*!40000 ALTER TABLE `news` DISABLE KEYS */;
INSERT INTO `news` VALUES (111,'2024-02-25 12:51:05','青花瓷','素胚勾勒出青花笔锋浓转淡，瓶身描绘的牡丹一如你初妆，冉冉檀香透过窗心事我了然，宣上走笔至此搁一半，釉色渲染仕女图韵味被私藏，而你嫣然的一笑如含苞待放，你的美缕飘散，去到我去不了的地方，天青色等烟雨 而我在等你，炊烟袅袅升起','file/newsPicture1.jpg','素胚勾勒出青花笔锋浓转淡，瓶身描绘的牡丹一如你初妆，冉冉檀香透过窗心事我了然，宣上走笔至此搁一半，釉色渲染仕女图韵味被私藏，而你嫣然的一笑如含苞待放，你的美缕飘散，去到我去不了的地方，天青色等烟雨 而我在等你，炊烟袅袅升起， 隔江千万里，在瓶底书前朝的飘逸，就当我为遇见你伏笔，天青色等烟雨， 而我在等你，月色被打捞起， 晕开了局，如传世的青花瓷自顾自美丽，你眼带笑意，色白花青的锦鲤跃然于碗底，临摹宋体落款时却惦记着你，你隐藏在窑烧里千年的秘密，极细腻犹如绣花针落地，帘外芭蕉惹骤雨门环惹铜绿，而我路过那江南小镇惹了你，在泼墨山水画里，你从墨色深处被隐去，天青色等烟雨 ，而我在等你，炊烟袅袅升起 ，隔江千万里，在瓶底书汉隶仿前朝的飘逸，就当我为遇见你伏笔，天色等烟雨 ，而我在等你，月色被打捞起， 晕开了结局，如传世的青花瓷自顾自美丽，你眼带笑意，天青色等烟雨 ，而我在等你，炊烟袅袅升起 ，隔江千万里，在瓶底书汉隶仿前朝的飘逸，就当我为遇见你伏笔，天青色等烟雨， 而我在等你，月色被打捞起 ，晕开了结局，如传世的青花瓷自顾自美丽，你眼带笑意。'),(112,'2024-02-25 12:51:05','理想三旬','雨后有车驶来，驶过暮色苍白，旧铁皮往南开，恋人已不在，收听浓烟下的，诗歌电台，不动情的咳嗽，至少看起来，归途也还可爱，琴弦少了姿态，再不见那夜里，听歌的小孩，时光匆匆独白，将颠沛磨成卡带，已枯倦的情怀，踏碎成年代，就老去吧，孤独别醒来，你渴望的离开，只是无处停摆，就歌唱吧，眼睛眯起来，而热泪的崩坏，只是没抵达的存在','file/newsPicture2.jpg','雨后有车驶来，驶过暮色苍白，旧铁皮往南开，恋人已不在，收听浓烟下的，诗歌电台，不动情的咳嗽，至少看起来，归途也还可爱，琴弦少了姿态，再不见那夜里，听歌的小孩，时光匆匆独白，将颠沛磨成卡带，已枯倦的情怀，踏碎成年代，就老去吧，孤独别醒来，你渴望的离开，只是无处停摆，就歌唱吧，眼睛眯起来，而热泪的崩坏，只是没抵达的存在，青春又醉倒在，籍籍无名的怀，靠嬉笑来虚度，聚散得慷慨，辗转却去不到，对的站台，如果漂泊是成长，必经的路牌，你迷醒岁月中，那贫瘠的未来，像遗憾季节里，未结果的爱，弄脏了每一页诗，吻最疼痛的告白，而风声吹到这，已不需要释怀，就老去吧，孤独别醒来，渴望的离开只是无处停摆就歌唱吧，眼睛眯起来而热泪的崩坏，只是没抵达的存在，就甜蜜地忍耐，繁星润湿窗台，光影跳动着像在，困倦里说爱，再无谓的感慨，以为明白，梦倒塌的地方，今已爬满青苔。'),(113,'2024-02-25 12:51:05','七里香','窗外的麻雀在电线杆上多嘴，你说这一句很有夏天的感觉，手中的铅笔在纸上来来回回，我用几行字形容你是我的谁，秋刀鱼的滋味猫跟你都想了解，初恋的香味就这样被我们寻回，那温暖的阳光像刚摘的鲜艳草莓，你说你舍不得吃掉这一种感觉，雨下整夜我的爱溢出就像雨水，院子落叶跟我的思念厚厚一叠','file/newsPicture3.jpg','窗外的麻雀在电线杆上多嘴，你说这一句很有夏天的感觉，手中的铅笔在纸上来来回回，我用几行字形容你是我的谁，秋刀鱼的滋味猫跟你都想了解，初恋的香味就这样被我们寻回，那温暖的阳光像刚摘的鲜艳草莓，你说你舍不得吃掉这一种感觉，雨下整夜我的爱溢出就像雨水，院子落叶跟我的思念厚厚一叠，几句是非也无法将我的热情冷却，你出现在我诗的每一页，雨下整夜我的爱溢出就像雨水，窗台蝴蝶像诗里纷飞的美丽章节，我接着写，把永远爱你写进诗的结尾，你是我唯一想要的了解，雨下整夜我的爱溢出就像雨水，院子落叶跟我的思念厚厚一叠，几句是非也无法将我的热情冷却，你出现在我诗的每一页，那饱满的稻穗幸福了这个季节，而你的脸颊像田里熟透的番茄，你突然对我说七里香的名字很美，我此刻却只想亲吻你倔强的嘴，雨下整夜我的爱溢出就像雨水，院子落叶跟我的思念厚厚一叠，几句是非也无法将我的热情冷却，你出现在我诗的每一页，整夜我的爱溢出就像雨水，窗台蝴蝶像诗里纷飞的美丽章节，我接着写，把永远爱你写进诗的结尾，是我唯一想要的了解。'),(114,'2024-02-25 12:51:05','江南','风到这里就是粘，粘住过客的思念，雨到了这里缠成线，缠着我们流连人世间，你在身边就是缘，缘分写在三生石上面，爱有万分之一甜，宁愿我就葬在这一点，圈圈圆圆圈圈，天天年年天天的我，深深看你的脸，生气的温柔，埋怨的温柔的脸','file/newsPicture4.jpg','风到这里就是粘，粘住过客的思念，雨到了这里缠成线，缠着我们流连人世间，你在身边就是缘，缘分写在三生石上面，爱有万分之一甜，宁愿我就葬在这一点，圈圈圆圆圈圈，天天年年天天的我，深深看你的脸，生气的温柔，埋怨的温柔的脸，不懂爱恨情愁煎熬的我们，都以为相爱就像风云的善变，相信爱一天抵过永远，在这一刹那冻结了时间，不懂怎么表现温柔的我们，还以为殉情只是古老的传言，离愁能有多痛痛有多浓，当梦被埋在江南烟雨中，心碎了才懂，圈圈圆圆圈圈，天天年年天天的我，深深看你的脸，生气的温柔，埋怨的温柔的脸，不懂爱恨情愁煎熬的我们，都以为相爱就像风云的善变，相信爱一天 抵过永远，在这一刹那冻结了时间，不懂怎么表现温柔的我们，还以为殉情只是古老的传言，离愁能有多痛 痛有多浓，当梦被埋在江南烟雨中，心碎了才懂，相信爱一天抵过永远。在这一刹那冻结了时间，不懂怎么表现温柔的我们，还以为殉情只是古老的传言，离愁能有多痛 痛有多浓，当梦被埋在江南烟雨中，心碎了才懂。'),(115,'2024-02-25 12:51:05','那些你很冒险的梦','当两颗心开始震动，当你瞳孔学会闪躲，当爱慢慢被遮住只剩下黑，距离像影子被拉拖，当爱的故事剩听说，我找不到你单纯的面孔，当生命每分每秒都为你转动，心多执着就加倍心痛，那些你很冒险的梦， 我陪你去疯，折纸飞机碰到雨天终究会坠落','file/newsPicture5.jpg','当两颗心开始震动，当你瞳孔学会闪躲，当爱慢慢被遮住只剩下黑，距离像影子被拉拖，当爱的故事剩听说，我找不到你单纯的面孔，当生命每分每秒都为你转动，心多执着就加倍心痛，那些你很冒险的梦， 我陪你去疯，折纸飞机碰到雨天终究会坠落，太残忍的话我直说 因为爱很重，你却不想懂 只往反方向走，当爱的故事剩听说，我找不到你单纯的面孔，当生命每分每秒都为你转动，心有多执着就加倍心痛，那些你很冒险的梦 我陪你去疯，折纸飞机 碰到雨天 终究会坠落，太残忍的话我直说 因为爱很重，你却不想懂 只往反方向走，我不想放手 你松开的左手，你爱的放纵 我白不回天空，我输了 累了，但你再也 不回头，那些你很冒险的梦 我陪你去疯，折纸飞机 碰到雨天 终究会坠落，太残忍的话我直说 因为爱很重，你却不想懂 只往反方向走，你真的不懂 我的爱已降落。'),(116,'2024-02-25 12:51:05','孤勇者','都，是勇敢的，你额头的伤口 你的 不同 你犯的错，都 不必隐藏，你破旧的玩偶 你的 面具 你的自我，他们说 要带着光 驯服每一头怪兽，他们说 要缝好你的伤，没有人爱小丑 为何孤独 不可 光荣，人只有不完美 值得歌颂，谁说污泥满身的不算英雄，爱你孤身走暗巷，爱你不跪的模样，爱你对峙过绝望','file/newsPicture6.jpg','都，是勇敢的，你额头的伤口 你的 不同 你犯的错，都 不必隐藏，你破旧的玩偶 你的 面具 你的自我，他们说 要带着光 驯服每一头怪兽，他们说 要缝好你的伤，没有人爱小丑 为何孤独 不可 光荣，人只有不完美 值得歌颂，谁说污泥满身的不算英雄，爱你孤身走暗巷，爱你不跪的模样，爱你对峙过绝望，不肯哭一场，爱你破烂的衣裳，却敢堵命运的枪，爱你和我那么像，缺口都一样，去吗 配吗 这褴褛的披风，战吗 战啊 以最卑微的梦，致那黑夜中的呜咽与怒吼，谁说站在光里的才算英雄，他们说 要戒了你的狂，就像擦掉了污垢，他们说 要顺台阶而上，而代价是低头，那就让我 不可 乘风，你一样骄傲着 那种孤勇，谁说对弈平凡的不算英雄，爱你孤身走暗巷 爱你不跪的模样，爱你对峙过绝望 不肯哭一场，爱你破烂的衣裳 却敢堵命运的枪，爱你和我那么像 缺口都一样，去吗 配吗 这褴褛的披风，战吗 战啊 以最卑微的梦，致那黑夜中的呜咽与怒吼，谁说站在光里的才算英雄，你的斑驳 与众不同 与众不同，你的沉默 震耳欲聋 震耳欲聋，You Are The Hero，爱你孤身走暗巷 爱你不跪的模样，爱你对峙过绝望 不肯哭一场，爱你来自于蛮荒 一生不借谁的光，你将造你的城邦 在废墟之上，去吗 去啊 以最卑微的梦，战吗 战啊 以最孤高的梦，致那黑夜中的呜咽与怒吼，谁说站在光里的才算英雄。'),(1708866333697,'2024-02-25 13:05:33','招聘会','简述','file/1708866313785.png','<p>详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情</p>');
/*!40000 ALTER TABLE `news` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `qiye`
--

DROP TABLE IF EXISTS `qiye`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `qiye` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `qiyezhanghao` varchar(200) NOT NULL COMMENT '企业账号',
  `mima` varchar(200) NOT NULL COMMENT '密码',
  `qiyemingcheng` varchar(200) NOT NULL COMMENT '企业名称',
  `fengmian` longtext COMMENT '封面',
  `lianxiren` varchar(200) DEFAULT NULL COMMENT '联系人',
  `lianxidianhua` varchar(200) DEFAULT NULL COMMENT '联系电话',
  `qiyedizhi` varchar(200) DEFAULT NULL COMMENT '企业地址',
  `sfsh` varchar(200) DEFAULT NULL COMMENT '是否审核',
  `shhf` longtext COMMENT '回复内容',
  `gongzuohuanjing` varchar(200) DEFAULT NULL COMMENT '工作环境',
  `qiyewenhua` longtext COMMENT '企业文化',
  PRIMARY KEY (`id`),
  UNIQUE KEY `qiyezhanghao` (`qiyezhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=1708866267441 DEFAULT CHARSET=utf8 COMMENT='企业';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qiye`
--

LOCK TABLES `qiye` WRITE;
/*!40000 ALTER TABLE `qiye` DISABLE KEYS */;
INSERT INTO `qiye` VALUES (41,'2024-02-25 12:51:05','企业账号1','123456','企业名称1','file/qiyeFengmian1.jpg','联系人1','19819881111','企业地址1','是','','工作环境1','企业文化1'),(42,'2024-02-25 12:51:05','企业账号2','123456','企业名称2','file/qiyeFengmian2.jpg','联系人2','19819881112','企业地址2','是','','工作环境2','企业文化2'),(43,'2024-02-25 12:51:05','企业账号3','123456','企业名称3','file/qiyeFengmian3.jpg','联系人3','19819881113','企业地址3','是','','工作环境3','企业文化3'),(44,'2024-02-25 12:51:05','企业账号4','123456','企业名称4','file/qiyeFengmian4.jpg','联系人4','19819881114','企业地址4','是','','工作环境4','企业文化4'),(45,'2024-02-25 12:51:05','企业账号5','123456','企业名称5','file/qiyeFengmian5.jpg','联系人5','19819881115','企业地址5','是','','工作环境5','企业文化5'),(46,'2024-02-25 12:51:05','企业账号6','123456','企业名称6','file/qiyeFengmian6.jpg','联系人6','19819881116','企业地址6','是','','工作环境6','企业文化6'),(1708866267440,'2024-02-25 13:04:27','2','2','大道企业','file/1708866246137.jpg','王老师','13545645645','广州大道2号','是','通过','环境',NULL);
/*!40000 ALTER TABLE `qiye` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `storeup`
--

DROP TABLE IF EXISTS `storeup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `storeup` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) DEFAULT NULL COMMENT 'refid',
  `tablename` varchar(200) DEFAULT NULL COMMENT '表名',
  `name` varchar(200) NOT NULL COMMENT '名称',
  `picture` longtext NOT NULL COMMENT '图片',
  `type` varchar(200) DEFAULT NULL COMMENT '类型(1:收藏,21:赞,22:踩,31:竞拍参与,41:关注)',
  `inteltype` varchar(200) DEFAULT NULL COMMENT '推荐类型',
  `remark` varchar(200) DEFAULT NULL COMMENT '备注',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1708866438391 DEFAULT CHARSET=utf8 COMMENT='我的收藏';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `storeup`
--

LOCK TABLES `storeup` WRITE;
/*!40000 ALTER TABLE `storeup` DISABLE KEYS */;
INSERT INTO `storeup` VALUES (1708866438390,'2024-02-25 13:07:18',1708866414719,'zhaopinxinxi','编程','file/1708866381933.png','1','计算机类',NULL,1708866208345);
/*!40000 ALTER TABLE `storeup` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `token`
--

DROP TABLE IF EXISTS `token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `token` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `username` varchar(100) NOT NULL COMMENT '用户名',
  `tablename` varchar(100) DEFAULT NULL COMMENT '表名',
  `role` varchar(100) DEFAULT NULL COMMENT '角色',
  `token` varchar(200) NOT NULL COMMENT '密码',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  `expiratedtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '过期时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8 COMMENT='token表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `token`
--

LOCK TABLES `token` WRITE;
/*!40000 ALTER TABLE `token` DISABLE KEYS */;
INSERT INTO `token` VALUES (1,31,'用户账号1','yonghu','用户','xpjpogowi3k7vl925ucynffpdpt72bpn','2024-02-25 12:57:48','2024-02-25 13:57:49'),(2,41,'企业账号1','qiye','管理员','163vv0op8w7gjkbvp848fy2eio9jndhb','2024-02-25 12:58:18','2024-02-25 13:58:18'),(3,1708866208345,'1','yonghu','用户','8xg7w6cizz308httwrxujx8lymnuekzf','2024-02-25 13:03:34','2024-02-25 14:08:43'),(4,1,'admin','users','管理员','b5octw16nbyn2xhbrf0frnan0x5q5zcb','2024-02-25 13:04:41','2024-02-25 14:09:21'),(5,1708866267440,'2','qiye','管理员','o06eoo9gfaz8jetb6ynkbm1iol1kzdui','2024-02-25 13:05:58','2024-02-25 14:07:50');
/*!40000 ALTER TABLE `token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `toudijianli`
--

DROP TABLE IF EXISTS `toudijianli`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `toudijianli` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `gangweimingcheng` varchar(200) NOT NULL COMMENT '岗位名称',
  `gangweileixing` varchar(200) NOT NULL COMMENT '岗位类型',
  `xueliyaoqiu` varchar(200) DEFAULT NULL COMMENT '学历要求',
  `xinzidaiyu` varchar(200) DEFAULT NULL COMMENT '薪资待遇',
  `gongzuoshijian` varchar(200) DEFAULT NULL COMMENT '工作时间',
  `qiyezhanghao` varchar(200) DEFAULT NULL COMMENT '企业账号',
  `qiyemingcheng` varchar(200) DEFAULT NULL COMMENT '企业名称',
  `yonghuzhanghao` varchar(200) DEFAULT NULL COMMENT '用户账号',
  `yonghuxingming` varchar(200) DEFAULT NULL COMMENT '用户姓名',
  `gerenjianli` longtext COMMENT '个人简历',
  `toudishijian` datetime DEFAULT NULL COMMENT '投递时间',
  `chayuezhuangtai` varchar(200) DEFAULT NULL COMMENT '查阅状态',
  `crossuserid` bigint(20) DEFAULT NULL COMMENT '跨表用户id',
  `crossrefid` bigint(20) DEFAULT NULL COMMENT '跨表主键id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1708866452981 DEFAULT CHARSET=utf8 COMMENT='投递简历';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `toudijianli`
--

LOCK TABLES `toudijianli` WRITE;
/*!40000 ALTER TABLE `toudijianli` DISABLE KEYS */;
INSERT INTO `toudijianli` VALUES (81,'2024-02-25 12:51:05','岗位名称1','岗位类型1','学历要求1','薪资待遇1','工作时间1','企业账号1','企业名称1','用户账号1','用户姓名1','','2024-02-25 20:51:05','已查阅',1,1),(82,'2024-02-25 12:51:05','岗位名称2','岗位类型2','学历要求2','薪资待遇2','工作时间2','企业账号2','企业名称2','用户账号2','用户姓名2','','2024-02-25 20:51:05','已查阅',2,2),(83,'2024-02-25 12:51:05','岗位名称3','岗位类型3','学历要求3','薪资待遇3','工作时间3','企业账号3','企业名称3','用户账号3','用户姓名3','','2024-02-25 20:51:05','已查阅',3,3),(84,'2024-02-25 12:51:05','岗位名称4','岗位类型4','学历要求4','薪资待遇4','工作时间4','企业账号4','企业名称4','用户账号4','用户姓名4','','2024-02-25 20:51:05','已查阅',4,4),(85,'2024-02-25 12:51:05','岗位名称5','岗位类型5','学历要求5','薪资待遇5','工作时间5','企业账号5','企业名称5','用户账号5','用户姓名5','','2024-02-25 20:51:05','已查阅',5,5),(86,'2024-02-25 12:51:05','岗位名称6','岗位类型6','学历要求6','薪资待遇6','工作时间6','企业账号6','企业名称6','用户账号6','用户姓名6','','2024-02-25 20:51:05','已查阅',6,6),(1708866452980,'2024-02-25 13:07:32','编程','计算机类','本科','5000','89.00-12.00','2','大道企业','1','小张','file/1708866448645.doc','2024-02-25 00:00:00','已查阅',1708866208345,1708866414719);
/*!40000 ALTER TABLE `toudijianli` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `username` varchar(200) NOT NULL COMMENT '用户名',
  `password` varchar(200) NOT NULL COMMENT '密码',
  `role` varchar(200) DEFAULT NULL COMMENT '角色',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='管理员';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'2024-02-25 12:51:05','admin','admin','管理员');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yonghu`
--

DROP TABLE IF EXISTS `yonghu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yonghu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yonghuzhanghao` varchar(200) NOT NULL COMMENT '用户账号',
  `yonghumima` varchar(200) NOT NULL COMMENT '用户密码',
  `yonghuxingming` varchar(200) NOT NULL COMMENT '用户姓名',
  `touxiang` longtext COMMENT '头像',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  `shoujihaoma` varchar(200) DEFAULT NULL COMMENT '手机号码',
  `xueli` varchar(200) DEFAULT NULL COMMENT '学历',
  `zhuanye` varchar(200) DEFAULT NULL COMMENT '专业',
  `gongzuojingli` varchar(200) DEFAULT NULL COMMENT '工作经历',
  `jiaoyubeijing` varchar(200) DEFAULT NULL COMMENT '教育背景',
  PRIMARY KEY (`id`),
  UNIQUE KEY `yonghuzhanghao` (`yonghuzhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=1708866208346 DEFAULT CHARSET=utf8 COMMENT='用户';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yonghu`
--

LOCK TABLES `yonghu` WRITE;
/*!40000 ALTER TABLE `yonghu` DISABLE KEYS */;
INSERT INTO `yonghu` VALUES (31,'2024-02-25 12:51:05','用户账号1','123456','用户姓名1','file/yonghuTouxiang1.jpg','男','19819881111','学历1','专业1','工作经历1','教育背景1'),(32,'2024-02-25 12:51:05','用户账号2','123456','用户姓名2','file/yonghuTouxiang2.jpg','男','19819881112','学历2','专业2','工作经历2','教育背景2'),(33,'2024-02-25 12:51:05','用户账号3','123456','用户姓名3','file/yonghuTouxiang3.jpg','男','19819881113','学历3','专业3','工作经历3','教育背景3'),(34,'2024-02-25 12:51:05','用户账号4','123456','用户姓名4','file/yonghuTouxiang4.jpg','男','19819881114','学历4','专业4','工作经历4','教育背景4'),(35,'2024-02-25 12:51:05','用户账号5','123456','用户姓名5','file/yonghuTouxiang5.jpg','男','19819881115','学历5','专业5','工作经历5','教育背景5'),(36,'2024-02-25 12:51:05','用户账号6','123456','用户姓名6','file/yonghuTouxiang6.jpg','男','19819881116','学历6','专业6','工作经历6','教育背景6'),(1708866208345,'2024-02-25 13:03:28','1','1','小张','file/1708866185074.jpeg','女','13512312312','本科','计算机及','经历','背景');
/*!40000 ALTER TABLE `yonghu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `zhaopinxinxi`
--

DROP TABLE IF EXISTS `zhaopinxinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `zhaopinxinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `gangweimingcheng` varchar(200) NOT NULL COMMENT '岗位名称',
  `fengmian` longtext COMMENT '封面',
  `gangweileixing` varchar(200) NOT NULL COMMENT '岗位类型',
  `zhaopinrenshu` varchar(200) DEFAULT NULL COMMENT '招聘人数',
  `zhuanyeyaoqiu` varchar(200) DEFAULT NULL COMMENT '专业要求',
  `xueliyaoqiu` varchar(200) DEFAULT NULL COMMENT '学历要求',
  `gongzuonianxian` varchar(200) DEFAULT NULL COMMENT '工作年限',
  `xinzidaiyu` varchar(200) NOT NULL COMMENT '薪资待遇',
  `gongzuoshijian` varchar(200) DEFAULT NULL COMMENT '工作时间',
  `gangweixiangqing` longtext COMMENT '岗位详情',
  `qiyezhanghao` varchar(200) DEFAULT NULL COMMENT '企业账号',
  `qiyemingcheng` varchar(200) DEFAULT NULL COMMENT '企业名称',
  `lianxidianhua` varchar(200) DEFAULT NULL COMMENT '联系电话',
  `qiyedizhi` varchar(200) DEFAULT NULL COMMENT '企业地址',
  `clicktime` datetime DEFAULT NULL COMMENT '最近点击时间',
  `storeupnum` int(11) DEFAULT NULL COMMENT '收藏数量',
  `clicknum` int(11) DEFAULT NULL COMMENT '点击次数',
  `fabushijian` varchar(200) DEFAULT NULL COMMENT '发布时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1708866414720 DEFAULT CHARSET=utf8 COMMENT='招聘信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `zhaopinxinxi`
--

LOCK TABLES `zhaopinxinxi` WRITE;
/*!40000 ALTER TABLE `zhaopinxinxi` DISABLE KEYS */;
INSERT INTO `zhaopinxinxi` VALUES (61,'2024-02-25 12:51:05','岗位名称1','file/zhaopinxinxiFengmian1.jpg,file/zhaopinxinxiFengmian2.jpg,file/zhaopinxinxiFengmian3.jpg','岗位类型1','招聘人数1','专业要求1','学历要求1','工作年限1','薪资待遇1','工作时间1','岗位详情1','企业账号1','企业名称1','联系电话1','企业地址1','2024-02-25 20:51:05',1,1,'发布时间1'),(62,'2024-02-25 12:51:05','岗位名称2','file/zhaopinxinxiFengmian2.jpg,file/zhaopinxinxiFengmian3.jpg,file/zhaopinxinxiFengmian4.jpg','岗位类型2','招聘人数2','专业要求2','学历要求2','工作年限2','薪资待遇2','工作时间2','岗位详情2','企业账号2','企业名称2','联系电话2','企业地址2','2024-02-25 21:02:41',2,3,'发布时间2'),(63,'2024-02-25 12:51:05','岗位名称3','file/zhaopinxinxiFengmian3.jpg,file/zhaopinxinxiFengmian4.jpg,file/zhaopinxinxiFengmian5.jpg','岗位类型3','招聘人数3','专业要求3','学历要求3','工作年限3','薪资待遇3','工作时间3','岗位详情3','企业账号3','企业名称3','联系电话3','企业地址3','2024-02-25 20:51:05',3,3,'发布时间3'),(64,'2024-02-25 12:51:05','岗位名称4','file/zhaopinxinxiFengmian4.jpg,file/zhaopinxinxiFengmian5.jpg,file/zhaopinxinxiFengmian6.jpg','岗位类型4','招聘人数4','专业要求4','学历要求4','工作年限4','薪资待遇4','工作时间4','岗位详情4','企业账号4','企业名称4','联系电话4','企业地址4','2024-02-25 20:51:05',4,4,'发布时间4'),(65,'2024-02-25 12:51:05','岗位名称5','file/zhaopinxinxiFengmian5.jpg,file/zhaopinxinxiFengmian6.jpg,file/zhaopinxinxiFengmian7.jpg','岗位类型5','招聘人数5','专业要求5','学历要求5','工作年限5','薪资待遇5','工作时间5','岗位详情5','企业账号5','企业名称5','联系电话5','企业地址5','2024-02-25 20:51:05',5,5,'发布时间5'),(66,'2024-02-25 12:51:05','岗位名称6','file/zhaopinxinxiFengmian6.jpg,file/zhaopinxinxiFengmian7.jpg,file/zhaopinxinxiFengmian8.jpg','岗位类型6','招聘人数6','专业要求6','学历要求6','工作年限6','薪资待遇6','工作时间6','岗位详情6','企业账号6','企业名称6','联系电话6','企业地址6','2024-02-25 20:51:05',6,6,'发布时间6'),(1708866414719,'2024-02-25 13:06:54','编程','file/1708866381933.png','计算机类','5','计算机','本科','无限','5000','89.00-12.00','<p>详情介绍详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情详情</p>','2','大道企业','13545645645','广州大道2号','2024-02-25 21:07:35',1,2,'5.10');
/*!40000 ALTER TABLE `zhaopinxinxi` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-03-06 12:43:01
