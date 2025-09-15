package com.huobi.neptune.hermes.mgt.remote.req;

import lombok.*;

/**
 * 添加划转服务账户
 *
 * @author zhaoxiangyu
 * @since 2021/11/20 11:23 下午
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AccountAddReq {
    /**
     * 账户类型(1中转账户,2业务账户,3合约账户,4出入口钱包)
     */
    private Integer type;
    /**
     * 公链ID
     */
    private Integer chainId;
    /**
     * 交易所账号id或者链上地址
     */
    private String account;
    /**
     * 交易所ApiKey
     */
    private String apiKey;
    /**
     * 是否是母账户(0否1是)
     */
    private Integer isMaster;
    /**
     * 母账户ID(子账户必填)
     */
    private Long masterAccountId;
    /**
     * 合约账户签名地址
     */
    private Long signerAccountId;
    /**
     * 签名机类型 1.V1 2.V2
     */
    private Integer signType;

    @Builder.Default
    private String method = "addAccount";

    @AllArgsConstructor
    @Getter
    public enum Type {
        MIDDLE(1, "中转账户"),
        BIZ(2, "业务账户"),
        CONTRACT(3, "合约账户"),
        GATE(4, "出入口钱包");
        private final int code;
        private final String msg;
    }

    @AllArgsConstructor
    @Getter
    public enum SignType {
        V1(1),
        V2(2);
        private final int code;
    }

}
