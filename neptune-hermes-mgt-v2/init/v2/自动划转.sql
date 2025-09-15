-- 储备资金主任务表
CREATE TABLE `t_margin_preparing_task` (
                                           `f_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '自增主键',
                                           `f_biz_type` varchar(128) NOT NULL DEFAULT '' COMMENT '业务类型',
                                           `f_status` varchar(64) NOT NULL DEFAULT '' COMMENT '状态',
                                           `f_third_biz_no` varchar(128) NOT NULL DEFAULT '' COMMENT '调用方业务单号',
                                           `f_app_id` varchar(255) NOT NULL DEFAULT '' COMMENT '调用方',
                                           `f_lp_list` json NOT NULL COMMENT 'lp列表',
                                           `f_remark` varchar(1024) DEFAULT NULL COMMENT 'remark',
                                           `f_is_delete` tinyint(4) NOT NULL DEFAULT '0' COMMENT '是否删除',
                                           `f_create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                           `f_update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                           PRIMARY KEY (`f_id`),
                                           UNIQUE KEY `uniq_biz_no_app_id_biz_type` (`f_third_biz_no`,`f_app_id`, `f_biz_type`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET = utf8mb4  COMMENT='备资任务表';

-- 储备资金子任务表
CREATE TABLE `t_margin_preparing_sub_task` (
                                               `f_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '自增主键',
                                               `f_task_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '任务Id',
                                               `f_lp_address` varchar(128) NOT NULL DEFAULT '' COMMENT 'lp合约地址',
                                               `f_lp_currency_pair` varchar(256) NOT NULL DEFAULT '' COMMENT 'lp对应的币对',
                                               `f_currency` varchar(128) NOT NULL DEFAULT '' COMMENT '货币类型',
                                               `f_token_address` varchar(128) NOT NULL DEFAULT '' COMMENT 'token 地址',
                                               `f_chain` varchar(64) NOT NULL DEFAULT '' COMMENT 'chain',
                                               `f_amount` decimal(36,18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '金额',
                                               `f_type` varchar(128) NOT NULL DEFAULT '' COMMENT '任务类型',
                                               `f_status` varchar(128) NOT NULL DEFAULT '' COMMENT '任务状态',
                                               `f_remark` varchar(255) NOT NULL DEFAULT '' COMMENT '备注',
                                               `f_impermanent_loss` decimal(36,18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '无常损失',
                                               `f_floating_amount` decimal(36,18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '上浮金额',
                                               `f_margin_balance` decimal(36,18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '保证金余额',
                                               `f_is_delete` tinyint(4) NOT NULL DEFAULT '0' COMMENT '是否删除',
                                               `f_create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                               `f_update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                               PRIMARY KEY (`f_id`),
                                               KEY `idx_task_id` (`f_task_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='备资子任务表';

-- 转账账户表

CREATE TABLE `t_transfer_account` (
                                      `f_id` BIGINT ( 20 ) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '自增主键',
                                      `f_account` VARCHAR ( 255 ) NOT NULL DEFAULT '' COMMENT '交易所账号/链上地址',
                                      `f_chain_id` INT ( 20 ) NOT NULL DEFAULT '0' COMMENT '链/交易所id',
                                      `f_chain_name` VARCHAR ( 64 ) NOT NULL DEFAULT '' COMMENT '链名称',
                                      `f_chain_type` INT ( 20 ) NOT NULL DEFAULT '0' COMMENT '链类型',
                                      `f_type` VARCHAR ( 128 ) NOT NULL DEFAULT '' COMMENT '账户类型',
                                      `f_biz_type` VARCHAR ( 128 ) NOT NULL DEFAULT '' COMMENT '业务类型',
                                      `f_third_account_id` VARCHAR ( 64 ) NOT NULL DEFAULT '' COMMENT '划转服务分配的id',
                                      `f_third_type` INT ( 20 ) NOT NULL DEFAULT '0' COMMENT '划转服务分配用户类型',
                                      `f_is_master` TINYINT ( 4 ) NOT NULL DEFAULT '1' COMMENT '是否是母账户 1.是 0.否',
                                      `f_parent_account_id` BIGINT ( 20 ) NOT NULL DEFAULT '0' COMMENT '父账户(非三方)',
                                      `f_owner_account_id` BIGINT ( 20 ) NOT NULL DEFAULT '0' COMMENT '管理员Id',
                                      `f_remark` VARCHAR ( 255 ) NOT NULL DEFAULT '' COMMENT '备注',
                                      `f_is_delete` TINYINT ( 4 ) NOT NULL DEFAULT '0' COMMENT '是否删除',
                                      `f_create_time` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                      `f_update_time` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                      PRIMARY KEY ( `f_id` )
) ENGINE = INNODB DEFAULT CHARSET = utf8mb4 COMMENT = '转账账户表';

-- 转账任务表
CREATE TABLE `t_margin_transfer_task` (
                                          `f_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '自增主键',
                                          `f_preparing_sub_task_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '备资 子任务id',
                                          `f_from_account_id` bigint(20) NOT NULL DEFAULT '0' COMMENT 'from transfer account id',
                                          `f_to_account_id` bigint(20) NOT NULL DEFAULT '0' COMMENT 'to tarnsfer account id',
                                          `f_amount` decimal(36,18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '金额',
                                          `f_status` varchar(64) NOT NULL DEFAULT '' COMMENT '状态',
                                          `f_priority` int(4) NOT NULL DEFAULT '0' COMMENT '优先级',
                                          `f_type` varchar(128) NOT NULL DEFAULT '0' COMMENT '类型',
                                          `f_currency` varchar(64) NOT NULL DEFAULT '' COMMENT '货币',
                                          `f_third_task_id` varchar(128) NOT NULL DEFAULT '' COMMENT '划转服务任务标识',
                                          `f_third_from_currency_id` varchar(64) NOT NULL DEFAULT '' COMMENT '外部货币标识 from',
                                          `f_third_to_currency_id` varchar(128) NOT NULL DEFAULT '' COMMENT '外部货币标识 to',
                                          `f_is_sync_info` int(4) NOT NULL DEFAULT '0' COMMENT '是否已同步交易信息',
                                          `f_is_delete` tinyint(4) NOT NULL DEFAULT '0' COMMENT '是否删除',
                                          `f_transfer_submit_time` bigint(20) NOT NULL DEFAULT '0' COMMENT '转账提交时间',
                                          `f_create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                          `f_update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                          PRIMARY KEY (`f_id`),
                                          KEY `idx_sub_task_id` (`f_preparing_sub_task_id`) USING BTREE
) ENGINE=InnoDB  DEFAULT CHARSET=utf8mb4 COMMENT='转账任务表';


-- 转账交易信息表
CREATE TABLE `t_margin_transfer_info` (
                                          `f_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '自增主键',
                                          `f_transfer_task_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '转账任务id',
                                          `f_from_address` varchar(255) NOT NULL DEFAULT '' COMMENT 'from address',
                                          `f_to_address` varchar(255) NOT NULL DEFAULT '' COMMENT 'to address',
                                          `f_from_account` varchar(255) NOT NULL DEFAULT '' COMMENT 'from account',
                                          `f_to_account` varchar(255) NOT NULL DEFAULT '' COMMENT 'to account',
                                          `f_amount` decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '交易金额',
                                          `f_chain` varchar(64) NOT NULL DEFAULT '' COMMENT '链名称',
                                          `f_chain_id` int(20) NOT NULL DEFAULT '0' COMMENT '链Id',
                                          `f_tx_hash` varchar(255) NOT NULL DEFAULT '' COMMENT '交易hash',
                                          `f_tx_time` bigint(20) NOT NULL DEFAULT '0' COMMENT '交易时间',
                                          `f_cex_order_no` varchar(255) NOT NULL DEFAULT '' COMMENT 'cex订单号',
                                          `f_status` varchar(255) NOT NULL DEFAULT '' COMMENT '状态',
                                          `f_type` varchar(128) NOT NULL DEFAULT '0' COMMENT '类型',
                                          `f_fee_amount` decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '交易手续费',
                                          `f_gas_amount` decimal(36, 18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '链上矿工费',
                                          `f_third_task_id` varchar(64) NOT NULL DEFAULT '' COMMENT '划转服务 任务Id',
                                          `f_third_transfer_id` varchar(64) NOT NULL DEFAULT '' COMMENT '划转服务 交易Id',
                                          `f_third_type` varchar(64) NOT NULL DEFAULT '' COMMENT '划转服务 类型',
                                          `f_create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                          `f_update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                          PRIMARY KEY (`f_id`),
                                          KEY `idx_task_id` (`f_transfer_task_id`) USING BTREE
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COMMENT = '转账交易信息表';

--- 保证金默认转账账户
CREATE TABLE `t_margin_lp_default_account` (
                                               `f_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '自增主键',
                                               `f_chain` varchar(255) NOT NULL DEFAULT '' COMMENT '链名称',
                                               `f_margin_address` varchar(255) NOT NULL DEFAULT '' COMMENT '保证金合约地址',
                                               `f_margin_account_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '保证金转账用户id',
                                               `f_target_pool_address` varchar(255) NOT NULL DEFAULT '' COMMENT '标的地址',
                                               `f_token0_address` varchar(255) NOT NULL DEFAULT '' COMMENT 'token0地址',
                                               `f_token1_address` varchar(255) NOT NULL COMMENT 'token1地址',
                                               `f_platform` varchar(255) NOT NULL DEFAULT '' COMMENT '平台名称',
                                               `f_pool_name` varchar(255) NOT NULL DEFAULT '' COMMENT '池子名称',
                                               `f_pool_symbol` varchar(255) NOT NULL DEFAULT '' COMMENT '池子标识',
                                               `f_exchange_account_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '交易所账号转账用户id',
                                               `f_remark` varchar(255) NOT NULL DEFAULT '' COMMENT '备注',
                                               `f_is_delete` tinyint(4) NOT NULL DEFAULT '0' COMMENT '是否删除',
                                               `f_create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                               `f_update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                               PRIMARY KEY (`f_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COMMENT='保证金默认转账账户';

--- 公共配置

CREATE TABLE `t_common_config` (
                                   `f_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '自增主键',
                                   `f_config_key` varchar(255) NOT NULL DEFAULT '' COMMENT 'key',
                                   `f_config_value` varchar(255) NOT NULL DEFAULT '' COMMENT 'value',
                                   `f_sort` int(4) NOT NULL DEFAULT '0' COMMENT '排序:升序',
                                   `f_remark` varchar(255) NOT NULL DEFAULT '' COMMENT '备注',
                                   `f_is_delete` tinyint(4) NOT NULL DEFAULT '0' COMMENT '是否删除',
                                   `f_type` varchar(128) NOT NULL DEFAULT '' COMMENT '配置类型',
                                   `f_create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                   `f_update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                   PRIMARY KEY (`f_id`),
                                   KEY `idx_key` (`f_config_key`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='配置表';