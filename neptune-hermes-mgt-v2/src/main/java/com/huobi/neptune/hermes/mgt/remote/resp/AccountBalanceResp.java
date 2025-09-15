package com.huobi.neptune.hermes.mgt.remote.resp;


import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;

/**
 * 获取账户余额
 *
 * @author zhaoxiangyu
 * @since 2021/11/24 11:58 上午
 */

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AccountBalanceResp {
    /**
     * 余额
     */
    private BigDecimal balance;
}
