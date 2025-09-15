package com.huobi.neptune.hermes.broker.model.vo.res;

import com.fasterxml.jackson.databind.annotation.JsonSerialize;
import com.huobi.neptune.hermes.broker.util.FullBigDecimalSerialize;
import lombok.*;

import java.io.Serializable;
import java.math.BigDecimal;

/**
 * 汇率返回结果
 *
 * @author Zhihong Miao
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@EqualsAndHashCode(callSuper = false)
public class UsdtExchangeRateResVO implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 整体汇率，如果是单币则是当前币种的汇率，如果是lp则是lp的整体汇率
     */
    @JsonSerialize(using = FullBigDecimalSerialize.class)
    private BigDecimal rate;

    /**
     * token0汇率
     */
    @JsonSerialize(using = FullBigDecimalSerialize.class)
    private BigDecimal token0ExRate;

    /**
     * token1汇率
     */
    @JsonSerialize(using = FullBigDecimalSerialize.class)
    private BigDecimal token1ExRate;
}
