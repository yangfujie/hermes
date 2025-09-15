--
CREATE TABLE `t_price_fluctuation_remove_lp_record` (
                                           `f_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '自增主键',
                                           `f_type` varchar(64) NOT NULL COMMENT '类型，AUTO-自动监控拆除, MANUAL-手动拆除',
                                           `f_ledger_liquidity_provider_id` bigint(20) UNSIGNED NOT NULL COMMENT '',
                                           `f_status` varchar(64) NOT NULL COMMENT '状态, REMOVING, DONE',
                                           `f_chain` varchar(64) NOT NULL COMMENT '链',
                                           `f_lp_token_address` varchar(256) NOT NULL COMMENT 'lp地址',
                                           `f_base_currency` varchar(64) NOT NULL COMMENT '基础货币',
                                           `f_quote_currency` varchar(64) NOT NULL COMMENT '风险币种',
                                           `f_price_change_percent` DECIMAL(36, 18) NOT NULL COMMENT '价格变动百分比',
                                           `f_remove_lp_threshold` DECIMAL(36, 18) NOT NULL COMMENT '移除lp价格变动百分比阈值',
                                           `f_base_raw_price` DECIMAL(36, 18) NOT NULL COMMENT 'quote 初始价格',
                                           `f_base_current_price` DECIMAL(36, 18) NOT NULL COMMENT 'quote当前价格',
                                           `f_base_raw_amount` DECIMAL(36, 18) NOT NULL COMMENT 'base初始数量',
                                           `f_quote_raw_amount` DECIMAL(36, 18) NOT NULL COMMENT 'quote初始数量',
                                           `f_base_origin_amount` DECIMAL(36, 18) NOT NULL COMMENT 'base按当前lp数量折算后的初始数量',
                                           `f_quote_origin_amount` DECIMAL(36, 18) NOT NULL COMMENT 'quote按当前lp数量折算后的初始数量',
                                           `f_base_current_amount` DECIMAL(36, 18) NOT NULL COMMENT 'base当前数量',
                                           `f_quote_current_amount` DECIMAL(36, 18) NOT NULL COMMENT 'quote当前数量',
                                           `f_margin_preparing_task_biz_no` varchar(128) NOT NULL COMMENT '保证金准备taskID',
                                           `f_remove_lp_param` json NOT NULL COMMENT '移除lp相关参数信息',
                                           `f_remark` varchar(1024) DEFAULT NULL COMMENT 'remark',
                                           `f_is_delete` tinyint(4) NOT NULL DEFAULT '0' COMMENT '是否删除',
                                           `f_create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                           `f_update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                           PRIMARY KEY (`f_id`)
) ENGINE=InnoDB DEFAULT CHARSET = utf8mb4  COMMENT='价格波动移除lp记录表';

INSERT INTO neptune_hermes.t_common_config (f_config_key, f_config_value, f_sort, f_remark, f_is_delete, f_type, f_create_time, f_update_time) VALUES ('BTC', '10000', 0, '', 0, 'TRIGGER_REMOVE_LP_PRICE_CHANGE_PERCENT', '2021-12-22 12:41:51', '2021-12-22 12:41:51');
INSERT INTO neptune_hermes.t_common_config (f_config_key, f_config_value, f_sort, f_remark, f_is_delete, f_type, f_create_time, f_update_time) VALUES ('ETH', '10000', 0, '', 0, 'TRIGGER_REMOVE_LP_PRICE_CHANGE_PERCENT', '2021-12-22 12:42:51', '2021-12-22 12:42:51');
INSERT INTO neptune_hermes.t_common_config (f_config_key, f_config_value, f_sort, f_remark, f_is_delete, f_type, f_create_time, f_update_time) VALUES ('BNB', '10000', 0, '', 0, 'TRIGGER_REMOVE_LP_PRICE_CHANGE_PERCENT', '2021-12-22 12:43:09', '2021-12-22 12:43:09');
INSERT INTO neptune_hermes.t_common_config (f_config_key, f_config_value, f_sort, f_remark, f_is_delete, f_type, f_create_time, f_update_time) VALUES ('Cake', '10000', 0, '', 0, 'TRIGGER_REMOVE_LP_PRICE_CHANGE_PERCENT', '2021-12-22 12:43:25', '2021-12-22 12:43:25');
INSERT INTO neptune_hermes.t_common_config (f_config_key, f_config_value, f_sort, f_remark, f_is_delete, f_type, f_create_time, f_update_time) VALUES ('MATIC', '10000', 0, '', 0, 'TRIGGER_REMOVE_LP_PRICE_CHANGE_PERCENT', '2021-12-22 12:43:34', '2021-12-22 12:43:34');