-- MySQL dump 10.13  Distrib 5.7.31, for Linux (x86_64)
--
-- Host: localhost    Database: cl07151140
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
-- Current Database: `cl07151140`
--

/*!40000 DROP DATABASE IF EXISTS `cl07151140`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `cl07151140` /*!40100 DEFAULT CHARACTER SET utf8mb4 */;

USE `cl07151140`;

--
-- Table structure for table `cheweifenpei`
--

DROP TABLE IF EXISTS `cheweifenpei`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `cheweifenpei` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `cheweiweizhi` varchar(200) DEFAULT NULL COMMENT '车位位置',
  `cheweitupian` longtext COMMENT '车位图片',
  `cheweihao` varchar(200) DEFAULT NULL COMMENT '车位号',
  `yuetingchefei` double DEFAULT NULL COMMENT '月停车费',
  `yezhuzhanghao` varchar(200) DEFAULT NULL COMMENT '业主账号',
  `yezhuxingming` varchar(200) DEFAULT NULL COMMENT '业主姓名',
  `zhuzhi` varchar(200) DEFAULT NULL COMMENT '住址',
  `chepaihao` varchar(200) DEFAULT NULL COMMENT '车牌号',
  `fenpeishijian` datetime DEFAULT NULL COMMENT '分配时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=157 DEFAULT CHARSET=utf8 COMMENT='车位分配';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cheweifenpei`
--

