package com.huobi.neptune.hermes.mgt;

import com.alibaba.fastjson.JSON;
import com.huobi.neptune.hermes.mgt.domains.auto_transfer.ImpermanentLossMarginPreparingJobSubmitVO;
import com.huobi.neptune.hermes.mgt.domains.auto_transfer.LpService;
import com.huobi.neptune.hermes.mgt.enums.AutoTransferChainEnum;
import com.huobi.neptune.hermes.mgt.model.dto.LpUnderlyingTokensChangeWrap;
import lombok.extern.slf4j.Slf4j;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

import javax.annotation.Resource;
import java.math.BigDecimal;

@SpringBootTest
@Slf4j
public class LpServiceTest {
    @Resource
    private LpService lpService;

    @Test
    public void test() {
//        ImpermanentLossMarginPreparingJobSubmitVO.Item build = ImpermanentLossMarginPreparingJobSubmitVO
//                .Item.builder()
//                .chain(ChainEnum.BSC)
//                .lpTokenAddress("0xa39af17ce4a8eb807e076805da1e2b8ea7d0755b")
//                .lpAmount(new BigDecimal(10000000000000L))
//                .token0OriginAmount(BigDecimal.ZERO)
//                .token1OriginAmount(BigDecimal.ZERO)
//                .build();
        ImpermanentLossMarginPreparingJobSubmitVO.LpItem build = ImpermanentLossMarginPreparingJobSubmitVO.LpItem.builder()
                .chain(AutoTransferChainEnum.HECO)
                .lpTokenAddress("0x78c90d3f8a64474982417cdb490e840c01e516d4")
                .lpAmount(new BigDecimal(10000000000000L))
                .token0OriginAmount(BigDecimal.ZERO)
                .token1OriginAmount(BigDecimal.ZERO)
                .build();
        LpUnderlyingTokensChangeWrap lpUnderlyingTokensChangeWrap = lpService.calculateLpUnderlyingTokenChange(build);
        log.info("{}", JSON.toJSONString(lpUnderlyingTokensChangeWrap));
    }
}

