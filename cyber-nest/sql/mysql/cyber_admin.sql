-- MySQL dump 10.13  Distrib 9.3.0, for macos15.2 (arm64)
--
-- Host: localhost    Database: cyber_admin
-- ------------------------------------------------------
-- Server version	9.3.0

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
-- Current Database: `cyber_admin`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `cyber_admin` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `cyber_admin`;

--
-- Table structure for table `gen_table`
--

DROP TABLE IF EXISTS `gen_table`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gen_table` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `table_name` varchar(100) NOT NULL COMMENT '表名',
  `module_name` varchar(100) DEFAULT NULL COMMENT '模块名',
  `package_name` varchar(255) NOT NULL COMMENT '包名',
  `business_name` varchar(100) NOT NULL COMMENT '业务名',
  `entity_name` varchar(100) NOT NULL COMMENT '实体类名',
  `author` varchar(50) NOT NULL COMMENT '作者',
  `parent_menu_id` bigint DEFAULT NULL COMMENT '上级菜单ID，对应sys_menu的id ',
  `remove_table_prefix` varchar(20) DEFAULT NULL COMMENT '要移除的表前缀，如: sys_',
  `page_type` varchar(20) DEFAULT NULL COMMENT '页面类型(classic|curd)',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_deleted` tinyint DEFAULT '0' COMMENT '是否删除',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_tablename` (`table_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='代码生成配置表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gen_table`
--

