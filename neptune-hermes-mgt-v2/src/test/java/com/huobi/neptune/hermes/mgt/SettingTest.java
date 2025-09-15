package com.huobi.neptune.hermes.mgt;

import com.huobi.neptune.hermes.mgt.model.po.ContractSetting;
import com.huobi.neptune.hermes.mgt.service.ContractSettingService;
import com.huobi.neptune.hermes.mgt.util.JsonUtils;
import lombok.extern.slf4j.Slf4j;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

import javax.annotation.Resource;
import java.util.List;

@Slf4j
@SpringBootTest
public class SettingTest {

    @Resource
    private ContractSettingService contractSettingService;

    @Test
    void get() {
        List<ContractSetting> list = contractSettingService.list();
        log.info("list:{}", JsonUtils.writeJson(list));
    }

    @Test
    void update() {
        ContractSetting contractSetting = contractSettingService.getById(1L);
        contractSetting.setModifyTime(System.currentTimeMillis());
        boolean result = contractSettingService.updateById(contractSetting);
        log.info("result:{}", result);
    }
}