LOCK TABLES `cheweifenpei` WRITE;
/*!40000 ALTER TABLE `cheweifenpei` DISABLE KEYS */;
INSERT INTO `cheweifenpei` VALUES (151,'2024-05-08 14:16:29','车位位置1','file/cheweifenpeiCheweitupian1.jpg,file/cheweifenpeiCheweitupian2.jpg,file/cheweifenpeiCheweitupian3.jpg','车位号1',1,'业主账号1','业主姓名1','住址1','车牌号1','2024-05-08 22:16:29'),(152,'2024-05-08 14:16:29','车位位置2','file/cheweifenpeiCheweitupian2.jpg,file/cheweifenpeiCheweitupian3.jpg,file/cheweifenpeiCheweitupian4.jpg','车位号2',2,'业主账号2','业主姓名2','住址2','车牌号2','2024-05-08 22:16:29'),(153,'2024-05-08 14:16:29','车位位置3','file/cheweifenpeiCheweitupian3.jpg,file/cheweifenpeiCheweitupian4.jpg,file/cheweifenpeiCheweitupian5.jpg','车位号3',3,'业主账号3','业主姓名3','住址3','车牌号3','2024-05-08 22:16:29'),(154,'2024-05-08 14:16:29','车位位置4','file/cheweifenpeiCheweitupian4.jpg,file/cheweifenpeiCheweitupian5.jpg,file/cheweifenpeiCheweitupian6.jpg','车位号4',4,'业主账号4','业主姓名4','住址4','车牌号4','2024-05-08 22:16:29'),(155,'2024-05-08 14:16:29','车位位置5','file/cheweifenpeiCheweitupian5.jpg,file/cheweifenpeiCheweitupian6.jpg,file/cheweifenpeiCheweitupian7.jpg','车位号5',5,'业主账号5','业主姓名5','住址5','车牌号5','2024-05-08 22:16:29'),(156,'2024-05-08 14:16:29','车位位置6','file/cheweifenpeiCheweitupian6.jpg,file/cheweifenpeiCheweitupian7.jpg,file/cheweifenpeiCheweitupian8.jpg','车位号6',6,'业主账号6','业主姓名6','住址6','车牌号6','2024-05-08 22:16:29');
/*!40000 ALTER TABLE `cheweifenpei` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cheweixinxi`
--

DROP TABLE IF EXISTS `cheweixinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `cheweixinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `cheweiweizhi` varchar(200) NOT NULL COMMENT '车位位置',
  `cheweitupian` longtext COMMENT '车位图片',
  `cheweihao` varchar(200) DEFAULT NULL COMMENT '车位号',
  `yuetingchefei` double NOT NULL COMMENT '月停车费',
  `cheweizhuangtai` varchar(200) DEFAULT NULL COMMENT '车位状态',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=147 DEFAULT CHARSET=utf8 COMMENT='车位信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cheweixinxi`
--

LOCK TABLES `cheweixinxi` WRITE;
/*!40000 ALTER TABLE `cheweixinxi` DISABLE KEYS */;
INSERT INTO `cheweixinxi` VALUES (141,'2024-05-08 14:16:29','车位位置1','file/cheweixinxiCheweitupian1.jpg,file/cheweixinxiCheweitupian2.jpg,file/cheweixinxiCheweitupian3.jpg','车位号1',1,'已租'),(142,'2024-05-08 14:16:29','车位位置2','file/cheweixinxiCheweitupian2.jpg,file/cheweixinxiCheweitupian3.jpg,file/cheweixinxiCheweitupian4.jpg','车位号2',2,'已租'),(143,'2024-05-08 14:16:29','车位位置3','file/cheweixinxiCheweitupian3.jpg,file/cheweixinxiCheweitupian4.jpg,file/cheweixinxiCheweitupian5.jpg','车位号3',3,'已租'),(144,'2024-05-08 14:16:29','车位位置4','file/cheweixinxiCheweitupian4.jpg,file/cheweixinxiCheweitupian5.jpg,file/cheweixinxiCheweitupian6.jpg','车位号4',4,'已租'),(145,'2024-05-08 14:16:29','车位位置5','file/cheweixinxiCheweitupian5.jpg,file/cheweixinxiCheweitupian6.jpg,file/cheweixinxiCheweitupian7.jpg','车位号5',5,'已租'),(146,'2024-05-08 14:16:29','车位位置6','file/cheweixinxiCheweitupian6.jpg,file/cheweixinxiCheweitupian7.jpg,file/cheweixinxiCheweitupian8.jpg','车位号6',6,'已租');
/*!40000 ALTER TABLE `cheweixinxi` ENABLE KEYS */;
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
INSERT INTO `config` VALUES (1,'swiper1','file/swiperPicture1.jpg'),(2,'swiper2','file/swiperPicture2.jpg'),(3,'swiper3','file/swiperPicture3.jpg');
/*!40000 ALTER TABLE `config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discussshequxinwen`
--

DROP TABLE IF EXISTS `discussshequxinwen`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `discussshequxinwen` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) NOT NULL COMMENT '关联表id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `avatarurl` longtext COMMENT '头像',
  `nickname` varchar(200) DEFAULT NULL COMMENT '用户名',
  `content` longtext NOT NULL COMMENT '评论内容',
  `reply` longtext COMMENT '回复内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='社区新闻评论表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discussshequxinwen`
--

LOCK TABLES `discussshequxinwen` WRITE;
/*!40000 ALTER TABLE `discussshequxinwen` DISABLE KEYS */;
/*!40000 ALTER TABLE `discussshequxinwen` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discussxiaoqutongzhi`
--

DROP TABLE IF EXISTS `discussxiaoqutongzhi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `discussxiaoqutongzhi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) NOT NULL COMMENT '关联表id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `avatarurl` longtext COMMENT '头像',
  `nickname` varchar(200) DEFAULT NULL COMMENT '用户名',
  `content` longtext NOT NULL COMMENT '评论内容',
  `reply` longtext COMMENT '回复内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='小区通知评论表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discussxiaoqutongzhi`
--

LOCK TABLES `discussxiaoqutongzhi` WRITE;
/*!40000 ALTER TABLE `discussxiaoqutongzhi` DISABLE KEYS */;
/*!40000 ALTER TABLE `discussxiaoqutongzhi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `feiyongjiaona`
--

DROP TABLE IF EXISTS `feiyongjiaona`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `feiyongjiaona` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `jiaofeibianhao` varchar(200) DEFAULT NULL COMMENT '缴费编号',
  `yezhuzhanghao` varchar(200) DEFAULT NULL COMMENT '业主账号',
  `yezhuxingming` varchar(200) DEFAULT NULL COMMENT '业主姓名',
  `zhuzhi` varchar(200) DEFAULT NULL COMMENT '住址',
  `nianyue` varchar(200) DEFAULT NULL COMMENT '年月',
  `dianfei` double DEFAULT NULL COMMENT '电费',
  `shuifei` double DEFAULT NULL COMMENT '水费',
  `wuyefei` double DEFAULT NULL COMMENT '物业费',
  `tingchefei` double DEFAULT NULL COMMENT '停车费',
  `yingfufeiyong` double DEFAULT NULL COMMENT '应付费用',
  `jiaofeiriqi` date DEFAULT NULL COMMENT '缴费日期',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `ispay` varchar(200) DEFAULT NULL COMMENT '是否支付',
  PRIMARY KEY (`id`),
  UNIQUE KEY `jiaofeibianhao` (`jiaofeibianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=77 DEFAULT CHARSET=utf8 COMMENT='费用缴纳';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `feiyongjiaona`
--

LOCK TABLES `feiyongjiaona` WRITE;
/*!40000 ALTER TABLE `feiyongjiaona` DISABLE KEYS */;
INSERT INTO `feiyongjiaona` VALUES (71,'2024-05-08 14:16:28','1111111111','业主账号1','业主姓名1','住址1','年月1',1,1,1,1,1,'2024-05-08',1,'未支付'),(72,'2024-05-08 14:16:28','2222222222','业主账号2','业主姓名2','住址2','年月2',2,2,2,2,2,'2024-05-08',2,'未支付'),(73,'2024-05-08 14:16:28','3333333333','业主账号3','业主姓名3','住址3','年月3',3,3,3,3,3,'2024-05-08',3,'未支付'),(74,'2024-05-08 14:16:28','4444444444','业主账号4','业主姓名4','住址4','年月4',4,4,4,4,4,'2024-05-08',4,'未支付'),(75,'2024-05-08 14:16:28','5555555555','业主账号5','业主姓名5','住址5','年月5',5,5,5,5,5,'2024-05-08',5,'未支付'),(76,'2024-05-08 14:16:28','6666666666','业主账号6','业主姓名6','住址6','年月6',6,6,6,6,6,'2024-05-08',6,'未支付');
/*!40000 ALTER TABLE `feiyongjiaona` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fuwuxiangmu`
--

DROP TABLE IF EXISTS `fuwuxiangmu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `fuwuxiangmu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `fuwuxiangmu` varchar(200) DEFAULT NULL COMMENT '服务项目',
  `xiangmutupian` longtext COMMENT '项目图片',
  `fuwujiage` double DEFAULT NULL COMMENT '服务价格/次',
  `fuwudianhua` varchar(200) DEFAULT NULL COMMENT '服务电话',
  `fuwuxiangqing` longtext COMMENT '服务详情',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=97 DEFAULT CHARSET=utf8 COMMENT='服务项目';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fuwuxiangmu`
--

LOCK TABLES `fuwuxiangmu` WRITE;
/*!40000 ALTER TABLE `fuwuxiangmu` DISABLE KEYS */;
INSERT INTO `fuwuxiangmu` VALUES (91,'2024-05-08 14:16:28','服务项目1','file/fuwuxiangmuXiangmutupian1.jpg,file/fuwuxiangmuXiangmutupian2.jpg,file/fuwuxiangmuXiangmutupian3.jpg',1,'19819881111','服务详情1'),(92,'2024-05-08 14:16:28','服务项目2','file/fuwuxiangmuXiangmutupian2.jpg,file/fuwuxiangmuXiangmutupian3.jpg,file/fuwuxiangmuXiangmutupian4.jpg',2,'19819881112','服务详情2'),(93,'2024-05-08 14:16:28','服务项目3','file/fuwuxiangmuXiangmutupian3.jpg,file/fuwuxiangmuXiangmutupian4.jpg,file/fuwuxiangmuXiangmutupian5.jpg',3,'19819881113','服务详情3'),(94,'2024-05-08 14:16:28','服务项目4','file/fuwuxiangmuXiangmutupian4.jpg,file/fuwuxiangmuXiangmutupian5.jpg,file/fuwuxiangmuXiangmutupian6.jpg',4,'19819881114','服务详情4'),(95,'2024-05-08 14:16:28','服务项目5','file/fuwuxiangmuXiangmutupian5.jpg,file/fuwuxiangmuXiangmutupian6.jpg,file/fuwuxiangmuXiangmutupian7.jpg',5,'19819881115','服务详情5'),(96,'2024-05-08 14:16:28','服务项目6','file/fuwuxiangmuXiangmutupian6.jpg,file/fuwuxiangmuXiangmutupian7.jpg,file/fuwuxiangmuXiangmutupian8.jpg',6,'19819881116','服务详情6');
/*!40000 ALTER TABLE `fuwuxiangmu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fuwuyuyue`
--

DROP TABLE IF EXISTS `fuwuyuyue`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `fuwuyuyue` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `fuwubianhao` varchar(200) NOT NULL COMMENT '服务编号',
  `fuwuxiangmu` varchar(200) DEFAULT NULL COMMENT '服务项目',
  `yuyueshijian` datetime DEFAULT NULL COMMENT '预约时间',
  `yezhuzhanghao` varchar(200) DEFAULT NULL COMMENT '业主账号',
  `yezhuxingming` varchar(200) DEFAULT NULL COMMENT '业主姓名',
  `zhuzhi` varchar(200) DEFAULT NULL COMMENT '住址',
  `lianxidianhua` varchar(200) DEFAULT NULL COMMENT '联系电话',
  `shenqingriqi` datetime DEFAULT NULL COMMENT '申请日期',
  `shhf` longtext COMMENT '回复内容',
  `ispay` varchar(200) DEFAULT NULL COMMENT '是否支付',
  PRIMARY KEY (`id`),
  UNIQUE KEY `fuwubianhao` (`fuwubianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=107 DEFAULT CHARSET=utf8 COMMENT='服务预约';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fuwuyuyue`
--

LOCK TABLES `fuwuyuyue` WRITE;
/*!40000 ALTER TABLE `fuwuyuyue` DISABLE KEYS */;
INSERT INTO `fuwuyuyue` VALUES (101,'2024-05-08 14:16:29','1111111111','服务项目1','2024-05-08 22:16:29','业主账号1','业主姓名1','住址1','联系电话1','2024-05-08 22:16:29','','未支付'),(102,'2024-05-08 14:16:29','2222222222','服务项目2','2024-05-08 22:16:29','业主账号2','业主姓名2','住址2','联系电话2','2024-05-08 22:16:29','','未支付'),(103,'2024-05-08 14:16:29','3333333333','服务项目3','2024-05-08 22:16:29','业主账号3','业主姓名3','住址3','联系电话3','2024-05-08 22:16:29','','未支付'),(104,'2024-05-08 14:16:29','4444444444','服务项目4','2024-05-08 22:16:29','业主账号4','业主姓名4','住址4','联系电话4','2024-05-08 22:16:29','','未支付'),(105,'2024-05-08 14:16:29','5555555555','服务项目5','2024-05-08 22:16:29','业主账号5','业主姓名5','住址5','联系电话5','2024-05-08 22:16:29','','未支付'),(106,'2024-05-08 14:16:29','6666666666','服务项目6','2024-05-08 22:16:29','业主账号6','业主姓名6','住址6','联系电话6','2024-05-08 22:16:29','','未支付');
/*!40000 ALTER TABLE `fuwuyuyue` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `guzhangbaoxiu`
--

DROP TABLE IF EXISTS `guzhangbaoxiu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `guzhangbaoxiu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `baoxiubianhao` varchar(200) DEFAULT NULL COMMENT '报修编号',
  `shebeimingcheng` varchar(200) DEFAULT NULL COMMENT '设备名称',
  `shebeixinghao` varchar(200) DEFAULT NULL COMMENT '设备型号',
  `shebeileixing` varchar(200) DEFAULT NULL COMMENT '设备类型',
  `shebeiweizhi` varchar(200) DEFAULT NULL COMMENT '设备位置',
  `guzhangqingkuang` longtext COMMENT '故障情况',
  `yezhuzhanghao` varchar(200) DEFAULT NULL COMMENT '业主账号',
  `yezhuxingming` varchar(200) DEFAULT NULL COMMENT '业主姓名',
  `zhuzhi` varchar(200) DEFAULT NULL COMMENT '住址',
  `lianxidianhua` varchar(200) DEFAULT NULL COMMENT '联系电话',
  `shhf` longtext COMMENT '回复内容',
  `shenqingriqi` date DEFAULT NULL COMMENT '申请日期',
  PRIMARY KEY (`id`),
  UNIQUE KEY `baoxiubianhao` (`baoxiubianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=67 DEFAULT CHARSET=utf8 COMMENT='故障报修';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `guzhangbaoxiu`
--

LOCK TABLES `guzhangbaoxiu` WRITE;
/*!40000 ALTER TABLE `guzhangbaoxiu` DISABLE KEYS */;
INSERT INTO `guzhangbaoxiu` VALUES (61,'2024-05-08 14:16:28','1111111111','设备名称1','设备型号1','设备类型1','设备位置1','故障情况1','业主账号1','业主姓名1','住址1','联系电话1','','2024-05-08'),(62,'2024-05-08 14:16:28','2222222222','设备名称2','设备型号2','设备类型2','设备位置2','故障情况2','业主账号2','业主姓名2','住址2','联系电话2','','2024-05-08'),(63,'2024-05-08 14:16:28','3333333333','设备名称3','设备型号3','设备类型3','设备位置3','故障情况3','业主账号3','业主姓名3','住址3','联系电话3','','2024-05-08'),(64,'2024-05-08 14:16:28','4444444444','设备名称4','设备型号4','设备类型4','设备位置4','故障情况4','业主账号4','业主姓名4','住址4','联系电话4','','2024-05-08'),(65,'2024-05-08 14:16:28','5555555555','设备名称5','设备型号5','设备类型5','设备位置5','故障情况5','业主账号5','业主姓名5','住址5','联系电话5','','2024-05-08'),(66,'2024-05-08 14:16:28','6666666666','设备名称6','设备型号6','设备类型6','设备位置6','故障情况6','业主账号6','业主姓名6','住址6','联系电话6','','2024-05-08');
/*!40000 ALTER TABLE `guzhangbaoxiu` ENABLE KEYS */;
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
INSERT INTO `menu` VALUES (1,'2024-05-08 14:16:29','[{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-goods\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"轮播图\",\"menuJump\":\"列表\",\"tableName\":\"config\"}],\"fontClass\":\"icon-common5\",\"menu\":\"后台管理\",\"unicode\":\"&#xedae;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-pic\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"管理员\",\"menuJump\":\"列表\",\"tableName\":\"users\"},{\"appFrontIcon\":\"cuIcon-phone\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"业主\",\"menuJump\":\"列表\",\"tableName\":\"yezhu\"}],\"fontClass\":\"icon-common38\",\"menu\":\"管理员管理\",\"unicode\":\"&#xeeb2;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-medal\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"巡检登记\"],\"menu\":\"设备信息\",\"menuJump\":\"列表\",\"tableName\":\"shebeixinxi\"}],\"fontClass\":\"icon-common7\",\"menu\":\"设备信息\",\"unicode\":\"&#xedb4;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-list\",\"buttons\":[\"查看\",\"删除\",\"修改\"],\"menu\":\"设备巡检\",\"menuJump\":\"列表\",\"tableName\":\"shebeixunjian\"}],\"fontClass\":\"icon-common34\",\"menu\":\"设备巡检\",\"unicode\":\"&#xee85;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-circle\",\"buttons\":[\"首页总数\",\"查看\",\"审核\",\"删除\",\"维修\",\"修改\"],\"menu\":\"故障报修\",\"menuJump\":\"列表\",\"tableName\":\"guzhangbaoxiu\"},{\"appFrontIcon\":\"cuIcon-news\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"menu\":\"维修进度\",\"menuJump\":\"列表\",\"tableName\":\"weixiujindu\"}],\"fontClass\":\"icon-common25\",\"menu\":\"故障报修\",\"unicode\":\"&#xee09;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-link\",\"buttons\":[\"查看\",\"修改\",\"删除\",\"审核\",\"首页总数\"],\"menu\":\"服务预约\",\"menuJump\":\"列表\",\"tableName\":\"fuwuyuyue\"}],\"fontClass\":\"icon-edit-fill\",\"menu\":\"服务预约\",\"unicode\":\"&#xedfa;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-keyboard\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"服务项目\",\"menuJump\":\"列表\",\"tableName\":\"fuwuxiangmu\"}],\"fontClass\":\"icon-common19\",\"menu\":\"服务项目\",\"unicode\":\"&#xee00;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-similar\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"车位分配\"],\"menu\":\"车位信息\",\"menuJump\":\"列表\",\"tableName\":\"cheweixinxi\"},{\"appFrontIcon\":\"cuIcon-skin\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"menu\":\"车位分配\",\"menuJump\":\"列表\",\"tableName\":\"cheweifenpei\"}],\"fontClass\":\"icon-common36\",\"menu\":\"车位管理\",\"unicode\":\"&#xee9f;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-full\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"审核\",\"首页总数\"],\"menu\":\"费用缴纳\",\"menuJump\":\"列表\",\"tableName\":\"feiyongjiaona\"}],\"fontClass\":\"icon-common6\",\"menu\":\"费用缴纳\",\"unicode\":\"&#xedad;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-newshot\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"查看评论\"],\"menu\":\"社区新闻\",\"menuJump\":\"列表\",\"tableName\":\"shequxinwen\"},{\"appFrontIcon\":\"cuIcon-copy\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"查看评论\"],\"menu\":\"小区通知\",\"menuJump\":\"列表\",\"tableName\":\"xiaoqutongzhi\"}],\"fontClass\":\"icon-common14\",\"menu\":\"社区通知\",\"unicode\":\"&#xedfb;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-explore\",\"buttons\":[\"查看\",\"查看评论\"],\"menu\":\"社区新闻\",\"menuJump\":\"列表\",\"tableName\":\"shequxinwen\"}],\"menu\":\"社区新闻\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-rank\",\"buttons\":[\"查看\",\"查看评论\"],\"menu\":\"小区通知\",\"menuJump\":\"列表\",\"tableName\":\"xiaoqutongzhi\"}],\"menu\":\"小区通知\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-paint\",\"buttons\":[\"查看\",\"维修申报\"],\"menu\":\"设备信息\",\"menuJump\":\"列表\",\"tableName\":\"shebeixinxi\"}],\"menu\":\"设备信息\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-goodsnew\",\"buttons\":[\"查看\",\"服务预约\"],\"menu\":\"服务项目\",\"menuJump\":\"列表\",\"tableName\":\"fuwuxiangmu\"}],\"menu\":\"服务项目\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-skin\",\"buttons\":[\"查看\"],\"menu\":\"车位信息\",\"menuJump\":\"列表\",\"tableName\":\"cheweixinxi\"}],\"menu\":\"车位信息\"}],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"roleName\":\"管理员\",\"tableName\":\"users\"},{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-circle\",\"buttons\":[\"查看\"],\"menu\":\"故障报修\",\"menuJump\":\"列表\",\"tableName\":\"guzhangbaoxiu\"},{\"appFrontIcon\":\"cuIcon-news\",\"buttons\":[\"查看\"],\"menu\":\"维修进度\",\"menuJump\":\"列表\",\"tableName\":\"weixiujindu\"}],\"fontClass\":\"icon-common25\",\"menu\":\"故障报修\",\"unicode\":\"&#xee09;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-link\",\"buttons\":[\"查看\",\"支付\"],\"menu\":\"服务预约\",\"menuJump\":\"列表\",\"tableName\":\"fuwuyuyue\"}],\"fontClass\":\"icon-edit-fill\",\"menu\":\"服务预约\",\"unicode\":\"&#xedfa;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-skin\",\"buttons\":[\"查看\"],\"menu\":\"车位分配\",\"menuJump\":\"列表\",\"tableName\":\"cheweifenpei\"}],\"fontClass\":\"icon-common36\",\"menu\":\"车位管理\",\"unicode\":\"&#xee9f;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-full\",\"buttons\":[\"查看\",\"支付\"],\"menu\":\"费用缴纳\",\"menuJump\":\"列表\",\"tableName\":\"feiyongjiaona\"}],\"fontClass\":\"icon-common6\",\"menu\":\"费用缴纳\",\"unicode\":\"&#xedad;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-wenzi\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"我的收藏\",\"menuJump\":\"1\",\"tableName\":\"storeup\"}],\"fontClass\":\"icon-common5\",\"menu\":\"我的收藏\",\"unicode\":\"&#xedae;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-explore\",\"buttons\":[\"查看\",\"查看评论\"],\"menu\":\"社区新闻\",\"menuJump\":\"列表\",\"tableName\":\"shequxinwen\"}],\"menu\":\"社区新闻\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-rank\",\"buttons\":[\"查看\",\"查看评论\"],\"menu\":\"小区通知\",\"menuJump\":\"列表\",\"tableName\":\"xiaoqutongzhi\"}],\"menu\":\"小区通知\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-paint\",\"buttons\":[\"查看\",\"维修申报\"],\"menu\":\"设备信息\",\"menuJump\":\"列表\",\"tableName\":\"shebeixinxi\"}],\"menu\":\"设备信息\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-goodsnew\",\"buttons\":[\"查看\",\"服务预约\"],\"menu\":\"服务项目\",\"menuJump\":\"列表\",\"tableName\":\"fuwuxiangmu\"}],\"menu\":\"服务项目\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-skin\",\"buttons\":[\"查看\"],\"menu\":\"车位信息\",\"menuJump\":\"列表\",\"tableName\":\"cheweixinxi\"}],\"menu\":\"车位信息\"}],\"hasBackLogin\":\"否\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"是\",\"hasFrontRegister\":\"是\",\"roleName\":\"业主\",\"tableName\":\"yezhu\"}]');
/*!40000 ALTER TABLE `menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shebeixinxi`
--

DROP TABLE IF EXISTS `shebeixinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `shebeixinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `shebeimingcheng` varchar(200) NOT NULL COMMENT '设备名称',
  `tupian` longtext COMMENT '图片',
  `shebeixinghao` varchar(200) NOT NULL COMMENT '设备型号',
  `shebeiweizhi` varchar(200) NOT NULL COMMENT '设备位置',
  `shebeileixing` varchar(200) DEFAULT NULL COMMENT '设备类型',
  `zhuyishixiang` longtext COMMENT '注意事项',
  `shebeiyongtu` longtext COMMENT '设备用途',
  `shebeixiangqing` longtext COMMENT '设备详情',
  `shebeibaozhiqi` date DEFAULT NULL COMMENT '设备保质期',
  `zhuangtai` varchar(200) DEFAULT NULL COMMENT '状态',
  `shebeizhuangtai` varchar(200) DEFAULT NULL COMMENT '设备状态',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=utf8 COMMENT='设备信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shebeixinxi`
--

LOCK TABLES `shebeixinxi` WRITE;
/*!40000 ALTER TABLE `shebeixinxi` DISABLE KEYS */;
INSERT INTO `shebeixinxi` VALUES (41,'2024-05-08 14:16:28','设备名称1','file/shebeixinxiTupian1.jpg,file/shebeixinxiTupian2.jpg,file/shebeixinxiTupian3.jpg','设备型号1','设备位置1','个人物品','注意事项1','设备用途1','设备详情1','2024-05-08','已巡检','故障'),(42,'2024-05-08 14:16:28','设备名称2','file/shebeixinxiTupian2.jpg,file/shebeixinxiTupian3.jpg,file/shebeixinxiTupian4.jpg','设备型号2','设备位置2','个人物品','注意事项2','设备用途2','设备详情2','2024-05-08','已巡检','故障'),(43,'2024-05-08 14:16:28','设备名称3','file/shebeixinxiTupian3.jpg,file/shebeixinxiTupian4.jpg,file/shebeixinxiTupian5.jpg','设备型号3','设备位置3','个人物品','注意事项3','设备用途3','设备详情3','2024-05-08','已巡检','故障'),(44,'2024-05-08 14:16:28','设备名称4','file/shebeixinxiTupian4.jpg,file/shebeixinxiTupian5.jpg,file/shebeixinxiTupian6.jpg','设备型号4','设备位置4','个人物品','注意事项4','设备用途4','设备详情4','2024-05-08','已巡检','故障'),(45,'2024-05-08 14:16:28','设备名称5','file/shebeixinxiTupian5.jpg,file/shebeixinxiTupian6.jpg,file/shebeixinxiTupian7.jpg','设备型号5','设备位置5','个人物品','注意事项5','设备用途5','设备详情5','2024-05-08','已巡检','故障'),(46,'2024-05-08 14:16:28','设备名称6','file/shebeixinxiTupian6.jpg,file/shebeixinxiTupian7.jpg,file/shebeixinxiTupian8.jpg','设备型号6','设备位置6','个人物品','注意事项6','设备用途6','设备详情6','2024-05-08','已巡检','故障');
/*!40000 ALTER TABLE `shebeixinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shebeixunjian`
--

DROP TABLE IF EXISTS `shebeixunjian`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `shebeixunjian` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `shebeimingcheng` varchar(200) NOT NULL COMMENT '设备名称',
  `shebeixinghao` varchar(200) DEFAULT NULL COMMENT '设备型号',
  `shebeiweizhi` varchar(200) DEFAULT NULL COMMENT '设备位置',
  `shebeileixing` varchar(200) DEFAULT NULL COMMENT '设备类型',
  `xunjianjieguo` longtext COMMENT '巡检结果',
  `anquanyinhuan` longtext COMMENT '安全隐患',
  `xunjianshijian` datetime DEFAULT NULL COMMENT '巡检时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=57 DEFAULT CHARSET=utf8 COMMENT='设备巡检';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shebeixunjian`
--

LOCK TABLES `shebeixunjian` WRITE;
/*!40000 ALTER TABLE `shebeixunjian` DISABLE KEYS */;
INSERT INTO `shebeixunjian` VALUES (51,'2024-05-08 14:16:28','设备名称1','设备型号1','设备位置1','设备类型1','巡检结果1','安全隐患1','2024-05-08 22:16:28'),(52,'2024-05-08 14:16:28','设备名称2','设备型号2','设备位置2','设备类型2','巡检结果2','安全隐患2','2024-05-08 22:16:28'),(53,'2024-05-08 14:16:28','设备名称3','设备型号3','设备位置3','设备类型3','巡检结果3','安全隐患3','2024-05-08 22:16:28'),(54,'2024-05-08 14:16:28','设备名称4','设备型号4','设备位置4','设备类型4','巡检结果4','安全隐患4','2024-05-08 22:16:28'),(55,'2024-05-08 14:16:28','设备名称5','设备型号5','设备位置5','设备类型5','巡检结果5','安全隐患5','2024-05-08 22:16:28'),(56,'2024-05-08 14:16:28','设备名称6','设备型号6','设备位置6','设备类型6','巡检结果6','安全隐患6','2024-05-08 22:16:28');
/*!40000 ALTER TABLE `shebeixunjian` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shequxinwen`
--

DROP TABLE IF EXISTS `shequxinwen`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `shequxinwen` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `biaoti` varchar(200) NOT NULL COMMENT '标题',
  `tupian` longtext NOT NULL COMMENT '图片',
  `jianjie` longtext COMMENT '简介',
  `neirong` longtext NOT NULL COMMENT '内容',
  `faburiqi` date DEFAULT NULL COMMENT '发布日期',
  `storeupnum` int(11) DEFAULT NULL COMMENT '收藏数量',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=117 DEFAULT CHARSET=utf8 COMMENT='社区新闻';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shequxinwen`
--

LOCK TABLES `shequxinwen` WRITE;
/*!40000 ALTER TABLE `shequxinwen` DISABLE KEYS */;
INSERT INTO `shequxinwen` VALUES (111,'2024-05-08 14:16:29','标题1','file/shequxinwenTupian1.jpg,file/shequxinwenTupian2.jpg,file/shequxinwenTupian3.jpg','简介1','内容1','2024-05-08',1),(112,'2024-05-08 14:16:29','标题2','file/shequxinwenTupian2.jpg,file/shequxinwenTupian3.jpg,file/shequxinwenTupian4.jpg','简介2','内容2','2024-05-08',2),(113,'2024-05-08 14:16:29','标题3','file/shequxinwenTupian3.jpg,file/shequxinwenTupian4.jpg,file/shequxinwenTupian5.jpg','简介3','内容3','2024-05-08',3),(114,'2024-05-08 14:16:29','标题4','file/shequxinwenTupian4.jpg,file/shequxinwenTupian5.jpg,file/shequxinwenTupian6.jpg','简介4','内容4','2024-05-08',4),(115,'2024-05-08 14:16:29','标题5','file/shequxinwenTupian5.jpg,file/shequxinwenTupian6.jpg,file/shequxinwenTupian7.jpg','简介5','内容5','2024-05-08',5),(116,'2024-05-08 14:16:29','标题6','file/shequxinwenTupian6.jpg,file/shequxinwenTupian7.jpg,file/shequxinwenTupian8.jpg','简介6','内容6','2024-05-08',6);
/*!40000 ALTER TABLE `shequxinwen` ENABLE KEYS */;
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='我的收藏';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `storeup`
--

