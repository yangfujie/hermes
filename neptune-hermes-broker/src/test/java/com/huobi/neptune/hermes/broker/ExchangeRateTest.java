package com.huobi.neptune.hermes.broker;

import com.huobi.neptune.hermes.broker.client.ExchangeRateClient;
import lombok.extern.slf4j.Slf4j;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

import javax.annotation.Resource;
import java.math.BigDecimal;

@Slf4j
@SpringBootTest
public class ExchangeRateTest {

    @Resource
    private ExchangeRateClient exchangeRateClient;

    @Test
    void getById() throws InterruptedException {
        for (int i = 0; i < 100; i++) {
            BigDecimal result = exchangeRateClient.getExchangeRate("128", "0xa71edc38d189767582c38a3145b5873052c3e47a");
            log.info("result:{}", result);
            Thread.sleep(100);
        }
    }

}
