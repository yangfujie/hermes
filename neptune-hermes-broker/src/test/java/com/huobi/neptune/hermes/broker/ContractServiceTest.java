package com.huobi.neptune.hermes.broker;

import com.huobi.neptune.hermes.broker.common.CommonResult;
import com.huobi.neptune.hermes.broker.controller.SettingV2Controller;
import com.huobi.neptune.hermes.broker.model.vo.res.RetrieveWarningResVO;
import com.huobi.neptune.hermes.broker.model.vo.res.UsdtExchangeRateResVO;
import com.huobi.neptune.hermes.broker.service.ContractService;
import com.huobi.neptune.hermes.broker.util.JsonBuilder;
import lombok.extern.slf4j.Slf4j;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

import javax.annotation.Resource;
import java.math.BigDecimal;

@Slf4j
@SpringBootTest
class ContractServiceTest {
    @Resource
    private ContractService contractService;

    @Resource
    private SettingV2Controller settingV2Controller;
    @Test
    void getUsdtExchangeRate() {
        BigDecimal usdtExchangeRate = contractService.getUsdtExchangeRate("0x78c90d3f8a64474982417cdb490e840c01e516d4", "single");
//        BigDecimal lpUsdtExchangeRate = contractService.getLpTokenUsdtExchangeRate("0x499b6e03749b4baf95f9e70eed5355b138ea6c31");
        log.info("exchangeRate:" + usdtExchangeRate);
//        log.info("lpUsdtExchangeRate:" + lpUsdtExchangeRate);
    }

    @Test
    void getLpTokenUsdtExchangeRate() {
        UsdtExchangeRateResVO usdtExchangeRate = contractService.getTokenUsdtExchangeRate("0x499b6e03749b4baf95f9e70eed5355b138ea6c31", "lp");
        log.info("exchangeRate:{}", JsonBuilder.stringify(usdtExchangeRate));
    }

    @Test
    void getSetting(){
        CommonResult<RetrieveWarningResVO> result = settingV2Controller.retrieveWarning(2, "normal", 56);
        System.out.println(result.data);
    }
}