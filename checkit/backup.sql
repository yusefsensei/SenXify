/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.20-11.8.9-MariaDB, for debian-linux-gnu (x86_64)
--
-- Host: db    Database: faoxima
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Table structure for table `Discount`
--

DROP TABLE IF EXISTS `Discount`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Discount` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `price` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `limituse` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `limitused` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `target_user` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `expire_at` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_disc_code` (`code`(191))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Discount`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `Discount` WRITE;
/*!40000 ALTER TABLE `Discount` DISABLE KEYS */;
/*!40000 ALTER TABLE `Discount` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `DiscountSell`
--

DROP TABLE IF EXISTS `DiscountSell`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `DiscountSell` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `codeDiscount` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `limitDiscount` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `agent` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `usefirst` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `useuser` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `code_product` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `code_panel` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `time` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `usedDiscount` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `section` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `value_type` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `target_user` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `targeting_mode` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `code_category` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_ds_code` (`codeDiscount`(191))
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `DiscountSell`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `DiscountSell` WRITE;
/*!40000 ALTER TABLE `DiscountSell` DISABLE KEYS */;
INSERT INTO `DiscountSell` VALUES
(1,'YALDA','25','0','allusers','0','0','all','/all','0','all','0','all','percent',NULL,'active','none','all');
/*!40000 ALTER TABLE `DiscountSell` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `Giftcodeconsumed`
--

DROP TABLE IF EXISTS `Giftcodeconsumed`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Giftcodeconsumed` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_user` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `kind` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `consumed_at` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `released` tinyint(1) NOT NULL DEFAULT '0',
  `related_order` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_gcc_id_user` (`id_user`(191))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Giftcodeconsumed`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `Giftcodeconsumed` WRITE;
/*!40000 ALTER TABLE `Giftcodeconsumed` DISABLE KEYS */;
/*!40000 ALTER TABLE `Giftcodeconsumed` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `PaySetting`
--

DROP TABLE IF EXISTS `PaySetting`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `PaySetting` (
  `NamePay` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ValuePay` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`NamePay`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `PaySetting`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `PaySetting` WRITE;
/*!40000 ALTER TABLE `PaySetting` DISABLE KEYS */;
INSERT INTO `PaySetting` VALUES
('api_nowpayment','0'),
('api_plisio','0'),
('apiabangateway',''),
('apiatlaspay',''),
('apiblupal',''),
('apicubepay',''),
('apiiranpay','0'),
('apinowpayment','0'),
('apirialit',''),
('apiternado','0'),
('apitetraminator',''),
('apitonpay',''),
('apivariza',''),
('atlaspay_payment_mode','official'),
('atlaspay_webhook_secret',''),
('autoconfirmcart','offauto'),
('card_cycle_7638051893','1'),
('card_cycle_87147109','1'),
('cardnumber','603700000000'),
('CartDirect','mmp_shadow'),
('Cartstatus','oncard'),
('Cartstatuspv','offcardpv'),
('cashbacknowpayment','0'),
('cashbacknowpayment_target','all'),
('chashbackabangateway','0'),
('chashbackabangateway_target','all'),
('chashbackatlaspay','0'),
('chashbackatlaspay_target','all'),
('chashbackblupal','0'),
('chashbackblupal_target','all'),
('chashbackcart','0'),
('chashbackcart_target','all'),
('chashbackcubepay','0'),
('chashbackcubepay_target','all'),
('chashbackiranpay2','0'),
('chashbackiranpay2_target','all'),
('chashbackperfect','0'),
('chashbackplisio','0'),
('chashbackplisio_target','all'),
('chashbackrialit','0'),
('chashbackrialit_target','all'),
('chashbackstar','0'),
('chashbackstar_target','all'),
('chashbacktetraminator','0'),
('chashbacktetraminator_target','all'),
('chashbacktonpay','0'),
('chashbacktonpay_target','all'),
('chashbackvariza','0'),
('chashbackvariza_target','all'),
('chashbackzarinpal','0'),
('chashbackzarinpal_target','all'),
('checkpaycartfirst','offpayverify'),
('cryptocheck_amount_tolerance','0'),
('cryptocheck_cashback_TON','0'),
('cryptocheck_cashback_TRX','0'),
('cryptocheck_cashback_USDT_TON','0'),
('cryptocheck_cashback_USDT_TRC20','0'),
('cryptocheck_invoice_ttl','1800'),
('cryptocheck_invoice_ttl_iranian','1800'),
('cryptocheck_iranian_threshold','1'),
('cryptocheck_iranian_tolerance','2'),
('cryptocheck_max_retries','10'),
('cryptocheck_overpay_tolerance','0'),
('cryptocheck_tonapi_key',''),
('cryptocheck_trongrid_key',''),
('digistatus','offdigi'),
('Exception_auto_cart','{}'),
('feecubepay','0'),
('helpabangateway','2'),
('helpatlaspay','2'),
('helpblupal','2'),
('helpcart','2'),
('helpcubepay','2'),
('helpiranpay2','2'),
('helpnowpayment','2'),
('helpofflinearze','2'),
('helpperfectmony','2'),
('helpplisio','2'),
('helprialit','2'),
('helpstar','2'),
('helptetraminator','2'),
('helptonpay','2'),
('helpvariza','2'),
('helpzarinpal','2'),
('ipnsigningkeytronado',''),
('marchent_tronseller','0'),
('maxbalance','{\"f\":\"1000000\",\"n\":\"1000000\",\"n2\":\"1000000\"}'),
('maxbalanceabangateway','1000000'),
('maxbalanceatlaspay','2000000'),
('maxbalanceblupal','1000000'),
('maxbalancecart','1000000'),
('maxbalancecubepay','1000000'),
('maxbalancedigitaltron','1000000'),
('maxbalanceiranpay','1000000'),
('maxbalanceiranpay2','1000000'),
('maxbalancenowpayment','1000000'),
('maxbalancepaynotverify','1000000'),
('maxbalanceperfect','1000000'),
('maxbalanceplisio','1000000'),
('maxbalancerialit','10000000'),
('maxbalancestar','1000000'),
('maxbalancetetraminator','10000000'),
('maxbalancetonpay','1000000'),
('maxbalancevariza','1000000'),
('maxbalancezarinpal','1000000'),
('merchant_zarinpal','0'),
('minbalance','{\"f\":\"20000\",\"n\":\"20000\",\"n2\":\"20000\"}'),
('minbalanceabangateway','20000'),
('minbalanceatlaspay','50000'),
('minbalanceblupal','20000'),
('minbalancecart','20000'),
('minbalancecubepay','20000'),
('minbalancedigitaltron','20000'),
('minbalanceiranpay','20000'),
('minbalanceiranpay2','20000'),
('minbalancenowpayment','20000'),
('minbalancepaynotverify','20000'),
('minbalanceperfect','20000'),
('minbalanceplisio','20000'),
('minbalancerialit','50000'),
('minbalancestar','20000'),
('minbalancetetraminator','50000'),
('minbalancetonpay','20000'),
('minbalancevariza','20000'),
('minbalancezarinpal','20000'),
('namecard','تنظیم نشده'),
('nowpayment_ipn_secret',''),
('nowpaymentstatus','offnowpayment'),
('randomwallet_amounts','[50000,75000,100000,150000,200000,250000,500000,1000000]'),
('randomwallet_status','0'),
('rialit_trusted_ips','3.123.103.100'),
('rialit_trusted_proxies',''),
('rialit_webhook_checked_at','0'),
('rialit_webhook_last_action',''),
('rialit_webhook_last_message',''),
('rialit_webhook_status','not_configured'),
('rialit_webhook_url',''),
('sbv_lifetime_min','30'),
('sbv_panel_7638051893','102'),
('sbv_status','off'),
('statusabangateway','offabangateway'),
('statusatlaspay','offatlaspay'),
('statusblupal','offblupal'),
('statuscardautoconfirm','offautoconfirm'),
('statuscubepay','offcubepay'),
('statusnowpayment','0'),
('statusrialit','offrialit'),
('statusstar','1'),
('statustarnado','offternado'),
('statustetraminator','offtetraminator'),
('statustonpay','offtonpay'),
('statusvariza','offvariza'),
('tonpay_custom_api_key',''),
('tonpay_payment_mode','bot'),
('urlabangateway',''),
('variza_webhook_secret',''),
('wageFromBusinessPercentageTronado','0'),
('walletaddress',''),
('zarinpalstatus','offzarinpal');
/*!40000 ALTER TABLE `PaySetting` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `Payment_report`
--

DROP TABLE IF EXISTS `Payment_report`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Payment_report` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `id_user` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_order` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `time` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `at_updated` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `price` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dec_not_confirmed` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `Payment_Method` varchar(400) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_Status` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bottype` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `message_id` int DEFAULT NULL,
  `id_invoice` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `source` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `card_photo_file_id` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `card_last4` varchar(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `report_chat_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `report_message_id` int DEFAULT NULL,
  `report_thread_id` int DEFAULT NULL,
  `private_receipt_targets` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `direct_payment_done` tinyint(1) DEFAULT NULL,
  `charge_bonus` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `discount_code` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `discount_amount` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `price_before_discount` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `discount_consumed` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `crypto_currency` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `crypto_network` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `crypto_amount` decimal(30,9) DEFAULT NULL,
  `crypto_wallet_to` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `crypto_tx_hash` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `crypto_hash_at` bigint DEFAULT NULL,
  `crypto_check_count` int NOT NULL DEFAULT '0',
  `crypto_last_error` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `crypto_sender_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `crypto_iranian_mode` tinyint(1) NOT NULL DEFAULT '0',
  `crypto_rate_irt` decimal(20,4) DEFAULT NULL,
  `tracking_code` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tronado_payment_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tonpay_invoice_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tonpay_invoice_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tonpay_web_invoice_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tonpay_last_checked_at` bigint DEFAULT NULL,
  `tonpay_gateway_mode` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tonpay_final_amount` bigint DEFAULT NULL,
  `tonpay_card_number` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tonpay_card_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tonpay_remote_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tonpay_created_at` bigint DEFAULT NULL,
  `tonpay_receipt_available_at` bigint DEFAULT NULL,
  `tonpay_receipt_submitted_at` bigint DEFAULT NULL,
  `tonpay_review_deadline_at` bigint DEFAULT NULL,
  `tonpay_local_state` varchar(24) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tonpay_card_changed_at` bigint DEFAULT NULL,
  `tonpay_change_card_exhausted` tinyint(1) NOT NULL DEFAULT '0',
  `tonpay_show_change_card` tinyint(1) DEFAULT NULL,
  `tonpay_change_card_cooldown_seconds` int DEFAULT NULL,
  `tonpay_remaining_amount` bigint DEFAULT NULL,
  `tonpay_remaining_invoice_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tonpay_remaining_card_number` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tonpay_remaining_card_holder` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tonpay_remaining_receipt_received` tinyint(1) NOT NULL DEFAULT '0',
  `tonpay_remaining_receipt_at` bigint DEFAULT NULL,
  `tonpay_refund_amount` bigint DEFAULT NULL,
  `tonpay_refund_pending` tinyint(1) NOT NULL DEFAULT '0',
  `tonpay_refund_card_submitted_at` bigint DEFAULT NULL,
  `rialit_token` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rialit_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rialit_payer_id` bigint DEFAULT NULL,
  `rialit_payer_amount` bigint DEFAULT NULL,
  `rialit_payer_fee` bigint DEFAULT NULL,
  `rialit_created_at` bigint DEFAULT NULL,
  `rialit_last_checked_at` bigint DEFAULT NULL,
  `rialit_local_state` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rialit_abandoned_at` bigint DEFAULT NULL,
  `rialit_paid_at` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rialit_reference` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tetraminator_pay_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tetraminator_callback_token` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tetraminator_payment_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tetraminator_status` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tetraminator_amount` bigint DEFAULT NULL,
  `tetraminator_created_at` bigint DEFAULT NULL,
  `tetraminator_last_checked_at` bigint DEFAULT NULL,
  `tetraminator_webhook_at` bigint DEFAULT NULL,
  `tetraminator_confirmed_at` bigint DEFAULT NULL,
  `tetraminator_local_state` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tetraminator_abandoned_at` bigint DEFAULT NULL,
  `cubepay_authority` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cubepay_payment_link` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cubepay_method` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `blupal_invoice_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `blupal_payment_link` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `atlaspay_order_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `atlaspay_tracking_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `atlaspay_payment_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `atlaspay_receipt_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `atlaspay_gateway_mode` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `atlaspay_total_amount` bigint DEFAULT NULL,
  `atlaspay_card_number` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `atlaspay_card_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `atlaspay_bank_name` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `atlaspay_remote_status` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `atlaspay_created_at` bigint DEFAULT NULL,
  `atlaspay_deadline_at` bigint DEFAULT NULL,
  `atlaspay_local_state` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `atlaspay_last_checked_at` bigint DEFAULT NULL,
  `atlaspay_actual_received` bigint DEFAULT NULL,
  `atlaspay_manual_delivery` tinyint(1) NOT NULL DEFAULT '0',
  `payment_processing_version` tinyint DEFAULT NULL,
  `tronado_tron_amount` decimal(24,8) DEFAULT NULL,
  `tronado_wage_pct` smallint DEFAULT NULL,
  `tronado_estimated_toman` bigint DEFAULT NULL,
  `tronado_token` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tronado_created_at` bigint DEFAULT NULL,
  `tronado_local_state` varchar(24) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tronado_last_checked_at` bigint DEFAULT NULL,
  `tronado_review_reason` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tronado_paid_toman` bigint DEFAULT NULL,
  `stars_amount` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_pr_rialit_token` (`rialit_token`),
  UNIQUE KEY `uniq_pr_tetraminator_pay_id` (`tetraminator_pay_id`),
  UNIQUE KEY `uniq_pr_tetraminator_cb` (`tetraminator_callback_token`),
  UNIQUE KEY `uniq_pr_crypto_hash` (`crypto_tx_hash`),
  KEY `idx_paymentreport_source` (`source`),
  KEY `idx_pr_blupal_invoice` (`blupal_invoice_id`),
  KEY `idx_pr_atlaspay_order` (`atlaspay_order_id`),
  KEY `idx_pr_rialit_created` (`rialit_created_at`),
  KEY `idx_pr_tetraminator_created` (`tetraminator_created_at`),
  KEY `idx_pr_source_user` (`source`,`id_user`),
  KEY `idx_pr_cubepay_authority` (`cubepay_authority`),
  KEY `idx_pr_crypto_pending` (`payment_Status`,`crypto_currency`),
  KEY `idx_pr_crypto_sender` (`crypto_currency`,`crypto_sender_address`),
  KEY `idx_pr_id_order` (`id_order`(191)),
  KEY `idx_pr_status_method` (`payment_Status`,`Payment_Method`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Payment_report`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `Payment_report` WRITE;
/*!40000 ALTER TABLE `Payment_report` DISABLE KEYS */;
INSERT INTO `Payment_report` VALUES
(1,'7638051893','0ddbb810af','2026/12/14 10:29:59','2026/12/14 10:30:51','45000','receipt-submitted | [service-created at 2026-12-14 10:30:49 username=7638051893-9609]','cart to cart','paid',NULL,106,'getconfigafterpay|7638051893-9609',NULL,'AgACAgQAAxkBAANrax-T_iSmB80w1r6ChRdIot-1qMUAAtYYaxvvJvlQBp6P5Rj3AAF1AQADAgADeQADPQQ',NULL,'-1005890679259',26,11,NULL,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
(2,'87147109','4f0b9e5c0f','2026/12/16 21:39:41','2026/12/16 21:40:22','44712','cancelled:user_back','cart to cart','cancelled',NULL,16199,'getconfigafterpay|87147109-66e8',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
(3,'87147109','bc7db44c69','2026/12/16 22:07:45','2026/12/16 22:12:03','45000','receipt-submitted','cart to cart','paid',NULL,16278,'|',NULL,'AgACAgQAAxkBAAI_SWsi1AaKyvpDFrt77I-6u5ISMRxaAAIDEGsbKZUZUXvQRlR5ClMYAQADAgADdwADPQQ',NULL,'-1005890679259',64,11,NULL,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
(4,'87147109','9828a23849','2026/12/16 22:24:10',NULL,'15000',NULL,'add balance by admin','paid',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `Payment_report` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `PublicLog_Queue`
--

DROP TABLE IF EXISTS `PublicLog_Queue`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `PublicLog_Queue` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `chat_id` varchar(600) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `text` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `reply_markup` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `attempts` int unsigned NOT NULL DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `sent_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_plq_pending` (`sent_at`,`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `PublicLog_Queue`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `PublicLog_Queue` WRITE;
/*!40000 ALTER TABLE `PublicLog_Queue` DISABLE KEYS */;
/*!40000 ALTER TABLE `PublicLog_Queue` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `Requestagent`
--

DROP TABLE IF EXISTS `Requestagent`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Requestagent` (
  `id` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `username` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `time` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `Description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Requestagent`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `Requestagent` WRITE;
/*!40000 ALTER TABLE `Requestagent` DISABLE KEYS */;
/*!40000 ALTER TABLE `Requestagent` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `admin`
--

DROP TABLE IF EXISTS `admin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `admin` (
  `id_admin` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `username` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `password_hash` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `iplogin` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rule` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_ticket_seen` int DEFAULT '0',
  `ad_modal_hidden_until` int DEFAULT '0',
  PRIMARY KEY (`id_admin`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `admin` WRITE;
/*!40000 ALTER TABLE `admin` DISABLE KEYS */;
INSERT INTO `admin` VALUES
('5026048629','root','4c41aba355','$2y$10$7tBIrUKqwkfmscinbddQNOcFJzZrZDLcZoSIEtZ7Zcd0emQQIpu/m',NULL,'administrator',0,0),
('7638051893','admin','0033f50c3d','$2y$10$f8FmFimnmIDXRzYD3azD6e/y.Zfo2DA5DoOYNasOfkRsYtyg5kQp6',NULL,'administrator',2,0);
/*!40000 ALTER TABLE `admin` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `affiliate_referral_claims`
--

DROP TABLE IF EXISTS `affiliate_referral_claims`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `affiliate_referral_claims` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `reagent` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `invitee_id` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `claim_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `claim_date` date NOT NULL,
  `time` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `invitee_id` (`invitee_id`),
  KEY `idx_arc_reagent_date` (`reagent`,`claim_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `affiliate_referral_claims`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `affiliate_referral_claims` WRITE;
/*!40000 ALTER TABLE `affiliate_referral_claims` DISABLE KEYS */;
/*!40000 ALTER TABLE `affiliate_referral_claims` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `affiliates`
--

DROP TABLE IF EXISTS `affiliates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `affiliates` (
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `status_commission` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Discount` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `price_Discount` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `porsant_one_buy` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_media` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `banner_text` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `require_phone_verified` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `min_account_age_hours` int DEFAULT '0',
  `daily_referral_cap` int DEFAULT '0',
  `monthly_referral_cap` int DEFAULT '0',
  `menu_keyboard_mode` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `affiliates`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `affiliates` WRITE;
/*!40000 ALTER TABLE `affiliates` DISABLE KEYS */;
INSERT INTO `affiliates` VALUES
('none','oncommission','onDiscountaffiliates',NULL,'off_buy_porsant','none',NULL,'off_require_phone',0,0,0,'reply_menu');
/*!40000 ALTER TABLE `affiliates` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `app`
--

DROP TABLE IF EXISTS `app`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `app` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `link` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `app`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `app` WRITE;
/*!40000 ALTER TABLE `app` DISABLE KEYS */;
/*!40000 ALTER TABLE `app` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `auto_file_delivery`
--

DROP TABLE IF EXISTS `auto_file_delivery`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auto_file_delivery` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `id_invoice` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `file_key` char(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'failed',
  `detail` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `attempts` int unsigned NOT NULL DEFAULT '0',
  `created_at` int unsigned NOT NULL DEFAULT '0',
  `updated_at` int unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_afd_invoice_file` (`id_invoice`,`file_key`),
  KEY `idx_afd_invoice_status` (`id_invoice`,`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auto_file_delivery`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `auto_file_delivery` WRITE;
/*!40000 ALTER TABLE `auto_file_delivery` DISABLE KEYS */;
/*!40000 ALTER TABLE `auto_file_delivery` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `auto_file_delivery_queue`
--

DROP TABLE IF EXISTS `auto_file_delivery_queue`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auto_file_delivery_queue` (
  `id_invoice` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `id_user` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `attempts` int unsigned NOT NULL DEFAULT '0',
  `next_attempt_at` int unsigned NOT NULL,
  `blocked_until` int unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`id_invoice`),
  KEY `idx_afdq_due` (`status`,`next_attempt_at`),
  KEY `idx_afdq_blocked` (`blocked_until`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auto_file_delivery_queue`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `auto_file_delivery_queue` WRITE;
/*!40000 ALTER TABLE `auto_file_delivery_queue` DISABLE KEYS */;
/*!40000 ALTER TABLE `auto_file_delivery_queue` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `botsaz`
--

DROP TABLE IF EXISTS `botsaz`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `botsaz` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `id_user` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `bot_token` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `admin_ids` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `username` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `setting` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `hide_panel` json NOT NULL,
  `time` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_botsaz_token` (`bot_token`(191))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `botsaz`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `botsaz` WRITE;
/*!40000 ALTER TABLE `botsaz` DISABLE KEYS */;
/*!40000 ALTER TABLE `botsaz` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `cancel_service`
--

DROP TABLE IF EXISTS `cancel_service`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `cancel_service` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `id_user` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `username` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_cs_username` (`username`(191))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cancel_service`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `cancel_service` WRITE;
/*!40000 ALTER TABLE `cancel_service` DISABLE KEYS */;
/*!40000 ALTER TABLE `cancel_service` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `card_number`
--

DROP TABLE IF EXISTS `card_number`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `card_number` (
  `id` int NOT NULL AUTO_INCREMENT,
  `cardnumber` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `namecard` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `is_visible` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `cardnumber` (`cardnumber`),
  KEY `idx_card_active` (`is_active`),
  KEY `idx_card_visible` (`is_visible`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `card_number`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `card_number` WRITE;
/*!40000 ALTER TABLE `card_number` DISABLE KEYS */;
INSERT INTO `card_number` VALUES
(1,'6037998254541187','مرتضی',1,1,1797231372);
/*!40000 ALTER TABLE `card_number` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `card_sms_amount`
--

DROP TABLE IF EXISTS `card_sms_amount`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `card_sms_amount` (
  `scope` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payable_rial` bigint unsigned NOT NULL,
  `id_order` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `reserved_at` int unsigned NOT NULL,
  `reusable_after` int unsigned DEFAULT NULL,
  PRIMARY KEY (`scope`,`payable_rial`),
  KEY `idx_csa_order` (`id_order`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `card_sms_amount`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `card_sms_amount` WRITE;
/*!40000 ALTER TABLE `card_sms_amount` DISABLE KEYS */;
/*!40000 ALTER TABLE `card_sms_amount` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `card_sms_audit`
--

DROP TABLE IF EXISTS `card_sms_audit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `card_sms_audit` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `id_order` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deposit_id` bigint unsigned DEFAULT NULL,
  `actor` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `action` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `principal_toman` bigint unsigned DEFAULT NULL,
  `fee_toman` int unsigned DEFAULT NULL,
  `expected_rial` bigint unsigned DEFAULT NULL,
  `received_rial` bigint unsigned DEFAULT NULL,
  `credit_toman` bigint unsigned DEFAULT NULL,
  `outcome` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reason` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_csa_order` (`id_order`),
  KEY `idx_csa_deposit` (`deposit_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `card_sms_audit`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `card_sms_audit` WRITE;
/*!40000 ALTER TABLE `card_sms_audit` DISABLE KEYS */;
/*!40000 ALTER TABLE `card_sms_audit` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `card_sms_deposit`
--

DROP TABLE IF EXISTS `card_sms_deposit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `card_sms_deposit` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `event_id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `fingerprint` char(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_test` tinyint(1) NOT NULL DEFAULT '0',
  `is_deposit` tinyint(1) NOT NULL DEFAULT '0',
  `amount_raw` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `unit` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `amount_rial` bigint unsigned DEFAULT NULL,
  `sender` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bank` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `code` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `body` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `device` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `attempt` int unsigned DEFAULT NULL,
  `received_at_raw` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `received_at_ms` bigint unsigned DEFAULT NULL,
  `stored_at` int unsigned NOT NULL,
  `state` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `id_order` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `note` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `reviewed_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reviewed_at` int unsigned DEFAULT NULL,
  `updated_at` int unsigned NOT NULL,
  `payload` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_csd_event` (`event_id`),
  UNIQUE KEY `uniq_csd_fp` (`fingerprint`),
  KEY `idx_csd_state` (`state`,`stored_at`),
  KEY `idx_csd_amount` (`amount_rial`,`state`),
  KEY `idx_csd_order` (`id_order`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `card_sms_deposit`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `card_sms_deposit` WRITE;
/*!40000 ALTER TABLE `card_sms_deposit` DISABLE KEYS */;
/*!40000 ALTER TABLE `card_sms_deposit` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `card_sms_payment`
--

DROP TABLE IF EXISTS `card_sms_payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `card_sms_payment` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `id_order` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `id_user` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `scope` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'global',
  `principal_toman` bigint unsigned NOT NULL,
  `fee_toman` int unsigned NOT NULL,
  `payable_toman` bigint unsigned NOT NULL,
  `payable_rial` bigint unsigned NOT NULL,
  `lifetime_sec` int unsigned NOT NULL,
  `receipt_delay_sec` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  `receipt_after` int unsigned NOT NULL,
  `expires_at` int unsigned NOT NULL,
  `state` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'open',
  `deposit_id` bigint unsigned DEFAULT NULL,
  `received_rial` bigint unsigned DEFAULT NULL,
  `resolution` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `resolved_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `resolved_at` int unsigned DEFAULT NULL,
  `resolution_note` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `updated_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_csp_order` (`id_order`),
  UNIQUE KEY `uniq_csp_deposit` (`deposit_id`),
  KEY `idx_csp_payable` (`payable_rial`,`state`),
  KEY `idx_csp_state_exp` (`state`,`expires_at`),
  KEY `idx_csp_user` (`id_user`,`state`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `card_sms_payment`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `card_sms_payment` WRITE;
/*!40000 ALTER TABLE `card_sms_payment` DISABLE KEYS */;
/*!40000 ALTER TABLE `card_sms_payment` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `card_whitelist`
--

DROP TABLE IF EXISTS `card_whitelist`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `card_whitelist` (
  `id` int NOT NULL AUTO_INCREMENT,
  `card_id` int NOT NULL,
  `user_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_card_user` (`card_id`,`user_id`),
  KEY `idx_user_id` (`user_id`),
  CONSTRAINT `card_whitelist_ibfk_1` FOREIGN KEY (`card_id`) REFERENCES `card_number` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `card_whitelist`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `card_whitelist` WRITE;
/*!40000 ALTER TABLE `card_whitelist` DISABLE KEYS */;
/*!40000 ALTER TABLE `card_whitelist` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `category`
--

DROP TABLE IF EXISTS `category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `category` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `position` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `category`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `category` WRITE;
/*!40000 ALTER TABLE `category` DISABLE KEYS */;
INSERT INTO `category` VALUES
(1,'V2ray',0);
/*!40000 ALTER TABLE `category` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `channels`
--

DROP TABLE IF EXISTS `channels`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `channels` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `remark` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `linkjoin` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `link` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `channels`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `channels` WRITE;
/*!40000 ALTER TABLE `channels` DISABLE KEYS */;
INSERT INTO `channels` VALUES
(1,'Yusef Sensei','https://t.me/yusefsensei','@yusefSensei'),
(2,'Shadow V2Ray','https://t.me/Shadow_V2rayVpn','@Shadow_V2rayVpn');
/*!40000 ALTER TABLE `channels` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `checkout_order`
--

DROP TABLE IF EXISTS `checkout_order`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `checkout_order` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `checkout_id` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `id_user` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `operation` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `op_key` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `target` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `final_price` bigint NOT NULL DEFAULT '0',
  `wallet_choice` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `wallet_amount` bigint NOT NULL DEFAULT '0',
  `external_amount` bigint NOT NULL DEFAULT '0',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'awaiting_choice',
  `reservation_state` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'none',
  `reservation_expires_at` int unsigned DEFAULT NULL,
  `wallet_state` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'none',
  `resolution` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `settle_order_id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_order_id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_method` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fulfillment_state` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `source` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'bot',
  `meta` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `expires_at` int unsigned NOT NULL DEFAULT '0',
  `created_at` int unsigned NOT NULL,
  `updated_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_ck_checkout_id` (`checkout_id`),
  KEY `idx_ck_user_res` (`id_user`,`reservation_state`),
  KEY `idx_ck_user_key` (`id_user`,`op_key`(191)),
  KEY `idx_ck_payment_order` (`payment_order_id`),
  KEY `idx_ck_status_exp` (`status`,`expires_at`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `checkout_order`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `checkout_order` WRITE;
/*!40000 ALTER TABLE `checkout_order` DISABLE KEYS */;
INSERT INTO `checkout_order` VALUES
(1,'4be6bd7e87934a06','7638051893','getconfigafterpay','getconfigafterpay|7638051893-ebe8','7638051893-ebe8',45000,'none',0,45000,'awaiting_payment','none',NULL,'none',NULL,NULL,NULL,NULL,NULL,'bot','{\"one\":\"7638051893-ebe8\",\"tow\":\"getconfigafterpay\",\"four\":\"\"}',1797234711,1797231081,1797231111),
(2,'d0cf449d3ef9dbbe','7638051893','getconfigafterpay','getconfigafterpay|7638051893-9609','7638051893-9609',45000,'none',0,45000,'completed','none',NULL,'none','service','0ddbb810af','0ddbb810af',NULL,'completed','bot','{\"one\":\"7638051893-9609\",\"tow\":\"getconfigafterpay\",\"four\":\"\"}',1797235220,1797231596,1797231649),
(3,'5a707ca1b2285a0d','87147109','getconfigafterpay','getconfigafterpay|87147109-66e8','87147109-66e8',45000,'use',288,44712,'awaiting_payment','none',NULL,'none',NULL,NULL,NULL,NULL,NULL,'bot','{\"one\":\"87147109-66e8\",\"tow\":\"getconfigafterpay\",\"four\":\"\"}',1797448208,1797444512,1797444608);
/*!40000 ALTER TABLE `checkout_order` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `config_file_rule`
--

DROP TABLE IF EXISTS `config_file_rule`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `config_file_rule` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `panel_ref` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `panel_code` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `panel_name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `panel_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `source` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `source_service` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `match_key` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `match_label` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `match_basis` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `file_ext` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `custom_filename` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `custom_caption` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `is_enabled` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` int unsigned NOT NULL DEFAULT '0',
  `updated_at` int unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_cfr_target` (`panel_ref`,`source`,`match_key`),
  KEY `idx_cfr_panel` (`panel_ref`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config_file_rule`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `config_file_rule` WRITE;
/*!40000 ALTER TABLE `config_file_rule` DISABLE KEYS */;
/*!40000 ALTER TABLE `config_file_rule` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `cron_backup_delivery`
--

DROP TABLE IF EXISTS `cron_backup_delivery`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `cron_backup_delivery` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `occurrence` bigint unsigned NOT NULL DEFAULT '0',
  `state` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `attempts` int NOT NULL DEFAULT '0',
  `next_attempt_at` bigint unsigned NOT NULL DEFAULT '0',
  `file_path` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `chat_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `thread_id` bigint DEFAULT NULL,
  `last_error` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_backup_state_next` (`state`,`next_attempt_at`),
  KEY `idx_backup_occurrence` (`occurrence`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cron_backup_delivery`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `cron_backup_delivery` WRITE;
/*!40000 ALTER TABLE `cron_backup_delivery` DISABLE KEYS */;
INSERT INTO `cron_backup_delivery` VALUES
(1,1797161400,'sent',1,0,'/var/www/faoxima/cronbot/.runtime/backups/backup-1797161400-bbef17579840.zip','-1005890679259',12,NULL,'2026-12-13 11:54:10','2026-12-13 11:54:10'),
(2,1797179400,'sent',1,0,'/var/www/faoxima/cronbot/.runtime/backups/backup-1797179400-afe6c8c43745.zip','-1005890679259',12,NULL,'2026-12-13 16:30:11','2026-12-13 16:30:12'),
(3,1797193800,'sent',1,0,'/var/www/faoxima/cronbot/.runtime/backups/backup-1797193800-e3838acbb38d.zip','-1005890679259',12,NULL,'2026-12-13 20:30:08','2026-12-13 20:30:09'),
(4,1797211800,'sent',1,0,'/var/www/faoxima/cronbot/.runtime/backups/backup-1797211800-840ca69d8a87.zip','-1005890679259',12,NULL,'2026-12-14 01:30:09','2026-12-14 01:30:09'),
(5,1797229800,'sent',1,0,'/var/www/faoxima/cronbot/.runtime/backups/backup-1797229800-7ef08a36c4b4.zip','-1005890679259',12,NULL,'2026-12-14 06:30:08','2026-12-14 06:30:08'),
(6,1797247800,'sent',1,0,'/var/www/faoxima/cronbot/.runtime/backups/backup-1797247800-e6dbca7b601e.zip','-1005890679259',12,NULL,'2026-12-14 11:30:10','2026-12-14 11:30:10'),
(7,1797265800,'sent',1,0,'/var/www/faoxima/cronbot/.runtime/backups/backup-1797265800-4dc2df81065b.zip','-1005890679259',12,NULL,'2026-12-14 16:30:09','2026-12-14 16:30:10'),
(8,1797280200,'sent',1,0,'/var/www/faoxima/cronbot/.runtime/backups/backup-1797280200-b4f00f9df42f.zip','-1005890679259',12,NULL,'2026-12-14 20:30:09','2026-12-14 20:30:10'),
(9,1797298200,'sent',1,0,'/var/www/faoxima/cronbot/.runtime/backups/backup-1797298200-a3ad2c197c29.zip','-1005890679259',12,NULL,'2026-12-15 01:30:07','2026-12-15 01:30:07'),
(10,1797316200,'sent',1,0,'/var/www/faoxima/cronbot/.runtime/backups/backup-1797316200-b3d308e7c068.zip','-1005890679259',12,NULL,'2026-12-15 06:30:10','2026-12-15 06:30:11'),
(11,1797334200,'sent',1,0,'/var/www/faoxima/cronbot/.runtime/backups/backup-1797334200-389f46a885b4.zip','-1005890679259',12,NULL,'2026-12-15 11:30:08','2026-12-15 11:30:09'),
(12,1797352200,'sent',1,0,'/var/www/faoxima/cronbot/.runtime/backups/backup-1797352200-e63911f930e9.zip','-1005890679259',12,NULL,'2026-12-15 16:30:09','2026-12-15 16:30:10'),
(13,1797366600,'sent',1,0,'/var/www/faoxima/cronbot/.runtime/backups/backup-1797366600-f3e336553529.zip','-1005890679259',12,NULL,'2026-12-15 20:30:10','2026-12-15 20:30:11'),
(14,1797384600,'sent',1,0,'/var/www/faoxima/cronbot/.runtime/backups/backup-1797384600-07e1129a30fc.zip','-1005890679259',12,NULL,'2026-12-16 01:30:08','2026-12-16 01:30:09'),
(15,1797402600,'sent',1,0,'/var/www/faoxima/cronbot/.runtime/backups/backup-1797402600-668c98ba7b67.zip','-1005890679259',12,NULL,'2026-12-16 06:30:12','2026-12-16 06:30:13'),
(16,1797453000,'sent',1,0,'/var/www/faoxima/cronbot/.runtime/backups/backup-1797453000-a38d6ce441da.zip','-1005890679259',12,NULL,'2026-12-16 20:30:02','2026-12-16 20:30:03'),
(17,1797471000,'sent',1,0,'/var/www/faoxima/cronbot/.runtime/backups/backup-1797471000-c6a303880ece.zip','-1005890679259',12,NULL,'2026-12-17 01:30:02','2026-12-17 01:30:03');
/*!40000 ALTER TABLE `cron_backup_delivery` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `cron_runtime_state`
--

DROP TABLE IF EXISTS `cron_runtime_state`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `cron_runtime_state` (
  `job_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_run` bigint unsigned NOT NULL DEFAULT '0',
  `unit` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'minute',
  `value` int unsigned NOT NULL DEFAULT '1',
  `enabled` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`job_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cron_runtime_state`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `cron_runtime_state` WRITE;
/*!40000 ALTER TABLE `cron_runtime_state` DISABLE KEYS */;
INSERT INTO `cron_runtime_state` VALUES
('__processed_updates_cleanup',1797463800,'minute',1,1,'2026-12-13 23:30:01','2026-12-16 23:30:01'),
('activeconfig',1797489000,'minute',1,1,'2026-12-13 11:54:04','2026-12-17 06:30:01'),
('atlaspaycheck',1797489000,'minute',1,1,'2026-12-13 11:54:05','2026-12-17 06:30:01'),
('auto_file_delivery',1797489000,'minute',1,1,'2026-12-13 11:54:06','2026-12-17 06:30:01'),
('backupbot',1797489000,'hour',5,1,'2026-12-13 11:54:04','2026-12-17 06:30:01'),
('blupalcheck',1797489000,'minute',2,1,'2026-12-13 11:54:05','2026-12-17 06:30:01'),
('configtest',1797486720,'minute',2,1,'2026-12-13 11:54:04','2026-12-17 05:52:01'),
('croncard',1797488820,'minute',1,1,'2026-12-13 11:54:03','2026-12-17 06:27:01'),
('cryptocheck',1797488940,'minute',1,1,'2026-12-13 11:54:05','2026-12-17 06:29:02'),
('disableconfig',1797489000,'minute',1,1,'2026-12-13 11:54:04','2026-12-17 06:30:01'),
('discount_expire',1797489000,'minute',30,1,'2026-12-13 11:54:04','2026-12-17 06:30:01'),
('expireagent',1797489000,'minute',30,1,'2026-12-13 11:54:04','2026-12-17 06:30:01'),
('fx_rate_sync',1797489000,'minute',5,1,'2026-12-13 11:54:06','2026-12-17 06:30:01'),
('gift',1797489000,'minute',2,1,'2026-12-13 11:54:04','2026-12-17 06:30:01'),
('ip_block_notify',1797489000,'minute',1,1,'2026-12-13 11:54:06','2026-12-17 06:30:01'),
('logs_cleanup',1797453000,'day',7,1,'2026-12-16 20:30:01','2026-12-16 20:30:01'),
('lottery',1797453000,'day',1,1,'2026-12-13 20:30:03','2026-12-16 20:30:01'),
('notification_expire',1797489000,'minute',5,1,'2026-12-13 11:54:06','2026-12-17 06:30:01'),
('notifications',1797489000,'minute',1,1,'2026-12-13 11:54:03','2026-12-17 06:30:01'),
('nowpaymentcheck',1797489000,'minute',1,1,'2026-12-13 11:54:05','2026-12-17 06:30:01'),
('on_hold',1797489000,'minute',15,1,'2026-12-13 11:54:04','2026-12-17 06:30:01'),
('payment_expire',1797489000,'minute',5,1,'2026-12-13 11:54:03','2026-12-17 06:30:01'),
('pin_expire',1797489000,'minute',5,1,'2026-12-13 11:54:05','2026-12-17 06:30:01'),
('plisio',1797489000,'minute',3,1,'2026-12-13 11:54:04','2026-12-17 06:30:01'),
('public_log_drain',1797489000,'minute',1,1,'2026-12-13 11:54:06','2026-12-17 06:30:01'),
('queued_renewal',1797489000,'minute',5,1,'2026-12-13 11:54:06','2026-12-17 06:30:01'),
('remnawave_usage',1797489000,'minute',15,1,'2026-12-13 11:54:05','2026-12-17 06:30:01'),
('rialitcheck',1797489000,'minute',2,1,'2026-12-13 11:54:05','2026-12-17 06:30:01'),
('sendmessage',1797489000,'minute',1,1,'2026-12-13 11:54:04','2026-12-17 06:30:01'),
('statusday',1797453000,'day',1,1,'2026-12-13 20:30:02','2026-12-16 20:30:01'),
('tetraminatorcheck',1797489000,'minute',2,1,'2026-12-13 11:54:05','2026-12-17 06:30:01'),
('tonpaycheck',1797489000,'minute',1,1,'2026-12-13 11:54:05','2026-12-17 06:30:01'),
('tronadocheck',1797489000,'minute',1,1,'2026-12-13 11:54:05','2026-12-17 06:30:01'),
('uptime_node',1797487200,'minute',15,1,'2026-12-13 11:54:05','2026-12-17 06:00:01'),
('uptime_panel',1797487200,'minute',15,1,'2026-12-13 11:54:05','2026-12-17 06:00:01'),
('xui_inbound_sync',1797489000,'minute',2,1,'2026-12-13 11:54:06','2026-12-17 06:30:01');
/*!40000 ALTER TABLE `cron_runtime_state` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `cron_task_state`
--

DROP TABLE IF EXISTS `cron_task_state`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `cron_task_state` (
  `task_key` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `job_key` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `script` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `worker` int NOT NULL DEFAULT '0',
  `workers` int NOT NULL DEFAULT '1',
  `scheduled_for` bigint unsigned NOT NULL DEFAULT '0',
  `state` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `outcome` varchar(24) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `token` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `attempts` int NOT NULL DEFAULT '0',
  `lease_expires` bigint unsigned NOT NULL DEFAULT '0',
  `next_attempt_at` bigint unsigned NOT NULL DEFAULT '0',
  `job_dispatched_at` bigint unsigned NOT NULL DEFAULT '0',
  `last_error` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`task_key`),
  KEY `idx_state_lease` (`state`,`lease_expires`),
  KEY `idx_state_job` (`state`,`job_dispatched_at`),
  KEY `idx_state_next` (`state`,`next_attempt_at`),
  KEY `idx_state_updated` (`state`,`updated_at`),
  KEY `idx_job` (`job_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cron_task_state`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `cron_task_state` WRITE;
/*!40000 ALTER TABLE `cron_task_state` DISABLE KEYS */;
INSERT INTO `cron_task_state` VALUES
('backupbot:1:0','backupbot','backupbot.php',0,1,1797489000,'running','','1183de130809d43f9e480bea2288688e6e4fd1111d22dab6',1,1797489721,0,1797489001,NULL,'2026-12-13 11:54:04','2026-12-17 06:30:02'),
('configtest:1:0','configtest','configtest.php',0,1,1797486720,'pending','partial','1e1b25fd63f2ff9f8802458fbd8db7f31d55ac05b8a9c9dc',0,0,1797489125,1797488825,'execution_finished_without_confirmation','2026-12-16 19:52:02','2026-12-17 06:27:05'),
('croncard:4:0','croncard','croncard.php',0,4,1797488820,'uncertain','uncertain','9362232f58b3cff32bb4b51172a3f24f5c95cac14531afb7',1,0,1797489005,1797488821,'dispatch_uncertain','2026-12-13 11:54:03','2026-12-17 06:27:05'),
('croncard:4:1','croncard','croncard.php',1,4,1797488820,'completed','completed','8115a6a7d57ce5afc813399a1d05036275100fb8a1365eee',0,0,0,1797488825,'croncard_checks_finished','2026-12-13 11:54:03','2026-12-17 06:27:05'),
('croncard:4:2','croncard','croncard.php',2,4,1797488820,'completed','completed','34f3f90a82808a883035b8ccca8b32236d1d0eef88c3c717',0,0,0,1797488825,'croncard_checks_finished','2026-12-13 11:54:03','2026-12-17 06:27:05'),
('croncard:4:3','croncard','croncard.php',3,4,1797488820,'completed','completed','eebfcff7a9e86f5f97fc9cbdb5c70a30a043e8fec05b8c72',0,0,0,1797488825,'croncard_checks_finished','2026-12-13 11:54:03','2026-12-17 06:27:06'),
('cryptocheck:1:0','cryptocheck','cryptocheck.php',0,1,1797488940,'uncertain','uncertain','816436b360e3e81c3782f19c6e1f18aebf60a9918554d8d2',1,0,1797489126,1797488942,'dispatch_uncertain','2026-12-13 11:54:05','2026-12-17 06:29:06'),
('fx_rate_sync:1:0','fx_rate_sync','fx_rate_sync.php',0,1,1797489000,'running','','21ab649927e7ab71ccd4312281ce736a4e81ed0f40f41a6b',1,1797489241,0,1797489001,NULL,'2026-12-13 11:54:06','2026-12-17 06:30:02'),
('logs_cleanup:1:0','logs_cleanup','logs_cleanup.php',0,1,1797453000,'completed','completed','97889112577ac857206bfff3658c87d04ce6b4e0bea4f15e',0,0,0,1797453003,'logs_cleanup_finished','2026-12-16 20:30:01','2026-12-16 20:30:03'),
('lottery:1:0','lottery','lottery.php',0,1,1797453000,'completed','completed','685239d4718b52fef0457df7d9a79b02e59fe5074ab8295b',0,0,0,1797453003,'lottery_not_requested','2026-12-13 20:30:03','2026-12-16 20:30:03'),
('notifications:4:0','notifications','NoticationsService.php',0,4,1797488940,'completed','completed','5b01d3496c17f516438003b059bc32d4b42c7acd6bbc038c',0,0,0,1797488946,'notifications_finished','2026-12-14 07:01:02','2026-12-17 06:29:06'),
('notifications:4:1','notifications','NoticationsService.php',1,4,1797488940,'completed','completed','969c5eefd761d4f3bce8dfcf876186059702c271bb9aa405',0,0,0,1797488946,'notifications_finished','2026-12-14 07:01:02','2026-12-17 06:29:06'),
('notifications:4:2','notifications','NoticationsService.php',2,4,1797488940,'completed','completed','2c80e6a18aca00d6df66f555ce3006b1efb370baa95ddfd7',0,0,0,1797488946,'notifications_finished','2026-12-14 07:01:02','2026-12-17 06:29:06'),
('notifications:4:3','notifications','NoticationsService.php',3,4,1797488940,'completed','completed','c5f2affc162d3bd05900ae3b3d691a64426fa88c00bf6989',0,0,0,1797488946,'notifications_finished','2026-12-14 07:01:02','2026-12-17 06:29:06'),
('on_hold:1:0','on_hold','on_hold.php',0,1,1797489000,'completed','completed','f3148d94bddedfdda9aff09fbcac601543ff9eb558e78f6b',0,0,0,1797489001,'on_hold_finished','2026-12-13 11:54:04','2026-12-17 06:30:01'),
('statusday:1:0','statusday','statusday.php',0,1,1797453000,'completed','completed','40c35a06162b7a96527094d4dd9dd04098f355b8d114bf1f',0,0,0,1797453003,'statusday_report_sent','2026-12-13 20:30:02','2026-12-16 20:30:04'),
('uptime_node:1:0','uptime_node','uptime_node.php',0,1,1797487200,'claimed','','ecff778bb2f0e88b46d533a3889745fd3687798396467414',1,1797489122,0,1797489002,'execution_finished_without_confirmation','2026-12-13 11:54:04','2026-12-17 06:30:02'),
('uptime_panel:1:0','uptime_panel','uptime_panel.php',0,1,1797487200,'pending','partial','470cebbaccf046b6cb79f2c501b10f887363c18709bff58d',0,0,1797489062,1797488762,'execution_finished_without_confirmation','2026-12-13 11:54:05','2026-12-17 06:26:02'),
('xui_inbound_sync:1:0','xui_inbound_sync','xui_inbound_sync.php',0,1,1797489000,'pending','',NULL,0,0,0,0,NULL,'2026-12-13 11:54:06','2026-12-17 06:30:01');
/*!40000 ALTER TABLE `cron_task_state` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `crypto_sender_locks`
--

DROP TABLE IF EXISTS `crypto_sender_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `crypto_sender_locks` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `sender_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `currency` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `telegram_user_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `first_seen_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `use_count` int unsigned NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_sender_currency` (`sender_address`,`currency`),
  KEY `idx_sender_user` (`telegram_user_id`),
  KEY `idx_sender_first_seen` (`first_seen_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `crypto_sender_locks`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `crypto_sender_locks` WRITE;
/*!40000 ALTER TABLE `crypto_sender_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `crypto_sender_locks` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `crypto_verified_hashes`
--

DROP TABLE IF EXISTS `crypto_verified_hashes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `crypto_verified_hashes` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `tx_hash` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `currency` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `network` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `wallet_to` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sender_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `amount_coin` decimal(30,9) DEFAULT NULL,
  `amount_irr` bigint DEFAULT NULL,
  `order_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `verified_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `verification_source` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'auto_cron',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_cvh_hash` (`tx_hash`),
  KEY `idx_cvh_order` (`order_id`),
  KEY `idx_cvh_user` (`user_id`),
  KEY `idx_cvh_currency` (`currency`),
  KEY `idx_cvh_verified_at` (`verified_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `crypto_verified_hashes`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `crypto_verified_hashes` WRITE;
/*!40000 ALTER TABLE `crypto_verified_hashes` DISABLE KEYS */;
/*!40000 ALTER TABLE `crypto_verified_hashes` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `crypto_wallets`
--

DROP TABLE IF EXISTS `crypto_wallets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `crypto_wallets` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `currency` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `network` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `wallet_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `label` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `enabled` tinyint(1) NOT NULL DEFAULT '1',
  `min_irt` bigint NOT NULL DEFAULT '20000',
  `max_irt` bigint NOT NULL DEFAULT '100000000',
  `cashback_percent` decimal(6,2) NOT NULL DEFAULT '0.00',
  `rate_irt_override` decimal(20,4) DEFAULT NULL,
  `wallet_memo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `verification_mode` enum('automated','manual') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'automated',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_currency` (`currency`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `crypto_wallets`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `crypto_wallets` WRITE;
/*!40000 ALTER TABLE `crypto_wallets` DISABLE KEYS */;
INSERT INTO `crypto_wallets` VALUES
(1,'TRX','TRON','','ترون (TRX)',0,20000,100000000,0.00,NULL,NULL,'automated','2026-12-13 11:19:34','2026-12-13 11:19:34'),
(2,'TON','TON','UQB1nCiqZshOgZqoEKMkX5WVZGxK4zveR7v8jQW-kfF43JoS','تون (TON)',1,20000,100000000,0.00,NULL,'','automated','2026-12-13 11:19:34','2026-12-14 06:54:55'),
(3,'USDT_TRC20','TRON','','تتر روی شبکه ترون (USDT-TRC20)',0,20000,100000000,0.00,NULL,NULL,'automated','2026-12-13 11:19:34','2026-12-13 11:19:34'),
(4,'USDT_TON','TON','','تتر روی شبکه تون (USDT-TON)',0,20000,100000000,0.00,NULL,NULL,'automated','2026-12-13 11:19:34','2026-12-13 11:19:34');
/*!40000 ALTER TABLE `crypto_wallets` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `departman`
--

DROP TABLE IF EXISTS `departman`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `departman` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `idsupport` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name_departman` varchar(600) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `departman`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `departman` WRITE;
/*!40000 ALTER TABLE `departman` DISABLE KEYS */;
INSERT INTO `departman` VALUES
(1,'7638051893','☎️ بخش عمومی'),
(2,'7638051893','فنی');
/*!40000 ALTER TABLE `departman` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `fx_price_quote`
--

DROP TABLE IF EXISTS `fx_price_quote`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `fx_price_quote` (
  `user_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `context` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` bigint NOT NULL,
  `meta` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` int unsigned NOT NULL,
  `expires_at` int unsigned NOT NULL,
  PRIMARY KEY (`user_id`,`context`),
  KEY `idx_fx_quote_expires` (`expires_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fx_price_quote`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `fx_price_quote` WRITE;
/*!40000 ALTER TABLE `fx_price_quote` DISABLE KEYS */;
/*!40000 ALTER TABLE `fx_price_quote` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `fx_rate_cache`
--

DROP TABLE IF EXISTS `fx_rate_cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `fx_rate_cache` (
  `pair` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `rate` decimal(18,4) NOT NULL,
  `previous_rate` decimal(18,4) DEFAULT NULL,
  `pending_rate` decimal(18,4) DEFAULT NULL,
  `pending_count` int unsigned NOT NULL DEFAULT '0',
  `source` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `fetched_at` int unsigned NOT NULL,
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'ok',
  `last_error` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_event` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `stale_notified_at` int unsigned NOT NULL DEFAULT '0',
  `updated_at` int unsigned NOT NULL,
  PRIMARY KEY (`pair`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fx_rate_cache`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `fx_rate_cache` WRITE;
/*!40000 ALTER TABLE `fx_rate_cache` DISABLE KEYS */;
INSERT INTO `fx_rate_cache` VALUES
('USDT/IRT',295863.0000,294600.0000,NULL,0,'swapwallet',1797488703,'ok',NULL,'initialized',0,1797488703);
/*!40000 ALTER TABLE `fx_rate_cache` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `help`
--

DROP TABLE IF EXISTS `help`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `help` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name_os` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `Media_os` varchar(5000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type_Media_os` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `Description_os` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `app_title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `app_link` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `help`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `help` WRITE;
/*!40000 ALTER TABLE `help` DISABLE KEYS */;
INSERT INTO `help` VALUES
(1,'برنامه اندروید','','','','',NULL,NULL);
/*!40000 ALTER TABLE `help` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `invoice`
--

DROP TABLE IF EXISTS `invoice`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `invoice` (
  `id_invoice` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `id_user` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `username` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Service_location` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `time_sell` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name_product` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `price_product` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Volume` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Volume_unit` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'GB',
  `Service_time` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `uuid` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `note` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_info` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `bottype` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `refral` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `time_cron` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notifctions` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `Status` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ip_limit` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `hwid_limit` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `ip_last_seen` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `symbolic_limit_enabled` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `symbolic_limit_users` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `invalidated_at` int unsigned DEFAULT NULL,
  `discount_code` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `discount_amount` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `price_before_discount` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `source_panel_code` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id_invoice`),
  UNIQUE KEY `uniq_invoice_username` (`username`(191)),
  KEY `idx_invoice_discount_code` (`discount_code`),
  KEY `idx_invoice_id_user` (`id_user`(191)),
  KEY `idx_invoice_username` (`username`(191)),
  KEY `idx_invoice_location` (`Service_location`(191)),
  KEY `idx_invoice_status` (`Status`(60)),
  KEY `idx_invoice_time_cron` (`time_cron`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `invoice`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `invoice` WRITE;
/*!40000 ALTER TABLE `invoice` DISABLE KEYS */;
INSERT INTO `invoice` VALUES
('2a1abf25','7638051893','7638051893-ebe8','Tunnel 🇹🇷🇩🇪🇫🇷','1797231081','10G','45000','10','GB','30',NULL,NULL,NULL,NULL,'0',NULL,'{\"volume\":false,\"time\":false}','unpaid','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('58342837','7638051893','7638051893-9609','Tunnel 🇹🇷🇩🇪🇫🇷','1797231596','10G','45000','10','GB','30',NULL,NULL,'{\"status\":\"active\",\"username\":\"7638051893-9609\",\"data_limit\":10737418240,\"expire\":1799823647,\"online_at\":\"offline\",\"used_traffic\":0,\"links\":[\"vless:\\/\\/8ae08500-ce04-4be1-b49d-3092205b46ab@tun.biastore.ir:8422?encryption=none&fp=chrome&pbk=0AZI6wVI1mvgs0GQBMLPtGIov10XVwJ3nyYF74nU9hA&security=reality&sid=b1&sni=bale.ai&spx=%2F8228291d790136e&type=tcp#Tunnel%F0%9F%87%B9%F0%9F%87%B7-7638051893-9609%7C%F0%9F%93%8A10.00GB%7C%E2%8F%B327D\",\"vless:\\/\\/8ae08500-ce04-4be1-b49d-3092205b46ab@mysite.biastore.ir:31267?encryption=none&fp=chrome&pbk=hoMTE1cIM_BM3mw1G7Pz5p-Pm38-ufzDHoeLe63HwyI&security=reality&sid=0ecf472835be1a20&sni=bale.ai&spx=%2Ff9715fd4b5bb450&type=tcp#%5B%F0%9F%87%AB%F0%9F%87%B7%20%5D%20%E2%8C%81Tunnel%20France%F0%9F%87%AB%F0%9F%87%B7\",\"vless:\\/\\/8ae08500-ce04-4be1-b49d-3092205b46ab@mysite.biastore.ir:12472?encryption=none&fp=chrome&pbk=u6xXB_vGqd4-xau_6dlv9VSljnibLwUq33HF-EdHeF8&security=reality&sid=e1f54a93cb3f&sni=bale.ai&spx=%2F8228291d790136e&type=tcp#Tunnel%F0%9F%87%B9%F0%9F%87%B7%F0%9F%95%B9%EF%B8%8F\",\"vless:\\/\\/8ae08500-ce04-4be1-b49d-3092205b46ab@mysite.biastore.ir:37339?encryption=none&fp=chrome&pbk=ffap22hnBjETYsNR7SnQHvYUYWNZi_dgtnmCPqe9eQ0&security=reality&sid=17e803&sni=bale.ai&spx=%2F8228291d790136e&type=tcp#%5B%F0%9F%87%A9%F0%9F%87%AA%5D%20%E2%8C%81Tunnel%20%C9%A2%E1%B4%87%CA%80%E1%B4%8D%E1%B4%80%C9%B4%CA%8F\"],\"subscription_url\":\"https:\\/\\/mysite.biastore.ir:2096\\/sub\\/8031adfbee900ddf\",\"sub_updated_at\":null,\"sub_last_user_agent\":null,\"single_config_file\":null,\"on_hold_expire_duration\":null}',NULL,'0','1797488403','{\"volume\":false,\"time\":false}','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('6e941d8f','87147109','87147109-66e8','Tunnel 🇹🇷🇩🇪🇫🇷','1797444512','10G','45000','10','GB','30',NULL,NULL,NULL,NULL,'0',NULL,'{\"volume\":false,\"time\":false}','Unsuccessful','0','0',NULL,'0','0',1797444622,NULL,'0',NULL,NULL),
('841623c0','7638051893','7638051893-841623c0','Tunnel 🇹🇷🇩🇪🇫🇷','1797450620','سرویس تست','0','100','MB','1',NULL,NULL,'{\"status\":\"on_hold\",\"username\":\"7638051893-841623c0\",\"data_limit\":104857600,\"expire\":0,\"online_at\":\"offline\",\"used_traffic\":0,\"links\":[\"vless:\\/\\/b0e65ac0-e880-4b4c-8544-292c27cf9732@tun.biastore.ir:8422?encryption=none&fp=chrome&pbk=0AZI6wVI1mvgs0GQBMLPtGIov10XVwJ3nyYF74nU9hA&security=reality&sid=b1&sni=bale.ai&spx=%2Fc9d5568794d4172&type=tcp#Tunnel%F0%9F%87%B9%F0%9F%87%B7-7638051893-841623c0%7C%F0%9F%93%8A100.00MB%7C%E2%8F%B30D\",\"vless:\\/\\/b0e65ac0-e880-4b4c-8544-292c27cf9732@mysite.biastore.ir:31267?encryption=none&fp=chrome&pbk=hoMTE1cIM_BM3mw1G7Pz5p-Pm38-ufzDHoeLe63HwyI&security=reality&sid=db723b5ef649de&sni=bale.ai&spx=%2F400bc41d0a214cc&type=tcp#%5B%F0%9F%87%AB%F0%9F%87%B7%20%5D%20%E2%8C%81Tunnel%20France%F0%9F%87%AB%F0%9F%87%B7\",\"vless:\\/\\/b0e65ac0-e880-4b4c-8544-292c27cf9732@mysite.biastore.ir:12472?encryption=none&fp=chrome&pbk=u6xXB_vGqd4-xau_6dlv9VSljnibLwUq33HF-EdHeF8&security=reality&sid=0f6901&sni=bale.ai&spx=%2Fc9d5568794d4172&type=tcp#Tunnel%F0%9F%87%B9%F0%9F%87%B7%F0%9F%95%B9%EF%B8%8F\",\"vless:\\/\\/b0e65ac0-e880-4b4c-8544-292c27cf9732@mysite.biastore.ir:37339?encryption=none&fp=chrome&pbk=ffap22hnBjETYsNR7SnQHvYUYWNZi_dgtnmCPqe9eQ0&security=reality&sid=ae16d40c284e31&sni=bale.ai&spx=%2Fc9d5568794d4172&type=tcp#%5B%F0%9F%87%A9%F0%9F%87%AA%5D%20%E2%8C%81Tunnel%20%C9%A2%E1%B4%87%CA%80%E1%B4%8D%E1%B4%80%C9%B4%CA%8F\"],\"subscription_url\":\"https:\\/\\/mysite.biastore.ir:2096\\/sub\\/410583a86864412d\",\"sub_updated_at\":null,\"sub_last_user_agent\":null,\"single_config_file\":null,\"on_hold_expire_duration\":3600}',NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','send_on_hold','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('9c761b2e','8454255895','8454255895-9c761b2e','Tunnel⁺ 🇬🇧🇹🇷🇩🇪🇵🇱🇨🇿🇯🇵🇫🇷','1797456425','سرویس تست','0','100','MB','1',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('9d8ac458','7638051893','7638051893-9d8ac458','Tunnel 🇹🇷🇩🇪🇫🇷','1797450617','سرویس تست','0','100','MB','1',NULL,NULL,'{\"status\":\"on_hold\",\"username\":\"7638051893-9d8ac458\",\"data_limit\":104857600,\"expire\":0,\"online_at\":\"offline\",\"used_traffic\":0,\"links\":[\"vless:\\/\\/83100198-a8cc-479e-9acd-0e8715d8edbf@tun.biastore.ir:8422?encryption=none&fp=chrome&pbk=0AZI6wVI1mvgs0GQBMLPtGIov10XVwJ3nyYF74nU9hA&security=reality&sid=3b932d072b&sni=bale.ai&spx=%2F7dda88509eb9345&type=tcp#Tunnel%F0%9F%87%B9%F0%9F%87%B7-7638051893-9d8ac458%7C%F0%9F%93%8A100.00MB%7C%E2%8F%B30D\",\"vless:\\/\\/83100198-a8cc-479e-9acd-0e8715d8edbf@mysite.biastore.ir:31267?encryption=none&fp=chrome&pbk=hoMTE1cIM_BM3mw1G7Pz5p-Pm38-ufzDHoeLe63HwyI&security=reality&sid=0ecf472835be1a20&sni=bale.ai&spx=%2Fea9b35afdf4f711&type=tcp#%5B%F0%9F%87%AB%F0%9F%87%B7%20%5D%20%E2%8C%81Tunnel%20France%F0%9F%87%AB%F0%9F%87%B7\",\"vless:\\/\\/83100198-a8cc-479e-9acd-0e8715d8edbf@mysite.biastore.ir:12472?encryption=none&fp=chrome&pbk=u6xXB_vGqd4-xau_6dlv9VSljnibLwUq33HF-EdHeF8&security=reality&sid=54121903&sni=bale.ai&spx=%2F7dda88509eb9345&type=tcp#Tunnel%F0%9F%87%B9%F0%9F%87%B7%F0%9F%95%B9%EF%B8%8F\",\"vless:\\/\\/83100198-a8cc-479e-9acd-0e8715d8edbf@mysite.biastore.ir:37339?encryption=none&fp=chrome&pbk=ffap22hnBjETYsNR7SnQHvYUYWNZi_dgtnmCPqe9eQ0&security=reality&sid=8902&sni=bale.ai&spx=%2F7dda88509eb9345&type=tcp#%5B%F0%9F%87%A9%F0%9F%87%AA%5D%20%E2%8C%81Tunnel%20%C9%A2%E1%B4%87%CA%80%E1%B4%8D%E1%B4%80%C9%B4%CA%8F\"],\"subscription_url\":\"https:\\/\\/mysite.biastore.ir:2096\\/sub\\/b2d45f85a826edbe\",\"sub_updated_at\":null,\"sub_last_user_agent\":null,\"single_config_file\":null,\"on_hold_expire_duration\":3600}',NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','send_on_hold','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('a9bf0891','87147109','87147109-ab38','Tunnel 🇹🇷🇩🇪🇫🇷','1797447092','10G','45000','10','GB','30',NULL,NULL,'{\"status\":\"active\",\"username\":\"87147109-ab38\",\"data_limit\":10737418240,\"expire\":1800039092,\"online_at\":\"2026-12-17 00:16:34\",\"used_traffic\":357796028,\"links\":[\"vless:\\/\\/b3530a2e-470c-47ce-b853-e5366dacb45f@tun.biastore.ir:8422?encryption=none&fp=chrome&pbk=0AZI6wVI1mvgs0GQBMLPtGIov10XVwJ3nyYF74nU9hA&security=reality&sid=c2e6a20c&sni=bale.ai&spx=%2Fc5f4d0be6dc9d27&type=tcp#Tunnel%F0%9F%87%B9%F0%9F%87%B7-87147109-ab38%7C%F0%9F%93%8A9.67GB%7C%E2%8F%B329D\",\"vless:\\/\\/b3530a2e-470c-47ce-b853-e5366dacb45f@mysite.biastore.ir:31267?encryption=none&fp=chrome&pbk=hoMTE1cIM_BM3mw1G7Pz5p-Pm38-ufzDHoeLe63HwyI&security=reality&sid=db723b5ef649de&sni=bale.ai&spx=%2F22314dd5d9dcfcb&type=tcp#%5B%F0%9F%87%AB%F0%9F%87%B7%20%5D%20%E2%8C%81Tunnel%20France%F0%9F%87%AB%F0%9F%87%B7\",\"vless:\\/\\/b3530a2e-470c-47ce-b853-e5366dacb45f@mysite.biastore.ir:12472?encryption=none&fp=chrome&pbk=u6xXB_vGqd4-xau_6dlv9VSljnibLwUq33HF-EdHeF8&security=reality&sid=f4&sni=bale.ai&spx=%2Fc5f4d0be6dc9d27&type=tcp#Tunnel%F0%9F%87%B9%F0%9F%87%B7%F0%9F%95%B9%EF%B8%8F\",\"vless:\\/\\/b3530a2e-470c-47ce-b853-e5366dacb45f@mysite.biastore.ir:37339?encryption=none&fp=chrome&pbk=ffap22hnBjETYsNR7SnQHvYUYWNZi_dgtnmCPqe9eQ0&security=reality&sid=92814b1a735b&sni=bale.ai&spx=%2Fc5f4d0be6dc9d27&type=tcp#%5B%F0%9F%87%A9%F0%9F%87%AA%5D%20%E2%8C%81Tunnel%20%C9%A2%E1%B4%87%CA%80%E1%B4%8D%E1%B4%80%C9%B4%CA%8F\"],\"subscription_url\":\"https:\\/\\/mysite.biastore.ir:2096\\/sub\\/9576374bce731632\",\"sub_updated_at\":null,\"sub_last_user_agent\":null,\"single_config_file\":null,\"on_hold_expire_duration\":null}',NULL,'0','1797487322','{\"volume\":false,\"time\":false}','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('aa1db7b8','7638051893','7638051893-aa1db7b8','Tunnel 🇹🇷🇩🇪🇫🇷','1797445461','10G','45000','10','GB','30',NULL,NULL,'{\"status\":\"active\",\"username\":\"7638051893-aa1db7b8\",\"data_limit\":10737418240,\"expire\":1800037461,\"online_at\":\"offline\",\"used_traffic\":0,\"links\":[\"vless:\\/\\/79a1a543-b44d-482f-a132-e4188946d2d2@tun.biastore.ir:8422?encryption=none&fp=chrome&pbk=0AZI6wVI1mvgs0GQBMLPtGIov10XVwJ3nyYF74nU9hA&security=reality&sid=c2e6a20c&sni=bale.ai&spx=%2F1b3bc327789e5b0&type=tcp#Tunnel%F0%9F%87%B9%F0%9F%87%B7-7638051893-aa1db7b8%7C%F0%9F%93%8A10.00GB%7C%E2%8F%B329D\",\"vless:\\/\\/79a1a543-b44d-482f-a132-e4188946d2d2@tun.biastore.ir:31267?encryption=none&fp=chrome&pbk=hoMTE1cIM_BM3mw1G7Pz5p-Pm38-ufzDHoeLe63HwyI&security=reality&sid=0ecf472835be1a20&sni=bale.ai&spx=%2Fc6c1b0c94c617c0&type=tcp#%5B%F0%9F%87%AB%F0%9F%87%B7%20%5D%20%E2%8C%81Tunnel%20France%F0%9F%87%AB%F0%9F%87%B7\",\"vless:\\/\\/79a1a543-b44d-482f-a132-e4188946d2d2@tun.biastore.ir:12472?encryption=none&fp=chrome&pbk=u6xXB_vGqd4-xau_6dlv9VSljnibLwUq33HF-EdHeF8&security=reality&sid=54121903&sni=bale.ai&spx=%2F1b3bc327789e5b0&type=tcp#Tunnel%F0%9F%87%B9%F0%9F%87%B7%F0%9F%95%B9%EF%B8%8F\",\"vless:\\/\\/79a1a543-b44d-482f-a132-e4188946d2d2@tun.biastore.ir:37339?encryption=none&fp=chrome&pbk=ffap22hnBjETYsNR7SnQHvYUYWNZi_dgtnmCPqe9eQ0&security=reality&sid=a8feed7aa7&sni=bale.ai&spx=%2F1b3bc327789e5b0&type=tcp#%5B%F0%9F%87%A9%F0%9F%87%AA%5D%20%E2%8C%81Tunnel%20%C9%A2%E1%B4%87%CA%80%E1%B4%8D%E1%B4%80%C9%B4%CA%8F\"],\"subscription_url\":\"https:\\/\\/tun.biastore.ir:2097\\/sub\\/0727e0d1167f8d49\",\"sub_updated_at\":null,\"sub_last_user_agent\":null,\"single_config_file\":null,\"on_hold_expire_duration\":null}',NULL,'0','1797485646','{\"volume\":false,\"time\":false}','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('mig131_ef4a45','7454298861','tg_7454298861_1794306318900','custom','1794306318','custom - 10GB','39000','10','GB','1','e7370cd6-295c-4f79-8b5d-79f497d15d8c','Imported active subscription #131','{\"id\":131,\"user_id\":7454298861,\"service_type\":\"custom\",\"volume\":\"10GB\",\"price\":39000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-11-10 10:25:18\",\"completed_at\":\"2026-11-10 10:25:20\",\"expires_at\":\"2026-12-20 13:59:53\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":1,\"last_renewed_at\":\"2026-12-10 10:29:54\",\"last_renewal_price\":10000,\"xui_email\":\"tg_7454298861_1794306318900\",\"xui_sub_id\":\"98f66217-6a2a-4a02-b0e1-82f303fd1d05\",\"xui_inbound_ids\":\"[106, 99, 129, 120]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/98f66217-6a2a-4a02-b0e1-82f303fd1d05\",\"xui_uuid\":\"e7370cd6-295c-4f79-8b5d-79f497d15d8c\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":5352872939,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":null,\"service_title_snapshot\":\"ðŸŒ Ú©Ø´ÙˆØ± Ø§Ù†ØªØ®Ø§Ø¨ Ø®ÙˆØ¯Ù…\",\"service_config_snapshot\":\"{\\\"custom\\\": true, \\\"country_ids\\\": [2, 1, 8], \\\"country_names\\\": [\\\"ØªØ±Ú©ÛŒÙ‡ðŸ‡¹ðŸ‡·\\\", \\\"Ø¢Ù„Ù…Ø§Ù†ðŸ‡©ðŸ‡ª\\\", \\\"ÙÙ†Ù„Ø§Ù†Ø¯ðŸ‡«ðŸ‡®\\\"], \\\"base_gb_price\\\": 2700, \\\"country_gb_price\\\": 1200, \\\"monthly_price\\\": 0, \\\"extra_day_price\\\": 1000, \\\"extra_gb_price\\\": 3900, \\\"inbound_ids\\\": [106, 99, 129, 120], \\\"volume_gb\\\": 10, \\\"months\\\": 1}\",\"import_source\":\"bot(7).db\",\"telegram_username\":\"Artin18_19\",\"full_name\":\"Artin18áª¹\"}',NULL,NULL,'1797488402','{\"volume\":false,\"time\":false}','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('mig134_63770d','8598256784','tg_8598256784_1794320770241','tunn','1794320770','tunn - 50G','300000','50','G','1','756d56d8-4258-4f39-b944-d00173d6a1be','Imported active subscription #134','{\"id\":134,\"user_id\":8598256784,\"service_type\":\"tunn\",\"volume\":\"50G\",\"price\":300000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-11-10 14:26:10\",\"completed_at\":\"2026-11-10 14:26:11\",\"expires_at\":\"2027-01-09 19:32:58\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":1,\"last_renewed_at\":\"2026-12-10 16:03:03\",\"last_renewal_price\":225000,\"xui_email\":\"tg_8598256784_1794320770241\",\"xui_sub_id\":\"1f723101-029a-4a11-b0ed-2d5bbd68ef84\",\"xui_inbound_ids\":\"[99, 106, 108, 120, 126, 128, 129, 131, 143]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/1f723101-029a-4a11-b0ed-2d5bbd68ef84\",\"xui_uuid\":\"756d56d8-4258-4f39-b944-d00173d6a1be\",\"xui_total_bytes\":53687091200,\"xui_used_bytes\":11433664178,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":150,\"service_title_snapshot\":\"Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡®ðŸ‡ºðŸ‡¸ðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µ\",\"service_config_snapshot\":\"{\\\"service_id\\\": 67, \\\"code\\\": \\\"tunn\\\", \\\"title\\\": \\\"Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡®ðŸ‡ºðŸ‡¸ðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µ\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 0, \\\"extra_gb_price\\\": 0, \\\"plan_id\\\": 150, \\\"volume\\\": \\\"50G\\\", \\\"price\\\": 300000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 120, 126, 128, 129, 131, 143]}\",\"import_source\":\"bot(7).db\",\"telegram_username\":\"Milad_200670\",\"full_name\":\"Milad\"}',NULL,NULL,'1797488402','{\"volume\":false,\"time\":false}','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('mig154_6c2642','8971223780','tg_8971223780_1794872410599','tunn','1794872410','tunn - 20G','46875','20','G','1','a14cf3c8-1dfc-43c4-9711-0d09d06cd472','Imported active subscription #154','{\"id\":154,\"user_id\":8971223780,\"service_type\":\"tunn\",\"volume\":\"20G\",\"price\":46875,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-11-16 23:40:10\",\"completed_at\":\"2026-11-16 23:40:11\",\"expires_at\":\"2026-12-17 03:10:10\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_8971223780_1794872410599\",\"xui_sub_id\":\"a1bde96d-8931-4138-ac6f-25cca8490c6c\",\"xui_inbound_ids\":\"[99, 106, 108, 126, 128, 129, 143]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/a1bde96d-8931-4138-ac6f-25cca8490c6c\",\"xui_uuid\":\"a14cf3c8-1dfc-43c4-9711-0d09d06cd472\",\"xui_total_bytes\":21474836480,\"xui_used_bytes\":21471985785,\"low_traffic_notified\":1,\"expiry_notified\":0,\"service_plan_id\":147,\"service_title_snapshot\":\"ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µ\",\"service_config_snapshot\":\"{\\\"service_id\\\": 67, \\\"code\\\": \\\"tunn\\\", \\\"title\\\": \\\"ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µ\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 0, \\\"extra_gb_price\\\": 0, \\\"plan_id\\\": 147, \\\"volume\\\": \\\"20G\\\", \\\"price\\\": 46875, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 126, 128, 129, 143]}\",\"import_source\":\"bot(7).db\",\"telegram_username\":\"Atash_2026\",\"full_name\":\"..\"}',NULL,NULL,'1797488402','{\"volume\":false,\"time\":false}','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('mig156_f1b9b4','246765200','tg_246765200_1794943936182','tun','1794943936','tun - 10G','39000','10','G','1','c35509ff-9717-4465-a12d-0fc8d0536fec','Imported active subscription #156','{\"id\":156,\"user_id\":246765200,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":39000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-11-17 19:32:16\",\"completed_at\":\"2026-11-17 19:32:19\",\"expires_at\":\"2026-12-17 23:02:16\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_246765200_1794943936182\",\"xui_sub_id\":\"1f6bd028-1c02-44af-ad08-5ce9c37fd45c\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/1f6bd028-1c02-44af-ad08-5ce9c37fd45c\",\"xui_uuid\":\"c35509ff-9717-4465-a12d-0fc8d0536fec\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":10737443562,\"low_traffic_notified\":1,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 39000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"import_source\":\"bot(7).db\",\"telegram_username\":\"sahar_aliakbari1\",\"full_name\":\"Sahar\"}',NULL,NULL,'1797488402','{\"volume\":false,\"time\":false}','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('mig162_387b57','7345050008','tg_7345050008_1795811689620','tun','1795811689','tun - 10G','45302','10','G','1','b624c5e5-d091-4495-a90e-9814abca3246','Imported active subscription #162','{\"id\":162,\"user_id\":7345050008,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":45302,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-11-27 20:34:49\",\"completed_at\":\"2026-11-27 20:34:52\",\"expires_at\":\"2026-12-28 00:04:49\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7345050008_1795811689620\",\"xui_sub_id\":\"8fa19486-599a-4955-8971-05754eab3e39\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/8fa19486-599a-4955-8971-05754eab3e39\",\"xui_uuid\":\"b624c5e5-d091-4495-a90e-9814abca3246\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":10748154640,\"low_traffic_notified\":1,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 45302, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"import_source\":\"bot(7).db\",\"telegram_username\":null,\"full_name\":\"Mohammad\"}',NULL,NULL,'1797488402','{\"volume\":false,\"time\":false}','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('mig164_ca7771','5906266978','tg_5906266978_1795892532945','tun','1795892532','tun - 10G','45302','10','G','1','857dcd9e-e106-43cb-a0d7-f2a77f44ad65','Imported active subscription #164','{\"id\":164,\"user_id\":5906266978,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":45302,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-11-28 19:02:12\",\"completed_at\":\"2026-11-28 19:02:22\",\"expires_at\":\"2026-12-28 22:32:12\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_5906266978_1795892532945\",\"xui_sub_id\":\"e172ddfe-03c1-4a1b-81c2-3bc050c0f4b5\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/e172ddfe-03c1-4a1b-81c2-3bc050c0f4b5\",\"xui_uuid\":\"857dcd9e-e106-43cb-a0d7-f2a77f44ad65\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":10737461164,\"low_traffic_notified\":1,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 45302, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"import_source\":\"bot(7).db\",\"telegram_username\":\"ArmRealMe\",\"full_name\":\"ArminðŸŒ\"}',NULL,NULL,'1797488402','{\"volume\":false,\"time\":false}','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('mig166_fd64f4','9095864946','tg_9095864946_1795893625331','tun','1795893625','tun - 10G','45302','10','G','1','01c7d05e-68db-49ba-9632-c616d968067e','Imported active subscription #166','{\"id\":166,\"user_id\":9095864946,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":45302,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-11-28 19:20:25\",\"completed_at\":\"2026-11-28 19:20:34\",\"expires_at\":\"2026-12-28 22:50:25\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_9095864946_1795893625331\",\"xui_sub_id\":\"1fc37e41-0a3b-4e82-918a-2a9045211042\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/1fc37e41-0a3b-4e82-918a-2a9045211042\",\"xui_uuid\":\"01c7d05e-68db-49ba-9632-c616d968067e\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":0,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 45302, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"import_source\":\"bot(7).db\",\"telegram_username\":\"zaki_left\",\"full_name\":\"Zaki\"}',NULL,NULL,'1797488402','{\"volume\":false,\"time\":false}','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('mig167_a85787','7861656775','tg_7861656775_1795951554257','tun','1795951554','tun - 20G','45303','20','G','1','a2e6a824-b3bb-43f8-b9d7-df0daff7b328','Imported active subscription #167','{\"id\":167,\"user_id\":7861656775,\"service_type\":\"tun\",\"volume\":\"20G\",\"price\":45303,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-11-29 11:25:54\",\"completed_at\":\"2026-11-29 11:25:54\",\"expires_at\":\"2026-12-29 14:55:54\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7861656775_1795951554257\",\"xui_sub_id\":\"57e371d6-79d7-4907-a198-8785d8e4e988\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/57e371d6-79d7-4907-a198-8785d8e4e988\",\"xui_uuid\":\"a2e6a824-b3bb-43f8-b9d7-df0daff7b328\",\"xui_total_bytes\":21474836480,\"xui_used_bytes\":20001958965,\"low_traffic_notified\":1,\"expiry_notified\":0,\"service_plan_id\":104,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 104, \\\"volume\\\": \\\"20G\\\", \\\"price\\\": 45303, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"import_source\":\"bot(7).db\",\"telegram_username\":\"MamadJameh\",\"full_name\":\"Mmd\"}',NULL,NULL,'1797488402','{\"volume\":false,\"time\":false}','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('mig168_0ffc82','834025990','tg_834025990_1795951967200','tun','1795951967','tun - 50G','110352','50','G','1','f4a60639-d72e-4f0a-8214-96b358973842','Imported active subscription #168','{\"id\":168,\"user_id\":834025990,\"service_type\":\"tun\",\"volume\":\"50G\",\"price\":110352,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-11-29 11:32:47\",\"completed_at\":\"2026-11-29 11:32:47\",\"expires_at\":\"2026-12-29 15:02:47\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_834025990_1795951967200\",\"xui_sub_id\":\"2ddbae7b-21ef-4c4f-b490-e7f3e1831e10\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/2ddbae7b-21ef-4c4f-b490-e7f3e1831e10\",\"xui_uuid\":\"f4a60639-d72e-4f0a-8214-96b358973842\",\"xui_total_bytes\":53687091200,\"xui_used_bytes\":50969209509,\"low_traffic_notified\":1,\"expiry_notified\":0,\"service_plan_id\":107,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 107, \\\"volume\\\": \\\"50G\\\", \\\"price\\\": 110352, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"import_source\":\"bot(7).db\",\"telegram_username\":\"IDontCareUKnow\",\"full_name\":\"Amirhossien.K\"}',NULL,NULL,'1797488462','{\"volume\":false,\"time\":false}','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('mig17_0d8c3f','8454255895','tg_8454255895_1790964684293','test','1790964684','test - 1G','5000','1','G','1','0430734f-6dd4-4ccb-b98c-9ea7b05fa2ed','Imported active subscription #17','{\"id\":17,\"user_id\":8454255895,\"service_type\":\"test\",\"volume\":\"1G\",\"price\":5000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-10-02 18:11:24\",\"completed_at\":\"2026-10-02 18:11:25\",\"expires_at\":\"2026-12-31 21:41:24\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":2,\"last_renewed_at\":\"2026-10-02 19:23:42\",\"last_renewal_price\":5000,\"xui_email\":\"tg_8454255895_1790964684293\",\"xui_sub_id\":\"1ee9c685-3d84-458d-b597-5bc9b05e4662\",\"xui_inbound_ids\":\"[99, 104, 106]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/1ee9c685-3d84-458d-b597-5bc9b05e4662\",\"xui_uuid\":\"0430734f-6dd4-4ccb-b98c-9ea7b05fa2ed\",\"xui_total_bytes\":1073741824,\"xui_used_bytes\":0,\"low_traffic_notified\":1,\"expiry_notified\":0,\"service_plan_id\":137,\"service_title_snapshot\":\"Test\",\"service_config_snapshot\":\"{\\\"service_id\\\": 62, \\\"code\\\": \\\"test\\\", \\\"title\\\": \\\"Test\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 0, \\\"extra_gb_price\\\": 0, \\\"plan_id\\\": 137, \\\"volume\\\": \\\"1G\\\", \\\"price\\\": 5000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 104, 106]}\",\"import_source\":\"bot(7).db\",\"telegram_username\":\"mortezaxd\",\"full_name\":\"Morteza\"}',NULL,NULL,'1797488462','{\"volume\":false,\"time\":false}','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('mig170_fd35a9','172516348','tg_172516348_1795973180394','tun','1795973180','tun - 20G','63424','20','G','1','5b43f37c-c5dd-4c87-94f6-9cc065d49cfe','Imported active subscription #170','{\"id\":170,\"user_id\":172516348,\"service_type\":\"tun\",\"volume\":\"20G\",\"price\":63424,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-11-29 17:26:20\",\"completed_at\":\"2026-11-29 17:26:20\",\"expires_at\":\"2026-12-29 20:56:20\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_172516348_1795973180394\",\"xui_sub_id\":\"5daa9b0e-2f02-4169-b738-a3ec547f2308\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/5daa9b0e-2f02-4169-b738-a3ec547f2308\",\"xui_uuid\":\"5b43f37c-c5dd-4c87-94f6-9cc065d49cfe\",\"xui_total_bytes\":21474836480,\"xui_used_bytes\":13586471584,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":104,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 104, \\\"volume\\\": \\\"20G\\\", \\\"price\\\": 63424, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"import_source\":\"bot(7).db\",\"telegram_username\":\"Faaezeh_181\",\"full_name\":\"Faezeh\"}',NULL,NULL,'1797488462','{\"volume\":false,\"time\":false}','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('mig171_3b8053','6480580373','tg_6480580373_1795982746642','tun','1795982746','tun - 20G','63424','20','G','1','6847d015-2454-45e4-850e-526b19ab46e5','Imported active subscription #171','{\"id\":171,\"user_id\":6480580373,\"service_type\":\"tun\",\"volume\":\"20G\",\"price\":63424,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-11-29 20:05:46\",\"completed_at\":\"2026-11-29 20:05:48\",\"expires_at\":\"2026-12-29 23:35:46\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_6480580373_1795982746642\",\"xui_sub_id\":\"384d9e89-4286-4c57-8edb-65bf8f53458e\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/384d9e89-4286-4c57-8edb-65bf8f53458e\",\"xui_uuid\":\"6847d015-2454-45e4-850e-526b19ab46e5\",\"xui_total_bytes\":32212254720,\"xui_used_bytes\":22294328395,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":104,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 104, \\\"volume\\\": \\\"20G\\\", \\\"price\\\": 63424, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"import_source\":\"bot(7).db\",\"telegram_username\":\"PAHAT_BALA\",\"full_name\":\"B\"}',NULL,NULL,'1797488462','{\"volume\":false,\"time\":false}','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('mig172_d6dd77','920038735','tg_920038735_1796044995527','tunn','1796044995','tunn - 20G','93750','20','G','1','3e262aed-84c1-4f28-bcac-4f1f253e52cc','Imported active subscription #172','{\"id\":172,\"user_id\":920038735,\"service_type\":\"tunn\",\"volume\":\"20G\",\"price\":93750,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-11-30 13:23:15\",\"completed_at\":\"2026-11-30 13:23:16\",\"expires_at\":\"2026-12-30 16:53:15\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_920038735_1796044995527\",\"xui_sub_id\":\"25151d4d-75a0-48a8-95c0-4f8a34bdddbd\",\"xui_inbound_ids\":\"[99, 106, 108, 126, 128, 129, 143]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/25151d4d-75a0-48a8-95c0-4f8a34bdddbd\",\"xui_uuid\":\"3e262aed-84c1-4f28-bcac-4f1f253e52cc\",\"xui_total_bytes\":21474836480,\"xui_used_bytes\":9481803756,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":147,\"service_title_snapshot\":\"ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µ\",\"service_config_snapshot\":\"{\\\"service_id\\\": 67, \\\"code\\\": \\\"tunn\\\", \\\"title\\\": \\\"ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µ\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 0, \\\"extra_gb_price\\\": 0, \\\"plan_id\\\": 147, \\\"volume\\\": \\\"20G\\\", \\\"price\\\": 93750, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 126, 128, 129, 143]}\",\"import_source\":\"bot(7).db\",\"telegram_username\":\"pari_tahmasebi\",\"full_name\":\"P.Tahmasebi\"}',NULL,NULL,'1797488462','{\"volume\":false,\"time\":false}','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('mig174_6ab83f','87147109','tg_87147109_1796048792555','tun','1796048792','tun - 10G','31712','10','G','1','c52b96eb-d875-48ec-bc87-818e52e5f359','Imported active subscription #174','{\"id\":174,\"user_id\":87147109,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":31712,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-11-30 14:26:32\",\"completed_at\":\"2026-11-30 14:26:33\",\"expires_at\":\"2026-12-30 17:56:32\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_87147109_1796048792555\",\"xui_sub_id\":\"ce2df45b-255b-4734-a6d6-c5b8c26f9e1f\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/ce2df45b-255b-4734-a6d6-c5b8c26f9e1f\",\"xui_uuid\":\"c52b96eb-d875-48ec-bc87-818e52e5f359\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":10740114316,\"low_traffic_notified\":1,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 31712, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"import_source\":\"bot(7).db\",\"telegram_username\":\"Khazali_m79\",\"full_name\":\".\"}',NULL,NULL,'1797488462','{\"volume\":false,\"time\":false}','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('mig176_9c4645','6444717047','tg_6444717047_1796156724421','tun','1796156724','tun - 40G','126034','40','G','1','2630d33b-59d1-4088-8683-63671c9fa315','Imported active subscription #176','{\"id\":176,\"user_id\":6444717047,\"service_type\":\"tun\",\"volume\":\"40G\",\"price\":126034,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-12-01 20:25:24\",\"completed_at\":\"2026-12-01 20:25:30\",\"expires_at\":\"2027-01-05 22:56:52\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_6444717047_1796156724421\",\"xui_sub_id\":\"db7c1535-c340-4523-8576-f1f6a8971943\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/db7c1535-c340-4523-8576-f1f6a8971943\",\"xui_uuid\":\"2630d33b-59d1-4088-8683-63671c9fa315\",\"xui_total_bytes\":42949672960,\"xui_used_bytes\":31173919956,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":106,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 106, \\\"volume\\\": \\\"40G\\\", \\\"price\\\": 126034, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"import_source\":\"bot(7).db\",\"telegram_username\":\"Mikaeil1200\",\"full_name\":\"Mikaeil\"}',NULL,NULL,'1797488462','{\"volume\":false,\"time\":false}','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('mig177_32a798','8045140801','tg_8045140801_1796198161951','tun','1796198161','tun - 100G','317117','100','G','2','c1f797e0-c2ea-4122-975a-6bcc87517656','Imported active subscription #177','{\"id\":177,\"user_id\":8045140801,\"service_type\":\"tun\",\"volume\":\"100G\",\"price\":317117,\"duration_months\":2,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-12-02 07:56:01\",\"completed_at\":\"2026-12-02 07:56:02\",\"expires_at\":\"2027-01-31 11:26:01\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_8045140801_1796198161951\",\"xui_sub_id\":\"b85275e7-2c44-4f6a-b166-fc19d5f38615\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/b85275e7-2c44-4f6a-b166-fc19d5f38615\",\"xui_uuid\":\"c1f797e0-c2ea-4122-975a-6bcc87517656\",\"xui_total_bytes\":118111600640,\"xui_used_bytes\":47876901569,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":115,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 115, \\\"volume\\\": \\\"100G\\\", \\\"price\\\": 317117, \\\"duration_months\\\": 2, \\\"inbound_ids\\\": [99, 106, 129]}\",\"import_source\":\"bot(7).db\",\"telegram_username\":\"Ego2OO7\",\"full_name\":\"Ð½Ñ”Î±ÑÑ‚â„“Ñ”Ñ•Ñ•\"}',NULL,NULL,'1797488462','{\"volume\":false,\"time\":false}','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('mig179_a85787','7861656775','tg_7861656775_1796241900141','tun','1796241900','tun - 10G','45302','10','G','1','82bd4490-4428-4554-93c7-6a09387320d7','Imported active subscription #179','{\"id\":179,\"user_id\":7861656775,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":45302,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-12-02 20:05:00\",\"completed_at\":\"2026-12-02 20:05:00\",\"expires_at\":\"2027-01-01 23:35:00\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7861656775_1796241900141\",\"xui_sub_id\":\"9b643aaf-00d9-46b4-b5a5-3d2ccc11c6e8\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/9b643aaf-00d9-46b4-b5a5-3d2ccc11c6e8\",\"xui_uuid\":\"82bd4490-4428-4554-93c7-6a09387320d7\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":4472383344,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 45302, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"import_source\":\"bot(7).db\",\"telegram_username\":\"MamadJameh\",\"full_name\":\"Mmd\"}',NULL,NULL,'1797488522','{\"volume\":false,\"time\":false}','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('mig182_a85787','7861656775','tg_7861656775_1796373094049','tun','1796373094','tun - 10G','45302','10','G','1','861051ab-2161-40d0-8925-02867da5fc2c','Imported active subscription #182','{\"id\":182,\"user_id\":7861656775,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":45302,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-12-04 08:31:34\",\"completed_at\":\"2026-12-04 08:31:35\",\"expires_at\":\"2027-01-03 12:01:34\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7861656775_1796373094049\",\"xui_sub_id\":\"f4737d31-eec2-457c-ae84-240e657b285b\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/f4737d31-eec2-457c-ae84-240e657b285b\",\"xui_uuid\":\"861051ab-2161-40d0-8925-02867da5fc2c\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":7210630567,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 45302, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"import_source\":\"bot(7).db\",\"telegram_username\":\"MamadJameh\",\"full_name\":\"Mmd\"}',NULL,NULL,'1797488522','{\"volume\":false,\"time\":false}','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('mig183_a85787','7861656775','tg_7861656775_1796378748714','tun','1796378748','tun - 30G','133584','30','G','1','6d8178e3-0106-40b6-8c1a-10b822a84bea','Imported active subscription #183','{\"id\":183,\"user_id\":7861656775,\"service_type\":\"tun\",\"volume\":\"30G\",\"price\":133584,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-12-04 10:05:48\",\"completed_at\":\"2026-12-04 10:05:49\",\"expires_at\":\"2027-01-03 13:35:48\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7861656775_1796378748714\",\"xui_sub_id\":\"971a6e58-2ea5-4ca9-af3a-4aa742c072c9\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/971a6e58-2ea5-4ca9-af3a-4aa742c072c9\",\"xui_uuid\":\"6d8178e3-0106-40b6-8c1a-10b822a84bea\",\"xui_total_bytes\":32212254720,\"xui_used_bytes\":20583971348,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":105,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 105, \\\"volume\\\": \\\"30G\\\", \\\"price\\\": 133584, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"import_source\":\"bot(7).db\",\"telegram_username\":\"MamadJameh\",\"full_name\":\"Mmd\"}',NULL,NULL,'1797488522','{\"volume\":false,\"time\":false}','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('mig184_6c2642','8971223780','tg_8971223780_1796419896807','tunn','1796419896','tunn - 30G','67500','30','G','1','8d3707d7-73e1-4bb9-b290-1ec5d614f7af','Imported active subscription #184','{\"id\":184,\"user_id\":8971223780,\"service_type\":\"tunn\",\"volume\":\"30G\",\"price\":67500,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-12-04 21:31:36\",\"completed_at\":\"2026-12-04 21:31:38\",\"expires_at\":\"2027-01-04 01:01:36\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_8971223780_1796419896807\",\"xui_sub_id\":\"07623526-413f-48c1-a977-ee4ba35bfeff\",\"xui_inbound_ids\":\"[99, 106, 108, 126, 128, 129, 143]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/07623526-413f-48c1-a977-ee4ba35bfeff\",\"xui_uuid\":\"8d3707d7-73e1-4bb9-b290-1ec5d614f7af\",\"xui_total_bytes\":32212254720,\"xui_used_bytes\":4774438364,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":148,\"service_title_snapshot\":\"ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µ\",\"service_config_snapshot\":\"{\\\"service_id\\\": 67, \\\"code\\\": \\\"tunn\\\", \\\"title\\\": \\\"ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µ\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 0, \\\"extra_gb_price\\\": 0, \\\"plan_id\\\": 148, \\\"volume\\\": \\\"30G\\\", \\\"price\\\": 67500, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 126, 128, 129, 143]}\",\"import_source\":\"bot(7).db\",\"telegram_username\":\"Atash_2026\",\"full_name\":\"..\"}',NULL,NULL,'1797488522','{\"volume\":false,\"time\":false}','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('mig186_a85787','7861656775','tg_7861656775_1796496418940','tun','1796496418','tun - 10G','45302','10','G','1','6774688c-736b-4f76-8868-a0e5ef7d2b5d','Imported active subscription #186','{\"id\":186,\"user_id\":7861656775,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":45302,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-12-05 18:46:58\",\"completed_at\":\"2026-12-05 18:46:59\",\"expires_at\":\"2027-01-04 22:16:58\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7861656775_1796496418940\",\"xui_sub_id\":\"e0f05f84-d2eb-400d-b3ae-8ff07d4f3a01\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/e0f05f84-d2eb-400d-b3ae-8ff07d4f3a01\",\"xui_uuid\":\"6774688c-736b-4f76-8868-a0e5ef7d2b5d\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":5581677931,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 45302, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"import_source\":\"bot(7).db\",\"telegram_username\":\"MamadJameh\",\"full_name\":\"Mmd\"}',NULL,NULL,'1797488522','{\"volume\":false,\"time\":false}','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('mig187_6c2642','8971223780','tg_8971223780_1796573725911','tunn','1796573725','tunn - 50G','112500','50','G','1','a93e4bf5-25de-44f9-ba30-29d271511e6a','Imported active subscription #187','{\"id\":187,\"user_id\":8971223780,\"service_type\":\"tunn\",\"volume\":\"50G\",\"price\":112500,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-12-06 16:15:25\",\"completed_at\":\"2026-12-06 16:15:26\",\"expires_at\":\"2027-01-05 19:45:25\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_8971223780_1796573725911\",\"xui_sub_id\":\"80fed553-d321-443c-b5a8-70aa048ba285\",\"xui_inbound_ids\":\"[99, 106, 108, 126, 128, 129, 143]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/80fed553-d321-443c-b5a8-70aa048ba285\",\"xui_uuid\":\"a93e4bf5-25de-44f9-ba30-29d271511e6a\",\"xui_total_bytes\":53687091200,\"xui_used_bytes\":32276481077,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":150,\"service_title_snapshot\":\"ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µ\",\"service_config_snapshot\":\"{\\\"service_id\\\": 67, \\\"code\\\": \\\"tunn\\\", \\\"title\\\": \\\"ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µ\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 0, \\\"extra_gb_price\\\": 0, \\\"plan_id\\\": 150, \\\"volume\\\": \\\"50G\\\", \\\"price\\\": 112500, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 126, 128, 129, 143]}\",\"import_source\":\"bot(7).db\",\"telegram_username\":\"Atash_2026\",\"full_name\":\"..\"}',NULL,NULL,'1797488522','{\"volume\":false,\"time\":false}','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('mig188_f1b9b4','246765200','tg_246765200_1796591254711','tun','1796591254','tun - 10G','45302','10','G','1','a9cbfe06-4ee5-40b7-9d8a-8c099f124de6','Imported active subscription #188','{\"id\":188,\"user_id\":246765200,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":45302,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-12-06 21:07:34\",\"completed_at\":\"2026-12-06 21:07:35\",\"expires_at\":\"2027-01-06 00:37:34\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_246765200_1796591254711\",\"xui_sub_id\":\"b4508aa3-5fbb-4dd3-b471-082246c35fae\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/b4508aa3-5fbb-4dd3-b471-082246c35fae\",\"xui_uuid\":\"a9cbfe06-4ee5-40b7-9d8a-8c099f124de6\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":10737694877,\"low_traffic_notified\":1,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 45302, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"import_source\":\"bot(7).db\",\"telegram_username\":\"sahar_aliakbari1\",\"full_name\":\"Sahar\"}',NULL,NULL,'1797488522','{\"volume\":false,\"time\":false}','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('mig192_01f717','6151053530','tg_6151053530_1797050749670','tun','1797050749','tun - 10G','45302','10','G','1','a42ad0b3-53aa-4bc1-8174-727d7b8ed1a9','Imported active subscription #192','{\"id\":192,\"user_id\":6151053530,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":45302,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-12-12 04:45:49\",\"completed_at\":\"2026-12-12 04:45:50\",\"expires_at\":\"2027-01-11 08:15:49\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_6151053530_1797050749670\",\"xui_sub_id\":\"46b5dab7-9b47-4289-a701-b7dc543e4fd8\",\"xui_inbound_ids\":\"[99, 106, 129, 157]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/46b5dab7-9b47-4289-a701-b7dc543e4fd8\",\"xui_uuid\":\"a42ad0b3-53aa-4bc1-8174-727d7b8ed1a9\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":2267431581,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡·\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡·\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 45302, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129, 157]}\",\"import_source\":\"bot(7).db\",\"telegram_username\":\"M_aliakbari12\",\"full_name\":\"Mahdi Aliakbari\"}',NULL,NULL,'1797488582','{\"volume\":false,\"time\":false}','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('mig193_079ebc','235887912','tg_235887912_1797080739552','tun','1797080739','tun - 10G','45302','10','G','1','076dcde1-35c7-4852-a392-77cab37316cf','Imported active subscription #193','{\"id\":193,\"user_id\":235887912,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":45302,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-12-12 13:05:39\",\"completed_at\":\"2026-12-12 13:05:40\",\"expires_at\":\"2027-01-11 16:35:39\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_235887912_1797080739552\",\"xui_sub_id\":\"95e14463-f6de-4b36-a69e-de752b1ac96c\",\"xui_inbound_ids\":\"[99, 106, 129, 157]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/95e14463-f6de-4b36-a69e-de752b1ac96c\",\"xui_uuid\":\"076dcde1-35c7-4852-a392-77cab37316cf\",\"xui_total_bytes\":32212254720,\"xui_used_bytes\":18683845546,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡·\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡·\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 45302, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129, 157]}\",\"import_source\":\"bot(7).db\",\"telegram_username\":\"MayTeaa\",\"full_name\":\"MayTea\"}',NULL,NULL,'1797488582','{\"volume\":false,\"time\":false}','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('mig196_6c2642','8971223780','tg_8971223780_1797251147480','tunn','1797251147','tunn - 50G','112500','50','G','1','44839490-a401-4854-8f94-c9abc04e19ca','Imported active subscription #196','{\"id\":196,\"user_id\":8971223780,\"service_type\":\"tunn\",\"volume\":\"50G\",\"price\":112500,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-12-14 12:25:47\",\"completed_at\":\"2026-12-14 12:25:49\",\"expires_at\":\"2027-01-13 15:55:47\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_8971223780_1797251147480\",\"xui_sub_id\":\"6d147a75-cd72-407f-a718-60a4c13ce30f\",\"xui_inbound_ids\":\"[99, 106, 108, 126, 128, 129, 157, 161]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/6d147a75-cd72-407f-a718-60a4c13ce30f\",\"xui_uuid\":\"44839490-a401-4854-8f94-c9abc04e19ca\",\"xui_total_bytes\":53687091200,\"xui_used_bytes\":3849356154,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":150,\"service_title_snapshot\":\"ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µðŸ‡«ðŸ‡·\",\"service_config_snapshot\":\"{\\\"service_id\\\": 67, \\\"code\\\": \\\"tunn\\\", \\\"title\\\": \\\"ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µðŸ‡«ðŸ‡·\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 0, \\\"extra_gb_price\\\": 0, \\\"plan_id\\\": 150, \\\"volume\\\": \\\"50G\\\", \\\"price\\\": 112500, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 126, 128, 129, 157, 161]}\",\"import_source\":\"bot(7).db\",\"telegram_username\":\"Atash_2026\",\"full_name\":\"..\"}',NULL,NULL,'1797488582','{\"volume\":false,\"time\":false}','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('mig198_f2f308','8240110927','tg_8240110927_1797277029313','tunn','1797277029','tunn - 20G','70313','20','G','1','5fe0036f-107a-40ea-8262-40b16c530aba','Imported active subscription #198','{\"id\":198,\"user_id\":8240110927,\"service_type\":\"tunn\",\"volume\":\"20G\",\"price\":70313,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-12-14 19:37:09\",\"completed_at\":\"2026-12-14 19:37:26\",\"expires_at\":\"2027-01-13 23:07:09\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_8240110927_1797277029313\",\"xui_sub_id\":\"6227d7ff-d02c-4b5c-8f4e-7d6a872dbe16\",\"xui_inbound_ids\":\"[99, 106, 108, 126, 128, 129, 157, 161]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/6227d7ff-d02c-4b5c-8f4e-7d6a872dbe16\",\"xui_uuid\":\"5fe0036f-107a-40ea-8262-40b16c530aba\",\"xui_total_bytes\":21474836480,\"xui_used_bytes\":3972181228,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":147,\"service_title_snapshot\":\"ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µðŸ‡«ðŸ‡·\",\"service_config_snapshot\":\"{\\\"service_id\\\": 67, \\\"code\\\": \\\"tunn\\\", \\\"title\\\": \\\"ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µðŸ‡«ðŸ‡·\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 0, \\\"extra_gb_price\\\": 0, \\\"plan_id\\\": 147, \\\"volume\\\": \\\"20G\\\", \\\"price\\\": 70313, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 126, 128, 129, 157, 161]}\",\"import_source\":\"bot(7).db\",\"telegram_username\":\"RAP_WIZARD\",\"full_name\":\"Ø±ÙˆØ§Ù†Ø´Ù†Ø§Ø³ Ø±ÙˆØ§Ù†ÛŒ\"}',NULL,NULL,'1797488582','{\"volume\":false,\"time\":false}','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('mig200_d771e9','8571524428','tg_8571524428_1797282339279','tun','1797282339','tun - 10G','33977','10','G','1','04b60b71-24c5-4e6b-94a8-1bb588cc7933','Imported active subscription #200','{\"id\":200,\"user_id\":8571524428,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":33977,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-12-14 21:05:39\",\"completed_at\":\"2026-12-14 21:05:39\",\"expires_at\":\"2027-01-14 00:35:39\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_8571524428_1797282339279\",\"xui_sub_id\":\"ee72dca7-f9da-401a-92f7-b5446f031e59\",\"xui_inbound_ids\":\"[99, 106, 129, 157]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/ee72dca7-f9da-401a-92f7-b5446f031e59\",\"xui_uuid\":\"04b60b71-24c5-4e6b-94a8-1bb588cc7933\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":5331839318,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡·\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡·\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 33977, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129, 157]}\",\"import_source\":\"bot(7).db\",\"telegram_username\":\"Alisan124\",\"full_name\":\".ð˜¼ð™¡ð™žð™¨ð™–ð™£.\"}',NULL,NULL,'1797488582','{\"volume\":false,\"time\":false}','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('mig202_7e7891','7222965297','tg_7222965297_1797307722383','tunn','1797307722','tunn - 10G','36563','10','G','1','71916871-25d0-40c2-ac08-7f0ee9ce3e8e','Imported active subscription #202','{\"id\":202,\"user_id\":7222965297,\"service_type\":\"tunn\",\"volume\":\"10G\",\"price\":36563,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-12-15 04:08:42\",\"completed_at\":\"2026-12-15 04:08:43\",\"expires_at\":\"2027-01-14 07:38:42\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7222965297_1797307722383\",\"xui_sub_id\":\"a79ab6b8-6e14-4231-824f-fe9a0709fb94\",\"xui_inbound_ids\":\"[99, 106, 108, 126, 128, 129, 157, 161]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/a79ab6b8-6e14-4231-824f-fe9a0709fb94\",\"xui_uuid\":\"71916871-25d0-40c2-ac08-7f0ee9ce3e8e\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":248185499,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":146,\"service_title_snapshot\":\"ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µðŸ‡«ðŸ‡·\",\"service_config_snapshot\":\"{\\\"service_id\\\": 67, \\\"code\\\": \\\"tunn\\\", \\\"title\\\": \\\"ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µðŸ‡«ðŸ‡·\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 0, \\\"extra_gb_price\\\": 0, \\\"plan_id\\\": 146, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 36563, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 126, 128, 129, 157, 161]}\",\"import_source\":\"bot(7).db\",\"telegram_username\":\"H_Shin_megumi\",\"full_name\":\"ð¡â€¢N\"}',NULL,NULL,'1797488582','{\"volume\":false,\"time\":false}','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('mig203_a85787','7861656775','tg_7861656775_1797348377182','tun','1797348377','tun - 10G','33977','10','G','1','3ccbf548-b0f5-4124-9e11-ef843674a297','Imported active subscription #203','{\"id\":203,\"user_id\":7861656775,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":33977,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-12-15 15:26:17\",\"completed_at\":\"2026-12-15 15:26:17\",\"expires_at\":\"2027-01-14 18:56:17\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7861656775_1797348377182\",\"xui_sub_id\":\"6d64464c-1875-4310-908a-5cea2d8081c4\",\"xui_inbound_ids\":\"[99, 106, 129, 157]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/6d64464c-1875-4310-908a-5cea2d8081c4\",\"xui_uuid\":\"3ccbf548-b0f5-4124-9e11-ef843674a297\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":546235711,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡·\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡·\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 33977, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129, 157]}\",\"import_source\":\"bot(7).db\",\"telegram_username\":\"MamadJameh\",\"full_name\":\"Mmd\"}',NULL,NULL,'1797488583','{\"volume\":false,\"time\":false}','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('mig204_6c2642','8971223780','tg_8971223780_1797357833318','tunn','1797357833','tunn - 20G','46875','20','G','1','56f46015-08ea-43f5-8790-db0ac3f9fc47','Imported active subscription #204','{\"id\":204,\"user_id\":8971223780,\"service_type\":\"tunn\",\"volume\":\"20G\",\"price\":46875,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-12-15 18:03:53\",\"completed_at\":\"2026-12-15 18:03:59\",\"expires_at\":\"2027-01-14 21:33:53\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_8971223780_1797357833318\",\"xui_sub_id\":\"8df515e1-0e23-488b-a9b5-6f92ff627a8d\",\"xui_inbound_ids\":\"[99, 106, 108, 126, 128, 129, 157, 161]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/8df515e1-0e23-488b-a9b5-6f92ff627a8d\",\"xui_uuid\":\"56f46015-08ea-43f5-8790-db0ac3f9fc47\",\"xui_total_bytes\":21474836480,\"xui_used_bytes\":92257,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":147,\"service_title_snapshot\":\"ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µðŸ‡«ðŸ‡·\",\"service_config_snapshot\":\"{\\\"service_id\\\": 67, \\\"code\\\": \\\"tunn\\\", \\\"title\\\": \\\"ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µðŸ‡«ðŸ‡·\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 0, \\\"extra_gb_price\\\": 0, \\\"plan_id\\\": 147, \\\"volume\\\": \\\"20G\\\", \\\"price\\\": 46875, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 126, 128, 129, 157, 161]}\",\"import_source\":\"bot(7).db\",\"telegram_username\":\"Atash_2026\",\"full_name\":\"..\"}',NULL,NULL,'1797488642','{\"volume\":false,\"time\":false}','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('mig205_0ffc82','834025990','tg_834025990_1797407808337','tun','1797407808','tun - 50G','165528','50','G','1','fdb225cd-2278-423b-8eee-1fe0cfbaffef','Imported active subscription #205','{\"id\":205,\"user_id\":834025990,\"service_type\":\"tun\",\"volume\":\"50G\",\"price\":165528,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-12-16 07:56:48\",\"completed_at\":\"2026-12-16 07:56:48\",\"expires_at\":\"2027-01-15 11:26:48\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_834025990_1797407808337\",\"xui_sub_id\":\"3199b8a0-385f-4dd4-9cea-b8896aeab636\",\"xui_inbound_ids\":\"[99, 106, 129, 157]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/3199b8a0-385f-4dd4-9cea-b8896aeab636\",\"xui_uuid\":\"fdb225cd-2278-423b-8eee-1fe0cfbaffef\",\"xui_total_bytes\":53687091200,\"xui_used_bytes\":624824640,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":107,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡·\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡·\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 107, \\\"volume\\\": \\\"50G\\\", \\\"price\\\": 165528, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129, 157]}\",\"import_source\":\"bot(7).db\",\"telegram_username\":\"IDontCareUKnow\",\"full_name\":\"Amirhossien.K\"}',NULL,NULL,'1797488702','{\"volume\":false,\"time\":false}','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('mig206_6c2642','8971223780','tg_8971223780_1797421219235','tunn','1797421219','tunn - 30G','67500','30','G','1','758c0dfe-f1e0-4b68-9b02-c876a42226f3','Imported active subscription #206','{\"id\":206,\"user_id\":8971223780,\"service_type\":\"tunn\",\"volume\":\"30G\",\"price\":67500,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-12-16 11:40:19\",\"completed_at\":\"2026-12-16 11:40:20\",\"expires_at\":\"2027-01-15 15:10:19\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_8971223780_1797421219235\",\"xui_sub_id\":\"e15500c9-a956-47b3-b202-39b0d756cb15\",\"xui_inbound_ids\":\"[99, 106, 108, 126, 128, 129, 157, 161]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/e15500c9-a956-47b3-b202-39b0d756cb15\",\"xui_uuid\":\"758c0dfe-f1e0-4b68-9b02-c876a42226f3\",\"xui_total_bytes\":32212254720,\"xui_used_bytes\":72474731,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":148,\"service_title_snapshot\":\"ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µðŸ‡«ðŸ‡·\",\"service_config_snapshot\":\"{\\\"service_id\\\": 67, \\\"code\\\": \\\"tunn\\\", \\\"title\\\": \\\"ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µðŸ‡«ðŸ‡·\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 0, \\\"extra_gb_price\\\": 0, \\\"plan_id\\\": 148, \\\"volume\\\": \\\"30G\\\", \\\"price\\\": 67500, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 126, 128, 129, 157, 161]}\",\"import_source\":\"bot(7).db\",\"telegram_username\":\"Atash_2026\",\"full_name\":\"..\"}',NULL,NULL,'1797488702','{\"volume\":false,\"time\":false}','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('mig25_9c4645','6444717047','tg_6444717047_1791385985661','tun','1791385985','tun - 40G','134000','40','G','1','d1701cc1-548c-446e-9b91-80f1fe3a9e0d','Imported active subscription #25','{\"id\":25,\"user_id\":6444717047,\"service_type\":\"tun\",\"volume\":\"40G\",\"price\":134000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-10-07 15:13:05\",\"completed_at\":\"2026-10-07 15:13:10\",\"expires_at\":\"2026-12-17 19:23:16\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_6444717047_1791385985661\",\"xui_sub_id\":\"96c2bd1a-b045-4e48-adeb-b142d6191d18\",\"xui_inbound_ids\":\"[99, 106]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/96c2bd1a-b045-4e48-adeb-b142d6191d18\",\"xui_uuid\":\"d1701cc1-548c-446e-9b91-80f1fe3a9e0d\",\"xui_total_bytes\":42949672960,\"xui_used_bytes\":42955433231,\"low_traffic_notified\":1,\"expiry_notified\":0,\"service_plan_id\":106,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 1200, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 106, \\\"volume\\\": \\\"40G\\\", \\\"price\\\": 134000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106]}\",\"import_source\":\"bot(7).db\",\"telegram_username\":\"Mikaeil1200\",\"full_name\":\"Mikaeil\"}',NULL,NULL,'1797488703','{\"volume\":false,\"time\":false}','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_1','8454255895','import_8454255895_1','tunnel','1788723158','tunnel','35000','10','GB','30','vless://fcfc464a-22f2-4ab5-95aa-c08885a9896c@mysite.biastore.ir:443?security=tls&sni=sni.biastore.ir&alpn=h2,http/1.1&fp=chrome&type=ws&path=/&host=sni.biastore.ir&encryption=none#Type-CDN%F0%9F%87%B9%F0%9F%87%B7%7C@Aria_Victor%7C30G%F0%9F%87%B3%F0%9F%87%B1\nvless://fcfc464a-22f2-4ab5-95aa-c08885a9896c@162.159.81.141:443?security=tls&sni=sni.biastore.ir&alpn=h2,http/1.1&fp=chrome&type=ws&path=/&host=sni.biastore.ir&encryption=none#Type-CDN%F0%9F%87%B9%F0%9F%87%B7%7C@Aria_Victor%7C30G%F0%9F%87%B3%F0%9F%87%B1\nvless://fcfc464a-22f2-4ab5-95aa-c08885a9896c@104.24.41.98:443?security=tls&sni=sni.biastore.ir&alpn=h2,http/1.1&fp=chrome&type=ws&path=/&host=sni.biastore.ir&encryption=none#Type-CDN%F0%9F%87%B9%F0%9F%87%B7%7C@Aria_Victor%7C30G%F0%9F%87%B3%F0%9F%87%B1\nvless://fcfc464a-22f2-4ab5-95aa-c08885a9896c@tun.biastore.ir:8442?security=tls&sni=blog.biastore.ir&alpn=h2,http/1.1&fp=chrome&type=tcp&encryption=none#Tunnel-%F0%9F%87%B9%F0%9F%87%B7%7C@Aria_Victor%7C30G%F0%9F%87%B3%F0%9F%87%B1\nvless://fcfc464a-22f2-4ab5-95aa','Imported from bot(7).db; subscription_id=1; source_status=user_deleted','{\"id\":1,\"user_id\":8454255895,\"service_type\":\"tunnel\",\"volume\":\"10G\",\"price\":35000,\"duration_months\":1,\"subscription_text\":\"vless://fcfc464a-22f2-4ab5-95aa-c08885a9896c@mysite.biastore.ir:443?security=tls&sni=sni.biastore.ir&alpn=h2,http/1.1&fp=chrome&type=ws&path=/&host=sni.biastore.ir&encryption=none#Type-CDN%F0%9F%87%B9%F0%9F%87%B7%7C@Aria_Victor%7C30G%F0%9F%87%B3%F0%9F%87%B1\\nvless://fcfc464a-22f2-4ab5-95aa-c08885a9896c@162.159.81.141:443?security=tls&sni=sni.biastore.ir&alpn=h2,http/1.1&fp=chrome&type=ws&path=/&host=sni.biastore.ir&encryption=none#Type-CDN%F0%9F%87%B9%F0%9F%87%B7%7C@Aria_Victor%7C30G%F0%9F%87%B3%F0%9F%87%B1\\nvless://fcfc464a-22f2-4ab5-95aa-c08885a9896c@104.24.41.98:443?security=tls&sni=sni.biastore.ir&alpn=h2,http/1.1&fp=chrome&type=ws&path=/&host=sni.biastore.ir&encryption=none#Type-CDN%F0%9F%87%B9%F0%9F%87%B7%7C@Aria_Victor%7C30G%F0%9F%87%B3%F0%9F%87%B1\\nvless://fcfc464a-22f2-4ab5-95aa-c08885a9896c@tun.biastore.ir:8442?security=tls&sni=blog.biastore.ir&alpn=h2,http/1.1&fp=chrome&type=tcp&encryption=none#Tunnel-%F0%9F%87%B9%F0%9F%87%B7%7C@Aria_Victor%7C30G%F0%9F%87%B3%F0%9F%87%B1\\nvless://fcfc464a-22f2-4ab5-95aa\",\"subscription_media_type\":\"video\",\"subscription_media_id\":\"BAACAgQAAxkBAAIcSGqdwEhLp8Fr3iXCAsgYfWEfnwvjAAKzIAACKjfwUAnQB0Twzv-KPQQ\",\"status\":\"user_deleted\",\"admin_message_id\":7238,\"created_at\":\"2026-09-06 19:32:38\",\"completed_at\":\"2026-09-06 19:34:32\",\"expires_at\":\"2026-10-06 23:04:32\",\"cancelled_at\":\"2026-11-04 10:37:33\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":null,\"xui_sub_id\":null,\"xui_inbound_ids\":null,\"xui_subscription_url\":null,\"xui_uuid\":null,\"xui_total_bytes\":null,\"xui_used_bytes\":null,\"low_traffic_notified\":0,\"expiry_notified\":1,\"service_plan_id\":null,\"service_title_snapshot\":null,\"service_config_snapshot\":null,\"source_database\":\"bot(7).db\",\"source_subscription_id\":1,\"source_status\":\"user_deleted\",\"source_user_id\":\"8454255895\"}',NULL,NULL,'1791327872','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_10','7454298861','import_7454298861_10','tunnel','1790240870','tunnel','35000','10','GB','30','https://mysite.biastore.ir:2096/sub/q661d71ekjkyqwlp\n\nvless://628aad6d-b0b6-42f8-b6bc-2100d6302c1f@tun.biastore.ir:8422?encryption=none&fp=chrome&pbk=0AZI6wVI1mvgs0GQBMLPtGIov10XVwJ3nyYF74nU9hA&security=reality&sid=865f&sni=bale.ai&spx=%2F0e2e9bfe873ff37&type=tcp#Tunnel%F0%9F%87%B9%F0%9F%87%B7-%40artin6678%7C10G\n\nvless://628aad6d-b0b6-42f8-b6bc-2100d6302c1f@tun.biastore.ir:20561?encryption=none&fp=chrome&pbk=hVE29hjg7MXZJlSWq0DYhuK1sGv4RuXTANLDfx_HwBo&security=reality&sid=6c0a4068342a13&sni=bale.ai&spx=%2F0e2e9bfe873ff37&type=tcp#Tunnel%F0%9F%87%B3%F0%9F%87%B1-%40artin6678%7C10G','Imported from bot(7).db; subscription_id=10; source_status=user_deleted','{\"id\":10,\"user_id\":7454298861,\"service_type\":\"tunnel\",\"volume\":\"10G\",\"price\":35000,\"duration_months\":1,\"subscription_text\":\"https://mysite.biastore.ir:2096/sub/q661d71ekjkyqwlp\\n\\nvless://628aad6d-b0b6-42f8-b6bc-2100d6302c1f@tun.biastore.ir:8422?encryption=none&fp=chrome&pbk=0AZI6wVI1mvgs0GQBMLPtGIov10XVwJ3nyYF74nU9hA&security=reality&sid=865f&sni=bale.ai&spx=%2F0e2e9bfe873ff37&type=tcp#Tunnel%F0%9F%87%B9%F0%9F%87%B7-%40artin6678%7C10G\\n\\nvless://628aad6d-b0b6-42f8-b6bc-2100d6302c1f@tun.biastore.ir:20561?encryption=none&fp=chrome&pbk=hVE29hjg7MXZJlSWq0DYhuK1sGv4RuXTANLDfx_HwBo&security=reality&sid=6c0a4068342a13&sni=bale.ai&spx=%2F0e2e9bfe873ff37&type=tcp#Tunnel%F0%9F%87%B3%F0%9F%87%B1-%40artin6678%7C10G\",\"subscription_media_type\":\"photo\",\"subscription_media_id\":\"AgACAgQAAxkBAAId6Gq06LDTFhOSoczBE7YcJX-kj9g4AALtEGsbvWCpUZ_59q6RKe3HAQADAgADbQADPQQ\",\"status\":\"user_deleted\",\"admin_message_id\":7655,\"created_at\":\"2026-09-24 09:07:50\",\"completed_at\":\"2026-09-24 09:09:04\",\"expires_at\":\"2026-10-24 12:39:04\",\"cancelled_at\":\"2026-11-04 10:37:35\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":null,\"xui_sub_id\":\"q661d71ekjkyqwlp\",\"xui_inbound_ids\":null,\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/q661d71ekjkyqwlp\",\"xui_uuid\":\"628aad6d-b0b6-42f8-b6bc-2100d6302c1f\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":null,\"low_traffic_notified\":0,\"expiry_notified\":1,\"service_plan_id\":null,\"service_title_snapshot\":null,\"service_config_snapshot\":null,\"source_database\":\"bot(7).db\",\"source_subscription_id\":10,\"source_status\":\"user_deleted\",\"source_user_id\":\"7454298861\"}',NULL,NULL,'1792845544','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_100','8094187058','import_8094187058_100','test','1793868207','ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª','0','100','MB','-30',NULL,'Imported from bot(7).db; subscription_id=100; source_status=user_deleted','{\"id\":100,\"user_id\":8094187058,\"service_type\":\"test\",\"volume\":\"100 MB\",\"price\":0,\"duration_months\":-1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-05 08:43:27\",\"completed_at\":\"2026-11-05 08:43:27\",\"expires_at\":\"2026-11-06 12:13:25\",\"cancelled_at\":\"2026-11-08 09:08:55\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"test-8094187058-1793868205191\",\"xui_sub_id\":\"fdf3c755-08d2-49bd-b57d-30b8985cd909\",\"xui_inbound_ids\":\"[99, 106, 108, 120, 126, 128, 129, 131, 136]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/fdf3c755-08d2-49bd-b57d-30b8985cd909\",\"xui_uuid\":\"4724386f-58f5-4558-b214-bd4657884ffb\",\"xui_total_bytes\":104857600,\"xui_used_bytes\":0,\"low_traffic_notified\":0,\"expiry_notified\":1,\"service_plan_id\":null,\"service_title_snapshot\":\"ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª\",\"service_config_snapshot\":\"{\\\"test\\\": true, \\\"volume_mb\\\": 100, \\\"days\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 120, 126, 128, 129, 131, 136]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":100,\"source_status\":\"user_deleted\",\"source_user_id\":\"8094187058\"}',NULL,NULL,'1793967205','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_101','8735968378','import_8735968378_101','test','1793869452','ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª','0','100','MB','-30',NULL,'Imported from bot(7).db; subscription_id=101; source_status=expired','{\"id\":101,\"user_id\":8735968378,\"service_type\":\"test\",\"volume\":\"100 MB\",\"price\":0,\"duration_months\":-1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"expired\",\"admin_message_id\":null,\"created_at\":\"2026-11-05 09:04:12\",\"completed_at\":\"2026-11-05 09:04:12\",\"expires_at\":\"2026-11-06 12:34:05\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"test-8735968378-1793869445224\",\"xui_sub_id\":\"348c5cfe-ba9d-442a-ad58-625d0adc6ea8\",\"xui_inbound_ids\":\"[99, 106, 108, 120, 126, 128, 129, 131, 136]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/348c5cfe-ba9d-442a-ad58-625d0adc6ea8\",\"xui_uuid\":\"feb15b58-0c97-4c6a-8c79-5c38ad6bd774\",\"xui_total_bytes\":104857600,\"xui_used_bytes\":590,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":null,\"service_title_snapshot\":\"ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª\",\"service_config_snapshot\":\"{\\\"test\\\": true, \\\"volume_mb\\\": 100, \\\"days\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 120, 126, 128, 129, 131, 136]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":101,\"source_status\":\"expired\",\"source_user_id\":\"8735968378\"}',NULL,NULL,'1797488703','[]','end_of_time','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_102','8981112709','import_8981112709_102','test','1793886285','ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª','0','100','MB','-30',NULL,'Imported from bot(7).db; subscription_id=102; source_status=user_deleted','{\"id\":102,\"user_id\":8981112709,\"service_type\":\"test\",\"volume\":\"100 MB\",\"price\":0,\"duration_months\":-1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-05 13:44:45\",\"completed_at\":\"2026-11-05 13:44:45\",\"expires_at\":\"2026-11-06 17:14:37\",\"cancelled_at\":\"2026-11-08 14:11:31\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"test-8981112709-1793886277562\",\"xui_sub_id\":\"070767b8-6485-4afd-abf6-d6dd6711f63b\",\"xui_inbound_ids\":\"[99, 106, 108, 120, 126, 128, 129, 131, 136]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/070767b8-6485-4afd-abf6-d6dd6711f63b\",\"xui_uuid\":\"da4beecc-13ce-4671-8846-3db33ef6d37b\",\"xui_total_bytes\":104857600,\"xui_used_bytes\":0,\"low_traffic_notified\":0,\"expiry_notified\":1,\"service_plan_id\":null,\"service_title_snapshot\":\"ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª\",\"service_config_snapshot\":\"{\\\"test\\\": true, \\\"volume_mb\\\": 100, \\\"days\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 120, 126, 128, 129, 131, 136]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":102,\"source_status\":\"user_deleted\",\"source_user_id\":\"8981112709\"}',NULL,NULL,'1793985277','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_103','172516348','import_172516348_103','tun','1793914628','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','78000','20','GB','30',NULL,'Imported from bot(7).db; subscription_id=103; source_status=user_deleted','{\"id\":103,\"user_id\":172516348,\"service_type\":\"tun\",\"volume\":\"20G\",\"price\":78000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-05 21:37:08\",\"completed_at\":\"2026-11-05 21:37:09\",\"expires_at\":\"2026-12-06 01:07:08\",\"cancelled_at\":\"2026-12-07 21:56:18\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_172516348_1793914628335\",\"xui_sub_id\":\"27598d7f-63cb-4d61-8296-c4ebb9c71fbf\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/27598d7f-63cb-4d61-8296-c4ebb9c71fbf\",\"xui_uuid\":\"e5a04875-c945-4e0b-9cac-9b4818fce5d8\",\"xui_total_bytes\":21474836480,\"xui_used_bytes\":21476337962,\"low_traffic_notified\":1,\"expiry_notified\":1,\"service_plan_id\":104,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 104, \\\"volume\\\": \\\"20G\\\", \\\"price\\\": 78000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":103,\"source_status\":\"user_deleted\",\"source_user_id\":\"172516348\"}',NULL,NULL,'1796519228','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_104','7861656775','import_7861656775_104','test','1793957177','ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª','0','100','MB','-30',NULL,'Imported from bot(7).db; subscription_id=104; source_status=user_deleted','{\"id\":104,\"user_id\":7861656775,\"service_type\":\"test\",\"volume\":\"100 MB\",\"price\":0,\"duration_months\":-1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-06 09:26:17\",\"completed_at\":\"2026-11-06 09:26:17\",\"expires_at\":\"2026-11-07 12:56:15\",\"cancelled_at\":\"2026-11-09 13:16:48\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"test-7861656775-1793957175441\",\"xui_sub_id\":\"3cda7856-7c7d-46a4-98cc-3ee5f5ff901a\",\"xui_inbound_ids\":\"[99, 106, 108, 120, 126, 128, 129, 131, 136]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/3cda7856-7c7d-46a4-98cc-3ee5f5ff901a\",\"xui_uuid\":\"045ea91e-447b-4af9-9349-dc94ad0df82c\",\"xui_total_bytes\":104857600,\"xui_used_bytes\":0,\"low_traffic_notified\":0,\"expiry_notified\":1,\"service_plan_id\":null,\"service_title_snapshot\":\"ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª\",\"service_config_snapshot\":\"{\\\"test\\\": true, \\\"volume_mb\\\": 100, \\\"days\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 120, 126, 128, 129, 131, 136]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":104,\"source_status\":\"user_deleted\",\"source_user_id\":\"7861656775\"}',NULL,NULL,'1794056175','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_105','8981112709','import_8981112709_105','custom','1793982252','ðŸŒ Ú©Ø´ÙˆØ± Ø§Ù†ØªØ®Ø§Ø¨ Ø®ÙˆØ¯Ù…','10500','5','GB','30',NULL,'Imported from bot(7).db; subscription_id=105; source_status=expired','{\"id\":105,\"user_id\":8981112709,\"service_type\":\"custom\",\"volume\":\"5GB\",\"price\":10500,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"expired\",\"admin_message_id\":null,\"created_at\":\"2026-11-06 16:24:12\",\"completed_at\":\"2026-11-06 16:24:13\",\"expires_at\":\"2026-12-06 19:54:12\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_8981112709_1793982252958\",\"xui_sub_id\":\"b19fe67b-2cce-465d-97ab-cf44d4590ad9\",\"xui_inbound_ids\":\"[106, 99, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/b19fe67b-2cce-465d-97ab-cf44d4590ad9\",\"xui_uuid\":\"40765443-e23e-4cf7-a6ac-34302bbc4c78\",\"xui_total_bytes\":5368709120,\"xui_used_bytes\":5373576218,\"low_traffic_notified\":1,\"expiry_notified\":0,\"service_plan_id\":null,\"service_title_snapshot\":\"ðŸŒ Ú©Ø´ÙˆØ± Ø§Ù†ØªØ®Ø§Ø¨ Ø®ÙˆØ¯Ù…\",\"service_config_snapshot\":\"{\\\"custom\\\": true, \\\"country_ids\\\": [2, 1], \\\"country_names\\\": [\\\"ØªØ±Ú©ÛŒÙ‡ðŸ‡¹ðŸ‡·\\\", \\\"Ø¢Ù„Ù…Ø§Ù†ðŸ‡©ðŸ‡ª\\\"], \\\"base_gb_price\\\": 2700, \\\"country_gb_price\\\": 800, \\\"monthly_price\\\": 0, \\\"extra_day_price\\\": 1000, \\\"extra_gb_price\\\": 3500, \\\"inbound_ids\\\": [106, 99, 129], \\\"volume_gb\\\": 5, \\\"months\\\": 1}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":105,\"source_status\":\"expired\",\"source_user_id\":\"8981112709\"}',NULL,NULL,'1797488703','[]','end_of_time','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_106','8981112709','import_8981112709_106','custom','1794007404','ðŸŒ Ú©Ø´ÙˆØ± Ø§Ù†ØªØ®Ø§Ø¨ Ø®ÙˆØ¯Ù…','19200','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=106; source_status=expired','{\"id\":106,\"user_id\":8981112709,\"service_type\":\"custom\",\"volume\":\"10GB\",\"price\":19200,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"expired\",\"admin_message_id\":null,\"created_at\":\"2026-11-06 23:23:24\",\"completed_at\":\"2026-11-06 23:23:25\",\"expires_at\":\"2026-12-07 02:53:24\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_8981112709_1794007404331\",\"xui_sub_id\":\"c78db332-f7e1-47d6-a10e-1e31055dc2a9\",\"xui_inbound_ids\":\"[131]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/c78db332-f7e1-47d6-a10e-1e31055dc2a9\",\"xui_uuid\":\"c68f79ec-10fb-494f-aad5-a9bc61b4dcaf\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":6384714482,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":null,\"service_title_snapshot\":\"ðŸŒ Ú©Ø´ÙˆØ± Ø§Ù†ØªØ®Ø§Ø¨ Ø®ÙˆØ¯Ù…\",\"service_config_snapshot\":\"{\\\"custom\\\": true, \\\"country_ids\\\": [3], \\\"country_names\\\": [\\\"Ø¢Ù…Ø±ÛŒÚ©Ø§ðŸ—½ðŸ‡ºðŸ‡¸\\\"], \\\"base_gb_price\\\": 2700, \\\"country_gb_price\\\": 500, \\\"monthly_price\\\": 0, \\\"extra_day_price\\\": 1000, \\\"extra_gb_price\\\": 3200, \\\"inbound_ids\\\": [131], \\\"volume_gb\\\": 10, \\\"months\\\": 1}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":106,\"source_status\":\"expired\",\"source_user_id\":\"8981112709\"}',NULL,NULL,'1797488703','[]','end_of_time','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_107','7861656775','import_7861656775_107','tun','1794035764','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','115000','30','GB','30',NULL,'Imported from bot(7).db; subscription_id=107; source_status=user_deleted','{\"id\":107,\"user_id\":7861656775,\"service_type\":\"tun\",\"volume\":\"30G\",\"price\":115000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-07 07:16:04\",\"completed_at\":\"2026-11-07 07:16:09\",\"expires_at\":\"2026-12-07 10:46:04\",\"cancelled_at\":\"2026-12-09 07:42:20\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7861656775_1794035764822\",\"xui_sub_id\":\"25c7b025-f5e9-4950-bbbc-10c82f53f789\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/25c7b025-f5e9-4950-bbbc-10c82f53f789\",\"xui_uuid\":\"9328c70c-32f6-4589-a238-4ffbbf011c1e\",\"xui_total_bytes\":32212254720,\"xui_used_bytes\":32213775585,\"low_traffic_notified\":1,\"expiry_notified\":1,\"service_plan_id\":105,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 105, \\\"volume\\\": \\\"30G\\\", \\\"price\\\": 115000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":107,\"source_status\":\"user_deleted\",\"source_user_id\":\"7861656775\"}',NULL,NULL,'1796640364','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_108','8977138782','import_8977138782_108','test','1794039170','ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª','0','100','MB','-30',NULL,'Imported from bot(7).db; subscription_id=108; source_status=user_deleted','{\"id\":108,\"user_id\":8977138782,\"service_type\":\"test\",\"volume\":\"100 MB\",\"price\":0,\"duration_months\":-1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-07 08:12:50\",\"completed_at\":\"2026-11-07 08:12:50\",\"expires_at\":\"2026-11-08 11:42:42\",\"cancelled_at\":\"2026-11-07 19:26:51\",\"cancelled_by\":8977138782,\"cancellation_reason\":\"user_requested_delete\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"test-8977138782-1794039162911\",\"xui_sub_id\":\"e19248a9-3170-4ca6-b493-d70bc29e63c5\",\"xui_inbound_ids\":\"[99, 106, 108, 120, 126, 128, 129, 131, 136]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/e19248a9-3170-4ca6-b493-d70bc29e63c5\",\"xui_uuid\":\"c35c6d7b-c5d7-40bc-9c55-f5195a44c418\",\"xui_total_bytes\":104857600,\"xui_used_bytes\":0,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":null,\"service_title_snapshot\":\"ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª\",\"service_config_snapshot\":\"{\\\"test\\\": true, \\\"volume_mb\\\": 100, \\\"days\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 120, 126, 128, 129, 131, 136]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":108,\"source_status\":\"user_deleted\",\"source_user_id\":\"8977138782\"}',NULL,NULL,'1794138162','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_109','8981112709','import_8981112709_109','custom','1794042726','ðŸŒ Ú©Ø´ÙˆØ± Ø§Ù†ØªØ®Ø§Ø¨ Ø®ÙˆØ¯Ù…','19200','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=109; source_status=expired','{\"id\":109,\"user_id\":8981112709,\"service_type\":\"custom\",\"volume\":\"10GB\",\"price\":19200,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"expired\",\"admin_message_id\":null,\"created_at\":\"2026-11-07 09:12:06\",\"completed_at\":\"2026-11-07 09:12:06\",\"expires_at\":\"2026-12-07 12:42:06\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_8981112709_1794042726214\",\"xui_sub_id\":\"3b9d28fd-5c9a-4472-90a2-ad541f4d56bf\",\"xui_inbound_ids\":\"[131]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/3b9d28fd-5c9a-4472-90a2-ad541f4d56bf\",\"xui_uuid\":\"59952e6a-4706-4afa-8415-43d1a52a7a07\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":8900090566,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":null,\"service_title_snapshot\":\"ðŸŒ Ú©Ø´ÙˆØ± Ø§Ù†ØªØ®Ø§Ø¨ Ø®ÙˆØ¯Ù…\",\"service_config_snapshot\":\"{\\\"custom\\\": true, \\\"country_ids\\\": [3], \\\"country_names\\\": [\\\"Ø¢Ù…Ø±ÛŒÚ©Ø§ðŸ—½ðŸ‡ºðŸ‡¸\\\"], \\\"base_gb_price\\\": 2700, \\\"country_gb_price\\\": 500, \\\"monthly_price\\\": 0, \\\"extra_day_price\\\": 1000, \\\"extra_gb_price\\\": 3200, \\\"inbound_ids\\\": [131], \\\"volume_gb\\\": 10, \\\"months\\\": 1}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":109,\"source_status\":\"expired\",\"source_user_id\":\"8981112709\"}',NULL,NULL,'1797488703','[]','end_of_time','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_11','7638051893','import_7638051893_11','usaa','1790434488','usaa','50000','10','GB','30','Ø³ÛŒ','Imported from bot(7).db; subscription_id=11; source_status=user_deleted','{\"id\":11,\"user_id\":7638051893,\"service_type\":\"usaa\",\"volume\":\"10G\",\"price\":50000,\"duration_months\":1,\"subscription_text\":\"Ø³ÛŒ\",\"subscription_media_type\":\"photo\",\"subscription_media_id\":\"AgACAgQAAxkBAAIePmq32pcEnUhBQjHGNtLJLeh7V0XEAAIvEmsbUuTBUU6dElhIPlp4AQADAgADeQADPQQ\",\"status\":\"user_deleted\",\"admin_message_id\":7779,\"created_at\":\"2026-09-26 14:54:48\",\"completed_at\":\"2026-09-26 14:55:00\",\"expires_at\":\"2026-11-25 18:25:00\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":7638051893,\"subscription_media_archive_message_id\":7780,\"subscription_media_local_path\":\"/root/bot/receipts/subscriptions/subscription_11.jpg\",\"renewal_count\":1,\"last_renewed_at\":\"2026-09-26 14:55:10\",\"last_renewal_price\":50000,\"xui_email\":null,\"xui_sub_id\":null,\"xui_inbound_ids\":null,\"xui_subscription_url\":null,\"xui_uuid\":null,\"xui_total_bytes\":null,\"xui_used_bytes\":null,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":null,\"service_title_snapshot\":null,\"service_config_snapshot\":null,\"source_database\":\"bot(7).db\",\"source_subscription_id\":11,\"source_status\":\"user_deleted\",\"source_user_id\":\"7638051893\"}',NULL,NULL,'1795631100','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_110','7861656775','import_7861656775_110','tun','1794044955','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','39000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=110; source_status=user_deleted','{\"id\":110,\"user_id\":7861656775,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":39000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-07 09:49:15\",\"completed_at\":\"2026-11-07 09:49:18\",\"expires_at\":\"2026-12-07 13:19:15\",\"cancelled_at\":\"2026-12-09 10:13:55\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7861656775_1794044955778\",\"xui_sub_id\":\"46ace32c-e3e7-498f-85e2-23fb36800652\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/46ace32c-e3e7-498f-85e2-23fb36800652\",\"xui_uuid\":\"01c03294-60ad-43e3-9464-637296a5b9de\",\"xui_total_bytes\":15193446810,\"xui_used_bytes\":15193631242,\"low_traffic_notified\":1,\"expiry_notified\":1,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 39000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":110,\"source_status\":\"user_deleted\",\"source_user_id\":\"7861656775\"}',NULL,NULL,'1796649555','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_111','6480580373','import_6480580373_111','tun','1794062323','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','78000','20','GB','30',NULL,'Imported from bot(7).db; subscription_id=111; source_status=user_deleted','{\"id\":111,\"user_id\":6480580373,\"service_type\":\"tun\",\"volume\":\"20G\",\"price\":78000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-07 14:38:43\",\"completed_at\":\"2026-11-07 14:38:47\",\"expires_at\":\"2026-12-07 18:08:43\",\"cancelled_at\":\"2026-12-09 14:46:54\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_6480580373_1794062323219\",\"xui_sub_id\":\"65f0df00-a0dd-4b4d-8e19-30db235c1358\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/65f0df00-a0dd-4b4d-8e19-30db235c1358\",\"xui_uuid\":\"0c1082c1-476e-47aa-a8c5-79e9d14576f8\",\"xui_total_bytes\":53687091200,\"xui_used_bytes\":53687415838,\"low_traffic_notified\":1,\"expiry_notified\":1,\"service_plan_id\":104,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 104, \\\"volume\\\": \\\"20G\\\", \\\"price\\\": 78000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":111,\"source_status\":\"user_deleted\",\"source_user_id\":\"6480580373\"}',NULL,NULL,'1796666923','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_112','8981112709','import_8981112709_112','custom','1794067752','ðŸŒ Ú©Ø´ÙˆØ± Ø§Ù†ØªØ®Ø§Ø¨ Ø®ÙˆØ¯Ù…','14880','8','GB','30',NULL,'Imported from bot(7).db; subscription_id=112; source_status=expired','{\"id\":112,\"user_id\":8981112709,\"service_type\":\"custom\",\"volume\":\"8GB\",\"price\":14880,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"expired\",\"admin_message_id\":null,\"created_at\":\"2026-11-07 16:09:12\",\"completed_at\":\"2026-11-07 16:09:13\",\"expires_at\":\"2026-12-07 19:39:13\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_8981112709_1794067752990\",\"xui_sub_id\":\"3f519148-c8d1-4e30-b3e8-4c61fa6280a3\",\"xui_inbound_ids\":\"[99, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/3f519148-c8d1-4e30-b3e8-4c61fa6280a3\",\"xui_uuid\":\"84d6066c-ac72-4fd4-b7ed-ac30d395f535\",\"xui_total_bytes\":8589934592,\"xui_used_bytes\":6126266136,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":null,\"service_title_snapshot\":\"ðŸŒ Ú©Ø´ÙˆØ± Ø§Ù†ØªØ®Ø§Ø¨ Ø®ÙˆØ¯Ù…\",\"service_config_snapshot\":\"{\\\"custom\\\": true, \\\"country_ids\\\": [1], \\\"country_names\\\": [\\\"ØªØ±Ú©ÛŒÙ‡ðŸ‡¹ðŸ‡·\\\"], \\\"base_gb_price\\\": 2700, \\\"country_gb_price\\\": 400, \\\"monthly_price\\\": 0, \\\"extra_day_price\\\": 1000, \\\"extra_gb_price\\\": 3100, \\\"inbound_ids\\\": [99, 129], \\\"volume_gb\\\": 8, \\\"months\\\": 1}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":112,\"source_status\":\"expired\",\"source_user_id\":\"8981112709\"}',NULL,NULL,'1797488825','[]','end_of_time','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_113','7083341305','import_7083341305_113','test','1794072393','ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª','0','100','MB','-30',NULL,'Imported from bot(7).db; subscription_id=113; source_status=user_deleted','{\"id\":113,\"user_id\":7083341305,\"service_type\":\"test\",\"volume\":\"100 MB\",\"price\":0,\"duration_months\":-1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-07 17:26:33\",\"completed_at\":\"2026-11-07 17:26:33\",\"expires_at\":\"2026-11-08 20:56:31\",\"cancelled_at\":\"2026-11-10 17:34:47\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"test-7083341305-1794072391916\",\"xui_sub_id\":\"fd83f28d-8bd4-4ec9-a18b-bf8fd8922a90\",\"xui_inbound_ids\":\"[99, 106, 108, 120, 126, 128, 129, 131, 136]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/fd83f28d-8bd4-4ec9-a18b-bf8fd8922a90\",\"xui_uuid\":\"f8114718-d253-415d-9b91-fa91f8b24746\",\"xui_total_bytes\":104857600,\"xui_used_bytes\":108963136,\"low_traffic_notified\":1,\"expiry_notified\":1,\"service_plan_id\":null,\"service_title_snapshot\":\"ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª\",\"service_config_snapshot\":\"{\\\"test\\\": true, \\\"volume_mb\\\": 100, \\\"days\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 120, 126, 128, 129, 131, 136]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":113,\"source_status\":\"user_deleted\",\"source_user_id\":\"7083341305\"}',NULL,NULL,'1794171391','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_114','8977138782','import_8977138782_114','tun','1794074174','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','15000','10','GB','-30',NULL,'Imported from bot(7).db; subscription_id=114; source_status=user_deleted','{\"id\":114,\"user_id\":8977138782,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":15000,\"duration_months\":-1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-07 17:56:14\",\"completed_at\":\"2026-11-07 17:56:15\",\"expires_at\":\"2026-11-08 21:26:14\",\"cancelled_at\":\"2026-11-07 18:11:55\",\"cancelled_by\":8977138782,\"cancellation_reason\":\"user_requested_delete\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_8977138782_1794074174796\",\"xui_sub_id\":\"6796e064-8b07-45c1-855c-fcc54f63f351\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/6796e064-8b07-45c1-855c-fcc54f63f351\",\"xui_uuid\":\"d3a0b815-9a97-40ea-91ed-2f61503d0097\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":0,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":151,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 151, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 15000, \\\"duration_months\\\": -1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":114,\"source_status\":\"user_deleted\",\"source_user_id\":\"8977138782\"}',NULL,NULL,'1794173174','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_115','8977138782','import_8977138782_115','custom','1794075148','ðŸŒ Ú©Ø´ÙˆØ± Ø§Ù†ØªØ®Ø§Ø¨ Ø®ÙˆØ¯Ù…','3100','1','GB','30',NULL,'Imported from bot(7).db; subscription_id=115; source_status=user_deleted','{\"id\":115,\"user_id\":8977138782,\"service_type\":\"custom\",\"volume\":\"1GB\",\"price\":3100,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-07 18:12:28\",\"completed_at\":\"2026-11-07 18:12:29\",\"expires_at\":\"2026-12-07 21:42:28\",\"cancelled_at\":\"2026-11-07 19:26:28\",\"cancelled_by\":8977138782,\"cancellation_reason\":\"user_requested_delete\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_8977138782_1794075148794\",\"xui_sub_id\":\"39014550-862a-4f53-9594-cadafec354b2\",\"xui_inbound_ids\":\"[99, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/39014550-862a-4f53-9594-cadafec354b2\",\"xui_uuid\":\"8aa8a261-af6c-4db3-907e-aea8be87d570\",\"xui_total_bytes\":1073741824,\"xui_used_bytes\":0,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":null,\"service_title_snapshot\":\"ðŸŒ Ú©Ø´ÙˆØ± Ø§Ù†ØªØ®Ø§Ø¨ Ø®ÙˆØ¯Ù…\",\"service_config_snapshot\":\"{\\\"custom\\\": true, \\\"country_ids\\\": [1], \\\"country_names\\\": [\\\"ØªØ±Ú©ÛŒÙ‡ðŸ‡¹ðŸ‡·\\\"], \\\"base_gb_price\\\": 2700, \\\"country_gb_price\\\": 400, \\\"monthly_price\\\": 0, \\\"extra_day_price\\\": 1000, \\\"extra_gb_price\\\": 3100, \\\"inbound_ids\\\": [99, 129], \\\"volume_gb\\\": 1, \\\"months\\\": 1}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":115,\"source_status\":\"user_deleted\",\"source_user_id\":\"8977138782\"}',NULL,NULL,'1796679748','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_116','8977138782','import_8977138782_116','custom','1794075164','ðŸŒ Ú©Ø´ÙˆØ± Ø§Ù†ØªØ®Ø§Ø¨ Ø®ÙˆØ¯Ù…','3100','1','GB','30',NULL,'Imported from bot(7).db; subscription_id=116; source_status=user_deleted','{\"id\":116,\"user_id\":8977138782,\"service_type\":\"custom\",\"volume\":\"1GB\",\"price\":3100,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-07 18:12:44\",\"completed_at\":\"2026-11-07 18:12:45\",\"expires_at\":\"2026-12-07 21:42:44\",\"cancelled_at\":\"2026-11-07 19:26:20\",\"cancelled_by\":8977138782,\"cancellation_reason\":\"user_requested_delete\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_8977138782_1794075164292\",\"xui_sub_id\":\"0827778f-4783-430d-8fd7-9bcb7635e0d5\",\"xui_inbound_ids\":\"[99, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/0827778f-4783-430d-8fd7-9bcb7635e0d5\",\"xui_uuid\":\"affd27b1-a51c-41ba-91af-f4c1833cbfdb\",\"xui_total_bytes\":1073741824,\"xui_used_bytes\":0,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":null,\"service_title_snapshot\":\"ðŸŒ Ú©Ø´ÙˆØ± Ø§Ù†ØªØ®Ø§Ø¨ Ø®ÙˆØ¯Ù…\",\"service_config_snapshot\":\"{\\\"custom\\\": true, \\\"country_ids\\\": [1], \\\"country_names\\\": [\\\"ØªØ±Ú©ÛŒÙ‡ðŸ‡¹ðŸ‡·\\\"], \\\"base_gb_price\\\": 2700, \\\"country_gb_price\\\": 400, \\\"monthly_price\\\": 0, \\\"extra_day_price\\\": 1000, \\\"extra_gb_price\\\": 3100, \\\"inbound_ids\\\": [99, 129], \\\"volume_gb\\\": 1, \\\"months\\\": 1}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":116,\"source_status\":\"user_deleted\",\"source_user_id\":\"8977138782\"}',NULL,NULL,'1796679764','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_117','920038735','import_920038735_117','tunn','1794079153','Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡®ðŸ‡ºðŸ‡¸ðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿','53763','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=117; source_status=user_deleted','{\"id\":117,\"user_id\":920038735,\"service_type\":\"tunn\",\"volume\":\"10G\",\"price\":53763,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-07 19:19:13\",\"completed_at\":\"2026-11-07 19:19:15\",\"expires_at\":\"2026-12-07 22:49:13\",\"cancelled_at\":\"2026-12-09 19:22:33\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_920038735_1794079153791\",\"xui_sub_id\":\"03db4041-0ec4-4ace-848e-dea5e111bcbb\",\"xui_inbound_ids\":\"[99, 106, 108, 120, 126, 128, 129, 131]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/03db4041-0ec4-4ace-848e-dea5e111bcbb\",\"xui_uuid\":\"e3ea3341-52af-4862-ac07-81cd10f36117\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":10206837551,\"low_traffic_notified\":1,\"expiry_notified\":1,\"service_plan_id\":146,\"service_title_snapshot\":\"Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡®ðŸ‡ºðŸ‡¸ðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿\",\"service_config_snapshot\":\"{\\\"service_id\\\": 67, \\\"code\\\": \\\"tunn\\\", \\\"title\\\": \\\"Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡®ðŸ‡ºðŸ‡¸ðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 0, \\\"extra_gb_price\\\": 0, \\\"plan_id\\\": 146, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 53763, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 120, 126, 128, 129, 131]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":117,\"source_status\":\"user_deleted\",\"source_user_id\":\"920038735\"}',NULL,NULL,'1796683753','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_118','8977138782','import_8977138782_118','custom','1794079456','ðŸŒ Ú©Ø´ÙˆØ± Ø§Ù†ØªØ®Ø§Ø¨ Ø®ÙˆØ¯Ù…','3100','1','GB','30',NULL,'Imported from bot(7).db; subscription_id=118; source_status=user_deleted','{\"id\":118,\"user_id\":8977138782,\"service_type\":\"custom\",\"volume\":\"1GB\",\"price\":3100,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-07 19:24:16\",\"completed_at\":\"2026-11-07 19:24:17\",\"expires_at\":\"2026-12-07 22:54:16\",\"cancelled_at\":\"2026-11-07 19:26:11\",\"cancelled_by\":8977138782,\"cancellation_reason\":\"user_requested_delete\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_8977138782_1794079456577\",\"xui_sub_id\":\"240042a7-f30f-407d-856b-79909f44c429\",\"xui_inbound_ids\":\"[99, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/240042a7-f30f-407d-856b-79909f44c429\",\"xui_uuid\":\"6a550a0a-908e-4934-aeb0-09739bbe4bce\",\"xui_total_bytes\":1073741824,\"xui_used_bytes\":0,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":null,\"service_title_snapshot\":\"ðŸŒ Ú©Ø´ÙˆØ± Ø§Ù†ØªØ®Ø§Ø¨ Ø®ÙˆØ¯Ù…\",\"service_config_snapshot\":\"{\\\"custom\\\": true, \\\"country_ids\\\": [1], \\\"country_names\\\": [\\\"ØªØ±Ú©ÛŒÙ‡ðŸ‡¹ðŸ‡·\\\"], \\\"base_gb_price\\\": 2700, \\\"country_gb_price\\\": 400, \\\"monthly_price\\\": 0, \\\"extra_day_price\\\": 1000, \\\"extra_gb_price\\\": 3100, \\\"inbound_ids\\\": [99, 129], \\\"volume_gb\\\": 1, \\\"months\\\": 1}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":118,\"source_status\":\"user_deleted\",\"source_user_id\":\"8977138782\"}',NULL,NULL,'1796684056','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_119','8977138782','import_8977138782_119','custom','1794079834','ðŸŒ Ú©Ø´ÙˆØ± Ø§Ù†ØªØ®Ø§Ø¨ Ø®ÙˆØ¯Ù…','3100','1','GB','30',NULL,'Imported from bot(7).db; subscription_id=119; source_status=user_deleted','{\"id\":119,\"user_id\":8977138782,\"service_type\":\"custom\",\"volume\":\"1GB\",\"price\":3100,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-07 19:30:34\",\"completed_at\":\"2026-11-07 19:30:35\",\"expires_at\":\"2026-12-07 23:00:34\",\"cancelled_at\":\"2026-12-09 19:52:47\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_8977138782_1794079834319\",\"xui_sub_id\":\"7424f6fc-bc75-4977-a767-83ee72ee1d3c\",\"xui_inbound_ids\":\"[99, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/7424f6fc-bc75-4977-a767-83ee72ee1d3c\",\"xui_uuid\":\"8e26add8-df37-4692-9ce8-549c4a468ae3\",\"xui_total_bytes\":1073741824,\"xui_used_bytes\":0,\"low_traffic_notified\":0,\"expiry_notified\":1,\"service_plan_id\":null,\"service_title_snapshot\":\"ðŸŒ Ú©Ø´ÙˆØ± Ø§Ù†ØªØ®Ø§Ø¨ Ø®ÙˆØ¯Ù…\",\"service_config_snapshot\":\"{\\\"custom\\\": true, \\\"country_ids\\\": [1], \\\"country_names\\\": [\\\"ØªØ±Ú©ÛŒÙ‡ðŸ‡¹ðŸ‡·\\\"], \\\"base_gb_price\\\": 2700, \\\"country_gb_price\\\": 400, \\\"monthly_price\\\": 0, \\\"extra_day_price\\\": 1000, \\\"extra_gb_price\\\": 3100, \\\"inbound_ids\\\": [99, 129], \\\"volume_gb\\\": 1, \\\"months\\\": 1}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":119,\"source_status\":\"user_deleted\",\"source_user_id\":\"8977138782\"}',NULL,NULL,'1796684434','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_12','834025990','import_834025990_12','tunnel','1790606977','tunnel','140000','40','GB','30','https://mysite.biastore.ir:2096/sub/2pdsipt3oe4ldun0\n\nvless://8aa24069-d71e-499c-9ef0-09d297cb8630@tun.biastore.ir:8422?encryption=none&fp=chrome&pbk=0AZI6wVI1mvgs0GQBMLPtGIov10XVwJ3nyYF74nU9hA&security=reality&sid=b1&sni=bale.ai&spx=%2F68f45ee19751fc9&type=tcp#Tunnel%F0%9F%87%B9%F0%9F%87%B7-%40IDontCareUKnow%7C42G%F0%9F%87%AB%F0%9F%87%B7\n\nvless://8aa24069-d71e-499c-9ef0-09d297cb8630@tun.biastore.ir:20561?encryption=none&fp=chrome&pbk=hVE29hjg7MXZJlSWq0DYhuK1sGv4RuXTANLDfx_HwBo&security=reality&sid=4b851e&sni=bale.ai&spx=%2F68f45ee19751fc9&type=tcp#Tunnel%F0%9F%87%B3%F0%9F%87%B1-%40IDontCareUKnow%7C42G%F0%9F%87%AB%F0%9F%87%B7\n\nvless://8aa24069-d71e-499c-9ef0-09d297cb8630@tun.biastore.ir:37339?encryption=none&fp=chrome&pbk=ffap22hnBjETYsNR7SnQHvYUYWNZi_dgtnmCPqe9eQ0&security=reality&sid=cd38969f&sni=bale.ai&spx=%2F68f45ee19751fc9&type=tcp#Tunnel%F0%9F%87%A9%F0%9F%87%AA-%40IDontCareUKnow%7C42G%F0%9F%87%AB%F0%9F%87%B7','Imported from bot(7).db; subscription_id=12; source_status=user_deleted','{\"id\":12,\"user_id\":834025990,\"service_type\":\"tunnel\",\"volume\":\"40G\",\"price\":140000,\"duration_months\":1,\"subscription_text\":\"https://mysite.biastore.ir:2096/sub/2pdsipt3oe4ldun0\\n\\nvless://8aa24069-d71e-499c-9ef0-09d297cb8630@tun.biastore.ir:8422?encryption=none&fp=chrome&pbk=0AZI6wVI1mvgs0GQBMLPtGIov10XVwJ3nyYF74nU9hA&security=reality&sid=b1&sni=bale.ai&spx=%2F68f45ee19751fc9&type=tcp#Tunnel%F0%9F%87%B9%F0%9F%87%B7-%40IDontCareUKnow%7C42G%F0%9F%87%AB%F0%9F%87%B7\\n\\nvless://8aa24069-d71e-499c-9ef0-09d297cb8630@tun.biastore.ir:20561?encryption=none&fp=chrome&pbk=hVE29hjg7MXZJlSWq0DYhuK1sGv4RuXTANLDfx_HwBo&security=reality&sid=4b851e&sni=bale.ai&spx=%2F68f45ee19751fc9&type=tcp#Tunnel%F0%9F%87%B3%F0%9F%87%B1-%40IDontCareUKnow%7C42G%F0%9F%87%AB%F0%9F%87%B7\\n\\nvless://8aa24069-d71e-499c-9ef0-09d297cb8630@tun.biastore.ir:37339?encryption=none&fp=chrome&pbk=ffap22hnBjETYsNR7SnQHvYUYWNZi_dgtnmCPqe9eQ0&security=reality&sid=cd38969f&sni=bale.ai&spx=%2F68f45ee19751fc9&type=tcp#Tunnel%F0%9F%87%A9%F0%9F%87%AA-%40IDontCareUKnow%7C42G%F0%9F%87%AB%F0%9F%87%B7\",\"subscription_media_type\":\"photo\",\"subscription_media_id\":\"AgACAgQAAxkBAAIfK2q6uBW-yLEKV_07hTNzFDIqXrd4AAIFEGsb9ajZUeizsNV0GNvZAQADAgADbQADPQQ\",\"status\":\"user_deleted\",\"admin_message_id\":7978,\"created_at\":\"2026-09-28 14:49:37\",\"completed_at\":\"2026-09-28 18:55:17\",\"expires_at\":\"2026-10-28 22:25:17\",\"cancelled_at\":\"2026-11-04 19:22:25\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":7638051893,\"subscription_media_archive_message_id\":7979,\"subscription_media_local_path\":\"/root/bot/v2ray/receipts/subscriptions/subscription_12.jpg\",\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":null,\"xui_sub_id\":null,\"xui_inbound_ids\":null,\"xui_subscription_url\":null,\"xui_uuid\":null,\"xui_total_bytes\":null,\"xui_used_bytes\":null,\"low_traffic_notified\":0,\"expiry_notified\":1,\"service_plan_id\":null,\"service_title_snapshot\":null,\"service_config_snapshot\":null,\"source_database\":\"bot(7).db\",\"source_subscription_id\":12,\"source_status\":\"user_deleted\",\"source_user_id\":\"834025990\"}',NULL,NULL,'1793226317','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_120','8977138782','import_8977138782_120','custom','1794079993','ðŸŒ Ú©Ø´ÙˆØ± Ø§Ù†ØªØ®Ø§Ø¨ Ø®ÙˆØ¯Ù…','3100','1','GB','30',NULL,'Imported from bot(7).db; subscription_id=120; source_status=user_deleted','{\"id\":120,\"user_id\":8977138782,\"service_type\":\"custom\",\"volume\":\"1GB\",\"price\":3100,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-07 19:33:13\",\"completed_at\":\"2026-11-07 19:33:14\",\"expires_at\":\"2026-12-07 23:03:13\",\"cancelled_at\":\"2026-12-09 19:52:48\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_8977138782_1794079993377\",\"xui_sub_id\":\"642262f8-1fdc-41bb-9b71-b6451b783243\",\"xui_inbound_ids\":\"[99, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/642262f8-1fdc-41bb-9b71-b6451b783243\",\"xui_uuid\":\"09ab21a7-b059-42be-bbc2-3b68bb1ab762\",\"xui_total_bytes\":1073741824,\"xui_used_bytes\":0,\"low_traffic_notified\":0,\"expiry_notified\":1,\"service_plan_id\":null,\"service_title_snapshot\":\"ðŸŒ Ú©Ø´ÙˆØ± Ø§Ù†ØªØ®Ø§Ø¨ Ø®ÙˆØ¯Ù…\",\"service_config_snapshot\":\"{\\\"custom\\\": true, \\\"country_ids\\\": [1], \\\"country_names\\\": [\\\"ØªØ±Ú©ÛŒÙ‡ðŸ‡¹ðŸ‡·\\\"], \\\"base_gb_price\\\": 2700, \\\"country_gb_price\\\": 400, \\\"monthly_price\\\": 0, \\\"extra_day_price\\\": 1000, \\\"extra_gb_price\\\": 3100, \\\"inbound_ids\\\": [99, 129], \\\"volume_gb\\\": 1, \\\"months\\\": 1}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":120,\"source_status\":\"user_deleted\",\"source_user_id\":\"8977138782\"}',NULL,NULL,'1796684593','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_121','8981112709','import_8981112709_121','custom','1794084239','ðŸŒ Ú©Ø´ÙˆØ± Ø§Ù†ØªØ®Ø§Ø¨ Ø®ÙˆØ¯Ù…','38400','20','GB','30',NULL,'Imported from bot(7).db; subscription_id=121; source_status=expired','{\"id\":121,\"user_id\":8981112709,\"service_type\":\"custom\",\"volume\":\"20GB\",\"price\":38400,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"expired\",\"admin_message_id\":null,\"created_at\":\"2026-11-07 20:43:59\",\"completed_at\":\"2026-11-07 20:44:00\",\"expires_at\":\"2026-12-08 00:13:59\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_8981112709_1794084239760\",\"xui_sub_id\":\"54d22f19-7c82-4e4d-a919-8f2c2c27c89c\",\"xui_inbound_ids\":\"[131]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/54d22f19-7c82-4e4d-a919-8f2c2c27c89c\",\"xui_uuid\":\"c0450ed5-26f1-4bf6-b836-6b7cb4509638\",\"xui_total_bytes\":21474836480,\"xui_used_bytes\":0,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":null,\"service_title_snapshot\":\"ðŸŒ Ú©Ø´ÙˆØ± Ø§Ù†ØªØ®Ø§Ø¨ Ø®ÙˆØ¯Ù…\",\"service_config_snapshot\":\"{\\\"custom\\\": true, \\\"country_ids\\\": [3], \\\"country_names\\\": [\\\"Ø¢Ù…Ø±ÛŒÚ©Ø§ðŸ—½ðŸ‡ºðŸ‡¸\\\"], \\\"base_gb_price\\\": 2700, \\\"country_gb_price\\\": 500, \\\"monthly_price\\\": 0, \\\"extra_day_price\\\": 1000, \\\"extra_gb_price\\\": 3200, \\\"inbound_ids\\\": [131], \\\"volume_gb\\\": 20, \\\"months\\\": 1}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":121,\"source_status\":\"expired\",\"source_user_id\":\"8981112709\"}',NULL,NULL,'1797488825','[]','end_of_time','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_122','8981112709','import_8981112709_122','custom','1794087623','ðŸŒ Ú©Ø´ÙˆØ± Ø§Ù†ØªØ®Ø§Ø¨ Ø®ÙˆØ¯Ù…','18600','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=122; source_status=expired','{\"id\":122,\"user_id\":8981112709,\"service_type\":\"custom\",\"volume\":\"10GB\",\"price\":18600,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"expired\",\"admin_message_id\":null,\"created_at\":\"2026-11-07 21:40:23\",\"completed_at\":\"2026-11-07 21:40:23\",\"expires_at\":\"2026-12-08 01:10:23\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_8981112709_1794087623215\",\"xui_sub_id\":\"25d4de2d-4499-47bc-97aa-cb76d0a2b6d1\",\"xui_inbound_ids\":\"[120]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/25d4de2d-4499-47bc-97aa-cb76d0a2b6d1\",\"xui_uuid\":\"4ed6002f-9548-4856-adf0-ce7cced69b07\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":3428021530,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":null,\"service_title_snapshot\":\"ðŸŒ Ú©Ø´ÙˆØ± Ø§Ù†ØªØ®Ø§Ø¨ Ø®ÙˆØ¯Ù…\",\"service_config_snapshot\":\"{\\\"custom\\\": true, \\\"country_ids\\\": [8], \\\"country_names\\\": [\\\"ÙÙ†Ù„Ø§Ù†Ø¯ðŸ‡«ðŸ‡®\\\"], \\\"base_gb_price\\\": 2700, \\\"country_gb_price\\\": 400, \\\"monthly_price\\\": 0, \\\"extra_day_price\\\": 1000, \\\"extra_gb_price\\\": 3100, \\\"inbound_ids\\\": [120], \\\"volume_gb\\\": 10, \\\"months\\\": 1}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":122,\"source_status\":\"expired\",\"source_user_id\":\"8981112709\"}',NULL,NULL,'1797488825','[]','end_of_time','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_123','7638051893','import_7638051893_123','wireguard','1794091029','WireGuardðŸ‡¹ðŸ‡·ðŸ‡µðŸ‡±ðŸ‡«ðŸ‡®ðŸ‡©ðŸ‡ªðŸ‡ºðŸ‡¸ðŸ—½','39000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=123; source_status=user_deleted','{\"id\":123,\"user_id\":7638051893,\"service_type\":\"wireguard\",\"volume\":\"10G\",\"price\":39000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-07 22:37:09\",\"completed_at\":\"2026-11-07 22:37:10\",\"expires_at\":\"2026-12-08 02:07:09\",\"cancelled_at\":\"2026-12-09 22:54:03\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7638051893_1794091029545\",\"xui_sub_id\":\"f79dffde-2a83-4229-94b0-9e3f2127c4e8\",\"xui_inbound_ids\":\"[137, 138, 139, 140, 142]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/f79dffde-2a83-4229-94b0-9e3f2127c4e8\",\"xui_uuid\":\"ee4cd811-3fb5-4206-a472-bd57ffc998c5\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":175516131,\"low_traffic_notified\":0,\"expiry_notified\":1,\"service_plan_id\":152,\"service_title_snapshot\":\"WireGuardðŸ‡¹ðŸ‡·ðŸ‡µðŸ‡±ðŸ‡«ðŸ‡®ðŸ‡©ðŸ‡ªðŸ‡ºðŸ‡¸ðŸ—½\",\"service_config_snapshot\":\"{\\\"service_id\\\": 68, \\\"code\\\": \\\"wireguard\\\", \\\"title\\\": \\\"WireGuardðŸ‡¹ðŸ‡·ðŸ‡µðŸ‡±ðŸ‡«ðŸ‡®ðŸ‡©ðŸ‡ªðŸ‡ºðŸ‡¸ðŸ—½\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 0, \\\"extra_gb_price\\\": 0, \\\"plan_id\\\": 152, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 39000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [137, 138, 139, 140, 142]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":123,\"source_status\":\"user_deleted\",\"source_user_id\":\"7638051893\"}',NULL,NULL,'1796695629','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_124','6763078389','import_6763078389_124','wireguard','1794132555','WireGuardðŸ‡¹ðŸ‡·ðŸ‡µðŸ‡±ðŸ‡«ðŸ‡®ðŸ‡©ðŸ‡ªðŸ‡ºðŸ‡¸ðŸ—½','39000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=124; source_status=user_deleted','{\"id\":124,\"user_id\":6763078389,\"service_type\":\"wireguard\",\"volume\":\"10G\",\"price\":39000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-08 10:09:15\",\"completed_at\":\"2026-11-08 10:09:18\",\"expires_at\":\"2026-12-08 13:39:15\",\"cancelled_at\":\"2026-12-10 10:28:47\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_6763078389_1794132555391\",\"xui_sub_id\":\"aa99678b-0bc0-4a97-90f4-02b525e5ee22\",\"xui_inbound_ids\":\"[137, 138, 139, 140, 142]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/aa99678b-0bc0-4a97-90f4-02b525e5ee22\",\"xui_uuid\":\"1f753f78-a021-4eef-aee2-69119d5ece46\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":2697143290,\"low_traffic_notified\":0,\"expiry_notified\":1,\"service_plan_id\":152,\"service_title_snapshot\":\"WireGuardðŸ‡¹ðŸ‡·ðŸ‡µðŸ‡±ðŸ‡«ðŸ‡®ðŸ‡©ðŸ‡ªðŸ‡ºðŸ‡¸ðŸ—½\",\"service_config_snapshot\":\"{\\\"service_id\\\": 68, \\\"code\\\": \\\"wireguard\\\", \\\"title\\\": \\\"WireGuardðŸ‡¹ðŸ‡·ðŸ‡µðŸ‡±ðŸ‡«ðŸ‡®ðŸ‡©ðŸ‡ªðŸ‡ºðŸ‡¸ðŸ—½\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 0, \\\"extra_gb_price\\\": 0, \\\"plan_id\\\": 152, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 39000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [137, 138, 139, 140, 142]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":124,\"source_status\":\"user_deleted\",\"source_user_id\":\"6763078389\"}',NULL,NULL,'1796737155','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_125','8971223780','import_8971223780_125','test','1794144429','ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª','0','100','MB','-30',NULL,'Imported from bot(7).db; subscription_id=125; source_status=user_deleted','{\"id\":125,\"user_id\":8971223780,\"service_type\":\"test\",\"volume\":\"100 MB\",\"price\":0,\"duration_months\":-1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-08 13:27:09\",\"completed_at\":\"2026-11-08 13:27:09\",\"expires_at\":\"2026-11-09 16:57:07\",\"cancelled_at\":\"2026-11-11 13:53:36\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"test-8971223780-1794144427988\",\"xui_sub_id\":\"6b029483-aad9-4b4e-b328-2764cde37f5a\",\"xui_inbound_ids\":\"[99, 106, 108, 120, 126, 128, 129, 131, 136]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/6b029483-aad9-4b4e-b328-2764cde37f5a\",\"xui_uuid\":\"f1374c66-f033-4cb2-81d6-d873a819fef6\",\"xui_total_bytes\":104857600,\"xui_used_bytes\":0,\"low_traffic_notified\":0,\"expiry_notified\":1,\"service_plan_id\":null,\"service_title_snapshot\":\"ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª\",\"service_config_snapshot\":\"{\\\"test\\\": true, \\\"volume_mb\\\": 100, \\\"days\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 120, 126, 128, 129, 131, 136]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":125,\"source_status\":\"user_deleted\",\"source_user_id\":\"8971223780\"}',NULL,NULL,'1794243427','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_126','8981112709','import_8981112709_126','custom','1794163323','ðŸŒ Ú©Ø´ÙˆØ± Ø§Ù†ØªØ®Ø§Ø¨ Ø®ÙˆØ¯Ù…','3720','2','GB','30',NULL,'Imported from bot(7).db; subscription_id=126; source_status=expired','{\"id\":126,\"user_id\":8981112709,\"service_type\":\"custom\",\"volume\":\"2GB\",\"price\":3720,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"expired\",\"admin_message_id\":null,\"created_at\":\"2026-11-08 18:42:03\",\"completed_at\":\"2026-11-08 18:42:04\",\"expires_at\":\"2026-12-08 22:12:03\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_8981112709_1794163323497\",\"xui_sub_id\":\"e1116d89-3127-44b9-a08c-51cc31e6993a\",\"xui_inbound_ids\":\"[106]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/e1116d89-3127-44b9-a08c-51cc31e6993a\",\"xui_uuid\":\"3d1c16f8-58e6-4b4b-a911-443ce3bb087e\",\"xui_total_bytes\":2147483648,\"xui_used_bytes\":1259470355,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":null,\"service_title_snapshot\":\"ðŸŒ Ú©Ø´ÙˆØ± Ø§Ù†ØªØ®Ø§Ø¨ Ø®ÙˆØ¯Ù…\",\"service_config_snapshot\":\"{\\\"custom\\\": true, \\\"country_ids\\\": [2], \\\"country_names\\\": [\\\"Ø¢Ù„Ù…Ø§Ù†ðŸ‡©ðŸ‡ª\\\"], \\\"base_gb_price\\\": 2700, \\\"country_gb_price\\\": 400, \\\"monthly_price\\\": 0, \\\"extra_day_price\\\": 1000, \\\"extra_gb_price\\\": 3100, \\\"inbound_ids\\\": [106], \\\"volume_gb\\\": 2, \\\"months\\\": 1}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":126,\"source_status\":\"expired\",\"source_user_id\":\"8981112709\"}',NULL,NULL,'1797488825','[]','end_of_time','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_127','8981112709','import_8981112709_127','custom','1794163326','ðŸŒ Ú©Ø´ÙˆØ± Ø§Ù†ØªØ®Ø§Ø¨ Ø®ÙˆØ¯Ù…','6200','2','GB','30',NULL,'Imported from bot(7).db; subscription_id=127; source_status=expired','{\"id\":127,\"user_id\":8981112709,\"service_type\":\"custom\",\"volume\":\"2GB\",\"price\":6200,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"expired\",\"admin_message_id\":null,\"created_at\":\"2026-11-08 18:42:06\",\"completed_at\":\"2026-11-08 18:42:09\",\"expires_at\":\"2026-12-08 22:12:06\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_8981112709_1794163326327\",\"xui_sub_id\":\"f97e67b8-2304-46dc-8ab4-bcf1fd120a2e\",\"xui_inbound_ids\":\"[106]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/f97e67b8-2304-46dc-8ab4-bcf1fd120a2e\",\"xui_uuid\":\"2059c103-b056-4202-af4d-206675a90318\",\"xui_total_bytes\":2147483648,\"xui_used_bytes\":2152518448,\"low_traffic_notified\":1,\"expiry_notified\":0,\"service_plan_id\":null,\"service_title_snapshot\":\"ðŸŒ Ú©Ø´ÙˆØ± Ø§Ù†ØªØ®Ø§Ø¨ Ø®ÙˆØ¯Ù…\",\"service_config_snapshot\":\"{\\\"custom\\\": true, \\\"country_ids\\\": [2], \\\"country_names\\\": [\\\"Ø¢Ù„Ù…Ø§Ù†ðŸ‡©ðŸ‡ª\\\"], \\\"base_gb_price\\\": 2700, \\\"country_gb_price\\\": 400, \\\"monthly_price\\\": 0, \\\"extra_day_price\\\": 1000, \\\"extra_gb_price\\\": 3100, \\\"inbound_ids\\\": [106], \\\"volume_gb\\\": 2, \\\"months\\\": 1}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":127,\"source_status\":\"expired\",\"source_user_id\":\"8981112709\"}',NULL,NULL,'1797488825','[]','end_of_time','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_128','8981112709','import_8981112709_128','tunn','1794239785','Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡®ðŸ‡ºðŸ‡¸ðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µ','73548','20','GB','30',NULL,'Imported from bot(7).db; subscription_id=128; source_status=expired','{\"id\":128,\"user_id\":8981112709,\"service_type\":\"tunn\",\"volume\":\"20G\",\"price\":73548,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"expired\",\"admin_message_id\":null,\"created_at\":\"2026-11-09 15:56:25\",\"completed_at\":\"2026-11-09 15:56:28\",\"expires_at\":\"2026-12-09 19:26:25\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_8981112709_1794239785286\",\"xui_sub_id\":\"edb92728-fd9e-41db-8fe6-547c6ade88f6\",\"xui_inbound_ids\":\"[99, 106, 108, 120, 126, 128, 129, 131, 143]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/edb92728-fd9e-41db-8fe6-547c6ade88f6\",\"xui_uuid\":\"2d5c58f4-ebaa-40fb-9294-10112d5c0212\",\"xui_total_bytes\":21474836480,\"xui_used_bytes\":19320490042,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":147,\"service_title_snapshot\":\"Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡®ðŸ‡ºðŸ‡¸ðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µ\",\"service_config_snapshot\":\"{\\\"service_id\\\": 67, \\\"code\\\": \\\"tunn\\\", \\\"title\\\": \\\"Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡®ðŸ‡ºðŸ‡¸ðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µ\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 0, \\\"extra_gb_price\\\": 0, \\\"plan_id\\\": 147, \\\"volume\\\": \\\"20G\\\", \\\"price\\\": 73548, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 120, 126, 128, 129, 131, 143]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":128,\"source_status\":\"expired\",\"source_user_id\":\"8981112709\"}',NULL,NULL,'1797488825','[]','end_of_time','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_129','8971223780','import_8971223780_129','wireguard','1794253756','WireGuardðŸ‡¹ðŸ‡·ðŸ‡µðŸ‡±ðŸ‡«ðŸ‡®ðŸ‡©ðŸ‡ªðŸ‡ºðŸ‡¸ðŸ—½','100750','40','GB','30',NULL,'Imported from bot(7).db; subscription_id=129; source_status=user_deleted','{\"id\":129,\"user_id\":8971223780,\"service_type\":\"wireguard\",\"volume\":\"40G\",\"price\":100750,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-09 19:49:16\",\"completed_at\":\"2026-11-09 19:49:18\",\"expires_at\":\"2026-12-09 23:19:16\",\"cancelled_at\":\"2026-12-11 20:13:36\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_8971223780_1794253756303\",\"xui_sub_id\":\"03c4981f-0ed3-446a-b1ec-94422b2c42d9\",\"xui_inbound_ids\":\"[137, 138, 139, 140, 142]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/03c4981f-0ed3-446a-b1ec-94422b2c42d9\",\"xui_uuid\":\"17d93d2f-ab7b-42da-9de5-46e8ed4d97eb\",\"xui_total_bytes\":42949672960,\"xui_used_bytes\":4270223403,\"low_traffic_notified\":0,\"expiry_notified\":1,\"service_plan_id\":155,\"service_title_snapshot\":\"WireGuardðŸ‡¹ðŸ‡·ðŸ‡µðŸ‡±ðŸ‡«ðŸ‡®ðŸ‡©ðŸ‡ªðŸ‡ºðŸ‡¸ðŸ—½\",\"service_config_snapshot\":\"{\\\"service_id\\\": 68, \\\"code\\\": \\\"wireguard\\\", \\\"title\\\": \\\"WireGuardðŸ‡¹ðŸ‡·ðŸ‡µðŸ‡±ðŸ‡«ðŸ‡®ðŸ‡©ðŸ‡ªðŸ‡ºðŸ‡¸ðŸ—½\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 0, \\\"extra_gb_price\\\": 0, \\\"plan_id\\\": 155, \\\"volume\\\": \\\"40G\\\", \\\"price\\\": 100750, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [137, 138, 139, 140, 142]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":129,\"source_status\":\"user_deleted\",\"source_user_id\":\"8971223780\"}',NULL,NULL,'1796858356','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_13','7861656775','import_7861656775_13','usaa','1790691181','usaa','50000','10','GB','30','https://mysite.biastore.ir:2096/sub/4cgpj816ha5abgpl','Imported from bot(7).db; subscription_id=13; source_status=user_deleted','{\"id\":13,\"user_id\":7861656775,\"service_type\":\"usaa\",\"volume\":\"10G\",\"price\":50000,\"duration_months\":1,\"subscription_text\":\"https://mysite.biastore.ir:2096/sub/4cgpj816ha5abgpl\",\"subscription_media_type\":\"photo\",\"subscription_media_id\":\"AgACAgQAAxkBAAIfR2q7yI-SmIYp-34eyU3CenWcoA_vAAIaD2sb2hLgUcEFIM90vA7ZAQADAgADbQADPQQ\",\"status\":\"user_deleted\",\"admin_message_id\":8004,\"created_at\":\"2026-09-29 14:13:01\",\"completed_at\":\"2026-09-29 14:17:52\",\"expires_at\":\"2026-10-29 17:47:52\",\"cancelled_at\":\"2026-11-05 14:35:09\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":7638051893,\"subscription_media_archive_message_id\":8007,\"subscription_media_local_path\":\"/root/bot/v2ray/receipts/subscriptions/subscription_13.jpg\",\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":null,\"xui_sub_id\":\"4cgpj816ha5abgpl\",\"xui_inbound_ids\":null,\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/4cgpj816ha5abgpl\",\"xui_uuid\":\"b6cb9284-3904-482d-963b-25790fd55f4f\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":null,\"low_traffic_notified\":0,\"expiry_notified\":1,\"service_plan_id\":null,\"service_title_snapshot\":null,\"service_config_snapshot\":null,\"source_database\":\"bot(7).db\",\"source_subscription_id\":13,\"source_status\":\"user_deleted\",\"source_user_id\":\"7861656775\"}',NULL,NULL,'1793296072','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_130','5026048629','import_5026048629_130','test','1794306282','ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª','0','100','MB','-30',NULL,'Imported from bot(7).db; subscription_id=130; source_status=user_deleted','{\"id\":130,\"user_id\":5026048629,\"service_type\":\"test\",\"volume\":\"100 MB\",\"price\":0,\"duration_months\":-1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-10 10:24:42\",\"completed_at\":\"2026-11-10 10:24:42\",\"expires_at\":\"2026-11-11 13:54:40\",\"cancelled_at\":\"2026-11-13 10:30:52\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"test-5026048629-1794306280425\",\"xui_sub_id\":\"80671a1b-c70d-4ad3-8c7d-736ab11c668d\",\"xui_inbound_ids\":\"[99, 106, 108, 120, 126, 128, 129, 131, 136]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/80671a1b-c70d-4ad3-8c7d-736ab11c668d\",\"xui_uuid\":\"2c5ecfdf-512f-4700-94ee-ffb21c089bda\",\"xui_total_bytes\":104857600,\"xui_used_bytes\":0,\"low_traffic_notified\":0,\"expiry_notified\":1,\"service_plan_id\":null,\"service_title_snapshot\":\"ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª\",\"service_config_snapshot\":\"{\\\"test\\\": true, \\\"volume_mb\\\": 100, \\\"days\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 120, 126, 128, 129, 131, 136]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":130,\"source_status\":\"user_deleted\",\"source_user_id\":\"5026048629\"}',NULL,NULL,'1794405280','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_131','7454298861','import_7454298861_131','custom','1794306318','ðŸŒ Ú©Ø´ÙˆØ± Ø§Ù†ØªØ®Ø§Ø¨ Ø®ÙˆØ¯Ù…','39000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=131; source_status=completed','{\"id\":131,\"user_id\":7454298861,\"service_type\":\"custom\",\"volume\":\"10GB\",\"price\":39000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-11-10 10:25:18\",\"completed_at\":\"2026-11-10 10:25:20\",\"expires_at\":\"2026-12-20 13:59:53\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":1,\"last_renewed_at\":\"2026-12-10 10:29:54\",\"last_renewal_price\":10000,\"xui_email\":\"tg_7454298861_1794306318900\",\"xui_sub_id\":\"98f66217-6a2a-4a02-b0e1-82f303fd1d05\",\"xui_inbound_ids\":\"[106, 99, 129, 120]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/98f66217-6a2a-4a02-b0e1-82f303fd1d05\",\"xui_uuid\":\"e7370cd6-295c-4f79-8b5d-79f497d15d8c\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":5352872939,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":null,\"service_title_snapshot\":\"ðŸŒ Ú©Ø´ÙˆØ± Ø§Ù†ØªØ®Ø§Ø¨ Ø®ÙˆØ¯Ù…\",\"service_config_snapshot\":\"{\\\"custom\\\": true, \\\"country_ids\\\": [2, 1, 8], \\\"country_names\\\": [\\\"ØªØ±Ú©ÛŒÙ‡ðŸ‡¹ðŸ‡·\\\", \\\"Ø¢Ù„Ù…Ø§Ù†ðŸ‡©ðŸ‡ª\\\", \\\"ÙÙ†Ù„Ø§Ù†Ø¯ðŸ‡«ðŸ‡®\\\"], \\\"base_gb_price\\\": 2700, \\\"country_gb_price\\\": 1200, \\\"monthly_price\\\": 0, \\\"extra_day_price\\\": 1000, \\\"extra_gb_price\\\": 3900, \\\"inbound_ids\\\": [106, 99, 129, 120], \\\"volume_gb\\\": 10, \\\"months\\\": 1}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":131,\"source_status\":\"completed\",\"source_user_id\":\"7454298861\"}',NULL,NULL,'1797775193','[]','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_132','7861656775','import_7861656775_132','tun','1794306409','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','39000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=132; source_status=user_deleted','{\"id\":132,\"user_id\":7861656775,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":39000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-10 10:26:49\",\"completed_at\":\"2026-11-10 10:26:50\",\"expires_at\":null,\"cancelled_at\":\"2026-12-11 19:56:33\",\"cancelled_by\":7861656775,\"cancellation_reason\":\"user_requested_delete\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7861656775_1794306409579\",\"xui_sub_id\":\"d04a29d9-e72c-477e-9cc5-771831ea6496\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/d04a29d9-e72c-477e-9cc5-771831ea6496\",\"xui_uuid\":\"e96c4757-38d4-498b-9ced-987c9df05549\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":0,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 39000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":132,\"source_status\":\"user_deleted\",\"source_user_id\":\"7861656775\"}',NULL,NULL,'0','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_133','8598256784','import_8598256784_133','test','1794311190','ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª','0','100','MB','-30',NULL,'Imported from bot(7).db; subscription_id=133; source_status=user_deleted','{\"id\":133,\"user_id\":8598256784,\"service_type\":\"test\",\"volume\":\"100 MB\",\"price\":0,\"duration_months\":-1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-10 11:46:30\",\"completed_at\":\"2026-11-10 11:46:30\",\"expires_at\":\"2026-11-11 15:16:23\",\"cancelled_at\":\"2026-11-13 12:01:57\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"test-8598256784-1794311183072\",\"xui_sub_id\":\"21c1bdc4-2d87-4026-8f49-474716ad05cc\",\"xui_inbound_ids\":\"[99, 106, 108, 120, 126, 128, 129, 131, 136]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/21c1bdc4-2d87-4026-8f49-474716ad05cc\",\"xui_uuid\":\"15cacacb-27e2-4269-b9e3-7fe00b594ca2\",\"xui_total_bytes\":104857600,\"xui_used_bytes\":105901803,\"low_traffic_notified\":1,\"expiry_notified\":1,\"service_plan_id\":null,\"service_title_snapshot\":\"ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª\",\"service_config_snapshot\":\"{\\\"test\\\": true, \\\"volume_mb\\\": 100, \\\"days\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 120, 126, 128, 129, 131, 136]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":133,\"source_status\":\"user_deleted\",\"source_user_id\":\"8598256784\"}',NULL,NULL,'1794410183','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_134','8598256784','import_8598256784_134','tunn','1794320770','Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡®ðŸ‡ºðŸ‡¸ðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µ','300000','50','GB','30',NULL,'Imported from bot(7).db; subscription_id=134; source_status=completed','{\"id\":134,\"user_id\":8598256784,\"service_type\":\"tunn\",\"volume\":\"50G\",\"price\":300000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-11-10 14:26:10\",\"completed_at\":\"2026-11-10 14:26:11\",\"expires_at\":\"2027-01-09 19:32:58\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":1,\"last_renewed_at\":\"2026-12-10 16:03:03\",\"last_renewal_price\":225000,\"xui_email\":\"tg_8598256784_1794320770241\",\"xui_sub_id\":\"1f723101-029a-4a11-b0ed-2d5bbd68ef84\",\"xui_inbound_ids\":\"[99, 106, 108, 120, 126, 128, 129, 131, 143]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/1f723101-029a-4a11-b0ed-2d5bbd68ef84\",\"xui_uuid\":\"756d56d8-4258-4f39-b944-d00173d6a1be\",\"xui_total_bytes\":53687091200,\"xui_used_bytes\":11433664178,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":150,\"service_title_snapshot\":\"Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡®ðŸ‡ºðŸ‡¸ðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µ\",\"service_config_snapshot\":\"{\\\"service_id\\\": 67, \\\"code\\\": \\\"tunn\\\", \\\"title\\\": \\\"Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡®ðŸ‡ºðŸ‡¸ðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µ\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 0, \\\"extra_gb_price\\\": 0, \\\"plan_id\\\": 150, \\\"volume\\\": \\\"50G\\\", \\\"price\\\": 300000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 120, 126, 128, 129, 131, 143]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":134,\"source_status\":\"completed\",\"source_user_id\":\"8598256784\"}',NULL,NULL,'1799523178','[]','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_135','8971223780','import_8971223780_135','wireguard','1794321117','WireGuardðŸ‡¹ðŸ‡·ðŸ‡µðŸ‡±ðŸ‡«ðŸ‡®ðŸ‡©ðŸ‡ªðŸ‡ºðŸ‡¸ðŸ—½','126750','50','GB','30',NULL,'Imported from bot(7).db; subscription_id=135; source_status=user_deleted','{\"id\":135,\"user_id\":8971223780,\"service_type\":\"wireguard\",\"volume\":\"50G\",\"price\":126750,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-10 14:31:57\",\"completed_at\":\"2026-11-10 14:31:58\",\"expires_at\":\"2026-12-10 18:01:57\",\"cancelled_at\":\"2026-12-12 14:50:26\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_8971223780_1794321117557\",\"xui_sub_id\":\"8e59c416-f8b0-49f5-a10f-56c73d061b44\",\"xui_inbound_ids\":\"[137, 138, 139, 140, 142]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/8e59c416-f8b0-49f5-a10f-56c73d061b44\",\"xui_uuid\":null,\"xui_total_bytes\":53687091200,\"xui_used_bytes\":6104485171,\"low_traffic_notified\":0,\"expiry_notified\":1,\"service_plan_id\":156,\"service_title_snapshot\":\"WireGuardðŸ‡¹ðŸ‡·ðŸ‡µðŸ‡±ðŸ‡«ðŸ‡®ðŸ‡©ðŸ‡ªðŸ‡ºðŸ‡¸ðŸ—½\",\"service_config_snapshot\":\"{\\\"service_id\\\": 68, \\\"code\\\": \\\"wireguard\\\", \\\"title\\\": \\\"WireGuardðŸ‡¹ðŸ‡·ðŸ‡µðŸ‡±ðŸ‡«ðŸ‡®ðŸ‡©ðŸ‡ªðŸ‡ºðŸ‡¸ðŸ—½\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 0, \\\"extra_gb_price\\\": 0, \\\"plan_id\\\": 156, \\\"volume\\\": \\\"50G\\\", \\\"price\\\": 126750, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [137, 138, 139, 140, 142]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":135,\"source_status\":\"user_deleted\",\"source_user_id\":\"8971223780\"}',NULL,NULL,'1796925717','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_136','8971223780','import_8971223780_136','wireguard','1794321812','WireGuardðŸ‡¹ðŸ‡·ðŸ‡µðŸ‡±ðŸ‡«ðŸ‡®ðŸ‡©ðŸ‡ªðŸ‡ºðŸ‡¸ðŸ—½','126750','50','GB','30',NULL,'Imported from bot(7).db; subscription_id=136; source_status=user_deleted','{\"id\":136,\"user_id\":8971223780,\"service_type\":\"wireguard\",\"volume\":\"50G\",\"price\":126750,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-10 14:43:32\",\"completed_at\":\"2026-11-10 14:43:33\",\"expires_at\":\"2026-12-10 18:13:32\",\"cancelled_at\":\"2026-12-12 14:50:28\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_8971223780_1794321812519\",\"xui_sub_id\":\"d52c1ff6-93e5-43bc-a049-5940b45020d8\",\"xui_inbound_ids\":\"[137, 138, 139, 140, 142]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/d52c1ff6-93e5-43bc-a049-5940b45020d8\",\"xui_uuid\":null,\"xui_total_bytes\":53687091200,\"xui_used_bytes\":25968876879,\"low_traffic_notified\":0,\"expiry_notified\":1,\"service_plan_id\":156,\"service_title_snapshot\":\"WireGuardðŸ‡¹ðŸ‡·ðŸ‡µðŸ‡±ðŸ‡«ðŸ‡®ðŸ‡©ðŸ‡ªðŸ‡ºðŸ‡¸ðŸ—½\",\"service_config_snapshot\":\"{\\\"service_id\\\": 68, \\\"code\\\": \\\"wireguard\\\", \\\"title\\\": \\\"WireGuardðŸ‡¹ðŸ‡·ðŸ‡µðŸ‡±ðŸ‡«ðŸ‡®ðŸ‡©ðŸ‡ªðŸ‡ºðŸ‡¸ðŸ—½\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 0, \\\"extra_gb_price\\\": 0, \\\"plan_id\\\": 156, \\\"volume\\\": \\\"50G\\\", \\\"price\\\": 126750, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [137, 138, 139, 140, 142]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":136,\"source_status\":\"user_deleted\",\"source_user_id\":\"8971223780\"}',NULL,NULL,'1796926412','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_137','8971223780','import_8971223780_137','wireguard','1794330287','WireGuardðŸ‡¹ðŸ‡·ðŸ‡µðŸ‡±ðŸ‡«ðŸ‡®ðŸ‡©ðŸ‡ªðŸ‡ºðŸ‡¸ðŸ—½','25350','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=137; source_status=user_deleted','{\"id\":137,\"user_id\":8971223780,\"service_type\":\"wireguard\",\"volume\":\"10G\",\"price\":25350,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-10 17:04:47\",\"completed_at\":\"2026-11-10 17:04:54\",\"expires_at\":\"2026-12-10 20:34:47\",\"cancelled_at\":\"2026-12-12 17:21:22\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_8971223780_1794330287973\",\"xui_sub_id\":\"d59218be-562b-44c5-a34d-a25a31c433a2\",\"xui_inbound_ids\":\"[137, 138, 139, 140, 142]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/d59218be-562b-44c5-a34d-a25a31c433a2\",\"xui_uuid\":null,\"xui_total_bytes\":10737418240,\"xui_used_bytes\":2491519557,\"low_traffic_notified\":0,\"expiry_notified\":1,\"service_plan_id\":152,\"service_title_snapshot\":\"WireGuardðŸ‡¹ðŸ‡·ðŸ‡µðŸ‡±ðŸ‡«ðŸ‡®ðŸ‡©ðŸ‡ªðŸ‡ºðŸ‡¸ðŸ—½\",\"service_config_snapshot\":\"{\\\"service_id\\\": 68, \\\"code\\\": \\\"wireguard\\\", \\\"title\\\": \\\"WireGuardðŸ‡¹ðŸ‡·ðŸ‡µðŸ‡±ðŸ‡«ðŸ‡®ðŸ‡©ðŸ‡ªðŸ‡ºðŸ‡¸ðŸ—½\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 0, \\\"extra_gb_price\\\": 0, \\\"plan_id\\\": 152, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 25350, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [137, 138, 139, 140, 142]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":137,\"source_status\":\"user_deleted\",\"source_user_id\":\"8971223780\"}',NULL,NULL,'1796934887','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_138','6047942109','import_6047942109_138','test','1794358477','ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª','0','100','MB','-30',NULL,'Imported from bot(7).db; subscription_id=138; source_status=user_deleted','{\"id\":138,\"user_id\":6047942109,\"service_type\":\"test\",\"volume\":\"100 MB\",\"price\":0,\"duration_months\":-1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-11 00:54:37\",\"completed_at\":\"2026-11-11 00:54:37\",\"expires_at\":\"2026-11-12 04:24:36\",\"cancelled_at\":\"2026-11-14 01:17:06\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"test-6047942109-1794358476416\",\"xui_sub_id\":\"18575be3-9214-4a37-b5cd-21632807ba3b\",\"xui_inbound_ids\":\"[99, 106, 108, 120, 126, 128, 129, 131, 136]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/18575be3-9214-4a37-b5cd-21632807ba3b\",\"xui_uuid\":\"79e5f22c-1d4f-474a-b962-7b461758b5c2\",\"xui_total_bytes\":104857600,\"xui_used_bytes\":106074458,\"low_traffic_notified\":1,\"expiry_notified\":1,\"service_plan_id\":null,\"service_title_snapshot\":\"ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª\",\"service_config_snapshot\":\"{\\\"test\\\": true, \\\"volume_mb\\\": 100, \\\"days\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 120, 126, 128, 129, 131, 136]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":138,\"source_status\":\"user_deleted\",\"source_user_id\":\"6047942109\"}',NULL,NULL,'1794457476','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_139','7524171345','import_7524171345_139','tunn','1794378003','Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡®ðŸ‡ºðŸ‡¸ðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µ','65000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=139; source_status=user_deleted','{\"id\":139,\"user_id\":7524171345,\"service_type\":\"tunn\",\"volume\":\"10G\",\"price\":65000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-11 06:20:03\",\"completed_at\":\"2026-11-11 06:20:08\",\"expires_at\":\"2026-12-11 09:50:04\",\"cancelled_at\":\"2026-12-13 06:25:35\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7524171345_1794378003446\",\"xui_sub_id\":\"1849f150-1517-4411-a28d-f5328599484b\",\"xui_inbound_ids\":\"[99, 106, 108, 120, 126, 128, 129, 131, 143]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/1849f150-1517-4411-a28d-f5328599484b\",\"xui_uuid\":\"3189e496-120c-4347-9404-6ae8b0042e72\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":10739633575,\"low_traffic_notified\":1,\"expiry_notified\":1,\"service_plan_id\":146,\"service_title_snapshot\":\"Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡®ðŸ‡ºðŸ‡¸ðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µ\",\"service_config_snapshot\":\"{\\\"service_id\\\": 67, \\\"code\\\": \\\"tunn\\\", \\\"title\\\": \\\"Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡®ðŸ‡ºðŸ‡¸ðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µ\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 0, \\\"extra_gb_price\\\": 0, \\\"plan_id\\\": 146, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 65000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 120, 126, 128, 129, 131, 143]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":139,\"source_status\":\"user_deleted\",\"source_user_id\":\"7524171345\"}',NULL,NULL,'1796982604','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_14','7524171345','import_7524171345_14','usaa','1790908294','usaa','50000','10','GB','30','https://mysite.biastore.ir:2096/sub/2i0nb1fiigrpheqj\n\n\'vless://8aad74ec-6a65-4cd8-835e-3ecc16bbaa89@tun.biastore.ir:8422?encryption=none&fp=chrome&pbk=0AZI6wVI1mvgs0GQBMLPtGIov10XVwJ3nyYF74nU9hA&security=reality&sid=3b932d072b&sni=bale.ai&spx=%2Fbb9822613b54de0&type=tcp#Tunnel%F0%9F%87%B9%F0%9F%87%B7-\nvless://8aad74ec-6a65-4cd8-835e-3ecc16bbaa89@uaa.biastore.ir:52482?alpn=h2%2Chttp%2F1.1&encryption=none&fp=chrome&security=tls&sni=blog.biastore.ir&type=tcp#USA%20Tunnel%20%F0%9F%87%BA%F0%9F%87%B8-\nvless://8aad74ec-6a65-4cd8-835e-3ecc16bbaa89@tun.biastore.ir:37339?encryption=none&fp=chrome&pbk=ffap22hnBjETYsNR7SnQHvYUYWNZi_dgtnmCPqe9eQ0&security=reality&sid=17e803&sni=bale.ai&spx=%2Fbb9822613b54de0&type=tcp#Tunnel%F0%9F%87%A9%F0%9F%87%AA-\'','Imported from bot(7).db; subscription_id=14; source_status=user_deleted','{\"id\":14,\"user_id\":7524171345,\"service_type\":\"usaa\",\"volume\":\"10G\",\"price\":50000,\"duration_months\":1,\"subscription_text\":\"https://mysite.biastore.ir:2096/sub/2i0nb1fiigrpheqj\\n\\n\'vless://8aad74ec-6a65-4cd8-835e-3ecc16bbaa89@tun.biastore.ir:8422?encryption=none&fp=chrome&pbk=0AZI6wVI1mvgs0GQBMLPtGIov10XVwJ3nyYF74nU9hA&security=reality&sid=3b932d072b&sni=bale.ai&spx=%2Fbb9822613b54de0&type=tcp#Tunnel%F0%9F%87%B9%F0%9F%87%B7-\\nvless://8aad74ec-6a65-4cd8-835e-3ecc16bbaa89@uaa.biastore.ir:52482?alpn=h2%2Chttp%2F1.1&encryption=none&fp=chrome&security=tls&sni=blog.biastore.ir&type=tcp#USA%20Tunnel%20%F0%9F%87%BA%F0%9F%87%B8-\\nvless://8aad74ec-6a65-4cd8-835e-3ecc16bbaa89@tun.biastore.ir:37339?encryption=none&fp=chrome&pbk=ffap22hnBjETYsNR7SnQHvYUYWNZi_dgtnmCPqe9eQ0&security=reality&sid=17e803&sni=bale.ai&spx=%2Fbb9822613b54de0&type=tcp#Tunnel%F0%9F%87%A9%F0%9F%87%AA-\'\",\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":8073,\"created_at\":\"2026-10-02 02:31:34\",\"completed_at\":\"2026-10-02 02:47:38\",\"expires_at\":\"2026-11-01 06:17:38\",\"cancelled_at\":\"2026-11-07 08:31:30\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":null,\"xui_sub_id\":\"2i0nb1fiigrpheqj\",\"xui_inbound_ids\":null,\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/2i0nb1fiigrpheqj\",\"xui_uuid\":\"8aad74ec-6a65-4cd8-835e-3ecc16bbaa89\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":null,\"low_traffic_notified\":0,\"expiry_notified\":1,\"service_plan_id\":null,\"service_title_snapshot\":null,\"service_config_snapshot\":null,\"source_database\":\"bot(7).db\",\"source_subscription_id\":14,\"source_status\":\"user_deleted\",\"source_user_id\":\"7524171345\"}',NULL,NULL,'1793513858','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_140','235887912','import_235887912_140','tun','1794393916','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','39000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=140; source_status=user_deleted','{\"id\":140,\"user_id\":235887912,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":39000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-11 10:45:16\",\"completed_at\":\"2026-11-11 10:45:21\",\"expires_at\":\"2026-12-11 14:15:16\",\"cancelled_at\":\"2026-12-13 10:56:57\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_235887912_1794393916262\",\"xui_sub_id\":\"767cbc99-2429-4e5e-9bc1-cece6213325f\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/767cbc99-2429-4e5e-9bc1-cece6213325f\",\"xui_uuid\":\"8cb718ba-7def-4bce-a052-addab1e5229c\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":10737537878,\"low_traffic_notified\":1,\"expiry_notified\":1,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 39000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":140,\"source_status\":\"user_deleted\",\"source_user_id\":\"235887912\"}',NULL,NULL,'1796998516','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_141','7861656775','import_7861656775_141','tun','1794425847','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','39000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=141; source_status=user_deleted','{\"id\":141,\"user_id\":7861656775,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":39000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-11 19:37:27\",\"completed_at\":\"2026-11-11 19:37:28\",\"expires_at\":\"2026-12-11 23:07:27\",\"cancelled_at\":\"2026-12-11 19:56:54\",\"cancelled_by\":7861656775,\"cancellation_reason\":\"user_requested_delete\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7861656775_1794425847025\",\"xui_sub_id\":\"a73b042a-1854-413f-b1bf-13bcba94fe85\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/a73b042a-1854-413f-b1bf-13bcba94fe85\",\"xui_uuid\":\"63dc12e4-3681-461f-974b-9c02d85e3826\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":10738933332,\"low_traffic_notified\":1,\"expiry_notified\":1,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 39000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":141,\"source_status\":\"user_deleted\",\"source_user_id\":\"7861656775\"}',NULL,NULL,'1797030447','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_142','7861656775','import_7861656775_142','tun','1794428619','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','78000','20','GB','30',NULL,'Imported from bot(7).db; subscription_id=142; source_status=user_deleted','{\"id\":142,\"user_id\":7861656775,\"service_type\":\"tun\",\"volume\":\"20G\",\"price\":78000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-11 20:23:39\",\"completed_at\":\"2026-11-11 20:23:44\",\"expires_at\":\"2026-12-11 23:53:39\",\"cancelled_at\":\"2026-12-11 19:57:06\",\"cancelled_by\":7861656775,\"cancellation_reason\":\"user_requested_delete\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7861656775_1794428619289\",\"xui_sub_id\":\"b62e25e6-c8a0-4a6d-82f2-25154124af15\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/b62e25e6-c8a0-4a6d-82f2-25154124af15\",\"xui_uuid\":\"2b9a3889-15a4-4823-be70-975fefdda46a\",\"xui_total_bytes\":21474836480,\"xui_used_bytes\":21475498530,\"low_traffic_notified\":1,\"expiry_notified\":0,\"service_plan_id\":104,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 104, \\\"volume\\\": \\\"20G\\\", \\\"price\\\": 78000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":142,\"source_status\":\"user_deleted\",\"source_user_id\":\"7861656775\"}',NULL,NULL,'1797033219','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_143','7861656775','import_7861656775_143','tun','1794433346','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','78000','20','GB','30',NULL,'Imported from bot(7).db; subscription_id=143; source_status=user_deleted','{\"id\":143,\"user_id\":7861656775,\"service_type\":\"tun\",\"volume\":\"20G\",\"price\":78000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-11 21:42:26\",\"completed_at\":\"2026-11-11 21:42:27\",\"expires_at\":null,\"cancelled_at\":\"2026-12-11 19:56:11\",\"cancelled_by\":7861656775,\"cancellation_reason\":\"user_requested_delete\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7861656775_1794433346273\",\"xui_sub_id\":\"b2180b96-aac5-485d-bac5-c8bf7ea8a1bf\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/b2180b96-aac5-485d-bac5-c8bf7ea8a1bf\",\"xui_uuid\":\"2753b2f9-0bfa-41ac-846e-66faeafe65c4\",\"xui_total_bytes\":21474836480,\"xui_used_bytes\":0,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":104,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 104, \\\"volume\\\": \\\"20G\\\", \\\"price\\\": 78000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":143,\"source_status\":\"user_deleted\",\"source_user_id\":\"7861656775\"}',NULL,NULL,'0','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_144','8971223780','import_8971223780_144','wireguard','1794517080','WireGuardðŸ‡¹ðŸ‡·ðŸ‡µðŸ‡±ðŸ‡«ðŸ‡®ðŸ‡©ðŸ‡ªðŸ‡ºðŸ‡¸ðŸ—½','74750','30','GB','30',NULL,'Imported from bot(7).db; subscription_id=144; source_status=user_deleted','{\"id\":144,\"user_id\":8971223780,\"service_type\":\"wireguard\",\"volume\":\"30G\",\"price\":74750,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-12 20:58:00\",\"completed_at\":\"2026-11-12 20:58:01\",\"expires_at\":\"2026-12-13 00:28:00\",\"cancelled_at\":\"2026-12-14 21:09:19\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_8971223780_1794517080092\",\"xui_sub_id\":\"775c2aad-1834-4df7-97fc-9b6fd3bc7c47\",\"xui_inbound_ids\":\"[137, 138, 139, 140, 142]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/775c2aad-1834-4df7-97fc-9b6fd3bc7c47\",\"xui_uuid\":null,\"xui_total_bytes\":32212254720,\"xui_used_bytes\":32215773463,\"low_traffic_notified\":1,\"expiry_notified\":1,\"service_plan_id\":154,\"service_title_snapshot\":\"WireGuardðŸ‡¹ðŸ‡·ðŸ‡µðŸ‡±ðŸ‡«ðŸ‡®ðŸ‡©ðŸ‡ªðŸ‡ºðŸ‡¸ðŸ—½\",\"service_config_snapshot\":\"{\\\"service_id\\\": 68, \\\"code\\\": \\\"wireguard\\\", \\\"title\\\": \\\"WireGuardðŸ‡¹ðŸ‡·ðŸ‡µðŸ‡±ðŸ‡«ðŸ‡®ðŸ‡©ðŸ‡ªðŸ‡ºðŸ‡¸ðŸ—½\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 0, \\\"extra_gb_price\\\": 0, \\\"plan_id\\\": 154, \\\"volume\\\": \\\"30G\\\", \\\"price\\\": 74750, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [137, 138, 139, 140, 142]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":144,\"source_status\":\"user_deleted\",\"source_user_id\":\"8971223780\"}',NULL,NULL,'1797121680','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_145','8971223780','import_8971223780_145','wireguard','1794521492','WireGuardðŸ‡¹ðŸ‡·ðŸ‡µðŸ‡±ðŸ‡«ðŸ‡®ðŸ‡©ðŸ‡ªðŸ‡ºðŸ‡¸ðŸ—½','50700','20','GB','30',NULL,'Imported from bot(7).db; subscription_id=145; source_status=user_deleted','{\"id\":145,\"user_id\":8971223780,\"service_type\":\"wireguard\",\"volume\":\"20G\",\"price\":50700,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-12 22:11:32\",\"completed_at\":\"2026-11-12 22:11:33\",\"expires_at\":\"2026-12-13 01:41:32\",\"cancelled_at\":\"2026-12-14 22:26:40\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_8971223780_1794521492130\",\"xui_sub_id\":\"5546f4b2-4d7e-4ec2-8383-a540ea531aba\",\"xui_inbound_ids\":\"[137, 138, 139, 140, 142]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/5546f4b2-4d7e-4ec2-8383-a540ea531aba\",\"xui_uuid\":null,\"xui_total_bytes\":21474836480,\"xui_used_bytes\":21482034925,\"low_traffic_notified\":1,\"expiry_notified\":1,\"service_plan_id\":153,\"service_title_snapshot\":\"WireGuardðŸ‡¹ðŸ‡·ðŸ‡µðŸ‡±ðŸ‡«ðŸ‡®ðŸ‡©ðŸ‡ªðŸ‡ºðŸ‡¸ðŸ—½\",\"service_config_snapshot\":\"{\\\"service_id\\\": 68, \\\"code\\\": \\\"wireguard\\\", \\\"title\\\": \\\"WireGuardðŸ‡¹ðŸ‡·ðŸ‡µðŸ‡±ðŸ‡«ðŸ‡®ðŸ‡©ðŸ‡ªðŸ‡ºðŸ‡¸ðŸ—½\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 0, \\\"extra_gb_price\\\": 0, \\\"plan_id\\\": 153, \\\"volume\\\": \\\"20G\\\", \\\"price\\\": 50700, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [137, 138, 139, 140, 142]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":145,\"source_status\":\"user_deleted\",\"source_user_id\":\"8971223780\"}',NULL,NULL,'1797126092','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_146','7454298861','import_7454298861_146','tunn','1794570253','Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡®ðŸ‡ºðŸ‡¸ðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µ','48750','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=146; source_status=user_deleted','{\"id\":146,\"user_id\":7454298861,\"service_type\":\"tunn\",\"volume\":\"10G\",\"price\":48750,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-13 11:44:13\",\"completed_at\":\"2026-11-13 11:44:16\",\"expires_at\":\"2026-12-13 15:14:13\",\"cancelled_at\":\"2026-11-22 20:06:22\",\"cancelled_by\":7454298861,\"cancellation_reason\":\"user_requested_delete\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7454298861_1794570253946\",\"xui_sub_id\":\"d86a47ed-d482-4808-9367-7f29f659cca9\",\"xui_inbound_ids\":\"[99, 106, 108, 120, 126, 128, 129, 131, 143]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/d86a47ed-d482-4808-9367-7f29f659cca9\",\"xui_uuid\":\"e2714178-a4ed-4cf2-8a3b-e0b3cda888b9\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":10738771807,\"low_traffic_notified\":1,\"expiry_notified\":0,\"service_plan_id\":146,\"service_title_snapshot\":\"Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡®ðŸ‡ºðŸ‡¸ðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µ\",\"service_config_snapshot\":\"{\\\"service_id\\\": 67, \\\"code\\\": \\\"tunn\\\", \\\"title\\\": \\\"Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡®ðŸ‡ºðŸ‡¸ðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µ\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 0, \\\"extra_gb_price\\\": 0, \\\"plan_id\\\": 146, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 48750, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 120, 126, 128, 129, 131, 143]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":146,\"source_status\":\"user_deleted\",\"source_user_id\":\"7454298861\"}',NULL,NULL,'1797174853','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_147','8971223780','import_8971223780_147','wireguard','1794594451','WireGuardðŸ‡¹ðŸ‡·ðŸ‡µðŸ‡±ðŸ‡«ðŸ‡®ðŸ‡©ðŸ‡ªðŸ‡ºðŸ‡¸ðŸ—½','50700','20','GB','30',NULL,'Imported from bot(7).db; subscription_id=147; source_status=user_deleted','{\"id\":147,\"user_id\":8971223780,\"service_type\":\"wireguard\",\"volume\":\"20G\",\"price\":50700,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-13 18:27:31\",\"completed_at\":\"2026-11-13 18:27:32\",\"expires_at\":\"2026-12-13 21:57:31\",\"cancelled_at\":\"2026-12-15 18:37:05\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_8971223780_1794594451502\",\"xui_sub_id\":\"45be972d-24d6-4346-9784-1cd9f8d92ae3\",\"xui_inbound_ids\":\"[137, 138, 139, 140, 142]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/45be972d-24d6-4346-9784-1cd9f8d92ae3\",\"xui_uuid\":null,\"xui_total_bytes\":21474836480,\"xui_used_bytes\":159338658,\"low_traffic_notified\":0,\"expiry_notified\":1,\"service_plan_id\":153,\"service_title_snapshot\":\"WireGuardðŸ‡¹ðŸ‡·ðŸ‡µðŸ‡±ðŸ‡«ðŸ‡®ðŸ‡©ðŸ‡ªðŸ‡ºðŸ‡¸ðŸ—½\",\"service_config_snapshot\":\"{\\\"service_id\\\": 68, \\\"code\\\": \\\"wireguard\\\", \\\"title\\\": \\\"WireGuardðŸ‡¹ðŸ‡·ðŸ‡µðŸ‡±ðŸ‡«ðŸ‡®ðŸ‡©ðŸ‡ªðŸ‡ºðŸ‡¸ðŸ—½\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 0, \\\"extra_gb_price\\\": 0, \\\"plan_id\\\": 153, \\\"volume\\\": \\\"20G\\\", \\\"price\\\": 50700, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [137, 138, 139, 140, 142]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":147,\"source_status\":\"user_deleted\",\"source_user_id\":\"8971223780\"}',NULL,NULL,'1797199051','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_148','7899186780','import_7899186780_148','test','1794653922','ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª','0','100','MB','-30',NULL,'Imported from bot(7).db; subscription_id=148; source_status=user_deleted','{\"id\":148,\"user_id\":7899186780,\"service_type\":\"test\",\"volume\":\"100 MB\",\"price\":0,\"duration_months\":-1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-14 10:58:42\",\"completed_at\":\"2026-11-14 10:58:42\",\"expires_at\":\"2026-11-15 14:28:39\",\"cancelled_at\":\"2026-11-17 11:23:18\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"test-7899186780-1794653919833\",\"xui_sub_id\":\"fd1f9022-d7bf-4b2a-8f05-f851fa25a48d\",\"xui_inbound_ids\":\"[99, 106, 108, 120, 126, 128, 129, 131, 136]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/fd1f9022-d7bf-4b2a-8f05-f851fa25a48d\",\"xui_uuid\":\"e3f2f2cf-bb95-4b1f-89fa-8207f2356c8b\",\"xui_total_bytes\":104857600,\"xui_used_bytes\":0,\"low_traffic_notified\":0,\"expiry_notified\":1,\"service_plan_id\":null,\"service_title_snapshot\":\"ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª\",\"service_config_snapshot\":\"{\\\"test\\\": true, \\\"volume_mb\\\": 100, \\\"days\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 120, 126, 128, 129, 131, 136]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":148,\"source_status\":\"user_deleted\",\"source_user_id\":\"7899186780\"}',NULL,NULL,'1794752919','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_149','5772775794','import_5772775794_149','test','1794681888','ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª','0','100','MB','-30',NULL,'Imported from bot(7).db; subscription_id=149; source_status=user_deleted','{\"id\":149,\"user_id\":5772775794,\"service_type\":\"test\",\"volume\":\"100 MB\",\"price\":0,\"duration_months\":-1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-14 18:44:48\",\"completed_at\":\"2026-11-14 18:44:48\",\"expires_at\":\"2026-11-15 22:14:44\",\"cancelled_at\":\"2026-11-17 19:02:22\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"test-5772775794-1794681884708\",\"xui_sub_id\":\"9852ba10-5250-48e3-a745-eb8c0dc834b5\",\"xui_inbound_ids\":\"[99, 106, 108, 120, 126, 128, 129, 131, 136]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/9852ba10-5250-48e3-a745-eb8c0dc834b5\",\"xui_uuid\":\"a380f65d-6172-4c14-a313-dbb56da61bc3\",\"xui_total_bytes\":104857600,\"xui_used_bytes\":105966038,\"low_traffic_notified\":1,\"expiry_notified\":1,\"service_plan_id\":null,\"service_title_snapshot\":\"ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª\",\"service_config_snapshot\":\"{\\\"test\\\": true, \\\"volume_mb\\\": 100, \\\"days\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 120, 126, 128, 129, 131, 136]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":149,\"source_status\":\"user_deleted\",\"source_user_id\":\"5772775794\"}',NULL,NULL,'1794780884','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_15','7638051893','import_7638051893_15','tunnel','1790909112','tunnel','35000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=15; source_status=user_deleted','{\"id\":15,\"user_id\":7638051893,\"service_type\":\"tunnel\",\"volume\":\"10G\",\"price\":35000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":8085,\"created_at\":\"2026-10-02 02:45:12\",\"completed_at\":null,\"expires_at\":null,\"cancelled_at\":\"2026-10-09 13:27:21\",\"cancelled_by\":7638051893,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":null,\"xui_sub_id\":null,\"xui_inbound_ids\":null,\"xui_subscription_url\":null,\"xui_uuid\":null,\"xui_total_bytes\":null,\"xui_used_bytes\":null,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":null,\"service_title_snapshot\":null,\"service_config_snapshot\":null,\"source_database\":\"bot(7).db\",\"source_subscription_id\":15,\"source_status\":\"user_deleted\",\"source_user_id\":\"7638051893\"}',NULL,NULL,'0','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_150','7861656775','import_7861656775_150','tun','1794736811','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','39000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=150; source_status=user_deleted','{\"id\":150,\"user_id\":7861656775,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":39000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-15 10:00:11\",\"completed_at\":\"2026-11-15 10:00:13\",\"expires_at\":\"2026-12-15 13:30:12\",\"cancelled_at\":\"2026-12-11 19:58:16\",\"cancelled_by\":7861656775,\"cancellation_reason\":\"user_requested_delete\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7861656775_1794736811866\",\"xui_sub_id\":\"6c4ea197-28cd-44a6-83ad-f1800c398071\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/6c4ea197-28cd-44a6-83ad-f1800c398071\",\"xui_uuid\":\"5a7756f2-b1d6-4802-bb47-2b273a71ac21\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":10739696231,\"low_traffic_notified\":1,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 39000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":150,\"source_status\":\"user_deleted\",\"source_user_id\":\"7861656775\"}',NULL,NULL,'1797341412','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_151','6708251607','import_6708251607_151','test','1794831131','ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª','0','100','MB','-30',NULL,'Imported from bot(7).db; subscription_id=151; source_status=user_deleted','{\"id\":151,\"user_id\":6708251607,\"service_type\":\"test\",\"volume\":\"100 MB\",\"price\":0,\"duration_months\":-1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-16 12:12:11\",\"completed_at\":\"2026-11-16 12:12:11\",\"expires_at\":\"2026-11-17 15:42:07\",\"cancelled_at\":\"2026-11-19 12:21:15\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"test-6708251607-1794831127420\",\"xui_sub_id\":\"cd317088-210b-4dd7-b22f-43842336dbdb\",\"xui_inbound_ids\":\"[99, 106, 108, 120, 126, 128, 129, 131, 136]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/cd317088-210b-4dd7-b22f-43842336dbdb\",\"xui_uuid\":\"89fcdfc8-e6b8-48e3-a6c6-8ccdc48adcad\",\"xui_total_bytes\":104857600,\"xui_used_bytes\":29901424,\"low_traffic_notified\":0,\"expiry_notified\":1,\"service_plan_id\":null,\"service_title_snapshot\":\"ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª\",\"service_config_snapshot\":\"{\\\"test\\\": true, \\\"volume_mb\\\": 100, \\\"days\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 120, 126, 128, 129, 131, 136]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":151,\"source_status\":\"user_deleted\",\"source_user_id\":\"6708251607\"}',NULL,NULL,'1794930127','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_152','6708251607','import_6708251607_152','tunn','1794831578','ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µ','48750','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=152; source_status=expired','{\"id\":152,\"user_id\":6708251607,\"service_type\":\"tunn\",\"volume\":\"10G\",\"price\":48750,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"expired\",\"admin_message_id\":null,\"created_at\":\"2026-11-16 12:19:38\",\"completed_at\":\"2026-11-16 12:19:40\",\"expires_at\":\"2026-12-16 15:49:38\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_6708251607_1794831578611\",\"xui_sub_id\":\"96018a07-f899-4925-8993-d8effa240d95\",\"xui_inbound_ids\":\"[99, 106, 108, 126, 128, 129, 143]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/96018a07-f899-4925-8993-d8effa240d95\",\"xui_uuid\":\"95ad1434-aac0-4417-a1a3-7132c1e3e389\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":6943447490,\"low_traffic_notified\":0,\"expiry_notified\":1,\"service_plan_id\":146,\"service_title_snapshot\":\"ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µ\",\"service_config_snapshot\":\"{\\\"service_id\\\": 67, \\\"code\\\": \\\"tunn\\\", \\\"title\\\": \\\"ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µ\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 0, \\\"extra_gb_price\\\": 0, \\\"plan_id\\\": 146, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 48750, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 126, 128, 129, 143]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":152,\"source_status\":\"expired\",\"source_user_id\":\"6708251607\"}',NULL,NULL,'1797488825','[]','end_of_time','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_153','7454298861','import_7454298861_153','tunn','1794831942','ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µ','48750','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=153; source_status=user_deleted','{\"id\":153,\"user_id\":7454298861,\"service_type\":\"tunn\",\"volume\":\"10G\",\"price\":48750,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-16 12:25:42\",\"completed_at\":\"2026-11-16 12:25:43\",\"expires_at\":\"2026-12-16 15:55:42\",\"cancelled_at\":\"2026-11-22 20:06:03\",\"cancelled_by\":7454298861,\"cancellation_reason\":\"user_requested_delete\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7454298861_1794831942280\",\"xui_sub_id\":\"40a43c5d-fc53-4d06-b640-f363a0d9d825\",\"xui_inbound_ids\":\"[99, 106, 108, 126, 128, 129, 143]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/40a43c5d-fc53-4d06-b640-f363a0d9d825\",\"xui_uuid\":\"9bc00b2e-a393-42ac-a76e-cf9be7ec34a9\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":10778837482,\"low_traffic_notified\":1,\"expiry_notified\":0,\"service_plan_id\":146,\"service_title_snapshot\":\"ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µ\",\"service_config_snapshot\":\"{\\\"service_id\\\": 67, \\\"code\\\": \\\"tunn\\\", \\\"title\\\": \\\"ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µ\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 0, \\\"extra_gb_price\\\": 0, \\\"plan_id\\\": 146, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 48750, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 126, 128, 129, 143]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":153,\"source_status\":\"user_deleted\",\"source_user_id\":\"7454298861\"}',NULL,NULL,'1797436542','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_154','8971223780','import_8971223780_154','tunn','1794872410','ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µ','46875','20','GB','30',NULL,'Imported from bot(7).db; subscription_id=154; source_status=completed','{\"id\":154,\"user_id\":8971223780,\"service_type\":\"tunn\",\"volume\":\"20G\",\"price\":46875,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-11-16 23:40:10\",\"completed_at\":\"2026-11-16 23:40:11\",\"expires_at\":\"2026-12-17 03:10:10\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_8971223780_1794872410599\",\"xui_sub_id\":\"a1bde96d-8931-4138-ac6f-25cca8490c6c\",\"xui_inbound_ids\":\"[99, 106, 108, 126, 128, 129, 143]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/a1bde96d-8931-4138-ac6f-25cca8490c6c\",\"xui_uuid\":\"a14cf3c8-1dfc-43c4-9711-0d09d06cd472\",\"xui_total_bytes\":21474836480,\"xui_used_bytes\":21471985785,\"low_traffic_notified\":1,\"expiry_notified\":0,\"service_plan_id\":147,\"service_title_snapshot\":\"ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µ\",\"service_config_snapshot\":\"{\\\"service_id\\\": 67, \\\"code\\\": \\\"tunn\\\", \\\"title\\\": \\\"ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µ\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 0, \\\"extra_gb_price\\\": 0, \\\"plan_id\\\": 147, \\\"volume\\\": \\\"20G\\\", \\\"price\\\": 46875, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 126, 128, 129, 143]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":154,\"source_status\":\"completed\",\"source_user_id\":\"8971223780\"}',NULL,NULL,'1797487922','[]','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_155','6200128449','import_6200128449_155','test','1794910825','ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª','0','100','MB','-30',NULL,'Imported from bot(7).db; subscription_id=155; source_status=user_deleted','{\"id\":155,\"user_id\":6200128449,\"service_type\":\"test\",\"volume\":\"100 MB\",\"price\":0,\"duration_months\":-1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-17 10:20:25\",\"completed_at\":\"2026-11-17 10:20:25\",\"expires_at\":\"2026-11-18 13:50:24\",\"cancelled_at\":\"2026-11-20 10:51:46\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"test-6200128449-1794910824022\",\"xui_sub_id\":\"b93f436e-ee74-437b-a942-f5fd3a919567\",\"xui_inbound_ids\":\"[99, 106, 108, 120, 126, 128, 129, 131, 136]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/b93f436e-ee74-437b-a942-f5fd3a919567\",\"xui_uuid\":\"5542a681-6288-4036-9628-4cb24c5cfa6a\",\"xui_total_bytes\":104857600,\"xui_used_bytes\":4517115,\"low_traffic_notified\":0,\"expiry_notified\":1,\"service_plan_id\":null,\"service_title_snapshot\":\"ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª\",\"service_config_snapshot\":\"{\\\"test\\\": true, \\\"volume_mb\\\": 100, \\\"days\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 120, 126, 128, 129, 131, 136]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":155,\"source_status\":\"user_deleted\",\"source_user_id\":\"6200128449\"}',NULL,NULL,'1795009824','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_156','246765200','import_246765200_156','tun','1794943936','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','39000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=156; source_status=completed','{\"id\":156,\"user_id\":246765200,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":39000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-11-17 19:32:16\",\"completed_at\":\"2026-11-17 19:32:19\",\"expires_at\":\"2026-12-17 23:02:16\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_246765200_1794943936182\",\"xui_sub_id\":\"1f6bd028-1c02-44af-ad08-5ce9c37fd45c\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/1f6bd028-1c02-44af-ad08-5ce9c37fd45c\",\"xui_uuid\":\"c35509ff-9717-4465-a12d-0fc8d0536fec\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":10737443562,\"low_traffic_notified\":1,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 39000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":156,\"source_status\":\"completed\",\"source_user_id\":\"246765200\"}',NULL,NULL,'1797548536','[]','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_157','7861656775','import_7861656775_157','tun','1794945541','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','39000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=157; source_status=user_deleted','{\"id\":157,\"user_id\":7861656775,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":39000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-17 19:59:01\",\"completed_at\":\"2026-11-17 19:59:02\",\"expires_at\":\"2026-12-17 23:29:01\",\"cancelled_at\":\"2026-12-11 19:58:33\",\"cancelled_by\":7861656775,\"cancellation_reason\":\"user_requested_delete\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7861656775_1794945541265\",\"xui_sub_id\":\"f440b45b-1a1f-429f-a7bb-2fce5ec1433a\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/f440b45b-1a1f-429f-a7bb-2fce5ec1433a\",\"xui_uuid\":\"626f9323-1794-44be-bb61-3640f434c53b\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":10738824737,\"low_traffic_notified\":1,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 39000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":157,\"source_status\":\"user_deleted\",\"source_user_id\":\"7861656775\"}',NULL,NULL,'1797550141','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_158','7861656775','import_7861656775_158','tun','1795091674','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','39000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=158; source_status=user_deleted','{\"id\":158,\"user_id\":7861656775,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":39000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-19 12:34:34\",\"completed_at\":\"2026-11-19 12:34:40\",\"expires_at\":\"2026-12-19 16:04:34\",\"cancelled_at\":\"2026-12-11 19:58:49\",\"cancelled_by\":7861656775,\"cancellation_reason\":\"user_requested_delete\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7861656775_1795091674697\",\"xui_sub_id\":\"8f5f0b07-d0fa-423a-8115-17be45d85d46\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/8f5f0b07-d0fa-423a-8115-17be45d85d46\",\"xui_uuid\":\"90a2a601-092f-4d59-8497-a6cb6dbc40c3\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":10737525205,\"low_traffic_notified\":1,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 39000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":158,\"source_status\":\"user_deleted\",\"source_user_id\":\"7861656775\"}',NULL,NULL,'1797696274','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_159','7861656775','import_7861656775_159','tun','1795118803','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','39000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=159; source_status=user_deleted','{\"id\":159,\"user_id\":7861656775,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":39000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-19 20:06:43\",\"completed_at\":\"2026-11-19 20:06:46\",\"expires_at\":null,\"cancelled_at\":\"2026-12-11 19:59:04\",\"cancelled_by\":7861656775,\"cancellation_reason\":\"user_requested_delete\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7861656775_1795118803789\",\"xui_sub_id\":\"166eedc9-875f-4034-9c92-4de760e3a26b\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/166eedc9-875f-4034-9c92-4de760e3a26b\",\"xui_uuid\":\"8ebc3abd-dafb-4ba8-9059-4e3760d17646\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":0,\"low_traffic_notified\":1,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 39000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":159,\"source_status\":\"user_deleted\",\"source_user_id\":\"7861656775\"}',NULL,NULL,'0','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_16','8454255895','import_8454255895_16','tun','1790961954','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','35000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=16; source_status=user_deleted','{\"id\":16,\"user_id\":8454255895,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":35000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-02 17:25:54\",\"completed_at\":\"2026-10-02 17:25:55\",\"expires_at\":\"2026-11-01 20:55:54\",\"cancelled_at\":\"2026-11-07 15:13:47\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_8454255895_1790961954270\",\"xui_sub_id\":\"f3d89e18-723f-4926-8532-f9463318b282\",\"xui_inbound_ids\":\"[3, 6, 99, 106]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/f3d89e18-723f-4926-8532-f9463318b282\",\"xui_uuid\":\"f85f3dc0-246e-47b7-93b7-74b5f2e662fc\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":0,\"low_traffic_notified\":0,\"expiry_notified\":1,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 0, \\\"extra_gb_price\\\": 0, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 35000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [3, 6, 99, 106]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":16,\"source_status\":\"user_deleted\",\"source_user_id\":\"8454255895\"}',NULL,NULL,'1793566554','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_160','7861656775','import_7861656775_160','tun','1795275817','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','39000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=160; source_status=user_deleted','{\"id\":160,\"user_id\":7861656775,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":39000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-21 15:43:37\",\"completed_at\":\"2026-11-21 15:43:42\",\"expires_at\":\"2026-12-21 19:13:37\",\"cancelled_at\":\"2026-12-11 19:57:25\",\"cancelled_by\":7861656775,\"cancellation_reason\":\"user_requested_delete\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7861656775_1795275817707\",\"xui_sub_id\":\"b1a19549-6141-45fe-bf4b-456650fb5c28\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/b1a19549-6141-45fe-bf4b-456650fb5c28\",\"xui_uuid\":\"3237b480-88a4-4678-b70e-b01e847af2d9\",\"xui_total_bytes\":15032385536,\"xui_used_bytes\":15032713845,\"low_traffic_notified\":1,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 39000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":160,\"source_status\":\"user_deleted\",\"source_user_id\":\"7861656775\"}',NULL,NULL,'1797880417','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_161','7861656775','import_7861656775_161','tun','1795360658','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','39000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=161; source_status=user_deleted','{\"id\":161,\"user_id\":7861656775,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":39000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-22 15:17:38\",\"completed_at\":\"2026-11-22 15:17:39\",\"expires_at\":\"2026-12-22 18:47:38\",\"cancelled_at\":\"2026-12-11 19:59:23\",\"cancelled_by\":7861656775,\"cancellation_reason\":\"user_requested_delete\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7861656775_1795360658852\",\"xui_sub_id\":\"89c84f09-d3bc-4b96-a870-613b9d2b09dd\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/89c84f09-d3bc-4b96-a870-613b9d2b09dd\",\"xui_uuid\":\"3065ccc0-74a3-448c-85a7-6869a7da9a86\",\"xui_total_bytes\":7516192768,\"xui_used_bytes\":7516824359,\"low_traffic_notified\":1,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 39000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":161,\"source_status\":\"user_deleted\",\"source_user_id\":\"7861656775\"}',NULL,NULL,'1797965258','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_162','7345050008','import_7345050008_162','tun','1795811689','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','45302','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=162; source_status=completed','{\"id\":162,\"user_id\":7345050008,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":45302,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-11-27 20:34:49\",\"completed_at\":\"2026-11-27 20:34:52\",\"expires_at\":\"2026-12-28 00:04:49\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7345050008_1795811689620\",\"xui_sub_id\":\"8fa19486-599a-4955-8971-05754eab3e39\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/8fa19486-599a-4955-8971-05754eab3e39\",\"xui_uuid\":\"b624c5e5-d091-4495-a90e-9814abca3246\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":10748154640,\"low_traffic_notified\":1,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 45302, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":162,\"source_status\":\"completed\",\"source_user_id\":\"7345050008\"}',NULL,NULL,'1798416289','[]','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_163','9095864946','import_9095864946_163','test','1795856255','ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª','0','100','MB','-30',NULL,'Imported from bot(7).db; subscription_id=163; source_status=user_deleted','{\"id\":163,\"user_id\":9095864946,\"service_type\":\"test\",\"volume\":\"100 MB\",\"price\":0,\"duration_months\":-1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-28 08:57:35\",\"completed_at\":\"2026-11-28 08:57:35\",\"expires_at\":\"2026-11-29 12:27:34\",\"cancelled_at\":\"2026-12-01 09:23:51\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"test-9095864946-1795856254353\",\"xui_sub_id\":\"a6686de1-909c-41d6-b910-4961954c8d2c\",\"xui_inbound_ids\":\"[99, 106, 108, 120, 126, 128, 129, 136]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/a6686de1-909c-41d6-b910-4961954c8d2c\",\"xui_uuid\":\"21adadfe-ea97-407d-bcf9-725f76edf9cd\",\"xui_total_bytes\":104857600,\"xui_used_bytes\":0,\"low_traffic_notified\":0,\"expiry_notified\":1,\"service_plan_id\":null,\"service_title_snapshot\":\"ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª\",\"service_config_snapshot\":\"{\\\"test\\\": true, \\\"volume_mb\\\": 100, \\\"days\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 120, 126, 128, 129, 136]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":163,\"source_status\":\"user_deleted\",\"source_user_id\":\"9095864946\"}',NULL,NULL,'1795955254','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_164','5906266978','import_5906266978_164','tun','1795892532','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','45302','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=164; source_status=completed','{\"id\":164,\"user_id\":5906266978,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":45302,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-11-28 19:02:12\",\"completed_at\":\"2026-11-28 19:02:22\",\"expires_at\":\"2026-12-28 22:32:12\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_5906266978_1795892532945\",\"xui_sub_id\":\"e172ddfe-03c1-4a1b-81c2-3bc050c0f4b5\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/e172ddfe-03c1-4a1b-81c2-3bc050c0f4b5\",\"xui_uuid\":\"857dcd9e-e106-43cb-a0d7-f2a77f44ad65\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":10737461164,\"low_traffic_notified\":1,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 45302, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":164,\"source_status\":\"completed\",\"source_user_id\":\"5906266978\"}',NULL,NULL,'1798497132','[]','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_166','9095864946','import_9095864946_166','tun','1795893625','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','45302','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=166; source_status=completed','{\"id\":166,\"user_id\":9095864946,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":45302,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-11-28 19:20:25\",\"completed_at\":\"2026-11-28 19:20:34\",\"expires_at\":\"2026-12-28 22:50:25\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_9095864946_1795893625331\",\"xui_sub_id\":\"1fc37e41-0a3b-4e82-918a-2a9045211042\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/1fc37e41-0a3b-4e82-918a-2a9045211042\",\"xui_uuid\":\"01c7d05e-68db-49ba-9632-c616d968067e\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":0,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 45302, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":166,\"source_status\":\"completed\",\"source_user_id\":\"9095864946\"}',NULL,NULL,'1798498225','[]','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_167','7861656775','import_7861656775_167','tun','1795951554','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','45303','20','GB','30',NULL,'Imported from bot(7).db; subscription_id=167; source_status=completed','{\"id\":167,\"user_id\":7861656775,\"service_type\":\"tun\",\"volume\":\"20G\",\"price\":45303,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-11-29 11:25:54\",\"completed_at\":\"2026-11-29 11:25:54\",\"expires_at\":\"2026-12-29 14:55:54\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7861656775_1795951554257\",\"xui_sub_id\":\"57e371d6-79d7-4907-a198-8785d8e4e988\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/57e371d6-79d7-4907-a198-8785d8e4e988\",\"xui_uuid\":\"a2e6a824-b3bb-43f8-b9d7-df0daff7b328\",\"xui_total_bytes\":21474836480,\"xui_used_bytes\":20001958965,\"low_traffic_notified\":1,\"expiry_notified\":0,\"service_plan_id\":104,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 104, \\\"volume\\\": \\\"20G\\\", \\\"price\\\": 45303, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":167,\"source_status\":\"completed\",\"source_user_id\":\"7861656775\"}',NULL,NULL,'1798556154','[]','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_168','834025990','import_834025990_168','tun','1795951967','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','110352','50','GB','30',NULL,'Imported from bot(7).db; subscription_id=168; source_status=completed','{\"id\":168,\"user_id\":834025990,\"service_type\":\"tun\",\"volume\":\"50G\",\"price\":110352,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-11-29 11:32:47\",\"completed_at\":\"2026-11-29 11:32:47\",\"expires_at\":\"2026-12-29 15:02:47\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_834025990_1795951967200\",\"xui_sub_id\":\"2ddbae7b-21ef-4c4f-b490-e7f3e1831e10\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/2ddbae7b-21ef-4c4f-b490-e7f3e1831e10\",\"xui_uuid\":\"f4a60639-d72e-4f0a-8214-96b358973842\",\"xui_total_bytes\":53687091200,\"xui_used_bytes\":50969209509,\"low_traffic_notified\":1,\"expiry_notified\":0,\"service_plan_id\":107,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 107, \\\"volume\\\": \\\"50G\\\", \\\"price\\\": 110352, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":168,\"source_status\":\"completed\",\"source_user_id\":\"834025990\"}',NULL,NULL,'1798556567','[]','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_169','7861656775','import_7861656775_169','tun','1795972934','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','31712','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=169; source_status=user_deleted','{\"id\":169,\"user_id\":7861656775,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":31712,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-29 17:22:14\",\"completed_at\":\"2026-11-29 17:22:14\",\"expires_at\":\"2026-12-29 20:52:14\",\"cancelled_at\":\"2026-12-11 20:00:17\",\"cancelled_by\":7861656775,\"cancellation_reason\":\"user_requested_delete\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7861656775_1795972934215\",\"xui_sub_id\":\"3fcc1641-1ea0-4861-8795-8793c0e38081\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/3fcc1641-1ea0-4861-8795-8793c0e38081\",\"xui_uuid\":\"950fb012-4ab4-4762-86bd-f5a4e8a1de4f\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":10737428655,\"low_traffic_notified\":1,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 31712, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":169,\"source_status\":\"user_deleted\",\"source_user_id\":\"7861656775\"}',NULL,NULL,'1798577534','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_17','8454255895','import_8454255895_17','test','1790964684','Test','5000','1','GB','30',NULL,'Imported from bot(7).db; subscription_id=17; source_status=completed','{\"id\":17,\"user_id\":8454255895,\"service_type\":\"test\",\"volume\":\"1G\",\"price\":5000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-10-02 18:11:24\",\"completed_at\":\"2026-10-02 18:11:25\",\"expires_at\":\"2026-12-31 21:41:24\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":2,\"last_renewed_at\":\"2026-10-02 19:23:42\",\"last_renewal_price\":5000,\"xui_email\":\"tg_8454255895_1790964684293\",\"xui_sub_id\":\"1ee9c685-3d84-458d-b597-5bc9b05e4662\",\"xui_inbound_ids\":\"[99, 104, 106]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/1ee9c685-3d84-458d-b597-5bc9b05e4662\",\"xui_uuid\":\"0430734f-6dd4-4ccb-b98c-9ea7b05fa2ed\",\"xui_total_bytes\":1073741824,\"xui_used_bytes\":0,\"low_traffic_notified\":1,\"expiry_notified\":0,\"service_plan_id\":137,\"service_title_snapshot\":\"Test\",\"service_config_snapshot\":\"{\\\"service_id\\\": 62, \\\"code\\\": \\\"test\\\", \\\"title\\\": \\\"Test\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 0, \\\"extra_gb_price\\\": 0, \\\"plan_id\\\": 137, \\\"volume\\\": \\\"1G\\\", \\\"price\\\": 5000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 104, 106]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":17,\"source_status\":\"completed\",\"source_user_id\":\"8454255895\"}',NULL,NULL,'1798753284','[]','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_170','172516348','import_172516348_170','tun','1795973180','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','63424','20','GB','30',NULL,'Imported from bot(7).db; subscription_id=170; source_status=completed','{\"id\":170,\"user_id\":172516348,\"service_type\":\"tun\",\"volume\":\"20G\",\"price\":63424,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-11-29 17:26:20\",\"completed_at\":\"2026-11-29 17:26:20\",\"expires_at\":\"2026-12-29 20:56:20\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_172516348_1795973180394\",\"xui_sub_id\":\"5daa9b0e-2f02-4169-b738-a3ec547f2308\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/5daa9b0e-2f02-4169-b738-a3ec547f2308\",\"xui_uuid\":\"5b43f37c-c5dd-4c87-94f6-9cc065d49cfe\",\"xui_total_bytes\":21474836480,\"xui_used_bytes\":13586471584,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":104,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 104, \\\"volume\\\": \\\"20G\\\", \\\"price\\\": 63424, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":170,\"source_status\":\"completed\",\"source_user_id\":\"172516348\"}',NULL,NULL,'1798577780','[]','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_171','6480580373','import_6480580373_171','tun','1795982746','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','63424','20','GB','30',NULL,'Imported from bot(7).db; subscription_id=171; source_status=completed','{\"id\":171,\"user_id\":6480580373,\"service_type\":\"tun\",\"volume\":\"20G\",\"price\":63424,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-11-29 20:05:46\",\"completed_at\":\"2026-11-29 20:05:48\",\"expires_at\":\"2026-12-29 23:35:46\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_6480580373_1795982746642\",\"xui_sub_id\":\"384d9e89-4286-4c57-8edb-65bf8f53458e\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/384d9e89-4286-4c57-8edb-65bf8f53458e\",\"xui_uuid\":\"6847d015-2454-45e4-850e-526b19ab46e5\",\"xui_total_bytes\":32212254720,\"xui_used_bytes\":22294328395,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":104,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 104, \\\"volume\\\": \\\"20G\\\", \\\"price\\\": 63424, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":171,\"source_status\":\"completed\",\"source_user_id\":\"6480580373\"}',NULL,NULL,'1798587346','[]','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_172','920038735','import_920038735_172','tunn','1796044995','ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µ','93750','20','GB','30',NULL,'Imported from bot(7).db; subscription_id=172; source_status=completed','{\"id\":172,\"user_id\":920038735,\"service_type\":\"tunn\",\"volume\":\"20G\",\"price\":93750,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-11-30 13:23:15\",\"completed_at\":\"2026-11-30 13:23:16\",\"expires_at\":\"2026-12-30 16:53:15\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_920038735_1796044995527\",\"xui_sub_id\":\"25151d4d-75a0-48a8-95c0-4f8a34bdddbd\",\"xui_inbound_ids\":\"[99, 106, 108, 126, 128, 129, 143]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/25151d4d-75a0-48a8-95c0-4f8a34bdddbd\",\"xui_uuid\":\"3e262aed-84c1-4f28-bcac-4f1f253e52cc\",\"xui_total_bytes\":21474836480,\"xui_used_bytes\":9481803756,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":147,\"service_title_snapshot\":\"ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µ\",\"service_config_snapshot\":\"{\\\"service_id\\\": 67, \\\"code\\\": \\\"tunn\\\", \\\"title\\\": \\\"ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µ\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 0, \\\"extra_gb_price\\\": 0, \\\"plan_id\\\": 147, \\\"volume\\\": \\\"20G\\\", \\\"price\\\": 93750, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 126, 128, 129, 143]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":172,\"source_status\":\"completed\",\"source_user_id\":\"920038735\"}',NULL,NULL,'1798649595','[]','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_173','430243105','import_430243105_173','test','1796046759','ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª','0','100','MB','-30',NULL,'Imported from bot(7).db; subscription_id=173; source_status=user_deleted','{\"id\":173,\"user_id\":430243105,\"service_type\":\"test\",\"volume\":\"100 MB\",\"price\":0,\"duration_months\":-1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-30 13:52:39\",\"completed_at\":\"2026-11-30 13:52:39\",\"expires_at\":\"2026-12-01 17:22:37\",\"cancelled_at\":\"2026-12-02 11:15:30\",\"cancelled_by\":430243105,\"cancellation_reason\":\"user_requested_delete\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"test-430243105-1796046757987\",\"xui_sub_id\":\"c6a926d9-6905-49f7-9e9a-cea1672d8a20\",\"xui_inbound_ids\":\"[99, 106, 108, 120, 126, 128, 129, 136]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/c6a926d9-6905-49f7-9e9a-cea1672d8a20\",\"xui_uuid\":\"90742faa-03f1-48d0-88c8-6ed559137d1f\",\"xui_total_bytes\":104857600,\"xui_used_bytes\":0,\"low_traffic_notified\":0,\"expiry_notified\":1,\"service_plan_id\":null,\"service_title_snapshot\":\"ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª\",\"service_config_snapshot\":\"{\\\"test\\\": true, \\\"volume_mb\\\": 100, \\\"days\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 120, 126, 128, 129, 136]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":173,\"source_status\":\"user_deleted\",\"source_user_id\":\"430243105\"}',NULL,NULL,'1796145757','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_174','87147109','import_87147109_174','tun','1796048792','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','31712','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=174; source_status=completed','{\"id\":174,\"user_id\":87147109,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":31712,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-11-30 14:26:32\",\"completed_at\":\"2026-11-30 14:26:33\",\"expires_at\":\"2026-12-30 17:56:32\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_87147109_1796048792555\",\"xui_sub_id\":\"ce2df45b-255b-4734-a6d6-c5b8c26f9e1f\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/ce2df45b-255b-4734-a6d6-c5b8c26f9e1f\",\"xui_uuid\":\"c52b96eb-d875-48ec-bc87-818e52e5f359\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":10740114316,\"low_traffic_notified\":1,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 31712, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":174,\"source_status\":\"completed\",\"source_user_id\":\"87147109\"}',NULL,NULL,'1798653392','[]','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_175','7861656775','import_7861656775_175','tun','1796143730','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','45302','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=175; source_status=user_deleted','{\"id\":175,\"user_id\":7861656775,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":45302,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-12-01 16:48:50\",\"completed_at\":\"2026-12-01 16:48:51\",\"expires_at\":\"2026-12-31 20:18:50\",\"cancelled_at\":\"2026-12-11 20:00:34\",\"cancelled_by\":7861656775,\"cancellation_reason\":\"user_requested_delete\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7861656775_1796143730590\",\"xui_sub_id\":\"33650972-eecc-448c-a474-299d4e4c5894\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/33650972-eecc-448c-a474-299d4e4c5894\",\"xui_uuid\":\"2f0b9d67-5c30-48a1-98ca-3af6653ced76\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":10737927553,\"low_traffic_notified\":1,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 45302, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":175,\"source_status\":\"user_deleted\",\"source_user_id\":\"7861656775\"}',NULL,NULL,'1798748330','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_176','6444717047','import_6444717047_176','tun','1796156724','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','126034','40','GB','30',NULL,'Imported from bot(7).db; subscription_id=176; source_status=completed','{\"id\":176,\"user_id\":6444717047,\"service_type\":\"tun\",\"volume\":\"40G\",\"price\":126034,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-12-01 20:25:24\",\"completed_at\":\"2026-12-01 20:25:30\",\"expires_at\":\"2027-01-05 22:56:52\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_6444717047_1796156724421\",\"xui_sub_id\":\"db7c1535-c340-4523-8576-f1f6a8971943\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/db7c1535-c340-4523-8576-f1f6a8971943\",\"xui_uuid\":\"2630d33b-59d1-4088-8683-63671c9fa315\",\"xui_total_bytes\":42949672960,\"xui_used_bytes\":31173919956,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":106,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 106, \\\"volume\\\": \\\"40G\\\", \\\"price\\\": 126034, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":176,\"source_status\":\"completed\",\"source_user_id\":\"6444717047\"}',NULL,NULL,'1799189812','[]','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_177','8045140801','import_8045140801_177','tun','1796198161','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','317117','100','GB','60',NULL,'Imported from bot(7).db; subscription_id=177; source_status=completed','{\"id\":177,\"user_id\":8045140801,\"service_type\":\"tun\",\"volume\":\"100G\",\"price\":317117,\"duration_months\":2,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-12-02 07:56:01\",\"completed_at\":\"2026-12-02 07:56:02\",\"expires_at\":\"2027-01-31 11:26:01\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_8045140801_1796198161951\",\"xui_sub_id\":\"b85275e7-2c44-4f6a-b166-fc19d5f38615\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/b85275e7-2c44-4f6a-b166-fc19d5f38615\",\"xui_uuid\":\"c1f797e0-c2ea-4122-975a-6bcc87517656\",\"xui_total_bytes\":118111600640,\"xui_used_bytes\":47876901569,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":115,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 115, \\\"volume\\\": \\\"100G\\\", \\\"price\\\": 317117, \\\"duration_months\\\": 2, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":177,\"source_status\":\"completed\",\"source_user_id\":\"8045140801\"}',NULL,NULL,'1801394761','[]','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_178','441452180','import_441452180_178','test','1796238631','ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª','0','100','MB','-30',NULL,'Imported from bot(7).db; subscription_id=178; source_status=user_deleted','{\"id\":178,\"user_id\":441452180,\"service_type\":\"test\",\"volume\":\"100 MB\",\"price\":0,\"duration_months\":-1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-12-02 19:10:31\",\"completed_at\":\"2026-12-02 19:10:31\",\"expires_at\":\"2026-12-03 22:40:25\",\"cancelled_at\":\"2026-12-05 19:18:49\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"test-441452180-1796238625732\",\"xui_sub_id\":\"dd8e69e9-0c19-4774-afc3-786392e57d76\",\"xui_inbound_ids\":\"[99, 106, 108, 120, 126, 128, 129, 136]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/dd8e69e9-0c19-4774-afc3-786392e57d76\",\"xui_uuid\":\"b693868e-2b62-4100-b187-0883e3b420da\",\"xui_total_bytes\":104857600,\"xui_used_bytes\":0,\"low_traffic_notified\":0,\"expiry_notified\":1,\"service_plan_id\":null,\"service_title_snapshot\":\"ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª\",\"service_config_snapshot\":\"{\\\"test\\\": true, \\\"volume_mb\\\": 100, \\\"days\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 120, 126, 128, 129, 136]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":178,\"source_status\":\"user_deleted\",\"source_user_id\":\"441452180\"}',NULL,NULL,'1796337625','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_179','7861656775','import_7861656775_179','tun','1796241900','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','45302','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=179; source_status=completed','{\"id\":179,\"user_id\":7861656775,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":45302,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-12-02 20:05:00\",\"completed_at\":\"2026-12-02 20:05:00\",\"expires_at\":\"2027-01-01 23:35:00\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7861656775_1796241900141\",\"xui_sub_id\":\"9b643aaf-00d9-46b4-b5a5-3d2ccc11c6e8\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/9b643aaf-00d9-46b4-b5a5-3d2ccc11c6e8\",\"xui_uuid\":\"82bd4490-4428-4554-93c7-6a09387320d7\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":4472383344,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 45302, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":179,\"source_status\":\"completed\",\"source_user_id\":\"7861656775\"}',NULL,NULL,'1798846500','[]','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_18','6480580373','import_6480580373_18','tun','1790968492','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','35000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=18; source_status=user_deleted','{\"id\":18,\"user_id\":6480580373,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":35000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-02 19:14:52\",\"completed_at\":\"2026-10-02 19:14:53\",\"expires_at\":\"2026-11-01 22:44:52\",\"cancelled_at\":\"2026-11-07 15:13:48\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"@PAHAT_BALA|10G\",\"xui_sub_id\":\"ovjq3mtgxotbxu35\",\"xui_inbound_ids\":\"[3, 6, 99, 106]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/ovjq3mtgxotbxu35\",\"xui_uuid\":\"ae0e31b6-49e1-472e-a5ec-fab00f5f657a\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":0,\"low_traffic_notified\":1,\"expiry_notified\":1,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 1200, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 35000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [3, 6, 99, 106]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":18,\"source_status\":\"user_deleted\",\"source_user_id\":\"6480580373\"}',NULL,NULL,'1793573092','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_180','7211487913','import_7211487913_180','test','1796255499','ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª','0','100','MB','-30',NULL,'Imported from bot(7).db; subscription_id=180; source_status=user_deleted','{\"id\":180,\"user_id\":7211487913,\"service_type\":\"test\",\"volume\":\"100 MB\",\"price\":0,\"duration_months\":-1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-12-02 23:51:39\",\"completed_at\":\"2026-12-02 23:51:39\",\"expires_at\":\"2026-12-04 03:21:38\",\"cancelled_at\":\"2026-12-05 23:52:14\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"test-7211487913-1796255498310\",\"xui_sub_id\":\"b4ddb51f-1c99-4080-85f9-66d692419dc9\",\"xui_inbound_ids\":\"[99, 106, 108, 120, 126, 128, 129, 136]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/b4ddb51f-1c99-4080-85f9-66d692419dc9\",\"xui_uuid\":\"9065ce11-34fb-4119-8d79-bd8982af8a32\",\"xui_total_bytes\":104857600,\"xui_used_bytes\":105757534,\"low_traffic_notified\":1,\"expiry_notified\":1,\"service_plan_id\":null,\"service_title_snapshot\":\"ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª\",\"service_config_snapshot\":\"{\\\"test\\\": true, \\\"volume_mb\\\": 100, \\\"days\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 120, 126, 128, 129, 136]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":180,\"source_status\":\"user_deleted\",\"source_user_id\":\"7211487913\"}',NULL,NULL,'1796354498','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_181','7861656775','import_7861656775_181','tun','1796316239','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','45302','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=181; source_status=user_deleted','{\"id\":181,\"user_id\":7861656775,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":45302,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-12-03 16:43:59\",\"completed_at\":\"2026-12-03 16:44:00\",\"expires_at\":\"2027-01-02 20:13:59\",\"cancelled_at\":\"2026-12-15 18:16:42\",\"cancelled_by\":7861656775,\"cancellation_reason\":\"user_requested_delete\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7861656775_1796316239776\",\"xui_sub_id\":\"ac399646-ae27-4123-a213-6ef0c453fcf7\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/ac399646-ae27-4123-a213-6ef0c453fcf7\",\"xui_uuid\":\"620e677d-4715-4bcf-a06f-288b2926bc06\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":10738714448,\"low_traffic_notified\":1,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 45302, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":181,\"source_status\":\"user_deleted\",\"source_user_id\":\"7861656775\"}',NULL,NULL,'1798920839','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_182','7861656775','import_7861656775_182','tun','1796373094','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','45302','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=182; source_status=completed','{\"id\":182,\"user_id\":7861656775,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":45302,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-12-04 08:31:34\",\"completed_at\":\"2026-12-04 08:31:35\",\"expires_at\":\"2027-01-03 12:01:34\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7861656775_1796373094049\",\"xui_sub_id\":\"f4737d31-eec2-457c-ae84-240e657b285b\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/f4737d31-eec2-457c-ae84-240e657b285b\",\"xui_uuid\":\"861051ab-2161-40d0-8925-02867da5fc2c\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":7210630567,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 45302, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":182,\"source_status\":\"completed\",\"source_user_id\":\"7861656775\"}',NULL,NULL,'1798977694','[]','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_183','7861656775','import_7861656775_183','tun','1796378748','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','133584','30','GB','30',NULL,'Imported from bot(7).db; subscription_id=183; source_status=completed','{\"id\":183,\"user_id\":7861656775,\"service_type\":\"tun\",\"volume\":\"30G\",\"price\":133584,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-12-04 10:05:48\",\"completed_at\":\"2026-12-04 10:05:49\",\"expires_at\":\"2027-01-03 13:35:48\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7861656775_1796378748714\",\"xui_sub_id\":\"971a6e58-2ea5-4ca9-af3a-4aa742c072c9\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/971a6e58-2ea5-4ca9-af3a-4aa742c072c9\",\"xui_uuid\":\"6d8178e3-0106-40b6-8c1a-10b822a84bea\",\"xui_total_bytes\":32212254720,\"xui_used_bytes\":20583971348,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":105,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 105, \\\"volume\\\": \\\"30G\\\", \\\"price\\\": 133584, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":183,\"source_status\":\"completed\",\"source_user_id\":\"7861656775\"}',NULL,NULL,'1798983348','[]','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_184','8971223780','import_8971223780_184','tunn','1796419896','ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µ','67500','30','GB','30',NULL,'Imported from bot(7).db; subscription_id=184; source_status=completed','{\"id\":184,\"user_id\":8971223780,\"service_type\":\"tunn\",\"volume\":\"30G\",\"price\":67500,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-12-04 21:31:36\",\"completed_at\":\"2026-12-04 21:31:38\",\"expires_at\":\"2027-01-04 01:01:36\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_8971223780_1796419896807\",\"xui_sub_id\":\"07623526-413f-48c1-a977-ee4ba35bfeff\",\"xui_inbound_ids\":\"[99, 106, 108, 126, 128, 129, 143]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/07623526-413f-48c1-a977-ee4ba35bfeff\",\"xui_uuid\":\"8d3707d7-73e1-4bb9-b290-1ec5d614f7af\",\"xui_total_bytes\":32212254720,\"xui_used_bytes\":4774438364,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":148,\"service_title_snapshot\":\"ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µ\",\"service_config_snapshot\":\"{\\\"service_id\\\": 67, \\\"code\\\": \\\"tunn\\\", \\\"title\\\": \\\"ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µ\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 0, \\\"extra_gb_price\\\": 0, \\\"plan_id\\\": 148, \\\"volume\\\": \\\"30G\\\", \\\"price\\\": 67500, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 126, 128, 129, 143]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":184,\"source_status\":\"completed\",\"source_user_id\":\"8971223780\"}',NULL,NULL,'1799024496','[]','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_185','7861656775','import_7861656775_185','tun','1796486156','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','18000','10','GB','-30',NULL,'Imported from bot(7).db; subscription_id=185; source_status=user_deleted','{\"id\":185,\"user_id\":7861656775,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":18000,\"duration_months\":-1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-12-05 15:55:56\",\"completed_at\":\"2026-12-05 15:55:57\",\"expires_at\":\"2026-12-06 19:25:56\",\"cancelled_at\":\"2026-12-08 16:05:16\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7861656775_1796486156511\",\"xui_sub_id\":\"331dffdf-b711-4fba-8e8d-b43ea6fa0a62\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/331dffdf-b711-4fba-8e8d-b43ea6fa0a62\",\"xui_uuid\":\"f8146ad2-8b1c-4b67-a889-eca91f137697\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":4913965830,\"low_traffic_notified\":0,\"expiry_notified\":1,\"service_plan_id\":151,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 151, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 18000, \\\"duration_months\\\": -1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":185,\"source_status\":\"user_deleted\",\"source_user_id\":\"7861656775\"}',NULL,NULL,'1796585156','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_186','7861656775','import_7861656775_186','tun','1796496418','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','45302','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=186; source_status=completed','{\"id\":186,\"user_id\":7861656775,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":45302,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-12-05 18:46:58\",\"completed_at\":\"2026-12-05 18:46:59\",\"expires_at\":\"2027-01-04 22:16:58\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7861656775_1796496418940\",\"xui_sub_id\":\"e0f05f84-d2eb-400d-b3ae-8ff07d4f3a01\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/e0f05f84-d2eb-400d-b3ae-8ff07d4f3a01\",\"xui_uuid\":\"6774688c-736b-4f76-8868-a0e5ef7d2b5d\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":5581677931,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 45302, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":186,\"source_status\":\"completed\",\"source_user_id\":\"7861656775\"}',NULL,NULL,'1799101018','[]','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_187','8971223780','import_8971223780_187','tunn','1796573725','ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µ','112500','50','GB','30',NULL,'Imported from bot(7).db; subscription_id=187; source_status=completed','{\"id\":187,\"user_id\":8971223780,\"service_type\":\"tunn\",\"volume\":\"50G\",\"price\":112500,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-12-06 16:15:25\",\"completed_at\":\"2026-12-06 16:15:26\",\"expires_at\":\"2027-01-05 19:45:25\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_8971223780_1796573725911\",\"xui_sub_id\":\"80fed553-d321-443c-b5a8-70aa048ba285\",\"xui_inbound_ids\":\"[99, 106, 108, 126, 128, 129, 143]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/80fed553-d321-443c-b5a8-70aa048ba285\",\"xui_uuid\":\"a93e4bf5-25de-44f9-ba30-29d271511e6a\",\"xui_total_bytes\":53687091200,\"xui_used_bytes\":32276481077,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":150,\"service_title_snapshot\":\"ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µ\",\"service_config_snapshot\":\"{\\\"service_id\\\": 67, \\\"code\\\": \\\"tunn\\\", \\\"title\\\": \\\"ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µ\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 0, \\\"extra_gb_price\\\": 0, \\\"plan_id\\\": 150, \\\"volume\\\": \\\"50G\\\", \\\"price\\\": 112500, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 126, 128, 129, 143]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":187,\"source_status\":\"completed\",\"source_user_id\":\"8971223780\"}',NULL,NULL,'1799178325','[]','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_188','246765200','import_246765200_188','tun','1796591254','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','45302','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=188; source_status=completed','{\"id\":188,\"user_id\":246765200,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":45302,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-12-06 21:07:34\",\"completed_at\":\"2026-12-06 21:07:35\",\"expires_at\":\"2027-01-06 00:37:34\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_246765200_1796591254711\",\"xui_sub_id\":\"b4508aa3-5fbb-4dd3-b471-082246c35fae\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/b4508aa3-5fbb-4dd3-b471-082246c35fae\",\"xui_uuid\":\"a9cbfe06-4ee5-40b7-9d8a-8c099f124de6\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":10737694877,\"low_traffic_notified\":1,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 45302, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":188,\"source_status\":\"completed\",\"source_user_id\":\"246765200\"}',NULL,NULL,'1799195854','[]','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_189','5849838143','import_5849838143_189','test','1796658650','ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª','0','100','MB','-30',NULL,'Imported from bot(7).db; subscription_id=189; source_status=user_deleted','{\"id\":189,\"user_id\":5849838143,\"service_type\":\"test\",\"volume\":\"100 MB\",\"price\":0,\"duration_months\":-1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-12-07 15:50:50\",\"completed_at\":\"2026-12-07 15:50:50\",\"expires_at\":\"2026-12-08 19:20:49\",\"cancelled_at\":\"2026-12-10 16:01:24\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"test-5849838143-1796658649312\",\"xui_sub_id\":\"d396ccf1-62c3-4b33-a199-330b95d104ab\",\"xui_inbound_ids\":\"[99, 106, 108, 120, 126, 128, 129, 136]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/d396ccf1-62c3-4b33-a199-330b95d104ab\",\"xui_uuid\":\"8976b72e-9370-48e0-a6e4-d8cd30be1f08\",\"xui_total_bytes\":104857600,\"xui_used_bytes\":0,\"low_traffic_notified\":0,\"expiry_notified\":1,\"service_plan_id\":null,\"service_title_snapshot\":\"ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª\",\"service_config_snapshot\":\"{\\\"test\\\": true, \\\"volume_mb\\\": 100, \\\"days\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 120, 126, 128, 129, 136]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":189,\"source_status\":\"user_deleted\",\"source_user_id\":\"5849838143\"}',NULL,NULL,'1796757649','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_19','7202473748','import_7202473748_19','tun','1791019619','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','35000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=19; source_status=completed','{\"id\":19,\"user_id\":7202473748,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":35000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-10-03 09:26:59\",\"completed_at\":\"2026-10-03 09:27:00\",\"expires_at\":null,\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7202473748_1791019619907\",\"xui_sub_id\":\"98cf78b3-e7d3-4297-bd47-eb1361d594a2\",\"xui_inbound_ids\":\"[3, 6, 99, 106]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/98cf78b3-e7d3-4297-bd47-eb1361d594a2\",\"xui_uuid\":\"014aa8a0-1c5e-4bbe-b110-0ebc318692a8\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":0,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 1200, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 35000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [3, 6, 99, 106]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":19,\"source_status\":\"completed\",\"source_user_id\":\"7202473748\"}',NULL,NULL,'1797488825','[]','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_190','8647885501','import_8647885501_190','test','1796810906','ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª','0','100','MB','-30',NULL,'Imported from bot(7).db; subscription_id=190; source_status=expired','{\"id\":190,\"user_id\":8647885501,\"service_type\":\"test\",\"volume\":\"100 MB\",\"price\":0,\"duration_months\":-1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"expired\",\"admin_message_id\":null,\"created_at\":\"2026-12-09 10:08:26\",\"completed_at\":\"2026-12-09 10:08:26\",\"expires_at\":\"2026-12-10 13:38:25\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"test-8647885501-1796810905154\",\"xui_sub_id\":\"6678a25f-c558-40ca-a230-92cb655dc79f\",\"xui_inbound_ids\":\"[99, 106, 108, 120, 126, 128, 129, 136]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/6678a25f-c558-40ca-a230-92cb655dc79f\",\"xui_uuid\":\"1a9c8a38-7d33-4f86-9eac-bc08f4cdfe23\",\"xui_total_bytes\":104857600,\"xui_used_bytes\":0,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":null,\"service_title_snapshot\":\"ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª\",\"service_config_snapshot\":\"{\\\"test\\\": true, \\\"volume_mb\\\": 100, \\\"days\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 120, 126, 128, 129, 136]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":190,\"source_status\":\"expired\",\"source_user_id\":\"8647885501\"}',NULL,NULL,'1797488881','[]','end_of_time','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_191','7638051893','import_7638051893_191','tun','1796893276','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡·','18000','10','GB','-30',NULL,'Imported from bot(7).db; subscription_id=191; source_status=user_deleted','{\"id\":191,\"user_id\":7638051893,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":18000,\"duration_months\":-1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-12-10 09:01:16\",\"completed_at\":\"2026-12-10 09:01:17\",\"expires_at\":\"2026-12-11 12:31:16\",\"cancelled_at\":\"2026-12-11 09:08:24\",\"cancelled_by\":7638051893,\"cancellation_reason\":\"user_requested_delete\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7638051893_1796893276278\",\"xui_sub_id\":\"25a8ee04-01ce-4d23-bc86-c55f1b974b4e\",\"xui_inbound_ids\":\"[99, 106, 129, 157, 159]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/25a8ee04-01ce-4d23-bc86-c55f1b974b4e\",\"xui_uuid\":\"c966598a-4d7c-4d2a-b38a-9cccd667e9be\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":0,\"low_traffic_notified\":0,\"expiry_notified\":1,\"service_plan_id\":151,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡·\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡·\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 151, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 18000, \\\"duration_months\\\": -1, \\\"inbound_ids\\\": [99, 106, 129, 157, 159]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":191,\"source_status\":\"user_deleted\",\"source_user_id\":\"7638051893\"}',NULL,NULL,'1796992276','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_192','6151053530','import_6151053530_192','tun','1797050749','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡·','45302','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=192; source_status=completed','{\"id\":192,\"user_id\":6151053530,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":45302,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-12-12 04:45:49\",\"completed_at\":\"2026-12-12 04:45:50\",\"expires_at\":\"2027-01-11 08:15:49\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_6151053530_1797050749670\",\"xui_sub_id\":\"46b5dab7-9b47-4289-a701-b7dc543e4fd8\",\"xui_inbound_ids\":\"[99, 106, 129, 157]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/46b5dab7-9b47-4289-a701-b7dc543e4fd8\",\"xui_uuid\":\"a42ad0b3-53aa-4bc1-8174-727d7b8ed1a9\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":2267431581,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡·\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡·\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 45302, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129, 157]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":192,\"source_status\":\"completed\",\"source_user_id\":\"6151053530\"}',NULL,NULL,'1799655349','[]','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_193','235887912','import_235887912_193','tun','1797080739','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡·','45302','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=193; source_status=completed','{\"id\":193,\"user_id\":235887912,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":45302,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-12-12 13:05:39\",\"completed_at\":\"2026-12-12 13:05:40\",\"expires_at\":\"2027-01-11 16:35:39\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_235887912_1797080739552\",\"xui_sub_id\":\"95e14463-f6de-4b36-a69e-de752b1ac96c\",\"xui_inbound_ids\":\"[99, 106, 129, 157]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/95e14463-f6de-4b36-a69e-de752b1ac96c\",\"xui_uuid\":\"076dcde1-35c7-4852-a392-77cab37316cf\",\"xui_total_bytes\":32212254720,\"xui_used_bytes\":18683845546,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡·\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡·\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 45302, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129, 157]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":193,\"source_status\":\"completed\",\"source_user_id\":\"235887912\"}',NULL,NULL,'1799685339','[]','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_194','7050234029','import_7050234029_194','test','1797152202','ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª','0','100','MB','-30',NULL,'Imported from bot(7).db; subscription_id=194; source_status=user_deleted','{\"id\":194,\"user_id\":7050234029,\"service_type\":\"test\",\"volume\":\"100 MB\",\"price\":0,\"duration_months\":-1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-12-13 08:56:42\",\"completed_at\":\"2026-12-13 08:56:42\",\"expires_at\":\"2026-12-14 12:26:41\",\"cancelled_at\":\"2026-12-16 09:11:40\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"test-7050234029-1797152201889\",\"xui_sub_id\":\"dcb68db7-9fcf-481b-8b64-27de23f5c26f\",\"xui_inbound_ids\":\"[99, 106, 108, 120, 126, 128, 129, 136]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/dcb68db7-9fcf-481b-8b64-27de23f5c26f\",\"xui_uuid\":\"58246e68-b005-4853-a316-02511e0a2ea8\",\"xui_total_bytes\":104857600,\"xui_used_bytes\":166655061,\"low_traffic_notified\":1,\"expiry_notified\":1,\"service_plan_id\":null,\"service_title_snapshot\":\"ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª\",\"service_config_snapshot\":\"{\\\"test\\\": true, \\\"volume_mb\\\": 100, \\\"days\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 120, 126, 128, 129, 136]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":194,\"source_status\":\"user_deleted\",\"source_user_id\":\"7050234029\"}',NULL,NULL,'1797251201','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_195','7861656775','import_7861656775_195','tun','1797172440','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡·','45302','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=195; source_status=user_deleted','{\"id\":195,\"user_id\":7861656775,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":45302,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-12-13 14:34:00\",\"completed_at\":\"2026-12-13 14:34:01\",\"expires_at\":\"2027-01-12 18:04:00\",\"cancelled_at\":\"2026-12-16 12:15:17\",\"cancelled_by\":7861656775,\"cancellation_reason\":\"user_requested_delete\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7861656775_1797172440475\",\"xui_sub_id\":\"f45715f1-c193-4957-826e-834e7801d7ce\",\"xui_inbound_ids\":\"[99, 106, 129, 157]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/f45715f1-c193-4957-826e-834e7801d7ce\",\"xui_uuid\":\"5374c7f5-da2b-49b0-aa62-90eaafa6a30e\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":10737566898,\"low_traffic_notified\":1,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡·\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡·\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 45302, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129, 157]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":195,\"source_status\":\"user_deleted\",\"source_user_id\":\"7861656775\"}',NULL,NULL,'1799777040','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_196','8971223780','import_8971223780_196','tunn','1797251147','ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µðŸ‡«ðŸ‡·','112500','50','GB','30',NULL,'Imported from bot(7).db; subscription_id=196; source_status=completed','{\"id\":196,\"user_id\":8971223780,\"service_type\":\"tunn\",\"volume\":\"50G\",\"price\":112500,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-12-14 12:25:47\",\"completed_at\":\"2026-12-14 12:25:49\",\"expires_at\":\"2027-01-13 15:55:47\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_8971223780_1797251147480\",\"xui_sub_id\":\"6d147a75-cd72-407f-a718-60a4c13ce30f\",\"xui_inbound_ids\":\"[99, 106, 108, 126, 128, 129, 157, 161]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/6d147a75-cd72-407f-a718-60a4c13ce30f\",\"xui_uuid\":\"44839490-a401-4854-8f94-c9abc04e19ca\",\"xui_total_bytes\":53687091200,\"xui_used_bytes\":3849356154,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":150,\"service_title_snapshot\":\"ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µðŸ‡«ðŸ‡·\",\"service_config_snapshot\":\"{\\\"service_id\\\": 67, \\\"code\\\": \\\"tunn\\\", \\\"title\\\": \\\"ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µðŸ‡«ðŸ‡·\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 0, \\\"extra_gb_price\\\": 0, \\\"plan_id\\\": 150, \\\"volume\\\": \\\"50G\\\", \\\"price\\\": 112500, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 126, 128, 129, 157, 161]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":196,\"source_status\":\"completed\",\"source_user_id\":\"8971223780\"}',NULL,NULL,'1799855747','[]','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_197','8240110927','import_8240110927_197','test','1797276573','ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª','0','100','MB','-30',NULL,'Imported from bot(7).db; subscription_id=197; source_status=expired','{\"id\":197,\"user_id\":8240110927,\"service_type\":\"test\",\"volume\":\"100 MB\",\"price\":0,\"duration_months\":-1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"expired\",\"admin_message_id\":null,\"created_at\":\"2026-12-14 19:29:33\",\"completed_at\":\"2026-12-14 19:29:33\",\"expires_at\":\"2026-12-15 22:59:29\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"test-8240110927-1797276569360\",\"xui_sub_id\":\"8b31c534-b4d7-4b70-bfcf-90066cc17067\",\"xui_inbound_ids\":\"[99, 106, 108, 120, 126, 128, 129, 136]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/8b31c534-b4d7-4b70-bfcf-90066cc17067\",\"xui_uuid\":\"9de4aa3f-158d-4354-9b3b-3cca47647628\",\"xui_total_bytes\":104857600,\"xui_used_bytes\":109733441,\"low_traffic_notified\":1,\"expiry_notified\":1,\"service_plan_id\":null,\"service_title_snapshot\":\"ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª\",\"service_config_snapshot\":\"{\\\"test\\\": true, \\\"volume_mb\\\": 100, \\\"days\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 120, 126, 128, 129, 136]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":197,\"source_status\":\"expired\",\"source_user_id\":\"8240110927\"}',NULL,NULL,'1797488881','[]','end_of_time','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_198','8240110927','import_8240110927_198','tunn','1797277029','ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µðŸ‡«ðŸ‡·','70313','20','GB','30',NULL,'Imported from bot(7).db; subscription_id=198; source_status=completed','{\"id\":198,\"user_id\":8240110927,\"service_type\":\"tunn\",\"volume\":\"20G\",\"price\":70313,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-12-14 19:37:09\",\"completed_at\":\"2026-12-14 19:37:26\",\"expires_at\":\"2027-01-13 23:07:09\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_8240110927_1797277029313\",\"xui_sub_id\":\"6227d7ff-d02c-4b5c-8f4e-7d6a872dbe16\",\"xui_inbound_ids\":\"[99, 106, 108, 126, 128, 129, 157, 161]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/6227d7ff-d02c-4b5c-8f4e-7d6a872dbe16\",\"xui_uuid\":\"5fe0036f-107a-40ea-8262-40b16c530aba\",\"xui_total_bytes\":21474836480,\"xui_used_bytes\":3972181228,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":147,\"service_title_snapshot\":\"ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µðŸ‡«ðŸ‡·\",\"service_config_snapshot\":\"{\\\"service_id\\\": 67, \\\"code\\\": \\\"tunn\\\", \\\"title\\\": \\\"ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µðŸ‡«ðŸ‡·\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 0, \\\"extra_gb_price\\\": 0, \\\"plan_id\\\": 147, \\\"volume\\\": \\\"20G\\\", \\\"price\\\": 70313, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 126, 128, 129, 157, 161]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":198,\"source_status\":\"completed\",\"source_user_id\":\"8240110927\"}',NULL,NULL,'1799881629','[]','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_199','8571524428','import_8571524428_199','test','1797280557','ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª','0','100','MB','-30',NULL,'Imported from bot(7).db; subscription_id=199; source_status=expired','{\"id\":199,\"user_id\":8571524428,\"service_type\":\"test\",\"volume\":\"100 MB\",\"price\":0,\"duration_months\":-1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"expired\",\"admin_message_id\":null,\"created_at\":\"2026-12-14 20:35:57\",\"completed_at\":\"2026-12-14 20:35:57\",\"expires_at\":\"2026-12-16 00:05:52\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"test-8571524428-1797280552411\",\"xui_sub_id\":\"6161b152-77da-401f-86a0-357f17f84627\",\"xui_inbound_ids\":\"[99, 106, 108, 120, 126, 128, 129, 136]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/6161b152-77da-401f-86a0-357f17f84627\",\"xui_uuid\":\"62b409e8-4ed3-418a-8fc4-d096cb42365e\",\"xui_total_bytes\":104857600,\"xui_used_bytes\":124047885,\"low_traffic_notified\":1,\"expiry_notified\":1,\"service_plan_id\":null,\"service_title_snapshot\":\"ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª\",\"service_config_snapshot\":\"{\\\"test\\\": true, \\\"volume_mb\\\": 100, \\\"days\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 120, 126, 128, 129, 136]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":199,\"source_status\":\"expired\",\"source_user_id\":\"8571524428\"}',NULL,NULL,'1797488881','[]','end_of_time','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_2','8454255895','import_8454255895_2','usaa','1788723185','usaa','25000','10','GB','30','vless://fcfc464a-22f2-4ab5-95aa-c08885a9896c@mysite.biastore.ir:443?security=tls&sni=sni.biastore.ir&alpn=h2,http/1.1&fp=chrome&type=ws&path=/&host=sni.biastore.ir&encryption=none#Type-CDN%F0%9F%87%B9%F0%9F%87%B7%7C@Aria_Victor%7C30G%F0%9F%87%B3%F0%9F%87%B1\nvless://fcfc464a-22f2-4ab5-95aa-c08885a9896c@162.159.81.141:443?security=tls&sni=sni.biastore.ir&alpn=h2,http/1.1&fp=chrome&type=ws&path=/&host=sni.biastore.ir&encryption=none#Type-CDN%F0%9F%87%B9%F0%9F%87%B7%7C@Aria_Victor%7C30G%F0%9F%87%B3%F0%9F%87%B1\nvless://fcfc464a-22f2-4ab5-95aa-c08885a9896c@104.24.41.98:443?security=tls&sni=sni.biastore.ir&alpn=h2,http/1.1&fp=chrome&type=ws&path=/&host=sni.biastore.ir&encryption=none#Type-CDN%F0%9F%87%B9%F0%9F%87%B7%7C@Aria_Victor%7C30G%F0%9F%87%B3%F0%9F%87%B1\nvless://fcfc464a-22f2-4ab5-95aa-c08885a9896c@tun.biastore.ir:8442?security=tls&sni=blog.biastore.ir&alpn=h2,http/1.1&fp=chrome&type=tcp&encryption=none#Tunnel-%F0%9F%87%B9%F0%9F%87%B7%7C@Aria_Victor%7C30G%F0%9F%87%B3%F0%9F%87%B1\nvless://fcfc464a-22f2-4ab5-95aa-c08885a9896c@blog.biastore.ir:8443?security=reality&sni=www.speedtest.net&fp=qq&pbk=b8E5QQeTcJU32I7MByl_Ms_KFgkQBoH2SCOoiOb8phg&sid=3be58ecf&spx=/DkOVjUUEz73UmVE&type=tcp&encryption=none#Type-R3%F0%9F%87%B9%F0%9F%87%B7%7C@Aria_Victor%7C30G%F0%9F%87%B3%F0%9F%87%B1\nvless://fcfc464a-22f2-4ab5-95aa-c08885a9896c@nl.biastore.ir:49511?security=reality&sni=intel.com&fp=chrome&pbk=UZjws7AxcJRgk3ncvkafZZlLZnfNydqq0XthKfABMQw&sid=8ad3ca194d1fcc&spx=/H5MlFeqwA8GAMP5&type=tcp&encryption=none#R%7C%F0%9F%87%B3%F0%9F%87%B1%7C@Aria_Victor%7C30G%F0%9F%87%B3%F0%9F%87%B1\nvless://fcfc464a-22f2-4ab5-95aa-c08885a9896c@nl.biastore.ir:36549?security=reality&sni=speedtest.net&fp=chrome&pbk=wBWkKwx7PIqudL5tByUXl5mcugVAe-SYq6iaOEZM7y4&sid=c09fab&spx=/nwl9QawdRCEsBOW&type=tcp&encryption=none#R2%7C%F0%9F%87%B3%F0%9F%87%B1%7C@Aria_Victor%7C30G%F0%9F%87%B3%F0%9F%87%B1\nvless://fcfc464a-22f2-4ab5-95aa-c08885a9896c@nl.biastore.ir:8458?security=reality&sni=parsvds.com&fp=chrome&pbk=6XAhJf2PakUMcM1kDNqPzP-h4pk90-YbztZN9k7UYSE&sid=e2b671327a8aa7&spx=/iiRRdCgXi4OTdXh&type=tcp&encryption=none#R3%7C%F0%9F%87%B3%F0%9F%87%B1%7C@Aria_Victor%7C30G%F0%9F%87%B3%F0%9F%87%B1\nvless://fcfc464a-22f2-4ab5-95aa-c08885a9896c@de.biastore.ir:49512?security=reality&sni=www.intel.com&fp=chrome&pbk=UZjws7AxcJRgk3ncvkafZZlLZnfNydqq0XthKfABMQw&sid=b959f9&spx=/DbuNVb124X8Smnh&type=tcp&encryption=none#R%7C%F0%9F%87%A9%F0%9F%87%AA%7C@Aria_Victor%7C30G%F0%9F%87%B3%F0%9F%87%B1\nvless://fcfc464a-22f2-4ab5-95aa-c08885a9896c@de.biastore.ir:36550?security=reality&sni=ookla.com&fp=chrome&pbk=wBWkKwx7PIqudL5tByUXl5mcugVAe-SYq6iaOEZM7y4&sid=0ea2ef87&spx=/2paM5EI0VBgySyp&type=tcp&encryption=none#R2%7C%F0%9F%87%A9%F0%9F%87%AA%7C@Aria_Victor%7C30G%F0%9F%87%B3%F0%9F%87%B1\nvless://fcfc464a-22f2-4ab5-95aa-c08885a9896c@de.biastore.ir:8454?security=reality&sni=parsvds.com&fp=chrome&pbk=6XAhJf2PakUMcM1kDNqPzP-h4pk90-YbztZN9k7UYSE&sid=5b348df5d1e836d7&spx=/hXMjMoiQv8hDgMN&type=tcp&encryption=none#R3%7C%F0%9F%87%A9%F0%9F%87%AA%7C@Aria_Victor%7C30G%F0%9F%87%B3%F0%9F%87%B1\nvless://fcfc464a-22f2-4ab5-95aa-c08885a9896c@po.biastore.ir:49517?security=reality&sni=www.intel.com&fp=chrome&pbk=UZjws7AxcJRgk3ncvkafZZlLZnfNydqq0XthKfABMQw&sid=8ad3ca194d1fcc&spx=/HbJmciZTeUqiSkf&type=tcp&encryption=none#R%7C%F0%9F%87%B5%F0%9F%87%B1%7C@Aria_Victor%7C30G%F0%9F%87%B3%F0%9F%87%B1\nvless://fcfc464a-22f2-4ab5-95aa-c08885a9896c@po.biastore.ir:36555?security=reality&sni=speedtestcustom.com&fp=chrome&pbk=wBWkKwx7PIqudL5tByUXl5mcugVAe-SYq6iaOEZM7y4&sid=0ea2ef87&spx=/PraEuFVqttbhjJN&type=tcp&encryption=none#R2%7C%F0%9F%87%B5%F0%9F%87%B1%7C@Aria_Victor%7C30G%F0%9F%87%B3%F0%9F%87%B1\nvless://fcfc464a-22f2-4ab5-95aa-c08885a9896c@po.biastore.ir:8460?security=reality&sni=parsvds.com&fp=chrome&pbk=6XAhJf2PakUMcM1kDNqPzP-h4pk90-YbztZN9k7UYSE&sid=85bae1b819&spx=/z4w4fS3WPOUvhrN&type=tcp&encryption=none#R3%7C%F0%9F%87%B5%F0%9F%87%B1%7C@Aria_Victor%7C30G%F0%9F%87%B3%F0%9F%87%B1','Imported from bot(7).db; subscription_id=2; source_status=user_deleted','{\"id\":2,\"user_id\":8454255895,\"service_type\":\"usaa\",\"volume\":\"10G\",\"price\":25000,\"duration_months\":1,\"subscription_text\":\"vless://fcfc464a-22f2-4ab5-95aa-c08885a9896c@mysite.biastore.ir:443?security=tls&sni=sni.biastore.ir&alpn=h2,http/1.1&fp=chrome&type=ws&path=/&host=sni.biastore.ir&encryption=none#Type-CDN%F0%9F%87%B9%F0%9F%87%B7%7C@Aria_Victor%7C30G%F0%9F%87%B3%F0%9F%87%B1\\nvless://fcfc464a-22f2-4ab5-95aa-c08885a9896c@162.159.81.141:443?security=tls&sni=sni.biastore.ir&alpn=h2,http/1.1&fp=chrome&type=ws&path=/&host=sni.biastore.ir&encryption=none#Type-CDN%F0%9F%87%B9%F0%9F%87%B7%7C@Aria_Victor%7C30G%F0%9F%87%B3%F0%9F%87%B1\\nvless://fcfc464a-22f2-4ab5-95aa-c08885a9896c@104.24.41.98:443?security=tls&sni=sni.biastore.ir&alpn=h2,http/1.1&fp=chrome&type=ws&path=/&host=sni.biastore.ir&encryption=none#Type-CDN%F0%9F%87%B9%F0%9F%87%B7%7C@Aria_Victor%7C30G%F0%9F%87%B3%F0%9F%87%B1\\nvless://fcfc464a-22f2-4ab5-95aa-c08885a9896c@tun.biastore.ir:8442?security=tls&sni=blog.biastore.ir&alpn=h2,http/1.1&fp=chrome&type=tcp&encryption=none#Tunnel-%F0%9F%87%B9%F0%9F%87%B7%7C@Aria_Victor%7C30G%F0%9F%87%B3%F0%9F%87%B1\\nvless://fcfc464a-22f2-4ab5-95aa-c08885a9896c@blog.biastore.ir:8443?security=reality&sni=www.speedtest.net&fp=qq&pbk=b8E5QQeTcJU32I7MByl_Ms_KFgkQBoH2SCOoiOb8phg&sid=3be58ecf&spx=/DkOVjUUEz73UmVE&type=tcp&encryption=none#Type-R3%F0%9F%87%B9%F0%9F%87%B7%7C@Aria_Victor%7C30G%F0%9F%87%B3%F0%9F%87%B1\\nvless://fcfc464a-22f2-4ab5-95aa-c08885a9896c@nl.biastore.ir:49511?security=reality&sni=intel.com&fp=chrome&pbk=UZjws7AxcJRgk3ncvkafZZlLZnfNydqq0XthKfABMQw&sid=8ad3ca194d1fcc&spx=/H5MlFeqwA8GAMP5&type=tcp&encryption=none#R%7C%F0%9F%87%B3%F0%9F%87%B1%7C@Aria_Victor%7C30G%F0%9F%87%B3%F0%9F%87%B1\\nvless://fcfc464a-22f2-4ab5-95aa-c08885a9896c@nl.biastore.ir:36549?security=reality&sni=speedtest.net&fp=chrome&pbk=wBWkKwx7PIqudL5tByUXl5mcugVAe-SYq6iaOEZM7y4&sid=c09fab&spx=/nwl9QawdRCEsBOW&type=tcp&encryption=none#R2%7C%F0%9F%87%B3%F0%9F%87%B1%7C@Aria_Victor%7C30G%F0%9F%87%B3%F0%9F%87%B1\\nvless://fcfc464a-22f2-4ab5-95aa-c08885a9896c@nl.biastore.ir:8458?security=reality&sni=parsvds.com&fp=chrome&pbk=6XAhJf2PakUMcM1kDNqPzP-h4pk90-YbztZN9k7UYSE&sid=e2b671327a8aa7&spx=/iiRRdCgXi4OTdXh&type=tcp&encryption=none#R3%7C%F0%9F%87%B3%F0%9F%87%B1%7C@Aria_Victor%7C30G%F0%9F%87%B3%F0%9F%87%B1\\nvless://fcfc464a-22f2-4ab5-95aa-c08885a9896c@de.biastore.ir:49512?security=reality&sni=www.intel.com&fp=chrome&pbk=UZjws7AxcJRgk3ncvkafZZlLZnfNydqq0XthKfABMQw&sid=b959f9&spx=/DbuNVb124X8Smnh&type=tcp&encryption=none#R%7C%F0%9F%87%A9%F0%9F%87%AA%7C@Aria_Victor%7C30G%F0%9F%87%B3%F0%9F%87%B1\\nvless://fcfc464a-22f2-4ab5-95aa-c08885a9896c@de.biastore.ir:36550?security=reality&sni=ookla.com&fp=chrome&pbk=wBWkKwx7PIqudL5tByUXl5mcugVAe-SYq6iaOEZM7y4&sid=0ea2ef87&spx=/2paM5EI0VBgySyp&type=tcp&encryption=none#R2%7C%F0%9F%87%A9%F0%9F%87%AA%7C@Aria_Victor%7C30G%F0%9F%87%B3%F0%9F%87%B1\\nvless://fcfc464a-22f2-4ab5-95aa-c08885a9896c@de.biastore.ir:8454?security=reality&sni=parsvds.com&fp=chrome&pbk=6XAhJf2PakUMcM1kDNqPzP-h4pk90-YbztZN9k7UYSE&sid=5b348df5d1e836d7&spx=/hXMjMoiQv8hDgMN&type=tcp&encryption=none#R3%7C%F0%9F%87%A9%F0%9F%87%AA%7C@Aria_Victor%7C30G%F0%9F%87%B3%F0%9F%87%B1\\nvless://fcfc464a-22f2-4ab5-95aa-c08885a9896c@po.biastore.ir:49517?security=reality&sni=www.intel.com&fp=chrome&pbk=UZjws7AxcJRgk3ncvkafZZlLZnfNydqq0XthKfABMQw&sid=8ad3ca194d1fcc&spx=/HbJmciZTeUqiSkf&type=tcp&encryption=none#R%7C%F0%9F%87%B5%F0%9F%87%B1%7C@Aria_Victor%7C30G%F0%9F%87%B3%F0%9F%87%B1\\nvless://fcfc464a-22f2-4ab5-95aa-c08885a9896c@po.biastore.ir:36555?security=reality&sni=speedtestcustom.com&fp=chrome&pbk=wBWkKwx7PIqudL5tByUXl5mcugVAe-SYq6iaOEZM7y4&sid=0ea2ef87&spx=/PraEuFVqttbhjJN&type=tcp&encryption=none#R2%7C%F0%9F%87%B5%F0%9F%87%B1%7C@Aria_Victor%7C30G%F0%9F%87%B3%F0%9F%87%B1\\nvless://fcfc464a-22f2-4ab5-95aa-c08885a9896c@po.biastore.ir:8460?security=reality&sni=parsvds.com&fp=chrome&pbk=6XAhJf2PakUMcM1kDNqPzP-h4pk90-YbztZN9k7UYSE&sid=85bae1b819&spx=/z4w4fS3WPOUvhrN&type=tcp&encryption=none#R3%7C%F0%9F%87%B5%F0%9F%87%B1%7C@Aria_Victor%7C30G%F0%9F%87%B3%F0%9F%87%B1\",\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":7239,\"created_at\":\"2026-09-06 19:33:05\",\"completed_at\":\"2026-09-06 19:37:49\",\"expires_at\":\"2026-10-06 23:07:49\",\"cancelled_at\":\"2026-11-04 10:37:33\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":null,\"xui_sub_id\":null,\"xui_inbound_ids\":null,\"xui_subscription_url\":null,\"xui_uuid\":null,\"xui_total_bytes\":null,\"xui_used_bytes\":null,\"low_traffic_notified\":0,\"expiry_notified\":1,\"service_plan_id\":null,\"service_title_snapshot\":null,\"service_config_snapshot\":null,\"source_database\":\"bot(7).db\",\"source_subscription_id\":2,\"source_status\":\"user_deleted\",\"source_user_id\":\"8454255895\"}',NULL,NULL,'1791328069','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_20','6577534150','import_6577534150_20','test','1791142724','Test','5000','1','GB','30',NULL,'Imported from bot(7).db; subscription_id=20; source_status=user_deleted','{\"id\":20,\"user_id\":6577534150,\"service_type\":\"test\",\"volume\":\"1G\",\"price\":5000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-04 19:38:44\",\"completed_at\":\"2026-10-04 19:38:49\",\"expires_at\":\"2026-11-03 23:08:44\",\"cancelled_at\":\"2026-11-07 15:13:48\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_6577534150_1791142724277\",\"xui_sub_id\":\"983c307b-5b3d-4f2e-b15e-34c4ead10dc0\",\"xui_inbound_ids\":\"[99, 104, 106]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/983c307b-5b3d-4f2e-b15e-34c4ead10dc0\",\"xui_uuid\":\"be362d33-8d30-426b-a5c1-2e4140a08453\",\"xui_total_bytes\":1073741824,\"xui_used_bytes\":73770022,\"low_traffic_notified\":0,\"expiry_notified\":1,\"service_plan_id\":137,\"service_title_snapshot\":\"Test\",\"service_config_snapshot\":\"{\\\"service_id\\\": 62, \\\"code\\\": \\\"test\\\", \\\"title\\\": \\\"Test\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 0, \\\"extra_gb_price\\\": 0, \\\"plan_id\\\": 137, \\\"volume\\\": \\\"1G\\\", \\\"price\\\": 5000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 104, 106]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":20,\"source_status\":\"user_deleted\",\"source_user_id\":\"6577534150\"}',NULL,NULL,'1793747324','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_200','8571524428','import_8571524428_200','tun','1797282339','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡·','33977','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=200; source_status=completed','{\"id\":200,\"user_id\":8571524428,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":33977,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-12-14 21:05:39\",\"completed_at\":\"2026-12-14 21:05:39\",\"expires_at\":\"2027-01-14 00:35:39\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_8571524428_1797282339279\",\"xui_sub_id\":\"ee72dca7-f9da-401a-92f7-b5446f031e59\",\"xui_inbound_ids\":\"[99, 106, 129, 157]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/ee72dca7-f9da-401a-92f7-b5446f031e59\",\"xui_uuid\":\"04b60b71-24c5-4e6b-94a8-1bb588cc7933\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":5331839318,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡·\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡·\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 33977, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129, 157]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":200,\"source_status\":\"completed\",\"source_user_id\":\"8571524428\"}',NULL,NULL,'1799886939','[]','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_201','7222965297','import_7222965297_201','test','1797296204','ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª','0','100','MB','-30',NULL,'Imported from bot(7).db; subscription_id=201; source_status=user_deleted','{\"id\":201,\"user_id\":7222965297,\"service_type\":\"test\",\"volume\":\"100 MB\",\"price\":0,\"duration_months\":-1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-12-15 00:56:44\",\"completed_at\":\"2026-12-15 00:56:44\",\"expires_at\":\"2026-12-16 04:26:43\",\"cancelled_at\":\"2026-12-16 04:20:26\",\"cancelled_by\":7222965297,\"cancellation_reason\":\"user_requested_delete\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"test-7222965297-1797296203711\",\"xui_sub_id\":\"71cb1c64-7055-4853-81c4-67fdf16acafe\",\"xui_inbound_ids\":\"[99, 106, 108, 120, 126, 128, 129, 136]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/71cb1c64-7055-4853-81c4-67fdf16acafe\",\"xui_uuid\":\"6f76b218-4a11-492d-a9b0-2288bd2b7342\",\"xui_total_bytes\":104857600,\"xui_used_bytes\":129013088,\"low_traffic_notified\":1,\"expiry_notified\":1,\"service_plan_id\":null,\"service_title_snapshot\":\"ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª\",\"service_config_snapshot\":\"{\\\"test\\\": true, \\\"volume_mb\\\": 100, \\\"days\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 120, 126, 128, 129, 136]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":201,\"source_status\":\"user_deleted\",\"source_user_id\":\"7222965297\"}',NULL,NULL,'1797395203','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_202','7222965297','import_7222965297_202','tunn','1797307722','ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µðŸ‡«ðŸ‡·','36563','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=202; source_status=completed','{\"id\":202,\"user_id\":7222965297,\"service_type\":\"tunn\",\"volume\":\"10G\",\"price\":36563,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-12-15 04:08:42\",\"completed_at\":\"2026-12-15 04:08:43\",\"expires_at\":\"2027-01-14 07:38:42\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7222965297_1797307722383\",\"xui_sub_id\":\"a79ab6b8-6e14-4231-824f-fe9a0709fb94\",\"xui_inbound_ids\":\"[99, 106, 108, 126, 128, 129, 157, 161]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/a79ab6b8-6e14-4231-824f-fe9a0709fb94\",\"xui_uuid\":\"71916871-25d0-40c2-ac08-7f0ee9ce3e8e\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":248185499,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":146,\"service_title_snapshot\":\"ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µðŸ‡«ðŸ‡·\",\"service_config_snapshot\":\"{\\\"service_id\\\": 67, \\\"code\\\": \\\"tunn\\\", \\\"title\\\": \\\"ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µðŸ‡«ðŸ‡·\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 0, \\\"extra_gb_price\\\": 0, \\\"plan_id\\\": 146, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 36563, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 126, 128, 129, 157, 161]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":202,\"source_status\":\"completed\",\"source_user_id\":\"7222965297\"}',NULL,NULL,'1799912322','[]','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_203','7861656775','import_7861656775_203','tun','1797348377','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡·','33977','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=203; source_status=completed','{\"id\":203,\"user_id\":7861656775,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":33977,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-12-15 15:26:17\",\"completed_at\":\"2026-12-15 15:26:17\",\"expires_at\":\"2027-01-14 18:56:17\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7861656775_1797348377182\",\"xui_sub_id\":\"6d64464c-1875-4310-908a-5cea2d8081c4\",\"xui_inbound_ids\":\"[99, 106, 129, 157]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/6d64464c-1875-4310-908a-5cea2d8081c4\",\"xui_uuid\":\"3ccbf548-b0f5-4124-9e11-ef843674a297\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":546235711,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡·\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡·\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 33977, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129, 157]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":203,\"source_status\":\"completed\",\"source_user_id\":\"7861656775\"}',NULL,NULL,'1799952977','[]','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_204','8971223780','import_8971223780_204','tunn','1797357833','ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µðŸ‡«ðŸ‡·','46875','20','GB','30',NULL,'Imported from bot(7).db; subscription_id=204; source_status=completed','{\"id\":204,\"user_id\":8971223780,\"service_type\":\"tunn\",\"volume\":\"20G\",\"price\":46875,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-12-15 18:03:53\",\"completed_at\":\"2026-12-15 18:03:59\",\"expires_at\":\"2027-01-14 21:33:53\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_8971223780_1797357833318\",\"xui_sub_id\":\"8df515e1-0e23-488b-a9b5-6f92ff627a8d\",\"xui_inbound_ids\":\"[99, 106, 108, 126, 128, 129, 157, 161]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/8df515e1-0e23-488b-a9b5-6f92ff627a8d\",\"xui_uuid\":\"56f46015-08ea-43f5-8790-db0ac3f9fc47\",\"xui_total_bytes\":21474836480,\"xui_used_bytes\":92257,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":147,\"service_title_snapshot\":\"ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µðŸ‡«ðŸ‡·\",\"service_config_snapshot\":\"{\\\"service_id\\\": 67, \\\"code\\\": \\\"tunn\\\", \\\"title\\\": \\\"ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µðŸ‡«ðŸ‡·\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 0, \\\"extra_gb_price\\\": 0, \\\"plan_id\\\": 147, \\\"volume\\\": \\\"20G\\\", \\\"price\\\": 46875, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 126, 128, 129, 157, 161]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":204,\"source_status\":\"completed\",\"source_user_id\":\"8971223780\"}',NULL,NULL,'1799962433','[]','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_205','834025990','import_834025990_205','tun','1797407808','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡·','165528','50','GB','30',NULL,'Imported from bot(7).db; subscription_id=205; source_status=completed','{\"id\":205,\"user_id\":834025990,\"service_type\":\"tun\",\"volume\":\"50G\",\"price\":165528,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-12-16 07:56:48\",\"completed_at\":\"2026-12-16 07:56:48\",\"expires_at\":\"2027-01-15 11:26:48\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_834025990_1797407808337\",\"xui_sub_id\":\"3199b8a0-385f-4dd4-9cea-b8896aeab636\",\"xui_inbound_ids\":\"[99, 106, 129, 157]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/3199b8a0-385f-4dd4-9cea-b8896aeab636\",\"xui_uuid\":\"fdb225cd-2278-423b-8eee-1fe0cfbaffef\",\"xui_total_bytes\":53687091200,\"xui_used_bytes\":624824640,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":107,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡·\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡·\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 107, \\\"volume\\\": \\\"50G\\\", \\\"price\\\": 165528, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129, 157]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":205,\"source_status\":\"completed\",\"source_user_id\":\"834025990\"}',NULL,NULL,'1800012408','[]','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_206','8971223780','import_8971223780_206','tunn','1797421219','ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µðŸ‡«ðŸ‡·','67500','30','GB','30',NULL,'Imported from bot(7).db; subscription_id=206; source_status=completed','{\"id\":206,\"user_id\":8971223780,\"service_type\":\"tunn\",\"volume\":\"30G\",\"price\":67500,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-12-16 11:40:19\",\"completed_at\":\"2026-12-16 11:40:20\",\"expires_at\":\"2027-01-15 15:10:19\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_8971223780_1797421219235\",\"xui_sub_id\":\"e15500c9-a956-47b3-b202-39b0d756cb15\",\"xui_inbound_ids\":\"[99, 106, 108, 126, 128, 129, 157, 161]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/e15500c9-a956-47b3-b202-39b0d756cb15\",\"xui_uuid\":\"758c0dfe-f1e0-4b68-9b02-c876a42226f3\",\"xui_total_bytes\":32212254720,\"xui_used_bytes\":72474731,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":148,\"service_title_snapshot\":\"ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µðŸ‡«ðŸ‡·\",\"service_config_snapshot\":\"{\\\"service_id\\\": 67, \\\"code\\\": \\\"tunn\\\", \\\"title\\\": \\\"ðŸ§© Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿ðŸ‡¯ðŸ‡µðŸ‡«ðŸ‡·\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 0, \\\"extra_gb_price\\\": 0, \\\"plan_id\\\": 148, \\\"volume\\\": \\\"30G\\\", \\\"price\\\": 67500, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 126, 128, 129, 157, 161]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":206,\"source_status\":\"completed\",\"source_user_id\":\"8971223780\"}',NULL,NULL,'1800025819','[]','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_21','920038735','import_920038735_21','tunnelpro','1791272435','TunnelâºðŸ‡©ðŸ‡ªðŸ‡³ðŸ‡±ðŸ‡¹ðŸ‡·ðŸ‡ºðŸ‡¸ðŸ‡§ðŸ‡¬ðŸ‡¬ðŸ‡§','60000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=21; source_status=completed','{\"id\":21,\"user_id\":920038735,\"service_type\":\"tunnelpro\",\"volume\":\"10G\",\"price\":60000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-10-06 07:40:35\",\"completed_at\":\"2026-10-06 07:40:36\",\"expires_at\":null,\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_920038735_1791272435322\",\"xui_sub_id\":\"cdb90ce5-639d-455f-9598-6cd4fa935bc3\",\"xui_inbound_ids\":\"[99, 104, 106, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/cdb90ce5-639d-455f-9598-6cd4fa935bc3\",\"xui_uuid\":\"f69975ae-1ab7-490e-bda4-274ba0417e5e\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":0,\"low_traffic_notified\":1,\"expiry_notified\":0,\"service_plan_id\":138,\"service_title_snapshot\":\"TunnelâºðŸ‡©ðŸ‡ªðŸ‡³ðŸ‡±ðŸ‡¹ðŸ‡·ðŸ‡ºðŸ‡¸ðŸ‡§ðŸ‡¬ðŸ‡¬ðŸ‡§\",\"service_config_snapshot\":\"{\\\"service_id\\\": 63, \\\"code\\\": \\\"tunnelpro\\\", \\\"title\\\": \\\"TunnelâºðŸ‡©ðŸ‡ªðŸ‡³ðŸ‡±ðŸ‡¹ðŸ‡·ðŸ‡ºðŸ‡¸ðŸ‡§ðŸ‡¬ðŸ‡¬ðŸ‡§\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 1200, \\\"extra_gb_price\\\": 5000, \\\"plan_id\\\": 138, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 60000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 104, 106, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":21,\"source_status\":\"completed\",\"source_user_id\":\"920038735\"}',NULL,NULL,'1797488881','[]','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_22','235887912','import_235887912_22','tun','1791297764','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','35000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=22; source_status=user_deleted','{\"id\":22,\"user_id\":235887912,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":35000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-06 14:42:44\",\"completed_at\":\"2026-10-06 14:42:45\",\"expires_at\":\"2026-11-05 18:12:44\",\"cancelled_at\":\"2026-11-07 15:13:49\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_235887912_1791297764799\",\"xui_sub_id\":\"87e55492-9fb1-4c0e-b92f-449bf6107ea8\",\"xui_inbound_ids\":\"[3, 6, 99, 106]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/87e55492-9fb1-4c0e-b92f-449bf6107ea8\",\"xui_uuid\":\"c95756cb-77f1-4a1e-be62-6aac16a5b864\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":10740705194,\"low_traffic_notified\":1,\"expiry_notified\":1,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 1200, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 35000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [3, 6, 99, 106]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":22,\"source_status\":\"user_deleted\",\"source_user_id\":\"235887912\"}',NULL,NULL,'1793902364','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_23','7861656775','import_7861656775_23','tun','1791318931','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','35000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=23; source_status=user_deleted','{\"id\":23,\"user_id\":7861656775,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":35000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-06 20:35:31\",\"completed_at\":\"2026-10-06 20:35:33\",\"expires_at\":null,\"cancelled_at\":\"2026-11-13 15:01:25\",\"cancelled_by\":7861656775,\"cancellation_reason\":\"user_requested_delete\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7861656775_1791318931919\",\"xui_sub_id\":\"d5tg6osia8srnaxz\",\"xui_inbound_ids\":\"[3, 6, 99, 106]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/d5tg6osia8srnaxz\",\"xui_uuid\":\"24186a78-a91f-49bd-bb16-8790af4b9be9\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":0,\"low_traffic_notified\":1,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 1200, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 35000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [3, 6, 99, 106]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":23,\"source_status\":\"user_deleted\",\"source_user_id\":\"7861656775\"}',NULL,NULL,'0','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_24','7507313082','import_7507313082_24','tunnelpro','1791383326','TunnelâºðŸ‡©ðŸ‡ªðŸ‡³ðŸ‡±ðŸ‡¹ðŸ‡·ðŸ‡ºðŸ‡¸ðŸ‡§ðŸ‡¬ðŸ‡¬ðŸ‡§','50000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=24; source_status=user_deleted','{\"id\":24,\"user_id\":7507313082,\"service_type\":\"tunnelpro\",\"volume\":\"10G\",\"price\":50000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-07 14:28:46\",\"completed_at\":\"2026-10-07 14:28:49\",\"expires_at\":\"2026-11-06 17:58:46\",\"cancelled_at\":\"2026-11-04 19:28:32\",\"cancelled_by\":7507313082,\"cancellation_reason\":\"user_requested_delete\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7507313082_1791383326053\",\"xui_sub_id\":\"a9d2b823-2394-480d-af95-c1ae062b2f8d\",\"xui_inbound_ids\":\"[99, 104, 106, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/a9d2b823-2394-480d-af95-c1ae062b2f8d\",\"xui_uuid\":\"5f385e05-db0e-4b76-a1cc-59a322cdcbba\",\"xui_total_bytes\":31138512896,\"xui_used_bytes\":31139207776,\"low_traffic_notified\":1,\"expiry_notified\":0,\"service_plan_id\":138,\"service_title_snapshot\":\"TunnelâºðŸ‡©ðŸ‡ªðŸ‡³ðŸ‡±ðŸ‡¹ðŸ‡·ðŸ‡ºðŸ‡¸ðŸ‡§ðŸ‡¬ðŸ‡¬ðŸ‡§\",\"service_config_snapshot\":\"{\\\"service_id\\\": 63, \\\"code\\\": \\\"tunnelpro\\\", \\\"title\\\": \\\"TunnelâºðŸ‡©ðŸ‡ªðŸ‡³ðŸ‡±ðŸ‡¹ðŸ‡·ðŸ‡ºðŸ‡¸ðŸ‡§ðŸ‡¬ðŸ‡¬ðŸ‡§\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 1200, \\\"extra_gb_price\\\": 5000, \\\"plan_id\\\": 138, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 50000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 104, 106, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":24,\"source_status\":\"user_deleted\",\"source_user_id\":\"7507313082\"}',NULL,NULL,'1793987926','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_25','6444717047','import_6444717047_25','tun','1791385985','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','134000','40','GB','30',NULL,'Imported from bot(7).db; subscription_id=25; source_status=completed','{\"id\":25,\"user_id\":6444717047,\"service_type\":\"tun\",\"volume\":\"40G\",\"price\":134000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-10-07 15:13:05\",\"completed_at\":\"2026-10-07 15:13:10\",\"expires_at\":\"2026-12-17 19:23:16\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_6444717047_1791385985661\",\"xui_sub_id\":\"96c2bd1a-b045-4e48-adeb-b142d6191d18\",\"xui_inbound_ids\":\"[99, 106]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/96c2bd1a-b045-4e48-adeb-b142d6191d18\",\"xui_uuid\":\"d1701cc1-548c-446e-9b91-80f1fe3a9e0d\",\"xui_total_bytes\":42949672960,\"xui_used_bytes\":42955433231,\"low_traffic_notified\":1,\"expiry_notified\":0,\"service_plan_id\":106,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 1200, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 106, \\\"volume\\\": \\\"40G\\\", \\\"price\\\": 134000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":25,\"source_status\":\"completed\",\"source_user_id\":\"6444717047\"}',NULL,NULL,'1797535396','[]','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_26','7861656775','import_7861656775_26','tun','1791478274','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','35000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=26; source_status=user_deleted','{\"id\":26,\"user_id\":7861656775,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":35000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-08 16:51:14\",\"completed_at\":\"2026-10-08 16:51:15\",\"expires_at\":\"2026-11-07 20:21:14\",\"cancelled_at\":\"2026-11-09 17:19:03\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7861656775_1791478274072\",\"xui_sub_id\":\"424721c5-cc85-499d-96cc-345ddb3f10c5\",\"xui_inbound_ids\":\"[99, 106]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/424721c5-cc85-499d-96cc-345ddb3f10c5\",\"xui_uuid\":\"8b5d1d12-64e7-4d65-90a9-a842df17be07\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":10737857071,\"low_traffic_notified\":1,\"expiry_notified\":1,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 1200, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 35000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":26,\"source_status\":\"user_deleted\",\"source_user_id\":\"7861656775\"}',NULL,NULL,'1794082874','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_27','7861656775','import_7861656775_27','tun','1791478319','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','35000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=27; source_status=user_deleted','{\"id\":27,\"user_id\":7861656775,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":35000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-08 16:51:59\",\"completed_at\":\"2026-10-08 16:52:00\",\"expires_at\":\"2026-11-07 20:21:59\",\"cancelled_at\":\"2026-11-09 17:19:04\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7861656775_1791478319780\",\"xui_sub_id\":\"aed2314d-642d-4d16-bb08-d1954dba0dc7\",\"xui_inbound_ids\":\"[99, 106]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/aed2314d-642d-4d16-bb08-d1954dba0dc7\",\"xui_uuid\":\"fb62dc40-b252-4b43-b73a-55eaf469a3a8\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":0,\"low_traffic_notified\":1,\"expiry_notified\":1,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 1200, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 35000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":27,\"source_status\":\"user_deleted\",\"source_user_id\":\"7861656775\"}',NULL,NULL,'1794082919','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_28','834025990','import_834025990_28','tun','1791545084','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','134000','40','GB','30',NULL,'Imported from bot(7).db; subscription_id=28; source_status=user_deleted','{\"id\":28,\"user_id\":834025990,\"service_type\":\"tun\",\"volume\":\"40G\",\"price\":134000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-09 11:24:44\",\"completed_at\":\"2026-10-09 11:24:45\",\"expires_at\":\"2026-11-17 22:26:06\",\"cancelled_at\":\"2026-11-19 19:02:37\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":1,\"last_renewed_at\":\"2026-10-09 13:10:54\",\"last_renewal_price\":50000,\"xui_email\":\"tg_834025990_1791545084594\",\"xui_sub_id\":\"0ff67d8c-fbff-4a49-8ecb-06166b0d464b\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/0ff67d8c-fbff-4a49-8ecb-06166b0d464b\",\"xui_uuid\":\"b4397ace-617d-41fd-b75a-39b4ef67c37c\",\"xui_total_bytes\":48318382080,\"xui_used_bytes\":0,\"low_traffic_notified\":1,\"expiry_notified\":1,\"service_plan_id\":106,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 1200, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 106, \\\"volume\\\": \\\"40G\\\", \\\"price\\\": 134000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":28,\"source_status\":\"user_deleted\",\"source_user_id\":\"834025990\"}',NULL,NULL,'1794954366','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_29','7861656775','import_7861656775_29','tun','1791549182','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','78000','20','GB','30',NULL,'Imported from bot(7).db; subscription_id=29; source_status=user_deleted','{\"id\":29,\"user_id\":7861656775,\"service_type\":\"tun\",\"volume\":\"20G\",\"price\":78000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-09 12:33:02\",\"completed_at\":\"2026-10-09 12:33:03\",\"expires_at\":\"2026-11-08 16:03:02\",\"cancelled_at\":\"2026-11-10 13:01:17\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7861656775_1791549182599\",\"xui_sub_id\":\"e24964f1-c175-456b-bcc2-a1dbf8c0e9ad\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/e24964f1-c175-456b-bcc2-a1dbf8c0e9ad\",\"xui_uuid\":\"cb55bcc5-f11b-468f-88eb-1cd3b19849d7\",\"xui_total_bytes\":21474836480,\"xui_used_bytes\":21475497490,\"low_traffic_notified\":1,\"expiry_notified\":1,\"service_plan_id\":104,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 104, \\\"volume\\\": \\\"20G\\\", \\\"price\\\": 78000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":29,\"source_status\":\"user_deleted\",\"source_user_id\":\"7861656775\"}',NULL,NULL,'1794153782','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_3','7861656775','import_7861656775_3','tunnel','1788798113','tunnel','35000','10','GB','30','https://mysite.biastore.ir:2096/sub/tt3x7yao433hxnkj\n\n\n\nvless://d5832303-99fa-466b-9f7e-9bac5429b53e@tun.biastore.ir:8442?encryption=none&fp=chrome&pbk=fPSpW7q32tKX22cIjVKoVkAXGKJlvvMvW317K4bEan0&security=reality&sid=82b0caaa4a&sni=bale.ai&spx=%2FzHehj87xG2tXQ2k&type=tcp#Tunnel-%F0%9F%87%B9%F0%9F%87%B7%7C%40MamadJameh%40Tunnel10G','Imported from bot(7).db; subscription_id=3; source_status=user_deleted','{\"id\":3,\"user_id\":7861656775,\"service_type\":\"tunnel\",\"volume\":\"10G\",\"price\":35000,\"duration_months\":1,\"subscription_text\":\"https://mysite.biastore.ir:2096/sub/tt3x7yao433hxnkj\\n\\n\\n\\nvless://d5832303-99fa-466b-9f7e-9bac5429b53e@tun.biastore.ir:8442?encryption=none&fp=chrome&pbk=fPSpW7q32tKX22cIjVKoVkAXGKJlvvMvW317K4bEan0&security=reality&sid=82b0caaa4a&sni=bale.ai&spx=%2FzHehj87xG2tXQ2k&type=tcp#Tunnel-%F0%9F%87%B9%F0%9F%87%B7%7C%40MamadJameh%40Tunnel10G\",\"subscription_media_type\":\"photo\",\"subscription_media_id\":\"AgACAgQAAxkBAAIcq2qe5els1QUn6BAa_waU6BQpbVwMAAJJEWsbQ2v4UIwO8JjJLnWzAQADAgADbQADPQQ\",\"status\":\"user_deleted\",\"admin_message_id\":7333,\"created_at\":\"2026-09-07 16:21:53\",\"completed_at\":\"2026-09-07 16:27:21\",\"expires_at\":\"2026-10-07 19:57:21\",\"cancelled_at\":\"2026-11-04 10:37:33\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":\"/root/bot/v2ray/receipts/subscriptions/subscription_3.jpg\",\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":null,\"xui_sub_id\":\"tt3x7yao433hxnkj\",\"xui_inbound_ids\":null,\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/tt3x7yao433hxnkj\",\"xui_uuid\":\"d5832303-99fa-466b-9f7e-9bac5429b53e\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":null,\"low_traffic_notified\":0,\"expiry_notified\":1,\"service_plan_id\":null,\"service_title_snapshot\":null,\"service_config_snapshot\":null,\"source_database\":\"bot(7).db\",\"source_subscription_id\":3,\"source_status\":\"user_deleted\",\"source_user_id\":\"7861656775\"}',NULL,NULL,'1791403041','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_30','6890732983','import_6890732983_30','tun','1791552224','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','39000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=30; source_status=user_deleted','{\"id\":30,\"user_id\":6890732983,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":39000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-09 13:23:44\",\"completed_at\":\"2026-10-09 13:23:45\",\"expires_at\":\"2026-11-08 16:53:44\",\"cancelled_at\":\"2026-11-10 13:31:35\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_6890732983_1791552224788\",\"xui_sub_id\":\"7961f6f3-380b-4189-ad97-6f37e0cd2480\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/7961f6f3-380b-4189-ad97-6f37e0cd2480\",\"xui_uuid\":\"4367c302-710b-474e-abbb-63f2b48c7957\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":0,\"low_traffic_notified\":1,\"expiry_notified\":1,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 39000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":30,\"source_status\":\"user_deleted\",\"source_user_id\":\"6890732983\"}',NULL,NULL,'1794156824','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_31','7861656775','import_7861656775_31','tun','1791653989','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','115000','30','GB','30',NULL,'Imported from bot(7).db; subscription_id=31; source_status=user_deleted','{\"id\":31,\"user_id\":7861656775,\"service_type\":\"tun\",\"volume\":\"30G\",\"price\":115000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-10 17:39:49\",\"completed_at\":\"2026-10-10 17:39:54\",\"expires_at\":\"2026-11-09 21:09:49\",\"cancelled_at\":\"2026-11-11 17:57:21\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7861656775_1791653989682\",\"xui_sub_id\":\"62ecf5f9-1c61-4be6-84b0-e04d6b8379f4\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/62ecf5f9-1c61-4be6-84b0-e04d6b8379f4\",\"xui_uuid\":\"6b92084d-60f4-420e-945d-29c5b907045a\",\"xui_total_bytes\":32212254720,\"xui_used_bytes\":32212423334,\"low_traffic_notified\":1,\"expiry_notified\":1,\"service_plan_id\":105,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 105, \\\"volume\\\": \\\"30G\\\", \\\"price\\\": 115000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":31,\"source_status\":\"user_deleted\",\"source_user_id\":\"7861656775\"}',NULL,NULL,'1794258589','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_36','7861656775','import_7861656775_36','tun','1791798396','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','39000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=36; source_status=user_deleted','{\"id\":36,\"user_id\":7861656775,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":39000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-12 09:46:36\",\"completed_at\":\"2026-10-12 09:46:37\",\"expires_at\":\"2026-11-11 13:16:36\",\"cancelled_at\":\"2026-11-13 10:00:25\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7861656775_1791798396503\",\"xui_sub_id\":\"3f79d70a-2fe1-4a79-81ff-40521233ca84\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/3f79d70a-2fe1-4a79-81ff-40521233ca84\",\"xui_uuid\":\"547663a1-8569-4965-b4f8-454de19a5d03\",\"xui_total_bytes\":21474836480,\"xui_used_bytes\":21474921398,\"low_traffic_notified\":1,\"expiry_notified\":1,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 39000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":36,\"source_status\":\"user_deleted\",\"source_user_id\":\"7861656775\"}',NULL,NULL,'1794402996','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_37','8045140801','import_8045140801_37','tun','1791803865','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','190000','50','GB','30',NULL,'Imported from bot(7).db; subscription_id=37; source_status=completed','{\"id\":37,\"user_id\":8045140801,\"service_type\":\"tun\",\"volume\":\"50G\",\"price\":190000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"completed\",\"admin_message_id\":null,\"created_at\":\"2026-10-12 11:17:45\",\"completed_at\":\"2026-10-12 11:17:47\",\"expires_at\":null,\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_8045140801_1791803865650\",\"xui_sub_id\":\"92dd70c3-e30b-4882-b3ba-dc65b4167fe7\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/92dd70c3-e30b-4882-b3ba-dc65b4167fe7\",\"xui_uuid\":\"85ccb303-7068-4b31-b7f7-31b27da60dcd\",\"xui_total_bytes\":107374182400,\"xui_used_bytes\":107374191751,\"low_traffic_notified\":1,\"expiry_notified\":0,\"service_plan_id\":107,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 107, \\\"volume\\\": \\\"50G\\\", \\\"price\\\": 190000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":37,\"source_status\":\"completed\",\"source_user_id\":\"8045140801\"}',NULL,NULL,'1797488881','[]','active','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_4','834025990','import_834025990_4','tunnel','1788943055','tunnel','175000','40','GB','30','https://mysite.biastore.ir:2096/sub/2pdsipt3oe4ldun0','Imported from bot(7).db; subscription_id=4; source_status=user_deleted','{\"id\":4,\"user_id\":834025990,\"service_type\":\"tunnel\",\"volume\":\"40G\",\"price\":175000,\"duration_months\":1,\"subscription_text\":\"https://mysite.biastore.ir:2096/sub/2pdsipt3oe4ldun0\",\"subscription_media_type\":\"photo\",\"subscription_media_id\":\"AgACAgQAAxkBAAIczWqhHJItXLBPWHQRNZV5kTcd_gWHAAJ-D2sbqrcJUTzMVkCofIQiAQADAgADeQADPQQ\",\"status\":\"user_deleted\",\"admin_message_id\":7372,\"created_at\":\"2026-09-09 08:37:35\",\"completed_at\":\"2026-09-09 08:45:07\",\"expires_at\":\"2026-10-09 12:15:07\",\"cancelled_at\":\"2026-11-04 10:37:33\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":\"/root/bot/v2ray/receipts/subscriptions/subscription_4.jpg\",\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":null,\"xui_sub_id\":\"2pdsipt3oe4ldun0\",\"xui_inbound_ids\":null,\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/2pdsipt3oe4ldun0\",\"xui_uuid\":\"8aa24069-d71e-499c-9ef0-09d297cb8630\",\"xui_total_bytes\":42949672960,\"xui_used_bytes\":null,\"low_traffic_notified\":0,\"expiry_notified\":1,\"service_plan_id\":null,\"service_title_snapshot\":null,\"service_config_snapshot\":null,\"source_database\":\"bot(7).db\",\"source_subscription_id\":4,\"source_status\":\"user_deleted\",\"source_user_id\":\"834025990\"}',NULL,NULL,'1791548107','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_45','6890732983','import_6890732983_45','tun','1791833184','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','78000','20','GB','30',NULL,'Imported from bot(7).db; subscription_id=45; source_status=user_deleted','{\"id\":45,\"user_id\":6890732983,\"service_type\":\"tun\",\"volume\":\"20G\",\"price\":78000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-12 19:26:24\",\"completed_at\":\"2026-10-12 19:26:29\",\"expires_at\":\"2026-11-11 22:56:25\",\"cancelled_at\":\"2026-11-13 19:42:35\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_6890732983_1791833184991\",\"xui_sub_id\":\"2347e974-7234-4279-83c3-1c58d5cac67d\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/2347e974-7234-4279-83c3-1c58d5cac67d\",\"xui_uuid\":\"4573af73-0411-429b-8994-442f0250a24c\",\"xui_total_bytes\":21474836480,\"xui_used_bytes\":0,\"low_traffic_notified\":1,\"expiry_notified\":1,\"service_plan_id\":104,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 104, \\\"volume\\\": \\\"20G\\\", \\\"price\\\": 78000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":45,\"source_status\":\"user_deleted\",\"source_user_id\":\"6890732983\"}',NULL,NULL,'1794437785','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_48','6240112094','import_6240112094_48','tun','1792082297','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','78000','20','GB','30',NULL,'Imported from bot(7).db; subscription_id=48; source_status=user_deleted','{\"id\":48,\"user_id\":6240112094,\"service_type\":\"tun\",\"volume\":\"20G\",\"price\":78000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-15 16:38:17\",\"completed_at\":\"2026-10-15 16:38:18\",\"expires_at\":\"2026-11-15 15:05:56\",\"cancelled_at\":\"2026-11-17 11:53:42\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_6240112094_1792082297127\",\"xui_sub_id\":\"14e6e65e-9472-4670-849c-341fd12e498c\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/14e6e65e-9472-4670-849c-341fd12e498c\",\"xui_uuid\":\"b10d1099-6183-4cfb-a3a7-f02523be0325\",\"xui_total_bytes\":21474836480,\"xui_used_bytes\":521199882,\"low_traffic_notified\":0,\"expiry_notified\":1,\"service_plan_id\":104,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 104, \\\"volume\\\": \\\"20G\\\", \\\"price\\\": 78000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":48,\"source_status\":\"user_deleted\",\"source_user_id\":\"6240112094\"}',NULL,NULL,'1794755156','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_5','8291230082','import_8291230082_5','tunnel','1788984144','tunnel','175000','100','GB','30','https://mysite.biastore.ir:2096/sub/5giybjae7vmtvejf','Imported from bot(7).db; subscription_id=5; source_status=user_deleted','{\"id\":5,\"user_id\":8291230082,\"service_type\":\"tunnel\",\"volume\":\"100G\",\"price\":175000,\"duration_months\":1,\"subscription_text\":\"https://mysite.biastore.ir:2096/sub/5giybjae7vmtvejf\",\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":7419,\"created_at\":\"2026-09-09 20:02:24\",\"completed_at\":\"2026-09-09 20:04:01\",\"expires_at\":\"2026-10-09 23:34:01\",\"cancelled_at\":\"2026-11-04 10:37:34\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":null,\"xui_sub_id\":\"5giybjae7vmtvejf\",\"xui_inbound_ids\":null,\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/5giybjae7vmtvejf\",\"xui_uuid\":\"d998e384-7740-447b-8cb5-81fb1b9aeb53\",\"xui_total_bytes\":107374182400,\"xui_used_bytes\":null,\"low_traffic_notified\":0,\"expiry_notified\":1,\"service_plan_id\":null,\"service_title_snapshot\":null,\"service_config_snapshot\":null,\"source_database\":\"bot(7).db\",\"source_subscription_id\":5,\"source_status\":\"user_deleted\",\"source_user_id\":\"8291230082\"}',NULL,NULL,'1791588841','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_52','7638051893','import_7638051893_52','tun','1792140173','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡ºðŸ‡¸','39000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=52; source_status=user_deleted','{\"id\":52,\"user_id\":7638051893,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":39000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-16 08:42:53\",\"completed_at\":\"2026-10-16 08:42:54\",\"expires_at\":\"2026-11-15 12:12:53\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7638051893_1792140173317\",\"xui_sub_id\":\"a6b700f2-a3c4-4cec-818d-a33dbfb1c569\",\"xui_inbound_ids\":\"[99, 106, 129, 131]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/a6b700f2-a3c4-4cec-818d-a33dbfb1c569\",\"xui_uuid\":\"61106023-9700-478e-a6db-416d3b1e7933\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":0,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡ºðŸ‡¸\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡ºðŸ‡¸\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 39000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129, 131]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":52,\"source_status\":\"user_deleted\",\"source_user_id\":\"7638051893\"}',NULL,NULL,'1794744773','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_54','7638051893','import_7638051893_54','tun','1792140266','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡ºðŸ‡¸','39000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=54; source_status=user_deleted','{\"id\":54,\"user_id\":7638051893,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":39000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-16 08:44:26\",\"completed_at\":\"2026-10-16 08:44:28\",\"expires_at\":\"2026-11-15 12:14:26\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7638051893_1792140266534\",\"xui_sub_id\":\"5191d91a-1b72-4638-b45c-4f92a8efdb34\",\"xui_inbound_ids\":\"[99, 106, 129, 131]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/5191d91a-1b72-4638-b45c-4f92a8efdb34\",\"xui_uuid\":\"f5e98c67-8907-4ff6-a284-c006c6419ee6\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":0,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡ºðŸ‡¸\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡ºðŸ‡¸\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 39000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129, 131]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":54,\"source_status\":\"user_deleted\",\"source_user_id\":\"7638051893\"}',NULL,NULL,'1794744866','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_6','1146269029','import_1146269029_6','tunnel','1789107342','tunnel','105000','30','GB','30','https://mysite.biastore.ir:2096/sub/effefc92f1r2jzr0 \n\nvless://1e26f95d-588d-448e-b84c-5815e61f1996@tun.biastore.ir:8422?encryption=none&fp=chrome&pbk=0AZI6wVI1mvgs0GQBMLPtGIov10XVwJ3nyYF74nU9hA&security=reality&sid=b1&sni=bale.ai&spx=%2FIpHxXR2pMDAUpb5&type=tcp#Tunnel%F0%9F%87%B9%F0%9F%87%B7%7C%40Fatemehh067','Imported from bot(7).db; subscription_id=6; source_status=user_deleted','{\"id\":6,\"user_id\":1146269029,\"service_type\":\"tunnel\",\"volume\":\"30G\",\"price\":105000,\"duration_months\":1,\"subscription_text\":\"https://mysite.biastore.ir:2096/sub/effefc92f1r2jzr0 \\n\\nvless://1e26f95d-588d-448e-b84c-5815e61f1996@tun.biastore.ir:8422?encryption=none&fp=chrome&pbk=0AZI6wVI1mvgs0GQBMLPtGIov10XVwJ3nyYF74nU9hA&security=reality&sid=b1&sni=bale.ai&spx=%2FIpHxXR2pMDAUpb5&type=tcp#Tunnel%F0%9F%87%B9%F0%9F%87%B7%7C%40Fatemehh067\",\"subscription_media_type\":\"photo\",\"subscription_media_id\":\"AgACAgQAAxkBAAIdPWqjn-KyK9lGnZIWE2cc-Rn0X0eiAAIRE2sba6kgUWxnDdmmbotzAQADAgADbQADPQQ\",\"status\":\"user_deleted\",\"admin_message_id\":7484,\"created_at\":\"2026-09-11 06:15:42\",\"completed_at\":\"2026-09-11 06:29:55\",\"expires_at\":\"2026-10-11 09:59:55\",\"cancelled_at\":\"2026-11-04 10:37:34\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":\"/root/bot/v2ray/receipts/subscriptions/subscription_6.jpg\",\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":null,\"xui_sub_id\":\"effefc92f1r2jzr0\",\"xui_inbound_ids\":null,\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/effefc92f1r2jzr0\",\"xui_uuid\":\"1e26f95d-588d-448e-b84c-5815e61f1996\",\"xui_total_bytes\":32212254720,\"xui_used_bytes\":null,\"low_traffic_notified\":0,\"expiry_notified\":1,\"service_plan_id\":null,\"service_title_snapshot\":null,\"service_config_snapshot\":null,\"source_database\":\"bot(7).db\",\"source_subscription_id\":6,\"source_status\":\"user_deleted\",\"source_user_id\":\"1146269029\"}',NULL,NULL,'1791712795','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_60','7638051893','import_7638051893_60','uu','1792141005','TunnelðŸ‡ºðŸ‡¸','35000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=60; source_status=user_deleted','{\"id\":60,\"user_id\":7638051893,\"service_type\":\"uu\",\"volume\":\"10G\",\"price\":35000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-16 08:56:45\",\"completed_at\":\"2026-10-16 08:56:46\",\"expires_at\":\"2026-11-15 12:26:45\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7638051893_1792141005761\",\"xui_sub_id\":\"cd8903f7-56a4-4ead-b5b7-43ef447f7960\",\"xui_inbound_ids\":\"[131]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/cd8903f7-56a4-4ead-b5b7-43ef447f7960\",\"xui_uuid\":\"0948af70-760d-41ee-977b-57ecf0cd19c6\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":0,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":144,\"service_title_snapshot\":\"TunnelðŸ‡ºðŸ‡¸\",\"service_config_snapshot\":\"{\\\"service_id\\\": 65, \\\"code\\\": \\\"uu\\\", \\\"title\\\": \\\"TunnelðŸ‡ºðŸ‡¸\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 0, \\\"extra_gb_price\\\": 0, \\\"plan_id\\\": 144, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 35000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [131]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":60,\"source_status\":\"user_deleted\",\"source_user_id\":\"7638051893\"}',NULL,NULL,'1794745605','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_61','7638051893','import_7638051893_61','test','1792141368','Test','5000','1','GB','30',NULL,'Imported from bot(7).db; subscription_id=61; source_status=user_deleted','{\"id\":61,\"user_id\":7638051893,\"service_type\":\"test\",\"volume\":\"1G\",\"price\":5000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-16 09:02:48\",\"completed_at\":\"2026-10-16 09:02:49\",\"expires_at\":\"2026-11-15 12:32:48\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7638051893_1792141368651\",\"xui_sub_id\":\"6147cf4d-42a2-45e7-b4f0-b4572606c46d\",\"xui_inbound_ids\":\"[99, 106, 108, 129, 131]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/6147cf4d-42a2-45e7-b4f0-b4572606c46d\",\"xui_uuid\":\"7aec27b9-9367-4531-aaeb-eae154500d85\",\"xui_total_bytes\":1073741824,\"xui_used_bytes\":0,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":137,\"service_title_snapshot\":\"Test\",\"service_config_snapshot\":\"{\\\"service_id\\\": 62, \\\"code\\\": \\\"test\\\", \\\"title\\\": \\\"Test\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 0, \\\"extra_gb_price\\\": 0, \\\"plan_id\\\": 137, \\\"volume\\\": \\\"1G\\\", \\\"price\\\": 5000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 129, 131]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":61,\"source_status\":\"user_deleted\",\"source_user_id\":\"7638051893\"}',NULL,NULL,'1794745968','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_63','6890732983','import_6890732983_63','tun','1792143780','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡ºðŸ‡¸','39000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=63; source_status=user_deleted','{\"id\":63,\"user_id\":6890732983,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":39000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-16 09:43:00\",\"completed_at\":\"2026-10-16 09:43:03\",\"expires_at\":\"2026-11-15 13:13:00\",\"cancelled_at\":\"2026-11-17 09:52:08\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_6890732983_1792143780169\",\"xui_sub_id\":\"db1fe879-d569-4d46-964b-93c9afde3ca3\",\"xui_inbound_ids\":\"[99, 106, 129, 131]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/db1fe879-d569-4d46-964b-93c9afde3ca3\",\"xui_uuid\":\"572fd8fa-eda8-45eb-b11e-c9b8723103a2\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":0,\"low_traffic_notified\":1,\"expiry_notified\":1,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡ºðŸ‡¸\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡ºðŸ‡¸\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 39000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129, 131]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":63,\"source_status\":\"user_deleted\",\"source_user_id\":\"6890732983\"}',NULL,NULL,'1794748380','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_64','7638051893','import_7638051893_64','custom','1792168225','ðŸŒ Ú©Ø´ÙˆØ± Ø§Ù†ØªØ®Ø§Ø¨ Ø®ÙˆØ¯Ù…','65000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=64; source_status=user_deleted','{\"id\":64,\"user_id\":7638051893,\"service_type\":\"custom\",\"volume\":\"10GB\",\"price\":65000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-16 16:30:25\",\"completed_at\":\"2026-10-16 16:30:31\",\"expires_at\":\"2026-11-15 20:00:25\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7638051893_1792168225378\",\"xui_sub_id\":\"6bae063b-c81b-434c-9214-c86654132e9c\",\"xui_inbound_ids\":\"[106, 126, 99, 129, 108]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/6bae063b-c81b-434c-9214-c86654132e9c\",\"xui_uuid\":\"fbb3a068-c6ce-44a1-bda8-a8a30f1aa874\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":0,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":null,\"service_title_snapshot\":\"ðŸŒ Ú©Ø´ÙˆØ± Ø§Ù†ØªØ®Ø§Ø¨ Ø®ÙˆØ¯Ù…\",\"service_config_snapshot\":\"{\\\"custom\\\": true, \\\"country_ids\\\": [2, 3, 1, 4], \\\"country_names\\\": [\\\"ØªØ±Ú©ÛŒÙ‡ðŸ‡¹ðŸ‡·\\\", \\\"Ø¢Ù„Ù…Ø§Ù†ðŸ‡©ðŸ‡ª\\\", \\\"Ø¢Ù…Ø±ÛŒÚ©Ø§ðŸ—½ðŸ‡ºðŸ‡¸\\\", \\\"ÙÙ†Ù„Ø§Ù†Ø¯ðŸ‡«ðŸ‡®\\\"], \\\"base_gb_price\\\": 2000, \\\"country_gb_price\\\": 2000, \\\"monthly_price\\\": 25000, \\\"extra_day_price\\\": 1000, \\\"extra_gb_price\\\": 4000, \\\"inbound_ids\\\": [106, 126, 99, 129, 108], \\\"volume_gb\\\": 10, \\\"months\\\": 1}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":64,\"source_status\":\"user_deleted\",\"source_user_id\":\"7638051893\"}',NULL,NULL,'1794772825','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_65','7638051893','import_7638051893_65','custom','1792250836','ðŸŒ Ú©Ø´ÙˆØ± Ø§Ù†ØªØ®Ø§Ø¨ Ø®ÙˆØ¯Ù…','68000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=65; source_status=user_deleted','{\"id\":65,\"user_id\":7638051893,\"service_type\":\"custom\",\"volume\":\"10GB\",\"price\":68000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-17 15:27:16\",\"completed_at\":\"2026-10-17 15:27:18\",\"expires_at\":\"2026-11-16 18:57:16\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7638051893_1792250836934\",\"xui_sub_id\":\"cdf1de42-d221-42bb-b412-e87c6ee284e3\",\"xui_inbound_ids\":\"[106, 126, 99, 129, 108]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/cdf1de42-d221-42bb-b412-e87c6ee284e3\",\"xui_uuid\":\"e41a7727-18d0-4a64-ad53-40bed0550553\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":0,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":null,\"service_title_snapshot\":\"ðŸŒ Ú©Ø´ÙˆØ± Ø§Ù†ØªØ®Ø§Ø¨ Ø®ÙˆØ¯Ù…\",\"service_config_snapshot\":\"{\\\"custom\\\": true, \\\"country_ids\\\": [2, 3, 1, 7], \\\"country_names\\\": [\\\"ØªØ±Ú©ÛŒÙ‡ðŸ‡¹ðŸ‡·\\\", \\\"Ø¢Ù„Ù…Ø§Ù†ðŸ‡©ðŸ‡ª\\\", \\\"Ø¢Ù…Ø±ÛŒÚ©Ø§ðŸ—½ðŸ‡ºðŸ‡¸\\\", \\\"ðŸ‡»ðŸ‡³ÙˆÛŒØªÙ†Ø§Ù…\\\"], \\\"base_gb_price\\\": 2500, \\\"country_gb_price\\\": 1800, \\\"monthly_price\\\": 25000, \\\"extra_day_price\\\": 1000, \\\"extra_gb_price\\\": 4300, \\\"inbound_ids\\\": [106, 126, 99, 129, 108], \\\"volume_gb\\\": 10, \\\"months\\\": 1}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":65,\"source_status\":\"user_deleted\",\"source_user_id\":\"7638051893\"}',NULL,NULL,'1794855436','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_66','6480580373','import_6480580373_66','tun','1792261352','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','39000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=66; source_status=user_deleted','{\"id\":66,\"user_id\":6480580373,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":39000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-17 18:22:32\",\"completed_at\":\"2026-10-17 18:22:33\",\"expires_at\":\"2026-11-16 21:52:32\",\"cancelled_at\":\"2026-11-07 14:31:42\",\"cancelled_by\":6480580373,\"cancellation_reason\":\"user_requested_delete\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_6480580373_1792261352260\",\"xui_sub_id\":\"a26be521-8af3-4adb-a7f5-8ab60d2bcda1\",\"xui_inbound_ids\":\"[99, 106]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/a26be521-8af3-4adb-a7f5-8ab60d2bcda1\",\"xui_uuid\":\"fbde58bc-0652-4618-8160-055e2f14aeb0\",\"xui_total_bytes\":42949672960,\"xui_used_bytes\":42951309262,\"low_traffic_notified\":1,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 39000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":66,\"source_status\":\"user_deleted\",\"source_user_id\":\"6480580373\"}',NULL,NULL,'1794865952','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_67','7861656775','import_7861656775_67','tun','1792264741','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','78000','20','GB','30',NULL,'Imported from bot(7).db; subscription_id=67; source_status=user_deleted','{\"id\":67,\"user_id\":7861656775,\"service_type\":\"tun\",\"volume\":\"20G\",\"price\":78000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-17 19:19:01\",\"completed_at\":\"2026-10-17 19:19:02\",\"expires_at\":\"2026-11-16 22:49:01\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7861656775_1792264741573\",\"xui_sub_id\":\"4c79dc24-fda1-4223-a3c8-0a1e1a56a23b\",\"xui_inbound_ids\":\"[99, 106]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/4c79dc24-fda1-4223-a3c8-0a1e1a56a23b\",\"xui_uuid\":\"cabc5573-eee3-4312-9784-92e1e3919274\",\"xui_total_bytes\":21474836480,\"xui_used_bytes\":21475578210,\"low_traffic_notified\":1,\"expiry_notified\":0,\"service_plan_id\":104,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 104, \\\"volume\\\": \\\"20G\\\", \\\"price\\\": 78000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":67,\"source_status\":\"user_deleted\",\"source_user_id\":\"7861656775\"}',NULL,NULL,'1794869341','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_68','7638051893','import_7638051893_68','tun','1792268619','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','39000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=68; source_status=user_deleted','{\"id\":68,\"user_id\":7638051893,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":39000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-17 20:23:39\",\"completed_at\":\"2026-10-17 20:23:41\",\"expires_at\":\"2026-11-16 23:53:39\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7638051893_1792268619875\",\"xui_sub_id\":\"a58a4cc2-934b-4781-b134-433fa70138c7\",\"xui_inbound_ids\":\"[99, 106]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/a58a4cc2-934b-4781-b134-433fa70138c7\",\"xui_uuid\":\"11d552a3-724e-4e1a-ad06-7726c15cc287\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":0,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 39000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":68,\"source_status\":\"user_deleted\",\"source_user_id\":\"7638051893\"}',NULL,NULL,'1794873219','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_69','7638051893','import_7638051893_69','tun','1792270212','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','39000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=69; source_status=user_deleted','{\"id\":69,\"user_id\":7638051893,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":39000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-17 20:50:12\",\"completed_at\":\"2026-10-17 20:50:15\",\"expires_at\":\"2026-11-17 00:20:12\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7638051893_1792270212707\",\"xui_sub_id\":\"f12b2e85-9f59-4ca9-8cee-d7af60ac71db\",\"xui_inbound_ids\":\"[99, 106]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/f12b2e85-9f59-4ca9-8cee-d7af60ac71db\",\"xui_uuid\":\"ac1b5366-b1a7-423f-8244-222b355c54d8\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":0,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 39000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":69,\"source_status\":\"user_deleted\",\"source_user_id\":\"7638051893\"}',NULL,NULL,'1794874812','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_7','518913386','import_518913386_7','tunnel','1789469955','tunnel','175000','50','GB','30','https://mysite.biastore.ir:2096/sub/ku7m9x2tme7m1z8w\n\nvless://0f230198-4fb3-46f5-82f4-5bbc25881342@tun.biastore.ir:8422?encryption=none&fp=chrome&pbk=0AZI6wVI1mvgs0GQBMLPtGIov10XVwJ3nyYF74nU9hA&security=reality&sid=0bd8bb28cfa18e10&sni=bale.ai&spx=%2FcLX1vbCxtW1XHAn&type=tcp#Tunnel%F0%9F%87%B9%F0%9F%87%B7%7C%40Arshia_RnJ%7C25G\n\n\nvless://0f230198-4fb3-46f5-82f4-5bbc25881342@tun.biastore.ir:20561?encryption=none&fp=chrome&pbk=hVE29hjg7MXZJlSWq0DYhuK1sGv4RuXTANLDfx_HwBo&security=reality&sid=4b851e&sni=bale.ai&spx=%2FhLE5em6gSIiGetE&type=tcp#Tunnel%F0%9F%87%B3%F0%9F%87%B1%7C%40Arshia_RnJ%7C25G','Imported from bot(7).db; subscription_id=7; source_status=user_deleted','{\"id\":7,\"user_id\":518913386,\"service_type\":\"tunnel\",\"volume\":\"50G\",\"price\":175000,\"duration_months\":1,\"subscription_text\":\"https://mysite.biastore.ir:2096/sub/ku7m9x2tme7m1z8w\\n\\nvless://0f230198-4fb3-46f5-82f4-5bbc25881342@tun.biastore.ir:8422?encryption=none&fp=chrome&pbk=0AZI6wVI1mvgs0GQBMLPtGIov10XVwJ3nyYF74nU9hA&security=reality&sid=0bd8bb28cfa18e10&sni=bale.ai&spx=%2FcLX1vbCxtW1XHAn&type=tcp#Tunnel%F0%9F%87%B9%F0%9F%87%B7%7C%40Arshia_RnJ%7C25G\\n\\n\\nvless://0f230198-4fb3-46f5-82f4-5bbc25881342@tun.biastore.ir:20561?encryption=none&fp=chrome&pbk=hVE29hjg7MXZJlSWq0DYhuK1sGv4RuXTANLDfx_HwBo&security=reality&sid=4b851e&sni=bale.ai&spx=%2FhLE5em6gSIiGetE&type=tcp#Tunnel%F0%9F%87%B3%F0%9F%87%B1%7C%40Arshia_RnJ%7C25G\",\"subscription_media_type\":\"photo\",\"subscription_media_id\":\"AgACAgQAAxkBAAIdYGqpJXuJwcfNlInyHU2DXmLgL3KoAAI6EGsbidJJUc_G7x07Y8smAQADAgADbQADPQQ\",\"status\":\"user_deleted\",\"admin_message_id\":7519,\"created_at\":\"2026-09-15 10:59:15\",\"completed_at\":\"2026-09-15 11:01:15\",\"expires_at\":\"2026-10-15 14:31:15\",\"cancelled_at\":\"2026-11-04 10:37:34\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":null,\"xui_sub_id\":\"ku7m9x2tme7m1z8w\",\"xui_inbound_ids\":null,\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/ku7m9x2tme7m1z8w\",\"xui_uuid\":\"0f230198-4fb3-46f5-82f4-5bbc25881342\",\"xui_total_bytes\":53687091200,\"xui_used_bytes\":null,\"low_traffic_notified\":0,\"expiry_notified\":1,\"service_plan_id\":null,\"service_title_snapshot\":null,\"service_config_snapshot\":null,\"source_database\":\"bot(7).db\",\"source_subscription_id\":7,\"source_status\":\"user_deleted\",\"source_user_id\":\"518913386\"}',NULL,NULL,'1792074675','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_70','7861656775','import_7861656775_70','tun','1792342509','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','78000','20','GB','30',NULL,'Imported from bot(7).db; subscription_id=70; source_status=user_deleted','{\"id\":70,\"user_id\":7861656775,\"service_type\":\"tun\",\"volume\":\"20G\",\"price\":78000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-18 16:55:09\",\"completed_at\":\"2026-10-18 16:55:10\",\"expires_at\":null,\"cancelled_at\":\"2026-11-13 15:01:38\",\"cancelled_by\":7861656775,\"cancellation_reason\":\"user_requested_delete\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7861656775_1792342509494\",\"xui_sub_id\":\"b3b4ac50-2a8b-4b28-bbd5-61c4cd7f2e2e\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/b3b4ac50-2a8b-4b28-bbd5-61c4cd7f2e2e\",\"xui_uuid\":\"015fed4b-2f98-4706-ab8d-af0472fba27c\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":0,\"low_traffic_notified\":1,\"expiry_notified\":0,\"service_plan_id\":104,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 104, \\\"volume\\\": \\\"20G\\\", \\\"price\\\": 78000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":70,\"source_status\":\"user_deleted\",\"source_user_id\":\"7861656775\"}',NULL,NULL,'0','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_71','7861656775','import_7861656775_71','tun','1792353088','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','39000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=71; source_status=user_deleted','{\"id\":71,\"user_id\":7861656775,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":39000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-18 19:51:28\",\"completed_at\":\"2026-10-18 19:51:29\",\"expires_at\":\"2026-11-17 23:21:28\",\"cancelled_at\":\"2026-11-13 15:09:33\",\"cancelled_by\":7861656775,\"cancellation_reason\":\"user_requested_delete\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7861656775_1792353088026\",\"xui_sub_id\":\"57b3475c-a8e2-460a-b2c0-d35b395bc9c3\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/57b3475c-a8e2-460a-b2c0-d35b395bc9c3\",\"xui_uuid\":\"802c832d-22a4-44af-88c8-dc849ce94f2c\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":10503696420,\"low_traffic_notified\":1,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 39000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":71,\"source_status\":\"user_deleted\",\"source_user_id\":\"7861656775\"}',NULL,NULL,'1794957688','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_72','7524171345','import_7524171345_72','tun','1792500393','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','78000','20','GB','30',NULL,'Imported from bot(7).db; subscription_id=72; source_status=user_deleted','{\"id\":72,\"user_id\":7524171345,\"service_type\":\"tun\",\"volume\":\"20G\",\"price\":78000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-20 12:46:33\",\"completed_at\":\"2026-10-20 12:46:34\",\"expires_at\":\"2026-11-19 16:16:33\",\"cancelled_at\":\"2026-11-21 12:54:12\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7524171345_1792500393552\",\"xui_sub_id\":\"af20b49e-a713-4cc9-85fb-b9b6c7ab92ec\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/af20b49e-a713-4cc9-85fb-b9b6c7ab92ec\",\"xui_uuid\":\"74c6902a-9e3e-4523-9688-224090345318\",\"xui_total_bytes\":21474836480,\"xui_used_bytes\":21475178577,\"low_traffic_notified\":1,\"expiry_notified\":1,\"service_plan_id\":104,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 104, \\\"volume\\\": \\\"20G\\\", \\\"price\\\": 78000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":72,\"source_status\":\"user_deleted\",\"source_user_id\":\"7524171345\"}',NULL,NULL,'1795104993','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_73','7638051893','import_7638051893_73','tun','1792511669','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','39000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=73; source_status=user_deleted','{\"id\":73,\"user_id\":7638051893,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":39000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-20 15:54:29\",\"completed_at\":\"2026-10-20 15:54:30\",\"expires_at\":\"2026-12-19 19:24:29\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":1,\"last_renewed_at\":\"2026-10-20 16:00:56\",\"last_renewal_price\":39000,\"xui_email\":\"tg_7638051893_1792511669897\",\"xui_sub_id\":\"cd93debc-f4ce-4e3d-9e68-f217962c9877\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/cd93debc-f4ce-4e3d-9e68-f217962c9877\",\"xui_uuid\":\"d7513263-3021-480d-a3cc-d70bd503bc79\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":0,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 39000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":73,\"source_status\":\"user_deleted\",\"source_user_id\":\"7638051893\"}',NULL,NULL,'1797708269','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_74','7638051893','import_7638051893_74','tun','1792512093','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','39000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=74; source_status=user_deleted','{\"id\":74,\"user_id\":7638051893,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":39000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-20 16:01:33\",\"completed_at\":\"2026-10-20 16:01:35\",\"expires_at\":\"2026-11-29 19:31:33\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":1,\"last_renewed_at\":\"2026-10-20 16:02:00\",\"last_renewal_price\":25000,\"xui_email\":\"tg_7638051893_1792512093607\",\"xui_sub_id\":\"57b22f2b-4677-4bcf-a82e-8a4de3638b35\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/57b22f2b-4677-4bcf-a82e-8a4de3638b35\",\"xui_uuid\":\"5ff10d26-ab87-4b7f-bd31-191ddda3b98c\",\"xui_total_bytes\":21474836480,\"xui_used_bytes\":0,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 39000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":74,\"source_status\":\"user_deleted\",\"source_user_id\":\"7638051893\"}',NULL,NULL,'1795980693','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_75','7638051893','import_7638051893_75','custom','1792512219','ðŸŒ Ú©Ø´ÙˆØ± Ø§Ù†ØªØ®Ø§Ø¨ Ø®ÙˆØ¯Ù…','13500','1','GB','30',NULL,'Imported from bot(7).db; subscription_id=75; source_status=user_deleted','{\"id\":75,\"user_id\":7638051893,\"service_type\":\"custom\",\"volume\":\"1GB\",\"price\":13500,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-20 16:03:39\",\"completed_at\":\"2026-10-20 16:03:39\",\"expires_at\":\"2026-12-19 19:33:39\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":1,\"last_renewed_at\":\"2026-10-20 16:04:30\",\"last_renewal_price\":13500,\"xui_email\":\"tg_7638051893_1792512219138\",\"xui_sub_id\":\"46df07fa-4911-463c-8f25-4a287a4abe9d\",\"xui_inbound_ids\":\"[120, 106]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/46df07fa-4911-463c-8f25-4a287a4abe9d\",\"xui_uuid\":\"d785a7a9-6f0a-4e0c-8e1a-0fdd0676d041\",\"xui_total_bytes\":11811160064,\"xui_used_bytes\":0,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":null,\"service_title_snapshot\":\"ðŸŒ Ú©Ø´ÙˆØ± Ø§Ù†ØªØ®Ø§Ø¨ Ø®ÙˆØ¯Ù…\",\"service_config_snapshot\":\"{\\\"custom\\\": true, \\\"country_ids\\\": [8, 2], \\\"country_names\\\": [\\\"Ø¢Ù„Ù…Ø§Ù†ðŸ‡©ðŸ‡ª\\\", \\\"ÙÙ†Ù„Ø§Ù†Ø¯ðŸ‡«ðŸ‡®\\\"], \\\"base_gb_price\\\": 2700, \\\"country_gb_price\\\": 800, \\\"monthly_price\\\": 10000, \\\"extra_day_price\\\": 1000, \\\"extra_gb_price\\\": 3500, \\\"inbound_ids\\\": [120, 106], \\\"volume_gb\\\": 1, \\\"months\\\": 1}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":75,\"source_status\":\"user_deleted\",\"source_user_id\":\"7638051893\"}',NULL,NULL,'1797708819','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_76','834025990','import_834025990_76','tun','1792525066','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','78000','20','GB','30',NULL,'Imported from bot(7).db; subscription_id=76; source_status=user_deleted','{\"id\":76,\"user_id\":834025990,\"service_type\":\"tun\",\"volume\":\"20G\",\"price\":78000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-20 19:37:46\",\"completed_at\":\"2026-10-20 19:37:49\",\"expires_at\":\"2026-11-19 23:07:46\",\"cancelled_at\":\"2026-11-21 20:01:52\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_834025990_1792525066076\",\"xui_sub_id\":\"2199a968-3580-41de-94e9-b5102320ddac\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/2199a968-3580-41de-94e9-b5102320ddac\",\"xui_uuid\":\"5175cf22-7f57-4e94-b345-caa3fe0d00af\",\"xui_total_bytes\":21474836480,\"xui_used_bytes\":21475983597,\"low_traffic_notified\":1,\"expiry_notified\":1,\"service_plan_id\":104,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 104, \\\"volume\\\": \\\"20G\\\", \\\"price\\\": 78000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":76,\"source_status\":\"user_deleted\",\"source_user_id\":\"834025990\"}',NULL,NULL,'1795129666','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_77','7454298861','import_7454298861_77','tunn','1792531240','Tunnelâº ðŸ‡»ðŸ‡³ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡®ðŸ‡ºðŸ‡¸ðŸ‡µðŸ‡±','63250','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=77; source_status=user_deleted','{\"id\":77,\"user_id\":7454298861,\"service_type\":\"tunn\",\"volume\":\"10G\",\"price\":63250,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-20 21:20:40\",\"completed_at\":\"2026-10-20 21:20:42\",\"expires_at\":\"2026-11-20 00:50:40\",\"cancelled_at\":\"2026-11-21 21:33:46\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7454298861_1792531240892\",\"xui_sub_id\":\"4599f5ae-5ec9-4bee-a03b-6bdab6b1b975\",\"xui_inbound_ids\":\"[99, 106, 108, 120, 126, 129, 131]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/4599f5ae-5ec9-4bee-a03b-6bdab6b1b975\",\"xui_uuid\":\"780cb866-d843-4279-97fe-28ba30531d72\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":10738745445,\"low_traffic_notified\":1,\"expiry_notified\":1,\"service_plan_id\":146,\"service_title_snapshot\":\"Tunnelâº ðŸ‡»ðŸ‡³ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡®ðŸ‡ºðŸ‡¸ðŸ‡µðŸ‡±\",\"service_config_snapshot\":\"{\\\"service_id\\\": 67, \\\"code\\\": \\\"tunn\\\", \\\"title\\\": \\\"Tunnelâº ðŸ‡»ðŸ‡³ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡®ðŸ‡ºðŸ‡¸ðŸ‡µðŸ‡±\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 0, \\\"extra_gb_price\\\": 0, \\\"plan_id\\\": 146, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 63250, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 120, 126, 129, 131]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":77,\"source_status\":\"user_deleted\",\"source_user_id\":\"7454298861\"}',NULL,NULL,'1795135840','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_78','430243105','import_430243105_78','test','1792536005','Test','5000','1','GB','30',NULL,'Imported from bot(7).db; subscription_id=78; source_status=user_deleted','{\"id\":78,\"user_id\":430243105,\"service_type\":\"test\",\"volume\":\"1G\",\"price\":5000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-20 22:40:05\",\"completed_at\":\"2026-10-20 22:40:09\",\"expires_at\":\"2026-11-20 02:10:05\",\"cancelled_at\":\"2026-11-21 23:05:05\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_430243105_1792536005823\",\"xui_sub_id\":\"a7702019-48d7-4083-923b-6850604a2130\",\"xui_inbound_ids\":\"[99, 106, 108, 120, 126, 128, 129, 131]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/a7702019-48d7-4083-923b-6850604a2130\",\"xui_uuid\":\"9011f072-bb86-4efa-bac9-f2686e8d45ca\",\"xui_total_bytes\":1073741824,\"xui_used_bytes\":1075266542,\"low_traffic_notified\":1,\"expiry_notified\":1,\"service_plan_id\":137,\"service_title_snapshot\":\"Test\",\"service_config_snapshot\":\"{\\\"service_id\\\": 62, \\\"code\\\": \\\"test\\\", \\\"title\\\": \\\"Test\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 0, \\\"extra_gb_price\\\": 0, \\\"plan_id\\\": 137, \\\"volume\\\": \\\"1G\\\", \\\"price\\\": 5000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 120, 126, 128, 129, 131]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":78,\"source_status\":\"user_deleted\",\"source_user_id\":\"430243105\"}',NULL,NULL,'1795140605','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_79','7861656775','import_7861656775_79','tun','1792579408','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','39000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=79; source_status=user_deleted','{\"id\":79,\"user_id\":7861656775,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":39000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-21 10:43:28\",\"completed_at\":\"2026-10-21 10:43:29\",\"expires_at\":\"2026-11-20 14:13:28\",\"cancelled_at\":\"2026-11-22 10:45:57\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7861656775_1792579408566\",\"xui_sub_id\":\"5ec22210-ea27-4a71-ac21-14039b414c74\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/5ec22210-ea27-4a71-ac21-14039b414c74\",\"xui_uuid\":\"6f05c587-18dc-4351-a3b2-b772d6c8d359\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":9933552470,\"low_traffic_notified\":1,\"expiry_notified\":1,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 39000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":79,\"source_status\":\"user_deleted\",\"source_user_id\":\"7861656775\"}',NULL,NULL,'1795184008','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_8','7638051893','import_7638051893_8','usaa','1789497051','usaa','25000','10','GB','30','gg','Imported from bot(7).db; subscription_id=8; source_status=user_deleted','{\"id\":8,\"user_id\":7638051893,\"service_type\":\"usaa\",\"volume\":\"10G\",\"price\":25000,\"duration_months\":1,\"subscription_text\":\"gg\",\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":7529,\"created_at\":\"2026-09-15 18:30:51\",\"completed_at\":\"2026-09-15 18:30:58\",\"expires_at\":\"2026-11-14 22:00:58\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":1,\"last_renewed_at\":\"2026-09-26 14:47:02\",\"last_renewal_price\":50000,\"xui_email\":null,\"xui_sub_id\":null,\"xui_inbound_ids\":null,\"xui_subscription_url\":null,\"xui_uuid\":null,\"xui_total_bytes\":null,\"xui_used_bytes\":null,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":null,\"service_title_snapshot\":null,\"service_config_snapshot\":null,\"source_database\":\"bot(7).db\",\"source_subscription_id\":8,\"source_status\":\"user_deleted\",\"source_user_id\":\"7638051893\"}',NULL,NULL,'1794693658','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_80','7861656775','import_7861656775_80','tun','1792600463','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','39000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=80; source_status=user_deleted','{\"id\":80,\"user_id\":7861656775,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":39000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-21 16:34:23\",\"completed_at\":\"2026-10-21 16:34:25\",\"expires_at\":\"2026-11-20 20:04:23\",\"cancelled_at\":\"2026-11-22 16:49:38\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7861656775_1792600463549\",\"xui_sub_id\":\"c6bfa9e7-1d2c-404c-ad4e-ae0fef5a564b\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/c6bfa9e7-1d2c-404c-ad4e-ae0fef5a564b\",\"xui_uuid\":\"ff43b10d-a35b-4b1c-a496-21552b71fef4\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":2767674814,\"low_traffic_notified\":0,\"expiry_notified\":1,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 39000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":80,\"source_status\":\"user_deleted\",\"source_user_id\":\"7861656775\"}',NULL,NULL,'1795205063','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_81','7638051893','import_7638051893_81','custom','1792770598','ðŸŒ Ú©Ø´ÙˆØ± Ø§Ù†ØªØ®Ø§Ø¨ Ø®ÙˆØ¯Ù…','46000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=81; source_status=user_deleted','{\"id\":81,\"user_id\":7638051893,\"service_type\":\"custom\",\"volume\":\"10GB\",\"price\":46000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-23 15:49:58\",\"completed_at\":\"2026-10-23 15:50:00\",\"expires_at\":\"2026-12-23 19:19:58\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":2,\"last_renewed_at\":\"2026-10-23 16:01:03\",\"last_renewal_price\":1000,\"xui_email\":\"tg_7638051893_1792770598885\",\"xui_sub_id\":\"656efab0-6686-4931-82e0-bff90051cd6f\",\"xui_inbound_ids\":\"[106, 126]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/656efab0-6686-4931-82e0-bff90051cd6f\",\"xui_uuid\":\"dd073a99-a50c-4565-8fc1-ef7caeaa4fda\",\"xui_total_bytes\":11811160064,\"xui_used_bytes\":0,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":null,\"service_title_snapshot\":\"ðŸŒ Ú©Ø´ÙˆØ± Ø§Ù†ØªØ®Ø§Ø¨ Ø®ÙˆØ¯Ù…\",\"service_config_snapshot\":\"{\\\"custom\\\": true, \\\"country_ids\\\": [2, 3], \\\"country_names\\\": [\\\"Ø¢Ù„Ù…Ø§Ù†ðŸ‡©ðŸ‡ª\\\", \\\"Ø¢Ù…Ø±ÛŒÚ©Ø§ðŸ—½ðŸ‡ºðŸ‡¸\\\"], \\\"base_gb_price\\\": 2700, \\\"country_gb_price\\\": 900, \\\"monthly_price\\\": 10000, \\\"extra_day_price\\\": 1000, \\\"extra_gb_price\\\": 3600, \\\"inbound_ids\\\": [106, 126], \\\"volume_gb\\\": 10, \\\"months\\\": 1}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":81,\"source_status\":\"user_deleted\",\"source_user_id\":\"7638051893\"}',NULL,NULL,'1798053598','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_82','246765200','import_246765200_82','tun','1792852891','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','39000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=82; source_status=user_deleted','{\"id\":82,\"user_id\":246765200,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":39000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-24 14:41:31\",\"completed_at\":\"2026-10-24 14:41:36\",\"expires_at\":\"2026-11-23 18:11:31\",\"cancelled_at\":\"2026-11-25 15:01:19\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_246765200_1792852891495\",\"xui_sub_id\":\"249305ce-589d-4604-84e2-6c7eb45f722d\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/249305ce-589d-4604-84e2-6c7eb45f722d\",\"xui_uuid\":\"ee7e9e77-55dd-4b82-a669-193ddb2c71ee\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":10738749479,\"low_traffic_notified\":1,\"expiry_notified\":1,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 39000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":82,\"source_status\":\"user_deleted\",\"source_user_id\":\"246765200\"}',NULL,NULL,'1795457491','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_83','7638051893','import_7638051893_83','tun','1792852908','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','39000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=83; source_status=user_deleted','{\"id\":83,\"user_id\":7638051893,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":39000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-24 14:41:48\",\"completed_at\":\"2026-10-24 14:41:52\",\"expires_at\":\"2026-11-23 18:11:48\",\"cancelled_at\":null,\"cancelled_by\":null,\"cancellation_reason\":null,\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7638051893_1792852908814\",\"xui_sub_id\":\"5651855d-506c-4612-af31-7bce91ad8dda\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/5651855d-506c-4612-af31-7bce91ad8dda\",\"xui_uuid\":\"97848c20-430d-4c05-9799-f3327b6dca6d\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":0,\"low_traffic_notified\":0,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 39000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":83,\"source_status\":\"user_deleted\",\"source_user_id\":\"7638051893\"}',NULL,NULL,'1795457508','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_84','7861656775','import_7861656775_84','tun','1792860054','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','39000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=84; source_status=user_deleted','{\"id\":84,\"user_id\":7861656775,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":39000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-24 16:40:54\",\"completed_at\":\"2026-10-24 16:40:56\",\"expires_at\":null,\"cancelled_at\":\"2026-11-13 15:08:11\",\"cancelled_by\":7861656775,\"cancellation_reason\":\"user_requested_delete\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7861656775_1792860054864\",\"xui_sub_id\":\"0c8b704b-ab4b-4e4c-9d89-34f747dabdd8\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/0c8b704b-ab4b-4e4c-9d89-34f747dabdd8\",\"xui_uuid\":\"7e6e8f0b-70bf-423a-96ca-08cc216abcea\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":0,\"low_traffic_notified\":1,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 39000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":84,\"source_status\":\"user_deleted\",\"source_user_id\":\"7861656775\"}',NULL,NULL,'0','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_85','920038735','import_920038735_85','tunn','1792881307','Tunnelâº ðŸ‡«ðŸ‡·ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡®ðŸ‡ºðŸ‡¸ðŸ‡µðŸ‡±','53763','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=85; source_status=user_deleted','{\"id\":85,\"user_id\":920038735,\"service_type\":\"tunn\",\"volume\":\"10G\",\"price\":53763,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-24 22:35:07\",\"completed_at\":\"2026-10-24 22:35:09\",\"expires_at\":\"2026-11-24 02:05:07\",\"cancelled_at\":\"2026-11-25 23:02:00\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_920038735_1792881307544\",\"xui_sub_id\":\"a1baeb1b-6a96-4e33-b25c-21e80e56002a\",\"xui_inbound_ids\":\"[99, 106, 108, 120, 126, 129, 131]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/a1baeb1b-6a96-4e33-b25c-21e80e56002a\",\"xui_uuid\":\"5f46411a-bfa3-4c27-b4d4-aaa0c0573e44\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":6593318114,\"low_traffic_notified\":0,\"expiry_notified\":1,\"service_plan_id\":146,\"service_title_snapshot\":\"Tunnelâº ðŸ‡«ðŸ‡·ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡®ðŸ‡ºðŸ‡¸ðŸ‡µðŸ‡±\",\"service_config_snapshot\":\"{\\\"service_id\\\": 67, \\\"code\\\": \\\"tunn\\\", \\\"title\\\": \\\"Tunnelâº ðŸ‡«ðŸ‡·ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡®ðŸ‡ºðŸ‡¸ðŸ‡µðŸ‡±\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 0, \\\"extra_gb_price\\\": 0, \\\"plan_id\\\": 146, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 53763, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 120, 126, 129, 131]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":85,\"source_status\":\"user_deleted\",\"source_user_id\":\"920038735\"}',NULL,NULL,'1795485907','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_86','7861656775','import_7861656775_86','tun','1793084936','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','39000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=86; source_status=user_deleted','{\"id\":86,\"user_id\":7861656775,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":39000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-27 07:08:56\",\"completed_at\":\"2026-10-27 07:09:04\",\"expires_at\":null,\"cancelled_at\":\"2026-12-11 19:57:53\",\"cancelled_by\":7861656775,\"cancellation_reason\":\"user_requested_delete\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7861656775_1793084936922\",\"xui_sub_id\":\"ca9a7026-7008-48fa-a5d0-a49b756731ef\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/ca9a7026-7008-48fa-a5d0-a49b756731ef\",\"xui_uuid\":\"e4a8e895-ed4f-4441-96a0-d5402287536a\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":0,\"low_traffic_notified\":1,\"expiry_notified\":0,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 39000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":86,\"source_status\":\"user_deleted\",\"source_user_id\":\"7861656775\"}',NULL,NULL,'0','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_87','6890732983','import_6890732983_87','tun','1793124041','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','115000','30','GB','30',NULL,'Imported from bot(7).db; subscription_id=87; source_status=user_deleted','{\"id\":87,\"user_id\":6890732983,\"service_type\":\"tun\",\"volume\":\"30G\",\"price\":115000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-27 18:00:41\",\"completed_at\":\"2026-10-27 18:00:43\",\"expires_at\":\"2026-11-26 21:30:41\",\"cancelled_at\":\"2026-11-28 18:12:46\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_6890732983_1793124041853\",\"xui_sub_id\":\"cc03838b-624e-4fb2-94c5-ad414c4ac3d4\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/cc03838b-624e-4fb2-94c5-ad414c4ac3d4\",\"xui_uuid\":\"5822ba31-cd36-40f9-ab41-4c38b0a20e09\",\"xui_total_bytes\":32212254720,\"xui_used_bytes\":32215268129,\"low_traffic_notified\":1,\"expiry_notified\":1,\"service_plan_id\":105,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 105, \\\"volume\\\": \\\"30G\\\", \\\"price\\\": 115000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":87,\"source_status\":\"user_deleted\",\"source_user_id\":\"6890732983\"}',NULL,NULL,'1795728641','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_88','6890732983','import_6890732983_88','tun','1793125132','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','115000','30','GB','30',NULL,'Imported from bot(7).db; subscription_id=88; source_status=user_deleted','{\"id\":88,\"user_id\":6890732983,\"service_type\":\"tun\",\"volume\":\"30G\",\"price\":115000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-27 18:18:52\",\"completed_at\":\"2026-10-27 18:18:54\",\"expires_at\":\"2026-11-26 21:48:52\",\"cancelled_at\":\"2026-11-28 18:45:22\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_6890732983_1793125132113\",\"xui_sub_id\":\"8e805627-8435-4398-b524-d06da4c616d5\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/8e805627-8435-4398-b524-d06da4c616d5\",\"xui_uuid\":\"7651d38d-e309-4891-9c89-25719a46e27c\",\"xui_total_bytes\":32212254720,\"xui_used_bytes\":32213105751,\"low_traffic_notified\":1,\"expiry_notified\":1,\"service_plan_id\":105,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 105, \\\"volume\\\": \\\"30G\\\", \\\"price\\\": 115000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":88,\"source_status\":\"user_deleted\",\"source_user_id\":\"6890732983\"}',NULL,NULL,'1795729732','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_89','7861656775','import_7861656775_89','tun','1793131354','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','78000','20','GB','30',NULL,'Imported from bot(7).db; subscription_id=89; source_status=user_deleted','{\"id\":89,\"user_id\":7861656775,\"service_type\":\"tun\",\"volume\":\"20G\",\"price\":78000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-27 20:02:34\",\"completed_at\":\"2026-10-27 20:02:37\",\"expires_at\":\"2026-11-26 23:32:34\",\"cancelled_at\":\"2026-11-28 20:32:38\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7861656775_1793131354293\",\"xui_sub_id\":\"da58b978-0afb-46cf-8621-826c615cb064\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/da58b978-0afb-46cf-8621-826c615cb064\",\"xui_uuid\":\"99aa7f62-ed4e-4cbd-8041-4fc4d100ea78\",\"xui_total_bytes\":21474836480,\"xui_used_bytes\":21476069774,\"low_traffic_notified\":1,\"expiry_notified\":1,\"service_plan_id\":104,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 104, \\\"volume\\\": \\\"20G\\\", \\\"price\\\": 78000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":89,\"source_status\":\"user_deleted\",\"source_user_id\":\"7861656775\"}',NULL,NULL,'1795735954','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_9','1146269029','import_1146269029_9','tunnel','1790162648','tunnel','105000','30','GB','30','vless://1e26f95d-588d-448e-b84c-5815e61f1996@tun.biastore.ir:8422?encryption=none&fp=chrome&pbk=0AZI6wVI1mvgs0GQBMLPtGIov10XVwJ3nyYF74nU9hA&security=reality&sid=b1&sni=bale.ai&spx=%2FytFV8nCWKkwXkCq&type=tcp#Tunnel%F0%9F%87%B9%F0%9F%87%B7-%40Fatemehh067\n\nvless://1e26f95d-588d-448e-b84c-5815e61f1996@tun.biastore.ir:20561?encryption=none&fp=chrome&pbk=hVE29hjg7MXZJlSWq0DYhuK1sGv4RuXTANLDfx_HwBo&security=reality&sid=6c0a4068342a13&sni=bale.ai&spx=%2FhNGBL3JXnYVOAEv&type=tcp#Tunnel%F0%9F%87%B3%F0%9F%87%B1-%40Fatemehh067\n\nhttp://tun.biastore.ir:2096/sub/effefc92f1r2jzr0','Imported from bot(7).db; subscription_id=9; source_status=user_deleted','{\"id\":9,\"user_id\":1146269029,\"service_type\":\"tunnel\",\"volume\":\"30G\",\"price\":105000,\"duration_months\":1,\"subscription_text\":\"vless://1e26f95d-588d-448e-b84c-5815e61f1996@tun.biastore.ir:8422?encryption=none&fp=chrome&pbk=0AZI6wVI1mvgs0GQBMLPtGIov10XVwJ3nyYF74nU9hA&security=reality&sid=b1&sni=bale.ai&spx=%2FytFV8nCWKkwXkCq&type=tcp#Tunnel%F0%9F%87%B9%F0%9F%87%B7-%40Fatemehh067\\n\\nvless://1e26f95d-588d-448e-b84c-5815e61f1996@tun.biastore.ir:20561?encryption=none&fp=chrome&pbk=hVE29hjg7MXZJlSWq0DYhuK1sGv4RuXTANLDfx_HwBo&security=reality&sid=6c0a4068342a13&sni=bale.ai&spx=%2FhNGBL3JXnYVOAEv&type=tcp#Tunnel%F0%9F%87%B3%F0%9F%87%B1-%40Fatemehh067\\n\\nhttp://tun.biastore.ir:2096/sub/effefc92f1r2jzr0\",\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":7601,\"created_at\":\"2026-09-23 11:24:08\",\"completed_at\":\"2026-09-23 14:19:42\",\"expires_at\":\"2026-10-23 17:49:42\",\"cancelled_at\":\"2026-11-04 10:37:34\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":null,\"xui_sub_id\":null,\"xui_inbound_ids\":null,\"xui_subscription_url\":null,\"xui_uuid\":null,\"xui_total_bytes\":null,\"xui_used_bytes\":null,\"low_traffic_notified\":0,\"expiry_notified\":1,\"service_plan_id\":null,\"service_title_snapshot\":null,\"service_config_snapshot\":null,\"source_database\":\"bot(7).db\",\"source_subscription_id\":9,\"source_status\":\"user_deleted\",\"source_user_id\":\"1146269029\"}',NULL,NULL,'1792777782','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_90','6890732983','import_6890732983_90','tun','1793344323','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','39000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=90; source_status=user_deleted','{\"id\":90,\"user_id\":6890732983,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":39000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-30 07:12:03\",\"completed_at\":\"2026-10-30 07:12:04\",\"expires_at\":\"2026-11-29 10:42:03\",\"cancelled_at\":\"2026-12-01 07:22:43\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_6890732983_1793344323911\",\"xui_sub_id\":\"4b92553a-d372-40ea-a87e-5654dc42d34b\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/4b92553a-d372-40ea-a87e-5654dc42d34b\",\"xui_uuid\":\"d89bfe73-e424-4bfb-b6de-b3e0595e986a\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":10387102854,\"low_traffic_notified\":1,\"expiry_notified\":1,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 39000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":90,\"source_status\":\"user_deleted\",\"source_user_id\":\"6890732983\"}',NULL,NULL,'1795948923','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_91','834025990','import_834025990_91','tun','1793345406','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','190000','50','GB','30',NULL,'Imported from bot(7).db; subscription_id=91; source_status=user_deleted','{\"id\":91,\"user_id\":834025990,\"service_type\":\"tun\",\"volume\":\"50G\",\"price\":190000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-30 07:30:06\",\"completed_at\":\"2026-10-30 07:30:10\",\"expires_at\":\"2026-11-29 11:00:06\",\"cancelled_at\":\"2026-12-01 07:53:00\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_834025990_1793345406429\",\"xui_sub_id\":\"2f1744e9-d46f-415b-b825-d0971ffa9f5c\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/2f1744e9-d46f-415b-b825-d0971ffa9f5c\",\"xui_uuid\":\"cb16c0cd-8841-4159-9e9a-b8df5d001784\",\"xui_total_bytes\":64424509440,\"xui_used_bytes\":62164968569,\"low_traffic_notified\":1,\"expiry_notified\":1,\"service_plan_id\":107,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 107, \\\"volume\\\": \\\"50G\\\", \\\"price\\\": 190000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":91,\"source_status\":\"user_deleted\",\"source_user_id\":\"834025990\"}',NULL,NULL,'1795950006','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_92','430243105','import_430243105_92','test','1793389552','Test','4900','1','GB','30',NULL,'Imported from bot(7).db; subscription_id=92; source_status=user_deleted','{\"id\":92,\"user_id\":430243105,\"service_type\":\"test\",\"volume\":\"1G\",\"price\":4900,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-30 19:45:52\",\"completed_at\":\"2026-10-30 19:45:54\",\"expires_at\":\"2026-11-29 23:15:52\",\"cancelled_at\":\"2026-11-30 13:52:28\",\"cancelled_by\":430243105,\"cancellation_reason\":\"user_requested_delete\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_430243105_1793389552894\",\"xui_sub_id\":\"a167333f-39a6-4d8b-bf3b-dc20c369b7a7\",\"xui_inbound_ids\":\"[99, 106, 108, 120, 126, 128, 129, 131]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/a167333f-39a6-4d8b-bf3b-dc20c369b7a7\",\"xui_uuid\":\"e197babe-c7f3-45f9-8187-8e7680bda39a\",\"xui_total_bytes\":1073741824,\"xui_used_bytes\":962655539,\"low_traffic_notified\":0,\"expiry_notified\":1,\"service_plan_id\":137,\"service_title_snapshot\":\"Test\",\"service_config_snapshot\":\"{\\\"service_id\\\": 62, \\\"code\\\": \\\"test\\\", \\\"title\\\": \\\"Test\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 0, \\\"extra_gb_price\\\": 0, \\\"plan_id\\\": 137, \\\"volume\\\": \\\"1G\\\", \\\"price\\\": 4900, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 120, 126, 128, 129, 131]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":92,\"source_status\":\"user_deleted\",\"source_user_id\":\"430243105\"}',NULL,NULL,'1795994152','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_93','7861656775','import_7861656775_93','tun','1793394407','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','39000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=93; source_status=user_deleted','{\"id\":93,\"user_id\":7861656775,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":39000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-10-30 21:06:47\",\"completed_at\":\"2026-10-30 21:06:48\",\"expires_at\":\"2026-11-30 00:36:47\",\"cancelled_at\":\"2026-12-01 21:10:23\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7861656775_1793394407314\",\"xui_sub_id\":\"35ea96ae-26f8-4a0e-95cb-ff68aebe2a48\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/35ea96ae-26f8-4a0e-95cb-ff68aebe2a48\",\"xui_uuid\":\"bff13ab9-cd2f-4912-97d9-2e6a2eb802a0\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":10187663955,\"low_traffic_notified\":1,\"expiry_notified\":1,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 39000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":93,\"source_status\":\"user_deleted\",\"source_user_id\":\"7861656775\"}',NULL,NULL,'1795999007','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_94','7861656775','import_7861656775_94','uu','1793515646','Tunnel ðŸ‡ºðŸ‡¸','32874','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=94; source_status=user_deleted','{\"id\":94,\"user_id\":7861656775,\"service_type\":\"uu\",\"volume\":\"10G\",\"price\":32874,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-01 06:47:26\",\"completed_at\":\"2026-11-01 06:47:37\",\"expires_at\":\"2026-12-01 10:17:26\",\"cancelled_at\":\"2026-11-13 15:06:46\",\"cancelled_by\":7861656775,\"cancellation_reason\":\"user_requested_delete\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7861656775_1793515646231\",\"xui_sub_id\":\"ojgmlm5lciyjpd4g\",\"xui_inbound_ids\":\"[131]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/ojgmlm5lciyjpd4g\",\"xui_uuid\":\"afd04d72-4510-4eb4-8b06-d48668875b79\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":10739342999,\"low_traffic_notified\":1,\"expiry_notified\":0,\"service_plan_id\":144,\"service_title_snapshot\":\"Tunnel ðŸ‡ºðŸ‡¸\",\"service_config_snapshot\":\"{\\\"service_id\\\": 65, \\\"code\\\": \\\"uu\\\", \\\"title\\\": \\\"Tunnel ðŸ‡ºðŸ‡¸\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 0, \\\"extra_gb_price\\\": 0, \\\"plan_id\\\": 144, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 32874, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [131]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":94,\"source_status\":\"user_deleted\",\"source_user_id\":\"7861656775\"}',NULL,NULL,'1796120246','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_95','7861656775','import_7861656775_95','tun','1793712464','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','78000','20','GB','30',NULL,'Imported from bot(7).db; subscription_id=95; source_status=user_deleted','{\"id\":95,\"user_id\":7861656775,\"service_type\":\"tun\",\"volume\":\"20G\",\"price\":78000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-03 13:27:44\",\"completed_at\":\"2026-11-03 13:27:45\",\"expires_at\":\"2026-12-03 16:57:44\",\"cancelled_at\":\"2026-12-05 13:43:18\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7861656775_1793712464134\",\"xui_sub_id\":\"14f3806f-a770-46bc-9625-7e8f8d447cab\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/14f3806f-a770-46bc-9625-7e8f8d447cab\",\"xui_uuid\":\"52163ce1-03c9-4c21-97d7-69a5d45042cd\",\"xui_total_bytes\":21474836480,\"xui_used_bytes\":20936703097,\"low_traffic_notified\":1,\"expiry_notified\":1,\"service_plan_id\":104,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 104, \\\"volume\\\": \\\"20G\\\", \\\"price\\\": 78000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":95,\"source_status\":\"user_deleted\",\"source_user_id\":\"7861656775\"}',NULL,NULL,'1796317064','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_96','6890732983','import_6890732983_96','tun','1793721088','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','115000','30','GB','30',NULL,'Imported from bot(7).db; subscription_id=96; source_status=user_deleted','{\"id\":96,\"user_id\":6890732983,\"service_type\":\"tun\",\"volume\":\"30G\",\"price\":115000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-03 15:51:28\",\"completed_at\":\"2026-11-03 15:51:30\",\"expires_at\":\"2026-12-03 19:21:28\",\"cancelled_at\":\"2026-12-05 16:14:37\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_6890732983_1793721088937\",\"xui_sub_id\":\"02533757-c038-4d7d-8b97-8b330b50d64c\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/02533757-c038-4d7d-8b97-8b330b50d64c\",\"xui_uuid\":\"18aebe23-074d-4ae9-a8cc-76b2c7ff2ccd\",\"xui_total_bytes\":32212254720,\"xui_used_bytes\":32130338176,\"low_traffic_notified\":1,\"expiry_notified\":1,\"service_plan_id\":105,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 105, \\\"volume\\\": \\\"30G\\\", \\\"price\\\": 115000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":96,\"source_status\":\"user_deleted\",\"source_user_id\":\"6890732983\"}',NULL,NULL,'1796325688','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_97','7638051893','import_7638051893_97','tun','1793785767','Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª','39000','10','GB','30',NULL,'Imported from bot(7).db; subscription_id=97; source_status=user_deleted','{\"id\":97,\"user_id\":7638051893,\"service_type\":\"tun\",\"volume\":\"10G\",\"price\":39000,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-04 09:49:27\",\"completed_at\":\"2026-11-04 09:49:28\",\"expires_at\":\"2026-12-04 13:19:27\",\"cancelled_at\":\"2026-12-06 09:56:33\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7638051893_1793785767497\",\"xui_sub_id\":\"82fb0c62-661b-4f7c-8a11-f3abfaa56714\",\"xui_inbound_ids\":\"[99, 106, 129]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/82fb0c62-661b-4f7c-8a11-f3abfaa56714\",\"xui_uuid\":\"3507702e-6ec5-4712-8d56-bc723920948c\",\"xui_total_bytes\":10737418240,\"xui_used_bytes\":0,\"low_traffic_notified\":0,\"expiry_notified\":1,\"service_plan_id\":103,\"service_title_snapshot\":\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\",\"service_config_snapshot\":\"{\\\"service_id\\\": 61, \\\"code\\\": \\\"tun\\\", \\\"title\\\": \\\"Tunnel ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ª\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 2500, \\\"extra_gb_price\\\": 3500, \\\"plan_id\\\": 103, \\\"volume\\\": \\\"10G\\\", \\\"price\\\": 39000, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 129]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":97,\"source_status\":\"user_deleted\",\"source_user_id\":\"7638051893\"}',NULL,NULL,'1796390367','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_98','7638051893','import_7638051893_98','test','1793786887','ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª','0','100','MB','-30',NULL,'Imported from bot(7).db; subscription_id=98; source_status=user_deleted','{\"id\":98,\"user_id\":7638051893,\"service_type\":\"test\",\"volume\":\"100 MB\",\"price\":0,\"duration_months\":-1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-04 10:08:07\",\"completed_at\":\"2026-11-04 10:08:07\",\"expires_at\":\"2026-11-05 13:38:05\",\"cancelled_at\":\"2026-11-04 15:48:30\",\"cancelled_by\":7638051893,\"cancellation_reason\":\"user_requested_delete\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"test-7638051893-1793786885993\",\"xui_sub_id\":\"fc705546-e7ed-46ae-96dd-0622e0d1e57c\",\"xui_inbound_ids\":\"[99, 106, 108, 120, 126, 128, 129, 131, 136]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/fc705546-e7ed-46ae-96dd-0622e0d1e57c\",\"xui_uuid\":\"33dd8778-4748-437a-81b0-22d4afb776c9\",\"xui_total_bytes\":104857600,\"xui_used_bytes\":105792068,\"low_traffic_notified\":1,\"expiry_notified\":0,\"service_plan_id\":null,\"service_title_snapshot\":\"ðŸ§ª Ú©Ø§Ù†ÙÛŒÚ¯ ØªØ³Øª\",\"service_config_snapshot\":\"{\\\"test\\\": true, \\\"volume_mb\\\": 100, \\\"days\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 120, 126, 128, 129, 131, 136]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":98,\"source_status\":\"user_deleted\",\"source_user_id\":\"7638051893\"}',NULL,NULL,'1793885885','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL),
('sqlite_sub_99','7507313082','import_7507313082_99','tunn','1793821220','Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡®ðŸ‡ºðŸ‡¸ðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿','102149','20','GB','30',NULL,'Imported from bot(7).db; subscription_id=99; source_status=user_deleted','{\"id\":99,\"user_id\":7507313082,\"service_type\":\"tunn\",\"volume\":\"20G\",\"price\":102149,\"duration_months\":1,\"subscription_text\":null,\"subscription_media_type\":null,\"subscription_media_id\":null,\"status\":\"user_deleted\",\"admin_message_id\":null,\"created_at\":\"2026-11-04 19:40:20\",\"completed_at\":\"2026-11-04 19:40:23\",\"expires_at\":\"2026-12-04 23:10:20\",\"cancelled_at\":\"2026-12-06 20:11:19\",\"cancelled_by\":null,\"cancellation_reason\":\"automatic_expired_cleanup\",\"subscription_media_archive_chat_id\":null,\"subscription_media_archive_message_id\":null,\"subscription_media_local_path\":null,\"renewal_count\":0,\"last_renewed_at\":null,\"last_renewal_price\":0,\"xui_email\":\"tg_7507313082_1793821220703\",\"xui_sub_id\":\"4e66ff7d-89bf-4366-9140-370f11a4aa1d\",\"xui_inbound_ids\":\"[99, 106, 108, 120, 126, 128, 129, 131]\",\"xui_subscription_url\":\"https://mysite.biastore.ir:2096/sub/4e66ff7d-89bf-4366-9140-370f11a4aa1d\",\"xui_uuid\":\"0d414aaf-a539-4f2e-b61a-35f31bea9a32\",\"xui_total_bytes\":21474836480,\"xui_used_bytes\":19507516249,\"low_traffic_notified\":1,\"expiry_notified\":1,\"service_plan_id\":147,\"service_title_snapshot\":\"Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡®ðŸ‡ºðŸ‡¸ðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿\",\"service_config_snapshot\":\"{\\\"service_id\\\": 67, \\\"code\\\": \\\"tunn\\\", \\\"title\\\": \\\"Tunnelâº ðŸ‡¬ðŸ‡§ðŸ‡¹ðŸ‡·ðŸ‡©ðŸ‡ªðŸ‡«ðŸ‡®ðŸ‡ºðŸ‡¸ðŸ‡µðŸ‡±ðŸ‡¨ðŸ‡¿\\\", \\\"active_at_purchase\\\": 1, \\\"sort_order\\\": 100, \\\"legacy_key\\\": null, \\\"extra_day_price\\\": 0, \\\"extra_gb_price\\\": 0, \\\"plan_id\\\": 147, \\\"volume\\\": \\\"20G\\\", \\\"price\\\": 102149, \\\"duration_months\\\": 1, \\\"inbound_ids\\\": [99, 106, 108, 120, 126, 128, 129, 131]}\",\"source_database\":\"bot(7).db\",\"source_subscription_id\":99,\"source_status\":\"user_deleted\",\"source_user_id\":\"7507313082\"}',NULL,NULL,'1796425820','[]','user_deleted','0','0',NULL,'0','0',NULL,NULL,'0',NULL,NULL);
/*!40000 ALTER TABLE `invoice` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `invoice_sales_history`
--

DROP TABLE IF EXISTS `invoice_sales_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `invoice_sales_history` (
  `id_invoice` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `id_user` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `time_sell` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name_product` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `price_product` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `discount_amount` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `discount_code` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cleaned_up` tinyint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id_invoice`),
  KEY `idx_ish_user` (`id_user`),
  KEY `idx_ish_time` (`time_sell`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `invoice_sales_history`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `invoice_sales_history` WRITE;
/*!40000 ALTER TABLE `invoice_sales_history` DISABLE KEYS */;
/*!40000 ALTER TABLE `invoice_sales_history` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `jovadpanel_configs`
--

DROP TABLE IF EXISTS `jovadpanel_configs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `jovadpanel_configs` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `code_panel` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name_panel` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `username` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `id_invoice` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remote_id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `label` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `sub_url` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `proto` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `renewal_state` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` int unsigned NOT NULL DEFAULT '0',
  `updated_at` int unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_jovad_service` (`code_panel`,`username`),
  KEY `idx_jovad_remote` (`code_panel`,`remote_id`),
  KEY `idx_jovad_label` (`code_panel`,`label`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jovadpanel_configs`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `jovadpanel_configs` WRITE;
/*!40000 ALTER TABLE `jovadpanel_configs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jovadpanel_configs` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `jovadpanel_orders`
--

DROP TABLE IF EXISTS `jovadpanel_orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `jovadpanel_orders` (
  `id_invoice` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `code_panel` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `username` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kind` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'unlimited',
  `devices` int NOT NULL DEFAULT '0',
  `days` int NOT NULL DEFAULT '0',
  `channels` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `channel_source` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` int unsigned NOT NULL DEFAULT '0',
  `updated_at` int unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`id_invoice`),
  KEY `idx_jovad_order_panel` (`code_panel`,`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jovadpanel_orders`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `jovadpanel_orders` WRITE;
/*!40000 ALTER TABLE `jovadpanel_orders` DISABLE KEYS */;
/*!40000 ALTER TABLE `jovadpanel_orders` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `logs_api`
--

DROP TABLE IF EXISTS `logs_api`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `logs_api` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `header` json DEFAULT NULL,
  `data` json DEFAULT NULL,
  `ip` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `time` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `actions` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `logs_api`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `logs_api` WRITE;
/*!40000 ALTER TABLE `logs_api` DISABLE KEYS */;
/*!40000 ALTER TABLE `logs_api` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `manual_sales_settings`
--

DROP TABLE IF EXISTS `manual_sales_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `manual_sales_settings` (
  `setting_key` varchar(100) NOT NULL,
  `setting_value` text NOT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`setting_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `manual_sales_settings`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `manual_sales_settings` WRITE;
/*!40000 ALTER TABLE `manual_sales_settings` DISABLE KEYS */;
/*!40000 ALTER TABLE `manual_sales_settings` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `manualsell`
--

DROP TABLE IF EXISTS `manualsell`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `manualsell` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `codepanel` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `codeproduct` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `namerecord` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `username` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contentrecord` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `file_ext` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sub_link` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `group_id` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `group_size` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_manualsell_group` (`group_id`),
  KEY `idx_ms_codepanel` (`codepanel`),
  KEY `idx_ms_username` (`username`(191))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `manualsell`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `manualsell` WRITE;
/*!40000 ALTER TABLE `manualsell` DISABLE KEYS */;
/*!40000 ALTER TABLE `manualsell` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `marzban_panel`
--

DROP TABLE IF EXISTS `marzban_panel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `marzban_panel` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `position` int NOT NULL DEFAULT '0',
  `code_panel` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name_panel` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `status` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `url_panel` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `username_panel` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password_panel` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `api_key` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pasarguard_auth_mode` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'api_key',
  `xui_api_token` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `xui_api_mode` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'legacy',
  `xui_monitor_state` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `ip_limit_guard` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'offipguard',
  `agent` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sublink` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `config` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `auto_file` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'offautofile',
  `MethodUsername` varchar(700) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `TestAccount` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `limit_panel` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `namecustom` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Methodextend` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `conecton` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `linksubx` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `inboundid` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `inboundstatus` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hosts` json DEFAULT NULL,
  `inbound_deactive` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `time_usertest` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `val_usertest` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `secret_code` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `priceChangeloc` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `priceextravolume` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `pricecustomvolume` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `pricecustomtime` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `custom_duration_pricing` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `priceextratime` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `mainvolume` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `maxvolume` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `maintime` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `maxtime` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `status_extend` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `datelogin` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `proxies` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `inbounds` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `subvip` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `changeloc` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `on_hold_test` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `version_panel` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `customvolume` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `hide_user` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `guard_service_ids` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `guard_note` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `guard_auto_delete_days` int DEFAULT NULL,
  `guard_auto_renewals` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `remna_api_token` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `remna_squad` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shop_features` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `remna_revoke` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'off',
  `remna_server_picker` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'off',
  `remna_usage_btn` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'on',
  `rebecca_service_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `guard_version` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `test_settings` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `jovad_devices` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `jovad_channels` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fx_pricing_config` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `reservation_settings` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `national_net_status` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'off_national_net',
  `stock_source_panel` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `marzban_panel`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `marzban_panel` WRITE;
/*!40000 ALTER TABLE `marzban_panel` DISABLE KEYS */;
INSERT INTO `marzban_panel` VALUES
(1,0,'fca7','Tunnel 🇹🇷🇩🇪🇫🇷','active','https://tun.biastore.ir:2087/xn0fCCU3WGK2Pn5U1U','null','null',NULL,'api_key','U3OAMmNg1C7FVB24Os1rky3OQawCuE73T9BMY5BWlR0hcWBW','token',NULL,'offipguard','all','onsublink','offconfig','offautofile','آیدی عددی + حروف و عدد رندوم','ONTestAccount','unlimited','none','ریست حجم و زمان','offconecton','https://mysite.biastore.ir:2096/sub','1,2,24,39','x-ui_single','offinbounddisable',NULL,'1','1','100',NULL,NULL,'{\"f\":\"4000\",\"n\":\"4000\",\"n2\":\"4000\"}','{\"f\":\"4000\",\"n\":\"4000\",\"n2\":\"4000\"}','{\"f\":\"4000\",\"n\":\"4000\",\"n2\":\"4000\"}',NULL,'{\"f\":\"4000\",\"n\":\"4000\",\"n2\":\"4000\"}','{\"f\":\"1\",\"n\":\"1\",\"n2\":\"1\"}','{\"f\":\"1000\",\"n\":\"1000\",\"n2\":\"1000\"}','{\"f\":\"1\",\"n\":\"1\",\"n2\":\"1\"}','{\"f\":\"1000\",\"n\":\"1000\",\"n2\":\"1000\"}','on_extend',NULL,NULL,NULL,'offsubvip','offchangeloc','1','0','{\"f\":\"0\",\"n\":\"0\",\"n2\":\"0\"}',NULL,NULL,NULL,0,NULL,NULL,NULL,'{\"extravolume\":\"0\",\"directbuy\":\"1\",\"timeextra\":\"0\",\"disorder\":\"0\",\"changeservice\":\"0\",\"showprice\":\"0\",\"configbtn\":\"1\",\"refund\":\"0\",\"categorygeneral\":\"1\",\"categorytime\":\"0\"}','off','off','on',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'off_national_net',NULL),
(2,0,'692c','Tunnel⁺ 🇬🇧🇹🇷🇩🇪🇵🇱🇨🇿🇯🇵🇫🇷','active','https://tun.biastore.ir:2087/xn0fCCU3WGK2Pn5U1U','null','null',NULL,'api_key','Qc4th5dpDW8JLq4z9MQYJMxg40tjuk47kdZc7fAdb0z5NYsD','token',NULL,'offipguard','all','onsublink','offconfig','offautofile','آیدی عددی + حروف و عدد رندوم','ONTestAccount','unlimited','none','ریست حجم و زمان','offconecton','https://mysite.biastore.ir:2096/sub','41','x-ui_single','offinbounddisable',NULL,'1','1','100',NULL,NULL,'{\"f\":\"3000\",\"n\":\"3000\",\"n2\":\"3000\"}','{\"f\":\"4000\",\"n\":\"4000\",\"n2\":\"4000\"}','{\"f\":\"4000\",\"n\":\"4000\",\"n2\":\"4000\"}',NULL,'{\"f\":\"4000\",\"n\":\"4000\",\"n2\":\"4000\"}','{\"f\":\"1\",\"n\":\"1\",\"n2\":\"1\"}','{\"f\":\"1000\",\"n\":\"1000\",\"n2\":\"1000\"}','{\"f\":\"1\",\"n\":\"1\",\"n2\":\"1\"}','{\"f\":\"1000\",\"n\":\"1000\",\"n2\":\"1000\"}','on_extend',NULL,NULL,NULL,'offsubvip','offchangeloc','1','0','{\"f\":\"0\",\"n\":\"0\",\"n2\":\"0\"}',NULL,NULL,NULL,0,NULL,NULL,NULL,'{\"extravolume\":\"0\",\"directbuy\":\"1\",\"timeextra\":\"0\",\"disorder\":\"0\",\"changeservice\":\"0\",\"showprice\":\"0\",\"configbtn\":\"1\",\"refund\":\"0\",\"categorygeneral\":\"1\",\"categorytime\":\"0\"}','off','off','on',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'off_national_net',NULL),
(3,0,'1624','Mtproto Tunnel France🇫🇷','active','https://tun.biastore.ir:2087/xn0fCCU3WGK2Pn5U1U','null','null',NULL,'api_key','Qc4th5dpDW8JLq4z9MQYJMxg40tjuk47kdZc7fAdb0z5NYsD','token',NULL,'offipguard','all','onsublink','offconfig','offautofile','آیدی عددی + حروف و عدد رندوم','ONTestAccount','unlimited','none','ریست حجم و زمان','offconecton','https://mysite.biastore.ir:2096/sub','41','x-ui_single','offinbounddisable',NULL,'1','1','100',NULL,NULL,'{\"f\":\"4000\",\"n\":\"4000\",\"n2\":\"4000\"}','{\"f\":\"4000\",\"n\":\"4000\",\"n2\":\"4000\"}','{\"f\":\"4000\",\"n\":\"4000\",\"n2\":\"4000\"}',NULL,'{\"f\":\"4000\",\"n\":\"4000\",\"n2\":\"4000\"}','{\"f\":\"1\",\"n\":\"1\",\"n2\":\"1\"}','{\"f\":\"1000\",\"n\":\"1000\",\"n2\":\"1000\"}','{\"f\":\"1\",\"n\":\"1\",\"n2\":\"1\"}','{\"f\":\"1000\",\"n\":\"1000\",\"n2\":\"1000\"}','on_extend',NULL,NULL,NULL,'offsubvip','offchangeloc','1','0','{\"f\":\"0\",\"n\":\"0\",\"n2\":\"0\"}',NULL,NULL,NULL,0,NULL,NULL,NULL,'{\"extravolume\":\"0\",\"directbuy\":\"1\",\"timeextra\":\"0\",\"disorder\":\"0\",\"changeservice\":\"0\",\"showprice\":\"0\",\"configbtn\":\"1\",\"refund\":\"0\",\"categorygeneral\":\"1\",\"categorytime\":\"0\"}','off','off','on',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'off_national_net',NULL);
/*!40000 ALTER TABLE `marzban_panel` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `nm_config_stock`
--

DROP TABLE IF EXISTS `nm_config_stock`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `nm_config_stock` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `shelf_id` bigint unsigned DEFAULT NULL,
  `codepanel` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'auto',
  `codeproduct` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'auto',
  `tier` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'auto',
  `format` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'link',
  `content` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `sub_link` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `status` enum('active','reserved','delivered','disabled') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `assigned_user` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `assigned_invoice` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `assigned_mode` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` int unsigned NOT NULL DEFAULT '0',
  `reserved_at` int unsigned DEFAULT NULL,
  `delivered_at` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_nm_config_stock_content` (`content`(191)),
  KEY `idx_nm_stock_lookup` (`status`,`codepanel`,`codeproduct`,`tier`),
  KEY `idx_nm_stock_shelf` (`status`,`shelf_id`),
  KEY `idx_nm_stock_invoice` (`assigned_invoice`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nm_config_stock`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `nm_config_stock` WRITE;
/*!40000 ALTER TABLE `nm_config_stock` DISABLE KEYS */;
/*!40000 ALTER TABLE `nm_config_stock` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `nm_config_stock_log`
--

DROP TABLE IF EXISTS `nm_config_stock_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `nm_config_stock_log` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `stock_id` bigint unsigned DEFAULT NULL,
  `id_user` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_invoice` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `action` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` int unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_nm_stock_log_invoice` (`id_invoice`),
  KEY `idx_nm_stock_log_user` (`id_user`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nm_config_stock_log`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `nm_config_stock_log` WRITE;
/*!40000 ALTER TABLE `nm_config_stock_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `nm_config_stock_log` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `nm_stock_product_map`
--

DROP TABLE IF EXISTS `nm_stock_product_map`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `nm_stock_product_map` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `source_codepanel` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'auto',
  `stock_codepanel` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'auto',
  `codeproduct` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'auto',
  `category` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `category_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `category_name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `volume_gb` decimal(10,2) NOT NULL DEFAULT '0.00',
  `service_days` int NOT NULL DEFAULT '0',
  `price` bigint NOT NULL DEFAULT '0',
  `status` enum('active','disabled') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `created_at` int unsigned NOT NULL DEFAULT '0',
  `updated_at` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_nm_stock_product_map` (`source_codepanel`,`stock_codepanel`,`codeproduct`),
  KEY `idx_nm_stock_product_lookup` (`status`,`source_codepanel`,`codeproduct`),
  KEY `idx_nm_stock_product_category` (`status`,`source_codepanel`,`category`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nm_stock_product_map`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `nm_stock_product_map` WRITE;
/*!40000 ALTER TABLE `nm_stock_product_map` DISABLE KEYS */;
/*!40000 ALTER TABLE `nm_stock_product_map` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `nm_stock_shelves`
--

DROP TABLE IF EXISTS `nm_stock_shelves`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `nm_stock_shelves` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `source_codepanel` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'auto',
  `stock_codepanel` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'auto',
  `category_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `category_name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `codeproduct` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'auto',
  `product_name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `volume_gb` decimal(10,2) NOT NULL DEFAULT '0.00',
  `service_days` int NOT NULL DEFAULT '0',
  `price` bigint NOT NULL DEFAULT '0',
  `status` enum('active','disabled') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `created_at` int unsigned NOT NULL DEFAULT '0',
  `updated_at` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_nm_stock_shelf_name_panel` (`name`,`source_codepanel`),
  KEY `idx_nm_stock_shelf_lookup` (`status`,`source_codepanel`,`codeproduct`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nm_stock_shelves`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `nm_stock_shelves` WRITE;
/*!40000 ALTER TABLE `nm_stock_shelves` DISABLE KEYS */;
/*!40000 ALTER TABLE `nm_stock_shelves` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `notification`
--

DROP TABLE IF EXISTS `notification`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `notification` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `duration_hours` tinyint unsigned NOT NULL,
  `created_at` int NOT NULL,
  `expires_at` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_expires_at` (`expires_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notification`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `notification` WRITE;
/*!40000 ALTER TABLE `notification` DISABLE KEYS */;
/*!40000 ALTER TABLE `notification` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `order_discount_log`
--

DROP TABLE IF EXISTS `order_discount_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_discount_log` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `id_user` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `id_invoice` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `code` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kind` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'sell',
  `value_type` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'percent',
  `value_raw` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `price_before` bigint NOT NULL DEFAULT '0',
  `discount_amount` bigint NOT NULL DEFAULT '0',
  `price_after` bigint NOT NULL DEFAULT '0',
  `section` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_odl_user` (`id_user`),
  KEY `idx_odl_invoice` (`id_invoice`),
  KEY `idx_odl_code` (`code`),
  KEY `idx_odl_created` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_discount_log`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `order_discount_log` WRITE;
/*!40000 ALTER TABLE `order_discount_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `order_discount_log` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `payment_fulfillment`
--

DROP TABLE IF EXISTS `payment_fulfillment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_fulfillment` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `id_order` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payment_report_id` int unsigned DEFAULT NULL,
  `operation_type` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `state` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `processing_token` char(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `lease_expires_at` int unsigned DEFAULT NULL,
  `attempt_count` int unsigned NOT NULL DEFAULT '0',
  `before_state` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `target_state` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `result_state` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `last_error` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` int unsigned NOT NULL,
  `updated_at` int unsigned NOT NULL,
  `completed_at` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_pf_id_order` (`id_order`),
  KEY `idx_pf_state_lease` (`state`,`lease_expires_at`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment_fulfillment`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `payment_fulfillment` WRITE;
/*!40000 ALTER TABLE `payment_fulfillment` DISABLE KEYS */;
INSERT INTO `payment_fulfillment` VALUES
(1,'0ddbb810af',1,'getconfigafterpay','completed','91f552893837410b716aa8c85ca57262',NULL,1,'{\"username\":\"7638051893-9609\",\"exists\":false}','{\"username\":\"7638051893-9609\",\"panel\":\"Tunnel 🇹🇷🇩🇪🇫🇷\"}','{\"username\":\"7638051893-9609\",\"renamed_from\":null}',NULL,1797231647,1797231649,1797231649),
(2,'bc7db44c69',3,'wallet','completed','66cd76ade664e3a341ab3d0d7bce2e29',NULL,1,NULL,NULL,'{\"credited\":45000,\"balance_after\":45288}',NULL,1797446522,1797446522,1797446522);
/*!40000 ALTER TABLE `payment_fulfillment` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `pinned_messages`
--

DROP TABLE IF EXISTS `pinned_messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pinned_messages` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `chat_id` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `message_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `unpin_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_unpin_at` (`unpin_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pinned_messages`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `pinned_messages` WRITE;
/*!40000 ALTER TABLE `pinned_messages` DISABLE KEYS */;
/*!40000 ALTER TABLE `pinned_messages` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `premium_emojis`
--

DROP TABLE IF EXISTS `premium_emojis`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `premium_emojis` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `emoji` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `custom_emoji_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `label` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` int unsigned NOT NULL DEFAULT '0',
  `updated_at` int unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_emoji_cid` (`emoji`,`custom_emoji_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `premium_emojis`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `premium_emojis` WRITE;
/*!40000 ALTER TABLE `premium_emojis` DISABLE KEYS */;
/*!40000 ALTER TABLE `premium_emojis` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `processed_updates`
--

DROP TABLE IF EXISTS `processed_updates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `processed_updates` (
  `update_id` bigint unsigned NOT NULL,
  `processed_at` int unsigned NOT NULL,
  PRIMARY KEY (`update_id`),
  KEY `idx_processed_updates_time` (`processed_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `processed_updates`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `processed_updates` WRITE;
/*!40000 ALTER TABLE `processed_updates` DISABLE KEYS */;
INSERT INTO `processed_updates` VALUES
(65630573,1797444385),
(65630574,1797444397),
(65630575,1797444433),
(65630576,1797444444),
(65630577,1797444446),
(65630578,1797444458),
(65630579,1797444461),
(65630580,1797444470),
(65630581,1797444476),
(65630582,1797444477),
(65630583,1797444497),
(65630584,1797444499),
(65630585,1797444504),
(65630586,1797444508),
(65630587,1797444511),
(65630588,1797444577),
(65630589,1797444579),
(65630590,1797444581),
(65630591,1797444608),
(65630592,1797444614),
(65630593,1797444620),
(65630594,1797444622),
(65630595,1797444627),
(65630596,1797444631),
(65630597,1797444633),
(65630598,1797444636),
(65630599,1797444641),
(65630600,1797444655),
(65630601,1797444658),
(65630602,1797444661),
(65630603,1797444665),
(65630604,1797444673),
(65630605,1797444702),
(65630606,1797444715),
(65630607,1797444763),
(65630608,1797444809),
(65630609,1797444809),
(65630610,1797444814),
(65630611,1797444851),
(65630612,1797444856),
(65630613,1797444884),
(65630614,1797444897),
(65630615,1797444901),
(65630616,1797444922),
(65630617,1797444927),
(65630618,1797444939),
(65630619,1797444957),
(65630620,1797444962),
(65630621,1797444967),
(65630622,1797444980),
(65630623,1797444983),
(65630624,1797444989),
(65630625,1797445003),
(65630626,1797445008),
(65630627,1797445011),
(65630628,1797445020),
(65630629,1797445022),
(65630630,1797445025),
(65630631,1797445095),
(65630632,1797445101),
(65630633,1797445110),
(65630634,1797445122),
(65630635,1797445134),
(65630636,1797445144),
(65630637,1797445160),
(65630638,1797445172),
(65630639,1797445178),
(65630640,1797445491),
(65630641,1797445493),
(65630642,1797445494),
(65630643,1797445501),
(65630644,1797445505),
(65630645,1797445511),
(65630646,1797445585),
(65630647,1797445602),
(65630648,1797445674),
(65630649,1797445719),
(65630650,1797445828),
(65630651,1797445830),
(65630652,1797445837),
(65630653,1797445847),
(65630654,1797445849),
(65630655,1797445863),
(65630656,1797445872),
(65630657,1797445886),
(65630658,1797445948),
(65630659,1797446186),
(65630660,1797446190),
(65630661,1797446196),
(65630662,1797446213),
(65630663,1797446223),
(65630664,1797446229),
(65630665,1797446236),
(65630666,1797446244),
(65630667,1797446250),
(65630668,1797446253),
(65630669,1797446259),
(65630670,1797446263),
(65630671,1797446265),
(65630672,1797446272),
(65630673,1797446276),
(65630674,1797446522),
(65630675,1797446677),
(65630676,1797446680),
(65630677,1797447049),
(65630678,1797447056),
(65630679,1797447062),
(65630680,1797447067),
(65630681,1797447072),
(65630682,1797447080),
(65630683,1797447082),
(65630684,1797447086),
(65630685,1797447097),
(65630686,1797447097),
(65630687,1797447103),
(65630688,1797447119),
(65630689,1797447128),
(65630690,1797447132),
(65630691,1797447136),
(65630692,1797447152),
(65630693,1797447154),
(65630694,1797447157),
(65630695,1797447164),
(65630696,1797447171),
(65630697,1797447173),
(65630698,1797447180),
(65630699,1797447184),
(65630700,1797447187),
(65630701,1797447192),
(65630702,1797447211),
(65630703,1797447216),
(65630704,1797447217),
(65630705,1797447220),
(65630706,1797447222),
(65630707,1797447229),
(65630708,1797447233),
(65630709,1797447242),
(65630710,1797447246),
(65630711,1797447249),
(65630712,1797447275),
(65630713,1797447281),
(65630714,1797447285),
(65630715,1797447369),
(65630716,1797447389),
(65630717,1797447411),
(65630718,1797447420),
(65630719,1797447427),
(65630720,1797447434),
(65630721,1797447436),
(65630722,1797447440),
(65630723,1797447444),
(65630724,1797447454),
(65630725,1797447461),
(65630726,1797447464),
(65630727,1797447472),
(65630728,1797447475),
(65630729,1797447477),
(65630730,1797447601),
(65630731,1797447604),
(65630732,1797447629),
(65630733,1797447723),
(65630734,1797447735),
(65630735,1797447770),
(65630736,1797447771),
(65630737,1797447863),
(65630738,1797447883),
(65630739,1797449559),
(65630740,1797450577),
(65630741,1797450580),
(65630742,1797450584),
(65630743,1797450587),
(65630744,1797450613),
(65630745,1797450616),
(65630746,1797450619),
(65630747,1797450621),
(65630748,1797450650),
(65630749,1797450653),
(65630750,1797450666),
(65630751,1797451534),
(65630752,1797451537),
(65630753,1797451539),
(65630754,1797451541),
(65630755,1797451543),
(65630756,1797451549),
(65630757,1797451563),
(65630758,1797451568),
(65630759,1797451591),
(65630760,1797451603),
(65630761,1797451623),
(65630762,1797451626),
(65630763,1797451628),
(65630764,1797451655),
(65630765,1797451688),
(65630766,1797451702),
(65630767,1797451711),
(65630768,1797451719),
(65630769,1797451726),
(65630770,1797451729),
(65630771,1797451731),
(65630772,1797451733),
(65630773,1797451753),
(65630774,1797451761),
(65630775,1797451766),
(65630776,1797451768),
(65630777,1797451773),
(65630778,1797451782),
(65630779,1797451798),
(65630780,1797451818),
(65630781,1797451822),
(65630782,1797451829),
(65630783,1797451831),
(65630784,1797452279),
(65630785,1797452280),
(65630786,1797452282),
(65630787,1797452285),
(65630788,1797452287),
(65630789,1797452288),
(65630790,1797452314),
(65630791,1797452316),
(65630792,1797452318),
(65630793,1797452483),
(65630794,1797452485),
(65630795,1797452486),
(65630796,1797452492),
(65630797,1797452493),
(65630798,1797452496),
(65630799,1797452498),
(65630800,1797452616),
(65630801,1797452617),
(65630802,1797453345),
(65630803,1797454639),
(65630804,1797455023),
(65630805,1797455027),
(65630806,1797455029),
(65630807,1797455031),
(65630808,1797455039),
(65630809,1797455045),
(65630810,1797455143),
(65630811,1797455789),
(65630812,1797455792),
(65630813,1797455793),
(65630814,1797455795),
(65630815,1797455802),
(65630816,1797455806),
(65630817,1797455976),
(65630818,1797455981),
(65630819,1797456039),
(65630820,1797456040),
(65630821,1797456042),
(65630822,1797456045),
(65630823,1797456048),
(65630824,1797456050),
(65630825,1797456052),
(65630826,1797456055),
(65630827,1797456060),
(65630828,1797456063),
(65630829,1797456064),
(65630830,1797456070),
(65630831,1797456077),
(65630832,1797456079),
(65630833,1797456080),
(65630834,1797456083),
(65630835,1797456103),
(65630836,1797456121),
(65630837,1797456137),
(65630838,1797456302),
(65630839,1797456306),
(65630840,1797456319),
(65630841,1797456332),
(65630842,1797456335),
(65630843,1797456337),
(65630844,1797456342),
(65630845,1797456344),
(65630846,1797456351),
(65630847,1797456361),
(65630848,1797456385),
(65630849,1797456387),
(65630850,1797456400),
(65630851,1797456415),
(65630852,1797456424);
/*!40000 ALTER TABLE `processed_updates` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `product`
--

DROP TABLE IF EXISTS `product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `product` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `code_product` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name_product` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `price_product` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Volume_constraint` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Location` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Service_time` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `agent` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `note` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `data_limit_reset` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `one_buy_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `inbounds` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `proxies` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `category` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `position` int NOT NULL DEFAULT '0',
  `hide_panel` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ip_limit` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `hwid_limit` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `symbolic_limit_enabled` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `symbolic_limit_users` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `product` WRITE;
/*!40000 ALTER TABLE `product` DISABLE KEYS */;
INSERT INTO `product` VALUES
(1,'c081','10G','45000','10','Tunnel 🇹🇷🇩🇪🇫🇷','30','f','10 گیگ تانل فرانسه, ترکیه, آلمان ','no_reset','0',NULL,NULL,'',0,'{}','0','0','0','0'),
(2,'1aec','20G','90000','20','Tunnel 🇹🇷🇩🇪🇫🇷','30','f',' گیگ تانل فرانسه, ترکیه, آلمان ','no_reset','0',NULL,NULL,'',0,'{}','0','0','0','0'),
(3,'e645','30G','135000','30','Tunnel 🇹🇷🇩🇪🇫🇷','30','f',' گیگ تانل فرانسه, ترکیه, آلمان ','no_reset','0',NULL,NULL,'',0,'{}','0','0','0','0'),
(4,'51e1','40G','180000','40','Tunnel 🇹🇷🇩🇪🇫🇷','30','f',' گیگ تانل فرانسه, ترکیه, آلمان ','no_reset','0',NULL,NULL,'',0,'{}','0','0','0','0'),
(5,'647b','50G','225000','50','Tunnel 🇹🇷🇩🇪🇫🇷','30','f',' گیگ تانل فرانسه, ترکیه, آلمان ','no_reset','0',NULL,NULL,'',0,'{}','0','0','0','0'),
(6,'4458','60G','270000','60','Tunnel 🇹🇷🇩🇪🇫🇷','30','f',' گیگ تانل فرانسه, ترکیه, آلمان ','no_reset','0',NULL,NULL,'',0,'{}','0','0','0','0'),
(7,'e0ae','70G','315000','70','Tunnel 🇹🇷🇩🇪🇫🇷','30','f',' گیگ تانل فرانسه, ترکیه, آلمان ','no_reset','0',NULL,NULL,'',0,'{}','0','0','0','0'),
(8,'2b78','80G','360000','80','Tunnel 🇹🇷🇩🇪🇫🇷','30','f',' گیگ تانل فرانسه, ترکیه, آلمان ','no_reset','0',NULL,NULL,'',0,'{}','0','0','0','0'),
(9,'7eb5','90G','405000','90','Tunnel 🇹🇷🇩🇪🇫🇷','30','f',' گیگ تانل فرانسه, ترکیه, آلمان ','no_reset','0',NULL,NULL,'',0,'{}','0','0','0','0'),
(10,'098a','100G','450000','100','Tunnel 🇹🇷🇩🇪🇫🇷','30','f',' گیگ تانل فرانسه, ترکیه, آلمان ','no_reset','0',NULL,NULL,'',0,'{}','0','0','0','0'),
(11,'7492','⁺10G','50','10','Tunnel⁺ 🇬🇧🇹🇷🇩🇪🇵🇱🇨🇿🇯🇵🇫🇷','30','f','تانل ژاپن, فرانسه, ترکیه, آلمان, جمهوری چک, لهستان, انگلستان,','no_reset','0',NULL,NULL,'',0,'{}','0','0','0','0'),
(12,'bd2a','⁺20G','100000','20','Tunnel⁺ 🇬🇧🇹🇷🇩🇪🇵🇱🇨🇿🇯🇵🇫🇷','30','f','تانل ژاپن, فرانسه, ترکیه, آلمان, جمهوری چک, لهستان, انگلستان,','no_reset','0',NULL,NULL,'',0,'{}','0','0','0','0'),
(13,'bc28','⁺30G','145000','30','Tunnel⁺ 🇬🇧🇹🇷🇩🇪🇵🇱🇨🇿🇯🇵🇫🇷','30','f','تانل ژاپن, فرانسه, ترکیه, آلمان, جمهوری چک, لهستان, انگلستان,','no_reset','0',NULL,NULL,'',0,'{}','0','0','0','0'),
(14,'38cf','⁺40G','190000','40','Tunnel⁺ 🇬🇧🇹🇷🇩🇪🇵🇱🇨🇿🇯🇵🇫🇷','30','f','تانل ژاپن, فرانسه, ترکیه, آلمان, جمهوری چک, لهستان, انگلستان,','no_reset','0',NULL,NULL,'',0,'{}','0','0','0','0'),
(15,'73e8','⁺50G','235000','50','Tunnel⁺ 🇬🇧🇹🇷🇩🇪🇵🇱🇨🇿🇯🇵🇫🇷','30','f','تانل ژاپن, فرانسه, ترکیه, آلمان, جمهوری چک, لهستان, انگلستان,','no_reset','0',NULL,NULL,'',0,'{}','0','0','0','0'),
(16,'074f','10GMT','35','10','Mtproto Tunnel France🇫🇷','30','f','سرویس MTProto اختصاصی ','no_reset','0',NULL,NULL,'',0,'{}','0','0','0','0');
/*!40000 ALTER TABLE `product` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `queued_renewal`
--

DROP TABLE IF EXISTS `queued_renewal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `queued_renewal` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `id_user` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `username` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name_panel` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `code_panel` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `code_product` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `new_limit_gb` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `time_day` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `id_invoice` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `bottype` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `applied_at` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `output` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `service_key` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `active_key` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `trigger_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'either',
  `conditions` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `trigger_at` int unsigned DEFAULT NULL,
  `policy` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'reset_all',
  `reset_usage` tinyint(1) NOT NULL DEFAULT '0',
  `payment_ref` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fulfillment` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `processing_token` char(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `lease_expires_at` int unsigned DEFAULT NULL,
  `attempt_count` int unsigned NOT NULL DEFAULT '0',
  `next_attempt_at` int unsigned DEFAULT NULL,
  `last_error` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `stage` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `before_state` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `target_state` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `result_state` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `notified_state` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `legacy` tinyint(1) NOT NULL DEFAULT '0',
  `updated_at` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_qr_active_key` (`active_key`),
  KEY `idx_queued_renewal_username_status` (`username`(191),`status`(50)),
  KEY `idx_qr_status_next` (`status`(50),`next_attempt_at`),
  KEY `idx_qr_payment_ref` (`payment_ref`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `queued_renewal`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `queued_renewal` WRITE;
/*!40000 ALTER TABLE `queued_renewal` DISABLE KEYS */;
/*!40000 ALTER TABLE `queued_renewal` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `reagent_report`
--

DROP TABLE IF EXISTS `reagent_report`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `reagent_report` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `get_gift` tinyint(1) NOT NULL,
  `time` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `reagent` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reagent_report`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `reagent_report` WRITE;
/*!40000 ALTER TABLE `reagent_report` DISABLE KEYS */;
/*!40000 ALTER TABLE `reagent_report` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `remnawave_nodes_cache`
--

DROP TABLE IF EXISTS `remnawave_nodes_cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `remnawave_nodes_cache` (
  `name_panel` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `cache_json` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `ts` int DEFAULT NULL,
  PRIMARY KEY (`name_panel`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `remnawave_nodes_cache`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `remnawave_nodes_cache` WRITE;
/*!40000 ALTER TABLE `remnawave_nodes_cache` DISABLE KEYS */;
/*!40000 ALTER TABLE `remnawave_nodes_cache` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `remnawave_users`
--

DROP TABLE IF EXISTS `remnawave_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `remnawave_users` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `id_user` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_order` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `username` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name_panel` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `panel_uuid` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `short_uuid` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subscription_url` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_product` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'active',
  `created_at` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remna_tier` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `panel_user_id` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_rw_id_user` (`id_user`(191)),
  KEY `idx_rw_username` (`username`(191)),
  KEY `idx_rw_panel` (`name_panel`(191))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `remnawave_users`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `remnawave_users` WRITE;
/*!40000 ALTER TABLE `remnawave_users` DISABLE KEYS */;
/*!40000 ALTER TABLE `remnawave_users` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `renewal_lock`
--

DROP TABLE IF EXISTS `renewal_lock`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `renewal_lock` (
  `service_key` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `lease_expires_at` int unsigned NOT NULL,
  `updated_at` int unsigned NOT NULL,
  PRIMARY KEY (`service_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `renewal_lock`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `renewal_lock` WRITE;
/*!40000 ALTER TABLE `renewal_lock` DISABLE KEYS */;
/*!40000 ALTER TABLE `renewal_lock` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `renewal_operation`
--

DROP TABLE IF EXISTS `renewal_operation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `renewal_operation` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `op_id` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `source` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ref` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `service_key` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `username` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name_panel` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `id_invoice` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `method` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `policy` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `state` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `stage` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempt_count` int unsigned NOT NULL DEFAULT '0',
  `next_attempt_at` int unsigned DEFAULT NULL,
  `before_state` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `target_state` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `result_state` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `last_error` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` int unsigned NOT NULL,
  `updated_at` int unsigned NOT NULL,
  `finalize_context` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `finalize_state` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `finalize_attempts` int unsigned NOT NULL DEFAULT '0',
  `finalize_next` int unsigned DEFAULT NULL,
  `finalize_error` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `finalized_at` int unsigned DEFAULT NULL,
  `notify_state` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notify_attempts` int unsigned NOT NULL DEFAULT '0',
  `notify_next` int unsigned DEFAULT NULL,
  `notify_claimed_at` int unsigned DEFAULT NULL,
  `notify_token` char(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notify_error` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_ro_op_id` (`op_id`),
  KEY `idx_ro_state` (`state`,`next_attempt_at`),
  KEY `idx_ro_service` (`service_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `renewal_operation`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `renewal_operation` WRITE;
/*!40000 ALTER TABLE `renewal_operation` DISABLE KEYS */;
/*!40000 ALTER TABLE `renewal_operation` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `rialit_webhook_event`
--

DROP TABLE IF EXISTS `rialit_webhook_event`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `rialit_webhook_event` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `event_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `event_type` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `token` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `order_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payload` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `state` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `attempts` int NOT NULL DEFAULT '0',
  `next_attempt_at` bigint NOT NULL DEFAULT '0',
  `last_error` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `received_at` bigint NOT NULL DEFAULT '0',
  `processed_at` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_rialit_event` (`event_id`),
  KEY `idx_rialit_event_state` (`state`,`next_attempt_at`),
  KEY `idx_rialit_event_order` (`order_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rialit_webhook_event`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `rialit_webhook_event` WRITE;
/*!40000 ALTER TABLE `rialit_webhook_event` DISABLE KEYS */;
/*!40000 ALTER TABLE `rialit_webhook_event` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `sale_ledger`
--

DROP TABLE IF EXISTS `sale_ledger`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sale_ledger` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `id_user` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `id_invoice` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Service_location` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kind` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name_product` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `amount` bigint NOT NULL DEFAULT '0',
  `source` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'bot',
  `created_at` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_sl_panel_kind_time` (`Service_location`,`kind`,`created_at`),
  KEY `idx_sl_user` (`id_user`),
  KEY `idx_sl_invoice` (`id_invoice`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sale_ledger`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `sale_ledger` WRITE;
/*!40000 ALTER TABLE `sale_ledger` DISABLE KEYS */;
/*!40000 ALTER TABLE `sale_ledger` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `section_media`
--

DROP TABLE IF EXISTS `section_media`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `section_media` (
  `section_id` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `media_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `media_type` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `media_file_id` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `media_text` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `media_entities` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`section_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `section_media`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `section_media` WRITE;
/*!40000 ALTER TABLE `section_media` DISABLE KEYS */;
/*!40000 ALTER TABLE `section_media` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `service_other`
--

DROP TABLE IF EXISTS `service_other`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `service_other` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `id_user` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `username` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `time` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `output` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_so_username` (`username`(191)),
  KEY `idx_so_id_user` (`id_user`(191))
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `service_other`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `service_other` WRITE;
/*!40000 ALTER TABLE `service_other` DISABLE KEYS */;
INSERT INTO `service_other` VALUES
(1,'7638051893','miniapp:fcf3d3828f74dd89ac257b5962c7867c','aa1db7b8','2026/12/16 21:54:21','45000','wallet_purchase','applying','{\"confirmed_username\":\"7638051893-aa1db7b8\",\"confirmed_at\":1797445463}'),
(2,'7638051893','delivery','aa1db7b8','2026/12/16 21:54:23','0','wallet_purchase_effect','sent','[]'),
(3,'7638051893','commission','aa1db7b8','2026/12/16 21:54:21','0','wallet_purchase_effect','done','{\"referrer\":\"0\",\"price\":45000,\"affiliate\":{\"status_commission\":\"oncommission\",\"porsant_one_buy\":\"off_buy_porsant\"},\"paid_count\":23,\"telegram\":false,\"rate\":\"0\",\"award_points\":false}'),
(4,'7638051893','report','aa1db7b8','2026/12/16 21:54:25','0','wallet_purchase_effect','sent','{\"chat\":\"-1005890679259\",\"topic\":\"5\"}'),
(5,'87147109','telegram:16294','a9bf0891','2026/12/16 22:21:32','45000','wallet_purchase','applying','{\"confirmed_username\":\"87147109-ab38\",\"confirmed_at\":1797447093}'),
(6,'87147109','delivery','a9bf0891','2026/12/16 22:21:33','0','wallet_purchase_effect','sent','[]'),
(7,'87147109','commission','a9bf0891','2026/12/16 22:21:32','0','wallet_purchase_effect','done','{\"referrer\":\"0\",\"price\":45000,\"affiliate\":{\"status_commission\":\"oncommission\",\"porsant_one_buy\":\"off_buy_porsant\"},\"paid_count\":4,\"telegram\":true,\"rate\":\"0\",\"award_points\":false}'),
(8,'87147109','report','a9bf0891','2026/12/16 22:21:35','0','wallet_purchase_effect','sent','{\"chat\":\"-1005890679259\",\"topic\":\"5\"}');
/*!40000 ALTER TABLE `service_other` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `setting`
--

DROP TABLE IF EXISTS `setting`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `setting` (
  `Bot_Status` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `roll_Status` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `get_number` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `iran_number` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `NotUser` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Channel_Report` varchar(600) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PublicLog_Channel` varchar(600) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PublicLog_Status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PublicLog_NewSub` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PublicLog_Renewal` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PublicLog_VolumeTopup` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PublicLog_TimeExtra` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PublicLog_WalletDeposit` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `limit_usertest_all` varchar(600) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `affiliatesstatus` varchar(600) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `affiliatespercentage` varchar(600) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `removedayc` varchar(600) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `showcard` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `numbercount` varchar(600) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `statusnewuser` varchar(600) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `statusagentrequest` varchar(600) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `statuscategory` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `statusterffh` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `volumewarn` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `inlinebtnmain` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `auto_remove_reply_keyboard` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'on',
  `user_rich_buttons_enabled` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'off',
  `user_rich_sections` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `verifystart` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_support` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `statusnamecustom` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `statuscategorygenral` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `statussupportpv` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `agentreqprice` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bulkbuy` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `on_hold_day` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cronvolumere` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `verifybucodeuser` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `scorestatus` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Lottery_prize` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `wheelـluck` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `wheelـluck_price` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `btn_status_extned` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `daywarn` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `categoryhelp` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `linkappstatus` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `iplogin` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `wheelagent` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Lotteryagent` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `languageen` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `languageru` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `statusfirstwheel` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `statuslimitchangeloc` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Debtsettlement` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Dice` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `keyboardmain` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `statusnoteforf` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `statuscopycart` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `timeauto_not_verify` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status_keyboard_config` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cron_status` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `limitnumber` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `auth_scope` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'all',
  `antispam_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `antispam_msg_count` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '5',
  `antispam_seconds` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '3',
  `antispam_mute_seconds` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '5',
  `proxy_telegram_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `proxy_telegram_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `proxy_panel_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `proxy_panel_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `premium_emoji_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `keyboard_styles_all` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `webhook_secret_token` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `forced_miniapp_mode` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `miniapp_ticket_mode` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `card_verify_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'offcardverify',
  `card_verify_scope` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'all',
  `card_verify_min_amount` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `receipt_topic_reporting` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '1',
  `subscription_link_button` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '1',
  `redis_enabled` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `banner_start_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `banner_start_file_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `banner_cart_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `banner_cart_file_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `banner_buy_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `banner_buy_file_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `start_media_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `start_media_type` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `start_media_file_id` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `start_media_text` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `start_media_entities` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `account_keyboard_layout` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `config_file_custom_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `setting`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `setting` WRITE;
/*!40000 ALTER TABLE `setting` DISABLE KEYS */;
INSERT INTO `setting` VALUES
('botstatuson','rolleon','offAuthenticationphone','offAuthenticationiran','offnotuser','-1005890679259',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'1','offaffiliates','0','0','1','0','onnewuser','onrequestagent','offcategory',NULL,'2','offinline','on','off',NULL,'offverify','mmp_shadow','offnamecustom','offcategorys','offpvsupport','0','onbulk','4','5','offverify','0','{\"one\":\"0\",\"tow\":\"0\",\"theree\":\"0\"}','0','0',NULL,'2','0','0','0','0','0','0','0','0','0','1','0','{\"keyboard\":[[{\"text\":\"text_sell\",\"style\":\"success\"},{\"text\":\"text_Purchased_services\",\"style\":\"success\"}],[{\"text\":\"text_usertest\",\"style\":\"primary\"},{\"text\":\"text_support\",\"style\":\"primary\"}],[{\"text\":\"accountwallet\",\"style\":\"danger\"},{\"text\":\"text_help\",\"style\":\"danger\"}],[{\"text\":\"text_affiliates\",\"style\":\"primary\"},{\"text\":\"text_sell\",\"style\":\"primary\"}]]}','1','0','4','1','{\"day\":true,\"volume\":true,\"remove\":false,\"remove_volume\":false,\"test\":false,\"on_hold\":false,\"uptime_node\":false,\"uptime_panel\":false}','{\"free\":100,\"all\":100}','all','0','5','3','5','0','','0','','1','{}','','0','0','offcardverify','all','0','1','1','0','0','','0','','0','','0','','','',NULL,NULL,'0');
/*!40000 ALTER TABLE `setting` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `shopSetting`
--

DROP TABLE IF EXISTS `shopSetting`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `shopSetting` (
  `Namevalue` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`Namevalue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shopSetting`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `shopSetting` WRITE;
/*!40000 ALTER TABLE `shopSetting` DISABLE KEYS */;
INSERT INTO `shopSetting` VALUES
('backserviecstatus','on'),
('brand_accent','#7c5cff'),
('chashbackextend','0'),
('chashbackextend_agent','{\"n\":0,\"n2\":0}'),
('chashbackextend_target','all'),
('configshow','onconfig'),
('customtimepricef','4000'),
('customtimepricen','4000'),
('customtimepricen2','4000'),
('customvolmef','4000'),
('customvolmen','4000'),
('customvolmen2','4000'),
('minbalancebuybulk','0'),
('statuschangeservice','onstatus'),
('statusdirectpabuy','ondirectbuy'),
('statusdisorder','offdisorder'),
('statusextra','offextra'),
('statusshowprice','offshowprice'),
('statustimeextra','ontimeextraa');
/*!40000 ALTER TABLE `shopSetting` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `support_message`
--

DROP TABLE IF EXISTS `support_message`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `support_message` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `Tracking` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `idsupport` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `iduser` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name_departman` varchar(600) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `text` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `result` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `time` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('Answered','Pending','Unseen','Customerresponse','close') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `seen_by_user` tinyint(1) NOT NULL DEFAULT '0',
  `seen_by_admin` tinyint(1) NOT NULL DEFAULT '0',
  `reply_to_id` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_sm_tracking` (`Tracking`),
  KEY `idx_sm_iduser` (`iduser`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `support_message`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `support_message` WRITE;
/*!40000 ALTER TABLE `support_message` DISABLE KEYS */;
INSERT INTO `support_message` VALUES
(1,'1e1a4f31','7638051893','87147109','☎️ بخش عمومی','[[subj:پرداخت انجام دادم،  ولی مینویسه\n❌ ارسال رسید به ادمین ناموفق بود. لطفاً دوباره تلاش کنید.]]\nپرداخت انجام دادم،  ولی مینویسه\n❌ ارسال رسید به ادمین ناموفق بود. لطفاً دوباره تلاش کنید.\n[[photo:AgACAgQAAxkBAAI_SWsi1AaKyvpDFrt77I-6u5ISMRxaAAIDEGsbKZUZUXvQRlR5ClMYAQADAgADdwADPQQ]]','user','2026/12/16 21:41:13','close',0,1,NULL),
(2,'1e1a4f31','7638051893','87147109','☎️ بخش عمومی','با سلام و خسته نباشید. در حال اپدیت زیر ساخت ربات هستیم یکم صبور باشید بعد اتمام سریعا تایید میزنیم','admin','2026/12/16 21:42:43','close',0,0,NULL),
(3,'1e1a4f31','7638051893','87147109','☎️ بخش عمومی','مرسی از اعتماد و خرید شما. تا شب یلدا هر خریدی داشتید با کد تخفیف YALDA خریدتون رو انجام بدید (باگش فیکس شد)','admin','2026/12/17 00:37:57','close',0,0,NULL);
/*!40000 ALTER TABLE `support_message` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `support_message_reaction`
--

DROP TABLE IF EXISTS `support_message_reaction`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `support_message_reaction` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `message_id` int unsigned NOT NULL,
  `actor` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `actor_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `emoji` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `time` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_smr_msg_actor` (`message_id`,`actor_id`),
  KEY `idx_smr_message` (`message_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `support_message_reaction`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `support_message_reaction` WRITE;
/*!40000 ALTER TABLE `support_message_reaction` DISABLE KEYS */;
INSERT INTO `support_message_reaction` VALUES
(1,1,'admin','admin:admin','❤️','2026/12/16 23:26:12');
/*!40000 ALTER TABLE `support_message_reaction` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `test_account_reservation`
--

DROP TABLE IF EXISTS `test_account_reservation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `test_account_reservation` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `code_panel` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `quota_mode` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `quota_generation` int unsigned NOT NULL DEFAULT '1',
  `usage_counted` tinyint(1) NOT NULL DEFAULT '0',
  `state` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `id_invoice` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `username` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `source` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'bot',
  `created_at` int unsigned NOT NULL DEFAULT '0',
  `updated_at` int unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_tar_user_panel` (`user_id`,`code_panel`),
  KEY `idx_tar_state` (`state`),
  KEY `idx_tar_panel_gen_state` (`code_panel`,`quota_generation`,`state`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `test_account_reservation`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `test_account_reservation` WRITE;
/*!40000 ALTER TABLE `test_account_reservation` DISABLE KEYS */;
INSERT INTO `test_account_reservation` VALUES
(1,'7638051893','fca7','admin',1,1,'delivered','9d8ac458','7638051893-9d8ac458','bot',1797450617,1797450621),
(2,'7638051893','fca7','admin',1,1,'delivered','841623c0','7638051893-841623c0','bot',1797450619,1797450622),
(3,'8454255895','692c','legacy',1,1,'delivered','9c761b2e','8454255895-9c761b2e','bot',1797456425,1797456428);
/*!40000 ALTER TABLE `test_account_reservation` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `test_account_usage`
--

DROP TABLE IF EXISTS `test_account_usage`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `test_account_usage` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `user_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `code_panel` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `used_count` int unsigned NOT NULL DEFAULT '0',
  `quota_generation` int unsigned NOT NULL DEFAULT '1',
  `created_at` int unsigned NOT NULL DEFAULT '0',
  `updated_at` int unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_tau_user_panel` (`user_id`,`code_panel`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `test_account_usage`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `test_account_usage` WRITE;
/*!40000 ALTER TABLE `test_account_usage` DISABLE KEYS */;
INSERT INTO `test_account_usage` VALUES
(1,'7638051893','fca7',2,1,1797450617,1797450619),
(2,'8454255895','692c',1,1,1797456425,1797456425);
/*!40000 ALTER TABLE `test_account_usage` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `test_account_user_override`
--

DROP TABLE IF EXISTS `test_account_user_override`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `test_account_user_override` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `user_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `remaining_limit` int unsigned NOT NULL DEFAULT '0',
  `active` tinyint(1) NOT NULL DEFAULT '0',
  `revision` int unsigned NOT NULL DEFAULT '1',
  `updated_at` int unsigned NOT NULL DEFAULT '0',
  `updated_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_tauo_user` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `test_account_user_override`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `test_account_user_override` WRITE;
/*!40000 ALTER TABLE `test_account_user_override` DISABLE KEYS */;
/*!40000 ALTER TABLE `test_account_user_override` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `textbot`
--

DROP TABLE IF EXISTS `textbot`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `textbot` (
  `id_text` varchar(600) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `text` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id_text`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `textbot`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `textbot` WRITE;
/*!40000 ALTER TABLE `textbot` DISABLE KEYS */;
INSERT INTO `textbot` VALUES
('abangateway','💳 آبان گیت وی'),
('accountwallet','🏦 کیف پول + شارژ'),
('atlaspay','🌐 اطلس‌پی'),
('blupal','💙 بلوپال'),
('carttocart','💳 کارت به کارت'),
('crontest','با سلام خدمت شما کاربر گرامی\nسرویس تست شما با نام کاربری {username} به پایان رسیده است\nامیدواریم تجربه‌ی خوبی از آسودگی و سرعت سرویستون داشته باشین. در صورتی که از سرویس‌ تست خودتون راضی بودین، میتونید سرویس اختصاصی خودتون رو تهیه کنید و از داشتن اینترنت آزاد با نهایت کیفیت لذت ببرید😉🔥\n🛍 برای تهیه سرویس با کیفیت می توانید از دکمه زیر استفاده نمایید'),
('cubepay','🟦 کیوب‌پی'),
('dyn_admin_notify_cart_extend_tpl','⭕️ یک پرداخت جدید انجام شده است .\n\n⭕️⭕️⭕️⭕️⭕️\nتمدید\n<blockquote>نام کاربری سرویس : {service_username}</blockquote>\n<blockquote>نام محصول : {product_name}</blockquote>\n<blockquote>👤 نام اکانت کاربر : {first_name}</blockquote>\n<blockquote>👤 شناسه کاربر:  <a href = \"tg://user?id={from_id}\">{from_id}</a></blockquote>\n<blockquote>💸 موجودی فعلی کاربر : {format_balance} تومان</blockquote>\n<blockquote>🛒 کد پیگیری پرداخت: {order_id}</blockquote>\n<blockquote>⚜️ نام کاربری: @{username}</blockquote>\n<blockquote>💸 مبلغ پرداختی: {format_price_cart} تومان</blockquote>\n\n✍️ در صورت درست بودن رسید پرداخت را تایید نمایید.'),
('dyn_admin_notify_cart_extra_time_tpl','⭕️ یک پرداخت جدید انجام شده است .\n\n⭕️⭕️⭕️⭕️⭕️\nخرید زمان اضافه\n<blockquote>نام کاربری سرویس : {service_username}</blockquote>\n<blockquote>تعداد روز خریداری شده  : {days}</blockquote>\n<blockquote>👤 نام اکانت کاربر : {first_name}</blockquote>\n<blockquote>👤 شناسه کاربر:  <a href = \"tg://user?id={from_id}\">{from_id}</a></blockquote>\n<blockquote>💸 موجودی فعلی کاربر : {format_balance} تومان</blockquote>\n<blockquote>🛒 کد پیگیری پرداخت: {order_id}</blockquote>\n<blockquote>⚜️ نام کاربری: @{username}</blockquote>\n<blockquote>💸 مبلغ پرداختی: {format_price_cart} تومان</blockquote>\n\n✍️ در صورت درست بودن رسید پرداخت را تایید نمایید.'),
('dyn_admin_notify_cart_extra_volume_tpl','⭕️ یک پرداخت جدید انجام شده است .\n\n⭕️⭕️⭕️⭕️⭕️\nخرید حجم اضافه\n<blockquote>نام کاربری سرویس : {service_username}</blockquote>\n<blockquote>حجم خریداری شده  : {volumes}</blockquote>\n<blockquote>👤 نام اکانت کاربر : {first_name}</blockquote>\n<blockquote>👤 شناسه کاربر:  <a href = \"tg://user?id={from_id}\">{from_id}</a></blockquote>\n<blockquote>💸 موجودی فعلی کاربر : {format_balance} تومان</blockquote>\n<blockquote>🛒 کد پیگیری پرداخت: {order_id}</blockquote>\n<blockquote>⚜️ نام کاربری: @{username}</blockquote>\n<blockquote>💸 مبلغ پرداختی: {format_price_cart} تومان</blockquote>\n\n✍️ در صورت درست بودن رسید پرداخت را تایید نمایید.'),
('dyn_admin_notify_cart_new_purchase_tpl','⭕️ یک پرداخت جدید انجام شده است .\n\n⭕️⭕️⭕️⭕️⭕️\nخرید سرویس جدید\n<blockquote>نام کاربری سرویس  : {service_username}</blockquote>\n<blockquote>نام محصول : {product_name}</blockquote>\n<blockquote>حجم محصول : {volume} گیگ</blockquote>\n<blockquote>زمان محصول : {service_time} روز</blockquote>\n<blockquote>👤 نام اکانت کاربر : {first_name}</blockquote>\n<blockquote>👤 شناسه کاربر:  <a href = \"tg://user?id={from_id}\">{from_id}</a></blockquote>\n<blockquote>💸 موجودی فعلی کاربر : {format_balance} تومان</blockquote>\n<blockquote>🛒 کد پیگیری پرداخت: {order_id}</blockquote>\n<blockquote>⚜️ نام کاربری: @{username}</blockquote>\n<blockquote>💸 مبلغ پرداختی: {format_price_cart} تومان</blockquote>\n\n✍️ در صورت درست بودن رسید پرداخت را تایید نمایید.'),
('dyn_admin_notify_cart_wallet_topup_tpl','⭕️ یک پرداخت جدید انجام شده است .\nافزایش موجودی\n<blockquote>👤 نام اکانت کاربر : {first_name}</blockquote>\n<blockquote>👤 شناسه کاربر:  <a href = \"tg://user?id={from_id}\">{from_id}</a></blockquote>\n<blockquote>💸 موجودی فعلی کاربر : {format_balance} تومان</blockquote>\n<blockquote>🛒 کد پیگیری پرداخت: {order_id}</blockquote>\n<blockquote>⚜️ نام کاربری: @{username}</blockquote>\n<blockquote>💸 مبلغ پرداختی: {format_price_cart} تومان</blockquote>\n\n✍️ در صورت درست بودن رسید پرداخت را تایید نمایید.'),
('dyn_admin_notify_extend_tpl','⭕️ یک پرداخت جدید انجام شده است .\n\n⭕️⭕️⭕️⭕️⭕️\nتمدید\n<blockquote>نام کاربری سرویس : {service_username}</blockquote>\n<blockquote>نام محصول : {product_name}</blockquote>\n<blockquote>👤 نام اکانت کاربر : {first_name}</blockquote>\n<blockquote>👤 شناسه کاربر:  <a href = \"tg://user?id={from_id}\">{from_id}</a></blockquote>\n<blockquote>💸 موجودی فعلی کاربر : {format_balance} تومان</blockquote>\n<blockquote>🛒 کد پیگیری پرداخت: {order_id}</blockquote>\n<blockquote>⚜️ نام کاربری: @{username}</blockquote>\n<blockquote>💵 تعداد کل پرداختی های کاربر : {payment_count} عدد</blockquote>\n<blockquote>💸 مبلغ پرداختی: {format_price_cart} تومان</blockquote>\n\nتوضیحات: {caption} {text}\n✍️ در صورت درست بودن رسید پرداخت را تایید نمایید.'),
('dyn_admin_notify_extra_time_tpl','⭕️ یک پرداخت جدید انجام شده است .\n\n⭕️⭕️⭕️⭕️⭕️\nخرید زمان اضافه\n<blockquote>نام کاربری سرویس : {service_username}</blockquote>\n<blockquote>تعداد روز خریداری شده  : {days}</blockquote>\n<blockquote>👤 نام اکانت کاربر : {first_name}</blockquote>\n<blockquote>👤 شناسه کاربر:  <a href = \"tg://user?id={from_id}\">{from_id}</a></blockquote>\n<blockquote>💸 موجودی فعلی کاربر : {format_balance} تومان</blockquote>\n<blockquote>🛒 کد پیگیری پرداخت: {order_id}</blockquote>\n<blockquote>⚜️ نام کاربری: @{username}</blockquote>\n<blockquote>💵 تعداد کل پرداختی های کاربر : {payment_count} عدد</blockquote>\n<blockquote>💸 مبلغ پرداختی: {format_price_cart} تومان</blockquote>\n\nتوضیحات: {caption} {text}\n✍️ در صورت درست بودن رسید پرداخت را تایید نمایید.'),
('dyn_admin_notify_extra_volume_tpl','⭕️ یک پرداخت جدید انجام شده است .\n\n⭕️⭕️⭕️⭕️⭕️\nخرید حجم اضافه\n<blockquote>نام کاربری سرویس : {service_username}</blockquote>\n<blockquote>حجم خریداری شده  : {volumes}</blockquote>\n<blockquote>👤 نام اکانت کاربر : {first_name}</blockquote>\n<blockquote>👤 شناسه کاربر:  <a href = \"tg://user?id={from_id}\">{from_id}</a></blockquote>\n<blockquote>💸 موجودی فعلی کاربر : {format_balance} تومان</blockquote>\n<blockquote>🛒 کد پیگیری پرداخت: {order_id}</blockquote>\n<blockquote>⚜️ نام کاربری: @{username}</blockquote>\n<blockquote>💵 تعداد کل پرداختی های کاربر : {payment_count} عدد</blockquote>\n<blockquote>💸 مبلغ پرداختی: {format_price_cart} تومان</blockquote>\n\nتوضیحات: {caption} {text}\n✍️ در صورت درست بودن رسید پرداخت را تایید نمایید.'),
('dyn_admin_notify_new_purchase_tpl','⭕️ یک پرداخت جدید انجام شده است .\n\n⭕️⭕️⭕️⭕️⭕️\nخرید سرویس جدید\n\n<blockquote>نام کاربری سرویس : {service_username}</blockquote>\n<blockquote>نام محصول : {product_name}</blockquote>\n<blockquote>حجم محصول : {volume} گیگ</blockquote>\n<blockquote>زمان محصول : {service_time} روز</blockquote>\n<blockquote>👤 نام اکانت کاربر : {first_name}</blockquote>\n<blockquote>👤 شناسه کاربر:  <a href = \"tg://user?id={from_id}\">{from_id}</a></blockquote>\n<blockquote>💸 موجودی فعلی کاربر : {format_balance} تومان</blockquote>\n<blockquote>🛒 کد پیگیری پرداخت: {order_id}</blockquote>\n<blockquote>⚜️ نام کاربری: @{username}</blockquote>\n<blockquote>💵 تعداد کل پرداختی های کاربر : {payment_count} عدد</blockquote>\n<blockquote>💸 مبلغ پرداختی: {format_price_cart} تومان</blockquote>\n\n\nتوضیحات: {caption} {text}\n✍️ در صورت درست بودن رسید پرداخت را تایید نمایید.'),
('dyn_admin_notify_wallet_topup_tpl','⭕️ یک پرداخت جدید انجام شده است .\nافزایش موجودی\n<blockquote>👤 نام اکانت کاربر : {first_name}</blockquote>\n<blockquote>👤 شناسه کاربر:  <a href = \"tg://user?id={from_id}\">{from_id}</a></blockquote>\n<blockquote>💸 موجودی فعلی کاربر : {format_balance} تومان</blockquote>\n<blockquote>🛒 کد پیگیری پرداخت: {order_id}</blockquote>\n<blockquote>⚜️ نام کاربری: @{username}</blockquote>\n<blockquote>💵 تعداد کل پرداختی های کاربر : {payment_count} عدد</blockquote>\n<blockquote>💸 مبلغ پرداختی: {format_price_cart} تومان</blockquote>\n\nتوضیحات: {caption} {text}\n✍️ در صورت درست بودن رسید پرداخت را تایید نمایید.'),
('dyn_affiliates_extra_gift_activated','🎉 هدیه عضویت برای شما فعال شد!'),
('dyn_affiliates_extra_gift_already_received','<b>⛔ شما قبلاً هدیه عضویت را دریافت کرده‌اید.</b>\nاین هدیه فقط <b>یک‌بار</b> قابل فعال‌سازی است.'),
('dyn_affiliates_extra_gift_credited_inviter','🎉 یک نفر با معرفی شما وارد شد! هدیه به حساب شما واریز شد.'),
('dyn_affiliates_extra_not_affiliate_of_anyone','📛 شما زیرمجموعه هیچ کاربری نیستید.'),
('dyn_affiliates_extra_section_disabled','📛 این بخش درحال حاضر غیرفعال می باشد'),
('dyn_atlaspay_bot_receipt_button','📎 ارسال رسید'),
('dyn_atlaspay_bot_receipt_instructions','📎 پس از واریز، در صورتی که پرداخت ظرف ۲ دقیقه به‌صورت خودکار تأیید نشد، از دکمه «{receipt_button}» وارد ربات اطلس‌پی شوید و تصویر رسید را ارسال نمایید. برای هر سفارش تنها یک رسید قابل ثبت است.'),
('dyn_cart_receipt_extend_sent','🚀 رسید شما ارسال و پس از بررسی سرویس شما تمدید خواهد شد'),
('dyn_cart_receipt_extra_time_sent','🚀 رسید شما ارسال و پس از بررسی به سرویس شما زمان اضافه خواهد شد'),
('dyn_cart_receipt_extra_volume_sent','🚀 رسید شما ارسال و پس از بررسی  به سرویس شما حجم اضافه خواهد شد.'),
('dyn_cron_extend_service_btn','💊 تمدید سرویس'),
('dyn_cron_removal_notice_tpl','📌 کاربر گرامی بدلیل عدم تمدید، سرویس {username} از لیست سرویس های شما حذف گردید\n\n🌟 جهت تهیه سرویس جدید از بخش خرید سرویس اقدام فرمایید'),
('dyn_cron_removal_report_tpl','📌 اطلاعیه کرون حذف\n\nنام کاربری سرویس :‌ <code>{username}</code>\nوضعیت سرویس : {status}\nتعداد روز باقی مانده ‌:‌{days}\nحجم باقی مانده : {volume}'),
('dyn_cron_removal_volume_notice_tpl','📌 کاربر گرامی بدلیل عدم تمدید، سرویس {username} از لیست سرویس های شما حذف گردید\n\n🌟 جهت تهیه سرویس جدید از بخش خرید سرویس اقدام فرمایید'),
('dyn_cron_removal_volume_report_tpl','📌  اطلاعیه کرون حذف حجم \nنام کاربری سرویس : {username} \n وضعیت سرویس : {status} \nتعداد روز باقی مانده :{days} \n حجم باقی مانده : {volume}\nآخرین اتصال کاربر : {last_online}'),
('dyn_cron_time_warning_report_tpl','📌 اطلاعیه کرون زمان\n\nنام کاربری سرویس :‌ <code>{username}</code>\nوضعیت سرویس : {status}\nتعداد روز باقی مانده ‌:‌{days}'),
('dyn_cron_time_warning_tpl','با سلام خدمت شما کاربر گرامی 👋\n📌 از مهلت زمانی سرویس «{plan}» شما فقط {days_display} روز باقی مانده است (شناسه سرویس: {username}). لطفاً در صورت تمایل برای تمدید این سرویس، از طریق بخش «{purchased_services}» اقدام بفرمایین. با تشکر از همراهی شما'),
('dyn_cron_volume_warning_report_tpl','📌 اطلاعیه کرون حجم\n\nنام کاربری سرویس :‌ <code>{username}</code>\nوضعیت سرویس : {status}\nحجم باقی مانده : {volume}'),
('dyn_cron_volume_warning_tpl','با سلام خدمت شما کاربر گرامی 👋\n🚨 از حجم سرویس «{plan}» شما تنها {volume} باقی مانده است (شناسه سرویس: {username}). لطفاً در صورت تمایل برای خرید حجم اضافه و یا تمدید سرویستون از طریق بخش «{purchased_services}» اقدام بفرمایین'),
('dyn_errors_button_disabled','❌ این دکمه غیرفعال می باشد'),
('dyn_errors_concurrency_insufficient_stock','❌ موجودی کافی نیست (تلاش هم‌زمان شناسایی شد). یک بار دیگر تلاش کنید.'),
('dyn_errors_config_read_error','❌  خطا در خواندن اطلاعات کانفیگ با پشتیبانی در ارتباط باشید.'),
('dyn_errors_config_read_from_panel_error','❌ خطا در خواندن کانفیگ از پنل.'),
('dyn_errors_data_fetch_restart','❌ خطایی در هنگام دریافت اطلاعات رخ داده است لطفا مراحل را از اول انجام دهید'),
('dyn_errors_discount_applied','🤩 کد تخفیف شما درست بود و تخفیف %s روی فاکتور شما اعمال شد.'),
('dyn_errors_discount_code_not_applicable','❌ امکان خرید با این کد کد تخفیف وجود ندارد'),
('dyn_errors_discount_expired','❌ زمان کد تخفیف به پایان رسیده است.'),
('dyn_errors_exclusive_discount_conflict','❌ شما تخفیف اختصاصی دارید و امکان استفاده از کد تخفیف وجود ندارد.'),
('dyn_errors_extend_current_plan_unavailable','❌ امکان تمدید با پلن فعلی وجود ندارد  مراحل را از اول طی کرده و یک پلن دیگر انتخاب نمایید.'),
('dyn_errors_extend_restart_process','❌ خطایی رخ داده است مراحل تمدید را از اول انجام دهید.'),
('dyn_errors_extend_unavailable_panel','❌ امکان تمدید در این پنل وجود ندارد'),
('dyn_errors_extra_time_restart_process','❌ مراحل خرید زمان اضافه را مجددا انجام دهید'),
('dyn_errors_extra_time_unavailable_panel','❌ امکان خرید زمان اضافه در این پنل وجود ندارد'),
('dyn_errors_extra_volume_purchase_error','❌خطایی در خرید حجم اضافه سرویس رخ داده با پشتیبانی در ارتباط باشید'),
('dyn_errors_extra_volume_restart_process','❌ مراحل خرید حجم اضافه را مجددا انجام دهید'),
('dyn_errors_extra_volume_unavailable_panel','❌ امکان خرید حجم اضافه در این پنل وجود ندارد'),
('dyn_errors_feature_currently_unavailable_nodot','❌ این قابلیت درحال حاضر در دسترس نیست'),
('dyn_errors_feature_unavailable','❌ این قابلیت درحال حاضر در دسترس نیست.'),
('dyn_errors_feature_unavailable_short','❌ این قابلیت در دسترس نیست.'),
('dyn_errors_generic_restart_process','❌ خطایی رخ داده است لطفا مراحل مجددا انجام دهید'),
('dyn_errors_invalid_subscription_link','❌ لینک اشتراک نامعتبر است'),
('dyn_errors_link_change_service_disabled','❌ سرویس غیرفعال است و امکان تعویض لینک برای سرویس وجود ندارد.'),
('dyn_errors_location_change_limit_reached','❌ محدودیت تغییر لوکیشن شما به پایان رسیده است'),
('dyn_errors_location_change_unavailable','❌ این قابلیت درحال حاضر دردسترس نیست.'),
('dyn_errors_min_bulk_purchase_balance','❌ برای خرید انبوه باید حداقل %s تومان موجودی داشته باشید.'),
('dyn_errors_min_max_deposit_amount','❌ حداقل مبلغ واریزی این روش پرداخت باید %s و حداکثر %s تومان باشد'),
('dyn_errors_not_connected_change_status','❌ هنوز به کانفیگ متصل نشده اید و امکان تغییر وضعیت سرویس وجود ندارد. بعد از متصل شدن به کانفیگ می توانید از این قابلیت استفاده نمایید.'),
('dyn_errors_not_connected_extend','❌ هنوز به سرویس متصل نشده اید برای تمدید سرویس ابتدا به سرویس متصل شوید سپس اقدام به تمدید کنید'),
('dyn_errors_panel_connection_error','❌ سامانه استعلام سرویس مورد نظر درحال حاضر در دسترس نیست.'),
('dyn_errors_panel_not_found','❌ پنل انتخاب‌شده یافت نشد؛ لطفا مراحل خرید را مجددا انجام دهید.'),
('dyn_errors_panel_unavailable_choose_other','❌ این پنل در دسترس نیست لطفا از پنل دیگری خرید را انجام دهید.'),
('dyn_errors_panel_unavailable_dot','❌ پنل در دسترس نیست.'),
('dyn_errors_purchase_failed_restart','❌ خرید با خطا مواجه گردید مراحل را مجدد انجام دهید.'),
('dyn_errors_purchase_info_incomplete','❌ اطلاعات خرید کامل نیست؛ لطفا مراحل خرید را مجددا انجام دهید.'),
('dyn_errors_purchase_or_payment_restart','❌ خطایی رخ داده است لطفا مراحل خرید یا پرداخت  را مجدد انجام دهید'),
('dyn_errors_qr_unavailable','❌ امکان دریافت QR Code در حال حاضر وجود ندارد.'),
('dyn_errors_queued_renewal_exists','❌ یک رزرو اشتراک برای این سرویس در انتظار فعال‌سازی است. مبلغی از حساب شما کسر نشد.'),
('dyn_errors_removal_reason_prompt','📌 دلیل حذف سرویس خود را ارسال کنید.'),
('dyn_errors_removal_request_thanks','✅ با تشکر از ثبت درخواست ،درخواست شما  ارسال شده و درحال بررسی توسط پشتیبانی می باشد.'),
('dyn_errors_renewal_failed_restart','❌ تمدید با خطا مواجه گردید مراحل تمدید را مجددا انجام دهید.'),
('dyn_errors_renewal_stock_empty','❌ موجودی انبار برای این محصول تمام شده است. مبلغی از حساب شما کسر نشد.'),
('dyn_errors_renewal_support_error','❌خطایی در تمدید سرویس رخ داده با پشتیبانی در ارتباط باشید'),
('dyn_errors_restart_buy_process_short','❌ لطفا مراحل خرید را مجددا انجام دهید'),
('dyn_errors_restart_process','❌ مراحل خرید را مجددا از اول انجام دهید'),
('dyn_errors_section_disabled','❌ این بخش در حال غیرفعال می باشد'),
('dyn_errors_server_list_failed','❌ دریافت لیست سرورها ناموفق بود.'),
('dyn_errors_service_deleted','📌 سرویس با موفقیت حذف شد'),
('dyn_errors_service_found_count','🛍 %s عدد سرویس یافت برای مشاهده و مدیریت سرویس روی یکی از سرویس ها کلیک کنید'),
('dyn_errors_service_not_found','❌ سرویس مورد نظر پیدا نشد.'),
('dyn_errors_service_removal_unavailable','❌ امکان حذف سرویس وجود ندارد.'),
('dyn_errors_service_removed','📌 سرویس از لیست شما حذف شد'),
('dyn_errors_single_photo_only','❌  فقط مجاز به ارسال یک تصویر هستید'),
('dyn_errors_stock_depleted_no_charge','❌ موجودی انبار برای این محصول تمام شده است. مبلغی کسر نشد.'),
('dyn_errors_stock_extend_success','✅ تمدید انباری انجام شد و موجودی انبار یک عدد کم شد.'),
('dyn_errors_stock_low_purchase_blocked','❌ موجودی این سرویس به پایان رسیده لطفا سرویسی دیگر را خریداری کنید.'),
('dyn_errors_test_service_unavailable','📌 سرویس تست در حال حاضر در دسترس نیست .'),
('dyn_errors_transfer_panel_unavailable','❌ امکان انتقال به پنل وجود ندارد.'),
('dyn_errors_transfer_unused_config_only','❌ کانفیگ شما در وضعیت استفاده نشده است و امکان انتقال موقعیت سرویس وجود ندارد.'),
('dyn_errors_usage_stats_failed','❌ دریافت آمار مصرف ناموفق بود.'),
('dyn_errors_verification_failed','❌ خطایی در تایید انجام شده است لطفا مراحل پرداخت را مجددا انجام دهید'),
('dyn_errors_view_account_unavailable','❌ امکان مشاهده اطلاعات اکانت درحال حاضر وجود ندارد'),
('dyn_gift_all_done','📌 عملیات برای تمامی سرویس های درخواستی انجام شد.'),
('dyn_gift_error_report_tpl','خطای اضافه شدن هدیه حجم\n<blockquote>نام پنل : {panel_name}</blockquote>\n<blockquote>نام کاربری سرویس : {username}</blockquote>\n<blockquote>دلیل خطا : {reason}</blockquote>'),
('dyn_gift_failed_users_suffix_tpl','\n⚠️ کاربران با خطای اعمال هدیه:\n{list}'),
('dyn_group_setup_chat_id_received','✅ آیدی عددی گروه با موفقیت دریافت شد\n\nآیدی عددی این گروه:\n%s\n\nلطفاً این شناسه را کپی کرده و در بخش تنظیم گروه گزارشات ربات ارسال نمایید. 📋'),
('dyn_group_setup_insufficient_access','⚠️ دسترسی ربات کافی نیست\n\nلطفاً ابتدا ربات را در این گروه ادمین کنید و دسترسی‌های موردنیاز را در اختیار آن قرار دهید؛ سپس دوباره عبارت «آیدی» یا «ایدی» را ارسال نمایید.'),
('dyn_group_setup_topic_not_active','⚠️ تاپیک گروه فعال نیست\n\nلطفاً ابتدا از بخش تنظیمات گروه، گزینه تاپیک را فعال کنید؛ سپس مجدداً عبارت «آیدی» یا «ایدی» را داخل گروه ارسال نمایید.'),
('dyn_panel_tickets_closed_by_support_tpl','🔒 تیکت شما (کد <code>{tracking}</code>) توسط پشتیبانی بسته شد.'),
('dyn_panel_tickets_continue_in_miniapp_btn','🚀 ادامه گفتگو در مینی‌اپ'),
('dyn_panel_tickets_miniapp_only_note','\n\n⚠️ ادامه گفتگو فقط از طریق مینی‌اپ امکان‌پذیر است.'),
('dyn_panel_tickets_my_tickets_btn','🎫 تیکت‌های من'),
('dyn_panel_tickets_new_ticket_created_tpl','🎫 یک تیکت جدید توسط پشتیبانی برای شما ثبت شد (کد <code>{tracking}</code>).'),
('dyn_panel_tickets_reopened_miniapp_tpl','🔓 تیکت شما (کد <code>{tracking}</code>) دوباره باز شد.\n\n⚠️ ادامه گفتگو فقط از طریق مینی‌اپ امکان‌پذیر است.'),
('dyn_panel_tickets_reopened_tpl','🔓 تیکت شما (کد <code>{tracking}</code>) دوباره باز شد. می‌توانید پیام ارسال کنید.'),
('dyn_panel_tickets_reply_btn','💬 پاسخ'),
('dyn_panel_tickets_support_replied_tpl','📩 پشتیبانی به تیکت شما (کد <code>{tracking}</code>) پاسخ داد.{miniapp_note}'),
('dyn_panel_tickets_support_reply_prefix','📩 پاسخ پشتیبانی:'),
('dyn_panel_user_admin_message_tpl','📥 یک پیام از مدیریت برای شما ارسال شد.\n\nمتن پیام : {message}'),
('dyn_panel_user_balance_added_tpl','💎 کاربر عزیز مبلغ {amount} T به موجودی کیف پول تان اضافه گردید.'),
('dyn_panel_user_unblocked_notice','✳️ حساب کاربری شما از مسدودی خارج شد ✳️\nاکنون میتوانید از ربات استفاده کنید '),
('dyn_paymentinit_amount_out_of_range','❌ مبلغ باید بین {min} و {max} تومان باشد'),
('dyn_paymentinit_amount_too_small','❌ مبلغ پرداخت بسیار کم است.'),
('dyn_paymentinit_amount_too_small_usd','❌ مبلغ پرداخت بسیار کم است (کمتر از 1 دلار).'),
('dyn_paymentinit_bot_username_not_configured','❌ نام کاربری ربات روی سرور ثبت نشده است.'),
('dyn_paymentinit_card_verify_active','🔒 احراز هویت کارت‌به‌کارت فعال است.'),
('dyn_paymentinit_click_link_to_pay','🌸 برای تکمیل پرداخت روی لینک زیر کلیک کنید.'),
('dyn_paymentinit_deposit_and_upload_receipt','💳 مبلغ را به کارت زیر واریز کنید و سپس رسید را آپلود نمایید.'),
('dyn_paymentinit_digitaltron_use_hashchecker','⚠️ این روش ارزی در مینی‌اپ از فلوی هش‌چکر استفاده می‌کند. لطفاً صفحه را بازنشانی کنید و مجدداً انتخاب کنید.'),
('dyn_paymentinit_discount_zeroes_charge','❌ این کد برای شارژ قابل استفاده نیست (مبلغ پرداختی صفر می‌شود).'),
('dyn_paymentinit_gateway_connection_error','❌ خطا در ارتباط با درگاه {method}'),
('dyn_paymentinit_gateway_function_missing','❌ تابع گیت‌وی در سرور موجود نیست: {method}'),
('dyn_paymentinit_gateway_generic_error','❌ خطا در ارتباط با درگاه پرداخت.'),
('dyn_paymentinit_invoice_created_click_link','✅ فاکتور ساخته شد. برای پرداخت روی لینک کلیک کنید.'),
('dyn_paymentinit_manual_request_registered','✅ درخواست شما ثبت شد. ادمین پس از بررسی، حساب شما را شارژ می‌کند.'),
('dyn_paymentinit_max_amount','❌ حداکثر مبلغ پرداخت {max} تومان است.'),
('dyn_paymentinit_min_amount','❌ حداقل مبلغ پرداخت {min} تومان است.'),
('dyn_paymentinit_no_active_card','❌ کارت بانکی فعالی برای کارت‌به‌کارت تنظیم نشده است.'),
('dyn_paymentinit_nowpayment_connection_error','❌ خطا در ارتباط با NowPayments.'),
('dyn_paymentinit_nowpayment_function_missing','❌ تابع NowPayments روی این سرور موجود نیست.'),
('dyn_paymentinit_nowpayment_invoice_created','فاکتور ارزی NowPayments ساخته شد. روی لینک کلیک کنید.'),
('dyn_paymentinit_nowpayment_link_creation_failed','❌ ساخت لینک پرداخت NowPayments ناموفق بود.'),
('dyn_paymentinit_nowpayment_max_amount','❌ حداکثر مبلغ پرداخت NowPayments {max} تومان است.'),
('dyn_paymentinit_nowpayment_min_amount','❌ حداقل مبلغ پرداخت NowPayments {min} تومان است.'),
('dyn_paymentinit_nowpayment_rate_invalid','❌ نرخ ارز نامعتبر است.'),
('dyn_paymentinit_payment_link_creation_failed','❌ ساخت لینک پرداخت ناموفق بود. لطفاً دوباره تلاش کنید.'),
('dyn_paymentinit_payment_link_creation_failed_short','❌ ساخت لینک پرداخت ناموفق بود.'),
('dyn_paymentinit_pending_request_exists','⏳ یک درخواست پرداخت در انتظار بررسی دارید. لطفاً ابتدا آن را تکمیل یا لغو کنید.'),
('dyn_paymentinit_plisio_connection_error','❌ خطا در ارتباط با Plisio. لطفاً دوباره تلاش کنید.'),
('dyn_paymentinit_plisio_function_missing','❌ تابع Plisio روی این سرور موجود نیست.'),
('dyn_paymentinit_plisio_invoice_created','فاکتور ارزی ساخته شد. روی لینک کلیک کنید تا به Plisio منتقل شوید.'),
('dyn_paymentinit_plisio_link_creation_failed','❌ ساخت لینک پرداخت Plisio ناموفق بود.'),
('dyn_paymentinit_plisio_max_amount','❌ حداکثر مبلغ پرداخت Plisio {max} تومان است.'),
('dyn_paymentinit_plisio_min_amount','❌ حداقل مبلغ پرداخت Plisio {min} تومان است.'),
('dyn_paymentinit_rate_fetch_failed','❌ دریافت نرخ ارز ناموفق بود. لطفاً چند دقیقه دیگر تلاش کنید.'),
('dyn_paymentinit_rate_invalid','❌ نرخ ارز نامعتبر است. لطفاً مدتی دیگر تلاش کنید.'),
('dyn_paymentinit_rate_module_not_loaded','❌ ماژول نرخ ارز روی سرور بارگذاری نشده.'),
('dyn_paymentinit_renew_service_not_found','❌ سرویسی برای تمدید با این نام کاربری پیدا نشد.'),
('dyn_paymentinit_renew_steps_incomplete','❌ مراحل تمدید کامل نشده است. لطفاً تمدید را از ابتدا انجام دهید.'),
('dyn_paymentinit_stars_complete_in_bot','⭐ پرداخت با Telegram Stars از داخل ربات قابل تکمیل است.'),
('dyn_paymentinit_unpaid_invoice_not_found','❌ فاکتور خرید ناتمامی برای این نام کاربری پیدا نشد.'),
('dyn_public_broadcast_new_sub_tpl','✅ گزارش خرید #سفارش_جدید\n\n<blockquote>👤 آیدی کاربر : <code>{user_id}</code></blockquote>\n<blockquote>🖥️ پنل : {panel_name}</blockquote>\n<blockquote>🏷️ دسته‌بندی : {category}</blockquote>\n<blockquote>📦 سرویس : {amount}</blockquote>\n<blockquote>💰 مبلغ پرداختی : {price} تومان</blockquote>\n\n📅 : {date} - ⏰ : {time}'),
('dyn_public_broadcast_renewal_tpl','✅ گزارش تمدید #تمدید_سرویس\n\n<blockquote>👤 آیدی کاربر : <code>{user_id}</code></blockquote>\n<blockquote>🖥️ پنل : {panel_name}</blockquote>\n<blockquote>🏷️ دسته‌بندی : {category}</blockquote>\n<blockquote>📦 سرویس : {amount}</blockquote>\n<blockquote>💰 مبلغ پرداختی : {price} تومان</blockquote>\n\n📅 : {date} - ⏰ : {time}'),
('dyn_public_broadcast_time_extra_tpl','✅ گزارش خرید #خرید_زمان\n\n<blockquote>👤 آیدی کاربر : <code>{user_id}</code></blockquote>\n<blockquote>📦 مقدار : {amount} روز</blockquote>\n<blockquote>💰 مبلغ پرداختی : {price} تومان</blockquote>\n\n📅 : {date} - ⏰ : {time}'),
('dyn_public_broadcast_volume_topup_tpl','✅ گزارش خرید #خرید_حجم\n\n<blockquote>👤 آیدی کاربر : <code>{user_id}</code></blockquote>\n<blockquote>📦 مقدار : {amount} گیگابایت</blockquote>\n<blockquote>💰 مبلغ پرداختی : {price} تومان</blockquote>\n\n📅 : {date} - ⏰ : {time}'),
('dyn_public_broadcast_wallet_deposit_tpl','✅ گزارش تراکنش #شارژ_کیف_پول\n\n<blockquote>👤 آیدی کاربر : <code>{user_id}</code></blockquote>\n<blockquote>📦 مقدار : {amount} تومان</blockquote>\n<blockquote>💰 مبلغ پرداختی : {price} تومان</blockquote>\n\n📅 : {date} - ⏰ : {time}'),
('dyn_public_log_btn_label','🛒 خرید خدمات از ربات'),
('dyn_purchase_affiliate_commission_ledger_note','پورسانت خرید زیرمجموعه'),
('dyn_purchase_affiliate_commission_report_tpl','\nمبلغ {amount} به کاربر {affiliate_id} برای پورسانت از کاربر {user_id} واریز گردید\nتایم : {when}'),
('dyn_purchase_affiliate_commission_user_tpl','🎁  پرداخت پورسانت\n\nمبلغ {amount} تومان به حساب شما از طرف زیر مجموعه تان به کیف پول شما واریز گردید'),
('dyn_purchase_balance_below_price','موجودی کمتر از قیمت محصول است'),
('dyn_purchase_concurrent_balance_conflict','موجودی کافی نیست (تلاش هم‌زمان شناسایی شد). یک بار دیگر تلاش کنید.'),
('dyn_purchase_config_subscription_header_btn','🔐 کانفیگ اشتراک'),
('dyn_purchase_create_user_failed_customer','خطایی در ساخت اشتراک رخ داده است با پشتیبانی در ارتباط باشید'),
('dyn_purchase_create_user_failed_report_tpl','⭕️ خطای ساخت اشتراک \n✍️ دلیل خطا : \n{reason}\nآیدی کابر : {user_id}\nنام کاربری کاربر : @{username}\nنام پنل : {panel_name}'),
('dyn_purchase_custom_username_invalid','نام کاربری معتبر نیست. فقط حروف انگلیسی، عدد، _ . - (۳ تا ۴۰ کاراکتر).'),
('dyn_purchase_custom_username_required','برای این پنل، انتخاب نام کاربری دلخواه ضروری است.'),
('dyn_purchase_first_buy_flag','📌 خرید اول کاربر'),
('dyn_purchase_insufficient_balance_pay_shortfall','موجودی کافی نیست — لطفاً مبلغ کسری را پرداخت کنید'),
('dyn_purchase_invalid_discount_code','❌ کد تخفیف نامعتبر است.'),
('dyn_purchase_invalid_time_restart','زمان نامعتبر است خرید را از اول انجام دهید'),
('dyn_purchase_invalid_volume_restart','حجم نامعتبر است خرید را از اول انجام دهید'),
('dyn_purchase_invoice_save_failed','خطا در ذخیره فاکتور'),
('dyn_purchase_panel_disabled','پنل انتخابی درحال حاضر فعال نیست'),
('dyn_purchase_panel_not_found','پنل انتخابی موجود نیست.'),
('dyn_purchase_product_not_allowed_for_agent','این محصول برای نوع کاربری شما فعال نیست'),
('dyn_purchase_product_not_found','محصول انتخابی پیدا نشد'),
('dyn_purchase_qr_code_btn','📷 دریافت QR Code'),
('dyn_purchase_report_channel_tpl','📣 جزئیات ساخت اکانت در مینی اپ ثبت شد .\n\n{first_buy}\n▫️آیدی عددی کاربر : <code>{user_id}</code>\n▫️نام کاربری کاربر :@{username}\n▫️نام کاربری کانفیگ :{config_username}\n▫️موقعیت سرویس : {panel_name}\n▫️نام محصول :{product_name}\n▫️زمان خریداری شده :{service_time} روز\n▫️حجم خریداری شده : {volume} GB\n▫️موجودی قبل خرید : {balance_before} تومان\n▫️موجودی بعد خرید : {balance_after} تومان\n▫️کد پیگیری: {order_id}\n▫️نوع کاربر : {agent}\n▫️شماره تلفن کاربر : {phone}\n▫️قیمت محصول : {price} تومان\n▫️زمان خرید : {when}'),
('dyn_purchase_score_earned_1','📌شما 1 امتیاز جدید کسب کردید.'),
('dyn_purchase_score_earned_2','📌شما 2 امتیاز جدید کسب کردید.'),
('dyn_purchase_stock_depleted','❌ موجودی انبار برای این محصول تمام شده است؛ مبلغی کسر نشد.'),
('dyn_purchase_subscription_link_line','🔗 لینک اتصال: {link}'),
('dyn_purchase_username_already_taken','این نام کاربری قبلاً ثبت شده است، لطفاً دوباره تلاش کنید.'),
('dyn_purchase_view_tutorial_btn','📚 مشاهده آموزش استفاده '),
('dyn_queued_renewal_activated_tpl','با سلام خدمت شما کاربر گرامی 👋\n✅ رزرو اشتراک سرویس {username} فعال شد و حجم و زمان سرویس شما تمدید گردید.'),
('dyn_receipt_admin_caption_tpl','💳 رسید پرداخت کارت‌به‌کارت\n\n<blockquote>👤 کد پیگیری: <code>{order_id}</code></blockquote>\n<blockquote>💰 مبلغ: {amount} تومان</blockquote>\n<blockquote>👤 کاربر: {user_link}</blockquote>\n<blockquote>👤 شناسه عددی: <code>{user_id}</code></blockquote>\n<blockquote>💎 موجودی فعلی: {balance} تومان</blockquote>\n<blockquote>📌 روش: {method}</blockquote>'),
('dyn_receipt_admin_delivery_failed','❌ ارسال رسید به ادمین ناموفق بود. لطفاً دوباره تلاش کنید.'),
('dyn_receipt_already_confirmed','✅ این پرداخت قبلاً تأیید شده است.'),
('dyn_receipt_already_pending_review','⏳ رسید این پرداخت قبلاً ارسال شده و در انتظار بررسی ادمین است.'),
('dyn_receipt_bot_token_missing','❌ توکن ربات روی سرور تنظیم نشده است.'),
('dyn_receipt_no_admin_configured','❌ هیچ ادمینی روی سرور تنظیم نشده است.'),
('dyn_receipt_payment_receipt_caption','🧾 رسید پرداخت'),
('dyn_receipt_status_update_failed','❌ رسید برای ادمین ارسال شد اما ثبت وضعیت آن ناموفق بود. لطفاً دوباره تلاش کنید یا با پشتیبانی تماس بگیرید.'),
('dyn_receipt_submitted_success','✅ رسید شما برای ادمین ارسال شد. پس از تأیید، حساب شما شارژ می‌شود.'),
('dyn_receipt_user_card_caption','🪪 کارت بانکی کاربر'),
('dyn_receipt_view_user_btn','👁 مشاهده کاربر'),
('dyn_referral_commission_credited','🎁 مبلغ %s به موجودی شما از طرف زیر مجموعه با شناسه کاربری %s اضافه گردید.'),
('dyn_referral_inviter_reward_alert','<b>🎉 یک زیرمجموعه جدید!</b>\n\nکاربر <b>@%s</b> با لینک دعوت شما وارد ربات شد ✅\n\nبا خریدهای این کاربر، <b>سهم هدیه شما</b> به حسابت واریز می‌شه 🔥'),
('dyn_referral_welcome_alert','<b>🎉 خوش آمدی!</b>\n\nشما با دعوت <b>@%s</b> وارد ربات شدی و به عنوان زیرمجموعه ثبت شدی ✅\n\nبرای دریافت هدیه عضویت:\n🔘 به منوی <b>زیرمجموعه‌گیری</b> برو\n🔘 دکمه <b>🎁 هدیه عضویت</b> را بزن\n\nبا این کار، هم خودت و هم معرفت هدیه می‌گیرید! 💰'),
('dyn_renewal_activation_joiner',' یا '),
('dyn_renewal_activation_multi','پس از {phrase}، هرکدام زودتر باشد، فعال می‌شود'),
('dyn_renewal_activation_phrase_date','رسیدن تاریخ {date}'),
('dyn_renewal_activation_phrase_expire','پایان زمان'),
('dyn_renewal_activation_phrase_traffic','پایان حجم'),
('dyn_renewal_activation_phrase_traffic_expire','پایان حجم یا زمان سرویس فعلی'),
('dyn_renewal_activation_single','پس از {phrase} فعال می‌شود'),
('dyn_renewal_activation_single_expire','پایان زمان سرویس فعلی'),
('dyn_renewal_activation_single_traffic','پایان حجم سرویس فعلی'),
('dyn_renewal_adm_admin_done','✅ تمدید سرویس انجام و در پنل تایید شد.'),
('dyn_renewal_adm_already_running','این عملیات قبلاً تایید شده و در حال اجرا یا انجام‌شده است.'),
('dyn_renewal_adm_both_unchanged','⚠️ حجم و انقضا نمی‌توانند هم‌زمان «بدون تغییر» باشند؛ حداقل یکی باید تغییر کند.'),
('dyn_renewal_adm_btn_admin','🏠 منوی مدیریت'),
('dyn_renewal_adm_btn_back','◀️ مرحله قبل'),
('dyn_renewal_adm_btn_cancel','❌ لغو تمدید'),
('dyn_renewal_adm_btn_confirm','✅ تایید و اجرا'),
('dyn_renewal_adm_btn_continue','➡️ ادامه'),
('dyn_renewal_adm_btn_custom','✍️ حجم و زمان دلخواه'),
('dyn_renewal_adm_btn_keep_time','📅 انقضا بدون تغییر'),
('dyn_renewal_adm_btn_keep_traffic','📦 حجم بدون تغییر'),
('dyn_renewal_adm_btn_notify_off','بدون اطلاع‌رسانی'),
('dyn_renewal_adm_btn_notify_on','اطلاع‌رسانی به مشتری'),
('dyn_renewal_adm_btn_preview','📋 پیش‌نمایش'),
('dyn_renewal_adm_btn_product','🛍 انتخاب محصول'),
('dyn_renewal_adm_btn_refresh','♻️ بروزرسانی پیش‌نمایش'),
('dyn_renewal_adm_btn_service','🧾 بازگشت به مدیریت سرویس'),
('dyn_renewal_adm_cancelled','❌ تمدید لغو شد و هیچ تغییری اعمال نشد.'),
('dyn_renewal_adm_current_choice','انتخاب فعلی : {value}'),
('dyn_renewal_adm_customer_activated','✅ رزرو تمدید سرویس {username} فعال شد و سرویس شما طبق رزرو تمدید گردید.'),
('dyn_renewal_adm_customer_done','✅ سرویس {username} توسط مدیریت تمدید شد.'),
('dyn_renewal_adm_days_prompt','📅 زمان تمدید را به روز و به‌صورت عدد ارسال کنید.\n\n0 = زمان نامحدود (ارسال صفر به معنی «بدون تغییر» نیست)\n«انقضا بدون تغییر» = تاریخ انقضا یا مدت انتظار اولین اتصال دست‌نخورده می‌ماند و روزی اضافه یا شروع مجدد نمی‌شود'),
('dyn_renewal_adm_error_manual_panel','⚠️ این پنل از نوع فروش دستی یا انبار ملی است و تمدید حجم/زمان با روش‌های این فرایند برای آن پشتیبانی نمی‌شود.'),
('dyn_renewal_adm_error_start','❌ تمدید با خطا مواجه گردید؛ مراحل تمدید را مجددا انجام دهید.'),
('dyn_renewal_adm_error_status','⚠️ وضعیت فعلی سفارش ({status}) اجازه تمدید نمی‌دهد.'),
('dyn_renewal_adm_failed_generic','❌ خطایی در تمدید سرویس رخ داد و چیزی اعمال‌شده تایید نشد؛ لاگ‌ها را بررسی کنید.'),
('dyn_renewal_adm_failed_stock','❌ موجودی انبار فروش دستی برای این محصول تمام شده است.'),
('dyn_renewal_adm_finalize_pending','⏳ ثبت نهایی در فاکتور و تاریخچه به‌صورت خودکار تکمیل می‌شود؛ تمدید در پنل دوباره ارسال نخواهد شد.'),
('dyn_renewal_adm_incomplete','⚠️ انتخاب‌های تمدید کامل نیست.'),
('dyn_renewal_adm_invalid_number','❌ فقط یک عدد صحیح (صفر یا بیشتر) ارسال کنید.'),
('dyn_renewal_adm_method_override_note','ℹ️ گزینه «بدون تغییر» همان بُعد (حجم یا زمان) را در روش انتخابی بازنویسی می‌کند و مقدار فعلی آن بدون تغییر می‌ماند.'),
('dyn_renewal_adm_method_prompt','⚙️ روش تمدید را برای همین عملیات انتخاب کنید (تنظیم روش تمدید پنل تغییر نمی‌کند):'),
('dyn_renewal_adm_method_required','ابتدا یک روش تمدید انتخاب کنید.'),
('dyn_renewal_adm_none','هیچ‌کدام'),
('dyn_renewal_adm_notified_failed','⚠️ ارسال پیام به مشتری ممکن نشد (مثلاً ربات را مسدود کرده است) و دیگر تلاش نمی‌شود؛ تمدید و ثبت فاکتور تکمیل شده است.'),
('dyn_renewal_adm_notified_later','🔔 پیام اطلاع‌رسانی پس از ثبت نهایی برای مشتری ارسال می‌شود.'),
('dyn_renewal_adm_notified_no','🔕 به انتخاب شما مشتری مطلع نشد.'),
('dyn_renewal_adm_notified_retrying','⏳ ارسال پیام به مشتری فعلاً انجام نشد و به‌صورت خودکار و محدود دوباره تلاش می‌شود؛ تمدید و ثبت فاکتور تکمیل شده است. ممکن است در موارد نادر پیام تکراری برسد.'),
('dyn_renewal_adm_notified_yes','🔔 پیام اطلاع‌رسانی برای مشتری ارسال شد.'),
('dyn_renewal_adm_opt_prompt','🔔 مشخص کنید مشتری از تمدید مطلع شود یا نه (تمدید همیشه فوری اجرا می‌شود):'),
('dyn_renewal_adm_package_custom','حجم : {volume} | زمان : {days}'),
('dyn_renewal_adm_package_product','«{name}» ({volume} / {days})'),
('dyn_renewal_adm_preview_current','📍 وضعیت فعلی سرویس'),
('dyn_renewal_adm_preview_effective','↳ روش اعمال‌شده با احتساب «بدون تغییر» : {label}'),
('dyn_renewal_adm_preview_exec_now','🚦 اجرا : فوری'),
('dyn_renewal_adm_preview_expected','📍 وضعیت پس از اجرا'),
('dyn_renewal_adm_preview_free','💰 هزینه : تمدید رایگان توسط مدیر؛ مبلغی از کیف پول یا حساب مشتری کسر نمی‌شود'),
('dyn_renewal_adm_preview_method','⚙️ روش تمدید : ✅ {label}'),
('dyn_renewal_adm_preview_new_used','📉 مصرف پس از اجرا : {value}'),
('dyn_renewal_adm_preview_notify_off','🔕 اطلاع‌رسانی به مشتری : خیر'),
('dyn_renewal_adm_preview_notify_on','🔔 اطلاع‌رسانی به مشتری : بله'),
('dyn_renewal_adm_preview_package','🛍 بسته : {value}'),
('dyn_renewal_adm_preview_pending_current','⏳ مدت پس از اولین اتصال : {value}'),
('dyn_renewal_adm_preview_title','🔎 پیش‌نمایش تمدید توسط مدیر'),
('dyn_renewal_adm_preview_unchanged','🔒 بدون تغییر : {value}'),
('dyn_renewal_adm_prod_empty','⚠️ محصول مجازی برای این پنل یافت نشد؛ از حجم و زمان دلخواه استفاده کنید.'),
('dyn_renewal_adm_prod_prompt','🛍 یکی از محصولات مجاز این پنل را انتخاب کنید. حجم و زمان محصول اعمال می‌شود و مبلغی از مشتری کسر نمی‌شود.'),
('dyn_renewal_adm_product_missing','⚠️ محصول انتخاب‌شده دیگر برای این پنل در دسترس نیست.'),
('dyn_renewal_adm_report_done','⭕️ ادمین سرویس کاربر را تمدید کرد.'),
('dyn_renewal_adm_revise_hint','یک مرحله به عقب بازگردید و انتخاب‌ها را اصلاح کنید؛ چیزی اعمال نشده است.'),
('dyn_renewal_adm_service_lines','👤 نام کاربری : <code>{username}</code>\n📍 پنل : {panel}'),
('dyn_renewal_adm_src_prompt','بسته تمدید را چگونه تعیین می‌کنید؟'),
('dyn_renewal_adm_state_changed','⚠️ وضعیت سرویس از زمان پیش‌نمایش تغییر کرده است؛ پیش‌نمایش جدید را بررسی و دوباره تایید کنید. چیزی اعمال نشد.'),
('dyn_renewal_adm_state_unchanged','بدون تغییر'),
('dyn_renewal_adm_state_unlimited','نامحدود (صفر)'),
('dyn_renewal_adm_state_unset','انتخاب نشده'),
('dyn_renewal_adm_title','🔄 تمدید سرویس توسط مدیر'),
('dyn_renewal_adm_unchanged_time','تاریخ انقضا'),
('dyn_renewal_adm_unchanged_traffic','حجم کل و مصرف'),
('dyn_renewal_adm_vol_prompt','📦 حجم تمدید را به گیگابایت و به‌صورت عدد ارسال کنید.\n\n0 = حجم نامحدود (ارسال صفر به معنی «بدون تغییر» نیست)\n«حجم بدون تغییر» = حجم کل و مصرف فعلی دست‌نخورده می‌ماند و حجمی اضافه یا ریست نمی‌شود'),
('dyn_renewal_admin_btn_back','🔙 بازگشت'),
('dyn_renewal_admin_btn_date','📅 تغییر تاریخ'),
('dyn_renewal_admin_btn_save','💾 ذخیره تنظیمات'),
('dyn_renewal_admin_cancelled','تنظیمات رزرو ذخیره نشد.'),
('dyn_renewal_admin_conditions_empty','❌ حداقل یک شرط فعال‌سازی را انتخاب کنید.'),
('dyn_renewal_admin_date_invalid','❌ تاریخ نامعتبر است. تاریخ و ساعت را به شکل 1405/08/01 12:00 (شمسی) یا 2026-10-23 12:00 و حداکثر تا یک سال آینده ارسال کنید.'),
('dyn_renewal_admin_date_past','❌ تاریخ انتخاب‌شده گذشته است؛ یک تاریخ آینده تعیین کنید.'),
('dyn_renewal_admin_date_prompt','📅 تاریخ و ساعت فعال‌سازی را به وقت {tz} ارسال کنید؛ مثال: 1405/08/01 12:00 (شمسی) یا 2026-10-23 12:00. ساعت اختیاری است (پیش‌فرض 00:00).'),
('dyn_renewal_admin_date_required','❌ برای شرط «تاریخ مشخص» ابتدا تاریخ را تعیین کنید.'),
('dyn_renewal_admin_date_saved','✅ تاریخ فعال‌سازی تعیین شد: {date}'),
('dyn_renewal_admin_hint','یک سیاست تمدید و یک یا چند شرط فعال‌سازی انتخاب کنید؛ رزرو با برقراری هرکدام از شرط‌ها (هرکدام زودتر) فعال می‌شود. سپس «ذخیره تنظیمات» را بزنید. این تنظیمات برای همه رزروهای جدید این پنل اعمال می‌شود و مشتری آن را تغییر نمی‌دهد.'),
('dyn_renewal_admin_outdated','⚠️ این دکمه منقضی شده است؛ لطفاً دوباره از منوی پنل وارد شوید.'),
('dyn_renewal_admin_pending_unsupported','ℹ️ این نوع پنل تغییر مدت سرویس‌های «در انتظار اولین اتصال» را پشتیبانی نمی‌کند؛ رزرو چنین سرویسی با سیاست‌های دارای زمان تا اولین اتصال قابل اجرا نیست و به پشتیبانی ارجاع می‌شود.'),
('dyn_renewal_admin_saved','✅ روش تمدید «رزرو اشتراک» و تنظیمات آن ذخیره شد.'),
('dyn_renewal_admin_section_conditions','⏱ شرایط فعال‌سازی (چند گزینه؛ هرکدام زودتر)'),
('dyn_renewal_admin_section_policy','⚙️ سیاست تمدید (یک گزینه)'),
('dyn_renewal_admin_summary','📌 تنظیم فعلی: {text}'),
('dyn_renewal_admin_timezone_note','🕒 تاریخ‌ها به وقت {tz} ثبت و نمایش داده می‌شوند.'),
('dyn_renewal_admin_title','🗓 تنظیمات رزرو اشتراک پنل {panel}'),
('dyn_renewal_button_outdated','⚠️ این دکمه منقضی شده است؛ لطفاً مراحل تمدید را دوباره شروع کنید.'),
('dyn_renewal_cond_date','تاریخ مشخص'),
('dyn_renewal_cond_date_at','تاریخ مشخص ({date})'),
('dyn_renewal_cond_expire','پایان زمان'),
('dyn_renewal_cond_traffic','اتمام حجم'),
('dyn_renewal_days_unit','روز'),
('dyn_renewal_gb_unit','گیگ'),
('dyn_renewal_mark_off','⬜️'),
('dyn_renewal_mark_on','✅'),
('dyn_renewal_pending_verification','⏳ درخواست تمدید به پنل ارسال شد اما نتیجه نهایی هنوز تأیید نشده است. وضعیت به‌صورت خودکار بررسی می‌شود و نیازی به پرداخت مجدد نیست؛ در صورت بروز مشکل، پشتیبانی پیگیری می‌کند.'),
('dyn_renewal_policy_carry_all','حفظ حجم و زمان باقی‌مانده + افزودن حجم و زمان خریداری‌شده'),
('dyn_renewal_policy_carry_traffic_reset_time','حفظ حجم باقی‌مانده + افزودن حجم خریداری‌شده؛ زمان خریداری‌شده از لحظه اجرا شروع می‌شود'),
('dyn_renewal_policy_keep_traffic_reset_time','حجم و مصرف بدون تغییر؛ زمان خریداری‌شده از لحظه اجرا شروع می‌شود'),
('dyn_renewal_policy_reset_all','ریست کامل حجم و زمان؛ فقط حجم خریداری‌شده و زمان خریداری‌شده از لحظه اجرا'),
('dyn_renewal_policy_reset_traffic_append_time','ریست حجم (فقط حجم خریداری‌شده) + حفظ زمان باقی‌مانده و افزودن زمان خریداری‌شده'),
('dyn_renewal_policy_reset_traffic_keep_time','ریست حجم (فقط حجم خریداری‌شده)؛ تاریخ انقضا تغییر نمی‌کند'),
('dyn_renewal_policy_short_carry_all','حفظ حجم و زمان'),
('dyn_renewal_policy_short_carry_traffic_reset_time','حفظ حجم، ریست زمان'),
('dyn_renewal_policy_short_keep_traffic_reset_time','حجم بدون تغییر، ریست زمان'),
('dyn_renewal_policy_short_reset_all','ریست کامل حجم و زمان'),
('dyn_renewal_policy_short_reset_traffic_append_time','ریست حجم، حفظ زمان'),
('dyn_renewal_policy_short_reset_traffic_keep_time','ریست حجم، انقضا بدون تغییر'),
('dyn_renewal_policy_short_time_only','فقط افزایش زمان'),
('dyn_renewal_policy_short_traffic_only','فقط افزایش حجم'),
('dyn_renewal_policy_time_only','فقط زمان: زمان باقی‌مانده + زمان خریداری‌شده؛ حجم و مصرف تغییر نمی‌کند'),
('dyn_renewal_policy_traffic_only','فقط حجم: حجم باقی‌مانده + حجم خریداری‌شده؛ تاریخ انقضا تغییر نمی‌کند'),
('dyn_renewal_policy_usage_reset_suffix',' (شمارنده مصرف صفر می‌شود)'),
('dyn_renewal_preview_current_expire','⏳ انقضای فعلی : {value}'),
('dyn_renewal_preview_current_limit','📦 حجم کل فعلی : {value}'),
('dyn_renewal_preview_current_remaining','🔋 حجم باقی‌مانده فعلی : {value}'),
('dyn_renewal_preview_enable','✅ سرویس منقضی/تمام‌شده پس از تمدید دوباره فعال می‌شود'),
('dyn_renewal_preview_new_expire','⏳ انقضای جدید : {value}'),
('dyn_renewal_preview_new_limit','📦 حجم کل جدید : {value}'),
('dyn_renewal_preview_new_remaining','🔋 حجم قابل استفاده جدید : {value}'),
('dyn_renewal_preview_pending','ℹ️ سرویس در انتظار اولین اتصال است؛ مدت سرویس پس از اولین اتصال شروع می‌شود ({value}).'),
('dyn_renewal_preview_policy','⚙️ روش تمدید : {label}'),
('dyn_renewal_preview_purchased_time','➕ زمان خریداری‌شده : {value}'),
('dyn_renewal_preview_purchased_volume','➕ حجم خریداری‌شده : {value}'),
('dyn_renewal_preview_time_discarded','🗑 زمان باقی‌مانده فعلی حذف می‌شود و زمان خریداری‌شده از لحظه اجرا شروع می‌شود'),
('dyn_renewal_preview_time_kept','⏳ زمان باقی‌مانده فعلی حفظ می‌شود'),
('dyn_renewal_preview_time_unchanged','📅 تاریخ انقضا بدون تغییر می‌ماند'),
('dyn_renewal_preview_time_unlimited','♾ زمان سرویس نامحدود می‌ماند'),
('dyn_renewal_preview_title','🔎 پیش‌نمایش تمدید'),
('dyn_renewal_preview_traffic_discarded','🗑 حجم باقی‌مانده فعلی حذف می‌شود و فقط حجم خریداری‌شده باقی می‌ماند'),
('dyn_renewal_preview_traffic_kept','🔋 حجم باقی‌مانده فعلی حفظ می‌شود'),
('dyn_renewal_preview_traffic_unchanged','📦 حجم کل و مصرف بدون تغییر می‌ماند'),
('dyn_renewal_preview_traffic_unlimited','♾ حجم سرویس نامحدود می‌ماند'),
('dyn_renewal_preview_usage_kept','♻️ شمارنده مصرف : حفظ می‌شود'),
('dyn_renewal_preview_usage_note','ℹ️ صفر شدن شمارنده مصرف به معنی حذف حجم باقی‌مانده نیست؛ حجم باقی‌مانده به حجم کل جدید منتقل می‌شود.'),
('dyn_renewal_preview_usage_reset','♻️ شمارنده مصرف : صفر می‌شود'),
('dyn_renewal_preview_used','📉 حجم مصرف‌شده : {value}'),
('dyn_renewal_reason_admin_blocked','⛔️ این سرویس توسط مدیریت غیرفعال شده است و تمدید، این محدودیت را برطرف نمی‌کند. برای رفع محدودیت با پشتیبانی در ارتباط باشید؛ مبلغی کسر نشد.'),
('dyn_renewal_reason_generic','❌خطایی در تمدید سرویس رخ داده با پشتیبانی در ارتباط باشید'),
('dyn_renewal_reason_invalid_purchase','❌ مقدار حجم یا زمان خریداری‌شده نامعتبر است.'),
('dyn_renewal_reason_panel_policy_unsupported','⚠️ این روش تمدید با محدودیت‌های پنل JovadPanel برای وضعیت فعلی این سرویس هم‌خوان نیست (مثلاً کاهش حجم سرویس فعال یا حفظ مصرف یک سرویس تمام‌شده). روش یا محصول دیگری انتخاب کنید؛ مبلغی کسر نشد.'),
('dyn_renewal_reason_panel_state_unavailable','⚠️ وضعیت فعلی سرویس از پنل قابل خواندن نیست؛ لطفاً چند دقیقه بعد دوباره تلاش کنید. مبلغی کسر نشد.'),
('dyn_renewal_reason_panel_unreachable','⚠️ اطلاعات فعلی سرویس از پنل دریافت نشد؛ پیش‌نمایش در دسترس نیست. هنگام تأیید، وضعیت سرویس دوباره از پنل خوانده می‌شود.'),
('dyn_renewal_reason_pending_unsupported','⚠️ این سرویس هنوز در انتظار اولین اتصال است و این پنل امکان اعمال روش تمدید انتخاب‌شده روی مدت انتظار را ندارد. لطفاً ابتدا به سرویس متصل شوید و سپس تمدید کنید؛ مبلغی کسر نشد.'),
('dyn_renewal_reason_policy_invalid','❌ سیاست اجرای انتخاب‌شده نامعتبر است.'),
('dyn_renewal_reason_queued_exists','❌ یک رزرو اشتراک برای این سرویس در انتظار فعال‌سازی است. مبلغی از حساب شما کسر نشد.'),
('dyn_renewal_reason_renewal_in_progress','⏳ عملیات دیگری روی این سرویس در حال انجام است؛ چند لحظه بعد دوباره تلاش کنید. مبلغی کسر نشد.'),
('dyn_renewal_reason_renewal_lock_unavailable','⚠️ سامانه تمدید موقتاً در دسترس نیست؛ لطفاً چند دقیقه بعد دوباره تلاش کنید. مبلغی کسر نشد.'),
('dyn_renewal_reason_reservation_unsupported','❌ رزرو اشتراک برای این نوع سرویس پشتیبانی نمی‌شود.'),
('dyn_renewal_reason_result_detail_time','سرویس منقضی باقی می‌ماند'),
('dyn_renewal_reason_result_detail_traffic','حجم قابل استفاده باقی نمی‌ماند'),
('dyn_renewal_reason_result_not_usable','⚠️ با این روش، سرویس پس از اجرا همچنان قابل استفاده نخواهد بود ({detail}). روش یا محصول دیگری انتخاب کنید؛ مبلغی کسر نشد.'),
('dyn_renewal_reason_trigger_date_expired','❌ تاریخ فعال‌سازی رزرو که مدیریت تعیین کرده گذشته است و رزرو جدید با این تاریخ ثبت نمی‌شود؛ لطفاً با پشتیبانی در ارتباط باشید. مبلغی کسر نشد.'),
('dyn_renewal_reason_trigger_date_invalid','❌ تاریخ فعال‌سازی نامعتبر است؛ تاریخ باید در آینده و حداکثر تا یک سال بعد باشد.'),
('dyn_renewal_reason_trigger_date_required','❌ برای فعال‌سازی در تاریخ مشخص، ابتدا تاریخ فعال‌سازی را تعیین کنید.'),
('dyn_renewal_reason_trigger_unavailable','❌ زمان فعال‌سازی انتخاب‌شده برای این سرویس در دسترس نیست: {detail}'),
('dyn_renewal_reason_unknown_method','❌ روش تمدید تنظیم‌شده برای این پنل نامعتبر است؛ لطفاً به مدیریت اطلاع دهید. مبلغی کسر نشد.'),
('dyn_renewal_reason_user_missing','❌ این سرویس در پنل یافت نشد؛ لطفاً با پشتیبانی در ارتباط باشید.'),
('dyn_renewal_reconciled_user_tpl','✅ تمدید سرویس {username} در پنل تأیید و اعمال شد.'),
('dyn_renewal_reservation_confirmed','✅ اشتراک شما رزرو شد'),
('dyn_renewal_reservation_date_unset','تعیین نشده'),
('dyn_renewal_reservation_estimate','🔎 برآورد در صورت فعال‌سازی در همین لحظه:'),
('dyn_renewal_reservation_estimate_unavailable','ℹ️ برآورد لحظه‌ای در دسترس نیست؛ مقادیر در زمان فعال‌سازی محاسبه می‌شود.'),
('dyn_renewal_reservation_failed_user_tpl','⚠️ فعال‌سازی رزرو اشتراک سرویس {username} با مشکل مواجه شد و برای بررسی به پشتیبانی ارسال شد. بسته رزرو شما محفوظ است.'),
('dyn_renewal_reservation_note','ℹ️ حجم و زمان باقی‌مانده در لحظه فعال‌سازی محاسبه می‌شود؛ مصرف شما تا آن لحظه از بسته رزرو کم نمی‌شود.'),
('dyn_renewal_reservation_notice','📌 رزرو اشتراک: {status}\\n⏱ زمان فعال‌سازی: {trigger}\\n⚙️ سیاست اجرا: {policy}'),
('dyn_renewal_reservation_policy','⚙️ سیاست اجرا : {label}'),
('dyn_renewal_reservation_title','📌 این خرید به‌صورت رزرو ثبت می‌شود و سرویس فعلی تا زمان فعال‌سازی تغییر نمی‌کند.'),
('dyn_renewal_reservation_trigger','⏱ زمان فعال‌سازی : {label}'),
('dyn_renewal_result_line_expire','⏳ انقضا : {before} ← {after}'),
('dyn_renewal_result_line_limit','📦 حجم کل : {before} ← {after}'),
('dyn_renewal_result_line_remaining','🔋 حجم باقی‌مانده : {before} ← {after}'),
('dyn_renewal_status_applied','فعال شد'),
('dyn_renewal_status_cancelled','لغو شده'),
('dyn_renewal_status_failed','نیازمند بررسی پشتیبانی'),
('dyn_renewal_status_pending','در انتظار فعال‌سازی'),
('dyn_renewal_status_processing','در حال اجرا'),
('dyn_renewal_status_reconciling','در حال بررسی نتیجه'),
('dyn_renewal_status_retry','خطای موقت؛ تلاش مجدد خودکار'),
('dyn_renewal_success_same_link','🔗 لینک اشتراک شما همان لینک قبلی است و نیازی به دریافت کد یا کانفیگ جدید ندارید.\nبرای دریافت اطلاعات و کانفیگ‌های به‌روز، در برنامهٔ اتصال خود یک بار «به‌روزرسانی اشتراک» را بزنید.'),
('dyn_renewal_trigger_date','در تاریخ مشخص'),
('dyn_renewal_trigger_date_at','در تاریخ {date}'),
('dyn_renewal_trigger_either','اتمام حجم یا انقضای زمان (هرکدام زودتر)'),
('dyn_renewal_trigger_expire','فقط انقضای زمان'),
('dyn_renewal_trigger_immediate','اجرای فوری (بدون رزرو)'),
('dyn_renewal_trigger_traffic','فقط اتمام حجم'),
('dyn_renewal_trigger_unavailable_either','حجم و زمان این سرویس هر دو نامحدود است؛ فقط فعال‌سازی در تاریخ مشخص ممکن است.'),
('dyn_renewal_trigger_unavailable_expire','زمان این سرویس نامحدود است و هرگز منقضی نمی‌شود.'),
('dyn_renewal_trigger_unavailable_traffic','حجم این سرویس نامحدود است و هرگز تمام نمی‌شود.'),
('dyn_renewal_unlimited','نامحدود'),
('dyn_renewconfirm_custom_service_name','⚙️ سرویس دلخواه'),
('dyn_renewconfirm_error_restart','❌ خطایی رخ داده است مراحل تمدید را از اول انجام دهید.'),
('dyn_renewconfirm_extend_error','❌ خطایی در تمدید سرویس رخ داده با پشتیبانی در ارتباط باشید'),
('dyn_renewconfirm_extend_failed_report_tpl','خطای تمدید سرویس\n<blockquote>نام پنل : {panel_name}</blockquote>\n<blockquote>نام کاربری سرویس : {username}</blockquote>\n<blockquote>دلیل خطا : {reason}</blockquote>'),
('dyn_renewconfirm_extend_refund_note','بازگشت وجه به دلیل خطای تمدید سرویس'),
('dyn_renewconfirm_extend_unavailable_panel','❌ امکان تمدید در این پنل وجود ندارد'),
('dyn_renewconfirm_insufficient_balance','❌ موجودی کیف پول شما کافی نیست. لطفاً ابتدا کیف پول را شارژ کنید.'),
('dyn_renewconfirm_insufficient_balance_pay_shortfall','موجودی کیف پول کافی نیست. لطفاً مبلغ کسری را پرداخت کنید.'),
('dyn_renewconfirm_invalid_time_range_tpl','❌ زمان نامعتبر است (بین {min} و {max} روز)'),
('dyn_renewconfirm_invalid_volume_range_tpl','❌ حجم نامعتبر است (بین {min} و {max} گیگابایت)'),
('dyn_renewconfirm_ledger_debit_note','تمدید سرویس'),
('dyn_renewconfirm_manage_user_btn','👤 مدیریت کاربر'),
('dyn_renewconfirm_manual_stock_empty','❌ موجودی انبار برای این محصول تمام شده است. مبلغی از حساب شما کسر نشد.'),
('dyn_renewconfirm_national_stock_report_tpl','✅ <b>تمدید سرویس (انبار شبکه‌ملی)</b>\n▫️آیدی کاربر : {user_id}\n▫️نام کاربری سرویس : {username}\n▫️محصول : {product_name}\n▫️حجم : {volume} گیگ\n▫️زمان : {service_time} روز\n▫️مبلغ : {price} تومان\n▫️پنل : {panel_name}'),
('dyn_renewconfirm_national_stock_success','✅ تمدید سرویس از انبار شبکه‌ملی با موفقیت انجام شد.'),
('dyn_renewconfirm_queued_success','✅ سرویس خریداری شده رزرو شد و به محض پایان سرویس فعلی فعال می‌گردد.'),
('dyn_renewconfirm_report_tpl','✅ <b>تمدید سرویس</b>\n▫️آیدی کاربر : {user_id}\n▫️نام کاربری سرویس : {username}\n▫️محصول : {product_name}\n▫️حجم : {volume} گیگ\n▫️زمان : {service_time} روز\n▫️مبلغ : {price} تومان\n▫️پنل : {panel_name}'),
('dyn_renewconfirm_request_save_failed','❌ خطا در ثبت درخواست تمدید. لطفاً دوباره تلاش کنید.'),
('dyn_renewconfirm_status_invalid_restart','❌ تمدید با خطا مواجه گردید مراحل تمدید را مجددا انجام دهید.'),
('dyn_renewconfirm_stock_depleted','❌ موجودی انبار برای این محصول تمام شده است. مبلغی کسر نشد.'),
('dyn_renewconfirm_stock_refund_note','بازگشت وجه به دلیل خطای انبار'),
('dyn_renewconfirm_success','✅ سرویس شما با موفقیت تمدید شد.'),
('dyn_rewards_cashback_gift','تبریک 🎉\n📌 به عنوان هدیه تمدید مبلغ %s تومان حساب شما شارژ گردید'),
('dyn_rewards_points_earned','📌شما %s امتیاز جدید کسب کردید.'),
('dyn_serviceaction_admin_delivery_failed','❌ ارسال درخواست به ادمین ناموفق بود. لطفاً دوباره تلاش کنید.'),
('dyn_serviceaction_changelink_error_retry','❌ خطایی در تغییر لینک رخ داد. لطفاً دوباره تلاش کنید.'),
('dyn_serviceaction_changelink_error_short','❌ خطایی در تغییر لینک رخ داد.'),
('dyn_serviceaction_changelink_report_tpl','📣 جزئیات تغییر لینک از مینی‌اپ ثبت شد .\n▫️آیدی عددی کاربر : <code>{user_id}</code>\n▫️نام کاربری کاربر :@{username}\n▫️نام کاربری کانفیگ :{config_username}\n▫️نام کاربر : {first_name}\n▫️موقعیت سرویس : {panel_name}\n▫️نوع کاربر : {agent}\n▫️زمان تغییر لینک : {when}'),
('dyn_serviceaction_changelink_success','✅ لینک سرویس شما با موفقیت تغییر کرد.'),
('dyn_serviceaction_changelink_unavailable','❌ امکان تغییر لینک روی این سرور فعال نیست.'),
('dyn_serviceaction_changeloc_generic_error','❌ خطایی هنگام تغییر موقعیت رخ داد. با پشتیبانی در ارتباط باشید.'),
('dyn_serviceaction_changeloc_ledger_debit_note','تغییر موقعیت سرویس'),
('dyn_serviceaction_changeloc_limit_reached','❌ محدودیت تغییر لوکیشن شما به پایان رسیده است.'),
('dyn_serviceaction_changeloc_refund_note','بازگشت وجه به دلیل خطای تغییر موقعیت'),
('dyn_serviceaction_changeloc_report_tpl','📍 تغییر موقعیت سرویس (از مینی‌اپ)\n\n▫️آیدی عددی کاربر : <code>{user_id}</code>\n▫️نام کاربری کاربر : @{username}\n▫️نام کاربری کانفیگ : {config_username}\n▫️پنل قدیم : {old_panel}\n▫️پنل جدید : {new_panel}\n▫️موجودی کاربر : {balance} تومان\n▫️زمان : {when}'),
('dyn_serviceaction_changeloc_success_tpl','✅ موقعیت سرویس شما با موفقیت به «{panel_name}» تغییر کرد.'),
('dyn_serviceaction_changeloc_unavailable_for_target','❌ این قابلیت برای موقعیت مقصد در دسترس نیست.'),
('dyn_serviceaction_config_on_hold_no_transfer','❌ کانفیگ شما در وضعیت استفاده‌نشده است و امکان انتقال موقعیت وجود ندارد.'),
('dyn_serviceaction_current_panel_not_found','❌ پنل فعلی سرویس پیدا نشد.'),
('dyn_serviceaction_from_miniapp_suffix',' (از مینی‌اپ)'),
('dyn_serviceaction_incomplete_service_info','❌ اطلاعات سرویس ناقص است.'),
('dyn_serviceaction_insufficient_balance_changeloc','❌ موجودی کیف پول شما برای انتقال موقعیت کافی نیست. لطفاً ابتدا کیف پول را شارژ کنید.'),
('dyn_serviceaction_invoice_id_line_tpl','🆔 کد فاکتور: <code>{invoice_id}</code>'),
('dyn_serviceaction_label_change_location','📍 درخواست تغییر موقعیت'),
('dyn_serviceaction_label_changelink','🔄 درخواست تغییر لینک'),
('dyn_serviceaction_label_refund','💎 درخواست بازگشت وجه'),
('dyn_serviceaction_label_transfer','↪️ درخواست انتقال به کاربر دیگر'),
('dyn_serviceaction_location_line_tpl','🌍 موقعیت سرویس: {location}'),
('dyn_serviceaction_manage_user_in_bot_btn','⚙️ مدیریت کاربر در ربات'),
('dyn_serviceaction_miniapp_outdated','⚠️ نسخهٔ مینی‌اپ شما قدیمی است. لطفاً صفحه را بازنشانی کنید (Pull-to-refresh یا بستن و باز کردن مینی‌اپ).'),
('dyn_serviceaction_new_location_not_found','❌ موقعیت جدید پیدا نشد.'),
('dyn_serviceaction_no_other_location','❌ موقعیت دیگری برای انتقال وجود ندارد.'),
('dyn_serviceaction_product_line_tpl','🛍 محصول: {product}'),
('dyn_serviceaction_purchase_limit_exhausted','❌ مبلغ مجاز خرید شما به اتمام رسیده است.'),
('dyn_serviceaction_refund_auto_btn','🔄 بازگشت خودکار (مبلغ خرید)'),
('dyn_serviceaction_refund_manual_btn','✋ بازگشت دستی (تعیین مبلغ)'),
('dyn_serviceaction_refund_reason_block_tpl','📝 توضیح کاربر: {reason}'),
('dyn_serviceaction_request_sent_success','✅ درخواست شما برای ادمین ارسال شد. ادمین پس از بررسی، با شما تماس می‌گیرد.'),
('dyn_serviceaction_select_new_location','❌ موقعیت جدید را انتخاب کنید.'),
('dyn_serviceaction_service_panel_not_found','❌ پنل سرویس پیدا نشد.'),
('dyn_serviceaction_service_username_line_tpl','👤 نام کاربری سرویس: <code>{username}</code>'),
('dyn_serviceaction_status_forbids_transfer','❌ وضعیت سرویس فعلی اجازه انتقال نمی‌دهد.'),
('dyn_serviceaction_target_same_as_current','❌ موقعیت مقصد نمی‌تواند همان موقعیت فعلی باشد.'),
('dyn_serviceaction_time_line_tpl','🕒 زمان: {when}'),
('dyn_serviceaction_transfer_cannot_self','نمی‌توانید سرویس را به خودتان انتقال دهید.'),
('dyn_serviceaction_transfer_target_block_tpl','👤 کاربر مقصد: <code>{target}</code>'),
('dyn_serviceaction_transfer_target_must_be_numeric','شناسه کاربر باید عدد باشد.'),
('dyn_serviceaction_transfer_target_required','شناسه کاربر مقصد را وارد کنید.'),
('dyn_serviceaction_transfer_to_panel_unavailable','❌ امکان انتقال به این پنل وجود ندارد.'),
('dyn_serviceaction_user_id_line_tpl','🪪 شناسه عددی: <code>{user_id}</code>'),
('dyn_serviceaction_user_line_tpl','👤 کاربر: <a href=\"tg://user?id={user_id}\">{user_full}</a>{username_part}'),
('dyn_serviceaction_validation_error_tpl','❌ {err}'),
('dyn_serviceextra_amount_max_tpl','❌ مقدار باید حداکثر {max} باشد'),
('dyn_serviceextra_amount_min_tpl','❌ مقدار باید حداقل {min} باشد'),
('dyn_serviceextra_error_report_tpl','{error_title}\nنام پنل : {panel_name}\nنام کاربری سرویس : {username}\nدلیل خطا : {reason}'),
('dyn_serviceextra_error_title_time','خطای خرید زمان اضافه'),
('dyn_serviceextra_error_title_volume','خطای خرید حجم اضافه'),
('dyn_serviceextra_feature_unavailable','❌ این قابلیت درحال حاضر در دسترس نیست'),
('dyn_serviceextra_generic_error_time','❌ خطایی در خرید زمان اضافه رخ داده با پشتیبانی در ارتباط باشید'),
('dyn_serviceextra_generic_error_volume','❌ خطایی در خرید حجم اضافه رخ داده با پشتیبانی در ارتباط باشید'),
('dyn_serviceextra_ledger_debit_time','خرید زمان اضافه'),
('dyn_serviceextra_ledger_debit_volume','خرید حجم اضافه'),
('dyn_serviceextra_refund_note','بازگشت وجه به دلیل خطا در سرویس اضافه'),
('dyn_serviceextra_status_invalid_restart','❌ خرید با خطا مواجه گردید مراحل را مجدد انجام دهید.'),
('dyn_serviceextra_success_time_tpl','✅ {amount} روز به سرویس شما اضافه شد.'),
('dyn_serviceextra_success_volume_tpl','✅ {amount} گیگابایت به سرویس شما اضافه شد.'),
('dyn_serviceextra_tariff_not_configured','❌ تعرفه خرید اضافه روی این پنل تنظیم نشده است.'),
('dyn_serviceextra_test_service_unavailable','❌ این قابلیت برای سرویس تست در دسترس نیست'),
('dyn_serviceextra_time_unavailable_panel','❌ امکان خرید زمان اضافه در این پنل وجود ندارد'),
('dyn_serviceextra_unit_day','روز'),
('dyn_serviceextra_unit_gigabyte','گیگابایت'),
('dyn_serviceextra_volume_unavailable_panel','❌ امکان خرید حجم اضافه در این پنل وجود ندارد'),
('dyn_testaccount_create_failed_customer','❌ خطایی در ساخت اکانت تست رخ داد. با پشتیبانی تماس بگیرید.'),
('dyn_testaccount_create_failed_report_tpl','⭕️ یک کاربر قصد دریافت اکانت تست از مینی‌اپ داشت که ساخت کانفیگ با خطا مواجه شده\n<blockquote>✍️ دلیل خطا :</blockquote>\n<blockquote>{reason}</blockquote>\n<blockquote>آیدی کابر : {user_id}</blockquote>\n<blockquote>نام کاربری کاربر : @{username}</blockquote>\n<blockquote>نام پنل : {panel_name}</blockquote>'),
('dyn_testaccount_default_template','✅ اکانت تست شما ساخته شد\n\n👤 نام کاربری : {username}\n🌿 نام سرویس : {name_service}\n🇺🇳 لوکیشن : {location}\n⏳ مدت زمان: {day}\n🗜 حجم بسته: {volume}'),
('dyn_testaccount_delivery_failed','❌ اکانت تست ساخته شد اما ارسال آن به تلگرام ناموفق بود. لطفاً ربات را استارت کنید و دوباره تلاش کنید.'),
('dyn_testaccount_limit_reached','❌ سقف دریافت اکانت تست شما به پایان رسیده است.'),
('dyn_testaccount_location_unavailable','❌ سرویس تست برای این موقعیت در دسترس نیست.'),
('dyn_testaccount_manualsale_stock_depleted','❌ موجودی این سرویس به پایان رسیده.'),
('dyn_testaccount_minimal_template','✅ اکانت تست شما ساخته شد\n\n👤 نام کاربری : <code>{username}</code>'),
('dyn_testaccount_product_name','سرویس تست'),
('dyn_testaccount_report_tpl','🧪 دریافت اکانت تست از مینی‌اپ\n\n▫️آیدی عددی کاربر : <code>{user_id}</code>\n▫️نام کاربری کاربر :@{username}\n▫️نام کاربری کانفیگ :{config_username}\n▫️موقعیت سرویس : {panel_name}'),
('dyn_testaccount_service_unavailable','📌 سرویس تست در حال حاضر در دسترس نیست.'),
('dyn_testaccount_username_invalid','نام کاربری معتبر نیست.'),
('dyn_testaccount_username_required','لطفاً یک نام کاربری وارد کنید.'),
('dyn_tickets_ask_body_text','✍️ حالا متن پیام خود را بنویسید:'),
('dyn_tickets_ask_body_text_short','✍️ متن پیام خود را بنویسید:'),
('dyn_tickets_ask_media_count','🔢 چند رسانه می‌خواهید بفرستید؟ (۱ تا ۵)'),
('dyn_tickets_ask_media_new','📎 می‌خواهید همراه تیکت عکس/ویدیو هم بفرستید؟'),
('dyn_tickets_ask_media_reply','📎 می‌خواهید همراه پاسخ عکس/ویدیو هم بفرستید؟'),
('dyn_tickets_ask_media_upload','📤 رسانهٔ ۱ از %s را بفرستید (فقط عکس یا ویدیو).'),
('dyn_tickets_ask_subject','📝 موضوع تیکت را وارد نمایید (مثلاً: مشکل در اتصال):'),
('dyn_tickets_cancel','🔙 انصراف'),
('dyn_tickets_closed_confirm','🔒 تیکت <code>%s</code> بسته شد. برای ارسال پیام جدید باید پشتیبانی پاسخ دهد یا آن را باز کند.'),
('dyn_tickets_closed_locked','🔒 این تیکت بسته است؛ تا زمانی که پشتیبانی پاسخ ندهد یا آن را باز نکند نمی‌توانید پیام ارسال کنید.'),
('dyn_tickets_created','✅ تیکت شما با کد پیگیری <code>%s</code> ثبت شد و پس از بررسی پاسخ داده می‌شود.'),
('dyn_tickets_invalid_body_text','❌ لطفاً متن پیام را وارد کنید یا «انصراف» بزنید.'),
('dyn_tickets_invalid_media_choice','❌ لطفاً از دکمه‌های بالا انتخاب کنید یا «انصراف» بزنید.'),
('dyn_tickets_invalid_media_type','❌ فقط عکس یا ویدیوی معمولی مجاز است (گیف/استیکر/فوروارد/فایل/ویس رد می‌شود). دوباره بفرستید یا «انصراف» بزنید.'),
('dyn_tickets_invalid_subject_text','❌ لطفاً موضوع تیکت را به‌صورت متن وارد کنید.'),
('dyn_tickets_media_no','✏️ فقط متن'),
('dyn_tickets_media_received','✅ دریافت شد (%s از %s). رسانهٔ بعدی را بفرستید.'),
('dyn_tickets_media_yes','🖼 بله'),
('dyn_tickets_no_media','🖼 رسانه‌ای در این تیکت نیست.'),
('dyn_tickets_not_available','❌ این تیکت در دسترس نیست.'),
('dyn_tickets_operation_canceled','❌ عملیات لغو شد.'),
('dyn_tickets_reply_recorded','✅ پیام شما ثبت شد و پس از بررسی پاسخ داده می‌شود.'),
('dyn_tickets_select_category','📌 یک دسته را انتخاب نمایید'),
('dyn_tickets_select_department','📌 بخش پشتیبانی که میخواهید پیام دهید را انتخاب نمایید.'),
('dyn_tonpay_amount_warning','⚠️ لطفاً مبلغ پرداخت را با استفاده از دکمه «{copy_button_name}» کپی کرده و دقیقاً همان مبلغ را واریز کنید. از گرد کردن یا تغییر مبلغ خودداری کنید.'),
('dyn_tonpay_card_only_warning','🚫 پرداخت فقط از طریق کارت‌به‌کارت مجاز است. از واریز با شماره شبا، پایا، ساتنا یا سایر روش‌های انتقال بانکی خودداری کنید.'),
('dyn_tonpay_countdown_review','⏱ زمان باقی‌مانده بررسی: <b>{remaining_time}</b>\n🕒 پایان مهلت بررسی: {review_deadline}'),
('dyn_tonpay_countdown_wait','⏱ زمان باقی‌مانده تا امکان ارسال رسید: <b>{remaining_time}</b>'),
('dyn_tonpay_invoice_tpl','💠 <b>{gateway_title}</b>\n\n💰 مبلغ شارژ / خرید: <b>{purchase_amount}</b> تومان\n💳 مبلغ قابل پرداخت: <b>{payable_amount}</b> ریال\n\n{amount_warning}\n\n🏦 شماره کارت:\n<code>{card_number}</code>\n👤 به نام: {cardholder_name}\n\n🧾 شناسه فاکتور: <code>{invoice_id}</code>\n🛒 کد پیگیری: <code>{tracking_code}</code>'),
('dyn_tonpay_progress_tpl','💠 <b>{gateway_title}</b>\n\n💰 مبلغ شارژ / خرید: <b>{purchase_amount}</b> تومان\n💳 مبلغ قابل پرداخت: <b>{payable_amount}</b> ریال\n\n🧾 شناسه فاکتور: <code>{invoice_id}</code>\n🛒 کد پیگیری: <code>{tracking_code}</code>'),
('dyn_tonpay_receipt_prompt','📤 تصویر رسید پرداخت را ارسال کنید.\n\nفقط تصاویر JPG، PNG، WEBP یا GIF تا حجم ۱۰ مگابایت پذیرفته می‌شود.'),
('dyn_tonpay_receipt_submitted','✅ رسید پرداخت شما با موفقیت ثبت شد.\n\n⏳ رسید شما توسط تون‌پی در حال بررسی است.\n\n🕒 زمان بررسی: حداکثر ۲۴ ساعت\n\n🔄 نتیجه پرداخت پس از تأیید نهایی ثبت خواهد شد.'),
('dyn_tonpay_remaining_tpl','💠 <b>{gateway_title}</b>\n\n💰 مبلغ باقی‌مانده: <b>{remaining_amount}</b> تومان\n💳 مبلغ قابل پرداخت: <b>{remaining_payable_amount}</b> ریال\n\n🏦 شماره کارت مقصد مابقی:\n<code>{remaining_card_number}</code>\n👤 به نام: {remaining_card_holder}\n\n🧾 شناسه فاکتور اصلی: <code>{invoice_id}</code>\n🛒 کد پیگیری: <code>{tracking_code}</code>'),
('dyn_tonpay_status_action_required_less','📌 مبلغ واریزی شما کمتر از مبلغ فاکتور بوده است.\n💰 مبلغ باقی‌مانده: <b>{remaining_amount}</b> تومان\n💳 کارت مقصد مابقی: <code>{remaining_card_number}</code>\n👤 به نام: {remaining_card_holder}\n\nلطفاً فقط مبلغ باقی‌مانده را به همین کارت واریز کنید. اگر واریز خودکار تأیید نشد، رسید مبلغ مابقی را ارسال کنید.'),
('dyn_tonpay_status_action_required_more','📌 مبلغ واریزی شما بیشتر از مبلغ فاکتور بوده است.\n💸 مبلغ مازاد قابل عودت: <b>{refund_amount}</b> تومان\n\nبرای دریافت مبلغ مازاد، شماره کارت و نام صاحب کارت خود را ثبت کنید. ثبت کارت به‌معنی واریز فوری مازاد نیست و پس از بررسی تون‌پی انجام می‌شود.'),
('dyn_tonpay_status_awaiting_payment','📌 پرداخت شما به‌صورت خودکار در حال بررسی است. اگر تا ۱۰ دقیقه تأیید نشد، می‌توانید رسید خود را ارسال کنید.'),
('dyn_tonpay_status_cancel_pending','این فاکتور قبلاً در سیستم لغو شده، اما هنوز در تون‌پی باز است. برای بستن آن دکمهٔ لغو تراکنش را بزنید. اگر وجهی واریز کرده‌اید، ابتدا وضعیت پرداخت را بررسی کنید.'),
('dyn_tonpay_status_canceled','⚠️ این فاکتور لغو شده است. اگر قبلاً وجه واریز کرده‌اید و تون‌پی آن را تأیید کند، پرداخت شما همچنان ثبت می‌شود.'),
('dyn_tonpay_status_confirming','📌 پرداخت شما تأیید شد و در حال نهایی‌سازی است.'),
('dyn_tonpay_status_expired','⌛️ این فاکتور منقضی شده است.\nدر صورت واریز وجه با پشتیبانی تماس بگیرید و شناسه فاکتور {invoice_id} را اعلام کنید.'),
('dyn_tonpay_status_local_timeout','⌛️ مهلت محلی این فاکتور به پایان رسیده است، اما وضعیت نهایی هنوز از تون‌پی تأیید نشده است.\nبرای جلوگیری از اشتباه، وضعیت را دوباره بررسی کنید. اگر پرداخت شما تأیید شود، به‌صورت خودکار ثبت خواهد شد.'),
('dyn_tonpay_status_paid','✅ پرداخت شما با موفقیت تأیید شد.'),
('dyn_tonpay_status_receipt_available','📌 پرداخت شما به‌صورت خودکار تأیید نشده است. اکنون می‌توانید رسید پرداخت را برای بررسی ارسال کنید.'),
('dyn_tonpay_status_receipt_rejected','⚠️ رسید پرداخت شما در بررسی اولیه رد شده است.\nدر صورتی که وجه را واریز کرده‌اید، تراکنش تا ۲۴ ساعت برای پیگیری و بررسی مجدد در دسترس خواهد بود.\nلطفاً در صورت نیاز با پشتیبانی تماس بگیرید.'),
('dyn_tonpay_status_receipt_submitted','📌 رسید شما با موفقیت ارسال شد و توسط تون‌پی در حال بررسی است. بررسی پرداخت ممکن است تا ۲۴ ساعت طول بکشد.'),
('dyn_tonpay_status_rejected','⚠️ رسید پرداخت در بررسی تون‌پی رد شده است.\nدر صورت واریز وجه با پشتیبانی تماس بگیرید و شناسه فاکتور {invoice_id} را اعلام کنید.\nدر صورت تأیید بعدی تون‌پی، پرداخت شما به‌صورت خودکار ثبت می‌شود.'),
('dyn_tonpay_status_review_timeout','⌛️ مهلت بررسی ۲۴ ساعته به پایان رسید و پرداخت شما هنوز تأیید نشده است.\nاگر وجه را واریز کرده‌اید با پشتیبانی تماس بگیرید و شناسه فاکتور {invoice_id} را اعلام کنید.\nدر صورت تأیید بعدی تون‌پی، پرداخت شما به‌صورت خودکار ثبت می‌شود.'),
('dyn_tonpay_status_unknown','📌 وضعیت این فاکتور هنوز از تون‌پی تأیید نشده است.\nلطفاً وضعیت را دوباره بررسی کنید و تا مشخص شدن نتیجه، پرداخت جدیدی انجام ندهید.'),
('dyn_uptime_api_access_error_tpl','⚠️ خطای دسترسی API\n\nتوکن API پنل «{panel_name}» معتبر نیست یا دسترسی آن غیرفعال شده است.\nلطفاً اطلاعات اتصال پنل را بررسی و توکن جدید ثبت کنید.'),
('dyn_uptime_api_access_restored_tpl','✅ دسترسی API پنل «{panel_name}» دوباره برقرار شد.'),
('dyn_uptime_panel_not_connected_tpl','🚨 ادمین عزیز پنل با اسم <code>{panel_name}</code> متصل نیست.'),
('dyn_uptime_xray_restored_tpl','✅ Xray روی پنل «{panel_name}» دوباره فعال شد.'),
('dyn_uptime_xray_stopped_tpl','🚨 Xray روی پنل «{panel_name}» متوقف شده است؛ کاربران این پنل قطع هستند.'),
('dyn_wallet_amount_not_numeric','❌ مقدار وارد شده عددی نیست. لطفاً عددی مثل <code>0.2</code> ارسال کنید.'),
('dyn_wallet_ask_receipt_photo','📸 <b>عکس رسید/اسکرین‌شات تراکنش</b> را ارسال کنید (اختیاری).\n\nاگر عکسی ندارید، روی دکمه «ارسال بدون عکس» بزنید.'),
('dyn_wallet_calculated_amount_invalid','❌ مبلغ محاسبه‌شده معتبر نیست. مقدار ارز را بررسی کنید.'),
('dyn_wallet_card_auth_active_notice','⚠️ احراز هویت کارت به کارت فعال است\n\n📸 لطفا تصویر کارت فیزیکی خود را که قصد واریز با آن را دارید، ارسال کنید.\n\n🔘 نکته مهم: برای تایید تراکنش، الزامی است که ۴ رقم آخر شماره کارت و نام شما در تصویر کاملاً واضح و خوانا باشد. (سایر اطلاعات را می‌توانید بپوشانید).'),
('dyn_wallet_charge_amount_undetectable','❌ مبلغ شارژ قابل تشخیص نیست. لطفاً مجدداً از منوی شارژ کیف پول اقدام کنید.'),
('dyn_wallet_discount_not_applicable_zero','❌ این کد برای شارژ قابل استفاده نیست (مبلغ پرداختی صفر می‌شود).'),
('dyn_wallet_hash_already_used','❌ این هش قبلاً برای فاکتور دیگری ثبت شده است...'),
('dyn_wallet_hash_not_found','❌ هش معتبر در پیام شما پیدا نشد. لطفاً هش خام یا لینک تراکنش را بفرستید.'),
('dyn_wallet_hashchecker_not_loaded','❌ ماژول هش‌چکر بارگذاری نشده است. لطفاً مدتی دیگر تلاش کنید.'),
('dyn_wallet_incomplete_info','❌ اطلاعات ناقص است. لطفاً از ابتدا تلاش کنید.'),
('dyn_wallet_internal_error_retry','❌ خطای داخلی در ثبت درخواست. لطفاً دوباره تلاش کنید.'),
('dyn_wallet_invalid_charge_amount','❌ مبلغ شارژ نامعتبر است. مجددا تلاش کنید.'),
('dyn_wallet_invoice_not_found','❌ فاکتور یافت نشد.'),
('dyn_wallet_invoice_not_pending','❌ این فاکتور دیگر در حالت انتظار پرداخت نیست.'),
('dyn_wallet_no_active_card','❌ کارت بانکی فعالی برای این روش پرداخت یافت نشد. لطفاً بعداً تلاش کنید یا با پشتیبانی تماس بگیرید.'),
('dyn_wallet_no_wallet_address_configured','❌ آدرس کیف پولی برای هیچ شبکه‌ای توسط ادمین ثبت نشده است...'),
('dyn_wallet_prompt_amount_out_of_range','❌ خطا\n💬 مبلغ باید حداقل %s تومان و حداکثر %s تومان باشد'),
('dyn_wallet_prompt_amount_prompt','💸 مبلغ را  به تومان وارد کنید:\n✅  حداقل مبلغ %s حداکثر مبلغ %s تومان می باشد'),
('dyn_wallet_prompt_ask_has_discount','🎁 آیا برای شارژ کیف پول کد تخفیف دارید؟'),
('dyn_wallet_prompt_auth_success','حساب کاربری شما با موفقیت احرازهویت گردید'),
('dyn_wallet_prompt_debt_must_pay_first','❌ شما بدهی دارید، باید حداقل %s تومان پرداخت کنید.\n         میبغ خود را مجددا ارسال نمایید'),
('dyn_wallet_prompt_has_discount_no','➡️ خیر، ادامه به پرداخت'),
('dyn_wallet_prompt_has_discount_yes','✅ بله، کد تخفیف دارم'),
('dyn_wallet_queue_too_busy','تعداد افراد در صف درخواست درگاه پرداخت بشدت زیاد است 📊\n\n‼️درحال حاظر از روش پرداخت دیگری استفاده کنید'),
('dyn_wallet_rate_unavailable','❌ نرخ لحظه‌ای ارز در دسترس نیست. لطفاً دقایقی دیگر تلاش کنید.'),
('dyn_wallet_recheck_canceled','❌ درخواست بررسی مجدد لغو شد.'),
('dyn_wallet_select_amount','💰 مبلغ مورد نظر را برای شارژ کیف پول انتخاب کنید:'),
('dyn_wallet_select_verified_card','💳 کارت‌های تاییدشده شما:\n\nیکی از کارت‌های زیر را انتخاب کنید...'),
('dyn_wheel_button_disabled_you','❌ این دکمه برای شما غیرفعال می باشد'),
('dyn_wheel_no_purchase_users_only','❌ متاسفانه این آپشن فقط برای کاربرانی فعال است که از ربات خریدی نداشته باشند.'),
('dyn_wheel_price_unavailable','❌ دریافت قیمت در حال حاضر امکان پذیر نیست. لطفاً بعداً تلاش کنید.'),
('iranpay1','ریالی سوم'),
('iranpay2','ترونادو'),
('iranpay3','ترونادو'),
('jsontext.Admin.activebottext','برای استفاده از امکانات پنل ادمین:\n\nبه صفحه‌ای که پایین آن کیبورد دارد بروید.\nدر کیبورد، دکمه‌ای به نام گزارشات ربات را پیدا کنید و روی آن کلیک کنید.\nبعد از کلیک روی دکمه گزارشات ربات، صفحه‌ای باز می‌شود.\nدر این صفحه، می‌توانید گروهی که می‌خواهید را انتخاب و تنظیم کنید.\nاین کار الزامی است'),
('jsontext.Admin.addorder.fivestep','📌 سرویس با موفقیت به حساب کاربر اضافه گردید.'),
('jsontext.Admin.addorder.fourstep','📌 نام محصول  را ارسال نمایید.'),
('jsontext.Admin.addorder.onestep','📌 برای اضافه کردن سفارش به کاربر ابتدا آیدی عددی کاربر را ارسال نمایید.'),
('jsontext.Admin.addorder.threestep','📌 لوکیشن کانفیگ را انتخاب نمایید.'),
('jsontext.Admin.addorder.towstep','📌 نام کاربری کانفیگ کاربر را ارسال  نمایید.'),
('jsontext.Admin.affiliates.titletopic','🎁 گزارش پورسانت ها'),
('jsontext.Admin.agent.agentsendid','⭕ آیدی عددی کاربر را ارسال نمایید.'),
('jsontext.Admin.agent.agentsendidremove','⭕️ برای حذف کردن نماینده آیدی عددی کاربر را ارسال نمایید'),
('jsontext.Admin.agent.agenttext','👋 به پنل نمایندگی خوش آمدید'),
('jsontext.Admin.agent.gettypeagent','📌 برای اضافه کردن نماینده نوع نماینده را ارسال کنید\n1- نوع نماینده اول n : این نماینده قابلیت های عادی  را دارد \n2- نوع نماینده دوم n2 : این نوع نماینده بدون محدودیت اعتبار می تواند سرویس خریداری کند.'),
('jsontext.Admin.agent.invalidtypeagent','❌ نوع نماینده نامعتبر است'),
('jsontext.Admin.agent.invalidvlue','⭕️ ورودی نا معتبر'),
('jsontext.Admin.agent.setagentproduct','محصول برای چه کاربری نشان داده شود\nنوع اول f : کاربر عادی می باشد\nنوع دوم n : نماینده نوع دوم می باشد با قابلیت های محدود\nنوع سوم n2 : نماینده نوع سوم می باشد که قابلیت های بیشتر'),
('jsontext.Admin.agent.submitusername','✅ نام کاربری شما با موفقیت ذخیره گردید.'),
('jsontext.Admin.agent.useragented','✅کاربر با موفقیت نماینده شد'),
('jsontext.Admin.agent.useragentremoved','❌ کاربر با موفقیت از حالت نماینده حذف شد'),
('jsontext.Admin.Algortimeextend.SaveData','✅روش تمدید سرویس با موفقیت آپدیت شد'),
('jsontext.Admin.AlgortimeUsername.SaveData','✅روش ساخت نام کاربری با موفقیت آپدیت شد'),
('jsontext.Admin.Back-Admin','به پنل ادمین بازگشتید!'),
('jsontext.Admin.Back-menu','به منوی قبل بازگشتید!'),
('jsontext.Admin.backadmin','🏠 بازگشت به منوی مدیریت'),
('jsontext.Admin.backmenu','▶️ بازگشت به منوی قبل'),
('jsontext.Admin.Balance.addallbalance','📌 مبلغ را برای شارژ همگانی ارسال نمایید'),
('jsontext.Admin.Balance.AddBalance','⚜️ آیدی عددی کاربر را ارسال کنید \nتوضیحات: برای افزایش موجودی کاربر ابتدا آیدی عددی کاربر را ارسال نمایید'),
('jsontext.Admin.Balance.AddBalanceUser','✅ مبلغ به موجودی کاربر اضافه شد'),
('jsontext.Admin.Balance.AddBalanceUsers','✅ مبلغ به موجودی کاربران اضافه شد'),
('jsontext.Admin.Balance.Invalidprice','مبلغ نامعتبر است'),
('jsontext.Admin.Balance.NegativeBalance','⚜️ آیدی عددی کاربر را ارسال کنید \nتوضیحات: برای کم کردن موجودی کاربر ابتدا آیدی عددی کاربر را ارسال نمایید'),
('jsontext.Admin.Balance.NegativeBalanceUser','✅ مبلغ از موجودی کاربر کسر شد'),
('jsontext.Admin.Balance.PriceBalance','آیدی عددی دریافت شد مبلغی که میخواهید به کاربر اضافه کنید را ارسال کنید مبلغ به تومان باشد'),
('jsontext.Admin.Balance.PriceBalancek','آیدی عددی دریافت شد مبلغی که میخواهید از کاربرکم کنید را ارسال کنید مبلغ به تومان باشد'),
('jsontext.Admin.btnkeyboardadmin.addpanel','🖥 اضافه کردن پنل'),
('jsontext.Admin.btnkeyboardadmin.managementpanel','✏️ مدیریت پنل'),
('jsontext.Admin.btnkeyboardadmin.managruser','👤 مدیریت کاربر'),
('jsontext.Admin.change-location.changedloc','✅ سرویس شما با موفقیت منتقل گردید.'),
('jsontext.Admin.change-location.confirm','✅ تایید انتقال'),
('jsontext.Admin.change-location.title','🌐 تغییر لوکیشن'),
('jsontext.Admin.channel.changechannel','برای تنظیم کانال عضویت اجباری لطفا یوزرنیم کانال خود با @ را یا آیدی عددی کانال که با -100 شروع میشود را وارد نمایید'),
('jsontext.Admin.channel.description','📌 برای فعال کردن قابلیت جوین اجباری یک کانال اضافه کنید\nنکات این قابلیت : \n- ربات حتما باید ادمین کانال باشد\n- برای غیرفعال کردن این قابلیت باید تمام کانال ها را حذف کنید'),
('jsontext.Admin.channel.removechannel','📌  یکی از کانال های زیر را برای حذف ارسال کنید'),
('jsontext.Admin.channel.removechannelbtn','حذف کانال'),
('jsontext.Admin.channel.removedchannel','❌ کانال با موفقیت حذف گردید.'),
('jsontext.Admin.channel.setchannel','🔰 گروه گزارش با موفقیت تنظیم گردید.'),
('jsontext.Admin.Channel.SetChannelReport','🔰 کانال با موفقیت تنظیم گردید\n\n⌛ لطفاً چند لحظه صبر کنید تا تاپیک‌ ها به‌صورت خودکار ساخته شوند.\n\nدر صورتی که هنوز کامل ساخته نشده‌ اند صبر کنید سیستم به‌طور خودکار آن‌ها را ایجاد میکند.'),
('jsontext.Admin.Channel.TestChannel','تست  اتصال گروه'),
('jsontext.Admin.channel.title','اضافه کردن کانال'),
('jsontext.Admin.cronjob.changeddata','✅ تغییرات با موفقیت ذخیره گردید'),
('jsontext.Admin.cronjob.cronjobctive','✅ کرون جاب فعال گردید'),
('jsontext.Admin.cronjob.cronjobdisable','❌ کرون جاب غیرفعال گردید.'),
('jsontext.Admin.cronjob.setdayremove','📌 تعداد روزی که میخواهید اکانت هایی که زمان شون تمام شده بعد آن اکانت پاک شود را ارسال نمایید\nزمان فعلی : '),
('jsontext.Admin.cronjob.setvolumeremove','📌 تعداد روزی که میخواهید اکانت هایی که حجم شون تمام شده پاک شود را ارسال نمایید زمان اکانت براساس آخرین اتصال کاربر محاسبه می شود.این قابلیت برای پنل مرزبان می باشد\nزمان فعلی : '),
('jsontext.Admin.Discount.agentcode','کد را می‌خواهید برای چه کاربری تعریف کنید ؟\n\n⚠️ اگر می‌خواهید برای تمام کاربران تعریف کنید متن <code>allusers</code> را ارسال کنید'),
('jsontext.Admin.Discount.ErrorCode','کد نامعتبر است کد باید حتما انگلیسی بدون کاراکتر اضافی باشد'),
('jsontext.Admin.Discount.firstdiscount','📌 کد تخفیف برای خرید اول باشد یا همه خرید ها؟'),
('jsontext.Admin.Discount.GetCode','کدی را برای کدهدیه ارسال کنید'),
('jsontext.Admin.Discount.invalidagentcode','❌ نوع کاربر نامعتبر است'),
('jsontext.Admin.Discount.invalidcodedis','❌  کد تخفیف نامعتبر است'),
('jsontext.Admin.Discount.NotCode','❌ خطا \n📝 کد هدیه انتخابی وجود ندارد'),
('jsontext.Admin.Discount.PriceCode','کد دریافت شد حالا مبلغ کد را بفرست'),
('jsontext.Admin.Discount.PriceCodesell','کد دریافت شد حالا درصد کد را بفرست'),
('jsontext.Admin.Discount.RemoveCode','کد که میخوای حذف کنی راانتخاب کن'),
('jsontext.Admin.Discount.RemovedCode','✅ کد  با موفقیت حذف گردید.'),
('jsontext.Admin.Discount.SaveCode','✅  کد با موفقیت ثبت گردید'),
('jsontext.Admin.Discount.setlimituse','📌 محدودیت استفاده را ارسال نمایید.\n⚠️ محدودیت برای کل کاربران می باشد'),
('jsontext.Admin.Discountsell.GetCode','کدی را برای کد تخفیف ارسال کنید'),
('jsontext.Admin.Discountsell.getlimit','📌 چند کاربر می تواند از این کد تخفیف استفاده کند ؟'),
('jsontext.Admin.getlimitusertest.getid','تعداد ساخت اکانت تست را ارسال کنید'),
('jsontext.Admin.getlimitusertest.limitall','تعداد ساخت اکانت تست را وارد نمایید.'),
('jsontext.Admin.getlimitusertest.setlimit','محدودیت برای کاربر تنظیم گردید.'),
('jsontext.Admin.getlimitusertest.setlimitall','محدودیت ساخت اکانت برای تمام کاربران تنظیم شد'),
('jsontext.Admin.getlimitusertest.setlimitbtn','➕ محدودیت تست برای همه'),
('jsontext.Admin.getstats','در صورتی که می خواهید آمار را در بازه تاریخی دیگیری ببینید  ابتدا تاریخ شروع را ارسال کنید .\nمثال: \n<code>%s</code>'),
('jsontext.Admin.Help.GetAddDecHelp',' 🔗 نام آموزش ذخیره شد حالا توضیحات خود را ارسال کنید \n⚠️ توجه:\n🔸 توضیحات میتوانید همراه با عکس یا فیلم ارسال کنید'),
('jsontext.Admin.Help.GetAddNameHelp','برای اضافه کردن آموزش یک نام ارسال کنید \n⚠️ توجه: نام آموزش نامی است که کاربر در لیست مشاهده می کند.'),
('jsontext.Admin.Help.RemoveHelp','✅ آموزش حذف گردید.'),
('jsontext.Admin.Help.SaveHelp','✅ آموزش با موفقیت ذخیره شد'),
('jsontext.Admin.Help.SelectName','نام آموزش را انتخاب کنید'),
('jsontext.Admin.manageadmin.addadminset','🥳 ادمین با موفقیت اضافه گردید'),
('jsontext.Admin.manageadmin.adminedsenduser','⭕️  کاربر عزیز شما ادمین ربات شدید برای دسترسی به پنل ادمین می توانید دستور <code>panel</code> را ارسال کنید'),
('jsontext.Admin.manageadmin.getid','🌟آیدی عددی ادمین جدید را ارسال نمایید'),
('jsontext.Admin.manageadmin.getiddelete','⛔️ آیدی عددی ادمینی که می خواهید حذف کنید را ارسال نمایید'),
('jsontext.Admin.manageadmin.invalidrule','❌ سطح دسترسی نامعتبر'),
('jsontext.Admin.manageadmin.removedadmin','✅ ادمین با موفقیت حذف گردید.'),
('jsontext.Admin.manageadmin.setrule','⭕️ سطح دسترسی ادمین را ارسال کنید\nسطح دسترسی administrator به تمامی بخش ها دسترسی دارد\nسطح دسترسی Seller فقط به بخش های تایید رسید  ، خدمات کاربر ، آمار ربات دسترسی دارید\nسطح دسترسی support به بخش های خدمات کاربر ، پاسخ پیام پشتیبانی دسترسی دارد'),
('jsontext.Admin.managepanel.addedpanel','تبریک پنل شما با موفقیت اضافه گردید'),
('jsontext.Admin.managepanel.addpanelname','نام پنل را ارسال کنید\n       \n⚠️ توجه: نام پنل نامی است که  در هنگام انجام عملیات جستجو  نشان داده می شود.'),
('jsontext.Admin.managepanel.addpanelurl','🔗 نام پنل ذخیره شد حالا آدرس پنل خود ارسال کنید\n    ⚠️ توجه:\n    🔸 آدرس پنل باید بدون dashboard ارسال شود.\n    🔹 در صورتی که پورت پنل 443 است پورت را نباید وارد کنید.  ( گاهی حتما با پورت باید وارد کنید)\n    🔸 آخر آدرس نباید / داشته باشد\n    🔹 در صورت وارد کردن آیپی حتما http یا https باید داشته باشد'),
('jsontext.Admin.managepanel.addpanelurl_xui','🔗 نام پنل ذخیره شد حالا آدرس پنل خود ارسال کنید\n    ⚠️ توجه (پنل 3x-ui):\n    🔸 آدرس پایهٔ پنل را ارسال کنید و در صورت وجود مسیر سفارشی (Base Path) آن را نیز در آدرس بگنجانید.\n    🔹 مسیرهای endpoint مانند /login یا /panel/... را به آدرس اضافه نکنید.\n    🔸 اگر پنل روی ریشه دامنه اجرا می‌شود، نیازی به مسیر اضافه نیست.\n    🔸 در صورتی که پورت پنل 443 است پورت را نباید وارد کنید.  ( گاهی حتما با پورت باید وارد کنید)\n    🔸 آخر آدرس نباید / داشته باشد\n    🔹 در صورت وارد کردن آیپی حتما http یا https باید داشته باشد\n    🔸 نمونه: https://example.com:2020/secret-path'),
('jsontext.Admin.managepanel.changedlimit','محدودیت جدید با موفقیت تنظیم شد'),
('jsontext.Admin.managepanel.ChangedNmaePanel','✅ نام پنل با موفقیت تغییر کرد.'),
('jsontext.Admin.managepanel.ChangedpasswordPanel','✅ رمز عبور پنل با موفقیت تغییر کرد.'),
('jsontext.Admin.managepanel.ChangedurlPanel','✅ آدرس پنل با موفقیت تغییر کرد.'),
('jsontext.Admin.managepanel.ChangedusernamePanel','✅ نام کاربری پنل با موفقیت تغییر کرد.'),
('jsontext.Admin.managepanel.changexuimode','🔄 تغییر حالت API (قدیمی/جدید)'),
('jsontext.Admin.managepanel.connectx-ui','✅ پنل متصل است'),
('jsontext.Admin.managepanel.customnamesend','متن دلخواه خود را ارسال کنید'),
('jsontext.Admin.managepanel.errorstateuspanel','امکان اتصال به پنل  وجود ندارد 😔\n\n⭕️ در صورت وارد کردن دامنه طبق شرایط اعلام شده  این خطا بدلیل  بسته بودن خروجی پورت پنل روی هاست ربات اتفاق می افتد.\n\nراه حل اول : پورت پنل را به پورت های 443 یا 8080 تغییر دهید این پورت ها  همیشه باز هستند\n⚠️ اگر پنل پورت 443 است  گاهی با پورت 443 کار میکند گاهی بدون پورت\nراه حل دوم : به پشتیبانی هاستینگ تیکت داده و اعلام کنید پورت پنل تان را باز کنند روی سرور'),
('jsontext.Admin.managepanel.getapikey','🛡 پنل Guard انتخاب شد\n\n🔑 لطفاً API Key پنل Guard را ارسال کنید.'),
('jsontext.Admin.managepanel.getguardservice','مرحله 4/8: service_id ؟ (عدد 0 یعنی همه سرویس‌ها)\nلیست سرویس‌ها در پیام قبلی نشان داده شد.\nبرای چند سرویس، شناسه‌ها را با , جدا کنید.'),
('jsontext.Admin.managepanel.getlimitedpanel','📌 محدودیت ساخت اکانت در این پنل را مشخص نمایید.\n⚠️ توجه داشته باشید که محدودیت براساس تعداد سفارشات فعال در ربات است  \nدر صورتی که می خواهید نامحدود باشد متن unlimited را ارسال کنید'),
('jsontext.Admin.managepanel.getloc','برای ویرایش پنل نام پنل را ارسال کنید'),
('jsontext.Admin.managepanel.GetNameNew','نام جدید پنل را  ارسال کنید'),
('jsontext.Admin.managepanel.getpassword','🔑 نام کاربری ذخیره شد. رمز عبور  خود را وارد نمایید'),
('jsontext.Admin.managepanel.getpasswordnew','رمز عبور جدید پنل را ارسال کنید'),
('jsontext.Admin.managepanel.GetRemoveNamePanel','پنلی که میخواهید حذف کنید را انتخاب کنید.'),
('jsontext.Admin.managepanel.geturlnew',' آدرس جدید پنل را  ارسال کنید'),
('jsontext.Admin.managepanel.geturlnew_xui','🔗 آدرس پایهٔ جدید پنل 3x-ui را ارسال کنید\n    🔸 در صورت وجود مسیر سفارشی (Base Path) آن را نیز در آدرس بگنجانید.\n    🔹 مسیرهای endpoint مانند /login یا /panel/... را به آدرس اضافه نکنید.\n    🔸 اگر پنل روی ریشه دامنه اجرا می‌شود، نیازی به مسیر اضافه نیست.\n    🔸 آخر آدرس نباید / داشته باشد\n    🔸 نمونه: https://example.com:2020/secret-path'),
('jsontext.Admin.managepanel.getusernamenew',' نام کاربری جدید پنل را  ارسال کنید'),
('jsontext.Admin.managepanel.getxuiapitoken','🔑 توکن API پنل 3x-ui را ارسال کنید.\n\n(از مسیر Settings ← Security ← API Token در پنل بسازید)'),
('jsontext.Admin.managepanel.getxuimode','🔗 آدرس پنل ذخیره شد.\n\nنسخه API پنل 3x-ui خود را انتخاب کنید:'),
('jsontext.Admin.managepanel.guard.api_key_saved','🔑 کلید Guard ذخیره شد. وضعیت اتصال:'),
('jsontext.Admin.managepanel.guard.connection_error','❌ خطای اتصال'),
('jsontext.Admin.managepanel.guard.connection_missing_key','❌ هنوز کلید Guard ثبت نشده است. با «🔐 ویرایش کلید» یک API Key معتبر وارد کنید.'),
('jsontext.Admin.managepanel.guard.connection_ok','✅ اتصال برقرار است'),
('jsontext.Admin.managepanel.guard.getversion','🛡 نسخه پنل Guard را انتخاب کنید:'),
('jsontext.Admin.managepanel.guard.request_api_key','کلید جدید API Key را ارسال کنید'),
('jsontext.Admin.managepanel.guard.service_fetch_failed','❌ دریافت سرویس‌ها از Guard ناموفق بود: %s'),
('jsontext.Admin.managepanel.guard.service_prompt_hint','با لمس هر دکمه وضعیت همان سرویس تغییر می‌کند. پس از اتمام، دکمه «✔️ انجام شد» را بزنید.'),
('jsontext.Admin.managepanel.guard.service_prompt_title','✨ انتخاب سرویس‌های قابل ساخت توسط ربات\nلطفاً مشخص کنید ربات مجاز به ساخت کدام سرویس‌ها باشد.\n\n📌 توجه:\nحداقل یک سرویس باید انتخاب شود.\n\n🔢 راهنمای انتخاب:\n0 = همه سرویس‌ها'),
('jsontext.Admin.managepanel.guard.service_saved','✅ سرویس‌های انتخابی Guard ذخیره شد.'),
('jsontext.Admin.managepanel.Inbound.addInbound','⭕️ اینباند دریافت شد در صورتی که میخواهید مجدد اینباند جدید ارسال کنید نام اینباند جدید را ارسال کنید در غیراینصورت دستور /end را ارسال کنید'),
('jsontext.Admin.managepanel.Inbound.endInbound','🥳 اینباندها با موفقیت ثبت شدند'),
('jsontext.Admin.managepanel.Inbound.getInbound','🔰 نام های اینباندی که می‌خواهید برای این پروتکل تنظیم کنید را ارسال کنید.'),
('jsontext.Admin.managepanel.Inbound.GetProtocol','🔱 پروتکل خود را انتخاب کنید'),
('jsontext.Admin.managepanel.Inbound.gettypepanel','📌  نوع پنل خود را انتخاب نمایید'),
('jsontext.Admin.managepanel.Inbound.invalidprotocol','⛔️ پروتکل نامعتبر است پروتکل باید از گزینه های زیر باشد'),
('jsontext.Admin.managepanel.Inbound.remove','⭕️ اینباندی که می‌خواهید حذف کنید را  ارسال کنید در صورتی که میخواهید تمام اینباند های این پروتکل حذف شود دستور all را ارسال کنید'),
('jsontext.Admin.managepanel.Inbound.removeed','❌ اینباند با موفقیت حذف شد'),
('jsontext.Admin.managepanel.Inbound.RepetitiousInbound','این اینباند از قبل اضافه شده است'),
('jsontext.Admin.managepanel.Invalid-dashboard','⚠️ آدرس پنل را همراه با dashboard وارد کرده‌اید. بخش /dashboard و ادامه آن را از آدرس حذف کنید و آدرس صحیح را دوباره ارسال کنید.\nنمونه صحیح: https://example.com:8000'),
('jsontext.Admin.managepanel.Invalid-domain','🔗 آدرس دامنه نامعتبر است'),
('jsontext.Admin.managepanel.Invalid-remnawave-url','⚠️ آدرس پنل Remnawave باید فقط شامل دامنه و پورت باشد و نباید مسیر داشته باشد. آدرس صحیح را دوباره ارسال کنید.\nنمونه صحیح: https://example.com:8000'),
('jsontext.Admin.managepanel.invalidapikey','کلید API نمی‌تواند خالی باشد.'),
('jsontext.Admin.managepanel.invalidname','نام نامعتبر است'),
('jsontext.Admin.managepanel.invalidserviceid','شناسه سرویس نامعتبر است. فقط عدد یا لیست جداشده با ویرگول را ارسال کنید.'),
('jsontext.Admin.managepanel.invalidxuiapitoken','توکن API نمی‌تواند خالی باشد.'),
('jsontext.Admin.managepanel.limitedpanel','❌  متاسفانه ظرفیت ساخت اکانت در این پنل به پایان رسیده است از پنل دیگری استفاده نمایید'),
('jsontext.Admin.managepanel.limitedpanelfirst','❌  متاسفانه ظرفیت ساخت اکانت به پایان رسیده است  ساعاتی دیگر مجددا امتحان کنید.'),
('jsontext.Admin.managepanel.limitmenu_btn_back','🔙 بازگشت'),
('jsontext.Admin.managepanel.limitmenu_btn_change','✏️ تغییر محدودیت'),
('jsontext.Admin.managepanel.limitmenu_btn_reset','🔄 ریست شمارنده'),
('jsontext.Admin.managepanel.limitmenu_btn_unlimited','♾ بدون محدودیت'),
('jsontext.Admin.managepanel.limitmenu_invalid','❌ عدد وارد شده معتبر نیست'),
('jsontext.Admin.managepanel.limitmenu_reset_done','✅ شمارنده با موفقیت ریست شد'),
('jsontext.Admin.managepanel.limitmenu_title','🚨 مدیریت محدودیت اکانت'),
('jsontext.Admin.managepanel.limitmenu_unlimited_done','✅ این پنل روی بدون محدودیت تنظیم شد'),
('jsontext.Admin.managepanel.nullpanel','⭕️ موقعیتی یافت نشد برای رفع مشکل با پشتیبانی در ارتباط باشید'),
('jsontext.Admin.managepanel.nullpaneladmin','پنل تعریف نشده است ابتدا پنل را تعریف کنید سپس محصول اضافه کنید'),
('jsontext.Admin.managepanel.offprotocol','پروتکل با موفقیت روشن شد'),
('jsontext.Admin.managepanel.onprotocol','پروتکل با موفقیت خاموش شد'),
('jsontext.Admin.managepanel.RemovedPanel','پنل با موفقیت حذف گردید'),
('jsontext.Admin.managepanel.Repeatpanel','❌ نام پنل از قبل ثبت شده دوباره نمی توانید ثبت کنید'),
('jsontext.Admin.managepanel.saveddata','✅ تغییرات با موفقیت ذخیره گردید.'),
('jsontext.Admin.managepanel.savedname','✅ نام  با موفقیت ذخیره شد'),
('jsontext.Admin.managepanel.selectpanel','پنل خود را انتخاب کنید'),
('jsontext.Admin.managepanel.setlimit','محدودیت جدید ساخت اکانت را ارسال نمایید (فقط عدد صحیح)'),
('jsontext.Admin.managepanel.setprotocol','✅ پروتکل با موفقیت تنظیم شد'),
('jsontext.Admin.managepanel.settingprotocol','برای فعالسازی یا غیرفعالسازی پروتکل  یکی از گزینه های زیر را انتخاب کنید'),
('jsontext.Admin.managepanel.staatusprotocol','وضعیت پروتکل را انتخاب کنید'),
('jsontext.Admin.managepanel.usernameset','👤 آدرس پنل ذخیره شد حالا نام کاربری  را ارسال کنید'),
('jsontext.Admin.managepanel.xuimodelegacy','نسخه قدیمی (زیر 3.0.0)'),
('jsontext.Admin.managepanel.xuimodetoken','نسخه جدید (3.0.0 به بالا)'),
('jsontext.Admin.ManageUser.Acceptedphone','تایید شده'),
('jsontext.Admin.ManageUser.addagent','🤖 افزودن نماینده'),
('jsontext.Admin.ManageUser.addbalanced','✅ موجودی با موفقیت به حساب کاربر افزوده شد.'),
('jsontext.Admin.ManageUser.addbalanceuser','👆افزایش موجودی'),
('jsontext.Admin.ManageUser.addbalanceuserdec','⭕️ مبلغی که میخواهید اضافه کنید را ارسال کنید'),
('jsontext.Admin.ManageUser.backlistuser','🏠 بازگشت به لیست کاربران'),
('jsontext.Admin.ManageUser.banuserlist','🔒 مسدود کردن کاربر'),
('jsontext.Admin.ManageUser.BlockedUser','کاربر از قبل بلاک بوده است❗️'),
('jsontext.Admin.ManageUser.BlockUser','🚫 کاربر مسدود شد حالا دلیل مسدودی هم ارسال کنید.'),
('jsontext.Admin.ManageUser.BlockUserId','👤 آیدی عددی کاربر را ارسال کنید'),
('jsontext.Admin.ManageUser.ChangeTextGet',' متن جدید خود راارسال کنید.\nمتن فعلی :'),
('jsontext.Admin.ManageUser.confirmnumber','تایید دستی شماره تلفن'),
('jsontext.Admin.ManageUser.dataorder',' تاریخ ثبت نشده است'),
('jsontext.Admin.ManageUser.DescriptionBlock','✍️ دلیل مسدودی کاربر ذخیره شد'),
('jsontext.Admin.ManageUser.ErrorText','فقط متن می توانید ارسال کنید'),
('jsontext.Admin.ManageUser.Failedphone','تایید نشده'),
('jsontext.Admin.ManageUser.ForwardGetext','متن فورواردی خود را ارسال کنید'),
('jsontext.Admin.ManageUser.ForwardSendAllUser','✅ پیام برای تمامی کاربران فوروارد شد.'),
('jsontext.Admin.ManageUser.GetIDMessage','✅ متن دریافت شد حالا آیدی عددی کاربر را ارسال کنید.'),
('jsontext.Admin.ManageUser.GetIdUserunblock','👤 آیدی عددی کاربر را ارسال کنید'),
('jsontext.Admin.ManageUser.GetText','متن خود را ارسال کنید'),
('jsontext.Admin.ManageUser.GetTextResponse','برای پاسخ به پیام متن خود را ارسال کنید.'),
('jsontext.Admin.ManageUser.lowbalanced','✅ موجودی با موفقیت از حساب کاربر کم شد.'),
('jsontext.Admin.ManageUser.lowbalanceuser','👇 کم کردن موجودی'),
('jsontext.Admin.ManageUser.lowbalanceuserdec','⭕️ مبلغی که میخواهید کسر کنید را ارسال کنید'),
('jsontext.Admin.ManageUser.mangebtnuser','⚙️ مدیریت کاربر'),
('jsontext.Admin.ManageUser.mangebtnuserdec','⭕️ در این بخش میتوانید تمام کاربران را مشاهده کنید \n⚠️ برای مدیریت کاربر روی دکمه مدیریت کاربر جلوی هر کاربر بزنید'),
('jsontext.Admin.ManageUser.MessageSent','✅ پیام ارسال شد'),
('jsontext.Admin.ManageUser.newuser','🎉یک کاربر جدید ربات را استارت کرد\n نام : %s\nنام کاربری : @%s\nآیدی عددی : %s'),
('jsontext.Admin.ManageUser.notfoundagent','❌ نماینده ای  برای ارسال پیام وجود ندارد'),
('jsontext.Admin.ManageUser.removeagent','🤖 حذف نماینده'),
('jsontext.Admin.ManageUser.RemovedService','✅ سرویس کاربر حذف گردید.'),
('jsontext.Admin.ManageUser.RemoveService','در این بخش می توانید سرویسی  داخل ربات حذف نمایید.\nبرای حذف سرویس نام کاربری که داخل پنل ثبت شده بود را ارسال نمایید'),
('jsontext.Admin.ManageUser.removeserviceandback','❌ حذف سفارش و بازگشت مبلغ'),
('jsontext.Admin.ManageUser.SaveText','✅ متن با موفقیت ذخیره شد'),
('jsontext.Admin.ManageUser.SendMessageuser','✅ پیام با موفقیت برای کاربر ارسال گردید.'),
('jsontext.Admin.ManageUser.SendOrder','لیست سفارشات کاربر ارسال شد'),
('jsontext.Admin.ManageUser.sendpayemntlist','✅ لیست پرداختی های کاربر ارسال شد'),
('jsontext.Admin.ManageUser.textconfirm','در صورت تایید متن زیر را ارسال نمایید\n<code>تایید</code>'),
('jsontext.Admin.ManageUser.unbanuserlist','🔓 رفع مسدودی کاربر'),
('jsontext.Admin.ManageUser.UserNotBlock','کاربر بلاک نیست 😐'),
('jsontext.Admin.ManageUser.UserUnblocked','کاربر از حالت مسدودی خارج گردید. 🤩'),
('jsontext.Admin.ManageUser.ViewOrder','👁 برای مشاهده سفارشات کاربر آیدی عددی کاربر را ارسال کنید'),
('jsontext.Admin.ManageUser.vieworderuser','🛍 مشاهده سفارشات کاربر'),
('jsontext.Admin.ManageUser.viewpaymentuser','💰 مشاهده پرداختی کاربر'),
('jsontext.Admin.MessageBulk.usermessage','📥 یک پاسخ به پیام از کاربر دریافت شد برای پاسخ روی دکمه زیر کلیک کنید و پیام خود را ارسال کنید.\n\nآیدی عددی : %s\nنام کاربری کاربر : @%s\n📝 متن پیام : %s'),
('jsontext.Admin.MessageBulk.userresponse','📥 یک پاسخ به پیام از کاربر دریافت شد برای پاسخ روی دکمه زیر کلیک کنید و پیام خود را ارسال کنید.\n\nآیدی عددی : %s\nنام کاربری کاربر : %s\n📝 متن پیام : %s'),
('jsontext.Admin.month.1','⏳ یک ماه'),
('jsontext.Admin.month.1day','⏳ یک روزه'),
('jsontext.Admin.month.2','⏳ دو ماه'),
('jsontext.Admin.month.3','⏳سه ماه'),
('jsontext.Admin.month.365','⏳  یکساله'),
('jsontext.Admin.month.4','⏳چهار ماه'),
('jsontext.Admin.month.6','⏳شش ماه'),
('jsontext.Admin.month.7day','⏳ هفت روزه'),
('jsontext.Admin.month.title','📌 مدت زمان سرویس را انتخاب نمایید'),
('jsontext.Admin.month.unlimited','🔋 حجمی'),
('jsontext.Admin.not-user','کاربری با این شناسه یافت نشد'),
('jsontext.Admin.order.notfound','❌ سفارشی یافت نشد'),
('jsontext.Admin.order.selectstep','📌 سفارش را از چه طریقی می‌خواهید مشاهده کنید؟'),
('jsontext.Admin.order.vieworderusername','👁 برای مشاهده سفارشات کاربر نام کاربری کانفیگ کاربر را ارسال کنید'),
('jsontext.Admin.Payment.Reasonrejecting','دلیل رد کردن پرداخت را ارسال نمایید'),
('jsontext.Admin.Payment.Rejected','⭕️ پرداخت با موفقیت رد گردید و به کاربر پیام ارسال شد'),
('jsontext.Admin.Payment.reviewedpayment','❌ این پرداخت قبلا توسط ادمین دیگری بررسی شده است'),
('jsontext.Admin.perfectmoney.setnumberacount','✅ شماره اکانت با موفقیت ثبت شد'),
('jsontext.Admin.phone.active','شماره موبایل کاربر تایید شده است ✅🎉'),
('jsontext.Admin.phone.notactive','🛑شماره موبایل تایید نشده است🛑'),
('jsontext.Admin.Product.AddProductStepOne',' ابتدا نام اشتراک خود را ارسال نمایید\n⚠️ نکات هنگام وارد کردن نام محصول:\n• در کنار نام اشتراک حتما قیمت اشتراک را هم وارد کنید.\n• در کنار نام اشتراک حتما زمان اشتراک را هم وارد کنید.'),
('jsontext.Admin.Product.GetLimit','حجم اشتراک را ارسال کنید توجه واحد حجم گیگابایت است\n\nاگر میخواهید حجم نامحدود باشد عدد 0 ارسال کنید'),
('jsontext.Admin.Product.GetPrice','\nقیمت اشتراک  را ارسال کنید.\nتوجه: \nمحصول براساس تومان است و قیمت را بدون هیچ کاراکتر اضافی ارسال نمایید.'),
('jsontext.Admin.Product.GettIime','\nزمان اشتراک را وارد نمایید توجه زمان واحد زمان اشتراک روز است\nاگر می‌خواهید زمان نامحدود باشد عدد 0 را ارسال کنید'),
('jsontext.Admin.Product.gettimereset','📌 زمان ریست دوره ای حجم سرویس را ارسال کنید در صورتی که می خواهید ریست نشود دکمه no_reset را ارسال کنید'),
('jsontext.Admin.Product.InvalidPrice','قیمت نامعتبر است'),
('jsontext.Admin.Product.Invalidtime','تعداد روز نامعتبر است'),
('jsontext.Admin.Product.Invalidvolume','حجم نامعتبر است'),
('jsontext.Admin.Product.NewTime','زمان جدید را ارسال کنید'),
('jsontext.Admin.Product.nullpProduct','⭕️ محصولی یافت نشد برای رفع مشکل با پشتیبانی در ارتباط باشید'),
('jsontext.Admin.Product.RemoveedProduct','✅ محصول با موفقیت حذف گردید.'),
('jsontext.Admin.Product.Rmove_location','📌 موقعیت محصول خود را انتخاب کنید'),
('jsontext.Admin.Product.SaveProduct','محصول با موفقیت ذخیره شد 🥳🎉'),
('jsontext.Admin.Product.selectEditProduct','محصولی که میخوای ویرایش کنی را انتخاب کن'),
('jsontext.Admin.Product.selectRemoveProduct','محصولی که میخوای حذف کنی ر و انتخاب کن'),
('jsontext.Admin.Product.Service_location','📌 موقعیت محصول خود را انتخاب کنید\n\n ⭕️ برای تعریف محصول در همه موقعیت ها دستور /all را ارسال کنید'),
('jsontext.Admin.Product.TimeUpdated','✅ زمان محصول بروزرسانی شد'),
('jsontext.Admin.Product.volumeUpdated','✅ حجم محصول بروزرسانی شد'),
('jsontext.Admin.Protocol.AddedProtocol','✅ پروتکل اضافه شد.'),
('jsontext.Admin.Protocol.invalidProtocol','❌ پروتکل نامعتبر'),
('jsontext.Admin.Protocol.RemovedProtocol','پروتکل با موفقیت حذف گردید.'),
('jsontext.Admin.Protocol.RemoveProtocol','پروتکلی که میخواهید حذف کنید را انتخاب کنید.'),
('jsontext.Admin.Protocol.Title','در این بخش می توانید تعیین کنید که به مشتری چه پروتکل هایی داده شود.\n📨 برای اضافه کردن پروتکل از لیست زیر پروتکل خود را ارسال کنید'),
('jsontext.Admin.report.receiptreport','🧾 گزارش رسید'),
('jsontext.Admin.report.reportcron','📝 گزارش اطلاع رسانی ها'),
('jsontext.Admin.report.reportnight','🌙 گزارش شبانه'),
('jsontext.Admin.reportgroup.adminadded','👨‍💼 کاربر با مشخصات زیر یک ادمین اضافه کرده است.\n\nنام کاربری %s\nآیدی عددی : %s\nنوع دسترسی : %s\n\n⭕️ اطلاعات ادمین جدید :\nآیدی عددی : %s'),
('jsontext.Admin.reportgroup.new-payment-star','💵 پرداخت جدید\n<blockquote>- 👤 نام کاربری کاربر : @%s</blockquote>\n<blockquote>- ‏👤 آیدی عددی کاربر : %s</blockquote>\n<blockquote>- 💸 مبلغ تراکنش %s</blockquote>\n<blockquote>- 📥 مبلغ واریز شده استار. : %s</blockquote>\n<blockquote>- 💳 روش پرداخت : استار تلگرام</blockquote>'),
('jsontext.Admin.reportgroup.renewaldetails','📣 جزئیات تمدید اکانت در ربات شما ثبت شد.\n<blockquote>▫️آیدی عددی کاربر : <code>%s</code></blockquote>\n<blockquote>▫️نام کاربری کاربر : @%s</blockquote>\n<blockquote>▫️نام کاربری کانفیگ : %s</blockquote>\n<blockquote>▫️نام کاربر : %s</blockquote>\n<blockquote>▫️موقعیت سرویس : %s</blockquote>\n<blockquote>▫️نام محصول : %s</blockquote>\n<blockquote>▫️حجم محصول : %s</blockquote>\n<blockquote>▫️زمان محصول : %s</blockquote>\n<blockquote>▫️مبلغ تمدید : %s تومان</blockquote>\n<blockquote>▫️موجودی کاربر : %s تومان</blockquote>\n<blockquote>▫️زمان خرید : %s</blockquote>'),
('jsontext.Admin.reportgroup.volumepurchase','⭕️ یک کاربر حجم اضافه خریده است\n\nاطلاعات کاربر :\n<blockquote>🪪 آیدی عددی : %s</blockquote>\n<blockquote>🛍 حجم خریداری شده : %s</blockquote>\n<blockquote>💰 مبلغ پرداختی : %s تومان</blockquote>\n<blockquote>موجودی کاربر قبل خرید : %s</blockquote>\n<blockquote>👤 نام کاربری کانفیگ : %s</blockquote>'),
('jsontext.Admin.SettingnowPayment.activeshowcardstatus','📌 نمایش شماره کارت برای تمامی کاربران فعال گردید.'),
('jsontext.Admin.SettingnowPayment.disableshowcardstatus','📌 نمایش شماره کارت غیرفعال گردید.'),
('jsontext.Admin.SettingnowPayment.errordefrrentprice','❌ امکان تایید این رسید وجود ندارد\n\n✍️ تفاوت قیمت سفارش و پرداخت'),
('jsontext.Admin.SettingnowPayment.getuserstatuscard','📌 با استفاده از این قابلیت می توانید تعیین کنید به چه کاربرانی شماره کارت نشان داده شود. برای نمایش شماره کارت آیدی عددی کاربر را ارسال نمایید.\n⚠️ قبل از استفاده از این قابلیت با مراجعه به بخش > مالی > تنظیمات کارت به کارت  >  دکمه قابلیت نمایش شماره کارت را بزنید. تا برای تمامی کاربران شماره کارت غیرفعال شود.'),
('jsontext.Admin.SettingnowPayment.Savaapi','✅ تغییرات با موفقیت ثبت شد'),
('jsontext.Admin.SettingnowPayment.Saviduser','✅ با موفقیت ثبت شد.'),
('jsontext.Admin.SettingPayment.CartDirect','✅ نام کاربری شما با موفقیت ثبت شد.'),
('jsontext.Admin.SettingPayment.getnamecard','📌 نام دارنده کارت را ارسال نمایید.'),
('jsontext.Admin.SettingPayment.issetpay','❌  یک پرداخت تایید نشده دارید لطفا منتظر بمانید تا پرداخت قبلی بررسی شود سپس پرداخت جدید را ارسال نمایید'),
('jsontext.Admin.SettingPayment.Savacard','✅ شماره کارت شما با موفقیت ثبت شد.'),
('jsontext.Admin.Status.activepanel','⭕️ در این بخش می توانید پنل را برای فروش خاموش یا روشن کنید'),
('jsontext.Admin.Status.activepanelStatusOff','❌ پنل خاموش گردید'),
('jsontext.Admin.Status.activepaneltatuson','✅ پنل روشن گردید'),
('jsontext.Admin.Status.affiliates','📌 در این بخش می توانید قابلیت زیر مجموعه گیری در ربات را خاموش یا روشن کنید'),
('jsontext.Admin.Status.affiliatesStatusOff','قابلیت زیرمجموعه گیری غیرفعال شد'),
('jsontext.Admin.Status.affiliatesStatuson','قابلیت زیر مجموعه روشن شد'),
('jsontext.Admin.Status.Authenticationiran','🇮🇷 تایید شماره ایرانی'),
('jsontext.Admin.Status.Authenticationphone','☎️  احراز هویت شماره تماس'),
('jsontext.Admin.Status.autoconfirmcard','وضعیت تایید خودکار رسید کارت به کارت'),
('jsontext.Admin.Status.BotStatusOff','❌ ربات خاموش گردید '),
('jsontext.Admin.Status.BotStatuson','🤖 ربات روشن گردید'),
('jsontext.Admin.Status.BotTitle','📌  در این بخش می توانید مشخص کنید که قابلیت های زیر فعال باشند یا خیر.'),
('jsontext.Admin.Status.btn','📊 آمار ربات'),
('jsontext.Admin.Status.cardStatusOff','⭕ وضعیت درگاه آفلاین خاموش گردید'),
('jsontext.Admin.Status.cardStatusOffautoconfirmcard','وضعیت تایید خودکار خاموش شد'),
('jsontext.Admin.Status.cardStatusOffpv','⭕ وضعیت درگاه  آفلاین در پیوی خاموش گردید'),
('jsontext.Admin.Status.cardStatuson','وضعیت درگاه آفلاین روشن گردید'),
('jsontext.Admin.Status.cardStatusonautoconfirmcard','وضعیت تایید خودکار روشن شد'),
('jsontext.Admin.Status.cardStatusonpv','وضعیت درگاه آفلاین در پیوی روشن گردید'),
('jsontext.Admin.Status.cardTitle','در این بخش می توانید درگاه آفلاین را خاموش یا روشن کنید'),
('jsontext.Admin.Status.cardTitlepv','در این بخش می توانید قابلیت کارت به کارت را غیرفعال کرده و فرآیند کارت به کارت را  از پیوی انجام دهید'),
('jsontext.Admin.Status.commission','وضعیت فعال بودن قابلیت پورسانت خرید زیرمجموعه'),
('jsontext.Admin.Status.commissionStatusOff','قابلیت پورسانت غیرفعال شد'),
('jsontext.Admin.Status.commissionStatuson','قابلیت پورسانت فعال شد'),
('jsontext.Admin.Status.configStatusOff','⭕️ ارسال کانفیگ دستی غیرفعال گردید. از این پس کاربر پس از خرید کانفیگ دستی دریافت نخواهد کرد.'),
('jsontext.Admin.Status.configStatuson','ارسال کانفیگ بعد از خرید فعال شد از این پس کاربران کانفیگ دستی هم دریافت خواهند کرد'),
('jsontext.Admin.Status.configTitle','در این قسمت می توانید تعیین کنید که بعد از خرید کاربر کانفیگ های دستی دریافت کند یا خیر'),
('jsontext.Admin.Status.customvolume','❤️ وضعیت حجم دلخواه'),
('jsontext.Admin.Status.digiStatusOff','⭕ درگاه  خاموش گردید'),
('jsontext.Admin.Status.digiStatuson','درگاه  روشن گردید'),
('jsontext.Admin.Status.digitalStatusOff','⭕ درگاه  خاموش گردید'),
('jsontext.Admin.Status.digitalStatuson','درگاه  روشن گردید'),
('jsontext.Admin.Status.digitalTitle','در این بخش می توانید درگاه رمز ارز آفلاین را فعال یا غیرفعال کنید'),
('jsontext.Admin.Status.digiTitle','در این بخش می توانید درگاه دیجی سوآپ را فعال یا غیرفعال کنید'),
('jsontext.Admin.Status.Discountaffiliates','وضعیت فعال بودن قابلیت هدیه'),
('jsontext.Admin.Status.DiscountaffiliatesStatusOff','قابلیت هدیه غیرفعال شد'),
('jsontext.Admin.Status.DiscountaffiliatesStatuson','قابلیت هدیه فعال شد'),
('jsontext.Admin.Status.flow','وضعیت فعال بودن قابلیت flow'),
('jsontext.Admin.Status.flowStatusOff','flow غیرفعال شد'),
('jsontext.Admin.Status.flowStatuson','flow روشن شد'),
('jsontext.Admin.Status.HelpStatusOff','❌ آموزش غیرفعال است'),
('jsontext.Admin.Status.HelpStatuson','📚 بخش آموزش روشن گردید'),
('jsontext.Admin.Status.HelpTitle','وضعیت بخش آموزش'),
('jsontext.Admin.Status.inlinebtns','🛡 حالت شیشه‌ای بخش کاربر'),
('jsontext.Admin.Status.nowpaymentsStatusOff','⭕ وضعیت درگاه  خاموش گردید'),
('jsontext.Admin.Status.nowpaymentsStatuson','وضعیت درگاه  روشن گردید'),
('jsontext.Admin.Status.nowpaymentsTitle','در این بخش می توانید درگاه نیوپیمنت  را فعال یا غیرفعال کنید'),
('jsontext.Admin.Status.paydirect','🎯  وضعیت خرید مستقیم'),
('jsontext.Admin.Status.PhoneIranStatusOff','❌ احراز هویت شماره از کاربران با تمام شماره ها از این پس امکان پذیر می باشد.'),
('jsontext.Admin.Status.PhoneIranStatuson','🇮🇷 احراز هویت شماره تماس فقط مخصوص شماره های ایرانی فعال گردید '),
('jsontext.Admin.Status.PhoneIranTitle','در این قسمت میتوانید تعیین کنید در زمان احراز هویت شماره تلفن از کاربر فقط شماره ایرانی گرفته شود یا  تمامی شماره ها'),
('jsontext.Admin.Status.phoneStatusOff','❌ احرازهویت شماره تماس غیرفعال گردید'),
('jsontext.Admin.Status.phoneStatuson','🥳 احرازهویت شماره تماس فعال گردید. از این پس هرکاربری بخواهد از خدمات ربات استفاده کند باید شماره تماس خود را ارسال کند.'),
('jsontext.Admin.Status.phoneTitle','📞 وضعیت احراز هویت شماره تماس'),
('jsontext.Admin.Status.rollStatusOff','❌ قانون غیرفعال گردید '),
('jsontext.Admin.Status.rollStatuson','♨️ قانون فعال گردید. از این پس اگر کاربری قوانین را تایید نکرده باشد نمی تواند از امکانات ربات استفاده نماید'),
('jsontext.Admin.Status.rollTitle','وضعیت قانون'),
('jsontext.Admin.Status.statuscategorytime','⏱ دسته بندی زمان'),
('jsontext.Admin.Status.statushelpbot','💡  بخش آموزش'),
('jsontext.Admin.Status.statusnotifnewuser','👤 اعلان کاربر جدید'),
('jsontext.Admin.Status.statusoff','❌ خاموش'),
('jsontext.Admin.Status.statuson','✅ روشن'),
('jsontext.Admin.Status.statusshowagent','👨‍💻  درخواست نمایندگی'),
('jsontext.Admin.Status.statussubject','وضعیت'),
('jsontext.Admin.Status.statusterfhh','💵 تعرفه اشتراک ها'),
('jsontext.Admin.Status.statustimeextra','⏳  زمان اضافه'),
('jsontext.Admin.Status.statususernamebtn','👤 دکمه نام کاربری'),
('jsontext.Admin.Status.statususertest','🔑 اکانت تست'),
('jsontext.Admin.Status.statusvolumeextra','🔋 وضعیت حجم اضافه'),
('jsontext.Admin.Status.stautsbot','📡 وضعیت ربات'),
('jsontext.Admin.Status.stautsrolee','♨️ قوانین'),
('jsontext.Admin.Status.subject','عنوان'),
('jsontext.Admin.Status.subStatusOff','⭕️ ارسال لینک اشتراک غیرفعال گردید. از این پس کاربر پس از خرید لینک سابسکرایب دریافت نخواهد کرد.'),
('jsontext.Admin.Status.subStatuson','لینک سابسکرایب فعال گردید. از این پس کاربر پس خرید لینک سابسکرایب دریافت خواهد کرد'),
('jsontext.Admin.Status.subTitle','در این قسمت می توانید تنظیم کنید که کاربر بعد از خرید لینک سابسکرایبشن دریافت کند یا نه'),
('jsontext.Admin.Status.TestAccount','⭕️ در این بخش می توانید تنظیم کنید که کاربر اکانت تست از این لوکیشن دریافت کند یا خیر'),
('jsontext.Admin.Status.TestAccountStatusOff','دریافت اکانت تست برای این پنل خاموش گردید'),
('jsontext.Admin.Status.TestAccountStatuson','دریافت اکانت تست برای این پنل روشن گردید'),
('jsontext.Admin.Status.zarinpalStatuson','درگاه  روشن گردید'),
('jsontext.Admin.Status.zarinpalTitle','در این بخش می توانید درگاه سواپ ولت را فعال یا غیرفعال کنید'),
('jsontext.Admin.Status.zarrinpalStatusOff','⭕ درگاه  خاموش گردید'),
('jsontext.Admin.textpaneladmin','👨‍💼 پنل مدیریت'),
('jsontext.Admin.TextPanelAdminLogin',''),
('jsontext.Admin.transfor.confirm','✅ در صورت تایید دکمه زیر را کلیک کنید تا انتقال شما با موفقیت انجام شود.'),
('jsontext.Admin.transfor.confirmed','✅ انتقال سرویس با موفقیت انجام شد.'),
('jsontext.Admin.transfor.discription','🛂 جهت انتقال این اشتراک به دیگر کاربران ، باید شناسه کاربری اکانت مقصد را داشته باشید .\n\n‼️ نکات انتقال :\n1 -جهت دریافت شناسه کاربری به دکمه ی کیف پول مراجعه کنید  \n2 - بعد از انتقال اشتراک به کاربر مقصد ، اشتراک از پنل شما حذف خواهد شد .\n\n🆕 شناسه کاربری اکانت مقصد را وارد کنید :'),
('jsontext.Admin.transfor.notsendserviceyou','❌ امکان انتقال سرویس به خود وجود ندارد.'),
('jsontext.Admin.transfor.notusertrns','❌ کاربری با این شناسه یافت نشد.'),
('jsontext.Admin.transfor.title','🚚 انتقال سرویس به کاربر دیگر'),
('jsontext.Admin.transfor.transfornotvalid','❌ امکان انتقال سرویس تست به کاربر دیگری وجود ندارد.'),
('jsontext.Admin.update','✅ ربات شما اپدیت گردید.'),
('jsontext.Admin.Usertest.TimeUpdated','✅ زمان سرویس تست بروزرسانی شد'),
('jsontext.Admin.Usertest.VolumeUpdated','✅ حجم سرویس تست بروزرسانی شد'),
('jsontext.users.affiliates.affiliateedago','❌ شما قبلا زیرمجموعه کاربری دیگر بوده اید و امکان زیرمجموعه شدن مجدد وجود ندارد'),
('jsontext.users.affiliates.affiliateinfo','🤔 زیرمجموعه گیری به چه صورت است ؟\n\n👨🏻‍💻 ما برای شما محیطی فراهم کرده‌ایم تا بتوانید بدون پرداخت حتی 1 ریال به ما، موجودی کیف پول خودتان را در ربات افزایش دهید و از خدمات ربات استفاده نمایید.\n\n👥 شما میتوانید با دعوت دوستان و آشنایان خود به ربات ما از طریق لینک اختصاصی خود کسب درآمد کنید و حتی با هر خرید زیرمجموعه‌ها به شما پورسانت داده خواهد شد.\n\n👤 شما می‌توانید با استفاده از بنر بالا برای خود زیرمجموعه جمع کنید.\n\n💵 مبلغ هدیه به ازای هر عضویت : %s تومان\n💴 میزان پورسانت از خرید زیرمجموعه : %s%%\n\n📊 آمار دعوت شما\n• افراد وارد شده با لینک: %s\n• تعداد خرید ها: %s \n • مبلغ خرید : %s تومان'),
('jsontext.users.affiliates.affiliatesidyou','❌امکان زیرمجموعه شدن با این شناسه کاربری وجود ندارد.'),
('jsontext.users.affiliates.affiliatesyou','❌ شما زیرمجموعه کاربر %s هستید و نمی توانید زیر مجموعه کاربری دیگه ای باشید'),
('jsontext.users.affiliates.banner','⭕️ بنر زیرمجموعه گیری خود را ارسال کنید \n\n❌ بنر باید حتما همراه با عکس باشد'),
('jsontext.users.affiliates.changedpercentage','✅ درصد واریز به کاربر با موفقیت تنظیم شد'),
('jsontext.users.affiliates.changedpriceDiscount','✅ مبلغ زیرمجموعه گیری با موفقیت ثبت شد'),
('jsontext.users.affiliates.insertbanner','✅ بنر شما با موفقیت ثبت گردید.'),
('jsontext.users.affiliates.invalidaffiliates','❌ شما نمی توانید زیر مجموعه خودتان باشید'),
('jsontext.users.affiliates.invalidbanner','❌ بنر ارسال شده نامعتبر است ( بنر حتما باید با عکس ارسال شود)'),
('jsontext.users.affiliates.offaffiliates','❌ بخش زیرمجموعه گیری خاموش می باشد'),
('jsontext.users.affiliates.priceDiscount','📌 مبلغی که می‌خواهید که کاربر با هر زیرمجموعه جدید دریافت کند را وارد کنید'),
('jsontext.users.affiliates.setpercentage','📌 درصدی که می‌خواهید بعد خرید  به کاربر واریز شود  را ارسال کنید'),
('jsontext.users.agenttext.acceptrequest','✅ تایید درخواست'),
('jsontext.users.agenttext.agent-request','📣 یک کاربر درخواست نمایندگی ثبت کرده لطفا اطلاعات را بررسی و وضعیت را مشخص کنید.\n\nآیدی عددی : <code>%s</code>\nنام کاربری : @%s\nنام اکانت: %s\nتوضیحات : %s'),
('jsontext.users.agenttext.customnameusername','👤 نام دلخواه'),
('jsontext.users.agenttext.endrequest','✅ درخواست شما ثبت گردید. پس از بررسی نتیجه اعلام خواهد شد.'),
('jsontext.users.agenttext.insufficientbalanceagent','❌ موجودی شما برای درخواست نمایندگی کافی نمی باشد ابتدا حساب کاربری خود را شارژ سپس درخواست را ارسال نمایید\n\n💸 هزینه دریافت نمایندگی  :‌%s تومان'),
('jsontext.users.agenttext.isagent','❌ شما درحال حاضر نماینده هستید امکان درخواست نمایندگی وجود ندارد.'),
('jsontext.users.agenttext.rejectrequest','❌ رد درخواست'),
('jsontext.users.agenttext.requestreport','❌ شما یک درخواست ثبت شده دارید امکان درخواست مجدد وجود ندارد.'),
('jsontext.users.app.appempty','❌ برنامه ای برای دانلود وجود ندارد.'),
('jsontext.users.app.selectapp','📌  جهت دانلود یک گزینه را انتخاب کنید'),
('jsontext.users.back','به صفحه اصلی بازگشتید!'),
('jsontext.users.backbtn','🏠 بازگشت به منوی اصلی'),
('jsontext.users.backmenu','🏠 بازگشت به منوی قبل'),
('jsontext.users.Balance.addbalamceuser','⭕️ اضافه کردن دستی موجودی'),
('jsontext.users.Balance.blockedfake','⭕️ بلاک کردن کاربر'),
('jsontext.users.Balance.changeto','❌ خطا \n    کمترین مبلغ برای  پرداخت در این درگاه 2 ترون می باشد'),
('jsontext.users.Balance.Confirmpay','✅ کاربر گرامی پرداخت شما با موفقیت انجام شد و مبلع پرداختی به موجودی شما اضافه گردید'),
('jsontext.users.Balance.Confirmpayadmin','⭕️ پرداخت از قبل تایید شده است'),
('jsontext.users.Balance.Confirmpaying','✅ تایید پرداخت'),
('jsontext.users.Balance.errorLinkPayment','❌ خطایی در ساخت لینک پرداخت رخ داده است برای رفع  با پشتیبانی در ارتباط باشید.'),
('jsontext.users.Balance.errorprice','❌ خطا \n💬 لطفا فقط عدد وارد کنید'),
('jsontext.users.Balance.expired','زمان لینک پرداخت منقضی شده و قابل بررسی نیست'),
('jsontext.users.Balance.Failed','⭕️ پرداخت شما تایید نگردیده است'),
('jsontext.users.Balance.finished','پزداخت شما با موفقیت تایید شد'),
('jsontext.users.Balance.insufficientbalance','❌ موجودی شما برای خرید سرویس کافی نمی باشد.\n💸 برای افزایش موجودی مبلغ را به تومان وارد کنید:\n✅ حداقل مبلغ %s تومان، حداکثر مبلغ %s تومان می باشد'),
('jsontext.users.Balance.Invalid-receipt','رسید نامعتبر است رسید باید فقط عکس باشد'),
('jsontext.users.Balance.linkpayments','درحال ساخت لینک پرداخت...'),
('jsontext.users.Balance.maxpurchasereached','❌ شما به حداکثر سقف خرید خود رسیده اید ابتدا حساب خود را شارژ نمایید سپس سرویس جدید تهیه یا سرویس را تمدید کنید'),
('jsontext.users.Balance.nowpayments','❌ خطا \n    کمترین مبلغ برای  پرداخت در این درگاه 1 دلار می باشد.'),
('jsontext.users.Balance.payments','پرداخت'),
('jsontext.users.Balance.receiptimage','🖼 تصویر رسید ارسالی'),
('jsontext.users.Balance.refunded','مبلغ به کیف پول شما بازگشته است'),
('jsontext.users.Balance.reject_pay','❌ رد پرداخت'),
('jsontext.users.Balance.selectPatment','💵 روش پرداخت خود را انتخاب نمایید'),
('jsontext.users.Balance.Send-receipt','🚀 رسید پرداخت  شما ارسال شد پس از تایید توسط مدیریت مبلغ به کیف پول شما واریز خواهد شد'),
('jsontext.users.Balance.Send-receiptadnsendconfig','🚀 رسید شما ارسال و پس از بررسی اطلاعات سرویس برای شما ارسال خواهد شد'),
('jsontext.users.Balance.sending','پرداخت دریافت شده و درحال بررسی می باشد لطفا منتظر بمانید'),
('jsontext.users.Balance.waiting','در انتظار تایید پرداخت'),
('jsontext.users.Balance.zarinpal','❌ خطا \n    کمترین مبلغ برای  پرداخت در این درگاه 5000 تومان می باشد.'),
('jsontext.users.block.descriptions','🚫 شما از طرف مدیریت بلاک شده اید.\n\n✍️ دلیل مسدودی:  %s'),
('jsontext.users.changelink.btntitle','⚙️ تغییر لینک'),
('jsontext.users.changelink.confirm','تغییر لینک اتصال'),
('jsontext.users.changelink.confirmed','✅ لینک اتصال شما بروزرسانی و کانفیگ قبلی قطع گردید برای دریافت کانفیگ جدید منوی تنظمیات سرویس مراجعه کرده و کانفیگ جدید را تهیه کنید.'),
('jsontext.users.changelink.warnchange','⚠️ در صورت بروزرسانی لینک اشتراک کانفیگ ها قبلی  سرویس شما قطع خواهد شد برای تایید دکمه زیر را کلیک کنید'),
('jsontext.users.channel.confirmed','عضویت شما با موفقیت تایید گردید با تشکر از شما❤️'),
('jsontext.users.channel.confirmjoin','✅ بررسی عضویت'),
('jsontext.users.channel.left_channel','❌ شما از کانال ما خارج شدید و از اخبار , اپدیت ها با خبر نمیشوید بهتر است مجدد عضو کانال شوید'),
('jsontext.users.channel.link','تنظیم نشده'),
('jsontext.users.channel.notconfirmed','❌ هنوز عضو کانال نشده اید.️'),
('jsontext.users.channel.text_join','🔗 عضویت در کانال'),
('jsontext.users.customsellvolume.title','⚙️ سرویس دلخواه'),
('jsontext.users.customusername','نام کاربری دلخواه'),
('jsontext.users.customvolume.savedtime','✅ زمان با موفقیت تنظیم شد'),
('jsontext.users.customvolume.SetPrice','⭕️ قیمتی که می‌خواهید برای هرگیگ حجم دلخواه تعیین کنید را ارسال کنید.'),
('jsontext.users.customvolume.setpricetime','📌 قیمت هر روز اضافه که میخواهید تنظیم شود را ارسال کنید.'),
('jsontext.users.customvolume.time','📌 زمانی که می‌خواهید برای سرویس های حجم دلخواه در نظر بگیرید را ارسال کنید\n⚠️ زمان بر اساس روز است'),
('jsontext.users.disable','غیرفعال'),
('jsontext.users.Discount.discountapplied','تبریک 🎉\n📌 خرید شما شامل %s درصد تخفیف شده است'),
('jsontext.users.Discount.erorrlimit','❌ محدودیت استفاده از این کد تخفیف به پایان رسیده است'),
('jsontext.users.Discount.erorrlimitdiscount','❌ محدودیت استفاده از این کد هدیه به پایان رسیده است'),
('jsontext.users.Discount.firstdiscount','❌ این کد تخفیف مخصوص خرید اول است.'),
('jsontext.users.Discount.getcode','💝 برای دریافت موجودی کد هدیه خود را ارسال نمایید'),
('jsontext.users.Discount.getcodesell','🧑‍💻 کد تخفیف خود را ارسال کنید'),
('jsontext.users.Discount.gift-deposit','🎁 کاربر عزیز مبلغ %s تومان به عنوان هدیه واریز به حساب شما واریز گردید.'),
('jsontext.users.Discount.giftcodeonce','📌 این کد تنها یکبار قابل استفاده است.'),
('jsontext.users.Discount.giftcodesuccess','کد هدیه با موفقیت ثبت شد و به موجودی شما مبلغ %s تومان اضافه گردید. 🥳'),
('jsontext.users.Discount.giftcodeused','⭕️ یک کاربر با نام کاربری @%s و آیدی عددی %s از کد هدیه %s استفاده کرد.'),
('jsontext.users.Discount.notcode','❌ کد نامعتبر است'),
('jsontext.users.erroroccurred','❌ خطایی رخ داده است مراحل را از اول انجام دهید'),
('jsontext.users.extend.confirm','تایید تمدید'),
('jsontext.users.extend.discount','🎁 ثبت کد تخفیف'),
('jsontext.users.extend.emptyServiceforExtend','❌ شما هیچ سرویسی برای تمدید ندارید.'),
('jsontext.users.extend.error','🚫 متأسفانه یک مشکل  به وجود آمده است. لطفاً با پشتیبانی تماس بگیرید تا این مشکل رفع شود.'),
('jsontext.users.extend.renewalerror','❌ خطایی در تمدید رخ داده است لطفا مراحل تمدید خود را مجددا انجام دهید'),
('jsontext.users.extend.renewalinvoice','📜 فاکتور تمدید شما برای نام کاربری %s ایجاد شد.\n\n🛍 نام محصول : %s\n💸 مبلغ تمدید : %s\n⏱ مدت زمان تمدید : %s روز\n🔋 حجم تمدید : %s گیگ\n✍️ توضیحات : %s\n💸 موجودی کیف پول : %s\n\n✅ برای تایید و تمدید سرویس روی دکمه زیر کلیک کنید'),
('jsontext.users.extend.selectOrderDirect','📌 سرویس خود را جهت تمدید انتخاب نمایید.'),
('jsontext.users.extend.selectservice',' 🛍 محصول خود را برای تمدید انتخاب نمایید\n🖥 پنل: {panel}'),
('jsontext.users.extend.thanks','🙏 با تشکر از تمدید سرویس خود.\n\n✅ تمدید شما با موفقیت انجام شد.\n⬅️ برای بازگشت به لیست سرویس‌های خود یا مشاهده اطلاعات، روی دکمه‌های زیر کلیک کنید.'),
('jsontext.users.extend.title','💊 تمدید سرویس'),
('jsontext.users.extend.titleBtn','♻️ تمدید سرویس'),
('jsontext.users.Extra_time.extratimecheck','تایید و دریافت زمان اضافه'),
('jsontext.users.Extra_time.title','⏳ خرید زمان اضافه'),
('jsontext.users.Extra_volume.ChangedPrice','✅ مبلغ با موفقیت ذخیره گردید.'),
('jsontext.users.Extra_volume.enterextravolume','🔋 مقدار حجم اضافه مورد نظر را وارد کنید (برحسب گیگابایت) :\n\n📌 تعرفه هر گیگ : %s تومان'),
('jsontext.users.Extra_volume.extracheck','تایید و دریافت حجم اضافه'),
('jsontext.users.Extra_volume.extravolumeinvoice','📇 فاکتور خرید حجم اضافه برای شما ایجاد شد.\n\n💰 قیمت هر گیگابایت حجم اضافه : %s تومان\n📝 مبلغ فاکتور شما : %s تومان\n📥 حجم اضافه درخواستی : %s گیگابایت\n\n✅ جهت پرداخت و اضافه شدن حجم، روی دکمه زیر کلیک کنید.'),
('jsontext.users.Extra_volume.gettypeextra','📌 قیمت برای چه نوع کاربری تنظیم شود؟\nنوع کاربران : \nf = کاربر عادی\nn = نماینده عادی\nn2  = نماینده با قابلیت های بیشتر'),
('jsontext.users.Extra_volume.invalidprice','🚫 حداقل حجم 1 گیگابایت می باشد'),
('jsontext.users.Extra_volume.sellextra','➕ خرید حجم اضافه'),
('jsontext.users.Extra_volume.SetPrice','⭕️ قیمتی که می‌خواهید برای هرگیگ حجم اضافه تعیین کنید را ارسال کنید.'),
('jsontext.users.Extra_volume.setpricerxtratime','قیمتی که مخیواهید  برای هر روز زمان اضافه تعیین کنید را ارسال کنید'),
('jsontext.users.help.btninlinebuy','📚 مشاهده آموزش استفاده '),
('jsontext.users.help.disablehelp','کاربر گرامی بخش آموزش درحال حاضر غیرفعال است. 😔'),
('jsontext.users.invalidusername','❌نام کاربری نامعتبر است\n🔄 مجددا نام کاربری خود  را ارسال کنید'),
('jsontext.users.listusers','📌 یکی از روش های زیر را برای نمایش کاربران ارسال کنید.'),
('jsontext.users.Major.invalidcount','❌ حداقل تعداد خرید سرویس 1 عدد و حداکثر 15 عدد می باشد'),
('jsontext.users.Major.title','📌 تعداد سرویسی که  می‌خواهید خریداری کنید را ارسال کنید \n⚠️ حداقل تعداد 1 عدد و حداکثر 15 عدد می باشد'),
('jsontext.users.note.changednote','✅ یادداشت با موفقیت تغییر کرد.'),
('jsontext.users.note.ErrorLongNote','❌ حداکثر محدودیت یادداشت جدید ۱۵۰ کاراکتر می باشد.'),
('jsontext.users.note.SendNote','📝 یادداشت جدید خود را ارسال نمایید ( حداکثر ۱۵۰ کاراکتر می توانید ارسال نمایید.)'),
('jsontext.users.number.active','✅ شماره موبایل شما با موفقیت تایید شد'),
('jsontext.users.number.Confirming','📞 لطفا شماره موبایل خود را برای احراز هویت از طریق دکمه زیر ارسال نمایید'),
('jsontext.users.number.erroriran','⭕️ شماره موبایل نامعتبر است. فقط شماره های ایرانی مورد قبول می باشد'),
('jsontext.users.number.false','❌ شماره تلفن صحبح نیست شماره تلفن را از دکمه زیر  ارسال نمایید.'),
('jsontext.users.number.Warning','⚠️ خطا در ذخیره سازی شماره تلفن، شماره باید حتما برای همین اکانت باشد'),
('jsontext.users.page.next','بعدی'),
('jsontext.users.page.notusernameme','🔎 نام کاربری من در لیست نیست'),
('jsontext.users.page.previous','قبلی'),
('jsontext.users.pricearze.tether-price','قیمت تتر درحال حاضر :  %s تومان'),
('jsontext.users.pricearze.tron-price','قیمت ترون درحال حاضر :  %s تومان'),
('jsontext.users.qrcode.configqrcdoeservice','📷 کیوآرکد کانفیگ'),
('jsontext.users.qrcode.sendqrcodeconfig','کیوآرکد کانفیگ های شما 👇'),
('jsontext.users.Rules','✅ قوانین تایید شد از الان می توانید از خدمات ربات استفاده نمایید.'),
('jsontext.users.search.title','🔎 جستجو سریع'),
('jsontext.users.search.usernamgeget','📌 نام کاربری خود را ارسال نمایید'),
('jsontext.users.selectoption','یک گزینه را انتخاب کنید'),
('jsontext.users.selectusername','يک نام کاربري دلخواه ارسال کنيد\n⚠️ نام کاربری باید بدون کاراکترهای اضافه مانند @ ، فاصله ، خط تیره باشد. \n⚠️ نام کاربری باید انگلیسی باشد.\n✅ نام کاربری های صحیح  : ali12  | mahdi  | ws1_ksdf\n❌  نام کاربری های نادرست :   ali_ |  tele@  |  _mahdi | محسن'),
('jsontext.users.sell.deactivepanel','❌ بخش فروش درحال حاضر غیرفعال می باشد'),
('jsontext.users.sell.error-product','❌ محصول انتخابی وجود ندارد'),
('jsontext.users.sell.ErrorConfig','❌ خطایی در ساخت اشتراک رخ داده است برای رفع مشکل با پشتیبانی در ارتباط باشد.'),
('jsontext.users.sell.grid_header_name','📦 نام سرویس'),
('jsontext.users.sell.grid_header_price','💵 قیمت'),
('jsontext.users.sell.grid_header_time','⏳ زمان'),
('jsontext.users.sell.None-credit','📝 موجودی حساب شما کافی نمی باشد یک روش پرداخت از لیست پایین انتخاب نمایید'),
('jsontext.users.sell.notestep','📌 یک یادداشت برای کانفیگ خود بنویسید.\n⚠️ این نام برای جستجو سریع تر در مدیریت سرویس ها می باشد\n🪪(مثال: علی ، احمد ، عمو ، مشتری شهرستان و...)'),
('jsontext.users.sell.selectpayment','📌 یک روش پرداخت از لیست بالا انتخاب نمایید'),
('jsontext.users.sell.service_not_available','⛔️شما هیچ سرویس فعالی ندارید'),
('jsontext.users.sell.service_sell','🛍 اشتراک های خریداری شده توسط شما\n\n⚠️برای مشاهده اطلاعات و مدیریت روی نام کاربری کلیک کنید\n\n⭕️ همچنین برای پیدا کردن سریع سرویس خود و مدیریت آن می توانید از دکمه \"🔎 جستجو سریع\" استفاده کنید'),
('jsontext.users.sell.Service-select','🛍️ لطفاً سرویسی که می‌خواهید خریداری کنید را انتخاب کنید!\n📂 دسته‌بندی: {category} | 🖥 پنل: {panel}'),
('jsontext.users.sell.Service-select-first','🛍️ لطفاً سرویسی که می‌خواهید خریداری کنید را انتخاب کنید!\n📂 دسته‌بندی: {category} | 🖥 پنل: {panel}'),
('jsontext.users.sell.Service-select-first-no-category','🛍️ لطفاً سرویسی که می‌خواهید خریداری کنید را انتخاب کنید!\n🖥 پنل: {panel}'),
('jsontext.users.sell.Service-select-no-category','🛍️ لطفاً سرویسی که می‌خواهید خریداری کنید را انتخاب کنید!\n🖥 پنل: {panel}'),
('jsontext.users.SendMessage','📩 ارسال پیام به کاربر'),
('jsontext.users.Service.Location','📌 موقعیت سرویس را انتخاب نمایید.'),
('jsontext.users.spam.spamed','ارسال پیام زیاد در ربات'),
('jsontext.users.spam.spamedmessage','📌 کاربر گرامی اکانت شما بدلیل اسپم در ربات مسدود گردید.'),
('jsontext.users.spam.spamedreport','کاربر با ایدی عددی %s بدلیل اسپم در ربات بلاک گردید'),
('jsontext.users.stateus.accecptreqests','✅ با موفقیت ثبت گردید'),
('jsontext.users.stateus.active','✅ فعال'),
('jsontext.users.stateus.activedconfig','✅ سرویس شما با موفقیت فعال گردید'),
('jsontext.users.stateus.backinfo','↪️ بازگشت'),
('jsontext.users.stateus.backlist','🏠 بازگشت به لیست سرویس ها'),
('jsontext.users.stateus.backservice','🏠 بازگشت به مشخصات سرویس'),
('jsontext.users.stateus.config','🔰 دریافت کانفیگ'),
('jsontext.users.stateus.day',' روز '),
('jsontext.users.stateus.daysleft','زمان باقی مانده سرویس:'),
('jsontext.users.stateus.deleteFromListBtn','حذف از لیست'),
('jsontext.users.stateus.deleteSuggestion','🗑 درصورت تمایل می توانید این اکانت را از لیست سرویس ها حذف کنید'),
('jsontext.users.stateus.descriptions_removeservice','📌 با کلیک بر روی دکمه \"✅ درخواست حذف سرویس را دارم\"، درخواست حذف سرویس شما به مدیریت ارسال خواهد شد و پس از بررسی، سرویس شما کنسل خواهد شد.\n\n❌ در صورت تأیید مدیریت، مبلغ مصرفی باقی‌مانده به کیف پول شما واریز خواهد شد.\n\nمتشکریم که از خدمات ما استفاده می‌کنید.'),
('jsontext.users.stateus.disabled','❌ غیرفعال'),
('jsontext.users.stateus.disabledconfig','❌ سرویس شما با موفقیت غیرفعال گردید.'),
('jsontext.users.stateus.error','❌خطایی رخ داده است'),
('jsontext.users.stateus.errorexits','❌ درخواست ثبت شده برای این نام کاربری وجود دارد  و امکان ثبت درخواست جدید وجود ندارد'),
('jsontext.users.stateus.errorusertest','❌ امکان بازگشت وجه برای اکانت تست وجود ندارد.'),
('jsontext.users.stateus.exitsrequsts','❌ شما یک درخواست ثبت شده دارید منتظر بررسی درخواست ثبت شده باشید بعد از بررسی می توانید درخواست حذف خود را ثبت کنید'),
('jsontext.users.stateus.expirationDate','زمان پایان:'),
('jsontext.users.stateus.expired','🔚 پایان زمان سرویس'),
('jsontext.users.stateus.getlinksub','🔗  دریافت لینک اشتراک'),
('jsontext.users.stateus.hour',' ساعت '),
('jsontext.users.stateus.info','📊 اطلاعات سرویس:'),
('jsontext.users.stateus.Invalidusername','❌ نام کاربری نامعتبر است.\n🔄 مجددا نام کاربری خود را ارسال کنید'),
('jsontext.users.stateus.LastTraffic','حجم کل سرویس :'),
('jsontext.users.stateus.limited','🚫 پایان حجم'),
('jsontext.users.stateus.linksub','🔗 لینک اشتراک'),
('jsontext.users.stateus.min','دقیقه'),
('jsontext.users.stateus.month',' ماه '),
('jsontext.users.stateus.notchanged','❌ امکان تغییر وضعیت سرویس وجود ندارد.'),
('jsontext.users.stateus.Notconsumed','مصرف نشده'),
('jsontext.users.stateus.notUsernameget','نام کاربری وجود ندارد'),
('jsontext.users.stateus.on_hold','❌ متصل نشده'),
('jsontext.users.stateus.panelNotConnected','❌ سامانه استعلام  سرویس مورد نظر درحال حاضر دردسترس نیست ساعتی دیگر امتحان کنید'),
('jsontext.users.stateus.PendingFirstConnection','⏳ در انتظار اولین اتصال'),
('jsontext.users.stateus.RemainingVolume','حجم باقی مانده سرویس :'),
('jsontext.users.stateus.removeservice','❌ بازگشت وجه'),
('jsontext.users.stateus.requestadmin','📌 درخواست رد کردن حذف با موفقیت ثبت شد دلیل عدم تایید را ارسال کنید'),
('jsontext.users.stateus.sendrequestsremove','✅ درخواست شما ارسال گردید پس از بررسی مدیریت نتیجه به شما اطلاع رسانی خواهد شد'),
('jsontext.users.stateus.SendUsername','📌 نام کاربری  یا لینک اشتراک خود را ارسال نمایید'),
('jsontext.users.stateus.stateus','وضعیت:'),
('jsontext.users.stateus.statusdisable','❌ سرویس غیرفعال می باشد امکان مشاهده اطلاعات وجود ندارد'),
('jsontext.users.stateus.Unknown','❌ نامشخص'),
('jsontext.users.stateus.Unlimited','نامحدود'),
('jsontext.users.stateus.usedTrafficGb','حجم مصرف شده سرویس:'),
('jsontext.users.stateus.username','نام کاربری : '),
('jsontext.users.stateus.UserNotFound','❌ سرویس موردنظر  در سرور پیدا نشد!'),
('jsontext.users.support.answermessage','پاسخ به پیام'),
('jsontext.users.support.btnsupport','☎️  در دکمه زیر ( سوالات متداول ) سوالات پرتکرار شما آمده است. روی دکمه زیر کلیک کنید در صورت نیافتن سوال خود روی دکمه پشتیبانی کلیک کنید'),
('jsontext.users.support.sendmessageadmin','🚀 پیام شما ارسال شد منتظر پاسخ مدیریت باشید'),
('jsontext.users.support.sendmessageuser','📨 برای ارتباط با پشتیبانی پیام خود را ارسال کنید'),
('jsontext.users.time-Service','⏳ زمان اشتراک'),
('jsontext.users.usertest.errorcreat','❌ خطایی در ساخت اشتراک رخ داده است برای رفع مشکل با پشتیبانی در ارتباط باشد.'),
('jsontext.users.usertest.iduser','آیدی عددی کاربر'),
('jsontext.users.usertest.limitwarning','⚠️ محدودیت ساخت اشتراک تست شما به پایان رسید.'),
('jsontext.users.usertest.namepanel','نام پنل'),
('jsontext.users.usertest.phonenumber','شماره تلفن کاربر'),
('jsontext.users.Volume-Service','🌐 حجم سرویس'),
('jsontext.users.wheel_luck.already-participated','❌ شما امروز شرکت کردید فردا مجددا  شانس خود را امتحان کنید'),
('jsontext.users.wheel_luck.feature-disabled','❌ این قابلیت در حال حاضر خاموش می باشد'),
('jsontext.users.wheel_luck.notWinner','🥲متاسفانه شما برنده نشدید روز دیگر مجددا تست کنید'),
('jsontext.users.wheel_luck.wheel-winner','⭕️ یک کاربر با نام کاربری @%s و آیدی عددی %s برنده گردونه شانس شد'),
('jsontext.users.wheel_luck.winner-congratulations','🤩 تبریک شما برنده شدید . مبلغ %s تومان به حساب کاربری شما اضافه گردید.'),
('miniapp_suggest_1','کاربر گرامی، برای خرید، تمدید و مدیریت سرویس‌های خود لطفاً از مینی‌اپ اختصاصی ربات استفاده کنید.\n\n✨ مزایای استفاده از مینی‌اپ:\n• رابط کاربری مدرن و بسیار ساده\n• سرعت بسیار بالا در خرید و تحویل سرویس\n• مدیریت کامل و لحظه‌ای اکانت‌ها\n• پرداخت امن و آسان\n\n👇 جهت ورود روی دکمه زیر کلیک کنید:'),
('mowpayment','💸 پرداخت با ارز دیجیتال'),
('rialit','💚 ریالیت'),
('tetraminator','💎 تترامیناتور'),
('tetrapay','🔷 تتراپی'),
('text_account_info','\n🗂 اطلاعات حساب کاربری شما :\n\n🪪 شناسه کاربری: <code>{shanase}</code>\n👤 نام: <code>{name}</code>\n👨‍👩‍👦 کد معرف شما : <code>{referral_code}</code>\n📱 شماره تماس :{phone}\n⌚️زمان ثبت نام : {register_date}\n💰 موجودی: {balance} تومان\n🛒 تعداد سرویس های خریداری شده : {order_count} عدد\n📑 تعداد فاکتور های پرداخت شده :  : {payment_count} عدد\n🤝 تعداد زیر مجموعه های شما : {affiliate_count} نفر\n🔖 گروه کاربری : {group}\n\n📆 {date_now} → ⏰ {time_now}\n                    '),
('text_Account_op','🎛 حساب کاربری'),
('text_Add_Balance','💰 افزایش موجودی'),
('text_affiliates','👥 زیر مجموعه گیری'),
('text_bot_off','❌ ربات خاموش است، لطفا دقایقی دیگر مراجعه کنید'),
('text_cart','برای افزایش موجودی، مبلغ <code>{price}</code>  تومان  را به شماره‌ی حساب زیر واریز کنید 👇🏻\n\n        ====================\n        <code>{card_number}</code>\n        {name_card}\n        ====================\n\n❌ این تراکنش به مدت ۳۰ دقیقه (نیم ساعت) اعتبار دارد و پس از آن امکان پرداخت این تراکنش وجود نخواهد داشت.\n‼مبلغ باید همان مبلغی که در بالا ذکر شده واریز نمایید.\n‼️امکان برداشت وجه از کیف پول نیست.\n‼️مسئولیت واریز اشتباهی با شماست.\n🔝بعد از پرداخت  دکمه پرداخت کردم را زده سپس تصویر رسید را ارسال نمایید\n💵بعد از تایید پرداختتون توسط ادمین کیف پول شما شارژ خواهد شد و در صورتی که سفارشی داشته باشین انجام خواهد شد'),
('text_cart_auto','برای تایید فوری لطفا دقیقاً مبلغ زیر واریز شود. در غیر این صورت تایید پرداخت شما ممکن است با تاخیر مواجه شود.⚠️\n            برای افزایش موجودی، مبلغ <code>{price}</code>  ریال  را به شماره‌ی حساب زیر واریز کنید 👇🏻\n\n        ====================\n        <code>{card_number}</code>\n        {name_card}\n        ====================\n\n💰دقیقا مبلغی را که در بالا ذکر شده واریز نمایید تا بصورت آنی تایید شود.\n‼️امکان برداشت وجه از کیف پول نیست.\n🔝لزومی به ارسال رسید نیست، اما در صورتی که بعد از گذشت مدتی واریز شما تایید نشد، عکس رسید خود را ارسال کنید.'),
('text_channel','\n        ⚠️ کاربر گرامی؛ شما عضو چنل ما نیستید\nاز طریق دکمه زیر وارد کانال شده و عضو شوید\nپس از عضویت دکمه بررسی عضویت را کلیک کنید'),
('text_dec_fq','\n 💡 سوالات متداول ⁉️\n\n1️⃣ فیلترشکن شما آیپی ثابته؟ میتونم برای صرافی های ارز دیجیتال استفاده کنم؟\n\n✅ به دلیل وضعیت نت و محدودیت های کشور سرویس ما مناسب ترید نیست و فقط لوکیشن‌ ثابته.\n\n2️⃣ اگه قبل از منقضی شدن اکانت، تمدیدش کنم روزهای باقی مانده می سوزد؟\n\n✅ خیر، روزهای باقیمونده اکانت موقع تمدید حساب میشن و اگه مثلا 5 روز قبل از منقضی شدن اکانت 1 ماهه خودتون اون رو تمدید کنید 5 روز باقیمونده + 30 روز تمدید میشه.\n\n3️⃣ اگه به یک اکانت بیشتر از حد مجاز متصل شیم چه اتفاقی میافته؟\n\n✅ در این صورت حجم سرویس شما زود تمام خواهد شد.\n\n4️⃣ فیلترشکن شما از چه نوعیه؟\n\n✅ فیلترشکن های ما v2ray است و پروتکل‌های مختلفی رو ساپورت میکنیم تا حتی تو دورانی که اینترنت اختلال داره بدون مشکل و افت سرعت بتونید از سرویستون استفاده کنید.\n\n5️⃣ فیلترشکن از کدوم کشور است؟\n\n✅ سرور فیلترشکن ما از کشور  آلمان است\n\n6️⃣ چطور باید از این فیلترشکن استفاده کنم؟\n\n✅ برای آموزش استفاده از برنامه، روی دکمه «📚 آموزش» بزنید.\n\n7️⃣ فیلترشکن وصل نمیشه، چیکار کنم؟\n\n✅ به همراه یک عکس از پیغام خطایی که میگیرید به پشتیبانی مراجعه کنید.\n\n8️⃣ فیلترشکن شما تضمینی هست که همیشه مواقع متصل بشه؟\n\n✅ به دلیل قابل پیش‌بینی نبودن وضعیت نت کشور، امکان دادن تضمین نیست فقط می‌تونیم تضمین کنیم که تمام تلاشمون رو برای ارائه سرویس هر چه بهتر انجام بدیم.\n\n9️⃣ امکان بازگشت وجه دارید؟\n\n✅ امکان بازگشت وجه در صورت حل نشدن مشکل از سمت ما وجود دارد.\n\n💡 در صورتی که جواب سوالتون رو نگرفتید میتونید به «پشتیبانی» مراجعه کنید.'),
('text_dec_Tariff_list','تنظیم نشده است'),
('text_Discount','🎁 کد هدیه'),
('text_extend','♻️ تمدید سرویس'),
('text_fq','❓ سوالات متداول'),
('text_help','📚 آموزش'),
('text_miniapp_button','🚀 Open Mini App'),
('text_pishinvoice','📇 پیش فاکتور شما:\n👤 نام کاربری:  {username}\n🔐 نام سرویس: {name_product}\n📆 مدت اعتبار: {Service_time} روز\n💶 قیمت:  {price} تومان\n👥 حجم اکانت: {Volume} گیگ\n🗒 یادداشت محصول : {note}\n💵 موجودی کیف پول شما : {userBalance}\n\n💰 سفارش شما آماده پرداخت است'),
('text_Purchased_services','🛍 سرویس های من'),
('text_request_agent_dec','📌 توضیحات خود را برای ثبت درخواست نمایندگی ارسال نمایید.'),
('text_roll','\n♨️ قوانین استفاده از خدمات ما\n\n1- به اطلاعیه هایی که داخل کانال گذاشته می شود حتما توجه کنید.\n2- در صورتی که اطلاعیه ای در مورد قطعی در کانال گذاشته نشده به اکانت پشتیبانی پیام دهید\n3- سرویس ها را از طریق پیامک ارسال نکنید برای ارسال پیامک می توانید از طریق ایمیل ارسال کنید.\n    '),
('text_sell','🔐 خرید اشتراک'),
('text_service_detail','🗂 نام سرویس : {product}\n📊وضعیت سرویس : {status}\n🌍 موقعیت سرویس :{location}\n👤 شناسه سرویس : <code>{username}</code>\n\n🔋 ترافیک : {traffic}\n📥 حجم مصرفی : {used}\n💢 حجم باقی مانده : {remaining} ({percent}%)\n\n📅 تاریخ اتمام : {expire_date} ({days_left})'),
('text_star_telegram','💫 Star Telegram'),
('text_start','سلام خوش آمدید'),
('text_support','☎️ پشتیبانی'),
('text_Tariff_list','💵 تعرفه اشتراک ها'),
('text_usertest','🔑 اکانت تست'),
('text_wgdashboard','✅ سرویس با موفقیت ایجاد شد\n\n👤 نام کاربری سرویس : {username}\n🌿 نام سرویس:  {name_service}\n‏🇺🇳 لوکیشن: {location}\n⏳ مدت زمان: {day}  روز\n🗜 حجم سرویس:  {volume} گیگابایت\n\n🧑‍🦯 شما میتوانید شیوه اتصال را  با فشردن دکمه زیر و انتخاب سیستم عامل خود را دریافت کنید'),
('text_wheel_luck','🎲 گردونه شانس'),
('textafterpay','✅ سرویس با موفقیت ایجاد شد\n\n👤 نام کاربری سرویس : {username}\n🌿 نام سرویس:  {name_service}\n‏🇺🇳 لوکیشن: {location}\n⏳ مدت زمان: {day}  روز\n🗜 حجم سرویس:  {volume} گیگابایت\n\n{connection_links}\n🧑‍🦯 شما میتوانید شیوه اتصال را  با فشردن دکمه زیر و انتخاب سیستم عامل خود را دریافت کنید'),
('textaftertext','✅ سرویس با موفقیت ایجاد شد\n\n👤 نام کاربری سرویس : {username}\n🌿 نام سرویس:  {name_service}\n‏🇺🇳 لوکیشن: {location}\n⏳ مدت زمان: {day}  ساعت\n🗜 حجم سرویس:  {volume} مگابایت\n\n{connection_links}\n🧑‍🦯 شما میتوانید شیوه اتصال را  با فشردن دکمه زیر و انتخاب سیستم عامل خود را دریافت کنید'),
('textmanual','✅ سرویس با موفقیت ایجاد شد\n\n👤 نام کاربری سرویس : {username}\n🌿 نام سرویس:  {name_service}\n‏🇺🇳 لوکیشن: {location}\n\n اطلاعات سرویس :\n{connection_links}\n🧑‍🦯 شما میتوانید شیوه اتصال را  با فشردن دکمه زیر و انتخاب سیستم عامل خود را دریافت کنید'),
('textnowpayment','💵 پرداخت ارزی 1'),
('textnowpaymenttron','💵 واریز رمزارز ترون'),
('textpanelagent','👨‍💻 پنل نمایندگی'),
('textpaymentnotverify','درگاه ریالی'),
('textrequestagent','👨‍💻 درخواست نمایندگی'),
('textselectlocation','📌 موقعیت سرویس را انتخاب نمایید.'),
('textsnowpayment','💸 پرداخت با ارز دیجیتال'),
('tonpay','💠 تون‌پی'),
('variza','💳 واریزا'),
('zarinpal','🟡 زرین پال');
/*!40000 ALTER TABLE `textbot` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `textbot_temp_item`
--

DROP TABLE IF EXISTS `textbot_temp_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `textbot_temp_item` (
  `session_id` bigint unsigned NOT NULL,
  `id_text` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `perm_exists` tinyint(1) NOT NULL DEFAULT '1',
  `perm_text` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `applied_hash` char(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`session_id`,`id_text`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `textbot_temp_item`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `textbot_temp_item` WRITE;
/*!40000 ALTER TABLE `textbot_temp_item` DISABLE KEYS */;
/*!40000 ALTER TABLE `textbot_temp_item` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `textbot_temp_revision`
--

DROP TABLE IF EXISTS `textbot_temp_revision`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `textbot_temp_revision` (
  `session_id` bigint unsigned NOT NULL,
  `rev_no` int unsigned NOT NULL,
  `admin` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` int unsigned NOT NULL,
  `key_count` int unsigned NOT NULL DEFAULT '0',
  `overlay` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`session_id`,`rev_no`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `textbot_temp_revision`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `textbot_temp_revision` WRITE;
/*!40000 ALTER TABLE `textbot_temp_revision` DISABLE KEYS */;
/*!40000 ALTER TABLE `textbot_temp_revision` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `textbot_temp_session`
--

DROP TABLE IF EXISTS `textbot_temp_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `textbot_temp_session` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `slot` tinyint unsigned DEFAULT NULL,
  `status` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `admin` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` int unsigned NOT NULL,
  `updated_at` int unsigned NOT NULL,
  `expires_at` int unsigned NOT NULL,
  `duration_seconds` int unsigned NOT NULL,
  `current_rev` int unsigned NOT NULL DEFAULT '0',
  `max_rev` int unsigned NOT NULL DEFAULT '0',
  `ended_at` int unsigned DEFAULT NULL,
  `ended_by` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `end_reason` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `end_note` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_tts_slot` (`slot`),
  KEY `idx_tts_status_exp` (`status`,`expires_at`),
  KEY `idx_tts_ended` (`ended_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `textbot_temp_session`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `textbot_temp_session` WRITE;
/*!40000 ALTER TABLE `textbot_temp_session` DISABLE KEYS */;
/*!40000 ALTER TABLE `textbot_temp_session` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `topicid`
--

DROP TABLE IF EXISTS `topicid`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `topicid` (
  `report` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `idreport` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`report`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `topicid`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `topicid` WRITE;
/*!40000 ALTER TABLE `topicid` DISABLE KEYS */;
INSERT INTO `topicid` VALUES
('backupfile','12'),
('buyreport','5'),
('errorreport','9'),
('otherreport','8'),
('otherservice','6'),
('paymentreport','10'),
('porsantreport','13'),
('receiptreport','11'),
('reportcron','15'),
('reportnight','14'),
('reporttest','7');
/*!40000 ALTER TABLE `topicid` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `tronado_dispute_event`
--

DROP TABLE IF EXISTS `tronado_dispute_event`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `tronado_dispute_event` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `dispute_id` bigint NOT NULL,
  `event_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payment_id` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `outcome` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payload` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_tronado_dispute` (`dispute_id`),
  UNIQUE KEY `uniq_tronado_dispute_event` (`event_id`),
  KEY `idx_tronado_dispute_payment` (`payment_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tronado_dispute_event`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `tronado_dispute_event` WRITE;
/*!40000 ALTER TABLE `tronado_dispute_event` DISABLE KEYS */;
/*!40000 ALTER TABLE `tronado_dispute_event` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `ui_decor`
--

DROP TABLE IF EXISTS `ui_decor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `ui_decor` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `id_user` bigint NOT NULL,
  `message_id` bigint NOT NULL,
  `kind` varchar(12) NOT NULL,
  `screen` varchar(40) NOT NULL DEFAULT '',
  `created_at` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_user_message` (`id_user`,`message_id`),
  KEY `idx_user_id` (`id_user`,`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ui_decor`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `ui_decor` WRITE;
/*!40000 ALTER TABLE `ui_decor` DISABLE KEYS */;
/*!40000 ALTER TABLE `ui_decor` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `id` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `limit_usertest` int NOT NULL DEFAULT '1',
  `roll_Status` tinyint(1) NOT NULL DEFAULT '0',
  `username` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `Processing_value` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `Processing_value_one` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `Processing_value_tow` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `Processing_value_four` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `step` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'home',
  `description_blocking` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `number` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'none',
  `Balance` int NOT NULL DEFAULT '0',
  `User_Status` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `pagenumber` int NOT NULL DEFAULT '0',
  `message_count` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `last_message_time` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `agent` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'f',
  `affiliatescount` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `affiliates` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `namecustom` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'none',
  `number_username` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '100',
  `register` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'none',
  `verify` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1',
  `cardpayment` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1',
  `codeInvitation` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pricediscount` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `hide_mini_app_instruction` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `maxbuyagent` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `joinchannel` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `checkstatus` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `bottype` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `score` int DEFAULT '0',
  `limitchangeloc` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `status_cron` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '1',
  `expire` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `token` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `auth_exempt` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `antispam_window_start` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `antispam_window_count` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `antispam_muted_until` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `step_stack` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `card_verify_bypass` tinyint(1) DEFAULT NULL,
  `Processing_value_price` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_seen_notification_id` int DEFAULT NULL,
  `nav_state` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reply_kb_cleared` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reply_kb_cleanup_msg_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `source` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_user_checkstatus` (`checkstatus`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES
('113440969',1,0,'Mmmm7809099',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('1146269029',1,0,'Fatemehh067',NULL,NULL,NULL,NULL,'home',NULL,'none',25000,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('131497008',1,0,'Amirfa65',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('172516348',1,0,'Faaezeh_181',NULL,NULL,NULL,NULL,'home',NULL,'none',576,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('1804151916',1,0,'hjkhhhgh',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('1853211614',1,0,'y13226',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('1932496813',1,0,'zanyar_xazali',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('1947542671',1,0,'mjdt16',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('1961333025',1,0,'Rayganbazz',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('219923177',1,0,'mohammadzahiri_1',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('235887912',1,0,'MayTeaa',NULL,NULL,NULL,NULL,'home',NULL,'none',4698,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('246765200',1,0,'sahar_aliakbari1',NULL,NULL,NULL,NULL,'home',NULL,'none',698,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('317795331',1,0,'SajjadAt7',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('356122600',1,1,'DAF2019euro6','0','none','none','0','none',NULL,'none',0,'Active',1,'3','1797450650','f','0','0','none','100','1797450650','1','1','eee22ec73ca1','0','0','0','active','0',NULL,0,'0','1',NULL,'bbd62b4e08260b7042ca38cca8092f1902443820','0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('357746430',1,0,'Andarzaa',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('430243105',1,0,'K_82736',NULL,NULL,NULL,NULL,'home',NULL,'none',2900,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('441452180',1,0,'Ramezani87',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('5026048629',1,0,'Smy_Shadow','0','0','0','0','home',NULL,'none',0,'Active',1,'1','1797449559','f','0','0','none','100','1797447097','1','1','afbba03315fe','0','0','0','0','0',NULL,0,'0','1',NULL,'6e5e38a91e7d0b82a056ec8602eb944056d94692','0','0','0','0','[]',NULL,NULL,NULL,'home','1','0',NULL),
('518913386',1,0,'Arshia_RnJ',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('5266624162',1,0,'ayandehco_com',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('5287932427',1,0,'PaveRlo',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('5403333763',1,0,'kyd4sdj9n17',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('5437594155',1,0,'saeid4558mh',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('5623690838',1,0,'',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('5628059676',1,0,'',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('5713059667',1,0,'uy1ku8',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('5772775794',1,0,'Mdidkee',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('5849838143',1,0,'BRUCE_20076',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('5906266978',1,0,'ArmRealMe',NULL,NULL,NULL,NULL,'home',NULL,'none',4698,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('6003297343',1,0,'llusamyar',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('6047942109',1,0,'SHARINGAN_N',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('6053579919',1,0,'onedaytoalive',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('6151053530',1,0,'M_aliakbari12',NULL,NULL,NULL,NULL,'home',NULL,'none',1198,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('6200128449',1,0,'twriw1234',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('6219686916',1,0,'ue9319',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('6240112094',1,0,'',NULL,NULL,NULL,NULL,'home',NULL,'none',22000,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('6265241645',1,0,'user_4dc0r5',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('6312144948',1,0,'yos0117',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('6320808166',1,0,'Real_mehti',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('6418891344',1,0,'Unouter',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('6444717047',1,0,'Mikaeil1200',NULL,NULL,NULL,NULL,'home',NULL,'none',4966,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('6469543874',1,0,'banki_87',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('6480580373',1,0,'PAHAT_BALA',NULL,NULL,NULL,NULL,'home',NULL,'none',99576,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('6485891160',1,0,'',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('6490214895',1,0,'',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('6516695301',1,0,'Parham_ndn',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('6518728376',1,0,'xggfgfgre',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('6577534150',1,0,'TLUUD',NULL,NULL,NULL,NULL,'home',NULL,'none',1400,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('6708251607',1,0,'DANIAL_Y3s',NULL,NULL,NULL,NULL,'home',NULL,'none',1250,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('6762471940',1,0,'tktz00',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('6763078389',1,0,'Sahand_NN',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('6770226534',1,0,'',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('6823359881',1,0,'tawa1m',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('6878223112',1,0,'hx4rr7',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('6890732983',1,0,'ConfigHub_Support',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('6963867298',1,0,'R_K1385',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('7043829396',1,0,'user_gow8f5',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('7050234029',1,0,'Rostam738388',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('70825751',1,0,'amirho3ein7981',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('7083341305',1,0,'Pzkgi',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('7111806250',1,0,'Ayhg3tw8kdf',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('7148528886',1,0,'NKA_03',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('7202473748',1,0,'Aminamheh',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('7211487913',1,0,'G4L0X5',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('7222965297',1,0,'H_Shin_megumi',NULL,NULL,NULL,NULL,'home',NULL,'none',437,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('7317068389',1,0,'im_abi_oo',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('7332461428',1,0,'ehsan_13880',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('7345050008',1,0,'',NULL,NULL,NULL,NULL,'home',NULL,'none',4698,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('7350017907',1,0,'mmmd_sadegh',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('7352607499',1,0,'heyneexx',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('7415176485',1,0,'Off_Abolf',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('7454298861',1,0,'Artin18_19',NULL,NULL,NULL,NULL,'home',NULL,'none',250,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('7478228722',1,0,'LIFENET_ADMIN',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('7507313082',1,0,'',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('7524171345',1,0,'frzn_k20',NULL,NULL,NULL,NULL,'home',NULL,'none',57000,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('7601966632',1,0,'VanilaGames',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('7638051893',1,0,'mmp_shadow','Tunnel 🇹🇷🇩🇪🇫🇷','0','0','0','PanelMenu',NULL,'none',121000,'Active',1,'1','1797456302','f','0','0','none','100','1797160984','1','1','9ba1f3b8ee5e','0','1','0','0','0',NULL,0,'0','1',NULL,'8e594dbd520351a9912189d32db888667ca0ccd2','0','0','0','0','[]',NULL,NULL,NULL,'PanelMenu','1','0',NULL),
('7718778807',1,0,'IllIIIlIlll',NULL,NULL,NULL,NULL,'home',NULL,'none',110000,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('7735363429',1,0,'Aria_Victor',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('7756727871',1,0,'Kramvdjzk',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('7794952704',1,0,'Salterwhite',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('7810300828',1,1,'yusef_sensei','0','0','0','0','home',NULL,'none',0,'Active',1,'2','1797447770','f','0','0','none','100','1797447770','1','1','47622d0ba4d5','0','0','0','active','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('7842406818',1,0,'nci489_rzg',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('7861656775',1,0,'MamadJameh',NULL,NULL,NULL,NULL,'home',NULL,'none',11738,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('7899186780',1,0,'lil_yasin',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('7931034668',1,0,'PolyaBorisova58',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('7971312904',1,0,'hivarovpn',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8045140801',1,0,'Ego2OO7',NULL,NULL,NULL,NULL,'home',NULL,'none',2883,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8054128589',1,0,'uehfs8',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8094187058',1,0,'thealavi',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8097939888',1,0,'q3sdtrs33i0v',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8109270936',1,0,'user_ledwps',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8121987867',1,0,'urfaather',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8129580390',1,0,'KhodeDashMaMaDi',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8170539139',1,0,'user_pikgz7',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8225062715',1,0,'',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8229388155',1,0,'Artin678436',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8229765161',1,0,'You_think_i',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8240110927',1,0,'RAP_WIZARD',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8256925096',1,0,'Q011111111111111111',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8268187484',1,0,'w9a1u0',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8278289491',1,0,'lerka_garm',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8289767074',1,0,'A4w9u8u',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8291230082',1,1,'Emprym','{\"name_panel\":\"Tunnel 🇹🇷🇩🇪🇫🇷\"}','c081','8291230082-0e5f','0','payment',NULL,'none',0,'Active',1,'4','1797232127','f','0','0','none','100','1797232127','1','1','fd03b133697f','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8291310091',1,0,'',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8326302370',1,0,'user_bc14ce',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('834025990',1,0,'IDontCareUKnow',NULL,NULL,NULL,NULL,'home',NULL,'none',1120,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('835442027',1,0,'arshiagolzar',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8423837925',1,0,'',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8424414881',1,0,'faezlike',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8429128385',1,0,'Oko_max',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8454255895',0,1,'mortezaxd',NULL,NULL,NULL,NULL,'home',NULL,'none',90000,'Active',0,'5','1797456385','f','0','0','none','100','1797456385','1','1','c54c4afa355a','0','0','0','active','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8481091425',1,0,'mestervps2',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8560376457',1,0,'xzvy7e',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8571524428',1,0,'Alisan124',NULL,NULL,NULL,NULL,'home',NULL,'none',1023,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8577931803',1,0,'user_q2f00j',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8598256784',1,0,'Milad_200670',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8602211100',1,1,'ItsNicolasJk','0','none','none','0','none',NULL,'none',0,'Active',1,'3','1797447602','f','0','0','none','100','1797447602','1','1','36e9e4c6f941','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8618749234',1,0,'matbbbbbbbb10',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8632113363',1,0,'user_acavh6',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8632664635',1,0,'AmirVlos',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8647885501',1,0,'Scaletta7707',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8652756849',1,0,'s79oc6',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8658319993',1,0,'uo7s9af',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8661749506',1,0,'xz7xuu',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8664408385',1,0,'iMiisssYoouu',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8672273178',1,0,'AMDTunnel',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8680468386',1,0,'user_15zprm',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8685242965',1,0,'EX_RANKER',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('87147109',1,1,'Khazali_m79','87147109-ab38','c081','87147109-ab38','none','home',NULL,'none',15288,'Active',1,'9','1797447049','f','0','0','none','100','1797444390','1','1','a142eb5bbbbf','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8735968378',1,0,'WhoIeConfig',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8761287954',1,0,'',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8780543870',1,0,'Iwantyoubutyou',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8780922265',1,0,'YYYYYYYYY01',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8791733033',1,0,'b92llx',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8803467061',1,0,'q1sgxh9',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8808758027',1,0,'pldmmd',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8813398477',1,0,'M0fo2b4',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8818426373',1,0,'xsg2ii',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8838190113',1,0,'mpc2xe',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8847841916',1,0,'',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8894394141',1,0,'m9t8kkl',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8895341974',1,0,'',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8922704604',1,0,'fhr3rh',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8925803962',1,0,'',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8936649048',1,0,'user_4pdil5',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8936810734',1,0,'Mahsalike',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('895539101',1,1,'EsmitAryan','0','0','0','0','home',NULL,'none',0,'Active',1,'2','1797160852','f','0','0','none','100','1797160852','1','1','d5166a95c313','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8957746005',1,0,'tsbd0c',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8961619842',1,0,'nana_505_nn',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8964800875',1,0,'',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8971223780',1,0,'Atash_2026',NULL,NULL,NULL,NULL,'home',NULL,'none',367500,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8972868172',1,0,'abu_Ruqayya1',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8977138782',1,0,'Kurumi_channn',NULL,NULL,NULL,NULL,'home',NULL,'none',4500,'Active',0,'0','0','f','0','0','none','100','none','1','1','34c90bcc','0','0','0','active','0',NULL,0,'0','1',NULL,'9b3a5f7f3d0885a21a68098fd3134b5fb87ad6c9','0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8981112709',1,0,'heyneex',NULL,NULL,NULL,NULL,'home',NULL,'none',795752,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8983840199',1,0,'',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('8989602399',1,0,'b251twt',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('9055204284',1,0,'Sherry_Sherry_laddy',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('9070835235',1,0,'heyneex',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('9095864946',1,0,'zaki_left',NULL,NULL,NULL,NULL,'home',NULL,'none',4698,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('9200104274',1,0,'heyneex',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('920038735',1,0,'pari_tahmasebi',NULL,NULL,NULL,NULL,'home',NULL,'none',3524,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('96175206',1,0,'amd1660',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('99174760',1,0,'Moyshg',NULL,NULL,NULL,NULL,'home',NULL,'none',0,'Active',0,'0','0','f','0','0','none','100','none','1','1',NULL,'0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'0','0','0','0',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `user_card_block`
--

DROP TABLE IF EXISTS `user_card_block`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_card_block` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `card_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_user_card` (`user_id`,`card_id`),
  KEY `idx_ucb_user` (`user_id`),
  KEY `idx_ucb_card` (`card_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_card_block`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `user_card_block` WRITE;
/*!40000 ALTER TABLE `user_card_block` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_card_block` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `verified_cards`
--

DROP TABLE IF EXISTS `verified_cards`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `verified_cards` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `last4` varchar(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_vc_user` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `verified_cards`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `verified_cards` WRITE;
/*!40000 ALTER TABLE `verified_cards` DISABLE KEYS */;
/*!40000 ALTER TABLE `verified_cards` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wallet_ledger`
--

DROP TABLE IF EXISTS `wallet_ledger`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wallet_ledger` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `id_user` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `direction` enum('credit','debit') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` bigint NOT NULL,
  `balance_after` bigint DEFAULT NULL,
  `category` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_order` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ref_table` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ref_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `fulfillment_key` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_wl_fulfillment_key` (`fulfillment_key`),
  KEY `idx_wl_user` (`id_user`,`created_at`),
  KEY `idx_wl_order` (`id_order`),
  KEY `idx_wl_category` (`category`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wallet_ledger`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wallet_ledger` WRITE;
/*!40000 ALTER TABLE `wallet_ledger` DISABLE KEYS */;
INSERT INTO `wallet_ledger` VALUES
(1,'7638051893','debit',45000,121000,'purchase','خرید سرویس','aa1db7b8','invoice','aa1db7b8','2026-12-16 18:24:21',NULL),
(2,'87147109','credit',45000,45288,'topup_card','cart to cart','bc7db44c69',NULL,NULL,'2026-12-16 18:42:02','bc7db44c69'),
(3,'87147109','debit',45000,288,'purchase','خرید سرویس','a9bf0891','invoice','a9bf0891','2026-12-16 18:51:32',NULL),
(4,'87147109','credit',15000,15288,'admin_credit','افزایش موجودی توسط ادمین','9828a23849',NULL,NULL,'2026-12-16 18:54:10',NULL);
/*!40000 ALTER TABLE `wallet_ledger` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wheel_list`
--

DROP TABLE IF EXISTS `wheel_list`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wheel_list` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `id_user` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `time` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `first_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `wheel_code` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `wheel_day` date DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_wl_user_day` (`id_user`,`wheel_day`),
  KEY `idx_wl_id_user` (`id_user`(191))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wheel_list`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wheel_list` WRITE;
/*!40000 ALTER TABLE `wheel_list` DISABLE KEYS */;
/*!40000 ALTER TABLE `wheel_list` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `xui_sync_panel`
--

DROP TABLE IF EXISTS `xui_sync_panel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `xui_sync_panel` (
  `panel_name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `enabled` tinyint(1) NOT NULL DEFAULT '0',
  `reference_email` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `baseline_ids` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `ref_ids` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `ref_version` int unsigned NOT NULL DEFAULT '0',
  `ref_validated_at` bigint NOT NULL DEFAULT '0',
  `pending_empty_at` bigint DEFAULT NULL,
  `last_check_at` bigint NOT NULL DEFAULT '0',
  `last_status` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_error` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `migration_rev` int unsigned NOT NULL DEFAULT '0',
  `updated_at` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`panel_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `xui_sync_panel`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `xui_sync_panel` WRITE;
/*!40000 ALTER TABLE `xui_sync_panel` DISABLE KEYS */;
INSERT INTO `xui_sync_panel` VALUES
('Iran',1,'Me','[1]','[1,2,3,15,20,21,23,24,28,39,41,43]',1,1797229565,NULL,1797229565,'reference_unchanged',NULL,2,1797229565),
('Mtproto Tunnel France🇫🇷',1,'f9f1yrph1d','[1]','[41]',1,1797451832,NULL,1797488882,'reference_unavailable','reference_rejected',2,1797488882),
('Tunnel 🇹🇷🇩🇪🇫🇷',1,'test2','[1,2,3,15,20,21,23,24,28,39,41,43]','[1,2,24,39]',1,1797488882,NULL,1797488882,'reference_unchanged',NULL,2,1797488882),
('Tunnel⁺ 🇬🇧🇹🇷🇩🇪🇵🇱🇨🇿🇯🇵🇫🇷',1,'f9f1yrph1d','[1]','[41]',2,1797451803,NULL,1797488882,'reference_unavailable','reference_rejected',2,1797488882);
/*!40000 ALTER TABLE `xui_sync_panel` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `xui_sync_service`
--

DROP TABLE IF EXISTS `xui_sync_service`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `xui_sync_service` (
  `svc_key` char(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `panel_name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `id_invoice` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `state` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'unclassified',
  `managed_ids` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `synced_version` int unsigned NOT NULL DEFAULT '0',
  `attempts` int unsigned NOT NULL DEFAULT '0',
  `next_attempt_at` bigint NOT NULL DEFAULT '0',
  `last_error` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ownership_source` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `review_reason` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `updated_at` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`svc_key`),
  KEY `idx_xsync_queue` (`panel_name`,`state`,`next_attempt_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `xui_sync_service`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `xui_sync_service` WRITE;
/*!40000 ALTER TABLE `xui_sync_service` DISABLE KEYS */;
INSERT INTO `xui_sync_service` VALUES
('1d926f1adfca27bb5a915a8bbffc464894ee9631','Tunnel 🇹🇷🇩🇪🇫🇷','7638051893-841623c0',NULL,'synced','[1,2,24,39]',1,0,0,NULL,'creation_record',NULL,1797450723),
('296fa24d3133a1ed3ce37f6e7fff6b5698726e55','Tunnel⁺ 🇬🇧🇹🇷🇩🇪🇵🇱🇨🇿🇯🇵🇫🇷','8454255895-9c761b2e',NULL,'synced','[41]',2,0,0,NULL,'creation_record',NULL,1797456483),
('811f38647c14139add52651516890fd028bdd622','Tunnel 🇹🇷🇩🇪🇫🇷','7638051893-aa1db7b8',NULL,'synced','[1,2,24,39]',1,0,0,NULL,'creation_record',NULL,1797445563),
('8f7bee744341b66ca9d097be914654ddd175342a','Tunnel 🇹🇷🇩🇪🇫🇷','7638051893-9d8ac458',NULL,'synced','[1,2,24,39]',1,0,0,NULL,'creation_record',NULL,1797450723),
('9991121b456670035a050e97c165158cdfb155a6','Tunnel 🇹🇷🇩🇪🇫🇷','87147109-ab38',NULL,'synced','[1,2,24,39]',1,0,0,NULL,'creation_record',NULL,1797447123),
('eaea55f9127c9939d334211b5aa2cca86c0cf2d9','Tunnel 🇹🇷🇩🇪🇫🇷','7638051893-9609',NULL,'synced','[1,2,24,39]',1,0,0,NULL,'creation_record',NULL,1797231727);
/*!40000 ALTER TABLE `xui_sync_service` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2026-12-17 10:00:02