LOCK TABLES `storeup` WRITE;
/*!40000 ALTER TABLE `storeup` DISABLE KEYS */;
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
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='token表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `token`
--

LOCK TABLES `token` WRITE;
/*!40000 ALTER TABLE `token` DISABLE KEYS */;
INSERT INTO `token` VALUES (1,1,'admin','users','管理员','s9lfo8z6sfdxhke1j0si7ol3fcmaqsxx','2024-05-08 14:20:48','2024-05-08 15:20:49');
/*!40000 ALTER TABLE `token` ENABLE KEYS */;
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
INSERT INTO `users` VALUES (1,'2024-05-08 14:16:29','admin','admin','管理员');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `weixiujindu`
--

DROP TABLE IF EXISTS `weixiujindu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `weixiujindu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `baoxiubianhao` varchar(200) DEFAULT NULL COMMENT '报修编号',
  `shebeimingcheng` varchar(200) DEFAULT NULL COMMENT '设备名称',
  `shebeixinghao` varchar(200) DEFAULT NULL COMMENT '设备型号',
  `shebeiweizhi` varchar(200) DEFAULT NULL COMMENT '设备位置',
  `shebeileixing` varchar(200) DEFAULT NULL COMMENT '设备类型',
  `weixiujindu` varchar(200) DEFAULT NULL COMMENT '维修进度',
  `weixiushifudianhua` varchar(200) DEFAULT NULL COMMENT '维修师傅电话',
  `weixiushifu` varchar(200) DEFAULT NULL COMMENT '维修师傅',
  `weixiushijian` datetime DEFAULT NULL COMMENT '维修时间',
  `yezhuzhanghao` varchar(200) DEFAULT NULL COMMENT '业主账号',
  `yezhuxingming` varchar(200) DEFAULT NULL COMMENT '业主姓名',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=87 DEFAULT CHARSET=utf8 COMMENT='维修进度';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `weixiujindu`
