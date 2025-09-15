-- t_address: table
CREATE TABLE `t_address`
(
    `f_id`            bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '数据id',
    `f_address`       varchar(64)         NOT NULL DEFAULT '' COMMENT '地址',
    `f_deleted`       tinyint(4)          NOT NULL DEFAULT '0' COMMENT '已删除',
    `f_creator`       bigint(20)          NOT NULL DEFAULT '0' COMMENT '创建人id',
    `f_creator_name`  varchar(64)         NOT NULL DEFAULT '' COMMENT '创建人姓名',
    `f_create_time`   bigint(20)          NOT NULL DEFAULT '0' COMMENT '创建时间',
    `f_modifier`      bigint(20)          NOT NULL DEFAULT '0' COMMENT '修改人id',
    `f_modifier_name` varchar(64)         NOT NULL DEFAULT '' COMMENT '修改人姓名',
    `f_modify_time`   bigint(20)          NOT NULL DEFAULT '0' COMMENT '更新时间',
    PRIMARY KEY (`f_id`),
    UNIQUE KEY `uniq_address` (`f_address`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='签名机地址';

-- t_address_authorization: table
CREATE TABLE `t_address_authorization`
(
    `f_id`            bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_address`       varchar(64)         NOT NULL DEFAULT '' COMMENT '地址',
    `f_rule`          varchar(64)         NOT NULL DEFAULT '' COMMENT '角色,合约Owner:owner;管理员:admin',
    `f_auth`          varchar(64)         NOT NULL DEFAULT '' COMMENT '功能权限,所有权限:all;再平衡:rebalance;复投:reinvestment;其他:other',
    `f_deleted`       tinyint(4)          NOT NULL DEFAULT '0' COMMENT '0未删除，1已删除',
    `f_creator`       bigint(20)          NOT NULL DEFAULT '0' COMMENT '创建人id',
    `f_creator_name`  varchar(64)         NOT NULL DEFAULT '' COMMENT '创建人姓名',
    `f_create_time`   bigint(20)          NOT NULL DEFAULT '0' COMMENT '创建时间',
    `f_modifier`      bigint(20)          NOT NULL DEFAULT '0' COMMENT '修改人id',
    `f_modifier_name` varchar(64)         NOT NULL DEFAULT '' COMMENT '修改人姓名',
    `f_modify_time`   bigint(20)          NOT NULL DEFAULT '0' COMMENT '更新时间',
    PRIMARY KEY (`f_id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='地址权限配置';

-- t_banner: table
CREATE TABLE `t_banner`
(
    `f_id`            bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_name`          varchar(256)        NOT NULL DEFAULT '' COMMENT '标题',
    `f_location`      varchar(256)        NOT NULL DEFAULT '' COMMENT 'banner位置',
    `f_href`          varchar(256)        NOT NULL DEFAULT '' COMMENT '链接',
    `f_href_en`       varchar(256)        NOT NULL DEFAULT '' COMMENT '英文链接',
    `f_back_link`     tinyint(4)          NOT NULL DEFAULT '0' COMMENT '是否外链',
    `f_sort`          int(11)             NOT NULL DEFAULT '0' COMMENT '排序序号',
    `f_web_src`       varchar(256)        NOT NULL DEFAULT '' COMMENT 'PC中文banner',
    `f_web_src_en`    varchar(256)        NOT NULL DEFAULT '' COMMENT 'PC英文banner',
    `f_h5_src`        varchar(256)        NOT NULL DEFAULT '' COMMENT 'h5中文banner',
    `f_h5_src_en`     varchar(256)        NOT NULL DEFAULT '' COMMENT 'h5英文banner',
    `f_enable`        tinyint(4)          NOT NULL DEFAULT '0' COMMENT '已上线',
    `f_deleted`       tinyint(4)          NOT NULL DEFAULT '0' COMMENT '已删除',
    `f_creator`       bigint(20)          NOT NULL DEFAULT '0' COMMENT '创建人id',
    `f_creator_name`  varchar(64)         NOT NULL DEFAULT '' COMMENT '创建人姓名',
    `f_create_time`   bigint(20)          NOT NULL DEFAULT '0' COMMENT '创建时间',
    `f_modifier`      bigint(20)          NOT NULL DEFAULT '0' COMMENT '修改人id',
    `f_modifier_name` varchar(64)         NOT NULL DEFAULT '' COMMENT '修改人姓名',
    `f_modify_time`   bigint(20)          NOT NULL DEFAULT '0' COMMENT '更新时间',
    PRIMARY KEY (`f_id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='banner';

-- t_contract_setting: table
CREATE TABLE `t_contract_setting`
(
    `f_id`            bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_key`           varchar(64)         NOT NULL DEFAULT '' COMMENT '配置项',
    `f_value`         varchar(256)        NOT NULL DEFAULT '' COMMENT '配置值',
    `f_creator`       bigint(20)          NOT NULL DEFAULT '0' COMMENT '创建人id',
    `f_creator_name`  varchar(64)         NOT NULL DEFAULT '' COMMENT '创建人姓名',
    `f_create_time`   bigint(20)          NOT NULL DEFAULT '0' COMMENT '创建时间',
    `f_modifier`      bigint(20)          NOT NULL DEFAULT '0' COMMENT '修改人id',
    `f_modifier_name` varchar(64)         NOT NULL DEFAULT '' COMMENT '修改人姓名',
    `f_modify_time`   bigint(20)          NOT NULL DEFAULT '0' COMMENT '更新时间',
    `f_remark`        varchar(128)        NOT NULL DEFAULT '' COMMENT '备注',
    PRIMARY KEY (`f_id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='合约参数配置';

-- t_contract_setting_update_log: table
CREATE TABLE `t_contract_setting_update_log`
(
    `f_id`           bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_key`          varchar(64)         NOT NULL DEFAULT '' COMMENT '配置项',
    `f_old_value`    varchar(256)        NOT NULL DEFAULT '' COMMENT '配置旧值',
    `f_new_value`    varchar(256)        NOT NULL DEFAULT '' COMMENT '配置新值',
    `f_status`       varchar(32)         NOT NULL DEFAULT '' COMMENT '状态',
    `f_creator`      bigint(20)          NOT NULL DEFAULT '0' COMMENT '创建人id',
    `f_creator_name` varchar(64)         NOT NULL DEFAULT '' COMMENT '创建人姓名/地址',
    `f_create_time`  bigint(20)          NOT NULL DEFAULT '0' COMMENT '创建时间',
    PRIMARY KEY (`f_id`),
    UNIQUE KEY `uniq_key` (`f_key`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='合约配置修改记录';

-- t_notification: table
CREATE TABLE `t_notification`
(
    `f_id`                 bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_title`              varchar(256)        NOT NULL DEFAULT '' COMMENT '标题',
    `f_title_en`           varchar(256)        NOT NULL DEFAULT '' COMMENT '英文标题',
    `f_content`            text COMMENT '内容',
    `f_content_en`         text COMMENT '英文内容',
    `f_enable`             tinyint(4)          NOT NULL DEFAULT '0' COMMENT '已上线',
    `f_first_publish_time` bigint(20)          NOT NULL DEFAULT '0' COMMENT '首次发布时间',
    `f_deleted`            tinyint(4)          NOT NULL DEFAULT '0' COMMENT '已删除',
    `f_creator`            bigint(20)          NOT NULL DEFAULT '0' COMMENT '创建人id',
    `f_creator_name`       varchar(64)         NOT NULL DEFAULT '' COMMENT '创建人姓名',
    `f_create_time`        bigint(20)          NOT NULL DEFAULT '0' COMMENT '创建时间',
    `f_modifier`           bigint(20)          NOT NULL DEFAULT '0' COMMENT '修改人id',
    `f_modifier_name`      varchar(64)         NOT NULL DEFAULT '' COMMENT '修改人姓名',
    `f_modify_time`        bigint(20)          NOT NULL DEFAULT '0' COMMENT '更新时间',
    PRIMARY KEY (`f_id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='公告';

-- t_operation_log: table
CREATE TABLE `t_operation_log`
(
    `f_id`               bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_type`             varchar(64)         NOT NULL DEFAULT '' COMMENT '操作类型',
    `f_operation_id`     bigint(20)          NOT NULL DEFAULT '0' COMMENT '操作id',
    `f_old_data`         text COMMENT '旧数据',
    `f_new_data`         text COMMENT '新数据',
    `f_transaction_hash` text COMMENT '交易hash',
    `f_status`           varchar(64)         NOT NULL DEFAULT '' COMMENT '操作状态',
    `f_modifier`         bigint(20)          NOT NULL DEFAULT '0' COMMENT '修改人id',
    `f_modifier_name`    varchar(64)         NOT NULL DEFAULT '' COMMENT '修改人姓名',
    `f_modify_time`      bigint(20)          NOT NULL DEFAULT '0' COMMENT '更新时间',
    PRIMARY KEY (`f_id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='操作日志';

-- t_pool: table
CREATE TABLE `t_pool`
(
    `f_id`                    bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_name`                  varchar(64)         NOT NULL DEFAULT '' COMMENT '矿池名',
    `f_group_id`              bigint(20)          NOT NULL DEFAULT '0' COMMENT '矿池分类id',
    `f_platform_type`         varchar(64)         NOT NULL DEFAULT '' COMMENT '矿池类型，单币矿池:single，lp矿池:lp',
    `f_tag_id`                bigint(20)          NOT NULL DEFAULT '0' COMMENT '矿池标签id',
    `f_risk_level`            tinyint(4)          NOT NULL DEFAULT '1' COMMENT '风险等级，低风险1，中风险2，高风险3',
    `f_logo1`                 varchar(256)        NOT NULL DEFAULT '' COMMENT 'logo图片',
    `f_logo2`                 varchar(256)        NOT NULL DEFAULT '' COMMENT 'logo图片',
    `f_introduction_cn`       varchar(256)        NOT NULL DEFAULT '' COMMENT '中文介绍',
    `f_introduction_en`       varchar(256)        NOT NULL DEFAULT '' COMMENT '英文介绍',
    `f_address`               varchar(64)         NOT NULL DEFAULT '' COMMENT '投入矿池地址',
    `f_input_token`           varchar(64)         NOT NULL DEFAULT '' COMMENT '投入币种名称',
    `f_input_token_precision` bigint(20)          NOT NULL DEFAULT '0' COMMENT '投入币种精度',
    `f_input_address`         varchar(64)         NOT NULL DEFAULT '' COMMENT '投入币种地址',
    `f_input_amount`          decimal(36, 18)     NOT NULL DEFAULT '0.000000000000000000' COMMENT '已投额度',
    `f_total_amount`          decimal(36, 18)     NOT NULL DEFAULT '0.000000000000000000' COMMENT '币种总额',
    `f_pending_reward_amount` decimal(36, 18)     NOT NULL DEFAULT '0.000000000000000000' COMMENT '待领取收益',
    `f_pending_reward_time`   bigint(20)          NOT NULL DEFAULT '0' COMMENT '待领取收益更新时间',
    `f_min_input_amount`      decimal(36, 18)     NOT NULL DEFAULT '0.000000000000000000' COMMENT '最小可投额度',
    `f_strategy_id`           bigint(20)          NOT NULL DEFAULT '0' COMMENT '关联策略',
    `f_apy`                   decimal(36, 18)     NOT NULL DEFAULT '0.000000000000000000' COMMENT '年化APY上浮百分比',
    `f_real_apy`              decimal(36, 18)     NOT NULL DEFAULT '0.000000000000000000' COMMENT '年化APY，实际值',
    `f_view_apy`              decimal(36, 18)     NOT NULL DEFAULT '0.000000000000000000' COMMENT '年化APY，展示值',
    `f_enabled`               tinyint(4)          NOT NULL DEFAULT '0' COMMENT '是否上架',
    `f_running`               tinyint(4)          NOT NULL DEFAULT '0' COMMENT '是否正常',
    `f_creator`               bigint(20)          NOT NULL DEFAULT '0' COMMENT '创建人id',
    `f_creator_name`          varchar(64)         NOT NULL DEFAULT '' COMMENT '创建人姓名',
    `f_create_time`           bigint(20)          NOT NULL DEFAULT '0' COMMENT '创建时间',
    `f_modifier`              bigint(20)          NOT NULL DEFAULT '0' COMMENT '修改人id',
    `f_modifier_name`         varchar(64)         NOT NULL DEFAULT '' COMMENT '修改人姓名',
    `f_modify_time`           bigint(20)          NOT NULL DEFAULT '0' COMMENT '更新时间',
    PRIMARY KEY (`f_id`),
    KEY `idx_name` (`f_name`),
    KEY `idx_group` (`f_group_id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='矿池配置';

-- No native definition for element: idx_name (index)

-- No native definition for element: idx_group (index)

-- t_pool_apy_record: table
CREATE TABLE `t_pool_apy_record`
(
    `f_id`          bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '数据id',
    `f_address`     varchar(64)         NOT NULL DEFAULT '' COMMENT '矿池地址',
    `f_pid`         int(11)             NOT NULL DEFAULT '0' COMMENT '矿池id',
    `f_apy`         decimal(36, 18)     NOT NULL DEFAULT '0.000000000000000000' COMMENT '年化APY，上浮比例',
    `f_real_apy`    decimal(36, 18)     NOT NULL DEFAULT '0.000000000000000000' COMMENT '年化APY，实际值',
    `f_view_apy`    decimal(36, 18)     NOT NULL DEFAULT '0.000000000000000000' COMMENT '年化APY，展示值',
    `f_create_time` bigint(20)          NOT NULL DEFAULT '0' COMMENT '记录（当前）时间',
    PRIMARY KEY (`f_id`),
    UNIQUE KEY `uniq_pid_and_create_time` (`f_pid`, `f_create_time`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='APY 历史记录';

-- t_pool_group: table
CREATE TABLE `t_pool_group`
(
    `f_id`            bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_cn_name`       varchar(64)         NOT NULL DEFAULT '' COMMENT '分类名-中文',
    `f_en_name`       varchar(64)         NOT NULL DEFAULT '' COMMENT '分类名-英文',
    `f_cn_desc`       varchar(256)        NOT NULL DEFAULT '' COMMENT '描述-中文',
    `f_en_desc`       varchar(256)        NOT NULL DEFAULT '' COMMENT '描述-英文',
    `f_enable`        tinyint(4)          NOT NULL DEFAULT '0' COMMENT '已上线,1上线，0下线',
    `f_deleted`       tinyint(4)          NOT NULL DEFAULT '0' COMMENT '已删除',
    `f_creator`       bigint(20)          NOT NULL DEFAULT '0' COMMENT '创建人id',
    `f_creator_name`  varchar(64)         NOT NULL DEFAULT '' COMMENT '创建人姓名',
    `f_create_time`   bigint(20)          NOT NULL DEFAULT '0' COMMENT '创建时间',
    `f_modifier`      bigint(20)          NOT NULL DEFAULT '0' COMMENT '修改人id',
    `f_modifier_name` varchar(64)         NOT NULL DEFAULT '' COMMENT '修改人姓名',
    `f_modify_time`   bigint(20)          NOT NULL DEFAULT '0' COMMENT '更新时间',
    PRIMARY KEY (`f_id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='矿池分类';

-- t_pool_output: table
CREATE TABLE `t_pool_output`
(
    `f_id`             bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_pool_id`        bigint(20)          NOT NULL DEFAULT '0' COMMENT '矿池id',
    `f_output_token`   varchar(64)         NOT NULL DEFAULT '0' COMMENT '产出币种',
    `f_output_address` varchar(64)         NOT NULL DEFAULT '0' COMMENT '产出地址',
    `f_output_amount`  decimal(36, 18)     NOT NULL DEFAULT '0.000000000000000000' COMMENT '产出额度',
    `f_creator`        bigint(20)          NOT NULL DEFAULT '0' COMMENT '创建人id',
    `f_creator_name`   varchar(64)         NOT NULL DEFAULT '' COMMENT '创建人姓名',
    `f_create_time`    bigint(20)          NOT NULL DEFAULT '0' COMMENT '创建时间',
    `f_modifier`       bigint(20)          NOT NULL DEFAULT '0' COMMENT '修改人id',
    `f_modifier_name`  varchar(64)         NOT NULL DEFAULT '' COMMENT '修改人姓名',
    `f_modify_time`    bigint(20)          NOT NULL DEFAULT '0' COMMENT '更新时间',
    PRIMARY KEY (`f_id`),
    KEY `idx_address` (`f_output_address`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='矿池产出';

-- No native definition for element: idx_address (index)

-- t_recommend_setting: table
CREATE TABLE `t_recommend_setting`
(
    `f_id`            bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_pool_type`     varchar(64)         NOT NULL DEFAULT '' COMMENT '矿池类型',
    `f_pool_id`       bigint(20)          NOT NULL DEFAULT '0' COMMENT '矿池id',
    `f_title_cn`      varchar(64)         NOT NULL DEFAULT '' COMMENT '中文标题',
    `f_title_en`      varchar(64)         NOT NULL DEFAULT '' COMMENT '英文标题',
    `f_subtitle_cn`   varchar(256)        NOT NULL DEFAULT '' COMMENT '中文副标题',
    `f_subtitle_en`   varchar(256)        NOT NULL DEFAULT '' COMMENT '英文副标题',
    `f_sort`          bigint(20)          NOT NULL DEFAULT '0' COMMENT '排序序号',
    `f_enable`        tinyint(4)          NOT NULL DEFAULT '0' COMMENT '已上线',
    `f_deleted`       tinyint(4)          NOT NULL DEFAULT '0' COMMENT '已删除',
    `f_creator`       bigint(20)          NOT NULL DEFAULT '0' COMMENT '创建人id',
    `f_creator_name`  varchar(64)         NOT NULL DEFAULT '' COMMENT '创建人姓名',
    `f_create_time`   bigint(20)          NOT NULL DEFAULT '0' COMMENT '创建时间',
    `f_modifier`      bigint(20)          NOT NULL DEFAULT '0' COMMENT '修改人id',
    `f_modifier_name` varchar(64)         NOT NULL DEFAULT '' COMMENT '修改人姓名',
    `f_modify_time`   bigint(20)          NOT NULL DEFAULT '0' COMMENT '更新时间',
    PRIMARY KEY (`f_id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='推荐配置';

-- t_strategy_rule: table
CREATE TABLE `t_strategy_rule`
(
    `f_id`            bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_strategy_id`   bigint(20)          NOT NULL DEFAULT '0' COMMENT '策略id',
    `f_rule_id`       bigint(20)          NOT NULL DEFAULT '0' COMMENT '规则id',
    `f_original`      tinyint(4)          NOT NULL DEFAULT '0' COMMENT '是否初始规则',
    `f_priority`      bigint(20)          NOT NULL DEFAULT '0' COMMENT '优先级，越小越优先',
    `f_creator`       bigint(20)          NOT NULL DEFAULT '0' COMMENT '创建人id',
    `f_creator_name`  varchar(64)         NOT NULL DEFAULT '' COMMENT '创建人姓名',
    `f_create_time`   bigint(20)          NOT NULL DEFAULT '0' COMMENT '创建时间',
    `f_modifier`      bigint(20)          NOT NULL DEFAULT '0' COMMENT '修改人id',
    `f_modifier_name` varchar(64)         NOT NULL DEFAULT '' COMMENT '修改人姓名',
    `f_modify_time`   bigint(20)          NOT NULL DEFAULT '0' COMMENT '更新时间',
    PRIMARY KEY (`f_id`),
    UNIQUE KEY `uniq_strategy_rule` (`f_strategy_id`, `f_rule_id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='策略-规则关联';

-- t_tag: table
CREATE TABLE `t_tag`
(
    `f_id`            bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_name_cn`       varchar(64)         NOT NULL DEFAULT '' COMMENT '标签名中文',
    `f_name_en`       varchar(64)         NOT NULL DEFAULT '' COMMENT '矿池名英文',
    `f_color`         varchar(64)         NOT NULL DEFAULT '' COMMENT '色值',
    `f_border_color`  varchar(64)         NOT NULL DEFAULT '' COMMENT '边框色值',
    `f_enable`        tinyint(4)          NOT NULL DEFAULT '0' COMMENT '已上线',
    `f_deleted`       tinyint(4)          NOT NULL DEFAULT '0' COMMENT '已删除',
    `f_creator`       bigint(20)          NOT NULL DEFAULT '0' COMMENT '创建人id',
    `f_creator_name`  varchar(64)         NOT NULL DEFAULT '' COMMENT '创建人姓名',
    `f_create_time`   bigint(20)          NOT NULL DEFAULT '0' COMMENT '创建时间',
    `f_modifier`      bigint(20)          NOT NULL DEFAULT '0' COMMENT '修改人id',
    `f_modifier_name` varchar(64)         NOT NULL DEFAULT '' COMMENT '修改人姓名',
    `f_modify_time`   bigint(20)          NOT NULL DEFAULT '0' COMMENT '更新时间',
    PRIMARY KEY (`f_id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='标签配置';

-- t_target_pool_info: table
CREATE TABLE `t_target_pool_info`
(
    `f_id`                  bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_platform`            varchar(64)         NOT NULL DEFAULT '' COMMENT '项目名',
    `f_platform_type`       varchar(64)         NOT NULL DEFAULT '' COMMENT '项目类型：Single、LP ',
    `f_pool_name`           varchar(64)         NOT NULL DEFAULT '' COMMENT '矿池名',
    `f_pool_type`           varchar(64)         NOT NULL DEFAULT '' COMMENT '矿池类型：资金池、董事会、流动性挖矿',
    `f_pool_symbol`         varchar(64)         NOT NULL DEFAULT '' COMMENT '标志',
    `f_pool_addr`           varchar(64)         NOT NULL DEFAULT '' COMMENT '矿池地址',
    `f_token1_addr`         varchar(64)         NOT NULL DEFAULT '' COMMENT 'token1地址',
    `f_token1_symbol`       varchar(64)         NOT NULL DEFAULT '' COMMENT 'token1标志',
    `f_token1_name`         varchar(64)         NOT NULL DEFAULT '' COMMENT 'token1名字',
    `f_token2_addr`         varchar(64)         NOT NULL DEFAULT '' COMMENT 'token2地址',
    `f_token2_symbol`       varchar(64)         NOT NULL DEFAULT '' COMMENT 'token2标志',
    `f_token2_name`         varchar(64)         NOT NULL DEFAULT '' COMMENT 'token2名字',
    `f_output_token`        varchar(64)         NOT NULL DEFAULT '' COMMENT '输出币种地址',
    `f_output_token_symbol` varchar(64)         NOT NULL DEFAULT '' COMMENT '输出币种名',
    `f_original`            tinyint(4)          NOT NULL DEFAULT '0' COMMENT '是否初始规则',
    `f_enable`              tinyint(4)          NOT NULL DEFAULT '0' COMMENT '是否可用',
    `f_pid`                 int(11)             NOT NULL DEFAULT '0' COMMENT '合约的矿池id',
    `f_base_contract_data`  text COMMENT '基础策略',
    `f_sub_contract_data`   text COMMENT '高级策略',
    `f_create_time`         bigint(20)          NOT NULL DEFAULT '0' COMMENT '创建时间',
    `f_update_time`         bigint(20)          NOT NULL DEFAULT '0' COMMENT '更新时间',
    PRIMARY KEY (`f_id`),
    UNIQUE KEY `uniq_token` (`f_pool_addr`, `f_pool_type`) USING BTREE
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='目标矿池标的的信息';

-- t_user: table
CREATE TABLE `t_user`
(
    `f_id`            bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_user_name`     varchar(64)         NOT NULL DEFAULT '' COMMENT '用户名',
    `f_password`      varchar(64)         NOT NULL DEFAULT '' COMMENT '密码',
    `f_salt`          varchar(64)         NOT NULL DEFAULT '' COMMENT '盐值',
    `f_status`        tinyint(4)          NOT NULL DEFAULT '0' COMMENT '用户状态，0冻结，1正常',
    `f_creator`       bigint(20)          NOT NULL DEFAULT '0' COMMENT '创建人id',
    `f_creator_name`  varchar(64)         NOT NULL DEFAULT '' COMMENT '创建人姓名',
    `f_create_time`   bigint(20)          NOT NULL DEFAULT '0' COMMENT '创建时间',
    `f_modifier`      bigint(20)          NOT NULL DEFAULT '0' COMMENT '修改人id',
    `f_modifier_name` varchar(64)         NOT NULL DEFAULT '' COMMENT '修改人姓名',
    `f_modify_time`   bigint(20)          NOT NULL DEFAULT '0' COMMENT '更新时间',
    PRIMARY KEY (`f_id`),
    UNIQUE KEY `uniq_user_name` (`f_user_name`) COMMENT '用户名索引'
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='登录用户';

-- t_user_transaction: table
CREATE TABLE `t_user_transaction`
(
    `f_id`           bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_user_address` varchar(64)         NOT NULL DEFAULT '0' COMMENT '用户地址',
    `f_pool_id`      bigint(20)          NOT NULL DEFAULT '0' COMMENT '矿池id',
    `f_input_amount` decimal(36, 18)     NOT NULL DEFAULT '0.000000000000000000' COMMENT '产出额度',
    `f_hash`         varchar(70)         NOT NULL DEFAULT '' COMMENT 'trx hash',
    `f_status`       varchar(32)         NOT NULL DEFAULT '' COMMENT '状态（pending、success、fail）',
    `f_type`         varchar(32)         NOT NULL DEFAULT '' COMMENT '操作类型,存入:deposit; 取回:withdraw; 领取奖励:reward',
    `f_create_time`  bigint(20)          NOT NULL DEFAULT '0' COMMENT '创建时间',
    `f_modify_time`  bigint(20)          NOT NULL DEFAULT '0' COMMENT '更新时间',
    PRIMARY KEY (`f_id`),
    UNIQUE KEY `uniq_hash` (`f_hash`),
    KEY `idx_user` (`f_user_address`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='用户交易记录';

-- No native definition for element: idx_user (index)

-- t_vault_strategy: table
CREATE TABLE `t_vault_strategy`
(
    `f_id`            bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_name`          varchar(64)         NOT NULL DEFAULT '' COMMENT '策略名',
    `f_address`       varchar(64)         NOT NULL DEFAULT '' COMMENT '策略地址',
    `f_platform_type` varchar(64)         NOT NULL DEFAULT '' COMMENT '项目类型',
    `f_status`        varchar(32)         NOT NULL DEFAULT '' COMMENT '状态',
    `f_deleted`       tinyint(4)          NOT NULL DEFAULT '0' COMMENT '已删除',
    `f_creator`       bigint(20)          NOT NULL DEFAULT '0' COMMENT '创建人id',
    `f_creator_name`  varchar(64)         NOT NULL DEFAULT '' COMMENT '创建人姓名',
    `f_create_time`   bigint(20)          NOT NULL DEFAULT '0' COMMENT '创建时间',
    `f_modifier`      bigint(20)          NOT NULL DEFAULT '0' COMMENT '修改人id',
    `f_modifier_name` varchar(64)         NOT NULL DEFAULT '' COMMENT '修改人姓名',
    `f_modify_time`   bigint(20)          NOT NULL DEFAULT '0' COMMENT '更新时间',
    PRIMARY KEY (`f_id`),
    KEY `idx_name` (`f_name`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='策略配置';

-- No native definition for element: idx_name (index)

-- t_whitelist_user: table
CREATE TABLE `t_whitelist_user`
(
    `f_id`            bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
    `f_address`       varchar(256)        NOT NULL DEFAULT '' COMMENT '地址',
    `f_allowed`       tinyint(4)          NOT NULL DEFAULT '0' COMMENT '能否参与',
    `f_type`          varchar(64)         NOT NULL DEFAULT '' COMMENT '类型',
    `f_remark`        varchar(128)        NOT NULL DEFAULT '' COMMENT '备注',
    `f_creator`       bigint(20)          NOT NULL DEFAULT '0' COMMENT '创建人id',
    `f_creator_name`  varchar(64)         NOT NULL DEFAULT '' COMMENT '创建人姓名',
    `f_create_time`   bigint(20)          NOT NULL DEFAULT '0' COMMENT '创建时间',
    `f_modifier`      bigint(20)          NOT NULL DEFAULT '0' COMMENT '修改人id',
    `f_modifier_name` varchar(64)         NOT NULL DEFAULT '' COMMENT '修改人姓名',
    `f_modify_time`   bigint(20)          NOT NULL DEFAULT '0' COMMENT '更新时间',
    PRIMARY KEY (`f_id`),
    UNIQUE KEY `uniq_address_type` (`f_address`, `f_type`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='白名单用户';

