package com.huobi.neptune.hermes.broker.service.v2;

import com.huobi.neptune.hermes.broker.enums.ChainTypeEnum;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

import javax.annotation.Resource;

import static org.junit.jupiter.api.Assertions.*;

@SpringBootTest
class PoolApyRecordServiceV2Test {

    @Resource
    private PoolApyRecordServiceV2 poolApyRecordServiceV2;
    @Test
    void getWeeklyAvgYield() {
        System.out.println("poolApyRecordServiceV2 = " + poolApyRecordServiceV2.getWeeklyAvgYield("single", ChainTypeEnum.BSC.typeName));;
    }

    @Test
    void trend() {
    }
}