--

LOCK TABLES `weixiujindu` WRITE;
/*!40000 ALTER TABLE `weixiujindu` DISABLE KEYS */;
INSERT INTO `weixiujindu` VALUES (81,'2024-05-08 14:16:28','报修编号1','设备名称1','设备型号1','设备位置1','设备类型1','已修好','19819881111','维修师傅1','2024-05-08 22:16:28','业主账号1','业主姓名1'),(82,'2024-05-08 14:16:28','报修编号2','设备名称2','设备型号2','设备位置2','设备类型2','已修好','19819881112','维修师傅2','2024-05-08 22:16:28','业主账号2','业主姓名2'),(83,'2024-05-08 14:16:28','报修编号3','设备名称3','设备型号3','设备位置3','设备类型3','已修好','19819881113','维修师傅3','2024-05-08 22:16:28','业主账号3','业主姓名3'),(84,'2024-05-08 14:16:28','报修编号4','设备名称4','设备型号4','设备位置4','设备类型4','已修好','19819881114','维修师傅4','2024-05-08 22:16:28','业主账号4','业主姓名4'),(85,'2024-05-08 14:16:28','报修编号5','设备名称5','设备型号5','设备位置5','设备类型5','已修好','19819881115','维修师傅5','2024-05-08 22:16:28','业主账号5','业主姓名5'),(86,'2024-05-08 14:16:28','报修编号6','设备名称6','设备型号6','设备位置6','设备类型6','已修好','19819881116','维修师傅6','2024-05-08 22:16:28','业主账号6','业主姓名6');
/*!40000 ALTER TABLE `weixiujindu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `xiaoqutongzhi`
--

DROP TABLE IF EXISTS `xiaoqutongzhi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `xiaoqutongzhi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `biaoti` varchar(200) NOT NULL COMMENT '标题',
  `tupian` longtext NOT NULL COMMENT '图片',
  `jianjie` longtext COMMENT '简介',
  `neirong` longtext NOT NULL COMMENT '内容',
  `faburiqi` date DEFAULT NULL COMMENT '发布日期',
  `storeupnum` int(11) DEFAULT NULL COMMENT '收藏数量',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=137 DEFAULT CHARSET=utf8 COMMENT='小区通知';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `xiaoqutongzhi`
--

LOCK TABLES `xiaoqutongzhi` WRITE;
/*!40000 ALTER TABLE `xiaoqutongzhi` DISABLE KEYS */;
INSERT INTO `xiaoqutongzhi` VALUES (131,'2024-05-08 14:16:29','标题1','file/xiaoqutongzhiTupian1.jpg,file/xiaoqutongzhiTupian2.jpg,file/xiaoqutongzhiTupian3.jpg','简介1','内容1','2024-05-08',1),(132,'2024-05-08 14:16:29','标题2','file/xiaoqutongzhiTupian2.jpg,file/xiaoqutongzhiTupian3.jpg,file/xiaoqutongzhiTupian4.jpg','简介2','内容2','2024-05-08',2),(133,'2024-05-08 14:16:29','标题3','file/xiaoqutongzhiTupian3.jpg,file/xiaoqutongzhiTupian4.jpg,file/xiaoqutongzhiTupian5.jpg','简介3','内容3','2024-05-08',3),(134,'2024-05-08 14:16:29','标题4','file/xiaoqutongzhiTupian4.jpg,file/xiaoqutongzhiTupian5.jpg,file/xiaoqutongzhiTupian6.jpg','简介4','内容4','2024-05-08',4),(135,'2024-05-08 14:16:29','标题5','file/xiaoqutongzhiTupian5.jpg,file/xiaoqutongzhiTupian6.jpg,file/xiaoqutongzhiTupian7.jpg','简介5','内容5','2024-05-08',5),(136,'2024-05-08 14:16:29','标题6','file/xiaoqutongzhiTupian6.jpg,file/xiaoqutongzhiTupian7.jpg,file/xiaoqutongzhiTupian8.jpg','简介6','内容6','2024-05-08',6);
/*!40000 ALTER TABLE `xiaoqutongzhi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yezhu`
--

DROP TABLE IF EXISTS `yezhu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yezhu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yezhuzhanghao` varchar(200) NOT NULL COMMENT '业主账号',
  `mima` varchar(200) NOT NULL COMMENT '密码',
  `yezhuxingming` varchar(200) NOT NULL COMMENT '业主姓名',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  `touxiang` longtext COMMENT '头像',
  `lianxidianhua` varchar(200) DEFAULT NULL COMMENT '联系电话',
  `zhuzhi` varchar(200) DEFAULT NULL COMMENT '住址',
  `chepaihao` varchar(200) DEFAULT NULL COMMENT '车牌号',
  PRIMARY KEY (`id`),
  UNIQUE KEY `yezhuzhanghao` (`yezhuzhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8 COMMENT='业主';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yezhu`
--

LOCK TABLES `yezhu` WRITE;
/*!40000 ALTER TABLE `yezhu` DISABLE KEYS */;
INSERT INTO `yezhu` VALUES (31,'2024-05-08 14:16:28','业主账号1','123456','业主姓名1','男','file/yezhuTouxiang1.jpg','19819881111','住址1','车牌号1'),(32,'2024-05-08 14:16:28','业主账号2','123456','业主姓名2','男','file/yezhuTouxiang2.jpg','19819881112','住址2','车牌号2'),(33,'2024-05-08 14:16:28','业主账号3','123456','业主姓名3','男','file/yezhuTouxiang3.jpg','19819881113','住址3','车牌号3'),(34,'2024-05-08 14:16:28','业主账号4','123456','业主姓名4','男','file/yezhuTouxiang4.jpg','19819881114','住址4','车牌号4'),(35,'2024-05-08 14:16:28','业主账号5','123456','业主姓名5','男','file/yezhuTouxiang5.jpg','19819881115','住址5','车牌号5'),(36,'2024-05-08 14:16:28','业主账号6','123456','业主姓名6','男','file/yezhuTouxiang6.jpg','19819881116','住址6','车牌号6');
/*!40000 ALTER TABLE `yezhu` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-05-09 10:23:54
