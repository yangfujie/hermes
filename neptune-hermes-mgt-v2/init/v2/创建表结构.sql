/*
 Navicat Premium Data Transfer

 Source Server         : Wallet-dev-02
 Source Server Type    : MySQL
 Source Server Version : 50724
 Source Host           : wallet-dev-02.sinnet.huobiidc.com:3306
 Source Schema         : neptune_hermes_v2

 Target Server Type    : MySQL
 Target Server Version : 50724
 File Encoding         : 65001

 Date: 16/12/2021 10:19:45
*/


-- ----------------------------
-- Table structure for t_address
-- ----------------------------
DROP TABLE IF EXISTS `t_address`;
CREATE TABLE `t_address`
(
    `f_id`            bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '数据id',
    `f_chain_type`    varchar(64) NOT NULL DEFAULT '' COMMENT '公链类型',
    `f_address`       varchar(64) NOT NULL DEFAULT '' COMMENT '地址',
    `f_deleted`       tinyint(4) NOT NULL DEFAULT '0' COMMENT '已删除',
    `f_creator`       bigint(20) NOT NULL DEFAULT '0' COMMENT '创建人id',
    `f_creator_name`  varchar(64) NOT NULL DEFAULT '' COMMENT '创建人姓名',
    `f_create_time`   bigint(20) NOT NULL DEFAULT '0' COMMENT '创建时间',
    `f_modifier`      bigint(20) NOT NULL DEFAULT '0' COMMENT '修改人id',
    `f_modifier_name` varchar(64) NOT NULL DEFAULT '' COMMENT '修改人姓名',
    `f_modify_time`   bigint(20) NOT NULL DEFAULT '0' COMMENT '更新时间',
    PRIMARY KEY (`f_id`),
    UNIQUE KEY `uniq_address_chain` (`f_chain_type`,`f_address`)
) ENGINE=InnoDB AUTO_INCREMENT=53 DEFAULT CHARSET=utf8mb4 COMMENT='签名机地址';

