DROP TABLE IF EXISTS `t_solotop_monitor_log`;
CREATE TABLE `t_solotop_monitor_log` (
                           `f_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
                           `f_vault_type` varchar(32) NOT NULL DEFAULT '' COMMENT '合约类型：HECO,BSC,POLYGON',
                           `f_type` varchar(32) NOT NULL DEFAULT '' COMMENT '操作类型,查询业务合约:vault; 查询SOLOTOP:solo; 存入solo:deposit',
                           `f_vault_address` varchar(256) NOT NULL COMMENT '矿池地址',
                           `f_pid` int(2) NOT NULL DEFAULT -1 COMMENT 'pid',
                           `f_symbol` varchar(32) NOT NULL DEFAULT '' COMMENT '币种',
                           `f_amount` decimal(54,18) NOT NULL DEFAULT '0.000000000000000000' COMMENT '额度',
                           `f_create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                          PRIMARY KEY (`f_id`)
                          ) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COMMENT='solotop监控记录';

