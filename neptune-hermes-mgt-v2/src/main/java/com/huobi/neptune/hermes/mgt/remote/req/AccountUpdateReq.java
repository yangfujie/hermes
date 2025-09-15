package com.huobi.neptune.hermes.mgt.remote.req;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * 更新账户
 *
 * @author zhaoxiangyu
 * @since 2021/11/20 11:51 下午
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AccountUpdateReq {
    /**
     * 账户ID
     */
    private Long accountId;
    /**
     * 交易所ApiKey
     */
    private String apiKey;

    @Builder.Default
    private String method = "updateAccount";
}
