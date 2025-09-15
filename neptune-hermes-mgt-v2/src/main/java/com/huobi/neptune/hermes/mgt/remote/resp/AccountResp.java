package com.huobi.neptune.hermes.mgt.remote.resp;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * 查询划转服务账户列表
 *
 * @author zhaoxiangyu
 * @since 2021/11/20 11:23 下午
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AccountResp {
    /**
     * 交易所账号
     */
    private String account;
    /**
     * 公链ID
     */
    private Integer chainId;
    /**
     * 公链名称
     */
    private String chainName;
    /**
     * 公链类型(1公链2CEX)
     */
    private String chainType;
    /**
     * 账户ID
     */
    private Integer accountId;
    /**
     * 账户类型(1中转账户,2业务账户,3合约账户,4出入口钱包)
     */
    private Integer type;
}