-- ----------------------------
-- Table structure for t_address_authorization
-- ----------------------------
DROP TABLE IF EXISTS `t_address_authorization`;
CREATE TABLE `t_address_authorization`
(
    `f_id`            bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_chain_type`    varchar(64) NOT NULL DEFAULT '' COMMENT '公链类型',
    `f_address`       varchar(64) NOT NULL DEFAULT '' COMMENT '地址',
    `f_rule`          varchar(64) NOT NULL DEFAULT '' COMMENT '角色,合约Owner:owner;管理员:admin',
    `f_auth`          varchar(64) NOT NULL DEFAULT '' COMMENT '功能权限,所有权限:all;再平衡:rebalance;复投:reinvestment;其他:other',
    `f_deleted`       tinyint(4) NOT NULL DEFAULT '0' COMMENT '0未删除，1已删除',
    `f_creator`       bigint(20) NOT NULL DEFAULT '0' COMMENT '创建人id',
    `f_creator_name`  varchar(64) NOT NULL DEFAULT '' COMMENT '创建人姓名',
    `f_create_time`   bigint(20) NOT NULL DEFAULT '0' COMMENT '创建时间',
    `f_modifier`      bigint(20) NOT NULL DEFAULT '0' COMMENT '修改人id',
    `f_modifier_name` varchar(64) NOT NULL DEFAULT '' COMMENT '修改人姓名',
    `f_modify_time`   bigint(20) NOT NULL DEFAULT '0' COMMENT '更新时间',
    PRIMARY KEY (`f_id`)
) ENGINE=InnoDB AUTO_INCREMENT=111 DEFAULT CHARSET=utf8mb4 COMMENT='地址权限配置';

-- ----------------------------
-- Table structure for t_address_cross
-- ----------------------------
DROP TABLE IF EXISTS `t_address_cross`;
CREATE TABLE `t_address_cross`
(
    `f_id`            bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '数据id',
    `f_chain_type`    varchar(64)  NOT NULL DEFAULT '' COMMENT '公链类型',
    `f_address`       varchar(64)  NOT NULL DEFAULT '' COMMENT '地址',
    `f_deleted`       tinyint(4) NOT NULL DEFAULT '0' COMMENT '已删除',
    `f_creator`       bigint(20) NOT NULL DEFAULT '0' COMMENT '创建人id',
    `f_creator_name`  varchar(64)  NOT NULL DEFAULT '' COMMENT '创建人姓名',
    `f_create_time`   bigint(20) NOT NULL DEFAULT '0' COMMENT '创建时间',
    `f_modifier`      bigint(20) NOT NULL DEFAULT '0' COMMENT '修改人id',
    `f_modifier_name` varchar(64)  NOT NULL DEFAULT '' COMMENT '修改人姓名',
    `f_modify_time`   bigint(20) NOT NULL DEFAULT '0' COMMENT '更新时间',
    `f_remark`        varchar(100) NOT NULL DEFAULT '跨链地址',
    PRIMARY KEY (`f_id`)
) ENGINE=InnoDB AUTO_INCREMENT=38 DEFAULT CHARSET=utf8mb4 COMMENT='跨链地址';

-- ----------------------------
-- Table structure for t_address_margin
-- ----------------------------
DROP TABLE IF EXISTS `t_address_margin`;
CREATE TABLE `t_address_margin`
(
    `f_id`                          bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_chain_type`                  varchar(256)    NOT NULL DEFAULT '' COMMENT 'chain name',
    `f_account_addr`                varchar(256)    NOT NULL DEFAULT '' COMMENT '账户地址',
    `f_token_addr`                  varchar(256)    NOT NULL DEFAULT '' COMMENT '代币地址',
    `f_token_symbol`                varchar(256)    NOT NULL DEFAULT '' COMMENT '代币符号',
    `f_balance`                     decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '数量',
    `f_impermanent_loss_in_amount`  decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '无常转入数量',
    `f_impermanent_loss_out_amount` decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '无常转出数量',
    `f_hedging_in_amount`           decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '对冲套利转入数量',
    `f_hedging_out_amount`          decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '对冲套利转出数量',
    `f_manual_out_amount`           decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '手动转出数量',
    `f_other_in_amount`             decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '其他类型转入数量',
    `f_create_time`                 bigint(20) NOT NULL DEFAULT '0' COMMENT '创建时间',
    `f_modify_time`                 bigint(20) NOT NULL DEFAULT '0' COMMENT '更新时间',
    PRIMARY KEY (`f_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COMMENT='保证金账户';

-- ----------------------------
-- Table structure for t_address_platform_income
-- ----------------------------
DROP TABLE IF EXISTS `t_address_platform_income`;
CREATE TABLE `t_address_platform_income`
(
    `f_id`                    bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_chain_type`            varchar(256)    NOT NULL DEFAULT '' COMMENT 'chain name',
    `f_account_addr`          varchar(256)    NOT NULL DEFAULT '' COMMENT '账户地址',
    `f_token_addr`            varchar(256)    NOT NULL DEFAULT '' COMMENT '代币地址',
    `f_token_symbol`          varchar(256)    NOT NULL DEFAULT '' COMMENT '代币符号',
    `f_balance`               decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '数量',
    `f_solo_in_amount`        decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'Heco solo 单币领取收入',
    `f_swap_mining_in_amount` decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '交易挖矿领取',
    `f_business_in_amount`    decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '业务收入',
    `f_manual_out_amount`     decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '手动转出数量',
    `f_other_in_amount`       decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '其他类型转入数量',
    `f_create_time`           bigint(20) NOT NULL DEFAULT '0' COMMENT '创建时间',
    `f_modify_time`           bigint(20) NOT NULL DEFAULT '0' COMMENT '更新时间',
    PRIMARY KEY (`f_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COMMENT='平台收益地址';

-- ----------------------------
-- Table structure for t_address_platform_manage_fee
-- ----------------------------
DROP TABLE IF EXISTS `t_address_platform_manage_fee`;
CREATE TABLE `t_address_platform_manage_fee`
(
    `f_id`                 bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_chain_type`         varchar(256)    NOT NULL DEFAULT '' COMMENT 'chain name',
    `f_account_addr`       varchar(256)    NOT NULL DEFAULT '' COMMENT '账户地址',
    `f_token_addr`         varchar(256)    NOT NULL DEFAULT '' COMMENT '代币地址',
    `f_token_symbol`       varchar(256)    NOT NULL DEFAULT '' COMMENT '代币符号',
    `f_balance`            decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '数量',
    `f_business_in_amount` decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '收益进账',
    `f_manual_out_amount`  decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '手动转出数量',
    `f_other_in_amount`    decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '其他类型转入数量',
    `f_create_time`        bigint(20) NOT NULL DEFAULT '0' COMMENT '创建时间',
    `f_modify_time`        bigint(20) NOT NULL DEFAULT '0' COMMENT '更新时间',
    PRIMARY KEY (`f_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COMMENT='平台管理费地址';

-- ----------------------------
-- Table structure for t_banner
-- ----------------------------
DROP TABLE IF EXISTS `t_banner`;
CREATE TABLE `t_banner`
(
    `f_id`            bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_name`          varchar(256) NOT NULL DEFAULT '' COMMENT '标题',
    `f_location`      varchar(256) NOT NULL DEFAULT '' COMMENT 'banner位置',
    `f_href`          varchar(256) NOT NULL DEFAULT '' COMMENT '链接',
    `f_href_en`       varchar(256) NOT NULL DEFAULT '' COMMENT '英文链接',
    `f_back_link`     tinyint(4) NOT NULL DEFAULT '0' COMMENT '是否外链',
    `f_sort`          int(11) NOT NULL DEFAULT '0' COMMENT '排序序号',
    `f_web_src`       varchar(256) NOT NULL DEFAULT '' COMMENT 'PC中文banner',
    `f_web_src_en`    varchar(256) NOT NULL DEFAULT '' COMMENT 'PC英文banner',
    `f_h5_src`        varchar(256) NOT NULL DEFAULT '' COMMENT 'h5中文banner',
    `f_h5_src_en`     varchar(256) NOT NULL DEFAULT '' COMMENT 'h5英文banner',
    `f_enable`        tinyint(4) NOT NULL DEFAULT '0' COMMENT '已上线',
    `f_deleted`       tinyint(4) NOT NULL DEFAULT '0' COMMENT '已删除',
    `f_creator`       bigint(20) NOT NULL DEFAULT '0' COMMENT '创建人id',
    `f_creator_name`  varchar(64)  NOT NULL DEFAULT '' COMMENT '创建人姓名',
    `f_create_time`   bigint(20) NOT NULL DEFAULT '0' COMMENT '创建时间',
    `f_modifier`      bigint(20) NOT NULL DEFAULT '0' COMMENT '修改人id',
    `f_modifier_name` varchar(64)  NOT NULL DEFAULT '' COMMENT '修改人姓名',
    `f_modify_time`   bigint(20) NOT NULL DEFAULT '0' COMMENT '更新时间',
    PRIMARY KEY (`f_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COMMENT='banner';

-- ----------------------------
-- Table structure for t_common_config
-- ----------------------------
DROP TABLE IF EXISTS `t_common_config`;
CREATE TABLE `t_common_config`
(
    `f_id`           bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '自增主键',
    `f_config_key`   varchar(255) NOT NULL DEFAULT '' COMMENT 'key',
    `f_config_value` varchar(255) NOT NULL DEFAULT '' COMMENT 'value',
    `f_sort`         int(4) NOT NULL DEFAULT '0' COMMENT '排序:升序',
    `f_remark`       varchar(255) NOT NULL DEFAULT '' COMMENT '备注',
    `f_is_delete`    tinyint(4) NOT NULL DEFAULT '0' COMMENT '是否删除',
    `f_type`         varchar(128) NOT NULL DEFAULT '' COMMENT '配置类型',
    `f_create_time`  timestamp    NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `f_update_time`  timestamp    NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`f_id`),
    KEY              `idx_key` (`f_config_key`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COMMENT='配置表';

-- ----------------------------
-- Table structure for t_contract_setting
-- ----------------------------
DROP TABLE IF EXISTS `t_contract_setting`;
CREATE TABLE `t_contract_setting`
(
    `f_id`            bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_key`           varchar(64)  NOT NULL DEFAULT '' COMMENT '配置项',
    `f_value`         varchar(256) NOT NULL DEFAULT '' COMMENT '配置值',
    `f_creator`       bigint(20) NOT NULL DEFAULT '0' COMMENT '创建人id',
    `f_creator_name`  varchar(64)  NOT NULL DEFAULT '' COMMENT '创建人姓名',
    `f_create_time`   bigint(20) NOT NULL DEFAULT '0' COMMENT '创建时间',
    `f_modifier`      bigint(20) NOT NULL DEFAULT '0' COMMENT '修改人id',
    `f_modifier_name` varchar(64)  NOT NULL DEFAULT '' COMMENT '修改人姓名',
    `f_modify_time`   bigint(20) NOT NULL DEFAULT '0' COMMENT '更新时间',
    `f_remark`        varchar(128) NOT NULL DEFAULT '' COMMENT '备注',
    `f_chainType`     varchar(20)           DEFAULT NULL,
    PRIMARY KEY (`f_id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COMMENT='合约参数配置';

-- ----------------------------
-- Table structure for t_contract_setting_update_log
-- ----------------------------
DROP TABLE IF EXISTS `t_contract_setting_update_log`;
CREATE TABLE `t_contract_setting_update_log`
(
    `f_id`           bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_key`          varchar(64)  NOT NULL DEFAULT '' COMMENT '配置项',
    `f_old_value`    varchar(256) NOT NULL DEFAULT '' COMMENT '配置旧值',
    `f_new_value`    varchar(256) NOT NULL DEFAULT '' COMMENT '配置新值',
    `f_status`       varchar(32)  NOT NULL DEFAULT '' COMMENT '状态',
    `f_creator`      bigint(20) NOT NULL DEFAULT '0' COMMENT '创建人id',
    `f_creator_name` varchar(64)  NOT NULL DEFAULT '' COMMENT '创建人姓名/地址',
    `f_create_time`  bigint(20) NOT NULL DEFAULT '0' COMMENT '创建时间',
    PRIMARY KEY (`f_id`),
    UNIQUE KEY `uniq_key` (`f_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='合约配置修改记录';

-- ----------------------------
-- Table structure for t_ledger_global_token_record
-- ----------------------------
DROP TABLE IF EXISTS `t_ledger_global_token_record`;
CREATE TABLE `t_ledger_global_token_record`
(
    `f_id`                  bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_chain_type`          varchar(256)    NOT NULL DEFAULT '' COMMENT 'chain name',
    `f_block_number`        bigint(20) unsigned NOT NULL DEFAULT '0',
    `f_uid`                 bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '事件id',
    `f_vault_type`          varchar(64)     NOT NULL DEFAULT '' COMMENT '矿池类型',
    `f_type`                varchar(256)    NOT NULL DEFAULT '' COMMENT '操作类型：deposit withdraw claim out in add remove',
    `f_amount`              decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '对应操作的数量',
    `f_symbol_format`       varchar(20)     NOT NULL DEFAULT '' COMMENT 'token的名称',
    `f_strategy_addr`       varchar(256)    NOT NULL DEFAULT '' COMMENT '策略地址',
    `f_token_addr`          varchar(256)    NOT NULL DEFAULT '' COMMENT 'token 地址',
    `f_token_price`         decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'token 价格',
    `f_user_addr`           varchar(256)    NOT NULL DEFAULT '' COMMENT '用户地址（deposit withdraw）',
    `f_chain_from`          varchar(256)    NOT NULL DEFAULT '',
    `f_chain_to`            varchar(256)    NOT NULL DEFAULT '',
    `f_cross_id`            decimal(36, 0)  NOT NULL DEFAULT '0' COMMENT '跨链 id',
    `f_lp_origin_amount`    decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'LP 初始数量',
    `f_base_origin_amount`  decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '组 LP 稳定币数量',
    `f_quote_origin_amount` decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '组 LP 稳定币数量',
    `f_ctoken_price`        decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'ctoken 价格',
    `f_ctoken_amount`       decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'ctoken 数量（如存的时候 铸造了多少 ctoken）',
    `f_create_time`         bigint(20) NOT NULL DEFAULT '0' COMMENT '创建时间',
    `f_modify_time`         bigint(20) NOT NULL DEFAULT '0' COMMENT '更新时间',
    `f_vault_addr`          varchar(255)             DEFAULT NULL COMMENT '矿池地址',
    `f_trx_hash`            varchar(256)             DEFAULT '' COMMENT '交易hash',
    `f_complete_time`       bigint(20) DEFAULT NULL COMMENT '跨链完成时间',
    `f_eid`                 bigint(20) DEFAULT NULL,
    `f_reward_amount`       decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000',
    PRIMARY KEY (`f_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COMMENT='矿池流水';

-- ----------------------------
-- Table structure for t_ledger_liquidity_provider
-- ----------------------------
DROP TABLE IF EXISTS `t_ledger_liquidity_provider`;
CREATE TABLE `t_ledger_liquidity_provider`
(
    `f_id`                     bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_chain_type`             varchar(256)    NOT NULL DEFAULT '' COMMENT 'chain name',
    `f_lp_id`                  bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT 'LP id',
    `f_lp_token_symbol`        varchar(256)    NOT NULL DEFAULT '' COMMENT 'LP 名称',
    `f_lp_token_addr`          varchar(256)    NOT NULL DEFAULT '' COMMENT 'LP token 地址',
    `f_base_addr`              varchar(256)    NOT NULL DEFAULT '' COMMENT 'base 地址',
    `f_quote_addr`             varchar(256)    NOT NULL DEFAULT '' COMMENT 'quote 地址',
    `f_lp_current_amount`      decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'LP 当前数量',
    `f_lp_origin_amount`       decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'LP 初始数量',
    `f_base_origin_amount`     decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '组 LP 稳定币数量',
    `f_quote_origin_amount`    decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '组 LP 风险币数量',
    `f_quote_origin_price`     decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '组 LP 时风险币价格',
    `f_base_current_amount`    decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '稳定币现值数量',
    `f_quote_current_amount`   decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '风险币现值数量',
    `f_base_current_price`     decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '当前风险币价格',
    `f_quote_current_price`    decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '当前风险币价格',
    `f_quote_amount_diff`      decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '风险币差值',
    `f_base_amount_diff`       decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '稳定币差值',
    `f_predict_valuation_loss` decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '预估无常损失',
    `f_strategy_address`       varchar(255)    NOT NULL DEFAULT '' COMMENT 'LP 策略地址',
    `f_counter_vault_address`  varchar(255)    NOT NULL DEFAULT '' COMMENT 'counter币种vault地址',
    `f_create_time`            bigint(20) NOT NULL DEFAULT '0' COMMENT '创建时间',
    `f_modify_time`            bigint(20) NOT NULL DEFAULT '0' COMMENT '更新时间',
    `f_base_raw_amount`        decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '初始组 LP 稳定币数量',
    `f_quote_raw_amount`       decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '初始组 LP 风险币数量',
    PRIMARY KEY (`f_id`) USING BTREE,
    KEY                        `idx_strategy_addr` (`f_strategy_address`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COMMENT='lp 账本';

-- ----------------------------
-- Table structure for t_ledger_risk_token
-- ----------------------------
DROP TABLE IF EXISTS `t_ledger_risk_token`;
CREATE TABLE `t_ledger_risk_token`
(
    `f_id`                                bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_chain_type`                        varchar(256)    NOT NULL DEFAULT '' COMMENT 'chain name',
    `f_token_addr`                        varchar(256)    NOT NULL DEFAULT '' COMMENT '代币地址',
    `f_token_symbol`                      varchar(256)    NOT NULL DEFAULT '' COMMENT '代笔符号',
    `f_total_amount`                      decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '总量',
    `f_available_amount`                  decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '剩余量',
    `f_deposit_solo_amount`               decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'solo 存储量',
    `f_deposit_biswap_amount`             decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'biswap 存储量',
    `f_deposit_pancake_amount`            decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'pancake 存储量',
    `f_liquidity_provide_amount`          decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'LP 本币组成花费',
    `f_liquidity_provide_now_amount`      decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'LP 本币现值',
    `f_liquidity_borrow_usdt_amount`      decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'LP 借 USDT 数量',
    `f_liquidity_borrow_usdc_amount`      decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'LP 借 USDC 数量',
    `f_liquidity_borrow_busd_amount`      decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'LP 借 BUSD 数量',
    `f_liquidity_borrow_usdt_now_amount`  decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'LP USDT 现值',
    `f_liquidity_borrow_usdc_now_amount`  decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'LP USDC 现值',
    `f_liquidity_borrow_busd_now_amount`  decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'LP BUSD 现值',
    `f_liquidity_provide_diff_amount`     decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'LP 本币组成花费',
    `f_liquidity_borrow_usdt_diff_amount` decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'LP USDT 差值',
    `f_liquidity_borrow_usdc_diff_amount` decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'LP USDC 差值',
    `f_liquidity_borrow_busd_diff_amount` decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'LP BUSD 差值',
    `f_create_time`                       bigint(20) NOT NULL DEFAULT '0' COMMENT '创建时间',
    `f_modify_time`                       bigint(20) NOT NULL DEFAULT '0' COMMENT '更新时间',
    PRIMARY KEY (`f_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COMMENT='风险币总账';

-- ----------------------------
-- Table structure for t_ledger_stable_coin
-- ----------------------------
DROP TABLE IF EXISTS `t_ledger_stable_coin`;
CREATE TABLE `t_ledger_stable_coin`
(
    `f_id`               bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_chain_type`       varchar(256)    NOT NULL DEFAULT '' COMMENT 'chain name',
    `f_token_addr`       varchar(256)    NOT NULL DEFAULT '' COMMENT '代币地址',
    `f_token_symbol`     varchar(256)    NOT NULL DEFAULT '' COMMENT '代笔符号',
    `f_total_amount`     decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '总量',
    `f_available_amount` decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '剩余量',
    `f_lend_amount`      decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '借出量',
    `f_create_time`      bigint(20) NOT NULL DEFAULT '0' COMMENT '创建时间',
    `f_modify_time`      bigint(20) NOT NULL DEFAULT '0' COMMENT '更新时间',
    PRIMARY KEY (`f_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COMMENT='稳定币总账';

-- ----------------------------
-- Table structure for t_ledger_user_vault
-- ----------------------------
DROP TABLE IF EXISTS `t_ledger_user_vault`;
CREATE TABLE `t_ledger_user_vault`
(
    `f_id`                             bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_vault_addr`                     varchar(256)    NOT NULL DEFAULT '' COMMENT '矿池地址',
    `f_vault_type`                     varchar(64)     NOT NULL DEFAULT '' COMMENT '矿池类型',
    `f_chain_type`                     varchar(256)    NOT NULL DEFAULT '' COMMENT 'chain name',
    `f_user_addr`                      varchar(256)    NOT NULL DEFAULT '' COMMENT '用户地址',
    `f_stake_token`                    varchar(256)    NOT NULL DEFAULT '' COMMENT 'chain name',
    `f_stake_amount`                   decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '锁仓量',
    `f_ctoken_amount`                  decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'ctoken 发行量',
    `f_applying_withdraw_amount`       decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '申请取回的数量',
    `f_waiting_withdraw_amount`        decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '待取回本金',
    `f_claimed_reward_amount`          decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '已领取收益，已到vault',
    `f_waiting_withdraw_reward_amount` decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '待取回收益',
    `f_pending_reward_amount`          decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '待领取收益，未到vault',
    `f_create_time`                    bigint(20) NOT NULL DEFAULT '0' COMMENT '创建时间',
    `f_modify_time`                    bigint(20) NOT NULL DEFAULT '0' COMMENT '更新时间',
    `f_total_reward_amount`            decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '总领取收益',
    PRIMARY KEY (`f_id`) USING BTREE,
    KEY                                `uk_user_vault` (`f_user_addr`,`f_vault_addr`,`f_chain_type`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COMMENT='用户总账';

-- ----------------------------
-- Table structure for t_ledger_vault
-- ----------------------------
DROP TABLE IF EXISTS `t_ledger_vault`;
CREATE TABLE `t_ledger_vault`
(
    `f_id`                              bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_chain_type`                      varchar(256)    NOT NULL DEFAULT '' COMMENT 'chain name',
    `f_vault_type`                      varchar(64)     NOT NULL DEFAULT '' COMMENT '矿池类型',
    `f_symbol_format`                   varchar(100)    NOT NULL DEFAULT '' COMMENT '标准币种名',
    `f_pid`                             bigint(20) NOT NULL DEFAULT '0' COMMENT 'pid',
    `f_total_amount`                    decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '名义金额（本金 + 到账收益 + 待取回本金 + 待取回收益）totalAmount = totalLockedAmount + userReceiveReward + userPendingWithdraw + userPendingWithdrawReward',
    `f_total_locked_amount`             decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '锁仓量',
    `f_user_claimed_reward`             decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '用户到账总收益，不含userPendingWithdraw，等待跨链/挖矿',
    `f_user_pending_withdraw`           decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '用户待取回的本金，已到Vault，锁住',
    `f_user_pending_withdraw_reward`    decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '用户待取回收益，已到Vault，锁住',
    `f_target_pending_reward`           decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '标的待领取收益，未到vault',
    `f_ctoken_price`                    decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'ctoken 价格',
    `f_ctoken_supply`                   decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'ctoken 发行量',
    `f_heco_active_amount`              decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'Heco 可用金额，hecoActiveAmount + hecoPendingWithdraw + hecoPendingWithdrawReward = hecoVaultActiveAmount + hecoSoloActiveAmount',
    `f_heco_solo_active_amount`         decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'Heco 投入 solo 金额',
    `f_heco_pending_withdraw`           decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'Heco 待取回本金',
    `f_heco_pending_withdraw_reward`    decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'Heco 待取回收益',
    `f_heco_claimed_reward`             decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'Heco 已领取收益，已到vault',
    `f_heco_vault_active_amount`        decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'Heco vault 金额',
    `f_bsc_active_amount`               decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'BSC 可用数量',
    `f_bsc_vault_active_amount`         decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'BSC Vault 余额',
    `f_bsc_solo_active_amount`          decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'BSC 跨链 solo 余额',
    `f_bsc_pending_withdraw`            decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'BSC 等待取回本金',
    `f_bsc_pending_withdraw_reward`     decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'BSC 等待取回收益',
    `f_bsc_claimed_reward`              decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'BSC 已领取收益',
    `f_bsc_pending_reward`              decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'BSC 待领取收益',
    `f_polygon_active_amount`           decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'Polygon 跨链 Vault 余额',
    `f_polygon_vault_active_amount`     decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'Polygon Vault 余额',
    `f_polygon_solo_active_amount`      decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'Polygon 跨链 solo 余额',
    `f_polygon_pending_withdraw`        decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'Polygon 等待取回',
    `f_polygon_pending_withdraw_reward` decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'Polygon 等待取回收益',
    `f_polygon_claimed_reward`          decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'Polygon 已领取收益',
    `f_polygon_pending_reward`          decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'Polygon 待领取收益',
    `f_user_pending_deposit`            decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '用户 待存入本金',
    `f_heco_pending_deposit`            decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'Heco 待存入本金',
    `f_bsc_pending_deposit`             decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'BSC 待存入本金',
    `f_polygon_pending_deposit`         decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'Polygon 待存入本金',
    `f_create_time`                     bigint(20) NOT NULL DEFAULT '0' COMMENT '创建时间',
    `f_modify_time`                     bigint(20) NOT NULL DEFAULT '0' COMMENT '更新时间',
    PRIMARY KEY (`f_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COMMENT='矿池总账';

-- ----------------------------
-- Table structure for t_margin_lp_default_account
-- ----------------------------
DROP TABLE IF EXISTS `t_margin_lp_default_account`;
CREATE TABLE `t_margin_lp_default_account`
(
    `f_id`                  bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '自增主键',
    `f_chain`               varchar(255) NOT NULL DEFAULT '' COMMENT '链名称',
    `f_margin_address`      varchar(255) NOT NULL DEFAULT '' COMMENT '保证金合约地址',
    `f_margin_account_id`   bigint(20) NOT NULL DEFAULT '0' COMMENT '保证金转账用户id',
    `f_target_pool_address` varchar(255) NOT NULL DEFAULT '' COMMENT '标的地址',
    `f_token0_address`      varchar(255) NOT NULL DEFAULT '' COMMENT 'token0地址',
    `f_token1_address`      varchar(255) NOT NULL DEFAULT '' COMMENT 'token1地址',
    `f_platform`            varchar(255) NOT NULL DEFAULT '' COMMENT '平台名称',
    `f_pool_name`           varchar(255) NOT NULL DEFAULT '' COMMENT '池子名称',
    `f_pool_symbol`         varchar(255) NOT NULL DEFAULT '' COMMENT '池子标识',
    `f_exchange_account_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '交易所账号转账用户id',
    `f_remark`              varchar(255) NOT NULL DEFAULT '' COMMENT '备注',
    `f_is_delete`           tinyint(4) NOT NULL DEFAULT '0' COMMENT '是否删除',
    `f_create_time`         timestamp    NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `f_update_time`         timestamp    NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`f_id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COMMENT='保证金默认转账账户';

-- ----------------------------
-- Table structure for t_margin_preparing_sub_task
-- ----------------------------
DROP TABLE IF EXISTS `t_margin_preparing_sub_task`;
CREATE TABLE `t_margin_preparing_sub_task`
(
    `f_id`               bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '自增主键',
    `f_task_id`          bigint(20) NOT NULL DEFAULT '0' COMMENT '任务Id',
    `f_lp_address`       varchar(128)    NOT NULL DEFAULT '' COMMENT 'lp合约地址',
    `f_lp_currency_pair` varchar(256)    NOT NULL DEFAULT '' COMMENT 'lp对应的币对',
    `f_currency`         varchar(128)    NOT NULL DEFAULT '' COMMENT '货币类型',
    `f_token_address`    varchar(128)    NOT NULL DEFAULT '' COMMENT 'token 地址',
    `f_chain`            varchar(64)     NOT NULL DEFAULT '' COMMENT 'chain',
    `f_amount`           decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '金额',
    `f_type`             varchar(128)    NOT NULL DEFAULT '' COMMENT '任务类型',
    `f_status`           varchar(128)    NOT NULL DEFAULT '' COMMENT '任务状态',
    `f_remark`           varchar(255)    NOT NULL DEFAULT '' COMMENT '备注',
    `f_impermanent_loss` decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '无常损失',
    `f_floating_amount`  decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '上浮金额',
    `f_margin_balance`   decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '保证金余额',
    `f_is_delete`        tinyint(4) NOT NULL DEFAULT '0' COMMENT '是否删除',
    `f_create_time`      timestamp       NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `f_update_time`      timestamp       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`f_id`),
    KEY                  `idx_task_id` (`f_task_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=129 DEFAULT CHARSET=utf8mb4 COMMENT='备资子任务表';

-- ----------------------------
-- Table structure for t_margin_preparing_task
-- ----------------------------
DROP TABLE IF EXISTS `t_margin_preparing_task`;
CREATE TABLE `t_margin_preparing_task`
(
    `f_id`           bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '自增主键',
    `f_biz_type`     varchar(128) NOT NULL DEFAULT '' COMMENT '业务类型',
    `f_status`       varchar(64)  NOT NULL DEFAULT '' COMMENT '状态',
    `f_third_biz_no` varchar(128) NOT NULL DEFAULT '' COMMENT '调用方业务单号',
    `f_app_id`       varchar(255) NOT NULL DEFAULT '' COMMENT '调用方',
    `f_lp_list`      json                  DEFAULT NULL COMMENT 'lp列表',
    `f_remark`       varchar(1024)         DEFAULT NULL COMMENT 'remark',
    `f_is_delete`    tinyint(4) NOT NULL DEFAULT '0' COMMENT '是否删除',
    `f_create_time`  timestamp    NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `f_update_time`  timestamp    NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`f_id`),
    UNIQUE KEY `uniq_biz_no_app_id_biz_type` (`f_third_biz_no`,`f_app_id`,`f_biz_type`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=109 DEFAULT CHARSET=utf8mb4 COMMENT='备资任务表';

-- ----------------------------
-- Table structure for t_margin_transfer_info
-- ----------------------------
DROP TABLE IF EXISTS `t_margin_transfer_info`;
CREATE TABLE `t_margin_transfer_info`
(
    `f_id`                bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '自增主键',
    `f_transfer_task_id`  bigint(20) NOT NULL DEFAULT '0' COMMENT '转账任务id',
    `f_from_address`      varchar(255)    NOT NULL DEFAULT '' COMMENT 'from address',
    `f_to_address`        varchar(255)    NOT NULL DEFAULT '' COMMENT 'to address',
    `f_from_account`      varchar(255)    NOT NULL DEFAULT '' COMMENT 'from account',
    `f_to_account`        varchar(255)    NOT NULL DEFAULT '' COMMENT 'to account',
    `f_amount`            decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '交易金额',
    `f_chain`             varchar(64)     NOT NULL DEFAULT '' COMMENT '链名称',
    `f_chain_id`          int(20) NOT NULL DEFAULT '0' COMMENT '链Id',
    `f_tx_hash`           varchar(255)    NOT NULL DEFAULT '' COMMENT '交易hash',
    `f_tx_time`           bigint(20) NOT NULL DEFAULT '0' COMMENT '交易时间',
    `f_cex_order_no`      varchar(255)    NOT NULL DEFAULT '' COMMENT 'cex订单号',
    `f_status`            varchar(255)    NOT NULL DEFAULT '' COMMENT '状态',
    `f_type`              varchar(128)    NOT NULL DEFAULT '0' COMMENT '类型',
    `f_fee_amount`        decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '交易手续费',
    `f_gas_amount`        decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '链上矿工费',
    `f_third_task_id`     varchar(64)     NOT NULL DEFAULT '' COMMENT '划转服务 任务Id',
    `f_third_transfer_id` varchar(64)     NOT NULL DEFAULT '' COMMENT '划转服务 交易Id',
    `f_third_type`        varchar(64)     NOT NULL DEFAULT '' COMMENT '划转服务 类型',
    `f_create_time`       timestamp       NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `f_update_time`       timestamp       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`f_id`),
    KEY                   `idx_task_id` (`f_transfer_task_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COMMENT='转账交易信息表';

-- ----------------------------
-- Table structure for t_margin_transfer_task
-- ----------------------------
DROP TABLE IF EXISTS `t_margin_transfer_task`;
CREATE TABLE `t_margin_transfer_task`
(
    `f_id`                     bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '自增主键',
    `f_preparing_sub_task_id`  bigint(20) NOT NULL DEFAULT '0' COMMENT '备资 子任务id',
    `f_from_account_id`        bigint(20) NOT NULL DEFAULT '0' COMMENT 'from transfer account id',
    `f_to_account_id`          bigint(20) NOT NULL DEFAULT '0' COMMENT 'to tarnsfer account id',
    `f_amount`                 decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '金额',
    `f_status`                 varchar(64)     NOT NULL DEFAULT '' COMMENT '状态',
    `f_priority`               int(4) NOT NULL DEFAULT '0' COMMENT '优先级',
    `f_type`                   varchar(128)    NOT NULL DEFAULT '0' COMMENT '类型',
    `f_currency`               varchar(64)     NOT NULL DEFAULT '' COMMENT '货币',
    `f_third_task_id`          varchar(128)    NOT NULL DEFAULT '' COMMENT '划转服务任务标识',
    `f_third_from_currency_id` varchar(64)     NOT NULL DEFAULT '' COMMENT '外部货币标识 from',
    `f_third_to_currency_id`   varchar(128)    NOT NULL DEFAULT '' COMMENT '外部货币标识 to',
    `f_is_sync_info`           int(4) NOT NULL DEFAULT '0' COMMENT '是否已同步交易信息',
    `f_is_delete`              tinyint(4) NOT NULL DEFAULT '0' COMMENT '是否删除',
    `f_transfer_submit_time`   bigint(20) NOT NULL DEFAULT '0' COMMENT '转账提交时间',
    `f_create_time`            timestamp       NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `f_update_time`            timestamp       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`f_id`),
    KEY                        `idx_sub_task_id` (`f_preparing_sub_task_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COMMENT='转账任务表';

-- ----------------------------
-- Table structure for t_notification
-- ----------------------------
DROP TABLE IF EXISTS `t_notification`;
CREATE TABLE `t_notification`
(
    `f_id`                 bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_title`              varchar(256) NOT NULL DEFAULT '' COMMENT '标题',
    `f_title_en`           varchar(256) NOT NULL DEFAULT '' COMMENT '英文标题',
    `f_content`            text COMMENT '内容',
    `f_content_en`         text COMMENT '英文内容',
    `f_enable`             tinyint(4) NOT NULL DEFAULT '0' COMMENT '已上线',
    `f_first_publish_time` bigint(20) NOT NULL DEFAULT '0' COMMENT '首次发布时间',
    `f_deleted`            tinyint(4) NOT NULL DEFAULT '0' COMMENT '已删除',
    `f_creator`            bigint(20) NOT NULL DEFAULT '0' COMMENT '创建人id',
    `f_creator_name`       varchar(64)  NOT NULL DEFAULT '' COMMENT '创建人姓名',
    `f_create_time`        bigint(20) NOT NULL DEFAULT '0' COMMENT '创建时间',
    `f_modifier`           bigint(20) NOT NULL DEFAULT '0' COMMENT '修改人id',
    `f_modifier_name`      varchar(64)  NOT NULL DEFAULT '' COMMENT '修改人姓名',
    `f_modify_time`        bigint(20) NOT NULL DEFAULT '0' COMMENT '更新时间',
    PRIMARY KEY (`f_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COMMENT='公告';

-- ----------------------------
-- Table structure for t_operation_log
-- ----------------------------
DROP TABLE IF EXISTS `t_operation_log`;
CREATE TABLE `t_operation_log`
(
    `f_id`               bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_type`             varchar(64) NOT NULL DEFAULT '' COMMENT '操作类型',
    `f_operation_id`     bigint(20) NOT NULL DEFAULT '0' COMMENT '操作id',
    `f_old_data`         text COMMENT '旧数据',
    `f_new_data`         text COMMENT '新数据',
    `f_transaction_hash` text COMMENT '交易hash',
    `f_status`           varchar(64) NOT NULL DEFAULT '' COMMENT '操作状态',
    `f_modifier`         bigint(20) NOT NULL DEFAULT '0' COMMENT '修改人id',
    `f_modifier_name`    varchar(64) NOT NULL DEFAULT '' COMMENT '修改人姓名',
    `f_modify_time`      bigint(20) NOT NULL DEFAULT '0' COMMENT '更新时间',
    PRIMARY KEY (`f_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1030 DEFAULT CHARSET=utf8mb4 COMMENT='操作日志';

-- ----------------------------
-- Table structure for t_pool
-- ----------------------------
DROP TABLE IF EXISTS `t_pool`;
CREATE TABLE `t_pool`
(
    `f_id`                    bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_p_id`                  bigint(20) NOT NULL DEFAULT '0' COMMENT '合约-中心化映射id',
    `f_name`                  varchar(64)     NOT NULL DEFAULT '' COMMENT '矿池名',
    `f_group_id`              bigint(20) NOT NULL DEFAULT '0' COMMENT '矿池分类id',
    `f_chain_type`            varchar(64)     NOT NULL DEFAULT '' COMMENT '链',
    `f_type`                  varchar(64)     NOT NULL DEFAULT '' COMMENT '矿池类型',
    `f_platform_type`         varchar(100)    NOT NULL DEFAULT '' COMMENT 'single/lp',
    `f_tag_id`                bigint(20) NOT NULL DEFAULT '0' COMMENT '矿池标签id',
    `f_risk_level`            tinyint(4) NOT NULL DEFAULT '1' COMMENT '风险等级，低风险1，中风险2，高风险3',
    `f_logo1`                 varchar(256)    NOT NULL DEFAULT '' COMMENT 'logo图片',
    `f_logo2`                 varchar(256)    NOT NULL DEFAULT '' COMMENT 'logo图片',
    `f_introduction_cn`       varchar(256)    NOT NULL DEFAULT '' COMMENT '中文介绍',
    `f_introduction_en`       varchar(256)    NOT NULL DEFAULT '' COMMENT '英文介绍',
    `f_address`               varchar(64)     NOT NULL DEFAULT '' COMMENT '投入矿池地址',
    `f_input_token`           varchar(64)     NOT NULL DEFAULT '' COMMENT '投入币种名称',
    `f_input_token_precision` bigint(20) NOT NULL DEFAULT '0' COMMENT '投入币种精度',
    `f_input_address`         varchar(64)     NOT NULL DEFAULT '' COMMENT '投入币种地址',
    `f_input_amount`          decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '已投额度',
    `f_total_amount`          decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '币种总额',
    `f_pending_reward_amount` decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '待领取收益',
    `f_pending_reward_time`   bigint(20) NOT NULL DEFAULT '0' COMMENT '待领取收益更新时间',
    `f_min_input_amount`      decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '最小可投额度',
    `f_strategy_id`           bigint(20) NOT NULL DEFAULT '0' COMMENT '关联策略',
    `f_apy`                   decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '年化APY上浮百分比',
    `f_real_apy`              decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '年化APY，实际值',
    `f_view_apy`              decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '年化APY，展示值',
    `f_enabled`               tinyint(4) NOT NULL DEFAULT '0' COMMENT '是否上架',
    `f_running`               tinyint(4) NOT NULL DEFAULT '0' COMMENT '是否正常',
    `f_min_withdraw_ratio`    decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '最小取回本金比例',
    `f_auto_swap`             tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否自动swap',
    `f_claim_internal`        bigint(20) NOT NULL DEFAULT '0' COMMENT '取回时间间隔',
    `f_creator`               bigint(20) NOT NULL DEFAULT '0' COMMENT '创建人id',
    `f_creator_name`          varchar(64)     NOT NULL DEFAULT '' COMMENT '创建人姓名',
    `f_create_time`           bigint(20) NOT NULL DEFAULT '0' COMMENT '创建时间',
    `f_modifier`              bigint(20) NOT NULL DEFAULT '0' COMMENT '修改人id',
    `f_modifier_name`         varchar(64)     NOT NULL DEFAULT '' COMMENT '修改人姓名',
    `f_modify_time`           bigint(20) NOT NULL DEFAULT '0' COMMENT '更新时间',
    `f_re_amount`             decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '小re阈值',
    `f_price_volatility`      decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '波动率风险值',
    PRIMARY KEY (`f_id`),
    KEY                       `idx_name` (`f_name`),
    KEY                       `idx_group` (`f_group_id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COMMENT='矿池配置';

-- ----------------------------
-- Table structure for t_pool_apy_record
-- ----------------------------
DROP TABLE IF EXISTS `t_pool_apy_record`;
CREATE TABLE `t_pool_apy_record`
(
    `f_id`          bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '数据id',
    `f_address`     varchar(64)     NOT NULL DEFAULT '' COMMENT '矿池地址',
    `f_pid`         int(11) NOT NULL DEFAULT '0' COMMENT '矿池id',
    `f_apy`         decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '年化APY，上浮比例',
    `f_real_apy`    decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '年化APY，实际值',
    `f_view_apy`    decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '年化APY，展示值',
    `f_create_time` bigint(20) NOT NULL DEFAULT '0' COMMENT '记录（当前）时间',
    PRIMARY KEY (`f_id`),
    UNIQUE KEY `uniq_pid_and_create_time` (`f_pid`,`f_create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='APY 历史记录';

-- ----------------------------
-- Table structure for t_pool_group
-- ----------------------------
DROP TABLE IF EXISTS `t_pool_group`;
CREATE TABLE `t_pool_group`
(
    `f_id`            bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_cn_name`       varchar(64)  NOT NULL DEFAULT '' COMMENT '分类名-中文',
    `f_en_name`       varchar(64)  NOT NULL DEFAULT '' COMMENT '分类名-英文',
    `f_cn_desc`       varchar(256) NOT NULL DEFAULT '' COMMENT '描述-中文',
    `f_en_desc`       varchar(256) NOT NULL DEFAULT '' COMMENT '描述-英文',
    `f_enable`        tinyint(4) NOT NULL DEFAULT '0' COMMENT '已上线,1上线，0下线',
    `f_deleted`       tinyint(4) NOT NULL DEFAULT '0' COMMENT '已删除',
    `f_creator`       bigint(20) NOT NULL DEFAULT '0' COMMENT '创建人id',
    `f_creator_name`  varchar(64)  NOT NULL DEFAULT '' COMMENT '创建人姓名',
    `f_create_time`   bigint(20) NOT NULL DEFAULT '0' COMMENT '创建时间',
    `f_modifier`      bigint(20) NOT NULL DEFAULT '0' COMMENT '修改人id',
    `f_modifier_name` varchar(64)  NOT NULL DEFAULT '' COMMENT '修改人姓名',
    `f_modify_time`   bigint(20) NOT NULL DEFAULT '0' COMMENT '更新时间',
    PRIMARY KEY (`f_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COMMENT='矿池分类';

-- ----------------------------
-- Table structure for t_pool_output
-- ----------------------------
DROP TABLE IF EXISTS `t_pool_output`;
CREATE TABLE `t_pool_output`
(
    `f_id`             bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_pool_id`        bigint(20) NOT NULL DEFAULT '0' COMMENT '矿池id',
    `f_chain_type`     varchar(64)     NOT NULL DEFAULT '' COMMENT '公链类型：Heco、BSC',
    `f_output_token`   varchar(64)     NOT NULL DEFAULT '0' COMMENT '产出币种',
    `f_output_address` varchar(64)     NOT NULL DEFAULT '0' COMMENT '产出地址',
    `f_output_amount`  decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '产出额度',
    `f_creator`        bigint(20) NOT NULL DEFAULT '0' COMMENT '创建人id',
    `f_creator_name`   varchar(64)     NOT NULL DEFAULT '' COMMENT '创建人姓名',
    `f_create_time`    bigint(20) NOT NULL DEFAULT '0' COMMENT '创建时间',
    `f_modifier`       bigint(20) NOT NULL DEFAULT '0' COMMENT '修改人id',
    `f_modifier_name`  varchar(64)     NOT NULL DEFAULT '' COMMENT '修改人姓名',
    `f_modify_time`    bigint(20) NOT NULL DEFAULT '0' COMMENT '更新时间',
    PRIMARY KEY (`f_id`),
    KEY                `idx_address` (`f_output_address`)
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COMMENT='矿池产出';

-- ----------------------------
-- Table structure for t_recommend_setting
-- ----------------------------
DROP TABLE IF EXISTS `t_recommend_setting`;
CREATE TABLE `t_recommend_setting`
(
    `f_id`            bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_pool_type`     varchar(64)  NOT NULL DEFAULT '' COMMENT '矿池类型',
    `f_pool_id`       bigint(20) NOT NULL DEFAULT '0' COMMENT '矿池id',
    `f_title_cn`      varchar(64)  NOT NULL DEFAULT '' COMMENT '中文标题',
    `f_title_en`      varchar(64)  NOT NULL DEFAULT '' COMMENT '英文标题',
    `f_subtitle_cn`   varchar(256) NOT NULL DEFAULT '' COMMENT '中文副标题',
    `f_subtitle_en`   varchar(256) NOT NULL DEFAULT '' COMMENT '英文副标题',
    `f_sort`          bigint(20) NOT NULL DEFAULT '0' COMMENT '排序序号',
    `f_enable`        tinyint(4) NOT NULL DEFAULT '0' COMMENT '已上线',
    `f_deleted`       tinyint(4) NOT NULL DEFAULT '0' COMMENT '已删除',
    `f_creator`       bigint(20) NOT NULL DEFAULT '0' COMMENT '创建人id',
    `f_creator_name`  varchar(64)  NOT NULL DEFAULT '' COMMENT '创建人姓名',
    `f_create_time`   bigint(20) NOT NULL DEFAULT '0' COMMENT '创建时间',
    `f_modifier`      bigint(20) NOT NULL DEFAULT '0' COMMENT '修改人id',
    `f_modifier_name` varchar(64)  NOT NULL DEFAULT '' COMMENT '修改人姓名',
    `f_modify_time`   bigint(20) NOT NULL DEFAULT '0' COMMENT '更新时间',
    PRIMARY KEY (`f_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COMMENT='推荐配置';

-- ----------------------------
-- Table structure for t_record_margin
-- ----------------------------
DROP TABLE IF EXISTS `t_record_margin`;
CREATE TABLE `t_record_margin`
(
    `f_id`              bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_chain_type`      varchar(256)    NOT NULL DEFAULT '' COMMENT 'chain name',
    `f_account_addr`    varchar(256)    NOT NULL DEFAULT '' COMMENT '账户地址',
    `f_token_addr`      varchar(256)    NOT NULL DEFAULT '' COMMENT '代币地址',
    `f_token_symbol`    varchar(256)    NOT NULL DEFAULT '' COMMENT '代币符号',
    `f_amount`          decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '数量',
    `f_trx_hash`        varchar(256)    NOT NULL DEFAULT '' COMMENT '交易 hash',
    `f_trx_uid_or_addr` varchar(256)    NOT NULL DEFAULT '' COMMENT '转账地址/UID',
    `f_trx_status`      varchar(256)    NOT NULL DEFAULT '' COMMENT '状态',
    `f_trx_type`        varchar(256)    NOT NULL DEFAULT '' COMMENT '进出账类型',
    `f_trx_direction`   varchar(256)    NOT NULL DEFAULT '' COMMENT '操作方向，转出转入',
    `f_create_time`     bigint(20) NOT NULL DEFAULT '0' COMMENT '创建时间',
    `f_modify_time`     bigint(20) NOT NULL DEFAULT '0' COMMENT '更新时间',
    PRIMARY KEY (`f_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COMMENT='保证金流水';

-- ----------------------------
-- Table structure for t_record_margin_user_withdraw
-- ----------------------------
DROP TABLE IF EXISTS `t_record_margin_user_withdraw`;
CREATE TABLE `t_record_margin_user_withdraw`
(
    `f_id`              bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_task_mark`       bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '批次编码 timestamp',
    `f_type`            varchar(256)    NOT NULL DEFAULT '' COMMENT '数据类型 lp withdraw out',
    `f_eid`             varchar(256)    NOT NULL DEFAULT '' COMMENT '标记 id',
    `f_status`          varchar(256)    NOT NULL DEFAULT '' COMMENT 'status',
    `f_val`             varchar(256)    NOT NULL DEFAULT '',
    `f_create_time`     bigint(20) NOT NULL DEFAULT '0' COMMENT '创建时间',
    `f_modify_time`     bigint(20) NOT NULL DEFAULT '0' COMMENT '更新时间',
    `f_withdraw_amount` decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '申请取回',
    `f_reward_amount`   decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '取回收益',
    `f_chain_type`      varchar(255)    NOT NULL DEFAULT '',
    `f_ledger_updated`  tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否更新至账本',
    `f_actual_amount`   decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '取回总额，包含平台收益',
    PRIMARY KEY (`f_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COMMENT='平无常记录表';

-- ----------------------------
-- Table structure for t_record_platform_income
-- ----------------------------
DROP TABLE IF EXISTS `t_record_platform_income`;
CREATE TABLE `t_record_platform_income`
(
    `f_id`              bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_chain_type`      varchar(256)    NOT NULL DEFAULT '' COMMENT 'chain name',
    `f_account_addr`    varchar(256)    NOT NULL DEFAULT '' COMMENT '账户地址',
    `f_token_addr`      varchar(256)    NOT NULL DEFAULT '' COMMENT '代币地址',
    `f_token_symbol`    varchar(256)    NOT NULL DEFAULT '' COMMENT '代币符号',
    `f_amount`          decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '数量',
    `f_trx_hash`        varchar(256)    NOT NULL DEFAULT '' COMMENT '交易 hash',
    `f_trx_uid_or_addr` varchar(256)    NOT NULL DEFAULT '' COMMENT '转账地址/UID',
    `f_trx_status`      varchar(256)    NOT NULL DEFAULT '' COMMENT '状态',
    `f_trx_type`        varchar(256)    NOT NULL DEFAULT '' COMMENT '进出账类型',
    `f_trx_direction`   varchar(256)    NOT NULL DEFAULT '' COMMENT '操作方向，转出转入',
    `f_create_time`     bigint(20) NOT NULL DEFAULT '0' COMMENT '创建时间',
    `f_modify_time`     bigint(20) NOT NULL DEFAULT '0' COMMENT '更新时间',
    PRIMARY KEY (`f_id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COMMENT='平台收益流水';

-- ----------------------------
-- Table structure for t_record_platform_manage_fee
-- ----------------------------
DROP TABLE IF EXISTS `t_record_platform_manage_fee`;
CREATE TABLE `t_record_platform_manage_fee`
(
    `f_id`              bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_chain_type`      varchar(256)    NOT NULL DEFAULT '' COMMENT 'chain name',
    `f_account_addr`    varchar(256)    NOT NULL DEFAULT '' COMMENT '账户地址',
    `f_token_addr`      varchar(256)    NOT NULL DEFAULT '' COMMENT '代币地址',
    `f_token_symbol`    varchar(256)    NOT NULL DEFAULT '' COMMENT '代币符号',
    `f_amount`          decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '数量',
    `f_trx_hash`        varchar(256)    NOT NULL DEFAULT '' COMMENT '交易 hash',
    `f_trx_uid_or_addr` varchar(256)    NOT NULL DEFAULT '' COMMENT '转账地址/UID',
    `f_trx_status`      varchar(256)    NOT NULL DEFAULT '' COMMENT '状态',
    `f_trx_type`        varchar(256)    NOT NULL DEFAULT '' COMMENT '进出账类型',
    `f_trx_direction`   varchar(256)    NOT NULL DEFAULT '' COMMENT '操作方向，转出转入',
    `f_create_time`     bigint(20) NOT NULL DEFAULT '0' COMMENT '创建时间',
    `f_modify_time`     bigint(20) NOT NULL DEFAULT '0' COMMENT '更新时间',
    PRIMARY KEY (`f_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COMMENT='平台管理费流水';

-- ----------------------------
-- Table structure for t_snapshot_cross_chain_comission
-- ----------------------------
DROP TABLE IF EXISTS `t_snapshot_cross_chain_comission`;
CREATE TABLE `t_snapshot_cross_chain_comission`
(
    `f_id`            bigint(20) unsigned NOT NULL AUTO_INCREMENT,
    `f_snapshot_time` bigint(20) NOT NULL DEFAULT '0' COMMENT '快照时间',
    `f_symbol`        varchar(100)    NOT NULL DEFAULT '' COMMENT '币种名',
    `f_amount`        decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '币种数量',
    `f_value`         decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '币种价值',
    `f_date_type`     int(20) NOT NULL DEFAULT '1' COMMENT '1为短时间快照，2为长时间快照',
    PRIMARY KEY (`f_id`)
) ENGINE=InnoDB;

-- ----------------------------
-- Table structure for t_snapshot_impermanence_estimate_loss
-- ----------------------------
DROP TABLE IF EXISTS `t_snapshot_impermanence_estimate_loss`;
CREATE TABLE `t_snapshot_impermanence_estimate_loss`
(
    `f_id`                                  bigint(20) unsigned NOT NULL AUTO_INCREMENT,
    `f_snapshot_time`                       bigint(20) NOT NULL DEFAULT '0' COMMENT '快照时间',
    `f_lp_name`                             varchar(100)    NOT NULL DEFAULT '' COMMENT 'lp币对的名字',
    `f_lp_amount`                           decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'lp币对的数量',
    `f_lp_value`                            decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'lp币对的价值',
    `f_init_token0_amount`                  decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '初始token0数量',
    `f_init_token0_value`                   decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '初始token0价值',
    `f_init_token1_amount`                  decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '初始token1数量',
    `f_init_token1_value`                   decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '初始token1价值',
    `f_real_time_token0_amount`             decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '当前token0数量',
    `f_real_time_token0_value`              decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '当前token0价值',
    `f_real_time_token1_amount`             decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '当前token1数量',
    `f_real_time_token1_value`              decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '当前token1价值',
    `f_impermanence_token0_amount`          decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '无常损失token0数量',
    `f_impermanence_token0_value`           decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '无常损失token0价值',
    `f_impermanence_token1_amount`          decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '无常损失token1数量',
    `f_impermanence_token1_value`           decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '无常损失token1价值',
    `f_impermanence_token0_value_rise_rate` decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'token0无常损失上浮比例',
    `f_impermanence_token1_value_rise_rate` decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'token1无常损失上浮比例',
    `f_date_type`                           int(20) NOT NULL DEFAULT '1',
    PRIMARY KEY (`f_id`)
) ENGINE=InnoDB;

-- ----------------------------
-- Table structure for t_snapshot_impermanence_loss
-- ----------------------------
DROP TABLE IF EXISTS `t_snapshot_impermanence_loss`;
CREATE TABLE `t_snapshot_impermanence_loss`
(
    `f_id`                 bigint(20) unsigned NOT NULL AUTO_INCREMENT,
    `f_snapshot_time`      bigint(20) NOT NULL DEFAULT '0' COMMENT '快照时间',
    `f_impermanence_value` decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '无常损失',
    `f_cover_value`        decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '对冲收益',
    `f_all_value`          decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '总收益',
    `f_date_type`          int(20) NOT NULL DEFAULT '1' COMMENT '1为短时间快照，2为长时间快照',
    PRIMARY KEY (`f_id`)
) ENGINE=InnoDB;

-- ----------------------------
-- Table structure for t_snapshot_in_out
-- ----------------------------
DROP TABLE IF EXISTS `t_snapshot_in_out`;
CREATE TABLE `t_snapshot_in_out`
(
    `f_id`            bigint(20) unsigned NOT NULL AUTO_INCREMENT,
    `f_snapshot_time` bigint(20) NOT NULL DEFAULT '0' COMMENT '快照时间',
    `f_pool_name`     varchar(100)    NOT NULL DEFAULT '' COMMENT '矿池名字',
    `f_symbol`        varchar(100)    NOT NULL DEFAULT '' COMMENT '币种名',
    `f_chain_type`    varchar(100)    NOT NULL DEFAULT '' COMMENT '支持链',
    `f_amount`        decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '净流入数量',
    `f_value`         decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '净流入价值',
    `f_in_amount`     decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '流入数量',
    `f_in_value`      decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '流入价值',
    `f_out_amount`    decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '流出数量',
    `f_out_value`     decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '流出价值',
    `f_date_type`     int(20) NOT NULL DEFAULT '1' COMMENT '1为短时间快照，2为长时间快照',
    PRIMARY KEY (`f_id`)
) ENGINE=InnoDB;

-- ----------------------------
-- Table structure for t_snapshot_platfrom_profit
-- ----------------------------
DROP TABLE IF EXISTS `t_snapshot_platfrom_profit`;
CREATE TABLE `t_snapshot_platfrom_profit`
(
    `f_id`            bigint(20) unsigned NOT NULL AUTO_INCREMENT,
    `f_snapshot_time` bigint(20) NOT NULL DEFAULT '0' COMMENT '快照时间',
    `f_symbol`        varchar(100)    NOT NULL DEFAULT '' COMMENT '币种',
    `f_value`         decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '币种价值',
    `f_date_type`     int(20) NOT NULL DEFAULT '1' COMMENT '1为短时间快照，2为长时间快照',
    PRIMARY KEY (`f_id`)
) ENGINE=InnoDB;

-- ----------------------------
-- Table structure for t_snapshot_pool_apy
-- ----------------------------
DROP TABLE IF EXISTS `t_snapshot_pool_apy`;
CREATE TABLE `t_snapshot_pool_apy`
(
    `f_id`            bigint(20) unsigned NOT NULL AUTO_INCREMENT,
    `f_snapshot_time` bigint(20) NOT NULL DEFAULT '0' COMMENT '快照时间',
    `f_pool_name`     varchar(100)    NOT NULL DEFAULT '' COMMENT '矿池名字',
    `f_chainType`     varchar(100)    NOT NULL DEFAULT '' COMMENT '支持链',
    `f_value`         decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '年化率',
    `f_date_type`     int(20) NOT NULL DEFAULT '1' COMMENT '1为短时间快照，2为长时间快照',
    PRIMARY KEY (`f_id`)
) ENGINE=InnoDB;

-- ----------------------------
-- Table structure for t_snapshot_stratey_profit
-- ----------------------------
DROP TABLE IF EXISTS `t_snapshot_stratey_profit`;
CREATE TABLE `t_snapshot_stratey_profit`
(
    `f_id`            bigint(20) unsigned NOT NULL AUTO_INCREMENT,
    `f_snapshot_time` bigint(20) NOT NULL DEFAULT '0' COMMENT '快照时间',
    `f_strategy_name` varchar(100)    NOT NULL DEFAULT '' COMMENT '策略名',
    `f_chain_type`    varchar(100)    NOT NULL DEFAULT '' COMMENT '支持链',
    `f_value`         decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '收益',
    `f_date_type`     int(20) NOT NULL DEFAULT '1' COMMENT '1为短时间快照，2为长时间快照',
    PRIMARY KEY (`f_id`)
) ENGINE=InnoDB;

-- ----------------------------
-- Table structure for t_snapshot_target_monitor
-- ----------------------------
DROP TABLE IF EXISTS `t_snapshot_target_monitor`;
CREATE TABLE `t_snapshot_target_monitor`
(
    `f_id`            bigint(20) unsigned NOT NULL AUTO_INCREMENT,
    `f_snapshot_time` bigint(20) NOT NULL DEFAULT '0' COMMENT '快照时间',
    `f_lp_name`       varchar(100)    NOT NULL DEFAULT '' COMMENT 'lp币对的名字',
    `f_project_name`  varchar(100)    NOT NULL DEFAULT '' COMMENT '项目名字',
    `f_pool_name`     varchar(100)    NOT NULL DEFAULT '' COMMENT '矿池名字',
    `f_chain_type`    varchar(100)    NOT NULL DEFAULT '' COMMENT '支持链',
    `f_lp_amount`     decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'lp币对的数量',
    `f_lp_value`      decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT 'lp币对的价值',
    `f_date_type`     int(20) NOT NULL DEFAULT '1' COMMENT '1为短时间快照，2为长时间快照',
    PRIMARY KEY (`f_id`)
) ENGINE=InnoDB;

-- ----------------------------
-- Table structure for t_snapshot_target_profit
-- ----------------------------
DROP TABLE IF EXISTS `t_snapshot_target_profit`;
CREATE TABLE `t_snapshot_target_profit`
(
    `f_id`            bigint(20) unsigned NOT NULL AUTO_INCREMENT,
    `f_snapshot_time` bigint(20) NOT NULL DEFAULT '0' COMMENT '快照时间',
    `f_lp_name`       varchar(100)    NOT NULL DEFAULT '' COMMENT 'lp币对的名字',
    `f_project_name`  varchar(100)    NOT NULL DEFAULT '' COMMENT '项目名字',
    `f_pool_name`     varchar(100)    NOT NULL DEFAULT '' COMMENT '矿池名字',
    `f_chain_type`    varchar(100)    NOT NULL DEFAULT '' COMMENT '支持链',
    `f_value`         decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '收益',
    `f_date_type`     int(20) NOT NULL DEFAULT '1' COMMENT '1为短时间快照，2为长时间快照',
    PRIMARY KEY (`f_id`)
) ENGINE=InnoDB;

-- ----------------------------
-- Table structure for t_snapshot_tvl
-- ----------------------------
DROP TABLE IF EXISTS `t_snapshot_tvl`;
CREATE TABLE `t_snapshot_tvl`
(
    `f_id`            bigint(20) unsigned NOT NULL AUTO_INCREMENT,
    `f_snapshot_time` bigint(20) NOT NULL DEFAULT '0' COMMENT '快照时间',
    `f_pool_name`     varchar(100)    NOT NULL DEFAULT '' COMMENT '矿池名字',
    `f_symbol`        varchar(100)    NOT NULL DEFAULT '' COMMENT '币种名',
    `f_chain_type`    varchar(100)    NOT NULL DEFAULT '' COMMENT '支持链',
    `f_amount`        decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '币种数量',
    `f_value`         decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '币种价值',
    `f_date_type`     int(20) NOT NULL DEFAULT '0' COMMENT '1为短时间快照，2为长时间快照',
    PRIMARY KEY (`f_id`)
) ENGINE=InnoDB;

-- ----------------------------
-- Table structure for t_strategy
-- ----------------------------
DROP TABLE IF EXISTS `t_strategy`;
CREATE TABLE `t_strategy`
(
    `f_id`            bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_name`          varchar(64) NOT NULL DEFAULT '' COMMENT '策略名',
    `f_type`          varchar(64) NOT NULL DEFAULT '' COMMENT '策略类型',
    `f_address`       varchar(64)          DEFAULT '' COMMENT '策略地址',
    `f_status`        varchar(32) NOT NULL DEFAULT '' COMMENT '状态',
    `f_deleted`       tinyint(4) NOT NULL DEFAULT '0' COMMENT '已删除',
    `f_creator`       bigint(20) NOT NULL DEFAULT '0' COMMENT '创建人id',
    `f_creator_name`  varchar(64) NOT NULL DEFAULT '' COMMENT '创建人姓名',
    `f_create_time`   bigint(20) NOT NULL DEFAULT '0' COMMENT '创建时间',
    `f_modifier`      bigint(20) NOT NULL DEFAULT '0' COMMENT '修改人id',
    `f_modifier_name` varchar(64) NOT NULL DEFAULT '' COMMENT '修改人姓名',
    `f_modify_time`   bigint(20) NOT NULL DEFAULT '0' COMMENT '更新时间',
    PRIMARY KEY (`f_id`),
    KEY               `idx_name` (`f_name`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COMMENT='策略配置';

-- ----------------------------
-- Table structure for t_strategy_rule
-- ----------------------------
DROP TABLE IF EXISTS `t_strategy_rule`;
CREATE TABLE `t_strategy_rule`
(
    `f_id`              bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_sub_strategy_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '策略id',
    `f_rule_id`         bigint(20) NOT NULL DEFAULT '0' COMMENT '规则id',
    `f_chain_type`      varchar(64) NOT NULL DEFAULT '' COMMENT '公链类型',
    `f_address`         varchar(64) NOT NULL DEFAULT '' COMMENT '规则地址',
    `f_creator`         bigint(20) NOT NULL DEFAULT '0' COMMENT '创建人id',
    `f_creator_name`    varchar(64) NOT NULL DEFAULT '' COMMENT '创建人姓名',
    `f_create_time`     bigint(20) NOT NULL DEFAULT '0' COMMENT '创建时间',
    `f_modifier`        bigint(20) NOT NULL DEFAULT '0' COMMENT '修改人id',
    `f_modifier_name`   varchar(64) NOT NULL DEFAULT '' COMMENT '修改人姓名',
    `f_modify_time`     bigint(20) NOT NULL DEFAULT '0' COMMENT '更新时间',
    PRIMARY KEY (`f_id`),
    UNIQUE KEY `uniq_strategy_rule` (`f_sub_strategy_id`,`f_rule_id`)
) ENGINE=InnoDB AUTO_INCREMENT=50 DEFAULT CHARSET=utf8mb4 COMMENT='策略-规则关联';

-- ----------------------------
-- Table structure for t_sub_strategy
-- ----------------------------
DROP TABLE IF EXISTS `t_sub_strategy`;
CREATE TABLE `t_sub_strategy`
(
    `f_id`            bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_strategy_id`   bigint(20) NOT NULL DEFAULT '0' COMMENT '策略id',
    `f_s_id`          bigint(20) NOT NULL DEFAULT '0' COMMENT '合约-中心化映射id',
    `f_chain_type`    varchar(64) NOT NULL DEFAULT '' COMMENT '公链类型: Heco、BSC',
    `f_address`       varchar(256)         DEFAULT '' COMMENT '合约地址',
    `f_base`          tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否基础策略',
    `f_creator`       bigint(20) NOT NULL DEFAULT '0' COMMENT '创建人id',
    `f_creator_name`  varchar(64) NOT NULL DEFAULT '' COMMENT '创建人姓名',
    `f_create_time`   bigint(20) NOT NULL DEFAULT '0' COMMENT '创建时间',
    `f_modifier`      bigint(20) NOT NULL DEFAULT '0' COMMENT '修改人id',
    `f_modifier_name` varchar(64) NOT NULL DEFAULT '' COMMENT '修改人姓名',
    `f_modify_time`   bigint(20) NOT NULL DEFAULT '0' COMMENT '更新时间',
    PRIMARY KEY (`f_id`),
    KEY               `idx_strategy` (`f_strategy_id`)
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COMMENT='子策略关联';

-- ----------------------------
-- Table structure for t_tag
-- ----------------------------
DROP TABLE IF EXISTS `t_tag`;
CREATE TABLE `t_tag`
(
    `f_id`            bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_name_cn`       varchar(64) NOT NULL DEFAULT '' COMMENT '标签名中文',
    `f_name_en`       varchar(64) NOT NULL DEFAULT '' COMMENT '矿池名英文',
    `f_color`         varchar(64) NOT NULL DEFAULT '' COMMENT '色值',
    `f_border_color`  varchar(64) NOT NULL DEFAULT '' COMMENT '边框色值',
    `f_enable`        tinyint(4) NOT NULL DEFAULT '0' COMMENT '已上线',
    `f_deleted`       tinyint(4) NOT NULL DEFAULT '0' COMMENT '已删除',
    `f_creator`       bigint(20) NOT NULL DEFAULT '0' COMMENT '创建人id',
    `f_creator_name`  varchar(64) NOT NULL DEFAULT '' COMMENT '创建人姓名',
    `f_create_time`   bigint(20) NOT NULL DEFAULT '0' COMMENT '创建时间',
    `f_modifier`      bigint(20) NOT NULL DEFAULT '0' COMMENT '修改人id',
    `f_modifier_name` varchar(64) NOT NULL DEFAULT '' COMMENT '修改人姓名',
    `f_modify_time`   bigint(20) NOT NULL DEFAULT '0' COMMENT '更新时间',
    PRIMARY KEY (`f_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COMMENT='标签配置';

-- ----------------------------
-- Table structure for t_target_pool_info
-- ----------------------------
DROP TABLE IF EXISTS `t_target_pool_info`;
CREATE TABLE `t_target_pool_info`
(
    `f_id`                   bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_platform`             varchar(64) NOT NULL DEFAULT '' COMMENT '项目名',
    `f_chain_type`           varchar(64) NOT NULL DEFAULT '' COMMENT '公链类型：Heco、BSC',
    `f_platform_type`        varchar(64) NOT NULL DEFAULT '' COMMENT '项目类型：Single、LP ',
    `f_pool_name`            varchar(64) NOT NULL DEFAULT '' COMMENT '矿池名',
    `f_pool_type`            varchar(64) NOT NULL DEFAULT '' COMMENT '矿池类型：资金池、董事会、流动性挖矿',
    `f_pool_symbol`          varchar(64) NOT NULL DEFAULT '' COMMENT '币种',
    `f_pool_symbol_format`   varchar(64) NOT NULL DEFAULT '' COMMENT '标准币种',
    `f_pool_addr`            varchar(64) NOT NULL DEFAULT '' COMMENT '矿池地址',
    `f_token1_addr`          varchar(64) NOT NULL DEFAULT '' COMMENT 'token1地址',
    `f_token1_symbol`        varchar(64) NOT NULL DEFAULT '' COMMENT 'token1币种',
    `f_token1_symbol_format` varchar(64) NOT NULL DEFAULT '' COMMENT 'token1标准币种',
    `f_token1_name`          varchar(64) NOT NULL DEFAULT '' COMMENT 'token1名字',
    `f_token2_addr`          varchar(64) NOT NULL DEFAULT '' COMMENT 'token2地址',
    `f_token2_symbol`        varchar(64) NOT NULL DEFAULT '' COMMENT 'token2币种',
    `f_token2_symbol_format` varchar(64) NOT NULL DEFAULT '' COMMENT 'token2标准币种',
    `f_token2_name`          varchar(64) NOT NULL DEFAULT '' COMMENT 'token2名字',
    `f_output_token1`        varchar(64) NOT NULL DEFAULT '' COMMENT '输出币种1地址',
    `f_output_token1_symbol` varchar(64) NOT NULL DEFAULT '' COMMENT '输出币种1名',
    `f_output_token2`        varchar(64) NOT NULL DEFAULT '' COMMENT '输出币种2地址',
    `f_output_token2_symbol` varchar(64) NOT NULL DEFAULT '' COMMENT '输出币种2名',
    `f_original`             tinyint(4) NOT NULL DEFAULT '0' COMMENT '是否初始规则',
    `f_enable`               tinyint(4) NOT NULL DEFAULT '0' COMMENT '是否可用',
    `f_pid`                  int(11) NOT NULL DEFAULT '0' COMMENT '合约的矿池id',
    `f_rule_contract_data`   text COMMENT '规则合约部署数据',
    `f_create_time`          bigint(20) NOT NULL DEFAULT '0' COMMENT '创建时间',
    `f_update_time`          bigint(20) NOT NULL DEFAULT '0' COMMENT '更新时间',
    PRIMARY KEY (`f_id`),
    UNIQUE KEY `uniq_token` (`f_pool_addr`,`f_pool_type`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1213 DEFAULT CHARSET=utf8mb4 COMMENT='目标矿池标的的信息';

-- ----------------------------
-- Table structure for t_token_cross_chain_info
-- ----------------------------
DROP TABLE IF EXISTS `t_token_cross_chain_info`;
CREATE TABLE `t_token_cross_chain_info`
(
    `f_id`                   bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_heco_token_addr`      varchar(256) NOT NULL DEFAULT '' COMMENT 'heco 地址',
    `f_heco_token_symbol`    varchar(256) NOT NULL DEFAULT '' COMMENT 'heco 符号',
    `f_heco_decimal`         bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT 'heco 位数',
    `f_bsc_token_addr`       varchar(256) NOT NULL DEFAULT '' COMMENT 'bsc 地址',
    `f_bsc_token_symbol`     varchar(256) NOT NULL DEFAULT '' COMMENT 'bsc 符号',
    `f_bsc_decimal`          bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT 'bsc 位数',
    `f_polygon_token_addr`   varchar(256) NOT NULL DEFAULT '' COMMENT 'polygon 地址',
    `f_polygon_token_symbol` varchar(256) NOT NULL DEFAULT '' COMMENT 'polygon 符号',
    `f_polygon_decimal`      bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT 'polygon 位数',
    `f_is_cross_chain`       tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否跨链',
    `f_is_stable`            tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否稳定币',
    `f_currency`             varchar(255) NOT NULL DEFAULT '',
    `f_create_time`          bigint(20) NOT NULL DEFAULT '0' COMMENT '创建时间',
    `f_modify_time`          bigint(20) NOT NULL DEFAULT '0' COMMENT '更新时间',
    PRIMARY KEY (`f_id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COMMENT='代币跨链信息';

-- ----------------------------
-- Table structure for t_transfer_account
-- ----------------------------
DROP TABLE IF EXISTS `t_transfer_account`;
CREATE TABLE `t_transfer_account`
(
    `f_id`                bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '自增主键',
    `f_account`           varchar(255) NOT NULL DEFAULT '' COMMENT '交易所账号/链上地址',
    `f_chain_id`          int(20) NOT NULL DEFAULT '0' COMMENT '链/交易所id',
    `f_chain_name`        varchar(64)  NOT NULL DEFAULT '' COMMENT '链名称',
    `f_chain_type`        int(20) NOT NULL DEFAULT '0' COMMENT '链类型',
    `f_type`              varchar(128) NOT NULL DEFAULT '' COMMENT '账户类型',
    `f_biz_type`          varchar(128) NOT NULL DEFAULT '' COMMENT '业务类型',
    `f_third_account_id`  varchar(64)  NOT NULL DEFAULT '' COMMENT '划转服务分配的id',
    `f_third_type`        int(20) NOT NULL DEFAULT '0' COMMENT '划转服务分配用户类型',
    `f_is_master`         tinyint(4) NOT NULL DEFAULT '1' COMMENT '是否是母账户 1.是 0.否',
    `f_parent_account_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '父账户(非三方)',
    `f_owner_account_id`  bigint(20) NOT NULL DEFAULT '0' COMMENT '管理员Id',
    `f_remark`            varchar(255) NOT NULL DEFAULT '' COMMENT '备注',
    `f_is_delete`         tinyint(4) NOT NULL DEFAULT '0' COMMENT '是否删除',
    `f_create_time`       timestamp    NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `f_update_time`       timestamp    NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`f_id`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COMMENT='转账账户表';

-- ----------------------------
-- Table structure for t_user
-- ----------------------------
DROP TABLE IF EXISTS `t_user`;
CREATE TABLE `t_user`
(
    `f_id`            bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_user_name`     varchar(64) NOT NULL DEFAULT '' COMMENT '用户名',
    `f_password`      varchar(64) NOT NULL DEFAULT '' COMMENT '密码',
    `f_salt`          varchar(64) NOT NULL DEFAULT '' COMMENT '盐值',
    `f_status`        tinyint(4) NOT NULL DEFAULT '0' COMMENT '用户状态，0冻结，1正常',
    `f_creator`       bigint(20) NOT NULL DEFAULT '0' COMMENT '创建人id',
    `f_creator_name`  varchar(64) NOT NULL DEFAULT '' COMMENT '创建人姓名',
    `f_create_time`   bigint(20) NOT NULL DEFAULT '0' COMMENT '创建时间',
    `f_modifier`      bigint(20) NOT NULL DEFAULT '0' COMMENT '修改人id',
    `f_modifier_name` varchar(64) NOT NULL DEFAULT '' COMMENT '修改人姓名',
    `f_modify_time`   bigint(20) NOT NULL DEFAULT '0' COMMENT '更新时间',
    PRIMARY KEY (`f_id`),
    UNIQUE KEY `uniq_user_name` (`f_user_name`) COMMENT '用户名索引'
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COMMENT='登录用户';

-- ----------------------------
-- Table structure for t_user_transaction
-- ----------------------------
DROP TABLE IF EXISTS `t_user_transaction`;
CREATE TABLE `t_user_transaction`
(
    `f_id`                       bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_user_address`             varchar(64)     NOT NULL DEFAULT '0' COMMENT '用户地址',
    `f_pool_id`                  bigint(20) NOT NULL DEFAULT '0' COMMENT '矿池id',
    `f_input_amount`             decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '产出额度',
    `f_hash`                     varchar(70)              DEFAULT NULL COMMENT 'trx hash',
    `f_status`                   varchar(32)     NOT NULL DEFAULT '' COMMENT '状态（pending、success、fail）',
    `f_type`                     varchar(32)     NOT NULL DEFAULT '' COMMENT '操作类型,存入:deposit; 取回:withdraw; 领取奖励:reward',
    `f_create_time`              bigint(20) NOT NULL DEFAULT '0' COMMENT '创建时间',
    `f_modify_time`              bigint(20) NOT NULL DEFAULT '0' COMMENT '更新时间',
    `f_complete_time`            bigint(20) NOT NULL DEFAULT '0' COMMENT '申请通过完成时间',
    `f_withdraw_type`            varchar(132)    NOT NULL DEFAULT '' COMMENT '取回方式',
    `f_predict_ready_time`       bigint(20) NOT NULL DEFAULT '0',
    `f_claim_event_origin_count` int(11) NOT NULL DEFAULT '0' COMMENT '等待取回事件数',
    `f_claim_event_count`        int(11) NOT NULL DEFAULT '0' COMMENT '等待取回剩余事件数',
    `f_task_id`                  bigint(20) NOT NULL DEFAULT '0' COMMENT '存入事件taskId',
    `f_bsc_claimed`              tinyint(1) NOT NULL DEFAULT '0' COMMENT 'bsc是否已取回',
    `f_polygon_claimed`          tinyint(1) NOT NULL DEFAULT '0' COMMENT 'polygon是否已取回',
    PRIMARY KEY (`f_id`) USING BTREE,
    KEY                          `idx_user` (`f_user_address`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COMMENT='用户交易记录';

-- ----------------------------
-- Table structure for t_whitelist_user
-- ----------------------------
DROP TABLE IF EXISTS `t_whitelist_user`;
CREATE TABLE `t_whitelist_user`
(
    `f_id`            bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_address`       varchar(256) NOT NULL DEFAULT '' COMMENT '地址',
    `f_allowed`       tinyint(4) NOT NULL DEFAULT '0' COMMENT '能否参与',
    `f_user_type`     varchar(64)  NOT NULL DEFAULT '' COMMENT '类型',
    `f_remark`        varchar(128) NOT NULL DEFAULT '' COMMENT '备注',
    `f_chain_types`   varchar(100) NOT NULL DEFAULT '' COMMENT 'chain types',
    `f_creator`       bigint(20) NOT NULL DEFAULT '0' COMMENT '创建人id',
    `f_creator_name`  varchar(64)  NOT NULL DEFAULT '' COMMENT '创建人姓名',
    `f_create_time`   bigint(20) NOT NULL DEFAULT '0' COMMENT '创建时间',
    `f_modifier`      bigint(20) NOT NULL DEFAULT '0' COMMENT '修改人id',
    `f_modifier_name` varchar(64)  NOT NULL DEFAULT '' COMMENT '修改人姓名',
    `f_modify_time`   bigint(20) NOT NULL DEFAULT '0' COMMENT '更新时间',
    PRIMARY KEY (`f_id`),
    UNIQUE KEY `uniq_address_type` (`f_address`,`f_user_type`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COMMENT='白名单用户';