LOCK TABLES `gen_table` WRITE;
/*!40000 ALTER TABLE `gen_table` DISABLE KEYS */;
/*!40000 ALTER TABLE `gen_table` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gen_table_column`
--

DROP TABLE IF EXISTS `gen_table_column`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gen_table_column` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `table_id` bigint NOT NULL COMMENT '关联的表配置ID',
  `column_name` varchar(100) DEFAULT NULL,
  `column_type` varchar(50) DEFAULT NULL,
  `column_length` int DEFAULT NULL,
  `field_name` varchar(100) NOT NULL COMMENT '字段名称',
  `field_type` varchar(100) DEFAULT NULL COMMENT '字段类型',
  `field_sort` int DEFAULT NULL COMMENT '字段排序',
  `field_comment` varchar(255) DEFAULT NULL COMMENT '字段描述',
  `max_length` int DEFAULT NULL,
  `is_required` tinyint(1) DEFAULT NULL COMMENT '是否必填',
  `is_show_in_list` tinyint(1) DEFAULT '0' COMMENT '是否在列表显示',
  `is_show_in_form` tinyint(1) DEFAULT '0' COMMENT '是否在表单显示',
  `is_show_in_query` tinyint(1) DEFAULT '0' COMMENT '是否在查询条件显示',
  `query_type` tinyint DEFAULT NULL COMMENT '查询方式',
  `form_type` tinyint DEFAULT NULL COMMENT '表单类型',
  `dict_type` varchar(50) DEFAULT NULL COMMENT '字典类型',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_table_id` (`table_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='代码生成字段配置表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gen_table_column`
--

LOCK TABLES `gen_table_column` WRITE;
/*!40000 ALTER TABLE `gen_table_column` DISABLE KEYS */;
/*!40000 ALTER TABLE `gen_table_column` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_config`
--

DROP TABLE IF EXISTS `sys_config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_config` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `config_name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '配置名称',
  `config_key` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '配置key',
  `config_value` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '配置值',
  `remark` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `create_by` bigint DEFAULT NULL COMMENT '创建人ID',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `update_by` bigint DEFAULT NULL COMMENT '更新人ID',
  `is_deleted` tinyint NOT NULL DEFAULT '0' COMMENT '逻辑删除标识(0-未删除 1-已删除)',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='系统配置表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_config`
--

LOCK TABLES `sys_config` WRITE;
/*!40000 ALTER TABLE `sys_config` DISABLE KEYS */;
INSERT INTO `sys_config` VALUES (1,'系统限流QPS','IP_QPS_THRESHOLD_LIMIT','10','单个IP请求的最大每秒查询数（QPS）阈值Key',now(),1,NULL,NULL,0);
/*!40000 ALTER TABLE `sys_config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_dept`
--

DROP TABLE IF EXISTS `sys_dept`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_dept` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) NOT NULL COMMENT '部门名称',
  `code` varchar(100) NOT NULL COMMENT '部门编号',
  `parent_id` bigint DEFAULT '0' COMMENT '父节点id',
  `tree_path` varchar(255) NOT NULL COMMENT '父节点id路径',
  `sort` smallint DEFAULT '0' COMMENT '显示顺序',
  `status` tinyint DEFAULT '1' COMMENT '状态(1-正常 0-禁用)',
  `create_by` bigint DEFAULT NULL COMMENT '创建人ID',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint DEFAULT NULL COMMENT '修改人ID',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_deleted` tinyint DEFAULT '0' COMMENT '逻辑删除标识(1-已删除 0-未删除)',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uk_code` (`code`) USING BTREE COMMENT '部门编号唯一索引'
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='部门管理表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_dept`
--

LOCK TABLES `sys_dept` WRITE;
/*!40000 ALTER TABLE `sys_dept` DISABLE KEYS */;
INSERT INTO `sys_dept` VALUES (1,'赛博技术','CYBER',0,'0',1,1,1,NULL,1,now(),0),(2,'研发部门','RD001',1,'0,1',1,1,2,NULL,2,now(),0),(3,'测试部门','QA001',1,'0,1',1,1,2,NULL,2,now(),0);
/*!40000 ALTER TABLE `sys_dept` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_dict`
--

DROP TABLE IF EXISTS `sys_dict`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_dict` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键 ',
  `dict_code` varchar(50) DEFAULT NULL COMMENT '类型编码',
  `name` varchar(50) DEFAULT NULL COMMENT '类型名称',
  `status` tinyint(1) DEFAULT '0' COMMENT '状态(0:正常;1:禁用)',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `create_by` bigint DEFAULT NULL COMMENT '创建人ID',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `update_by` bigint DEFAULT NULL COMMENT '修改人ID',
  `is_deleted` tinyint DEFAULT '0' COMMENT '是否删除(1-删除，0-未删除)',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_dict_code` (`dict_code`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='数据字典类型表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_dict`
--

LOCK TABLES `sys_dict` WRITE;
/*!40000 ALTER TABLE `sys_dict` DISABLE KEYS */;
INSERT INTO `sys_dict` VALUES (1,'gender','性别',1,NULL,now(),1,now(),1,0),(2,'notice_type','通知类型',1,NULL,now(),1,now(),1,0),(3,'notice_level','通知级别',1,NULL,now(),1,now(),1,0);
/*!40000 ALTER TABLE `sys_dict` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_dict_item`
--

DROP TABLE IF EXISTS `sys_dict_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_dict_item` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `dict_code` varchar(50) DEFAULT NULL COMMENT '关联字典编码，与sys_dict表中的dict_code对应',
  `value` varchar(50) DEFAULT NULL COMMENT '字典项值',
  `label` varchar(100) DEFAULT NULL COMMENT '字典项标签',
  `tag_type` varchar(50) DEFAULT NULL COMMENT '标签类型，用于前端样式展示（如success、warning等）',
  `status` tinyint DEFAULT '0' COMMENT '状态（1-正常，0-禁用）',
  `sort` int DEFAULT '0' COMMENT '排序',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `create_by` bigint DEFAULT NULL COMMENT '创建人ID',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `update_by` bigint DEFAULT NULL COMMENT '修改人ID',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='数据字典项表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_dict_item`
--

LOCK TABLES `sys_dict_item` WRITE;
/*!40000 ALTER TABLE `sys_dict_item` DISABLE KEYS */;
INSERT INTO `sys_dict_item` VALUES (1,'gender','1','男','primary',1,1,NULL,now(),1,now(),1),(2,'gender','2','女','danger',1,2,NULL,now(),1,now(),1),(3,'gender','0','保密','info',1,3,NULL,now(),1,now(),1),(4,'notice_type','1','系统升级','success',1,1,'',now(),1,now(),1),(5,'notice_type','2','系统维护','primary',1,2,'',now(),1,now(),1),(6,'notice_type','3','安全警告','danger',1,3,'',now(),1,now(),1),(7,'notice_type','4','假期通知','success',1,4,'',now(),1,now(),1),(8,'notice_type','5','公司新闻','primary',1,5,'',now(),1,now(),1),(9,'notice_type','99','其他','info',1,99,'',now(),1,now(),1),(10,'notice_level','L','低','info',1,1,'',now(),1,now(),1),(11,'notice_level','M','中','warning',1,2,'',now(),1,now(),1),(12,'notice_level','H','高','danger',1,3,'',now(),1,now(),1);
/*!40000 ALTER TABLE `sys_dict_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_log`
--

DROP TABLE IF EXISTS `sys_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_log` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `module` tinyint NOT NULL DEFAULT '99' COMMENT '模块，数字枚举，参考 LogModule 枚举',
  `action_type` tinyint NOT NULL COMMENT '操作类型，数字枚举，参考 ActionType 枚举',
  `title` varchar(100) NOT NULL DEFAULT '' COMMENT '前端显示标题',
  `content` text COMMENT '自定义日志内容',
  `operator_id` bigint DEFAULT NULL COMMENT '操作人ID',
  `operator_name` varchar(50) DEFAULT NULL COMMENT '操作人名称',
  `request_uri` varchar(255) DEFAULT NULL COMMENT '请求路径',
  `request_method` varchar(10) DEFAULT NULL COMMENT '请求方法',
  `ip` varchar(45) DEFAULT NULL COMMENT 'IP地址',
  `province` varchar(100) DEFAULT NULL COMMENT '省份',
  `city` varchar(100) DEFAULT NULL COMMENT '城市',
  `device` varchar(100) DEFAULT NULL COMMENT '设备',
  `os` varchar(100) DEFAULT NULL COMMENT '操作系统',
  `browser` varchar(100) DEFAULT NULL COMMENT '浏览器',
  `status` tinyint DEFAULT '1' COMMENT '0失败 1成功',
  `error_msg` varchar(255) DEFAULT NULL COMMENT '错误信息',
  `execution_time` int DEFAULT NULL COMMENT '执行时间(ms)',
  `create_time` datetime DEFAULT NULL COMMENT '操作时间',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_module_action_time` (`module`,`action_type`,`create_time`),
  KEY `idx_operator_time` (`operator_id`,`create_time`),
  KEY `idx_time` (`create_time`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='系统操作日志表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_log`
--

LOCK TABLES `sys_log` WRITE;
/*!40000 ALTER TABLE `sys_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `sys_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_menu`
--

DROP TABLE IF EXISTS `sys_menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_menu` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `parent_id` bigint NOT NULL COMMENT '父菜单ID',
  `tree_path` varchar(255) DEFAULT NULL COMMENT '父节点ID路径',
  `name` varchar(64) NOT NULL COMMENT '菜单名称',
  `type` char(1) NOT NULL COMMENT '菜单类型（C-目录 M-菜单 E-外链 B-按钮）',
  `route_name` varchar(255) DEFAULT NULL COMMENT '路由名称（Vue Router 中用于命名路由）',
  `route_path` varchar(128) DEFAULT NULL COMMENT '路由路径（Vue Router 中定义的 URL 路径）',
  `component` varchar(128) DEFAULT NULL COMMENT '组件路径（组件页面完整路径，相对于 src/views/，缺省后缀 .vue）',
  `external_url` varchar(512) DEFAULT NULL COMMENT '外链地址',
  `perm` varchar(128) DEFAULT NULL COMMENT '【按钮】权限标识',
  `always_show` tinyint DEFAULT '0' COMMENT '【目录】只有一个子路由是否始终显示（1-是 0-否）',
  `keep_alive` tinyint DEFAULT '0' COMMENT '【菜单】是否开启页面缓存（1-是 0-否）',
  `visible` tinyint(1) DEFAULT '1' COMMENT '显示状态（1-显示 0-隐藏）',
  `sort` int DEFAULT '0' COMMENT '排序',
  `icon` varchar(64) DEFAULT NULL COMMENT '菜单图标',
  `redirect` varchar(128) DEFAULT NULL COMMENT '跳转路径',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `params` json DEFAULT NULL COMMENT '路由参数',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2807 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='系统菜单表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_menu`
--

LOCK TABLES `sys_menu` WRITE;
/*!40000 ALTER TABLE `sys_menu` DISABLE KEYS */;
INSERT INTO `sys_menu` VALUES (1,0,'0','系统管理','C','','/system','Layout',NULL,NULL,NULL,NULL,1,1,'system','/system/user',now(),now(),NULL),(2,0,'0','代码生成','C','','/codegen','Layout',NULL,NULL,NULL,NULL,1,2,'code','/codegen/index',now(),now(),NULL),(5,0,'0','接口文档','C','','/api','Layout',NULL,NULL,NULL,NULL,1,5,'api','',now(),now(),NULL),(6,0,'0','组件封装','C','','/component','Layout',NULL,NULL,NULL,NULL,1,6,'menu','',now(),now(),NULL),(7,0,'0','功能演示','C','','/function','Layout',NULL,NULL,NULL,NULL,1,7,'menu','',now(),now(),NULL),(8,0,'0','多级菜单','C',NULL,'/multi-level','Layout',NULL,NULL,1,NULL,1,8,'cascader','',now(),now(),NULL),(9,0,'0','路由参数','C','','/route-param','Layout',NULL,NULL,NULL,NULL,1,9,'el-icon-ElementPlus','',now(),now(),NULL),(210,1,'0,1','用户管理','M','User','user','system/user/index',NULL,NULL,NULL,1,1,1,'el-icon-User',NULL,now(),now(),NULL),(220,1,'0,1','角色管理','M','Role','role','system/role/index',NULL,NULL,NULL,1,1,2,'role',NULL,now(),now(),NULL),(230,1,'0,1','菜单管理','M','SysMenu','menu','system/menu/index',NULL,NULL,NULL,1,1,3,'menu',NULL,now(),now(),NULL),(240,1,'0,1','部门管理','M','Dept','dept','system/dept/index',NULL,NULL,NULL,1,1,4,'tree',NULL,now(),now(),NULL),(250,1,'0,1','字典管理','M','Dict','dict','system/dict/index',NULL,NULL,NULL,1,1,5,'dict',NULL,now(),now(),NULL),(251,1,'0,1','字典项','M','DictItem','dict-item','system/dict/dict-item',NULL,NULL,0,1,0,6,'',NULL,now(),now(),NULL),(260,1,'0,1','系统日志','M','Log','log','system/log/index',NULL,NULL,0,1,1,7,'document',NULL,now(),now(),NULL),(270,1,'0,1','系统配置','M','Config','config','system/config/index',NULL,NULL,0,1,1,8,'setting',NULL,now(),now(),NULL),(280,1,'0,1','通知公告','M','Notice','notice','system/notice/index',NULL,NULL,NULL,NULL,1,9,'',NULL,now(),now(),NULL),(310,2,'0,2','代码生成','M','Codegen','codegen','codegen/index',NULL,NULL,NULL,1,1,1,'code',NULL,now(),now(),NULL),(601,5,'0,5','Swagger','E','Swagger','swagger','iframe','http://localhost:3000/api-docs',NULL,NULL,1,1,1,'document','',now(),now(),NULL),(701,6,'0,6','富文本编辑器','M','WangEditor','wang-editor','demo/wang-editor',NULL,NULL,NULL,1,1,2,'','',now(),now(),NULL),(702,6,'0,6','图片上传','M','Upload','upload','demo/upload',NULL,NULL,NULL,1,1,3,'','',now(),now(),NULL),(703,6,'0,6','图标选择器','M','DemoIconSelect','icon-select','demo/icon-select',NULL,NULL,NULL,1,1,4,'','',now(),now(),NULL),(704,6,'0,6','字典组件','M','DictDemo','dict-demo','demo/dictionary',NULL,NULL,NULL,1,1,4,'','',now(),now(),NULL),(705,6,'0,6','增删改查','M','Curd','curd','demo/curd/index',NULL,NULL,NULL,1,1,0,'','',now(),now(),NULL),(706,6,'0,6','列表选择器','M','TableSelect','table-select','demo/table-select/index',NULL,NULL,NULL,1,1,1,'','',now(),now(),NULL),(707,6,'0,6','拖拽组件','M','Drag','drag','demo/drag',NULL,NULL,NULL,NULL,1,5,'','',now(),now(),NULL),(708,6,'0,6','滚动文本','M','TextScroll','text-scroll','demo/text-scroll',NULL,NULL,NULL,NULL,1,6,'','',now(),now(),NULL),(709,6,'0,6','自适应表格操作列','M','AutoOperationColumn','operation-column','demo/auto-operation-column',NULL,NULL,NULL,1,1,1,'','',now(),now(),NULL),(801,7,'0,7','Icons','M','IconDemo','icon-demo','demo/icons',NULL,NULL,NULL,1,1,2,'el-icon-Notification','',now(),now(),NULL),(802,7,'0,7','字典实时同步','M','DictSync','dict-sync','demo/dict-sync',NULL,NULL,NULL,NULL,1,3,'','',now(),now(),NULL),(803,7,'0,7','VxeTable','M','VxeTable','vxe-table','demo/vxe-table/index',NULL,NULL,NULL,1,1,4,'el-icon-MagicStick','',now(),now(),NULL),(804,7,'0,7','CURD单文件','M','CurdSingle','curd-single','demo/curd-single',NULL,NULL,NULL,1,1,5,'el-icon-Reading','',now(),now(),NULL),(910,8,'0,8','一级菜单','C',NULL,'level-one','Layout',NULL,NULL,1,NULL,1,1,'','',now(),now(),NULL),(911,910,'0,8,910','二级菜单','C',NULL,'level-two','Layout',NULL,NULL,0,NULL,1,1,'',NULL,now(),now(),NULL),(912,911,'0,8,910,911','三级菜单 A','M','MultiLevelLevelThreeA','level-three-a','demo/multi-level/level-one/level-two/level-three-a/index',NULL,NULL,0,1,1,1,'','',now(),now(),NULL),(913,911,'0,8,910,911','三级菜单 B','M','MultiLevelLevelThreeB','level-three-b','demo/multi-level/level-one/level-two/level-three-b/index',NULL,NULL,0,1,1,2,'','',now(),now(),NULL),(1001,9,'0,9','参数(type=1)','M','RouteParamType1','route-param-type1','demo/route-param',NULL,NULL,0,1,1,1,'el-icon-Star',NULL,now(),now(),'{\"type\": \"1\"}'),(1002,9,'0,9','参数(type=2)','M','RouteParamType2','route-param-type2','demo/route-param',NULL,NULL,0,1,1,2,'el-icon-StarFilled',NULL,now(),now(),'{\"type\": \"2\"}'),(2101,210,'0,1,210','用户查询','B',NULL,'',NULL,NULL,'sys:user:list',NULL,NULL,1,1,'',NULL,now(),now(),NULL),(2102,210,'0,1,210','用户新增','B',NULL,'',NULL,NULL,'sys:user:create',NULL,NULL,1,2,'',NULL,now(),now(),NULL),(2103,210,'0,1,210','用户编辑','B',NULL,'',NULL,NULL,'sys:user:update',NULL,NULL,1,3,'',NULL,now(),now(),NULL),(2104,210,'0,1,210','用户删除','B',NULL,'',NULL,NULL,'sys:user:delete',NULL,NULL,1,4,'',NULL,now(),now(),NULL),(2105,210,'0,1,210','重置密码','B',NULL,'',NULL,NULL,'sys:user:reset-password',NULL,NULL,1,5,'',NULL,now(),now(),NULL),(2106,210,'0,1,210','用户导入','B',NULL,'',NULL,NULL,'sys:user:import',NULL,NULL,1,6,'',NULL,now(),now(),NULL),(2107,210,'0,1,210','用户导出','B',NULL,'',NULL,NULL,'sys:user:export',NULL,NULL,1,7,'',NULL,now(),now(),NULL),(2201,220,'0,1,220','角色查询','B',NULL,'',NULL,NULL,'sys:role:list',NULL,NULL,1,1,'',NULL,now(),now(),NULL),(2202,220,'0,1,220','角色新增','B',NULL,'',NULL,NULL,'sys:role:create',NULL,NULL,1,2,'',NULL,now(),now(),NULL),(2203,220,'0,1,220','角色编辑','B',NULL,'',NULL,NULL,'sys:role:update',NULL,NULL,1,3,'',NULL,now(),now(),NULL),(2204,220,'0,1,220','角色删除','B',NULL,'',NULL,NULL,'sys:role:delete',NULL,NULL,1,4,'',NULL,now(),now(),NULL),(2205,220,'0,1,220','角色分配权限','B',NULL,'',NULL,NULL,'sys:role:assign',NULL,NULL,1,5,'',NULL,now(),now(),NULL),(2301,230,'0,1,230','菜单查询','B',NULL,'',NULL,NULL,'sys:menu:list',NULL,NULL,1,1,'',NULL,now(),now(),NULL),(2302,230,'0,1,230','菜单新增','B',NULL,'',NULL,NULL,'sys:menu:create',NULL,NULL,1,2,'',NULL,now(),now(),NULL),(2303,230,'0,1,230','菜单编辑','B',NULL,'',NULL,NULL,'sys:menu:update',NULL,NULL,1,3,'',NULL,now(),now(),NULL),(2304,230,'0,1,230','菜单删除','B',NULL,'',NULL,NULL,'sys:menu:delete',NULL,NULL,1,4,'',NULL,now(),now(),NULL),(2401,240,'0,1,240','部门查询','B',NULL,'',NULL,NULL,'sys:dept:list',NULL,NULL,1,1,'',NULL,now(),now(),NULL),(2402,240,'0,1,240','部门新增','B',NULL,'',NULL,NULL,'sys:dept:create',NULL,NULL,1,2,'',NULL,now(),now(),NULL),(2403,240,'0,1,240','部门编辑','B',NULL,'',NULL,NULL,'sys:dept:update',NULL,NULL,1,3,'',NULL,now(),now(),NULL),(2404,240,'0,1,240','部门删除','B',NULL,'',NULL,NULL,'sys:dept:delete',NULL,NULL,1,4,'',NULL,now(),now(),NULL),(2501,250,'0,1,250','字典查询','B',NULL,'',NULL,NULL,'sys:dict:list',NULL,NULL,1,1,'',NULL,now(),now(),NULL),(2502,250,'0,1,250','字典新增','B',NULL,'',NULL,NULL,'sys:dict:create',NULL,NULL,1,2,'',NULL,now(),now(),NULL),(2503,250,'0,1,250','字典编辑','B',NULL,'',NULL,NULL,'sys:dict:update',NULL,NULL,1,3,'',NULL,now(),now(),NULL),(2504,250,'0,1,250','字典删除','B',NULL,'',NULL,NULL,'sys:dict:delete',NULL,NULL,1,4,'',NULL,now(),now(),NULL),(2511,251,'0,1,251','字典项查询','B',NULL,'',NULL,NULL,'sys:dict-item:list',NULL,NULL,1,1,'',NULL,now(),now(),NULL),(2512,251,'0,1,251','字典项新增','B',NULL,'',NULL,NULL,'sys:dict-item:create',NULL,NULL,1,2,'',NULL,now(),now(),NULL),(2513,251,'0,1,251','字典项编辑','B',NULL,'',NULL,NULL,'sys:dict-item:update',NULL,NULL,1,3,'',NULL,now(),now(),NULL),(2514,251,'0,1,251','字典项删除','B',NULL,'',NULL,NULL,'sys:dict-item:delete',NULL,NULL,1,4,'',NULL,now(),now(),NULL),(2601,260,'0,1,260','日志查询','B',NULL,'',NULL,NULL,'sys:log:list',NULL,NULL,1,1,'',NULL,now(),now(),NULL),(2701,270,'0,1,270','系统配置查询','B',NULL,'',NULL,NULL,'sys:config:list',0,1,1,1,'',NULL,now(),now(),NULL),(2702,270,'0,1,270','系统配置新增','B',NULL,'',NULL,NULL,'sys:config:create',0,1,1,2,'',NULL,now(),now(),NULL),(2703,270,'0,1,270','系统配置修改','B',NULL,'',NULL,NULL,'sys:config:update',0,1,1,3,'',NULL,now(),now(),NULL),(2704,270,'0,1,270','系统配置删除','B',NULL,'',NULL,NULL,'sys:config:delete',0,1,1,4,'',NULL,now(),now(),NULL),(2705,270,'0,1,270','系统配置刷新','B',NULL,'',NULL,NULL,'sys:config:refresh',0,1,1,5,'',NULL,now(),now(),NULL),(2801,280,'0,1,280','通知查询','B',NULL,'',NULL,NULL,'sys:notice:list',NULL,NULL,1,1,'',NULL,now(),now(),NULL),(2802,280,'0,1,280','通知新增','B',NULL,'',NULL,NULL,'sys:notice:create',NULL,NULL,1,2,'',NULL,now(),now(),NULL),(2803,280,'0,1,280','通知编辑','B',NULL,'',NULL,NULL,'sys:notice:update',NULL,NULL,1,3,'',NULL,now(),now(),NULL),(2804,280,'0,1,280','通知删除','B',NULL,'',NULL,NULL,'sys:notice:delete',NULL,NULL,1,4,'',NULL,now(),now(),NULL),(2805,280,'0,1,280','通知发布','B',NULL,'',NULL,NULL,'sys:notice:publish',0,1,1,5,'',NULL,now(),now(),NULL),(2806,280,'0,1,280','通知撤回','B',NULL,'',NULL,NULL,'sys:notice:revoke',0,1,1,6,'',NULL,now(),now(),NULL);
/*!40000 ALTER TABLE `sys_menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_notice`
--

DROP TABLE IF EXISTS `sys_notice`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_notice` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `title` varchar(50) DEFAULT NULL COMMENT '通知标题',
  `content` text COMMENT '通知内容',
  `type` tinyint NOT NULL COMMENT '通知类型（关联字典编码：notice_type）',
  `level` varchar(5) NOT NULL COMMENT '通知等级（字典code：notice_level）',
  `target_type` tinyint NOT NULL COMMENT '目标类型（1: 全体, 2: 指定）',
  `target_user_ids` varchar(255) DEFAULT NULL COMMENT '目标人ID集合（多个使用英文逗号,分割）',
  `publisher_id` bigint DEFAULT NULL COMMENT '发布人ID',
  `publish_status` tinyint DEFAULT '0' COMMENT '发布状态（0: 未发布, 1: 已发布, -1: 已撤回）',
  `publish_time` datetime DEFAULT NULL COMMENT '发布时间',
  `revoke_time` datetime DEFAULT NULL COMMENT '撤回时间',
  `create_by` bigint NOT NULL COMMENT '创建人ID',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_by` bigint DEFAULT NULL COMMENT '更新人ID',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_deleted` tinyint(1) DEFAULT '0' COMMENT '是否删除（0: 未删除, 1: 已删除）',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='系统通知公告表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_notice`
--

LOCK TABLES `sys_notice` WRITE;
/*!40000 ALTER TABLE `sys_notice` DISABLE KEYS */;
INSERT INTO `sys_notice` VALUES (1,'v1.0.0完成啦','<p>v1.0.0完成啦</p>',1,'H',1,NULL,NULL,0,NULL,NULL,2,now(),2,now(),0);
/*!40000 ALTER TABLE `sys_notice` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_role`
--

DROP TABLE IF EXISTS `sys_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_role` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(64) NOT NULL COMMENT '角色名称',
  `code` varchar(32) NOT NULL COMMENT '角色编码',
  `sort` int DEFAULT NULL COMMENT '显示顺序',
  `status` tinyint(1) DEFAULT '1' COMMENT '角色状态(1-正常 0-停用)',
  `data_scope` tinyint DEFAULT NULL COMMENT '数据权限(1-所有数据 2-部门及子部门数据 3-本部门数据 4-本人数据 5-自定义部门数据)',
  `create_by` bigint DEFAULT NULL COMMENT '创建人 ID',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint DEFAULT NULL COMMENT '更新人ID',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_deleted` tinyint(1) DEFAULT '0' COMMENT '逻辑删除标识(0-未删除 1-已删除)',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uk_name` (`name`) USING BTREE COMMENT '角色名称唯一索引',
  UNIQUE KEY `uk_code` (`code`) USING BTREE COMMENT '角色编码唯一索引'
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='系统角色表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_role`
--

LOCK TABLES `sys_role` WRITE;
/*!40000 ALTER TABLE `sys_role` DISABLE KEYS */;
INSERT INTO `sys_role` VALUES (1,'超级管理员','ROOT',1,1,1,NULL,now(),NULL,now(),0),(2,'系统管理员','ADMIN',2,1,1,NULL,now(),NULL,NULL,0),(3,'访问游客','GUEST',3,1,3,NULL,now(),NULL,now(),0),(4,'部门主管','DEPT_MANAGER',4,1,2,NULL,now(),NULL,now(),0),(5,'部门成员','DEPT_MEMBER',5,1,3,NULL,now(),NULL,now(),0),(6,'普通员工','EMPLOYEE',6,1,4,NULL,now(),NULL,now(),0),(7,'自定义权限用户','CUSTOM_USER',7,1,5,NULL,now(),NULL,now(),0);
/*!40000 ALTER TABLE `sys_role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_role_dept`
--

DROP TABLE IF EXISTS `sys_role_dept`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_role_dept` (
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `dept_id` bigint NOT NULL COMMENT '部门ID',
  UNIQUE KEY `uk_roleid_deptid` (`role_id`,`dept_id`) USING BTREE COMMENT '角色部门唯一索引'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='角色部门关联表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_role_dept`
--

LOCK TABLES `sys_role_dept` WRITE;
/*!40000 ALTER TABLE `sys_role_dept` DISABLE KEYS */;
INSERT INTO `sys_role_dept` VALUES (7,1),(7,2);
/*!40000 ALTER TABLE `sys_role_dept` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_role_menu`
--

DROP TABLE IF EXISTS `sys_role_menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_role_menu` (
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `menu_id` bigint NOT NULL COMMENT '菜单ID',
  UNIQUE KEY `uk_roleid_menuid` (`role_id`,`menu_id`) USING BTREE COMMENT '角色菜单唯一索引'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='角色菜单关联表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_role_menu`
--

LOCK TABLES `sys_role_menu` WRITE;
/*!40000 ALTER TABLE `sys_role_menu` DISABLE KEYS */;
INSERT INTO `sys_role_menu` VALUES (2,1),(2,2),(2,5),(2,6),(2,7),(2,8),(2,9),(2,210),(2,220),(2,230),(2,240),(2,250),(2,251),(2,260),(2,270),(2,280),(2,310),(2,502),(2,503),(2,601),(2,701),(2,702),(2,703),(2,704),(2,705),(2,706),(2,707),(2,708),(2,709),(2,801),(2,802),(2,803),(2,804),(2,910),(2,911),(2,912),(2,913),(2,1001),(2,1002),(2,2101),(2,2102),(2,2103),(2,2104),(2,2105),(2,2106),(2,2107),(2,2201),(2,2202),(2,2203),(2,2204),(2,2205),(2,2301),(2,2302),(2,2303),(2,2304),(2,2401),(2,2402),(2,2403),(2,2404),(2,2501),(2,2502),(2,2503),(2,2504),(2,2511),(2,2512),(2,2513),(2,2514),(2,2601),(2,2701),(2,2702),(2,2703),(2,2704),(2,2705),(2,2801),(2,2802),(2,2803),(2,2804),(2,2805),(2,2806),(4,1),(4,210),(4,220),(4,2101),(4,2102),(4,2103),(4,2104),(4,2105),(4,2106),(4,2107),(4,2201),(4,2202),(4,2203),(4,2204),(4,2205),(5,1),(5,210),(5,220),(5,2101),(5,2102),(5,2103),(5,2104),(5,2105),(5,2106),(5,2107),(5,2201),(5,2202),(5,2203),(5,2204),(5,2205),(6,1),(6,210),(6,220),(6,2101),(6,2102),(6,2103),(6,2104),(6,2105),(6,2106),(6,2107),(6,2201),(6,2202),(6,2203),(6,2204),(6,2205),(7,1),(7,210),(7,220),(7,2101),(7,2102),(7,2103),(7,2104),(7,2105),(7,2106),(7,2107),(7,2201),(7,2202),(7,2203),(7,2204),(7,2205);
/*!40000 ALTER TABLE `sys_role_menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_user`
--

DROP TABLE IF EXISTS `sys_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_user` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `username` varchar(64) DEFAULT NULL COMMENT '用户名',
  `nickname` varchar(64) DEFAULT NULL COMMENT '昵称',
  `gender` tinyint(1) DEFAULT '1' COMMENT '性别((1-男 2-女 0-保密)',
  `password` varchar(100) DEFAULT NULL COMMENT '密码',
  `dept_id` int DEFAULT NULL COMMENT '部门ID',
  `avatar` varchar(255) DEFAULT NULL COMMENT '用户头像',
  `mobile` varchar(20) DEFAULT NULL COMMENT '联系方式',
  `status` tinyint(1) DEFAULT '1' COMMENT '状态(1-正常 0-禁用)',
  `email` varchar(128) DEFAULT NULL COMMENT '用户邮箱',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `create_by` bigint DEFAULT NULL COMMENT '创建人ID',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `update_by` bigint DEFAULT NULL COMMENT '修改人ID',
  `is_deleted` tinyint(1) DEFAULT '0' COMMENT '逻辑删除标识(0-未删除 1-已删除)',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='系统用户表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_user`
--

LOCK TABLES `sys_user` WRITE;
/*!40000 ALTER TABLE `sys_user` DISABLE KEYS */;
INSERT INTO `sys_user` VALUES (1,'root','赛博技术',0,'$2a$10$xVWsNOhHrCxh5UbpCE7/HuJ.PAOKcYAqRxD2CO2nVnJS.IAXkr5aq',NULL,'/logo.png','18812345677',1,'cyber@example.com',now(),NULL,now(),NULL,0),(2,'admin','系统管理员',1,'$2a$10$xVWsNOhHrCxh5UbpCE7/HuJ.PAOKcYAqRxD2CO2nVnJS.IAXkr5aq',1,'/logo.png','18888888888',1,'cyber@example.com',now(),NULL,now(),NULL,0),(3,'test','测试小用户',1,'$2a$10$xVWsNOhHrCxh5UbpCE7/HuJ.PAOKcYAqRxD2CO2nVnJS.IAXkr5aq',3,'/logo.png','18812345679',1,'cyber@example.com',now(),NULL,now(),NULL,0),(4,'dept_manager','部门主管',1,'$2a$10$xVWsNOhHrCxh5UbpCE7/HuJ.PAOKcYAqRxD2CO2nVnJS.IAXkr5aq',1,'/logo.png','18812345680',1,'manager@example.com',now(),NULL,now(),NULL,0),(5,'dept_member','部门成员',1,'$2a$10$xVWsNOhHrCxh5UbpCE7/HuJ.PAOKcYAqRxD2CO2nVnJS.IAXkr5aq',1,'/logo.png','18812345681',1,'member@example.com',now(),NULL,now(),NULL,0),(6,'employee','普通员工',1,'$2a$10$xVWsNOhHrCxh5UbpCE7/HuJ.PAOKcYAqRxD2CO2nVnJS.IAXkr5aq',2,'/logo.png','18812345682',1,'employee@example.com',now(),NULL,now(),NULL,0),(7,'custom_user','自定义权限用户',1,'$2a$10$xVWsNOhHrCxh5UbpCE7/HuJ.PAOKcYAqRxD2CO2nVnJS.IAXkr5aq',3,'/logo.png','18812345683',1,'custom@example.com',now(),NULL,now(),NULL,0);
/*!40000 ALTER TABLE `sys_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_user_notice`
--

DROP TABLE IF EXISTS `sys_user_notice`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_user_notice` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `notice_id` bigint NOT NULL COMMENT '公共通知id',
  `user_id` bigint NOT NULL COMMENT '用户id',
  `is_read` tinyint DEFAULT '0' COMMENT '读取状态（0: 未读, 1: 已读）',
  `read_time` datetime DEFAULT NULL COMMENT '阅读时间',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_deleted` tinyint DEFAULT '0' COMMENT '逻辑删除(0: 未删除, 1: 已删除)',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='用户通知公告关联表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_user_notice`
--

LOCK TABLES `sys_user_notice` WRITE;
/*!40000 ALTER TABLE `sys_user_notice` DISABLE KEYS */;
/*!40000 ALTER TABLE `sys_user_notice` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_user_role`
--

DROP TABLE IF EXISTS `sys_user_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_user_role` (
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `role_id` bigint NOT NULL COMMENT '角色ID',
  PRIMARY KEY (`user_id`,`role_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='用户角色关联表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_user_role`
--

LOCK TABLES `sys_user_role` WRITE;
/*!40000 ALTER TABLE `sys_user_role` DISABLE KEYS */;
INSERT INTO `sys_user_role` VALUES (1,1),(2,2),(3,3),(4,4),(5,5),(6,6),(7,7);
/*!40000 ALTER TABLE `sys_user_role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_user_social`
--

DROP TABLE IF EXISTS `sys_user_social`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_user_social` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `platform` varchar(20) NOT NULL COMMENT '平台类型(WECHAT_MINI/WECHAT_MP/ALIPAY/QQ/APPLE)',
  `openid` varchar(64) NOT NULL COMMENT '平台openid',
  `unionid` varchar(64) DEFAULT NULL COMMENT '微信unionid',
  `nickname` varchar(64) DEFAULT NULL COMMENT '第三方昵称',
  `avatar` varchar(255) DEFAULT NULL COMMENT '第三方头像URL',
  `session_key` varchar(128) DEFAULT NULL COMMENT '微信session_key',
  `verified` tinyint(1) DEFAULT '1' COMMENT '是否已验证(1-已验证 0-未验证)',
  `create_time` datetime DEFAULT NULL COMMENT '绑定时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_platform_openid` (`platform`,`openid`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_unionid` (`unionid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='用户第三方账号绑定表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_user_social`
--

LOCK TABLES `sys_user_social` WRITE;
/*!40000 ALTER TABLE `sys_user_social` DISABLE KEYS */;
/*!40000 ALTER TABLE `sys_user_social` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

